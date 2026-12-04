//! ArduPilot's control maths (`libraries/AP_Math/control.cpp`): the square-root controller and the
//! shaping of a command within limits of velocity, acceleration and jerk.

use glamx::{Vec2, Vec3};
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

// --- Two axes together (north and east) ---

/// A vector no longer than `max` (`Vector2::limit_length`): itself, and whether it was cut.
pub fn limit_length(v: Vec2, max: f32) -> (Vec2, bool) {
    let len = v.length();
    if len > max && is_positive(len) { (v * (max / len), true) } else { (v, false) }
}

/// `Vector2::is_zero`: each part nothing, by `FLT_EPSILON`.
pub fn is_zero_xy(v: Vec2) -> bool {
    is_zero(v.x) && is_zero(v.y)
}

/// [`sqrt_controller`] along a vector error (`control.cpp:582`).
pub fn sqrt_controller_xy(error: Vec2, p: f32, second_ord_lim: f32, dt: f32) -> Vec2 {
    let error_length = error.length();
    if !is_positive(error_length) {
        return Vec2::ZERO;
    }
    error * (sqrt_controller(error_length, p, second_ord_lim, dt) / error_length)
}

/// A velocity a step on at an acceleration, held where a limit says it may not grow
/// (`update_vel_accel`, `control.cpp:36`).
pub fn update_vel_accel(vel: &mut f32, accel: f32, dt: f32, limit: f32, vel_error: f32) {
    let mut delta_vel = accel * dt;
    if is_positive(delta_vel * limit) && is_positive(vel_error * limit) {
        if is_negative(*vel * limit) {
            let most = vel.abs();
            delta_vel = delta_vel.clamp(-most, most);
        } else {
            delta_vel = 0.0;
        }
    }
    *vel += delta_vel;
}

/// A place and its velocity a step on (`update_pos_vel_accel`, `:57`).
pub fn update_pos_vel_accel(pos: &mut f32, vel: &mut f32, accel: f32, dt: f32, limit: f32, pos_error: f32, vel_error: f32) {
    let mut delta_pos = *vel * dt + accel * 0.5 * dt * dt;
    if is_positive(delta_pos * limit) && is_positive(pos_error * limit) {
        delta_pos = 0.0;
    }
    *pos += delta_pos;
    update_vel_accel(vel, accel, dt, limit, vel_error);
}

/// `update_vel_accel` for two axes (`update_vel_accel_xy`, `:76`).
pub fn update_vel_accel_xy(vel: &mut Vec2, accel: Vec2, dt: f32, limit: Vec2, vel_error: Vec2) {
    let mut delta_vel = accel * dt;
    if !is_zero_xy(limit) && !is_zero_xy(delta_vel) && is_positive(delta_vel.dot(limit)) && is_positive(vel_error.dot(limit)) && !is_negative(vel.dot(limit)) {
        delta_vel = Vec2::ZERO;
    }
    *vel += delta_vel;
}

/// `update_pos_vel_accel` for two axes (`update_pos_vel_accel_xy`, `:96`).
pub fn update_pos_vel_accel_xy(pos: &mut Vec2, vel: &mut Vec2, accel: Vec2, dt: f32, limit: Vec2, pos_error: Vec2, vel_error: Vec2) {
    let mut delta_pos = *vel * dt + accel * (0.5 * dt * dt);
    if !is_zero(limit.length_squared()) && is_positive(delta_pos.dot(limit)) && is_positive(pos_error.dot(limit)) {
        delta_pos = Vec2::ZERO;
    }
    *pos += delta_pos;
    update_vel_accel_xy(vel, accel, dt, limit, vel_error);
}

/// An acceleration moved toward `accel_desired` by no more than `jerk_max` a second, as a vector
/// (`shape_accel_xy`, `:138`).
pub fn shape_accel_xy(accel_desired: Vec2, accel: &mut Vec2, jerk_max: f32, dt: f32) {
    if !is_positive(jerk_max) {
        return;
    }
    if is_positive(dt) {
        *accel += limit_length(accel_desired - *accel, jerk_max * dt).0;
    }
}

/// An acceleration held to `accel_max`, across the way it is going before along it
/// (`limit_accel_xy`, `:439`). Whether it was cut.
pub fn limit_accel_xy(vel: Vec2, accel: &mut Vec2, accel_max: f32) -> bool {
    if !is_positive(accel_max) {
        return false;
    }
    if accel.length_squared() > accel_max * accel_max {
        if is_zero_xy(vel) {
            *accel = limit_length(*accel, accel_max).0;
        } else {
            let vel_unit = vel * (1.0 / vel.length());
            let mut accel_dir = vel_unit.dot(*accel);
            let (accel_cross, cut) = limit_length(*accel - vel_unit * accel_dir, accel_max);
            if cut {
                accel_dir = 0.0;
            } else {
                let accel_max_dir = safe_sqrt(accel_max * accel_max - accel_cross.length_squared());
                accel_dir = accel_dir.clamp(-accel_max_dir, accel_max_dir);
            }
            *accel = accel_cross + vel_unit * accel_dir;
        }
        return true;
    }
    false
}

/// An acceleration held to `accel_max`, braking before turning and turning before speeding up
/// (`limit_accel_corner_xy`, `:481`).
pub fn limit_accel_corner_xy(vel: Vec2, accel: &mut Vec2, accel_max: f32) -> bool {
    if !is_positive(accel_max) {
        return false;
    }
    if is_zero_xy(vel) {
        let (a, cut) = limit_length(*accel, accel_max);
        *accel = a;
        return cut;
    }
    *accel = limit_length(*accel, 2.0 * accel_max).0;
    let vel_unit = vel * (1.0 / vel.length());
    let mut accel_dir_scalar = accel.dot(vel_unit);
    let accel_dir = vel_unit * accel_dir_scalar;
    let accel_cross = *accel - accel_dir;
    if is_positive(accel_dir_scalar) {
        let accel_cross_mag = accel_cross.length().min(accel_max);
        let accel_along_max = safe_sqrt(accel_max * accel_max - accel_cross_mag * accel_cross_mag);
        *accel = limit_length(accel_cross, accel_max).0 + limit_length(accel_dir, accel_along_max).0;
        return true;
    }
    accel_dir_scalar = accel_dir_scalar.max(-accel_max);
    let accel_cross_max = safe_sqrt(accel_max * accel_max - accel_dir_scalar * accel_dir_scalar);
    *accel = limit_length(accel_cross, accel_cross_max).0 + vel_unit * accel_dir_scalar;
    true
}

/// [`shape_pos_vel_accel`] for two axes (`shape_pos_vel_accel_xy`, `:346`).
pub fn shape_pos_vel_accel_xy(pos_desired: Vec2, vel_desired: Vec2, accel_desired: Vec2, pos: Vec2, vel: Vec2, accel: &mut Vec2, vel_max: f32, accel_max: f32, jerk_max: f32, dt: f32, limit_total: bool) {
    if is_negative(vel_max) || !is_positive(accel_max) || !is_positive(jerk_max) {
        return;
    }
    let k_v = jerk_max / accel_max;
    let mut vel_corr_cmd = Vec2::ZERO;
    let pos_error = pos_desired - pos;
    let pos_error_length = pos_error.length();
    if is_positive(pos_error_length) {
        let vel_corr_proj = (vel - vel_desired).dot(pos_error) / pos_error_length;
        let mut vel_corr_cmd_length = sqrt_controller(pos_error_length, k_v, accel_max, dt);
        let accel_corr_cmd_length = sqrt_controller_accel(pos_error_length, vel_corr_cmd_length, vel_corr_proj, k_v, accel_max);
        vel_corr_cmd_length += accel_corr_cmd_length / k_v;
        if is_positive(vel_max) {
            vel_corr_cmd_length = vel_corr_cmd_length.clamp(-vel_max, vel_max);
        }
        vel_corr_cmd = pos_error * (vel_corr_cmd_length / pos_error_length);
    }
    let mut vel_target = vel_desired + vel_corr_cmd;
    if limit_total && is_positive(vel_max) {
        vel_target = limit_length(vel_target, vel_max).0;
    }
    let mut accel_target = (vel_target - vel) * k_v;
    limit_accel_corner_xy(vel, &mut accel_target, accel_max);
    accel_target += accel_desired;
    if limit_total {
        accel_target = limit_length(accel_target, accel_max).0;
    }
    shape_accel_xy(accel_target, accel, jerk_max, dt);
}

/// The most speed along a direction that keeps within a speed over the ground, a speed up and a
/// speed down (`kinematic_limit`, `:692`); `direction` north, east, down.
pub fn kinematic_limit(direction: Vec3, max_xy: f32, max_z_neg: f32, max_z_pos: f32) -> f32 {
    if is_zero(direction.length_squared()) || is_zero(max_xy) || is_zero(max_z_pos) || is_zero(max_z_neg) {
        return 0.0;
    }
    let (max_xy, max_z_pos, max_z_neg) = (max_xy.abs(), max_z_pos.abs(), max_z_neg.abs());
    let mut xy = (direction.x * direction.x + direction.y * direction.y).sqrt();
    let mut z = direction.z;
    let length = safe_sqrt(xy * xy + z * z);
    if !is_positive(length) {
        return 0.0;
    }
    xy /= length;
    z /= length;
    if is_zero(xy) {
        return if is_positive(z) { max_z_pos } else { max_z_neg };
    }
    if is_zero(z) {
        return max_xy;
    }
    let slope = z / xy;
    if is_positive(slope) {
        if slope.abs() < max_z_pos / max_xy {
            return max_xy / xy;
        }
        return (max_z_pos / z).abs();
    }
    if slope.abs() < max_z_neg / max_xy {
        return max_xy / xy;
    }
    (max_z_neg / z).abs()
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

    #[test]
    fn a_place_asked_is_approached_within_its_jerk_on_two_axes() {
        // From rest, asked a place 5 m north with an acceleration limit of 2.5 m/s^2 and a jerk of
        // 5: the first step's acceleration is a step of the jerk north, 5 * 0.0025 = 0.0125, and
        // nothing east.
        let mut accel = Vec2::ZERO;
        shape_pos_vel_accel_xy(Vec2::new(5.0, 0.0), Vec2::ZERO, Vec2::ZERO, Vec2::ZERO, Vec2::ZERO, &mut accel, 10.0, 2.5, 5.0, 0.0025, false);
        assert!((accel.x - 0.0125).abs() < 1e-7 && accel.y == 0.0, "{accel:?}");
        // Flown on: it arrives and stops, never faster than its speed limit.
        let (mut pos, mut vel, mut accel, mut fastest) = (Vec2::ZERO, Vec2::ZERO, Vec2::ZERO, 0.0f32);
        for _ in 0..(12.0 / 0.0025) as usize {
            update_pos_vel_accel_xy(&mut pos, &mut vel, accel, 0.0025, Vec2::ZERO, Vec2::ZERO, Vec2::ZERO);
            shape_pos_vel_accel_xy(Vec2::new(5.0, 0.0), Vec2::ZERO, Vec2::ZERO, pos, vel, &mut accel, 1.5, 2.5, 5.0, 0.0025, false);
            fastest = fastest.max(vel.length());
        }
        assert!((pos.x - 5.0).abs() < 0.01 && vel.length() < 0.01 && fastest < 1.55, "{pos:?} {vel:?} {fastest}");
    }

    #[test]
    fn an_acceleration_is_cut_across_before_along_and_a_step_is_held_at_a_limit() {
        // Going north, asked 3 north and 4 east of acceleration with 2.5 allowed: all of the 2.5
        // goes east (across), none north.
        let mut accel = Vec2::new(3.0, 4.0);
        assert!(limit_accel_xy(Vec2::new(1.0, 0.0), &mut accel, 2.5));
        assert!(accel.x.abs() < 1e-6 && (accel.y - 2.5).abs() < 1e-6, "{accel:?}");
        // A velocity that a limit says may not grow that way does not.
        let mut vel = 1.0;
        update_vel_accel(&mut vel, 2.0, 0.1, 1.0, 0.5);
        assert_eq!(vel, 1.0);
        update_vel_accel(&mut vel, -2.0, 0.1, 1.0, 0.5);
        assert!((vel - 0.8).abs() < 1e-6);
    }

    #[test]
    fn the_most_speed_along_a_direction_keeps_each_of_its_parts() {
        // 10 m/s over the ground, 1.5 down, 2.5 up. Level: 10. Straight down: 1.5. Up at 45
        // degrees: the climb's 2.5 over its sine, 3.54.
        assert_eq!(kinematic_limit(Vec3::new(1.0, 0.0, 0.0), 10.0, 2.5, 1.5), 10.0);
        assert_eq!(kinematic_limit(Vec3::new(0.0, 0.0, 1.0), 10.0, 2.5, 1.5), 1.5);
        assert!((kinematic_limit(Vec3::new(1.0, 0.0, -1.0), 10.0, 2.5, 1.5) - 3.5355).abs() < 1e-3);
    }
}
