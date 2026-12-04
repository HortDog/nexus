//! ArduPilot's control maths (`libraries/AP_Math/control.cpp`): the square-root controller and the
//! shaping of a command within limits of velocity, acceleration and jerk.

#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// `FLT_EPSILON`: ArduPilot's `is_zero`, `is_positive` and `is_negative` are by it
/// (`AP_Math.h`), so that a number of rounding's size is nothing.
pub const EPS: f32 = 1.1920929e-7;

pub fn is_zero(x: f32) -> bool {
    x.abs() < EPS
}

pub fn is_positive(x: f32) -> bool {
    x >= EPS
}

pub fn is_negative(x: f32) -> bool {
    x <= -EPS
}

/// An angle held to minus pi to pi (`wrap_PI`).
pub fn wrap_pi(angle: f32) -> f32 {
    let two_pi = 2.0 * core::f32::consts::PI;
    let mut a = angle % two_pi;
    if a < 0.0 {
        a += two_pi;
    }
    if a > core::f32::consts::PI {
        a -= two_pi;
    }
    a
}

fn safe_sqrt(x: f32) -> f32 {
    if x > 0.0 { x.sqrt() } else { 0.0 }
}

/// The rate that closes `error` with a gain `p` near it and no more than a deceleration of
/// `second_ord_lim` far from it (`sqrt_controller`, `control.cpp:544`): linear within
/// `second_ord_lim / p^2`, a square root beyond, and never more than closes the error in one `dt`.
pub fn sqrt_controller(error: f32, p: f32, second_ord_lim: f32, dt: f32) -> f32 {
    let correction_rate = if is_negative(second_ord_lim) || is_zero(second_ord_lim) {
        error * p
    } else if is_zero(p) {
        if is_positive(error) {
            safe_sqrt(2.0 * second_ord_lim * error)
        } else if is_negative(error) {
            -safe_sqrt(2.0 * second_ord_lim * (-error))
        } else {
            0.0
        }
    } else {
        let linear_dist = second_ord_lim / (p * p);
        if error > linear_dist {
            safe_sqrt(2.0 * second_ord_lim * (error - (linear_dist / 2.0)))
        } else if error < -linear_dist {
            -safe_sqrt(2.0 * second_ord_lim * (-error - (linear_dist / 2.0)))
        } else {
            error * p
        }
    };
    if is_positive(dt) {
        let most = error.abs() / dt;
        correction_rate.clamp(-most, most)
    } else {
        correction_rate
    }
}

/// The error that gives `output` from [`sqrt_controller`] (`inv_sqrt_controller`, `:599`).
pub fn inv_sqrt_controller(output: f32, p: f32, d_max: f32) -> f32 {
    if is_positive(d_max) && is_zero(p) {
        return (output * output) / (2.0 * d_max);
    }
    if (is_negative(d_max) || is_zero(d_max)) && !is_zero(p) {
        return output / p;
    }
    if (is_negative(d_max) || is_zero(d_max)) && is_zero(p) {
        return 0.0;
    }
    let linear_velocity = d_max / p;
    if output.abs() < linear_velocity {
        return output / p;
    }
    let linear_dist = d_max / (p * p);
    let stopping_dist = (linear_dist * 0.5) + (output * output) / (2.0 * d_max);
    if is_positive(output) { stopping_dist } else { -stopping_dist }
}

/// The acceleration that goes with [`sqrt_controller`]'s rate while the state moves at
/// `rate_state` (`sqrt_controller_accel`, `:642`).
pub fn sqrt_controller_accel(error: f32, rate_cmd: f32, rate_state: f32, p: f32, second_ord_lim: f32) -> f32 {
    if !is_positive(rate_cmd * rate_state) {
        return 0.0;
    }
    if !is_positive(second_ord_lim) {
        return -p * rate_state;
    }
    if !is_positive(p) {
        if is_zero(rate_cmd) {
            return 0.0;
        }
        return -(second_ord_lim / rate_cmd.abs()) * rate_state;
    }
    let linear_dist = second_ord_lim / (p * p);
    if error.abs() <= linear_dist {
        return -p * rate_state;
    }
    if is_zero(rate_cmd) {
        return 0.0;
    }
    -(second_ord_lim / rate_cmd.abs()) * rate_state
}

/// An acceleration moved toward `accel_desired` by no more than `jerk_max` a second
/// (`shape_accel`, `:117`).
pub fn shape_accel(accel_desired: f32, accel: &mut f32, jerk_max: f32, dt: f32) {
    if !is_positive(jerk_max) {
        return;
    }
    if is_positive(dt) {
        let accel_delta = (accel_desired - *accel).clamp(-jerk_max * dt, jerk_max * dt);
        *accel += accel_delta;
    }
}

/// The acceleration that brings `pos` and `vel` to `pos_desired` and `vel_desired` within the
/// limits given (`shape_pos_vel_accel`, `:259`): the velocity that closes the place's error by the
/// square-root controller, with its acceleration, held to `vel_min` and `vel_max` where they are
/// set; the acceleration that gives that velocity, held to `accel_min` and `accel_max`; and that
/// approached at no more than `jerk_max`.
pub fn shape_pos_vel_accel(pos_desired: f32, vel_desired: f32, accel_desired: f32, pos: f32, vel: f32, accel: &mut f32, vel_min: f32, vel_max: f32, accel_min: f32, accel_max: f32, jerk_max: f32, dt: f32, limit_total: bool) {
    if is_positive(vel_min) || is_negative(vel_max) || !is_negative(accel_min) || !is_positive(accel_max) || !is_positive(jerk_max) {
        return;
    }
    let pos_error = pos_desired - pos;
    let accel_lim = if is_positive(pos_error) { -accel_min } else { accel_max };
    let k_v = jerk_max / accel_lim;
    let vel_corr = vel - vel_desired;
    let mut vel_corr_cmd = sqrt_controller(pos_error, k_v, accel_lim, dt);
    let accel_corr_cmd = sqrt_controller_accel(pos_error, vel_corr_cmd, vel_corr, k_v, accel_lim);
    vel_corr_cmd += accel_corr_cmd / k_v;
    if is_negative(vel_min) {
        vel_corr_cmd = vel_corr_cmd.max(vel_min);
    }
    if is_positive(vel_max) {
        vel_corr_cmd = vel_corr_cmd.min(vel_max);
    }
    let mut vel_target = vel_desired + vel_corr_cmd;
    if limit_total {
        if is_negative(vel_min) {
            vel_target = vel_target.max(vel_min);
        }
        if is_positive(vel_max) {
            vel_target = vel_target.min(vel_max);
        }
    }
    let mut accel_target = ((vel_target - vel) * k_v).clamp(accel_min, accel_max);
    accel_target += accel_desired;
    if limit_total {
        accel_target = accel_target.clamp(accel_min, accel_max);
    }
    shape_accel(accel_target, accel, jerk_max, dt);
}

/// [`shape_pos_vel_accel`] for an angle: the angle asked taken the short way round
/// (`shape_angle_vel_accel`, `:423`).
pub fn shape_angle_vel_accel(angle_desired: f32, angle_vel_desired: f32, angle_accel_desired: f32, angle: f32, angle_vel: f32, angle_accel: &mut f32, angle_vel_min: f32, angle_vel_max: f32, angle_accel_max: f32, angle_jerk_max: f32, dt: f32, limit_total: bool) {
    let angle_desired_wrapped = angle + wrap_pi(angle_desired - angle);
    shape_pos_vel_accel(angle_desired_wrapped, angle_vel_desired, angle_accel_desired, angle, angle_vel, angle_accel, angle_vel_min, angle_vel_max, -angle_accel_max, angle_accel_max, angle_jerk_max, dt, limit_total);
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    #[test]
    fn the_square_root_controller_is_linear_near_and_a_root_far() {
        // p 4.5, a limit of 9.6 rad/s^2 (ArduCopter's roll: half of 1 100 degrees/s^2): linear
        // within 9.6 / 20.25 = 0.474 rad. An error of 0.1: 0.45 rad/s. An error of 1:
        // sqrt(2 * 9.6 * (1 - 0.237)) = 3.827 rad/s.
        assert!((sqrt_controller(0.1, 4.5, 9.6, 0.0025) - 0.45).abs() < 1e-6);
        assert!((sqrt_controller(1.0, 4.5, 9.6, 0.0025) - 3.8275).abs() < 1e-3);
        assert!((sqrt_controller(-1.0, 4.5, 9.6, 0.0025) + 3.8275).abs() < 1e-3);
        // Never more than closes the error in a step.
        assert!((sqrt_controller(0.001, 4.5, 9.6, 1.0) - 0.001).abs() < 1e-9);
        // And its inverse.
        assert!((inv_sqrt_controller(3.8275, 4.5, 9.6) - 1.0).abs() < 1e-3);
        assert!((inv_sqrt_controller(0.45, 4.5, 9.6) - 0.1).abs() < 1e-6);
    }

    #[test]
    fn an_angle_asked_is_approached_within_its_jerk() {
        // From rest, asked 0.35 rad with an acceleration limit of 19.2 rad/s^2 and a jerk of
        // 19.2 / 0.1: the first step's acceleration is a step of the jerk, 192 * 0.0025 = 0.48.
        let mut accel = 0.0;
        shape_angle_vel_accel(0.35, 0.0, 0.0, 0.0, 0.0, &mut accel, 0.0, 0.0, 19.2, 192.0, 0.0025, true);
        assert!((accel - 0.48).abs() < 1e-6, "{accel}");
        // Wrapped the short way: 6 rad asked from 0 is -0.283 rad away.
        let mut accel = 0.0;
        shape_angle_vel_accel(6.0, 0.0, 0.0, 0.0, 0.0, &mut accel, 0.0, 0.0, 19.2, 192.0, 0.0025, true);
        assert!(accel < 0.0);
        assert!((wrap_pi(6.0) + 0.28319).abs() < 1e-4 && (wrap_pi(-4.0) - 2.28319).abs() < 1e-4);
    }
}
