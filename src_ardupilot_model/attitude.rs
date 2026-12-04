//! The attitude controller: ArduPilot's `AC_AttitudeControl`
//! (`libraries/AC_AttitudeControl/AC_AttitudeControl.cpp`) for the two entries GUIDED flies a
//! `SET_ATTITUDE_TARGET` by, and what `AC_AttitudeControl_Multi` does with the throttle
//! (`AC_AttitudeControl_Multi.cpp`).
//!
//! It keeps an attitude target of its own and moves it toward what is asked within limits of
//! angular acceleration and jerk (its "input shaping"); the body rates it asks of the rate
//! controllers are those that close the vehicle's error from the target, by a square-root
//! controller, with the target's own rate fed forward.

use crate::control::{inv_sqrt_controller, is_positive, is_zero, shape_angle_vel_accel, sqrt_controller, wrap_pi};
use crate::motors::MotorState;
use glamx::{Quat, Vec3};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// The thrust's error, 30 degrees, past which the yaw correction is given up for the thrust's
/// (`AC_ATTITUDE_THRUST_ERROR_ANGLE_RAD`, `AC_AttitudeControl.h:29`).
const THRUST_ERROR_ANGLE: f32 = 30.0 * core::f32::consts::PI / 180.0;
/// The most heading error acted on, 45 degrees (`AC_ATTITUDE_YAW_MAX_ERROR_ANGLE_RAD`, `:30`).
const YAW_MAX_ERROR_ANGLE: f32 = 45.0 * core::f32::consts::PI / 180.0;
/// The square-root controller's acceleration is half the axis's limit, held to these, degrees/s^2
/// (`AC_ATTITUDE_ACCEL_RP_CONTROLLER_MIN_RADSS` and its fellows, `:17` to `:20`).
const ACCEL_RP_MIN: f32 = 40.0 * core::f32::consts::PI / 180.0;
const ACCEL_RP_MAX: f32 = 720.0 * core::f32::consts::PI / 180.0;
const ACCEL_Y_MIN: f32 = 10.0 * core::f32::consts::PI / 180.0;
const ACCEL_Y_MAX: f32 = 120.0 * core::f32::consts::PI / 180.0;
/// The throttle over which no lean is allowed for the height's sake
/// (`AC_ATTITUDE_CONTROL_ANGLE_LIMIT_THROTTLE_MAX`, `:35`).
const ANGLE_LIMIT_THROTTLE_MAX: f32 = 0.8;
/// The most the throttle's mix may be (`AC_ATTITUDE_CONTROL_MAX`, `:42`).
const THR_MIX_MOST: f32 = 5.0;

/// The attitude controller's parameters, each by ArduPilot's own (`ATC_`).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct AttParams {
    /// The angle gains (`ATC_ANG_RLL_P`, `ATC_ANG_PIT_P`, `ATC_ANG_YAW_P`), and the time constant
    /// of the shaping of an angle asked, s (`ATC_INPUT_TC`).
    pub angle_p: Vec3,
    pub input_tc: f32,
    /// The most angular acceleration, rad/s^2 (`ATC_ACC_R_MAX`, `ATC_ACC_P_MAX`, `ATC_ACC_Y_MAX`,
    /// which are in degrees), and the time constant of the shaping of a roll or pitch rate asked, s
    /// (ArduCopter gives it `ACRO_RP_RATE_TC`, `mode.cpp:461`; 0 is ten steps).
    pub accel_max: Vec3,
    pub rate_rp_tc: f32,
    /// The most body rate, rad/s; 0 is no limit (`ATC_RATE_R_MAX`, `_P_`, `_Y_`, in degrees). And
    /// the time constant of the shaping of the yaw (ArduCopter gives it `PILOT_Y_RATE_TC`, `:463`).
    pub ang_vel_max: Vec3,
    pub rate_y_tc: f32,
    /// 1 if what is asked is shaped and its rate fed forward (`ATC_RATE_FF_ENAB`); 1 if the angle
    /// error is closed by the square-root controller (ArduCopter's is); 1 if the throttle is
    /// raised for the lean (`ATC_ANGLE_BOOST`).
    pub rate_ff_enabled: u32,
    pub use_sqrt_controller: u32,
    pub angle_boost: u32,
    /// The most yaw rate asked while a heading is flown to, rad/s (`get_slew_yaw_max_rads`,
    /// `AC_AttitudeControl.cpp:211`: `ATC_RATE_WPY_MAX`, and no more than `ATC_RATE_Y_MAX` if that
    /// is set).
    pub slew_yaw_max: f32,
    /// The time constant of the lean allowed for the height's sake, s (`ATC_ANG_LIM_TC`); the
    /// throttle's mix at its least and its most (`ATC_THR_MIX_MIN`, `ATC_THR_MIX_MAX`); and the
    /// yaw rate controller's P (`ATC_RAT_YAW_P`), which the most heading error is from.
    pub angle_limit_tc: f32,
    pub thr_mix_min: f32,
    pub thr_mix_max: f32,
    pub yaw_rate_kp: f32,
}

/// The attitude controller's state.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct AttState {
    /// Its attitude target (`_attitude_target`).
    pub attitude_target: Quat,
    /// The target's rate, in the target's own axes (`_ang_vel_target_rads`), and the vehicle's lean
    /// (`_thrust_angle_rad`).
    pub ang_vel_target: Vec3,
    pub thrust_angle: f32,
    /// The target's angular acceleration (`_ang_accel_target_rads`), and the thrust's error
    /// (`_thrust_error_angle_rad`).
    pub ang_accel_target: Vec3,
    pub thrust_error_angle: f32,
    /// The body rates asked of the rate controllers (`_ang_vel_body_rads`), and how much of the
    /// yaw's feed-forward is given (`_feedforward_scalar`).
    pub ang_vel_body: Vec3,
    pub feedforward_scalar: f32,
    /// The throttle asked before any boost (`_throttle_in`); the lean allowed for the height's sake
    /// (`_althold_lean_angle_max_rad`); the throttle's mix and what it is going to
    /// (`_throttle_rpy_mix`, `_throttle_rpy_mix_desired`).
    pub throttle_in: f32,
    pub althold_lean_angle_max: f32,
    pub throttle_rpy_mix: f32,
    pub throttle_rpy_mix_desired: f32,
}

impl AttState {
    /// Its target the attitude it has, at rest, at a throttle of `throttle`, the mix at its
    /// default (`AC_ATTITUDE_CONTROL_THR_MIX_DEFAULT`, 0.5).
    pub fn holding(attitude: Quat, throttle: f32) -> AttState {
        AttState {
            attitude_target: attitude,
            ang_vel_target: Vec3::ZERO,
            thrust_angle: 0.0,
            ang_accel_target: Vec3::ZERO,
            thrust_error_angle: 0.0,
            ang_vel_body: Vec3::ZERO,
            feedforward_scalar: 1.0,
            throttle_in: throttle,
            althold_lean_angle_max: 0.0,
            throttle_rpy_mix: 0.5,
            throttle_rpy_mix_desired: 0.5,
        }
    }
}

/// A rotation from the vector whose direction is its axis and whose length its angle
/// (`QuaternionT::from_axis_angle`, `quaternion.cpp:454`).
pub fn from_rotation_vector(v: Vec3) -> Quat {
    let theta = v.length();
    if is_zero(theta) {
        return Quat::IDENTITY;
    }
    from_axis_angle(v * (1.0 / theta), theta)
}

/// A rotation of `theta` about a unit `axis` (`:469`).
pub fn from_axis_angle(axis: Vec3, theta: f32) -> Quat {
    if is_zero(theta) {
        return Quat::IDENTITY;
    }
    let st2 = (0.5 * theta).sin();
    Quat::from_xyzw(axis.x * st2, axis.y * st2, axis.z * st2, (0.5 * theta).cos())
}

/// A rotation as the vector whose direction is its axis and whose length its angle, the angle
/// held to minus pi to pi (`QuaternionT::to_axis_angle`, `:497`).
pub fn to_rotation_vector(q: Quat) -> Vec3 {
    let v = Vec3::new(q.x, q.y, q.z);
    let l = v.length();
    if is_zero(l) { v } else { v * (wrap_pi(2.0 * l.atan2(q.w)) / l) }
}

/// The body rates held to the most allowed (`AC_AttitudeControl::ang_vel_limit`,
/// `AC_AttitudeControl.cpp:1206`): roll and pitch together as a vector if both have a limit.
pub fn ang_vel_limit(rates: Vec3, most: Vec3) -> Vec3 {
    let mut r = rates;
    if is_zero(most.x) || is_zero(most.y) {
        if !is_zero(most.x) {
            r.x = r.x.clamp(-most.x, most.x);
        }
        if !is_zero(most.y) {
            r.y = r.y.clamp(-most.y, most.y);
        }
    } else {
        let (x, y) = (r.x / most.x, r.y / most.y);
        let length = (x * x + y * y).sqrt();
        if length > 1.0 {
            r.x = x * most.x / length;
            r.y = y * most.y / length;
        }
    }
    if !is_zero(most.z) {
        r.z = r.z.clamp(-most.z, most.z);
    }
    r
}

/// A rate and an acceleration of the target a step on, for an angle's error or a rate asked
/// (`AC_AttitudeControl::attitude_command_model`, `:1108`): shaped within `accel_max` and a jerk
/// of `accel_max / input_tc`; with no time constant, ten steps.
fn attitude_command_model(error_angle: f32, desired_ang_vel: f32, target_ang_vel: f32, target_ang_accel: f32, max_ang_vel: f32, accel_max: f32, input_tc: f32, dt: f32) -> (f32, f32) {
    if !is_positive(dt) {
        return (target_ang_vel, target_ang_accel);
    }
    let accel_max = if is_positive(accel_max) { accel_max } else { 1800.0 * core::f32::consts::PI / 180.0 };
    let input_tc = if is_positive(input_tc) { input_tc } else { dt * 10.0 };
    let mut accel = target_ang_accel;
    shape_angle_vel_accel(error_angle, desired_ang_vel, 0.0, 0.0, target_ang_vel, &mut accel, -max_ang_vel, max_ang_vel, accel_max, accel_max / input_tc, dt, true);
    (target_ang_vel + accel * dt, accel)
}

/// The target turned by its rate for a step (`update_attitude_target`, `:979`).
fn update_attitude_target(s: &mut AttState, dt: f32) {
    s.attitude_target = (s.attitude_target * from_rotation_vector(s.ang_vel_target * dt)).normalize();
}

/// An attitude asked (`desired`: the body's axes to north, east, down) with a body rate along it:
/// `AC_AttitudeControl::input_quaternion` (`:344`), GUIDED's for a `SET_ATTITUDE_TARGET` with an
/// attitude. The target's rate is shaped toward closing its error from what is asked, roll and
/// pitch by `input_tc` and yaw by `rate_y_tc`; then [`attitude_controller_run_quat`]. Returns what
/// is asked, turned by its own rate for a step, as ArduPilot leaves it for the next.
pub fn input_quaternion(p: &AttParams, s: &mut AttState, desired: Quat, ang_vel_body: Vec3, attitude_body: Quat, gyro: Vec3, dt: f32) -> Quat {
    update_attitude_target(s, dt);
    let ang_vel_body = ang_vel_limit(ang_vel_body, p.ang_vel_max);
    let ang_vel_target = desired * ang_vel_body;
    if p.rate_ff_enabled != 0 {
        let e = to_rotation_vector(s.attitude_target.inverse() * desired);
        let (vx, ax) = attitude_command_model(wrap_pi(e.x), 0.0, s.ang_vel_target.x, s.ang_accel_target.x, p.ang_vel_max.x, p.accel_max.x, p.input_tc, dt);
        let (vy, ay) = attitude_command_model(wrap_pi(e.y), 0.0, s.ang_vel_target.y, s.ang_accel_target.y, p.ang_vel_max.y, p.accel_max.y, p.input_tc, dt);
        let (vz, az) = attitude_command_model(wrap_pi(e.z), 0.0, s.ang_vel_target.z, s.ang_accel_target.z, p.ang_vel_max.z, p.accel_max.z, p.rate_y_tc, dt);
        s.ang_vel_target = Vec3::new(vx, vy, vz);
        s.ang_accel_target = Vec3::new(ax, ay, az);
    } else {
        s.attitude_target = desired;
        s.ang_vel_target = ang_vel_target;
    }
    let desired = (desired * from_rotation_vector(ang_vel_target * dt)).normalize();
    attitude_controller_run_quat(p, s, attitude_body, gyro, dt);
    desired
}

/// Body rates asked: `AC_AttitudeControl::input_rate_bf_roll_pitch_yaw_rads` (`:609`), GUIDED's
/// for a `SET_ATTITUDE_TARGET` with rates. The target's rate is shaped toward the rates asked (so
/// that the target turns at them), roll and pitch by `rate_rp_tc` and yaw by `rate_y_tc`; then
/// [`attitude_controller_run_quat`]: the vehicle is held to an attitude that turns, not to a rate.
pub fn input_rate_bf(p: &AttParams, s: &mut AttState, rates: Vec3, attitude_body: Quat, gyro: Vec3, dt: f32) {
    update_attitude_target(s, dt);
    if p.rate_ff_enabled != 0 {
        let (vx, ax) = attitude_command_model(0.0, rates.x, s.ang_vel_target.x, s.ang_accel_target.x, 0.0, p.accel_max.x, p.rate_rp_tc, dt);
        let (vy, ay) = attitude_command_model(0.0, rates.y, s.ang_vel_target.y, s.ang_accel_target.y, 0.0, p.accel_max.y, p.rate_rp_tc, dt);
        let (vz, az) = attitude_command_model(0.0, rates.z, s.ang_vel_target.z, s.ang_accel_target.z, 0.0, p.accel_max.z, p.rate_y_tc, dt);
        s.ang_vel_target = Vec3::new(vx, vy, vz);
        s.ang_accel_target = Vec3::new(ax, ay, az);
    } else {
        s.attitude_target = (s.attitude_target * from_rotation_vector(rates * dt)).normalize();
        s.ang_vel_target = Vec3::ZERO;
        s.ang_accel_target = Vec3::ZERO;
    }
    attitude_controller_run_quat(p, s, attitude_body, gyro, dt);
}

/// A rotation's roll, pitch and yaw (`QuaternionT::to_euler`, `quaternion.cpp:587` to `:604`).
pub fn to_euler(q: Quat) -> Vec3 {
    Vec3::new(
        (2.0 * (q.w * q.x + q.y * q.z)).atan2(1.0 - 2.0 * (q.x * q.x + q.y * q.y)),
        (2.0 * (q.w * q.y - q.z * q.x)).clamp(-1.0, 1.0).asin(),
        (2.0 * (q.w * q.z + q.x * q.y)).atan2(1.0 - 2.0 * (q.y * q.y + q.z * q.z)),
    )
}

/// The attitude whose thrust is along `thrust_vector` (north, east, down; up is -z) at a heading
/// (`attitude_from_thrust_vector`, `AC_AttitudeControl.cpp:947`): the lean that takes up to the
/// vector, after the turn to the heading.
pub fn attitude_from_thrust_vector(thrust_vector: Vec3, heading: f32) -> Quat {
    let up = Vec3::new(0.0, 0.0, -1.0);
    let thrust = if is_zero(thrust_vector.length_squared()) { up } else { thrust_vector * (1.0 / thrust_vector.length()) };
    let mut cross = up.cross(thrust);
    let angle = up.dot(thrust).clamp(-1.0, 1.0).acos();
    let length = cross.length();
    if is_zero(length) || is_zero(angle) {
        cross = up;
    } else {
        cross *= 1.0 / length;
    }
    from_axis_angle(cross, angle) * from_axis_angle(Vec3::new(0.0, 0.0, 1.0), heading)
}

/// A thrust direction and a heading asked, with a heading rate along it:
/// `AC_AttitudeControl::input_thrust_vector_heading_rad` (`:890`), GUIDED's for a place flown
/// (the position controller's thrust vector, and the heading the setpoint gives). The target's
/// rate is shaped toward closing its error from that attitude, the lean first and the heading
/// after ([`thrust_vector_rotation_angles`]): roll and pitch by `input_tc`, the yaw by `rate_y_tc`
/// and no faster than `slew_yaw_max`; then [`attitude_controller_run_quat`].
pub fn input_thrust_vector_heading(p: &AttParams, s: &mut AttState, thrust_vector: Vec3, heading: f32, heading_rate: f32, attitude_body: Quat, gyro: Vec3, dt: f32) {
    update_attitude_target(s, dt);
    let desired = attitude_from_thrust_vector(thrust_vector, heading);
    if p.rate_ff_enabled != 0 {
        let (_, e, _, _) = thrust_vector_rotation_angles(desired, s.attitude_target);
        let (vx, ax) = attitude_command_model(e.x, 0.0, s.ang_vel_target.x, s.ang_accel_target.x, p.ang_vel_max.x, p.accel_max.x, p.input_tc, dt);
        let (vy, ay) = attitude_command_model(e.y, 0.0, s.ang_vel_target.y, s.ang_accel_target.y, p.ang_vel_max.y, p.accel_max.y, p.input_tc, dt);
        let (vz, az) = attitude_command_model(e.z, heading_rate, s.ang_vel_target.z, s.ang_accel_target.z, p.slew_yaw_max, p.accel_max.z, p.rate_y_tc, dt);
        s.ang_vel_target = Vec3::new(vx, vy, vz);
        s.ang_accel_target = Vec3::new(ax, ay, az);
    } else {
        s.attitude_target = desired;
        s.ang_vel_target = Vec3::ZERO;
        s.ang_accel_target = Vec3::ZERO;
    }
    attitude_controller_run_quat(p, s, attitude_body, gyro, dt);
}

/// The two rotations that take the vehicle to the target, the thrust's first and then the
/// heading's (`thrust_vector_rotation_angles`, `:1056`): the first as a quaternion, the error as a
/// vector (the thrust's in x and y, the heading's in z), the vehicle's lean and the angle between
/// its thrust and the target's.
fn thrust_vector_rotation_angles(attitude_target: Quat, attitude_body: Quat) -> (Quat, Vec3, f32, f32) {
    let up = Vec3::new(0.0, 0.0, -1.0);
    let att_target_thrust_vec = attitude_target * up;
    let att_body_thrust_vec = attitude_body * up;
    let thrust_angle = up.dot(att_body_thrust_vec).clamp(-1.0, 1.0).acos();
    let mut thrust_vec_cross = att_body_thrust_vec.cross(att_target_thrust_vec);
    let thrust_error_angle = att_body_thrust_vec.dot(att_target_thrust_vec).clamp(-1.0, 1.0).acos();
    let length = thrust_vec_cross.length();
    if is_zero(length) || is_zero(thrust_error_angle) {
        thrust_vec_cross = up;
    } else {
        thrust_vec_cross *= 1.0 / length;
    }
    // The axis was found in the world's frame: in the body's.
    thrust_vec_cross = attitude_body.inverse() * thrust_vec_cross;
    let thrust_vector_correction = from_axis_angle(thrust_vec_cross, thrust_error_angle);
    let rotation = to_rotation_vector(thrust_vector_correction);
    // What is left once the thrust is right: the heading's.
    let heading = to_rotation_vector(thrust_vector_correction.inverse() * attitude_body.inverse() * attitude_target);
    (thrust_vector_correction, Vec3::new(rotation.x, rotation.y, heading.z), thrust_angle, thrust_error_angle)
}

/// The error to the target with the heading's held to what would not saturate the yaw
/// (`thrust_heading_rotation_angles`, `:1033`): past that the target itself is brought back.
fn thrust_heading_rotation_angles(p: &AttParams, attitude_target: &mut Quat, attitude_body: Quat) -> (Vec3, f32, f32) {
    let (correction, mut error, thrust_angle, thrust_error_angle) = thrust_vector_rotation_angles(*attitude_target, attitude_body);
    let heading_accel_max = (p.accel_max.z / 2.0).clamp(ACCEL_Y_MIN, ACCEL_Y_MAX);
    if !is_zero(p.yaw_rate_kp) {
        let heading_error_max = inv_sqrt_controller(1.0 / p.yaw_rate_kp, p.angle_p.z, heading_accel_max).min(YAW_MAX_ERROR_ANGLE);
        if !is_zero(p.angle_p.z) && error.z.abs() > heading_error_max {
            error.z = wrap_pi(error.z).clamp(-heading_error_max, heading_error_max);
            *attitude_target = attitude_body * correction * from_rotation_vector(Vec3::new(0.0, 0.0, error.z));
        }
    }
    (error, thrust_angle, thrust_error_angle)
}

/// The body rates that close an error (`update_ang_vel_target_from_att_error`, `:1345`): each
/// axis by the square-root controller, its acceleration half the axis's limit.
fn ang_vel_from_att_error(p: &AttParams, error: Vec3, dt: f32) -> Vec3 {
    let axis = |e: f32, kp: f32, accel_max: f32, lo: f32, hi: f32| {
        if p.use_sqrt_controller != 0 && !is_zero(accel_max) { sqrt_controller(e, kp, (accel_max / 2.0).clamp(lo, hi), dt) } else { kp * e }
    };
    Vec3::new(
        axis(error.x, p.angle_p.x, p.accel_max.x, ACCEL_RP_MIN, ACCEL_RP_MAX),
        axis(error.y, p.angle_p.y, p.accel_max.y, ACCEL_RP_MIN, ACCEL_RP_MAX),
        axis(error.z, p.angle_p.z, p.accel_max.z, ACCEL_Y_MIN, ACCEL_Y_MAX),
    )
}

/// The body rates asked of the rate controllers, for the vehicle's attitude and gyro now
/// (`attitude_controller_run_quat`, `:989`): those that close its error from the target, with the
/// target's own rate fed forward (in the body's axes). With the thrust more than 30 degrees out
/// the yaw's feed-forward is faded, and past 60 the yaw is left as the gyro has it.
pub fn attitude_controller_run_quat(p: &AttParams, s: &mut AttState, attitude_body: Quat, gyro: Vec3, dt: f32) {
    let mut target = s.attitude_target;
    let (error, thrust_angle, thrust_error_angle) = thrust_heading_rotation_angles(p, &mut target, attitude_body);
    s.attitude_target = target;
    s.thrust_angle = thrust_angle;
    s.thrust_error_angle = thrust_error_angle;
    let mut rates = ang_vel_limit(ang_vel_from_att_error(p, error, dt), p.ang_vel_max);
    let feedforward = (attitude_body.inverse() * s.attitude_target) * s.ang_vel_target;
    s.feedforward_scalar = 1.0;
    if thrust_error_angle > THRUST_ERROR_ANGLE * 2.0 {
        rates.z = gyro.z;
    } else if thrust_error_angle > THRUST_ERROR_ANGLE {
        s.feedforward_scalar = 1.0 - (thrust_error_angle - THRUST_ERROR_ANGLE) / THRUST_ERROR_ANGLE;
        rates.x += feedforward.x * s.feedforward_scalar;
        rates.y += feedforward.y * s.feedforward_scalar;
        rates.z += feedforward.z;
        rates.z = gyro.z * (1.0 - s.feedforward_scalar) + rates.z * s.feedforward_scalar;
    } else {
        rates += feedforward;
    }
    s.ang_vel_body = rates;
}

/// The throttle given to the motors (`AC_AttitudeControl_Multi::set_throttle_out`,
/// `AC_AttitudeControl_Multi.cpp:349`): raised for the vehicle's lean if `apply_angle_boost`
/// (`get_throttle_boosted`, `:373`: over the cosine of the lean, and to nothing as it goes past 84
/// degrees), with the most the average of the motors may be raised to for the attitude's sake
/// (`get_throttle_avg_max`, `:394`: the throttle, or a mix of it and the hover throttle if that is
/// more), and the lean allowed for the height's sake a step on (`update_althold_lean_angle_max`,
/// `:334`).
pub fn set_throttle_out(p: &AttParams, s: &mut AttState, m: &mut MotorState, throttle_hover: f32, throttle_in: f32, apply_angle_boost: bool, filter_cutoff: f32, attitude_body: Quat, dt: f32) {
    s.throttle_in = throttle_in;
    // The motors' most throttle is 1 (no current limit).
    let lean_max = (throttle_in / ANGLE_LIMIT_THROTTLE_MAX).clamp(0.0, 1.0).acos();
    s.althold_lean_angle_max += (dt / (dt + p.angle_limit_tc)) * (lean_max - s.althold_lean_angle_max);
    m.throttle_cutoff = filter_cutoff;
    let throttle = if apply_angle_boost && p.angle_boost != 0 {
        // The cosine of the lean: the body's down axis along the world's.
        let cos_tilt = 1.0 - 2.0 * (attitude_body.x * attitude_body.x + attitude_body.y * attitude_body.y);
        let inverted_factor = (10.0 * cos_tilt).clamp(0.0, 1.0);
        let boost_factor = 1.0 / s.thrust_angle.cos().clamp(0.1, 1.0);
        throttle_in * inverted_factor * boost_factor
    } else {
        throttle_in
    };
    m.throttle_in = throttle;
    let t = throttle.max(s.throttle_in).clamp(0.0, 1.0);
    m.throttle_avg_max = t.max(t * (1.0 - s.throttle_rpy_mix).max(0.0) + throttle_hover * s.throttle_rpy_mix);
}

/// The throttle's mix a step toward what it is going to (`update_throttle_rpy_mix`, `:414`):
/// quickly up (2 a second), slowly down (a half a second) and no further down than is in use.
pub fn update_throttle_rpy_mix(s: &mut AttState, m: &MotorState, throttle_hover: f32, dt: f32) {
    if s.throttle_rpy_mix < s.throttle_rpy_mix_desired {
        s.throttle_rpy_mix += (2.0 * dt).min(s.throttle_rpy_mix_desired - s.throttle_rpy_mix);
    } else if s.throttle_rpy_mix > s.throttle_rpy_mix_desired {
        s.throttle_rpy_mix -= (0.5 * dt).min(s.throttle_rpy_mix - s.throttle_rpy_mix_desired);
        let throttle_in = m.throttle_filter.clamp(0.0, 1.0);
        let throttle_out = m.throttle_out.max(throttle_in);
        let mix_used = if throttle_out < throttle_hover { (throttle_out - throttle_in) / (throttle_hover - throttle_in) } else { throttle_out / throttle_hover };
        s.throttle_rpy_mix = s.throttle_rpy_mix.min(mix_used.max(s.throttle_rpy_mix_desired));
    }
    s.throttle_rpy_mix = s.throttle_rpy_mix.clamp(0.1, THR_MIX_MOST);
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
pub(crate) mod tests {
    use super::*;

    /// ArduCopter's defaults (`ATC_ANG_*_P` 4.5, `ATC_ACC_R_MAX` and `_P_` 1 100 degrees/s^2,
    /// `_Y_` 270, `ATC_INPUT_TC` 0.1, no rate limits, `ATC_RAT_YAW_P` 0.3).
    pub fn defaults() -> AttParams {
        AttParams {
            angle_p: Vec3::splat(4.5),
            input_tc: 0.1,
            accel_max: Vec3::new(1100.0f32.to_radians(), 1100.0f32.to_radians(), 270.0f32.to_radians()),
            rate_rp_tc: 0.0,
            ang_vel_max: Vec3::ZERO,
            rate_y_tc: 0.0,
            rate_ff_enabled: 1,
            use_sqrt_controller: 1,
            angle_boost: 1,
            slew_yaw_max: 60.0f32.to_radians(),
            angle_limit_tc: 1.0,
            thr_mix_min: 0.1,
            thr_mix_max: 0.5,
            yaw_rate_kp: 0.3,
        }
    }

    fn roll(deg: f32) -> Quat {
        from_rotation_vector(Vec3::new(deg.to_radians(), 0.0, 0.0))
    }

    #[test]
    fn a_rotation_and_its_vector_are_each_other_s() {
        let v = Vec3::new(0.3, -0.2, 0.5);
        assert!((to_rotation_vector(from_rotation_vector(v)) - v).length() < 1e-6);
        assert_eq!(from_rotation_vector(Vec3::ZERO), Quat::IDENTITY);
        // More than a half turn comes back the short way round.
        let back = to_rotation_vector(from_rotation_vector(Vec3::new(4.0, 0.0, 0.0)));
        assert!((back.x - (4.0 - 2.0 * core::f32::consts::PI)).abs() < 1e-5);
    }

    #[test]
    fn level_and_asked_level_it_asks_nothing() {
        let p = defaults();
        let mut s = AttState::holding(Quat::IDENTITY, 0.25);
        input_quaternion(&p, &mut s, Quat::IDENTITY, Vec3::ZERO, Quat::IDENTITY, Vec3::ZERO, 0.0025);
        assert!(s.ang_vel_body.length() < 1e-7 && s.thrust_error_angle == 0.0 && s.feedforward_scalar == 1.0);
    }

    #[test]
    fn an_attitude_asked_is_approached_within_the_jerk_and_the_vehicle_follows_its_target() {
        // Level and asked 20 degrees of roll: the first step's target acceleration is a step of
        // the jerk, 19.1986 / 0.1 * 0.0025 = 0.47997 rad/s^2 (1 100 degrees/s^2 is 19.1986), its
        // rate 0.0012 rad/s, and that is what the body is asked (the target has not moved yet, so
        // there is no error to close).
        let p = defaults();
        let mut s = AttState::holding(Quat::IDENTITY, 0.25);
        input_quaternion(&p, &mut s, roll(20.0), Vec3::ZERO, Quat::IDENTITY, Vec3::ZERO, 0.0025);
        assert!((s.ang_accel_target.x - 0.479966).abs() < 1e-5 && (s.ang_vel_target.x - 0.0012).abs() < 1e-6, "{s:?}");
        assert!((s.ang_vel_body.x - 0.0012).abs() < 1e-6 && s.ang_vel_body.y.abs() < 1e-7);
        // Held level for a second while the target goes: the target is at the 20 degrees asked,
        // and the vehicle, still level, is asked the square-root controller's rate for an error of
        // 0.349 rad (within its linear 0.474): 4.5 * 0.349 = 1.571 rad/s.
        for _ in 0..400 {
            input_quaternion(&p, &mut s, roll(20.0), Vec3::ZERO, Quat::IDENTITY, Vec3::ZERO, 0.0025);
        }
        let target = to_rotation_vector(s.attitude_target);
        assert!((target.x - 20.0f32.to_radians()).abs() < 2e-3, "{target:?}");
        assert!((s.ang_vel_body.x - 4.5 * target.x).abs() < 0.02, "{:?}", s.ang_vel_body);
        assert!((s.thrust_error_angle - target.x).abs() < 1e-4);
    }

    #[test]
    fn a_rate_asked_turns_the_target_at_it() {
        // 1 rad/s of roll asked with no time constant given: the jerk is the acceleration limit
        // over ten steps, and a half second on the target turns at the rate asked.
        let p = defaults();
        let mut s = AttState::holding(Quat::IDENTITY, 0.25);
        for _ in 0..200 {
            let body = s.attitude_target;
            input_rate_bf(&p, &mut s, Vec3::new(1.0, 0.0, 0.0), body, Vec3::ZERO, 0.0025);
        }
        assert!((s.ang_vel_target.x - 1.0).abs() < 1e-3, "{:?}", s.ang_vel_target);
        // The vehicle where the target was a step ago: the rate asked of it is the target's and
        // what closes a step's turn, 4.5 * 0.0025 rad: 1.011 rad/s.
        assert!((s.ang_vel_body.x - 1.01125).abs() < 1e-3, "{:?}", s.ang_vel_body);
    }

    #[test]
    fn a_heading_far_off_is_closed_no_faster_than_the_yaw_can() {
        // The target a half turn of yaw from the vehicle: the error acted on is the most that
        // would not saturate the yaw, inv_sqrt(1 / 0.3, 4.5, 2.356) = 2.416 rad, held to 45
        // degrees; and the target is brought back to that.
        let p = defaults();
        let mut s = AttState::holding(from_rotation_vector(Vec3::new(0.0, 0.0, 3.0)), 0.25);
        attitude_controller_run_quat(&p, &mut s, Quat::IDENTITY, Vec3::ZERO, 0.0025);
        let target = to_rotation_vector(s.attitude_target);
        assert!((target.z - 45.0f32.to_radians()).abs() < 1e-5, "{target:?}");
    }

    #[test]
    fn a_thrust_vector_and_a_heading_are_an_attitude_and_it_is_flown_to() {
        // Thrust straight up at a heading of 90 degrees: a quarter turn of yaw and no lean.
        let q = attitude_from_thrust_vector(Vec3::new(0.0, 0.0, -9.80665), core::f32::consts::FRAC_PI_2);
        let e = to_euler(q);
        assert!(e.x.abs() < 1e-6 && e.y.abs() < 1e-6 && (e.z - core::f32::consts::FRAC_PI_2).abs() < 1e-6, "{e:?}");
        // An acceleration of 1 m/s^2 north asked at a heading of north: the nose down by
        // atan(1 / 9.80665) = 5.82 degrees, no roll.
        let e = to_euler(attitude_from_thrust_vector(Vec3::new(1.0, 0.0, -9.80665), 0.0));
        assert!((e.y + (1.0f32 / 9.80665).atan()).abs() < 1e-6 && e.x.abs() < 1e-6 && e.z.abs() < 1e-6, "{e:?}");
        // And east at a heading of north: a roll to the right by the same.
        let e = to_euler(attitude_from_thrust_vector(Vec3::new(0.0, 1.0, -9.80665), 0.0));
        assert!((e.x - (1.0f32 / 9.80665).atan()).abs() < 1e-6 && e.y.abs() < 1e-6, "{e:?}");

        // A quarter turn asked, the vehicle following its target: the target's yaw rate comes to
        // the slew limit, 60 degrees a second, and no more; 4 s on it is at the heading, at rest.
        let p = defaults();
        let mut s = AttState::holding(Quat::IDENTITY, 0.25);
        let up = Vec3::new(0.0, 0.0, -9.80665);
        let mut fastest = 0.0f32;
        for _ in 0..1600 {
            let body = s.attitude_target;
            input_thrust_vector_heading(&p, &mut s, up, core::f32::consts::FRAC_PI_2, 0.0, body, Vec3::ZERO, 0.0025);
            fastest = fastest.max(s.ang_vel_target.z);
        }
        assert!((fastest - 60.0f32.to_radians()).abs() < 1e-3, "{fastest}");
        let e = to_euler(s.attitude_target);
        assert!((e.z - core::f32::consts::FRAC_PI_2).abs() < 1e-3 && s.ang_vel_target.z.abs() < 5e-3 && e.x.abs() < 1e-5, "{e:?} {:?}", s.ang_vel_target);
    }

    #[test]
    fn the_throttle_is_raised_for_the_lean() {
        // Leaning 20 degrees at a throttle of 0.25: 0.25 / cos 20 = 0.26604.
        let p = defaults();
        let q = roll(20.0);
        let mut s = AttState::holding(q, 0.25);
        s.thrust_angle = 20.0f32.to_radians();
        let mut m = MotorState::flying(0.25);
        set_throttle_out(&p, &mut s, &mut m, 0.25, 0.25, true, 0.0, q, 0.0025);
        assert!((m.throttle_in - 0.26604).abs() < 1e-5 && s.throttle_in == 0.25, "{m:?}");
        // The average may be raised to the more of that and a half of each of it and the hover's.
        assert!((m.throttle_avg_max - 0.26604).abs() < 1e-5);
        set_throttle_out(&p, &mut s, &mut m, 0.25, 0.1, false, 0.0, Quat::IDENTITY, 0.0025);
        assert!((m.throttle_in - 0.1).abs() < 1e-7 && (m.throttle_avg_max - 0.175).abs() < 1e-6);
    }
}
