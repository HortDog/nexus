//! Allocation: torque and thrust to motor commands, with saturation handled in a fixed order.
//! PX4's `ControlAllocationSequentialDesaturation`
//! (`lib/control_allocation/control_allocation/ControlAllocationSequentialDesaturation.cpp`), the
//! method its multirotors use. The mix itself (the normalised pseudo-inverse of the effectiveness)
//! is made once on the host ([`crate::host::mixer`]).

use crate::types::MAX_MOTORS;
use glamx::{Vec3, Vec4};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// How far over a motor's top the yaw may push it while yaw is mixed, of the motor's range
/// (`MINIMUM_YAW_MARGIN`): some yaw response is kept at full thrust.
pub const YAW_MARGIN: f32 = 0.15;

/// What allocation made of a torque and a thrust.
#[derive(Copy, Clone, Debug, PartialEq)]
pub struct Allocated {
    /// Each motor's command, 0 to 1.
    pub motors: [f32; MAX_MOTORS],
    /// The torque asked for that the commands do not give (`ControlAllocator.cpp:649` to `:659`).
    pub unallocated_torque: Vec3,
}

/// The gain on `vector` that brings the commands back into 0 to `max` as far as one gain can
/// (`computeDesaturationGain`, `:86` to `:117`): the most it must rise plus the most it must fall.
fn desaturation_gain(vector: &[f32; MAX_MOTORS], sp: &[f32; MAX_MOTORS], n: u32, max: f32) -> f32 {
    let mut k_min = 0.0;
    let mut k_max = 0.0;
    let mut i = 0;
    while i < n as usize {
        let v = vector[i];
        // A motor that hardly acts on this axis is not used to desaturate: its gain would be huge.
        if v.abs() >= 0.2 {
            if sp[i] < 0.0 {
                let k = (0.0 - sp[i]) / v;
                if k < k_min {
                    k_min = k;
                }
                if k > k_max {
                    k_max = k;
                }
            }
            if sp[i] > max {
                let k = (max - sp[i]) / v;
                if k < k_min {
                    k_min = k;
                }
                if k > k_max {
                    k_max = k;
                }
            }
        }
        i += 1;
    }
    k_min + k_max
}

/// The commands moved along `vector` to unsaturate them (`desaturateActuators`, `:65` to `:84`):
/// by the gain, and then by half the gain that is still wanted. With `increase_only`, not at all
/// if the gain is negative.
fn desaturate(sp: &mut [f32; MAX_MOTORS], vector: &[f32; MAX_MOTORS], n: u32, max: f32, increase_only: bool) {
    let gain = desaturation_gain(vector, sp, n, max);
    if increase_only && gain < 0.0 {
        return;
    }
    let mut i = 0;
    while i < n as usize {
        sp[i] += gain * vector[i];
        i += 1;
    }
    let gain = 0.5 * desaturation_gain(vector, sp, n, max);
    let mut i = 0;
    while i < n as usize {
        sp[i] += gain * vector[i];
        i += 1;
    }
}

/// The motor commands for a torque setpoint (roll, pitch, yaw; normalised) and a thrust along the
/// body's z (`thrust_z`: negative is up, as PX4 has it, -1 the most), by `airmode` (`MC_AIRMODE`:
/// 0 off, 1 roll and pitch, 2 roll, pitch and yaw). `mix` is each motor's row of the mix (roll,
/// pitch, yaw, thrust z) and `effect` its column of the effectiveness times the scale.
pub fn allocate(mix: &[Vec4; MAX_MOTORS], effect: &[Vec4; MAX_MOTORS], n: u32, airmode: u32, torque: Vec3, thrust_z: f32) -> Allocated {
    let mut sp = [0.0f32; MAX_MOTORS];
    let mut roll = [0.0f32; MAX_MOTORS];
    let mut pitch = [0.0f32; MAX_MOTORS];
    let mut yaw = [0.0f32; MAX_MOTORS];
    let mut thrust = [0.0f32; MAX_MOTORS];
    let mut i = 0;
    while i < n as usize {
        let m = mix[i];
        roll[i] = m.x;
        pitch[i] = m.y;
        yaw[i] = m.z;
        thrust[i] = m.w;
        // Roll, pitch and thrust first; yaw too only with airmode for all three.
        sp[i] = m.x * torque.x + m.y * torque.y + m.w * thrust_z;
        if airmode == 2 {
            sp[i] += m.z * torque.z;
        }
        i += 1;
    }
    if airmode == 2 {
        // `mixAirmodeRPY` (`:142` to `:167`): thrust moved either way, then yaw given up.
        desaturate(&mut sp, &thrust, n, 1.0, false);
        desaturate(&mut sp, &yaw, n, 1.0, false);
    } else {
        if airmode == 1 {
            // `mixAirmodeRP` (`:119` to `:140`): thrust moved either way.
            desaturate(&mut sp, &thrust, n, 1.0, false);
        } else {
            // `mixAirmodeDisabled` (`:169` to `:198`): thrust only ever lowered, then roll and pitch
            // given up.
            desaturate(&mut sp, &thrust, n, 1.0, true);
            desaturate(&mut sp, &roll, n, 1.0, false);
            desaturate(&mut sp, &pitch, n, 1.0, false);
        }
        // `mixYaw` (`:200` to `:222`): yaw added, given up as far as it saturates a motor past
        // its top with the margin, then thrust lowered if that is still not enough.
        let mut i = 0;
        while i < n as usize {
            sp[i] += yaw[i] * torque.z;
            i += 1;
        }
        desaturate(&mut sp, &yaw, n, 1.0 + YAW_MARGIN, false);
        desaturate(&mut sp, &thrust, n, 1.0, true);
    }
    // Clipped to the motors' range (`ControlAllocation::clipActuatorSetpoint`), and what that gives
    // set against what was asked (`getAllocatedControl`).
    let mut given = Vec4::ZERO;
    let mut i = 0;
    while i < n as usize {
        sp[i] = sp[i].clamp(0.0, 1.0);
        given += effect[i] * sp[i];
        i += 1;
    }
    Allocated { motors: sp, unallocated_torque: torque - Vec3::new(given.x, given.y, given.z) }
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;
    use crate::host::{Rotor, mixer};

    /// PX4's own test's quadrotor (`ControlAllocationSequentialDesaturationTest.cpp`,
    /// `setup_quad_allocator`): arms of 1 m to the front right, back left, front left and back
    /// right, the first two turning anticlockwise, moment ratio 0.05.
    fn quad() -> ([Vec4; MAX_MOTORS], [Vec4; MAX_MOTORS]) {
        let r = |x: f32, y: f32, km: f32| Rotor { position: [x, y, 0.0], thrust_coef: 1.0, moment_ratio: km };
        mixer(&[r(1.0, 1.0, 0.05), r(-1.0, -1.0, 0.05), r(1.0, -1.0, -0.05), r(-1.0, 1.0, -0.05)])
    }

    #[test]
    fn thrust_alone_is_every_motor_alike() {
        // PX4's `AirmodeDisabledOnlyYaw`'s neighbours: a collective thrust of 0.4 with no torque is
        // 0.4 on every motor (the mix is normalised so that it is), and nothing is unallocated.
        let (mix, effect) = quad();
        let a = allocate(&mix, &effect, 4, 0, Vec3::ZERO, -0.4);
        for m in &a.motors[..4] {
            assert!((m - 0.4).abs() < 1e-6, "{:?}", a.motors);
        }
        assert!(a.unallocated_torque.length() < 1e-6);
    }

    #[test]
    fn yaw_alone_without_thrust_gives_nothing() {
        // `AirmodeDisabledOnlyYaw`: with airmode off, no thrust and a yaw torque asked, the motors
        // stay at 0: thrust is never raised to make torque.
        let (mix, effect) = quad();
        let a = allocate(&mix, &effect, 4, 0, Vec3::new(0.0, 0.0, 1.0), 0.0);
        assert_eq!(&a.motors[..4], &[0.0; 4]);
        assert!((a.unallocated_torque.z - 1.0).abs() < 1e-6);
    }

    #[test]
    fn thrust_and_yaw_within_range_are_both_given() {
        // `AirmodeDisabledThrustZ` and `AirmodeDisabledThrustAndYaw`: thrust 0.75 and yaw 0.125:
        // the anticlockwise pair up by 0.125, the others down, nothing clipped. (A yaw torque to
        // the right is made by the rotors that turn anticlockwise seen from above.)
        let (mix, effect) = quad();
        let a = allocate(&mix, &effect, 4, 0, Vec3::new(0.0, 0.0, 0.125), -0.75);
        let want = [0.875, 0.875, 0.625, 0.625];
        for (m, w) in a.motors.iter().zip(want) {
            assert!((m - w).abs() < 1e-5, "{:?}", a.motors);
        }
        assert!(a.unallocated_torque.length() < 1e-5);
    }

    #[test]
    fn yaw_past_the_top_keeps_a_margin_and_lowers_the_thrust() {
        // `AirmodeDisabledThrustAndSaturatedYaw`: full thrust and a yaw of 0.25: the yaw is given
        // up until the high pair is 0.15 over the top, which is 0.15 of yaw kept; then the thrust
        // is lowered until they are at the top: 1 and 1 - 2 x 0.15.
        let (mix, effect) = quad();
        let a = allocate(&mix, &effect, 4, 0, Vec3::new(0.0, 0.0, 0.25), -1.0);
        let want = [1.0, 1.0, 0.70, 0.70];
        for (m, w) in a.motors.iter().zip(want) {
            assert!((m - w).abs() < 1e-5, "{:?}", a.motors);
        }
        // 0.15 of the 0.25 asked was given.
        assert!((a.unallocated_torque.z - 0.10).abs() < 1e-5, "{:?}", a.unallocated_torque);
    }

    #[test]
    fn roll_past_the_bottom_is_given_up_not_thrust_raised() {
        // `AirmodeDisabledReducedThrustAndRoll`-like: a little thrust and a large roll: the low
        // motors would go under 0; with airmode off the roll is given up until they are at 0.
        let (mix, effect) = quad();
        let a = allocate(&mix, &effect, 4, 0, Vec3::new(0.5, 0.0, 0.0), -0.2);
        let lo = a.motors[..4].iter().cloned().fold(1.0f32, f32::min);
        assert!(lo.abs() < 1e-6, "{:?}", a.motors);
        // The mean of the motors is still the thrust asked.
        let mean: f32 = a.motors[..4].iter().sum::<f32>() / 4.0;
        assert!((mean - 0.2).abs() < 1e-5, "{:?}", a.motors);
        assert!(a.unallocated_torque.x > 0.01);
        // With airmode for roll and pitch the thrust is raised instead and the roll is whole.
        let b = allocate(&mix, &effect, 4, 1, Vec3::new(0.5, 0.0, 0.0), -0.2);
        assert!(b.unallocated_torque.x.abs() < 1e-5, "{:?}", b);
        assert!(b.motors[..4].iter().sum::<f32>() / 4.0 > 0.2);
    }
}
