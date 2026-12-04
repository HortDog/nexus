//! ArduCopter's loop, a step of it: the stages in the order its fast loop runs them
//! (`ArduCopter/Copter.cpp:115` to `:136`).
//!
//! The inertial sensor's sample through its low-pass; the rate controllers, on the targets the
//! attitude controller made the loop before; the motors; and then the flight mode's part, GUIDED's
//! for the setpoint it has: the attitude controller makes the next loop's rate targets, and the
//! throttle is set for the next loop's motors. So what a setpoint asks reaches the motors a loop
//! after it is flown, as it does in ArduPilot. Last, the vehicle's part: the land detector's
//! filter and the throttle's mix.

use crate::MAX_MOTORS;
use crate::attitude::{self, AttParams, AttState};
use crate::filters::{lp2, lp2_settled};
use crate::motors::{self, MotorParams, MotorState};
use crate::pid::{self, PidParams, PidState};
use crate::position::{self, PosParams, PosState};
use crate::{GRAVITY_MSS, filters};
use glamx::{Quat, Vec2, Vec3, Vec4};
#[allow(unused_imports)]
use khal_std::num_traits::Float;
use nexus_ctrl_model3d::{ENTRY_ATTITUDE, ENTRY_POSITION, ENTRY_RATES, Setpoint};

/// A lean asked over which the vehicle is taken to be flying hard, rad, and an attitude error and
/// an acceleration (less gravity, through the land detector's filter) over which it is taken to be
/// thrown about (`LAND_CHECK_LARGE_ANGLE_RAD`, `LAND_CHECK_ANGLE_ERROR_DEG`,
/// `LAND_CHECK_ACCEL_MOVING`, `ArduCopter/land_detector.cpp:6` to `:8`).
const LARGE_ANGLE: f32 = 15.0 * core::f32::consts::PI / 180.0;
const ANGLE_ERROR: f32 = 30.0 * core::f32::consts::PI / 180.0;
const ACCEL_MOVING: f32 = 3.0;
/// The land detector's low-pass on the acceleration, Hz (`LAND_DETECTOR_ACCEL_LPF_CUTOFF`,
/// `ArduCopter/config.h:355`).
const LAND_ACCEL_HZ: f32 = 1.0;

/// The cascade's parameters for one vehicle. Made on the host ([`crate::host::params`]) from
/// ArduPilot's own parameter values.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct ApParams {
    /// The rotation taking a vector in the body's axes as nexus has them to ArduPilot's (x forward,
    /// y right, z down), and the world's to north, east, down.
    pub body_to_frd: Quat,
    pub world_to_ned: Quat,
    pub att: AttParams,
    pub roll: PidParams,
    pub pitch: PidParams,
    pub yaw: PidParams,
    pub motors: MotorParams,
    /// The gyro's low-pass (`INS_GYRO_FILTER`, made for the sample rate ArduPilot takes its sensor
    /// to have: [`crate::filters::sensor_rate_estimate`]): b0, b1, b2; a1; a2. All 0 is no filter.
    pub gyro_b: Vec3,
    pub gyro_a1: f32,
    pub gyro_a2: f32,
    /// A step's time, s: the loop's (`SCHED_LOOP_RATE`).
    pub dt: f32,
    /// The height above mean sea level of the world's origin, m: the air's density is from it.
    pub home_alt: f32,
    /// The cutoff of the throttle's filter for a thrust asked, Hz (`PILOT_THR_FILT`).
    pub throttle_filt: f32,
    /// The position controller's, and the accelerometer's.
    pub pos: PosParams,
}

/// An environment's controller state.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct ApState {
    pub att: AttState,
    pub roll: PidState,
    pub pitch: PidState,
    pub yaw: PidState,
    pub motors: MotorState,
    /// The gyro filter's two delays, and 1 once it has had a sample.
    pub gyro_d1: Vec3,
    pub started: f32,
    pub gyro_d2: Vec3,
    pub _pad0: f32,
    pub pos: PosState,
}

impl ApState {
    /// Flying: holding `attitude` (the body's axes to north, east, down) at a throttle of
    /// `throttle`, its integrators at nothing.
    pub fn flying(attitude: Quat, throttle: f32) -> ApState {
        ApState { att: AttState::holding(attitude, throttle), roll: PidState::new(), pitch: PidState::new(), yaw: PidState::new(), motors: MotorState::flying(throttle), gyro_d1: Vec3::ZERO, started: 0.0, gyro_d2: Vec3::ZERO, _pad0: 0.0, pos: PosState::new() }
    }
}

impl Default for ApState {
    /// Level at no throttle.
    fn default() -> ApState {
        ApState::flying(Quat::IDENTITY, 0.0)
    }
}

/// The vehicle as ArduPilot has it.
#[derive(Copy, Clone, Debug)]
pub struct Vehicle {
    /// The body's axes (forward, right, down) to north, east, down.
    pub q: Quat,
    /// Body rates: roll, pitch, yaw, rad/s.
    pub rates: Vec3,
    /// North, east, down from the world's origin, m, and its velocity, m/s.
    pub position: Vec3,
    pub velocity: Vec3,
    /// What its accelerometer reads, in the body's axes, m/s^2: its acceleration less gravity's.
    pub accel: Vec3,
}

/// The rate controllers (`AC_AttitudeControl_Multi::rate_controller_run_dt`,
/// `AC_AttitudeControl_Multi.cpp:441`): the throttle's mix a step on, then each axis's PID on the
/// rate asked the loop before and the gyro, held by what the motors could not give; each output
/// with its feed-forward (the yaw's scaled as the attitude controller said).
pub fn rate_controller_run(p: &ApParams, s: &mut ApState, gyro: Vec3, dt: f32) -> Vec3 {
    attitude::update_throttle_rpy_mix(&mut s.att, &s.motors, p.motors.throttle_hover, dt);
    let target = s.att.ang_vel_body;
    let roll = pid::pid_update(&p.roll, &mut s.roll, target.x, gyro.x, dt, s.motors.limit_roll > 0.5, 1.0, 1.0) + pid::pid_ff(&p.roll, &s.roll);
    let pitch = pid::pid_update(&p.pitch, &mut s.pitch, target.y, gyro.y, dt, s.motors.limit_pitch > 0.5, 1.0, 1.0) + pid::pid_ff(&p.pitch, &s.pitch);
    let yaw = pid::pid_update(&p.yaw, &mut s.yaw, target.z, gyro.z, dt, s.motors.limit_yaw > 0.5, 1.0, 1.0) + pid::pid_ff(&p.yaw, &s.yaw) * s.att.feedforward_scalar;
    Vec3::new(roll, pitch, yaw)
}

/// The throttle's mix the vehicle asks for (`Copter::update_throttle_mix`,
/// `ArduCopter/land_detector.cpp:281`, the part for a throttle the autopilot has, which GUIDED's
/// always is): toward the attitude's side (its most, by how far the vertical loop is trusted) if a
/// lean over 15 degrees is asked, the attitude is over 30 degrees out, the vehicle is thrown
/// about, or **no descent is asked**; toward the throttle's side (its least) only while the path
/// descends and none of those.
///
/// ArduPilot runs this 50 times a second and the port every step: what the mix goes to can change
/// up to seven steps sooner here. The mix itself moves no faster for it.
pub fn update_throttle_mix(p: &ApParams, s: &mut ApState) {
    let euler = attitude::to_euler(s.att.attitude_target);
    let large_angle_request = euler.x * euler.x + euler.y * euler.y > LARGE_ANGLE * LARGE_ANGLE;
    let large_angle_error = s.att.thrust_error_angle > ANGLE_ERROR;
    let accel_moving = s.pos.land_accel.length() > ACCEL_MOVING;
    let descent_not_demanded = -s.pos.vel_desired.z >= 0.0;
    if large_angle_request || large_angle_error || accel_moving || descent_not_demanded {
        let ratio = s.pos.vel_d_control_ratio.clamp(0.0, 1.0);
        s.att.throttle_rpy_mix_desired = (1.0 - ratio) * p.att.thr_mix_min + ratio * p.att.thr_mix_max;
    } else {
        s.att.throttle_rpy_mix_desired = p.att.thr_mix_min;
    }
}

/// A step: each motor's command, 0 to 1, for the vehicle `x` and the setpoint `sp`.
///
/// A setpoint of body rates and a thrust ([`ENTRY_RATES`]) is GUIDED's `SET_ATTITUDE_TARGET` with
/// its attitude ignored; of an attitude and a thrust ([`ENTRY_ATTITUDE`]), with its rates ignored
/// (`ArduCopter/mode_guided.cpp:1026` to `:1037`); the thrust is a thrust (`GUID_OPTIONS` bit 3),
/// raised for the lean. Of a place and a heading ([`ENTRY_POSITION`]) it is GUIDED's
/// `SET_POSITION_TARGET_LOCAL_NED` with a place and a heading and nothing else
/// (`pos_control_run`, `:735`): the position controller is made ready at the vehicle's state when
/// the place is the first asked (`pos_control_start`, `:274`), and flies the heading asked as it
/// is (`AutoYaw`'s `ANGLE_RATE` with no rate, `ArduCopter/autoyaw.cpp:160`). Any other entry leaves
/// the targets as they are, and a place asked after it is flown from where the vehicle then is.
pub fn step(p: &ApParams, mix: &[Vec4; MAX_MOTORS], s: &mut ApState, sp: &Setpoint, x: &Vehicle) -> [f32; MAX_MOTORS] {
    let dt = p.dt;

    // The inertial sensor: its samples through their low-passes (a filter that has had none takes
    // the first as what it always had).
    let first = s.started < 0.5;
    let filtered = p.gyro_b != Vec3::ZERO;
    if first {
        s.started = 1.0;
        if filtered {
            s.gyro_d1 = lp2_settled(p.gyro_a1, p.gyro_a2, x.rates);
            s.gyro_d2 = s.gyro_d1;
        }
    }
    let gyro = if filtered { lp2(p.gyro_b, p.gyro_a1, p.gyro_a2, &mut s.gyro_d1, &mut s.gyro_d2, x.rates) } else { x.rates };
    position::sense_accel(&p.pos, &mut s.pos, x.accel, x.q, first);

    // The rate controllers and the motors.
    let rpy = rate_controller_run(p, s, gyro, dt);
    let density = motors::air_density_ratio(p.home_alt - x.position.z);
    let out = motors::motors_output(&p.motors, &mut s.motors, mix, rpy, density, dt);

    // The flight mode: the next loop's rate targets and throttle.
    let hover = p.motors.throttle_hover;
    if sp.entry == ENTRY_POSITION {
        let (place, velocity) = (Vec2::new(x.position.x, x.position.y), Vec2::new(x.velocity.x, x.velocity.y));
        if s.pos.active < 0.5 {
            position::init_d(&p.pos, &mut s.pos, x.position.z, x.velocity.z, s.att.throttle_in, hover);
            position::init_ne(&p.pos, &s.att, &mut s.pos, place, velocity, x.q);
        }
        position::input_pos(&p.pos, &mut s.pos, sp.v, dt);
        position::update_ne(&p.pos, &s.att, &mut s.pos, place, velocity, dt);
        let throttle = position::update_d(&p.pos, &mut s.pos, &s.motors, x.position.z, x.velocity.z, hover, dt);
        attitude::set_throttle_out(&p.att, &mut s.att, &mut s.motors, hover, throttle, true, position::THROTTLE_CUTOFF_HZ, x.q, dt);
        attitude::input_thrust_vector_heading(&p.att, &mut s.att, position::thrust_vector(&s.pos), sp.yaw, 0.0, x.q, gyro, dt);
        s.pos.active = 1.0;
    } else if sp.entry == ENTRY_ATTITUDE {
        attitude::input_quaternion(&p.att, &mut s.att, sp.q, Vec3::ZERO, x.q, gyro, dt);
        attitude::set_throttle_out(&p.att, &mut s.att, &mut s.motors, hover, sp.thrust.clamp(-1.0, 1.0), true, p.throttle_filt, x.q, dt);
        s.pos.active = 0.0;
    } else if sp.entry == ENTRY_RATES {
        attitude::input_rate_bf(&p.att, &mut s.att, sp.v, x.q, gyro, dt);
        attitude::set_throttle_out(&p.att, &mut s.att, &mut s.motors, hover, sp.thrust.clamp(-1.0, 1.0), true, p.throttle_filt, x.q, dt);
        s.pos.active = 0.0;
    } else {
        s.pos.active = 0.0;
    }

    // The vehicle's: the acceleration less gravity through the land detector's low-pass
    // (`update_land_and_crash_detectors`, `land_detector.cpp:16`), and the throttle's mix by it.
    let moving = s.pos.accel_ef + Vec3::new(0.0, 0.0, GRAVITY_MSS);
    if s.pos.land_started < 0.5 {
        s.pos.land_started = 1.0;
        s.pos.land_accel = moving;
    } else {
        s.pos.land_accel += (moving - s.pos.land_accel) * filters::lowpass_alpha(dt, LAND_ACCEL_HZ);
    }
    update_throttle_mix(p, s);
    out
}

/// A body as nexus has it, as ArduPilot has the vehicle: turned to ArduPilot's frames by the
/// parameters' rotations, its accelerometer's reading from the change of its velocity since the
/// step before (none at the first) less the world's gravity.
pub fn vehicle(p: &ApParams, s: &mut ApState, rotation: Quat, position: Vec3, linvel: Vec3, angvel: Vec3) -> Vehicle {
    let q = (p.world_to_ned * rotation * p.body_to_frd.conjugate()).normalize();
    let velocity = p.world_to_ned * linvel;
    let last = if s.started < 0.5 { velocity } else { s.pos.velocity_last };
    s.pos.velocity_last = velocity;
    let specific = (velocity - last) * (1.0 / p.dt) - Vec3::new(0.0, 0.0, p.pos.gravity);
    Vehicle { q, rates: p.body_to_frd * (rotation.conjugate() * angvel), position: p.world_to_ned * position, velocity, accel: q.conjugate() * specific }
}

/// [`step`] for a body as nexus has it ([`vehicle`]).
pub fn step_body(p: &ApParams, mix: &[Vec4; MAX_MOTORS], s: &mut ApState, sp: &Setpoint, rotation: Quat, position: Vec3, linvel: Vec3, angvel: Vec3) -> [f32; MAX_MOTORS] {
    let x = vehicle(p, s, rotation, position, linvel, angvel);
    step(p, mix, s, sp, &x)
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    #[test]
    fn the_gpu_s_layouts_are_multiples_of_16_bytes() {
        assert_eq!(core::mem::size_of::<AttParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<AttState>() % 16, 0);
        assert_eq!(core::mem::size_of::<PidParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<PidState>() % 16, 0);
        assert_eq!(core::mem::size_of::<MotorParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<MotorState>() % 16, 0);
        assert_eq!(core::mem::size_of::<position::BasicParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<PosParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<PosState>() % 16, 0);
        assert_eq!(core::mem::size_of::<ApParams>() % 16, 0);
        assert_eq!(core::mem::size_of::<ApState>() % 16, 0);
    }
}
