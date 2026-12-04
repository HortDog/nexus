//! The position controller: ArduPilot's `AC_PosControl`
//! (`libraries/AC_AttitudeControl/AC_PosControl.cpp`) as GUIDED flies a place asked by
//! `SET_POSITION_TARGET_LOCAL_NED` (`ArduCopter/mode_guided.cpp:735`, `pos_control_run`), with the
//! controllers it is made of: `AC_P_1D`, `AC_P_2D`, `AC_PID_Basic` and `AC_PID_2D`
//! (`libraries/AC_PID`).
//!
//! A step of it: the path's desired place, velocity and acceleration go a step on, and the
//! acceleration is shaped toward the place asked within the path's speed, acceleration and jerk
//! (`input_pos_NED_m`). Across (`NE_update_controller`): the place's error by a square-root
//! controller is a velocity, the velocity's error by a PID an acceleration, and the acceleration,
//! held to what the lean allows, is the thrust's direction. Down (`D_update_controller`): the same
//! chain to an acceleration, and that against the accelerometer by a PID is the throttle.
//!
//! Not here, because nothing in that entry sets them: the offsets a script may add, terrain
//! following, the heading from the path (GUIDED is given a heading, and flies it).

use crate::GRAVITY_MSS;
use crate::attitude::{AttParams, AttState, to_euler};
use crate::control::{
    inv_sqrt_controller, is_negative, is_positive, is_zero, kinematic_limit, limit_accel_xy, limit_length, shape_pos_vel_accel, shape_pos_vel_accel_xy, sqrt_controller, sqrt_controller_xy, update_pos_vel_accel,
    update_pos_vel_accel_xy,
};
use crate::filters::lowpass_alpha;
use crate::motors::MotorState;
use crate::pid::{PidParams, PidState, pid_ff, pid_update};
use glamx::{Quat, Vec2, Vec3};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// How fast a vertical speed over the path's most is brought back (`POSCONTROL_OVERSPEED_GAIN_U`,
/// `AC_PosControl.h:34`).
const OVERSPEED_GAIN: f32 = 2.0;
/// The cutoff, Hz, of the throttle's low-pass under the vertical loop
/// (`POSCONTROL_THROTTLE_CUTOFF_FREQ_HZ`, `:32`).
pub const THROTTLE_CUTOFF_HZ: f32 = 2.0;
/// The least and the most lean a vehicle is allowed, degrees
/// (`AC_ATTITUDE_CONTROL_ANGLE_LIMIT_MIN`, `_MAX`, `AC_AttitudeControl.cpp:17` and `:22`).
pub const ANGLE_LIMIT_MIN_DEG: f32 = 10.0;
pub const ANGLE_LIMIT_MAX_DEG: f32 = 80.0;
/// The most upward acceleration the path asks, m/s^2 (`AC_PosControl.cpp:427`).
const ACCEL_UP_MOST: f32 = 7.5;

/// The gains and filters of an `AC_PID_Basic` or an `AC_PID_2D`, each by ArduPilot's parameter
/// (`PSC_NE_VEL_P` and so on).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct BasicParams {
    /// `_P`, `_I`, `_D`, `_FF`.
    pub kp: f32,
    pub ki: f32,
    pub kd: f32,
    pub kff: f32,
    /// The most the integrator may be (`_IMAX`).
    pub imax: f32,
    /// The cutoffs, Hz, of the low-passes on the error and its derivative (`_FLTE`, `_FLTD`).
    pub filt_e_hz: f32,
    pub filt_d_hz: f32,
    pub _pad0: f32,
}

/// The position controller's parameters.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct PosParams {
    /// The velocity controllers, across (`PSC_NE_VEL_*`, an `AC_PID_2D`) and down (`PSC_D_VEL_*`,
    /// an `AC_PID_Basic`), and the vertical acceleration's (`PSC_D_ACC_*`, an `AC_PID`).
    pub ne_vel: BasicParams,
    pub d_vel: BasicParams,
    pub d_accel: PidParams,
    /// The place controllers' gains (`PSC_NE_POS_P`, `PSC_D_POS_P`), and the horizontal one's
    /// limits: the most error it acts on and the most its output changes, m/s^2
    /// ([`p_2d_limits`]).
    pub ne_pos_p: f32,
    pub d_pos_p: f32,
    pub ne_error_max: f32,
    pub ne_d1_max: f32,
    /// The vertical one's limits ([`p_1d_limits`]), and the most lean, rad
    /// (`get_lean_angle_max_rad`: `PSC_ANGLE_MAX`, or `ATC_ANGLE_MAX` held to 10 to 80 degrees).
    pub d_error_min: f32,
    pub d_error_max: f32,
    pub d_d1_max: f32,
    pub lean_angle_max: f32,
    /// The path's limits, as GUIDED sets them when it takes a place to fly
    /// (`pva_control_start`, `mode_guided.cpp:252`): speed, acceleration and jerk across; speed
    /// up and down, acceleration and jerk down.
    pub vel_max_ne: f32,
    pub accel_max_ne: f32,
    pub jerk_max_ne: f32,
    pub vel_max_up: f32,
    pub vel_max_down: f32,
    pub accel_max_d: f32,
    pub jerk_max_d: f32,
    /// The gravity of the world the vehicle is in, m/s^2: what its accelerometer reads against.
    /// (ArduPilot's own, [`GRAVITY_MSS`], is what it takes off the reading.)
    pub gravity: f32,
    /// The accelerometer's low-pass (`INS_ACCEL_FILTER`): b0, b1, b2; a1; a2. All 0 is no filter.
    /// And its calibration: an offset taken off and a scale (`INS_ACCOFFS_*`, `INS_ACCSCAL_*`).
    pub accel_b: Vec3,
    pub accel_a1: f32,
    pub accel_offset: Vec3,
    pub accel_a2: f32,
    pub accel_scale: Vec3,
    pub _pad0: f32,
}

/// The position controller's state.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct PosState {
    /// The path: its place, velocity and acceleration now, north, east, down
    /// (`_pos_desired_ned_m`, `_vel_desired_ned_ms`, `_accel_desired_ned_mss`).
    pub pos_desired: Vec3,
    /// 1 if GUIDED flew a place the step before (its sub-mode is `Pos`).
    pub active: f32,
    pub vel_desired: Vec3,
    /// How far the vertical loop is trusted, 0 to 2 (`_vel_d_control_ratio`): the throttle's mix
    /// is by it.
    pub vel_d_control_ratio: f32,
    pub accel_desired: Vec3,
    /// The vertical place controller's error (`_p_pos_d_m.get_error()`).
    pub pos_d_error: f32,
    /// The velocity asked of the velocity controllers (`_vel_target_ned_ms`).
    pub vel_target: Vec3,
    /// The vertical velocity controller: its error and derivative through their filters, its
    /// integrator.
    pub vel_d_error: f32,
    /// The acceleration asked (`_accel_target_ned_mss`).
    pub accel_target: Vec3,
    pub vel_d_derivative: f32,
    /// Where the vehicle could not give what was asked (`_limit_vector_ned`): across, the
    /// acceleration that was cut; down, -1 with the throttle at its top and 1 at its bottom.
    pub limit_vector: Vec3,
    pub vel_d_integrator: f32,
    /// The horizontal place controller's error, and the horizontal velocity controller's.
    pub pos_ne_error: Vec2,
    pub vel_ne_error: Vec2,
    pub vel_ne_derivative: Vec2,
    pub vel_ne_integrator: Vec2,
    /// 1 until the velocity controller's first update (`_reset_filter`).
    pub vel_ne_reset: f32,
    pub vel_d_reset: f32,
    pub _pad0: f32,
    pub _pad1: f32,
    /// The vertical acceleration's controller.
    pub accel_d: PidState,
    /// The accelerometer's filter's two delays.
    pub accel_d1: Vec3,
    pub _pad2: f32,
    pub accel_d2: Vec3,
    pub _pad3: f32,
    /// The vehicle's velocity the step before, north, east, down: the accelerometer's reading is
    /// from its change.
    pub velocity_last: Vec3,
    pub _pad4: f32,
    /// The acceleration less gravity through the land detector's 1 Hz low-pass
    /// (`land_accel_ef_filter`, `ArduCopter/land_detector.cpp:21`), and 1 once it has a sample.
    pub land_accel: Vec3,
    pub land_started: f32,
    /// The acceleration the accelerometer gives, north, east, down, gravity in it
    /// (`AP_AHRS::get_accel_ef`).
    pub accel_ef: Vec3,
    pub _pad5: f32,
}

impl PosState {
    /// Having flown no place: at rest, the vertical loop trusted (`_vel_d_control_ratio` starts at
    /// 2, `AC_PosControl.h:737`).
    pub fn new() -> PosState {
        PosState {
            pos_desired: Vec3::ZERO,
            active: 0.0,
            vel_desired: Vec3::ZERO,
            vel_d_control_ratio: 2.0,
            accel_desired: Vec3::ZERO,
            pos_d_error: 0.0,
            vel_target: Vec3::ZERO,
            vel_d_error: 0.0,
            accel_target: Vec3::ZERO,
            vel_d_derivative: 0.0,
            limit_vector: Vec3::ZERO,
            vel_d_integrator: 0.0,
            pos_ne_error: Vec2::ZERO,
            vel_ne_error: Vec2::ZERO,
            vel_ne_derivative: Vec2::ZERO,
            vel_ne_integrator: Vec2::ZERO,
            vel_ne_reset: 1.0,
            vel_d_reset: 1.0,
            _pad0: 0.0,
            _pad1: 0.0,
            accel_d: PidState::new(),
            accel_d1: Vec3::ZERO,
            _pad2: 0.0,
            accel_d2: Vec3::ZERO,
            _pad3: 0.0,
            velocity_last: Vec3::ZERO,
            _pad4: 0.0,
            land_accel: Vec3::ZERO,
            land_started: 0.0,
            accel_ef: Vec3::new(0.0, 0.0, -GRAVITY_MSS),
            _pad5: 0.0,
        }
    }
}

impl Default for PosState {
    fn default() -> PosState {
        PosState::new()
    }
}

// --- The controllers it is made of ---

/// A vertical place controller's limits from the most its output may be either way, the most the
/// output may change (`d_out_max`) and the most that may change (`d2_out_max`):
/// `AC_P_1D::set_limits` (`AC_P_1D.cpp:54`). The least and the most error acted on, and the
/// square-root controller's acceleration.
pub fn p_1d_limits(kp: f32, output_min: f32, output_max: f32, d_out_max: f32, d2_out_max: f32) -> [f32; 3] {
    let mut d1_max = 0.0;
    let (mut error_min, mut error_max) = (0.0, 0.0);
    if is_positive(d_out_max) {
        d1_max = d_out_max;
    }
    if is_positive(d2_out_max) && is_positive(kp) {
        d1_max = d1_max.min(d2_out_max / kp);
    }
    if is_negative(output_min) && is_positive(kp) {
        error_min = inv_sqrt_controller(output_min, kp, d1_max);
    }
    if is_positive(output_max) && is_positive(kp) {
        error_max = inv_sqrt_controller(output_max, kp, d1_max);
    }
    [error_min, error_max, d1_max]
}

/// A vertical place controller's step (`AC_P_1D::update_all`, `:30`): the velocity for the error
/// of `target` from `measurement`, and the error. An error past a limit is held to it and **the
/// target is brought back to where the error is the limit**.
pub fn p_1d_update(kp: f32, error_min: f32, error_max: f32, d1_max: f32, target: &mut f32, measurement: f32) -> (f32, f32) {
    let mut error = *target - measurement;
    if is_negative(error_min) && error < error_min {
        error = error_min;
        *target = measurement + error;
    } else if is_positive(error_max) && error > error_max {
        error = error_max;
        *target = measurement + error;
    }
    (sqrt_controller(error, kp, d1_max, 0.0), error)
}

/// A horizontal place controller's limits (`AC_P_2D::set_limits`, `AC_P_2D.cpp:48`): the most
/// error acted on, and the square-root controller's acceleration.
pub fn p_2d_limits(kp: f32, output_max: f32, d_out_max: f32, d2_out_max: f32) -> [f32; 2] {
    let mut d1_max = 0.0;
    let mut error_max = 0.0;
    if is_positive(d_out_max) {
        d1_max = d_out_max;
    }
    if is_positive(d2_out_max) && is_positive(kp) {
        d1_max = d1_max.min(d2_out_max / kp);
    }
    if is_positive(output_max) && is_positive(kp) {
        error_max = inv_sqrt_controller(output_max, kp, d1_max);
    }
    [error_max, d1_max]
}

/// A horizontal place controller's step (`AC_P_2D::update_all`, `:30`): as [`p_1d_update`], the
/// error held by its length.
pub fn p_2d_update(kp: f32, error_max: f32, d1_max: f32, target: &mut Vec2, measurement: Vec2) -> (Vec2, Vec2) {
    let mut error = *target - measurement;
    if is_positive(error_max) {
        let (held, cut) = limit_length(error, error_max);
        if cut {
            error = held;
            *target = measurement + error;
        }
    }
    (sqrt_controller_xy(error, kp, d1_max, 0.0), error)
}

/// An `AC_PID_Basic`'s step (`AC_PID_Basic.cpp:74` to `:124`): the error through its low-pass,
/// its derivative through its; the integrator grows unless the error is the way a limit is
/// (`limit_neg` with a negative error, `limit_pos` with a positive), and is nothing with no I
/// gain; then P, I, D and the feed-forward on the target. The first update takes the error as it
/// is and has no derivative.
pub fn pid_basic_update(p: &BasicParams, error: &mut f32, derivative: &mut f32, integrator: &mut f32, reset: &mut f32, target: f32, measurement: f32, dt: f32, limit_neg: bool, limit_pos: bool) -> f32 {
    if *reset > 0.5 {
        *reset = 0.0;
        *error = target - measurement;
        *derivative = 0.0;
    } else {
        let error_last = *error;
        *error += lowpass_alpha(dt, p.filt_e_hz) * ((target - measurement) - *error);
        if is_positive(dt) {
            let d = (*error - error_last) / dt;
            *derivative += lowpass_alpha(dt, p.filt_d_hz) * (d - *derivative);
        }
    }
    if !is_zero(p.ki) {
        if !((limit_neg && is_negative(*error)) || (limit_pos && is_positive(*error))) {
            *integrator += (*error * p.ki) * dt;
            *integrator = integrator.clamp(-p.imax, p.imax);
        }
    } else {
        *integrator = 0.0;
    }
    *error * p.kp + *integrator + *derivative * p.kd + target * p.kff
}

/// An `AC_PID_2D`'s step (`AC_PID_2D.cpp:70` to `:138`): as [`pid_basic_update`] on a vector, its
/// integrator not let grow in length while what it adds is along `limit` (the acceleration that
/// was cut), and held to `imax` in length.
pub fn pid_2d_update(p: &BasicParams, error: &mut Vec2, derivative: &mut Vec2, integrator: &mut Vec2, reset: &mut f32, target: Vec2, measurement: Vec2, dt: f32, limit: Vec2) -> Vec2 {
    if *reset > 0.5 {
        *reset = 0.0;
        *error = target - measurement;
        *derivative = Vec2::ZERO;
    } else {
        let error_last = *error;
        *error += ((target - measurement) - *error) * lowpass_alpha(dt, p.filt_e_hz);
        if is_positive(dt) {
            let d = (*error - error_last) / dt;
            *derivative += (d - *derivative) * lowpass_alpha(dt, p.filt_d_hz);
        }
    }
    let delta = (*error * p.ki) * dt;
    let length = integrator.length();
    *integrator += delta;
    if is_positive(delta.dot(limit)) {
        *integrator = limit_length(*integrator, length).0;
    }
    *integrator = limit_length(*integrator, p.imax).0;
    *error * p.kp + *integrator + *derivative * p.kd + target * p.kff
}

// --- The path's limits, as GUIDED sets them ---

/// The path's horizontal jerk (`NE_set_max_speed_accel_m`, `AC_PosControl.cpp:458`):
/// `shaping_jerk` (`PSC_NE_JERK`), and with the attitude controller's feed-forward on no more
/// than its rate limit gives (most roll or pitch rate times gravity) nor than half the root of
/// the path's acceleration times its angular acceleration's (times gravity).
pub fn ne_jerk_max(att: &AttParams, shaping_jerk: f32, accel_max_ne: f32) -> f32 {
    let jerk_most = att.ang_vel_max.x.min(att.ang_vel_max.y) * GRAVITY_MSS;
    let snap_most = att.accel_max.x.min(att.accel_max.y) * GRAVITY_MSS;
    let mut jerk = shaping_jerk;
    if is_positive(jerk_most) && att.rate_ff_enabled != 0 {
        jerk = jerk.min(jerk_most);
    }
    if is_positive(snap_most) && att.rate_ff_enabled != 0 {
        jerk = (0.5 * (accel_max_ne * snap_most).max(0.0).sqrt()).min(jerk);
    }
    jerk
}

/// The path's vertical jerk (`D_set_max_speed_accel_m`, `:799`): `shaping_jerk` (`PSC_D_JERK`),
/// and no more than the acceleration controller's filters pass.
pub fn d_jerk_max(d_accel: &PidParams, shaping_jerk: f32, accel_max_d: f32) -> f32 {
    let mut jerk = shaping_jerk;
    let through = |hz: f32| GRAVITY_MSS.min(accel_max_d) * (2.0 * core::f32::consts::PI * hz) / 5.0;
    if is_positive(d_accel.filt_t_hz) {
        jerk = jerk.min(through(d_accel.filt_t_hz));
    }
    if is_positive(d_accel.filt_e_hz) {
        jerk = jerk.min(through(d_accel.filt_e_hz));
    }
    jerk
}

// --- The position controller ---

/// The acceleration the accelerometer gives, in the world's axes, from the body's specific force
/// `accel_body` (its acceleration less gravity's, in its own axes): the sensor's calibration
/// (`_rotate_and_correct_accel`, `AP_InertialSensor_Backend.cpp:92`: the offset off, then the
/// scale), its low-pass, and the vehicle's attitude (`AP_AHRS_SIM.cpp:219`). `first`: the filter
/// has had no sample, and takes this as what it always had.
pub fn sense_accel(p: &PosParams, s: &mut PosState, accel_body: Vec3, q: Quat, first: bool) {
    let corrected = (accel_body - p.accel_offset) * p.accel_scale;
    let filtered = if p.accel_b != Vec3::ZERO {
        if first {
            s.accel_d1 = crate::filters::lp2_settled(p.accel_a1, p.accel_a2, corrected);
            s.accel_d2 = s.accel_d1;
        }
        crate::filters::lp2(p.accel_b, p.accel_a1, p.accel_a2, &mut s.accel_d1, &mut s.accel_d2, corrected)
    } else {
        corrected
    };
    s.accel_ef = q * filtered;
}

/// The vehicle's downward acceleration as ArduPilot has it (`get_estimated_accel_D_mss`,
/// `AC_PosControl.h:604`): the accelerometer's, ArduPilot's own gravity taken off.
pub fn estimated_accel_d(s: &PosState) -> f32 {
    s.accel_ef.z + GRAVITY_MSS
}

/// The most lean the position controller asks (`get_lean_angle_max_rad`, `:1163`, and the
/// attitude controller's for the height's sake, `AC_AttitudeControl.cpp:1407`, which is never
/// under 10 degrees), rad.
pub fn lean_angle_max(p: &PosParams, att: &AttState) -> f32 {
    att.althold_lean_angle_max.max(ANGLE_LIMIT_MIN_DEG * core::f32::consts::PI / 180.0).min(p.lean_angle_max)
}

/// The vertical controller made ready at the state the vehicle has (`D_init_controller`, `:888`):
/// the path at the vehicle's height and vertical speed, the acceleration asked the one it has
/// (within the path's), and the acceleration controller's integrator such that the throttle is
/// the one now flown.
pub fn init_d(p: &PosParams, s: &mut PosState, pos_d: f32, vel_d: f32, throttle_in: f32, throttle_hover: f32) {
    s.pos_desired.z = pos_d;
    s.vel_target.z = vel_d;
    s.vel_desired.z = vel_d;
    s.vel_d_reset = 1.0;
    s.vel_d_integrator = 0.0;
    let estimated = estimated_accel_d(s);
    s.accel_target.z = estimated.clamp(-p.accel_max_d, p.accel_max_d);
    s.accel_desired.z = s.accel_target.z;
    s.accel_d.reset = 1.0;
    let i = -(throttle_in - throttle_hover) - p.d_accel.kp * (s.accel_target.z - estimated) - p.d_accel.kff * s.accel_target.z;
    s.accel_d.integrator = i.clamp(-p.d_accel.imax, p.d_accel.imax);
}

/// The horizontal controller made ready (`NE_init_controller`, `:544`): the path at the vehicle's
/// place and velocity with no acceleration; the acceleration asked the one the attitude target's
/// lean gives (`lean_angles_to_accel_NE_mss`, `:1621`, if the controller was not running), held
/// to what the lean allows; the velocity controller's integrator that acceleration.
///
/// The attitude target's roll and pitch are read from the target as it is now; ArduPilot's are
/// from the attitude controller's last input, a step's turn earlier.
pub fn init_ne(p: &PosParams, att: &AttState, s: &mut PosState, pos: Vec2, vel: Vec2, q: Quat) {
    s.pos_desired.x = pos.x;
    s.pos_desired.y = pos.y;
    s.vel_target.x = vel.x;
    s.vel_target.y = vel.y;
    s.vel_desired.x = vel.x;
    s.vel_desired.y = vel.y;
    s.accel_desired.x = 0.0;
    s.accel_desired.y = 0.0;
    let mut accel = Vec2::new(s.accel_target.x, s.accel_target.y);
    if s.active < 0.5 {
        let euler = to_euler(att.attitude_target);
        let (sin_yaw, cos_yaw) = yaw_sin_cos(q);
        let (sin_roll, cos_roll) = (euler.x.sin(), euler.x.cos());
        let (sin_pitch, cos_pitch) = (euler.y.sin(), euler.y.cos());
        let over = (cos_roll * cos_pitch).max(0.1);
        accel = Vec2::new(GRAVITY_MSS * (-cos_yaw * sin_pitch * cos_roll - sin_yaw * sin_roll) / over, GRAVITY_MSS * (-sin_yaw * sin_pitch * cos_roll + cos_yaw * sin_roll) / over);
    }
    accel = limit_length(accel, GRAVITY_MSS * lean_angle_max(p, att).tan()).0;
    s.accel_target.x = accel.x;
    s.accel_target.y = accel.y;
    s.vel_ne_reset = 1.0;
    s.vel_ne_integrator = limit_length(accel - vel * p.ne_vel.kff, p.ne_vel.imax).0;
}

/// The sine and cosine of the vehicle's heading as ArduPilot's AHRS has them
/// (`AP_AHRS::update_trig`, `AP_AHRS.cpp:2917`: from the rotation's first column).
pub fn yaw_sin_cos(q: Quat) -> (f32, f32) {
    let ax = 1.0 - 2.0 * (q.y * q.y + q.z * q.z);
    let bx = 2.0 * (q.x * q.y + q.w * q.z);
    let len = (ax * ax + bx * bx).sqrt();
    if is_zero(len) { (0.0, 1.0) } else { (bx / len, ax / len) }
}

/// How much more vertical acceleration and jerk the path may have for a vertical speed over its
/// most (`calculate_overspeed_gain`, `:1666`).
fn overspeed_gain(p: &PosParams, s: &PosState) -> f32 {
    if s.vel_desired.z > p.vel_max_down && !is_zero(p.vel_max_down) {
        return OVERSPEED_GAIN * s.vel_desired.z / p.vel_max_down;
    }
    if s.vel_desired.z < -p.vel_max_up && !is_zero(p.vel_max_up) {
        return -OVERSPEED_GAIN * s.vel_desired.z / p.vel_max_up;
    }
    1.0
}

/// A place asked, north, east, down (`input_pos_NED_m`, `:386`): the path a step on (held where
/// the vehicle could not follow), then its acceleration shaped toward the place, the speed along
/// the straight line to it within the path's speeds across, up and down.
pub fn input_pos(p: &PosParams, s: &mut PosState, pos: Vec3, dt: f32) {
    let gain = overspeed_gain(p, s);
    let accel_max_d = p.accel_max_d * gain;
    let jerk_max_d = p.jerk_max_d * gain;

    let mut pos_ne = Vec2::new(s.pos_desired.x, s.pos_desired.y);
    let mut vel_ne = Vec2::new(s.vel_desired.x, s.vel_desired.y);
    let mut accel_ne = Vec2::new(s.accel_desired.x, s.accel_desired.y);
    update_pos_vel_accel_xy(&mut pos_ne, &mut vel_ne, accel_ne, dt, Vec2::new(s.limit_vector.x, s.limit_vector.y), s.pos_ne_error, s.vel_ne_error);
    update_pos_vel_accel(&mut s.pos_desired.z, &mut s.vel_desired.z, s.accel_desired.z, dt, s.limit_vector.z, s.pos_d_error, s.vel_d_error);

    let (mut vel_max_ne, mut vel_max_d) = (0.0, 0.0);
    let mut travel = Vec3::new(pos.x - pos_ne.x, pos.y - pos_ne.y, pos.z - s.pos_desired.z);
    if is_positive(travel.length_squared()) {
        travel *= 1.0 / travel.length();
        let across = Vec2::new(travel.x, travel.y).length();
        let vel_max = kinematic_limit(travel, p.vel_max_ne, p.vel_max_up, p.vel_max_down);
        vel_max_ne = vel_max * across;
        vel_max_d = (vel_max * travel.z).abs();
    }

    shape_pos_vel_accel_xy(Vec2::new(pos.x, pos.y), Vec2::ZERO, Vec2::ZERO, pos_ne, vel_ne, &mut accel_ne, vel_max_ne, p.accel_max_ne, p.jerk_max_ne, dt, false);
    shape_pos_vel_accel(pos.z, 0.0, 0.0, s.pos_desired.z, s.vel_desired.z, &mut s.accel_desired.z, -vel_max_d, vel_max_d, -accel_max_d, accel_max_d.clamp(0.0, ACCEL_UP_MOST), jerk_max_d, dt, false);
    s.pos_desired.x = pos_ne.x;
    s.pos_desired.y = pos_ne.y;
    s.vel_desired.x = vel_ne.x;
    s.vel_desired.y = vel_ne.y;
    s.accel_desired.x = accel_ne.x;
    s.accel_desired.y = accel_ne.y;
}

/// The horizontal controller's step (`NE_update_controller`, `:697`), for the vehicle's place and
/// velocity north and east: the place's error to a velocity, with the path's; the velocity's
/// error to an acceleration, with the path's; that held to what the lean allows
/// (`limit_accel_xy`), and what was cut kept for the integrators.
pub fn update_ne(p: &PosParams, att: &AttState, s: &mut PosState, pos: Vec2, vel: Vec2, dt: f32) {
    let mut target = Vec2::new(s.pos_desired.x, s.pos_desired.y);
    let (correction, error) = p_2d_update(p.ne_pos_p, p.ne_error_max, p.ne_d1_max, &mut target, pos);
    s.pos_ne_error = error;
    s.pos_desired.x = target.x;
    s.pos_desired.y = target.y;

    let vel_desired = Vec2::new(s.vel_desired.x, s.vel_desired.y);
    let vel_target = correction + vel_desired;
    s.vel_target.x = vel_target.x;
    s.vel_target.y = vel_target.y;

    let limit = Vec2::new(s.limit_vector.x, s.limit_vector.y);
    let correction = pid_2d_update(&p.ne_vel, &mut s.vel_ne_error, &mut s.vel_ne_derivative, &mut s.vel_ne_integrator, &mut s.vel_ne_reset, vel_target, vel, dt, limit);
    let mut accel = correction + Vec2::new(s.accel_desired.x, s.accel_desired.y);

    let accel_max = GRAVITY_MSS * lean_angle_max(p, att).tan();
    let asked = accel;
    let cut = limit_accel_xy(vel_desired, &mut accel, accel_max);
    s.limit_vector.x = if cut { asked.x } else { 0.0 };
    s.limit_vector.y = if cut { asked.y } else { 0.0 };
    s.accel_target.x = accel.x;
    s.accel_target.y = accel.y;
}

/// The vertical controller's step (`D_update_controller`, `:1072`), for the vehicle's height and
/// vertical speed (down) and the motors' limits: the throttle to give the attitude controller
/// (`set_throttle_out`, to be raised for the lean and filtered at [`THROTTLE_CUTOFF_HZ`]).
pub fn update_d(p: &PosParams, s: &mut PosState, m: &MotorState, pos_d: f32, vel_d: f32, throttle_hover: f32, dt: f32) -> f32 {
    let (lower, upper) = (m.limit_throttle_lower > 0.5, m.limit_throttle_upper > 0.5);
    let mut target = s.pos_desired.z;
    let (correction, error) = p_1d_update(p.d_pos_p, p.d_error_min, p.d_error_max, p.d_d1_max, &mut target, pos_d);
    s.pos_d_error = error;
    s.pos_desired.z = target;
    s.vel_target.z = correction + s.vel_desired.z;

    let correction = pid_basic_update(&p.d_vel, &mut s.vel_d_error, &mut s.vel_d_derivative, &mut s.vel_d_integrator, &mut s.vel_d_reset, s.vel_target.z, vel_d, dt, lower, upper);
    s.accel_target.z = correction + s.accel_desired.z;

    let estimated = estimated_accel_d(s);
    let thrust_d = pid_update(&p.d_accel, &mut s.accel_d, s.accel_target.z, estimated, dt, lower || upper, 1.0, 1.0) + pid_ff(&p.d_accel, &s.accel_d) - throttle_hover;

    let error_ratio = s.vel_d_error / p.vel_max_down;
    s.vel_d_control_ratio = (s.vel_d_control_ratio + dt * 0.1 * (0.5 - error_ratio)).clamp(0.0, 2.0);
    s.limit_vector.z = if upper {
        -1.0
    } else if lower {
        1.0
    } else {
        0.0
    };
    -thrust_d
}

/// The thrust's direction the attitude controller is given (`get_thrust_vector`, `:1367`): the
/// horizontal acceleration asked, against gravity.
pub fn thrust_vector(s: &PosState) -> Vec3 {
    Vec3::new(s.accel_target.x, s.accel_target.y, -GRAVITY_MSS)
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
pub(crate) mod tests {
    use super::*;

    /// ArduCopter 4.7.3's defaults, with the path's limits as GUIDED sets them from `WP_SPD` 10,
    /// `WP_ACC` 2.5, `WP_SPD_UP` 2.5, `WP_SPD_DN` 1.5, `WP_ACC_Z` 1 and the jerks 5.
    pub fn defaults() -> PosParams {
        let [ne_error_max, ne_d1_max] = p_2d_limits(1.0, 10.0, 2.5, 0.0);
        let [d_error_min, d_error_max, d_d1_max] = p_1d_limits(1.0, -1.5, 2.5, 1.0, 0.0);
        PosParams {
            ne_vel: BasicParams { kp: 2.0, ki: 1.0, kd: 0.25, kff: 0.0, imax: 10.0, filt_e_hz: 5.0, filt_d_hz: 5.0, _pad0: 0.0 },
            d_vel: BasicParams { kp: 5.0, ki: 0.0, kd: 0.0, kff: 0.0, imax: 10.0, filt_e_hz: 5.0, filt_d_hz: 5.0, _pad0: 0.0 },
            d_accel: PidParams { kp: 0.05, ki: 0.1, kd: 0.0, kff: 0.0, kdff: 0.0, imax: 0.8, filt_t_hz: 0.0, filt_e_hz: 20.0, filt_d_hz: 0.0, pdmax: 0.0, _pad0: 0.0, _pad1: 0.0 },
            ne_pos_p: 1.0,
            d_pos_p: 1.0,
            ne_error_max,
            ne_d1_max,
            d_error_min,
            d_error_max,
            d_d1_max,
            lean_angle_max: 30.0f32.to_radians(),
            vel_max_ne: 10.0,
            accel_max_ne: 2.5,
            jerk_max_ne: 5.0,
            vel_max_up: 2.5,
            vel_max_down: 1.5,
            accel_max_d: 1.0,
            jerk_max_d: 5.0,
            gravity: GRAVITY_MSS,
            accel_b: Vec3::ZERO,
            accel_a1: 0.0,
            accel_offset: Vec3::ZERO,
            accel_a2: 0.0,
            accel_scale: Vec3::ONE,
            _pad0: 0.0,
        }
    }

    #[test]
    fn the_place_controllers_limits_are_the_errors_that_give_the_most_output() {
        // Down: a gain of 1 and an acceleration of 1 are linear to 1 m/s at 1 m; past that the
        // error for a speed v is 0.5 + v^2 / 2. GUIDED gives it (-descent, +climb) = (-1.5, 2.5)
        // although down is positive: the error is held to -1.625 (up, at the descent speed) and
        // 3.625 (down, at the climb speed). As ArduPilot has it.
        let [lo, hi, d1] = p_1d_limits(1.0, -1.5, 2.5, 1.0, 0.0);
        assert!((lo + 1.625).abs() < 1e-6 && (hi - 3.625).abs() < 1e-6 && d1 == 1.0, "{lo} {hi} {d1}");
        // Across: a gain of 1 and 2.5 m/s^2 are linear to 2.5 m/s at 2.5 m; 10 m/s is at
        // 1.25 + 100 / 5 = 21.25 m.
        let [most, d1] = p_2d_limits(1.0, 10.0, 2.5, 0.0);
        assert!((most - 21.25).abs() < 1e-5 && d1 == 2.5);
        // A limit on how fast the acceleration changes holds the acceleration to it over the gain.
        assert_eq!(p_2d_limits(2.0, 0.0, 2.5, 3.0), [0.0, 1.5]);
    }

    #[test]
    fn an_error_past_its_limit_brings_the_target_back() {
        let [lo, hi, d1] = p_1d_limits(1.0, -1.5, 2.5, 1.0, 0.0);
        // 3 m above where it is asked (down positive: the target 3 less): the error is held to
        // -1.625, the target brought to 1.625 above, and the speed is the 1.5 m/s that goes with it.
        let mut target = -13.0;
        let (v, e) = p_1d_update(1.0, lo, hi, d1, &mut target, -10.0);
        assert!((e + 1.625).abs() < 1e-6 && (target + 11.625).abs() < 1e-6 && (v + 1.5).abs() < 1e-5, "{v} {e} {target}");
        // Within the linear part: the error times the gain, the target left.
        let mut target = -10.5;
        assert_eq!(p_1d_update(1.0, lo, hi, d1, &mut target, -10.0), (-0.5, -0.5));
        assert_eq!(target, -10.5);
        // Across, 30 m off north-east: held to 21.25 m along the same line, 10 m/s.
        let [most, d1] = p_2d_limits(1.0, 10.0, 2.5, 0.0);
        let mut target = Vec2::new(18.0, 24.0);
        let (v, e) = p_2d_update(1.0, most, d1, &mut target, Vec2::ZERO);
        assert!((e - Vec2::new(12.75, 17.0)).length() < 1e-4 && (target - e).length() < 1e-6 && (v - Vec2::new(6.0, 8.0)).length() < 1e-4, "{v} {e}");
    }

    #[test]
    fn the_velocity_controllers_filter_their_error_and_hold_their_integrators() {
        let p = defaults();
        // The first update takes the error as it is: 1 m/s, P 2, a step's integral 0.0025.
        let (mut e, mut d, mut i, mut reset) = (Vec2::ZERO, Vec2::ZERO, Vec2::ZERO, 1.0);
        let out = pid_2d_update(&p.ne_vel, &mut e, &mut d, &mut i, &mut reset, Vec2::new(1.0, 0.0), Vec2::ZERO, 0.0025, Vec2::ZERO);
        assert!((out.x - 2.0025).abs() < 1e-6 && out.y == 0.0 && reset == 0.0);
        // Then a step in the error comes through the 5 Hz low-pass: alpha 0.0025 / (0.0025 +
        // 1 / (2 pi 5)) = 0.07282; the error 1 + 0.07282, its derivative 29.13 through the same
        // alpha, 2.121.
        pid_2d_update(&p.ne_vel, &mut e, &mut d, &mut i, &mut reset, Vec2::new(2.0, 0.0), Vec2::ZERO, 0.0025, Vec2::ZERO);
        assert!((e.x - 1.07282).abs() < 1e-5 && (d.x - 2.1212).abs() < 1e-3, "{e} {d}");
        // Cut along north: the integrator does not grow in length while the error is north.
        let before = i.length();
        pid_2d_update(&p.ne_vel, &mut e, &mut d, &mut i, &mut reset, Vec2::new(2.0, 0.0), Vec2::ZERO, 0.0025, Vec2::new(1.0, 0.0));
        assert!((i.length() - before).abs() < 1e-7);
        // The vertical one has no I gain by default: its integrator is nothing, and its output
        // P alone, 5 a m/s.
        let (mut e, mut d, mut i, mut reset) = (0.0, 0.0, 0.3, 1.0);
        let out = pid_basic_update(&p.d_vel, &mut e, &mut d, &mut i, &mut reset, 0.2, 0.0, 0.0025, false, false);
        assert!((out - 1.0).abs() < 1e-6 && i == 0.0);
        // With one, a limit the error's way holds it and the other way does not.
        let with_i = BasicParams { ki: 1.0, ..p.d_vel };
        let (mut e, mut d, mut i, mut reset) = (0.0, 0.0, 0.0, 1.0);
        pid_basic_update(&with_i, &mut e, &mut d, &mut i, &mut reset, 0.2, 0.0, 0.0025, false, true);
        assert_eq!(i, 0.0);
        pid_basic_update(&with_i, &mut e, &mut d, &mut i, &mut reset, 0.2, 0.0, 0.0025, true, false);
        assert!((i - 0.2 * 0.0025).abs() < 1e-7, "{i}");
    }

    #[test]
    fn the_paths_jerks_are_the_parameters_within_what_the_vehicle_can_do() {
        // By default: 1 100 degrees/s^2 of roll is 188 m/s^3 of snap; half the root of 2.5 times
        // that is 10.8, over the 5 asked. Down: the 20 Hz error filter passes 1 * 2 pi 20 / 5 = 25.
        let att = crate::attitude::tests::defaults();
        assert_eq!(ne_jerk_max(&att, 5.0, 2.5), 5.0);
        assert!((ne_jerk_max(&att, 20.0, 2.5) - 10.85).abs() < 0.01);
        let p = defaults();
        assert_eq!(d_jerk_max(&p.d_accel, 5.0, 1.0), 5.0);
        assert!((d_jerk_max(&p.d_accel, 50.0, 1.0) - 25.133).abs() < 1e-2);
    }

    #[test]
    fn a_place_asked_north_starts_the_path_within_its_jerk() {
        // At rest at the place it has, asked 5 m north: the first step's acceleration is the jerk's
        // step, 5 * 0.0025, north alone; nothing down. A second on (400 steps) the acceleration
        // has come to the path's 2.5 m/s^2 and the speed is under the 10 m/s allowed.
        let (p, mut s) = (defaults(), PosState::new());
        input_pos(&p, &mut s, Vec3::new(5.0, 0.0, 0.0), 0.0025);
        assert!((s.accel_desired.x - 0.0125).abs() < 1e-7 && s.accel_desired.y == 0.0 && s.accel_desired.z == 0.0, "{:?}", s.accel_desired);
        let mut most = 0.0f32;
        for _ in 0..400 {
            input_pos(&p, &mut s, Vec3::new(5.0, 0.0, 0.0), 0.0025);
            most = most.max(s.accel_desired.x);
        }
        assert!((most - 2.5).abs() < 1e-3 && s.vel_desired.x > 0.5 && s.vel_desired.x < 10.0 && s.pos_desired.x > 0.0, "{most} {:?}", s.vel_desired);
        // And it arrives: 10 s on the path is at the place, at rest.
        for _ in 0..4000 {
            input_pos(&p, &mut s, Vec3::new(5.0, 0.0, 0.0), 0.0025);
        }
        assert!((s.pos_desired.x - 5.0).abs() < 1e-3 && s.vel_desired.x.abs() < 1e-3, "{:?} {:?}", s.pos_desired, s.vel_desired);
    }

    #[test]
    fn a_climb_asked_is_within_the_paths_vertical_speed() {
        // 3 m up: the path climbs at no more than 2.5 m/s (it is 1 m/s^2 and 3 m: it never gets
        // there), and its acceleration up is no more than 1.
        let (p, mut s) = (defaults(), PosState::new());
        let (mut fastest, mut hardest) = (0.0f32, 0.0f32);
        for _ in 0..4000 {
            input_pos(&p, &mut s, Vec3::new(0.0, 0.0, -3.0), 0.0025);
            fastest = fastest.max(-s.vel_desired.z);
            hardest = hardest.max(-s.accel_desired.z);
        }
        assert!(fastest > 1.0 && fastest < 2.5 && (hardest - 1.0).abs() < 1e-3, "{fastest} {hardest}");
        assert!((s.pos_desired.z + 3.0).abs() < 1e-3, "{:?}", s.pos_desired);
    }

    #[test]
    fn at_its_place_the_throttle_is_the_hover_s_and_an_error_moves_it() {
        // Made ready at a hover (the accelerometer reading gravity alone, the throttle the
        // hover's): the integrator is nothing and the throttle given is the hover's.
        let (p, mut s) = (defaults(), PosState::new());
        let m = MotorState::flying(0.24);
        init_d(&p, &mut s, -10.0, 0.0, 0.24, 0.24);
        assert_eq!((s.pos_desired.z, s.accel_d.integrator), (-10.0, 0.0));
        let throttle = update_d(&p, &mut s, &m, -10.0, 0.0, 0.24, 0.0025);
        assert!((throttle - 0.24).abs() < 1e-7, "{throttle}");
        // 0.1 m low (down positive: the vehicle at -9.9): the velocity asked is 0.1 m/s up; its
        // error comes through the velocity controller's 5 Hz low-pass (alpha 0.07282), so the
        // acceleration asked is 5 * 0.007282 = 0.0364 m/s^2 up; that through the acceleration
        // controller's 20 Hz low-pass (0.2391) and its P of 0.05 is 0.000435 of throttle, and a
        // step of its integrator 0.000002 more.
        let throttle = update_d(&p, &mut s, &m, -9.9, 0.0, 0.24, 0.0025);
        assert!((s.vel_target.z + 0.1).abs() < 1e-6 && (s.accel_target.z + 0.03641).abs() < 1e-4, "{:?} {:?}", s.vel_target, s.accel_target);
        assert!((throttle - 0.24 - 0.000437).abs() < 2e-6, "{throttle}");
        // Made ready at a throttle over the hover's: the integrator carries it.
        let mut s = PosState::new();
        init_d(&p, &mut s, -10.0, 0.0, 0.30, 0.24);
        assert!((s.accel_d.integrator + 0.06).abs() < 1e-7);
        assert!((update_d(&p, &mut s, &m, -10.0, 0.0, 0.24, 0.0025) - 0.30).abs() < 1e-6);
    }

    #[test]
    fn across_an_error_is_a_lean_and_the_lean_is_held() {
        // Level, at rest, made ready where it is: nothing asked.
        let p = defaults();
        let att = AttState::holding(Quat::IDENTITY, 0.24);
        let mut s = PosState::new();
        init_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, Quat::IDENTITY);
        update_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, 0.0025);
        assert_eq!((s.accel_target.x, s.accel_target.y, thrust_vector(&s).z), (0.0, 0.0, -GRAVITY_MSS));
        // 1 m south of its path: 1 m/s north asked. The velocity's error comes through its 5 Hz
        // low-pass (0.07282 of it a step): P 2 * 0.07282 = 0.1456, D 0.25 times the error's
        // derivative through the same low-pass (0.07282 * 0.07282 / 0.0025 = 2.121) = 0.5303, and
        // a step of the integrator, 0.00018: 0.676 m/s^2 north, nothing cut.
        update_ne(&p, &att, &mut s, Vec2::new(-1.0, 0.0), Vec2::ZERO, 0.0025);
        assert!((s.vel_target.x - 1.0).abs() < 1e-6, "{:?}", s.vel_target);
        assert!((s.accel_target.x - 0.6761).abs() < 1e-3 && s.limit_vector.x == 0.0, "{:?} {:?}", s.accel_target, s.limit_vector);
        // 6.25 m south: past the linear 2.5 m the speed is the root of 2 * 2.5 * (6.25 - 1.25),
        // 5 m/s, and the acceleration five times that, 3.38. But the lean allowed for the height's
        // sake starts at 10 degrees, which is 9.80665 tan 10 = 1.729 m/s^2: held to that, and what
        // was asked kept as the limit.
        let mut s = PosState::new();
        init_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, Quat::IDENTITY);
        update_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, 0.0025);
        update_ne(&p, &att, &mut s, Vec2::new(-6.25, 0.0), Vec2::ZERO, 0.0025);
        assert!((s.vel_target.x - 5.0).abs() < 1e-5, "{:?}", s.vel_target);
        assert!((s.accel_target.x - 1.7292).abs() < 1e-3 && (s.limit_vector.x - 3.3806).abs() < 5e-3, "{:?} {:?}", s.accel_target, s.limit_vector);
        // With the lean the height allows at 40 degrees, the parameter's 30 holds (5.66 m/s^2):
        // the 3.38 is given whole.
        let att = AttState { althold_lean_angle_max: 40.0f32.to_radians(), ..att };
        assert!((lean_angle_max(&p, &att) - 30.0f32.to_radians()).abs() < 1e-7);
        let mut s = PosState::new();
        init_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, Quat::IDENTITY);
        update_ne(&p, &att, &mut s, Vec2::ZERO, Vec2::ZERO, 0.0025);
        update_ne(&p, &att, &mut s, Vec2::new(-6.25, 0.0), Vec2::ZERO, 0.0025);
        assert!((s.accel_target.x - 3.3806).abs() < 5e-3 && s.limit_vector.x == 0.0, "{:?}", s.accel_target);
    }

    #[test]
    fn the_accelerometer_is_calibrated_filtered_and_turned_to_the_world() {
        // At rest, reading 9.81 up: less the offset and times the scale, turned by the attitude.
        let p = PosParams { accel_offset: Vec3::splat(0.001), accel_scale: Vec3::splat(1.001), ..defaults() };
        let mut s = PosState::new();
        sense_accel(&p, &mut s, Vec3::new(0.0, 0.0, -9.81), Quat::IDENTITY, true);
        assert!((s.accel_ef.z - (-9.811) * 1.001).abs() < 1e-5 && (estimated_accel_d(&s) + 0.01416).abs() < 1e-4, "{:?}", s.accel_ef);
        // Its filter takes its first sample as what it always had.
        let b = crate::filters::lp2_params(1000.0, 50.0).unwrap();
        let p = PosParams { accel_b: Vec3::new(b[0], b[1], b[2]), accel_a1: b[3], accel_a2: b[4], ..defaults() };
        let mut s = PosState::new();
        sense_accel(&p, &mut s, Vec3::new(0.0, 0.0, -9.81), Quat::IDENTITY, true);
        assert!((s.accel_ef.z + 9.81).abs() < 1e-4, "{:?}", s.accel_ef);
        // Heading east, the sine and cosine of the heading are 1 and 0.
        let (sin, cos) = yaw_sin_cos(Quat::from_rotation_z(core::f32::consts::FRAC_PI_2));
        assert!((sin - 1.0).abs() < 1e-6 && cos.abs() < 1e-6);
    }
}
