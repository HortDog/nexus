//! The rate stage: PX4's `RateControl` (`lib/rate_control/rate_control.cpp`) and what
//! `mc_rate_control` does round it (`MulticopterRateControl.cpp`).

use crate::filters::alpha_of;
use crate::types::{CtrlParams, CtrlState};
use glamx::Vec3;
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// 400 degrees a second: the rate error at which the integrator's gain reaches 0
/// (`rate_control.cpp:105`).
const I_FADE: f32 = 400.0 * core::f32::consts::PI / 180.0;

/// The torque setpoint (normalised, each axis -1 to 1 as allocation takes it) for body rates
/// `rate` against `rate_sp`, with the angular acceleration `accel` for the D term, a step `dt` on.
///
/// `RateControl::update` (`rate_control.cpp:72` to `:87`): P on the error, plus the integral, less
/// D on the acceleration, plus the feed-forward; and then the integral a step on (`updateIntegral`,
/// `:89` to `:117`): held on an axis in the direction allocation said it could not give, its gain
/// faded with the size of the error, limited. Then the low-pass on the yaw torque
/// (`MulticopterRateControl.cpp:230`). The vehicle is taken to be flying (PX4 holds the integral
/// while landed).
pub fn rate_stage(p: &CtrlParams, s: &mut CtrlState, rate: Vec3, rate_sp: Vec3, accel: Vec3, dt: f32) -> Vec3 {
    let mut error = rate_sp - rate;
    let mut torque = p.rate_p * error + s.rate_int - p.rate_d * accel + p.rate_ff * rate_sp;

    // The integral, an axis at a time.
    if s.sat_pos.x > 0.5 {
        error.x = error.x.min(0.0);
    }
    if s.sat_neg.x > 0.5 {
        error.x = error.x.max(0.0);
    }
    if s.sat_pos.y > 0.5 {
        error.y = error.y.min(0.0);
    }
    if s.sat_neg.y > 0.5 {
        error.y = error.y.max(0.0);
    }
    if s.sat_pos.z > 0.5 {
        error.z = error.z.min(0.0);
    }
    if s.sat_neg.z > 0.5 {
        error.z = error.z.max(0.0);
    }
    let f = error * (1.0 / I_FADE);
    let fade = (Vec3::ONE - f * f).max(Vec3::ZERO);
    let int = s.rate_int + fade * p.rate_i * error * dt;
    s.rate_int = int.clamp(-p.rate_int_lim, p.rate_int_lim);

    // The yaw torque through its low-pass, its alpha made from the step each time.
    let alpha = alpha_of(dt, p.yaw_torque_tc);
    s.yaw_torque += alpha * (torque.z - s.yaw_torque);
    torque.z = s.yaw_torque;
    torque
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;
    use crate::host::{Gains, params};

    fn setup() -> (CtrlParams, CtrlState) {
        (params(&Gains::px4_defaults(), 0.004, glamx::Quat::IDENTITY, glamx::Quat::IDENTITY, 4), CtrlState::reset(0.5))
    }

    #[test]
    fn all_zero_gives_zero() {
        // PX4's own test (`rate_control_test.cpp`, `AllZeroCase`): no rate, no setpoint, no torque.
        let (p, mut s) = setup();
        assert_eq!(rate_stage(&p, &mut s, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, 0.0), Vec3::ZERO);
    }

    #[test]
    fn p_i_and_d_each_do_their_part() {
        let (mut p, mut s) = setup();
        p.yaw_torque_tc = 0.0;
        // An error of 1 rad/s in roll with PX4's default gains (P 0.15, I 0.2, D 0.003): the first
        // step is P alone, 0.15; the integral is then I x fade x error x dt, the fade
        // 1 - (1 / 6.981)^2 = 0.97948: 0.2 x 0.97948 x 0.004 = 0.00078358.
        let t = rate_stage(&p, &mut s, Vec3::ZERO, Vec3::X, Vec3::ZERO, 0.004);
        assert!((t.x - 0.15).abs() < 1e-7 && t.y == 0.0 && t.z == 0.0, "{t:?}");
        assert!((s.rate_int.x - 0.000_783_58).abs() < 1e-7, "{}", s.rate_int.x);
        let t = rate_stage(&p, &mut s, Vec3::ZERO, Vec3::X, Vec3::ZERO, 0.004);
        assert!((t.x - 0.150_783_58).abs() < 1e-6);
        // D acts on the acceleration, against it: 10 rad/s^2 takes off 0.03.
        let (p2, mut s2) = setup();
        let t = rate_stage(&p2, &mut s2, Vec3::ZERO, Vec3::ZERO, Vec3::new(10.0, 0.0, 0.0), 0.004);
        assert!((t.x + 0.03).abs() < 1e-7, "{t:?}");
    }

    #[test]
    fn the_integral_is_held_where_allocation_is_saturated_and_limited() {
        let (mut p, mut s) = setup();
        p.yaw_torque_tc = 0.0;
        // Saturated upward in roll: a positive error does not grow the integral, a negative does.
        s.sat_pos = Vec3::X;
        rate_stage(&p, &mut s, Vec3::ZERO, Vec3::X, Vec3::ZERO, 0.004);
        assert_eq!(s.rate_int.x, 0.0);
        rate_stage(&p, &mut s, Vec3::ZERO, -Vec3::X, Vec3::ZERO, 0.004);
        assert!(s.rate_int.x < 0.0);
        // Never past its limit (0.3), however long.
        let (p, mut s) = setup();
        for _ in 0..10_000 {
            rate_stage(&p, &mut s, Vec3::ZERO, Vec3::X, Vec3::ZERO, 0.004);
        }
        assert_eq!(s.rate_int.x, 0.3);
        // An error of 400 degrees a second or more does not integrate at all.
        let (p, mut s) = setup();
        rate_stage(&p, &mut s, Vec3::ZERO, Vec3::X * 7.0, Vec3::ZERO, 0.004);
        assert_eq!(s.rate_int.x, 0.0);
    }

    #[test]
    fn the_yaw_torque_is_low_passed() {
        // 2 Hz: tc 0.07958, at 4 ms alpha 0.04786. A yaw error of 1 rad/s is P 0.2: the first
        // step gives 0.2 x 0.04786.
        let (p, mut s) = setup();
        let t = rate_stage(&p, &mut s, Vec3::ZERO, Vec3::Z, Vec3::ZERO, 0.004);
        assert!((t.z - 0.2 * 0.004 / (0.004 + 0.079_577_47)).abs() < 1e-6, "{}", t.z);
    }
}
