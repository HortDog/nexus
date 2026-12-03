//! PX4's fixed-wing attitude and rate laws (v1.18.0): `fw_att_control`
//! (`FixedwingAttitudeControl.cpp`, `.hpp`) and `fw_rate_control` (`FixedwingRateControl.cpp`,
//! with `lib/rate_control/rate_control.cpp` and `gain_compression.cpp`).
//!
//! Plain functions with their parameters and state as data, as the multicopter's are, and
//! [`fw_step`], the two stages and allocation a step on. The kernel (`gpu_ctrl_fixed_wing`) and the
//! CPU caller ([`crate::host::FwCascade`]) call the same [`fw_step_body`]. PX4's height and course
//! control for a path given in offboard is [`crate::fw_path`]: Sighthound's docs/aero/F3.md, 3.8, says how far the fixed wing
//! has got.

use crate::attitude::canonical;
use crate::filters::{alpha_of, alpha_step, lp2, lp2_reset};
use crate::fw_path::{FwPathParams, FwPathState, PATH_STARTED, fw_path_stage};
use crate::types::{BodyState, ENTRY_ATTITUDE, ENTRY_POSITION, ENTRY_RATES, MAX_MOTORS, Px4State, Setpoint};
use glamx::{Quat, Vec3, Vec4};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// The fixed-wing laws' parameters, by what PX4's modules make of theirs, as the GPU holds them
/// (each `Vec3` with a float after it; a multiple of 16 bytes).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct FwParams {
    /// The rotation taking a vector in the body's axes as nexus has them to PX4's (x forward, y
    /// right, z down), and the world's to north, east, down.
    pub body_to_frd: Quat,
    pub world_to_ned: Quat,
    /// The attitude stage's gain: 1 / `FW_R_TC`, 1 / `FW_P_TC`, 1.
    pub att_p: Vec3,
    /// Rate limits, rad/s: `FW_R_RMAX`, `FW_P_RMAX_POS`, `FW_P_RMAX_NEG`, `FW_Y_RMAX`.
    pub roll_rate_max: f32,
    /// The rate stage: `FW_RR_P`, `FW_PR_P`, `FW_YR_P`; `_I`; `_D`; `_FF`; the integrator's limits
    /// (`FW_RR_IMAX`, `FW_PR_IMAX`, `FW_YR_IMAX`).
    pub rate_p: Vec3,
    pub pitch_rate_max_pos: f32,
    pub rate_i: Vec3,
    pub pitch_rate_max_neg: f32,
    pub rate_d: Vec3,
    pub yaw_rate_max: f32,
    pub rate_ff: Vec3,
    /// Airspeeds, m/s: `FW_AIRSPD_STALL`, `FW_AIRSPD_MIN`, `FW_AIRSPD_TRIM`, `FW_AIRSPD_MAX`.
    pub airspeed_stall: f32,
    pub rate_int_lim: Vec3,
    pub airspeed_min: f32,
    /// The trims (`TRIM_ROLL`, `TRIM_PITCH`, `TRIM_YAW`) and what is added to them at the least and
    /// the most airspeed (`FW_DTRIM_*_VMIN`, `_VMAX`).
    pub trim: Vec3,
    pub airspeed_trim: f32,
    pub dtrim_vmin: Vec3,
    pub airspeed_max: f32,
    pub dtrim_vmax: Vec3,
    /// The time constant of the low-pass on the airspeed the scaling takes, s.
    pub airspeed_tc: f32,
    /// The gyro's low-pass and its derivative's, as the multicopter's parameters have them
    /// (`IMU_GYRO_CUTOFF`, `IMU_DGYRO_CUTOFF` at the step's rate), and the step, s.
    pub gyro_b: Vec3,
    pub gyro_a1: f32,
    pub gyro_a2: f32,
    pub dgyro_alpha: f32,
    pub dt: f32,
    /// The roll torque fed forward to the yaw torque (`FW_RLL_TO_YAW_FF`).
    pub roll_to_yaw_ff: f32,
    /// Gain compression's least gain (`FW_GC_GAIN_MIN`).
    pub gain_min: f32,
    /// Whether the torque is scaled with airspeed (`FW_ARSP_SCALE_EN`), 0 or 1.
    pub airspeed_scaling: u32,
    /// Gain compression (`FW_GC_EN`), 0 or 1.
    pub gain_compression: u32,
    /// Actuators (the rows of the mix).
    pub actuators: u32,
    /// The root body's local index in an environment (the kernel's; the host sets it).
    pub root: u32,
    pub _pad0: u32,
    pub _pad1: u32,
    pub _pad2: u32,
    /// The height and course control for a path ([`crate::fw_path`]).
    pub path: FwPathParams,
}

/// [`FwState::flags`]: the airspeed's low-pass has its first sample; the gyro's has.
pub const FW_STARTED: u32 = 1;
pub const FW_GYRO_STARTED: u32 = 2;

/// The fixed-wing laws' state, as the GPU holds it.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct FwState {
    pub rate_int: Vec3,
    /// The airspeed the scaling takes, low-passed.
    pub airspeed: f32,
    /// Gain compression, an axis each: the gain, its high-pass and the last input to it, and the
    /// low-pass of the high-pass's square.
    pub gc_gain: Vec3,
    /// What the attitude stage last handed the rate stage: a thrust, and (below) a rate setpoint.
    pub thrust_sp: f32,
    pub gc_hpf: Vec3,
    /// [`FW_STARTED`], [`FW_GYRO_STARTED`].
    pub flags: u32,
    pub gc_prev: Vec3,
    pub _pad0: f32,
    pub gc_lpf: Vec3,
    pub _pad1: f32,
    /// The gyro's low-pass, the last filtered rate and the angular acceleration's low-pass.
    pub gyro_d1: Vec3,
    pub _pad2: f32,
    pub gyro_d2: Vec3,
    pub _pad3: f32,
    pub gyro_prev: Vec3,
    pub _pad4: f32,
    pub dgyro: Vec3,
    pub _pad5: f32,
    pub rates_sp: Vec3,
    pub _pad6: f32,
    /// The path stage's.
    pub path: FwPathState,
}

impl Default for FwState {
    fn default() -> FwState {
        FwState::reset()
    }
}

impl FwState {
    pub fn reset() -> FwState {
        FwState {
            rate_int: Vec3::ZERO,
            airspeed: 0.0,
            gc_gain: Vec3::ONE,
            thrust_sp: 0.0,
            gc_hpf: Vec3::ZERO,
            flags: 0,
            gc_prev: Vec3::ZERO,
            _pad0: 0.0,
            gc_lpf: Vec3::ZERO,
            _pad1: 0.0,
            gyro_d1: Vec3::ZERO,
            _pad2: 0.0,
            gyro_d2: Vec3::ZERO,
            _pad3: 0.0,
            gyro_prev: Vec3::ZERO,
            _pad4: 0.0,
            dgyro: Vec3::ZERO,
            _pad5: 0.0,
            rates_sp: Vec3::ZERO,
            _pad6: 0.0,
            path: FwPathState::reset(),
        }
    }

    /// A controller that has done nothing, flying `thrust` with no rate asked until its first
    /// setpoint.
    pub fn flying(thrust: f32) -> FwState {
        let mut s = FwState::reset();
        s.thrust_sp = thrust;
        s
    }
}

/// The attitude error a fixed wing corrects (`computeAttitudeError`, `FixedwingAttitudeControl.hpp:80`):
/// the error from `q` to `q_sp` with the yaw part taken out (a fixed wing has no direct yaw
/// authority), as sin(angle / 2) times its axis, doubled.
pub fn attitude_error(q: Quat, q_sp: Quat) -> Vec3 {
    let yaw_offset = -2.0 * (q.w * q_sp.z - q.x * q_sp.y + q.y * q_sp.x - q.z * q_sp.w) / (q.w * q_sp.w - q.x * q_sp.x - q.y * q_sp.y + q.z * q_sp.z);
    let q_yaw = Quat::from_xyzw(0.0, 0.0, yaw_offset / 2.0, 1.0).normalize();
    let e = canonical(q.conjugate() * q_yaw * q_sp);
    Vec3::new(e.x, e.y, e.z) * 2.0
}

/// The airspeed the laws take: within the stall speed and the most (`get_airspeed_constrained`).
pub fn airspeed_constrained(p: &FwParams, airspeed: f32) -> f32 {
    airspeed.max(0.5).clamp(p.airspeed_stall, p.airspeed_max)
}

/// The rate setpoint for attitude `q` against `q_sp` at `airspeed` (`FixedwingAttitudeControl.cpp:265`
/// to `:291`): a gain on the error, the rates a coordinated turn at this bank has, and the limits.
pub fn fw_attitude_stage(p: &FwParams, q: Quat, q_sp: Quat, airspeed: f32) -> Vec3 {
    let mut rates = attitude_error(q, q_sp) * p.att_p;
    // Turn coordination: at a bank, the yaw rate that keeps the turn's centripetal acceleration,
    // and the pitch rate that goes with it.
    let v = airspeed_constrained(p, airspeed).max(0.1);
    let q1 = 2.0 * (q.w * q.x + q.y * q.z);
    let yawrate_ff = crate::ONE_G * q1 / v;
    let pitchrate_ff = q1 * yawrate_ff / (1.0 - 2.0 * q.x * q.x - 2.0 * q.y * q.y);
    // Only within the normal envelope: faded out between 70 and 75 degrees of tilt.
    let cos_tilt = 1.0 - 2.0 * (q.x * q.x + q.y * q.y);
    let tilt = cos_tilt.clamp(-1.0, 1.0).acos();
    let (lo, hi) = (70.0f32.to_radians(), 75.0f32.to_radians());
    let scale = if tilt <= lo {
        1.0
    } else if tilt >= hi {
        0.0
    } else {
        1.0 - (tilt - lo) / (hi - lo)
    };
    rates.y += scale * pitchrate_ff;
    rates.z += scale * yawrate_ff;
    Vec3::new(rates.x.clamp(-p.roll_rate_max, p.roll_rate_max), rates.y.clamp(-p.pitch_rate_max_neg, p.pitch_rate_max_pos), rates.z.clamp(-p.yaw_rate_max, p.yaw_rate_max))
}

/// Gain compression an axis a step on (`GainCompression::update`, `gain_compression.cpp:101`): the
/// gain is brought down while the torque it scales rings above 10 Hz, and leaks back to 1.
fn gain_compress(gain: &mut f32, hpf: &mut f32, prev: &mut f32, lpf: &mut f32, gain_min: f32, input: f32, dt: f32) -> f32 {
    let sample_freq = 1.0 / dt.clamp(1.0e-3, 100.0e-3);
    // A 5 Hz low-pass and a 10 Hz high-pass at this rate (`setLpfCutoffFrequency`,
    // `setHpfCutoffFrequency`).
    let tc = |cutoff: f32| 1.0 / (core::f32::consts::TAU * cutoff);
    let alpha_lpf = alpha_of(1.0 / sample_freq, tc(5.0));
    let alpha_hpf = tc(10.0) / (tc(10.0) + 1.0 / sample_freq);
    *hpf = alpha_hpf * *hpf + alpha_hpf * (input - *prev);
    *lpf += alpha_lpf * (*hpf * *hpf - *lpf);
    *prev = input;
    let ka = (*gain - gain_min).max(0.0);
    let ka_dot = -200.0 * ka * *lpf + 0.1 * (1.0 - *gain);
    *gain = (*gain + ka_dot * dt).clamp(gain_min, 1.0);
    *gain
}

/// The torque setpoint (roll, pitch, yaw; each -1 to 1) for body rates `rate` against `rate_sp`,
/// with the angular acceleration `accel`, at `airspeed`, a step `dt` on
/// (`FixedwingRateControl.cpp`'s `Run` and `get_airspeed_and_update_scaling`): PX4's rate law
/// (the multicopter's too) with its feed-forward and its output scaled by airspeed, gain
/// compression, the trims, and the roll torque fed forward to yaw. Flying, not landed.
pub fn fw_rate_stage(p: &FwParams, s: &mut FwState, rate: Vec3, rate_sp: Vec3, accel: Vec3, airspeed: f32, dt: f32) -> Vec3 {
    // The airspeed for the scaling, low-passed.
    let measured = airspeed.max(0.5);
    if (s.flags & FW_STARTED) == 0 {
        s.airspeed = measured;
        s.flags |= FW_STARTED;
    } else {
        s.airspeed += alpha_of(dt, p.airspeed_tc) * (measured - s.airspeed);
    }
    let v = s.airspeed;
    let scaling = if p.airspeed_scaling != 0 { p.airspeed_trim / v.max(p.airspeed_stall.max(0.1)) } else { 1.0 };

    // The trims, scheduled over airspeed.
    let mut trim = p.trim * (scaling * scaling);
    let between = |x: f32, x0: f32, x1: f32, y0: Vec3, y1: Vec3| {
        if x <= x0 {
            y0
        } else if x >= x1 {
            y1
        } else {
            y0 + (y1 - y0) * ((x - x0) / (x1 - x0))
        }
    };
    if v < p.airspeed_trim {
        trim += between(v, p.airspeed_min, p.airspeed_trim, p.dtrim_vmin, Vec3::ZERO);
    } else {
        trim += between(v, p.airspeed_trim, p.airspeed_max, Vec3::ZERO, p.dtrim_vmax);
    }

    // A positive feed-forward is scaled with airspeed; a negative one weights the setpoint.
    let ff = Vec3::new(
        if p.rate_ff.x >= 0.0 { p.rate_ff.x / scaling } else { p.rate_ff.x },
        if p.rate_ff.y >= 0.0 { p.rate_ff.y / scaling } else { p.rate_ff.y },
        if p.rate_ff.z >= 0.0 { p.rate_ff.z / scaling } else { p.rate_ff.z },
    );
    // `RateControl::update` (`rate_control.cpp:72` to `:117`), with no saturation fed back.
    let error = rate_sp - rate;
    let out = p.rate_p * error + s.rate_int - p.rate_d * accel + ff * rate_sp;
    let fade_at = 400.0f32.to_radians();
    let f = error * (1.0 / fade_at);
    let fade = (Vec3::ONE - f * f).max(Vec3::ZERO);
    s.rate_int = (s.rate_int + fade * p.rate_i * error * dt).clamp(-p.rate_int_lim, p.rate_int_lim);

    // Scaled by airspeed twice (the surfaces' force goes with its square), through gain
    // compression.
    let mut u = out * (scaling * scaling) * s.gc_gain;
    if p.gain_compression != 0 {
        let (mut g, mut h, mut pr, mut l) = (s.gc_gain, s.gc_hpf, s.gc_prev, s.gc_lpf);
        gain_compress(&mut g.x, &mut h.x, &mut pr.x, &mut l.x, p.gain_min, u.x, dt);
        gain_compress(&mut g.y, &mut h.y, &mut pr.y, &mut l.y, p.gain_min, u.y, dt);
        gain_compress(&mut g.z, &mut h.z, &mut pr.z, &mut l.z, p.gain_min, u.z, dt);
        (s.gc_gain, s.gc_hpf, s.gc_prev, s.gc_lpf) = (g, h, pr, l);
    } else {
        s.gc_gain = Vec3::ONE;
    }
    u = (u + trim).clamp(Vec3::splat(-1.0), Vec3::splat(1.0));
    u.z = (u.z + p.roll_to_yaw_ff * u.x).clamp(-1.0, 1.0);
    u
}

/// Each actuator's command for a torque setpoint and a thrust along the body's x
/// (`ControlAllocationPseudoInverse::allocate`, then `clipActuatorSetpoint`): its row of the mix
/// (roll, pitch, yaw, thrust) times them, a motor within 0 to 1 and a surface within -1 to 1
/// (`limits`: each actuator's least command in x, its most in y). A thrust of 2 % or less stops
/// the motor (`FixedwingRateControl.cpp`: "Stop motor if its setpoint is below 2%").
pub fn fw_allocate(mix: &[Vec4; MAX_MOTORS], limits: &[Vec4; MAX_MOTORS], n: u32, torque: Vec3, thrust: f32) -> [f32; MAX_MOTORS] {
    let thrust = if thrust > 0.02 { thrust } else { 0.0 };
    let mut out = [0.0f32; MAX_MOTORS];
    let mut i = 0;
    while i < n as usize && i < MAX_MOTORS {
        let m = mix[i];
        let l = limits[i];
        out[i] = (m.x * torque.x + m.y * torque.y + m.z * torque.z + m.w * thrust).clamp(l.x, l.y);
        i += 1;
    }
    out
}

/// The fixed wing's two stages and allocation a step on, in the order of PX4's work queues, as
/// [`crate::cascade::step`] is for the multicopter: the rate stage and allocation first, on the
/// rate setpoint the attitude stage left at the step before; then the attitude stage. `x` is the
/// body in PX4's frames; the airspeed is its speed along its own nose (still air). The entry is
/// [`ENTRY_RATES`], [`ENTRY_ATTITUDE`] or, for a path, [`ENTRY_POSITION`] (the setpoint's `v` the
/// place north, east, down; its `q`'s x and y the direction along the path, north and east); for
/// no entry the commands are all 0.
pub fn fw_step(p: &FwParams, mix: &[Vec4; MAX_MOTORS], limits: &[Vec4; MAX_MOTORS], s: &mut FwState, sp: &Setpoint, x: &Px4State) -> [f32; MAX_MOTORS] {
    if sp.entry > ENTRY_POSITION {
        return [0.0; MAX_MOTORS];
    }
    let dt = p.dt;
    let rate;
    if (s.flags & FW_GYRO_STARTED) == 0 {
        rate = lp2_reset(p.gyro_b, p.gyro_a1, p.gyro_a2, &mut s.gyro_d1, &mut s.gyro_d2, x.rates);
        s.dgyro = Vec3::ZERO;
        s.flags |= FW_GYRO_STARTED;
    } else {
        rate = lp2(p.gyro_b, p.gyro_a1, p.gyro_a2, &mut s.gyro_d1, &mut s.gyro_d2, x.rates);
        s.dgyro = alpha_step(s.dgyro, (rate - s.gyro_prev) * (1.0 / dt), p.dgyro_alpha);
    }
    s.gyro_prev = rate;
    let airspeed = (x.q.conjugate() * x.velocity).x;
    if sp.entry == ENTRY_RATES {
        s.rates_sp = sp.v;
        s.thrust_sp = sp.thrust;
    }
    let (rates_sp, accel) = (s.rates_sp, s.dgyro);
    let torque = fw_rate_stage(p, s, rate, rates_sp, accel, airspeed, dt);
    let out = fw_allocate(mix, limits, p.actuators, torque, s.thrust_sp);
    if sp.entry == ENTRY_ATTITUDE {
        s.rates_sp = fw_attitude_stage(p, x.q, sp.q, airspeed);
        s.thrust_sp = sp.thrust;
    }
    if sp.entry == ENTRY_POSITION {
        // A path: the attitude stage on the setpoint the path stage left at its last run, then
        // the path stage, every `every`th step from the first the path is asked (PX4's runs with
        // its local position, at half the rate of its attitude).
        if (s.path.flags & PATH_STARTED) != 0 {
            s.rates_sp = fw_attitude_stage(p, x.q, s.path.att_sp, airspeed);
            s.thrust_sp = s.path.thrust;
        }
        let every = p.path.every.max(1);
        // (Not `is_multiple_of`: the shader toolchain's Rust is older than it.)
        #[allow(clippy::manual_is_multiple_of)]
        let due = s.path.ticks % every == 0;
        if due {
            fw_path_stage(&p.path, &mut s.path, x, airspeed, sp.v, (sp.q.x, sp.q.y), dt * every as f32);
        }
        s.path.ticks += 1;
    } else {
        // Asked again later, the path stage begins again (PX4's TECS does after a second unrun).
        s.path.flags = 0;
        s.path.ticks = 0;
    }
    out
}

/// [`fw_step`] for a body as nexus has it: turned to PX4's frames by the parameters' rotations.
/// What the kernel and the CPU caller both call.
pub fn fw_step_body(p: &FwParams, mix: &[Vec4; MAX_MOTORS], limits: &[Vec4; MAX_MOTORS], s: &mut FwState, sp: &Setpoint, body: &BodyState) -> [f32; MAX_MOTORS] {
    let x = Px4State {
        q: (p.world_to_ned * body.rotation * p.body_to_frd.conjugate()).normalize(),
        rates: p.body_to_frd * (body.rotation.conjugate() * body.angvel),
        position: p.world_to_ned * body.position,
        velocity: p.world_to_ned * body.linvel,
    };
    fw_step(p, mix, limits, s, sp, &x)
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    #[test]
    fn the_gpu_s_layouts_are_multiples_of_16_bytes() {
        assert_eq!(core::mem::size_of::<FwParams>(), 240 + 192);
        assert_eq!(core::mem::size_of::<FwState>(), 160 + 96);
    }

    /// PX4 v1.18.0's fixed-wing defaults, with a 9 m/s aeroplane's airspeeds.
    fn defaults() -> FwParams {
        let rad = core::f32::consts::PI / 180.0;
        FwParams {
            att_p: Vec3::new(1.0 / 0.4, 1.0 / 0.4, 1.0),
            roll_rate_max: 70.0 * rad,
            pitch_rate_max_pos: 60.0 * rad,
            pitch_rate_max_neg: 60.0 * rad,
            yaw_rate_max: 50.0 * rad,
            rate_p: Vec3::new(0.05, 0.08, 0.05),
            rate_i: Vec3::new(0.1, 0.1, 0.1),
            rate_d: Vec3::ZERO,
            rate_ff: Vec3::new(0.5, 0.5, 0.3),
            rate_int_lim: Vec3::new(0.2, 0.4, 0.2),
            airspeed_stall: 5.5,
            airspeed_min: 7.0,
            airspeed_trim: 9.0,
            airspeed_max: 16.0,
            airspeed_scaling: 1,
            airspeed_tc: 0.0,
            trim: Vec3::ZERO,
            dtrim_vmin: Vec3::ZERO,
            dtrim_vmax: Vec3::ZERO,
            roll_to_yaw_ff: 0.0,
            gain_compression: 0,
            gain_min: 0.3,
            gyro_b: Vec3::new(1.0, 0.0, 0.0),
            gyro_a1: 0.0,
            gyro_a2: 0.0,
            dgyro_alpha: 1.0,
            dt: 0.004,
            actuators: 4,
            body_to_frd: Quat::IDENTITY,
            world_to_ned: Quat::IDENTITY,
            root: 0,
            _pad0: 0,
            _pad1: 0,
            _pad2: 0,
            path: crate::fw_path::tests::defaults(),
        }
    }

    #[test]
    fn the_stages_are_chained_a_step_apart_and_the_motor_stops_under_two_per_cent() {
        // A motor and three surfaces, a command each its own axis: the mix PX4 makes of one motor
        // and an aileron, an elevator and a rudder of torque 1.
        let mut mix = [Vec4::ZERO; MAX_MOTORS];
        mix[0] = Vec4::new(0.0, 0.0, 0.0, 1.0);
        mix[1] = Vec4::new(1.0, 0.0, 0.0, 0.0);
        mix[2] = Vec4::new(0.0, 1.0, 0.0, 0.0);
        mix[3] = Vec4::new(0.0, 0.0, 1.0, 0.0);
        let mut limits = [Vec4::new(-1.0, 1.0, 0.0, 0.0); MAX_MOTORS];
        limits[0] = Vec4::new(0.0, 1.0, 0.0, 0.0);
        let p = defaults();
        let level = Px4State { q: Quat::IDENTITY, rates: Vec3::ZERO, position: Vec3::ZERO, velocity: Vec3::new(9.0, 0.0, 0.0) };
        let ask = |q: Quat, thrust: f32| Setpoint { q, thrust, entry: ENTRY_ATTITUDE, seq: 1, ..Setpoint::none() };
        // The step a roll is asked, the surfaces have not moved (the rate setpoint is the next
        // step's) and the thrust is the last step's (none yet): the step after, the aileron has.
        let mut s = FwState::reset();
        let first = fw_step(&p, &mix, &limits, &mut s, &ask(roll(10.0), 0.3), &level);
        assert_eq!(&first[..4], &[0.0, 0.0, 0.0, 0.0]);
        let second = fw_step(&p, &mix, &limits, &mut s, &ask(roll(10.0), 0.3), &level);
        assert!((second[0] - 0.3).abs() < 1e-6 && second[1] > 0.1 && second[2].abs() < 1e-6, "{second:?}");
        // A thrust of 2 % or less stops the motor.
        let mut s = FwState::reset();
        fw_step(&p, &mix, &limits, &mut s, &ask(Quat::IDENTITY, 0.02), &level);
        assert_eq!(fw_step(&p, &mix, &limits, &mut s, &ask(Quat::IDENTITY, 0.02), &level)[0], 0.0);
        // Rates are the rate stage's own, taken at once.
        let mut s = FwState::reset();
        let rates = Setpoint { v: Vec3::new(0.5, 0.0, 0.0), thrust: 0.4, entry: ENTRY_RATES, seq: 1, ..Setpoint::none() };
        let out = fw_step(&p, &mix, &limits, &mut s, &rates, &level);
        assert!((out[0] - 0.4).abs() < 1e-6 && (out[1] - 0.275).abs() < 1e-6, "{out:?}");
        // No entry of the fixed wing's: nothing.
        let none = Setpoint::none();
        assert_eq!(fw_step(&p, &mix, &limits, &mut FwState::reset(), &none, &level), [0.0; MAX_MOTORS]);
    }

    fn roll(deg: f32) -> Quat {
        Quat::from_rotation_x(deg.to_radians())
    }

    #[test]
    fn the_attitude_error_has_no_yaw_in_it() {
        // PX4's own test (`FixedwingAttitudeControlTest.cpp`): the same attitude is no error; a
        // roll asked is a roll error; a heading asked is none (the yaw part is taken out).
        assert!(attitude_error(roll(10.0), roll(10.0)).length() < 1e-6);
        let e = attitude_error(Quat::IDENTITY, roll(20.0));
        assert!((e.x - 2.0 * 10.0f32.to_radians().sin()).abs() < 1e-6 && e.y.abs() < 1e-6 && e.z.abs() < 1e-6, "{e:?}");
        let e = attitude_error(Quat::IDENTITY, Quat::from_rotation_z(0.7));
        assert!(e.length() < 1e-6, "{e:?}");
        // A pitch asked at another heading is still a pitch error of that size.
        let e = attitude_error(Quat::IDENTITY, Quat::from_rotation_z(1.2) * Quat::from_rotation_y(0.2));
        assert!((e.y - 2.0 * 0.1f32.sin()).abs() < 1e-5 && e.x.abs() < 1e-5, "{e:?}");
    }

    #[test]
    fn a_roll_asked_is_a_roll_rate_and_a_bank_turns() {
        let p = defaults();
        // 10 degrees of roll asked from level at the trim speed: the error over the roll time
        // constant (0.4 s), and nothing else.
        let r = fw_attitude_stage(&p, Quat::IDENTITY, roll(10.0), 9.0);
        assert!((r.x - 2.0 * 5.0f32.to_radians().sin() / 0.4).abs() < 1e-5 && r.y.abs() < 1e-6 && r.z.abs() < 1e-6, "{r:?}");
        // Banked 30 degrees and asked to stay there: the turn's yaw rate, g sin 30 / V = 0.545
        // rad/s at 9 m/s, and the pitch rate that goes with it, yaw rate x tan 30.
        let r = fw_attitude_stage(&p, roll(30.0), roll(30.0), 9.0);
        let yaw = crate::ONE_G * 0.5 / 9.0;
        assert!((r.z - yaw).abs() < 1e-4 && (r.y - yaw * 30.0f32.to_radians().tan()).abs() < 1e-4 && r.x.abs() < 1e-5, "{r:?}");
        // The limits: a large roll asked is 70 degrees a second.
        let r = fw_attitude_stage(&p, Quat::IDENTITY, roll(80.0), 9.0);
        assert!((r.x - 70.0f32.to_radians()).abs() < 1e-6);
        // Under the stall speed the turn is worked out at the stall speed: banked 20 degrees,
        // g sin 20 / 5.5 = 0.610 rad/s.
        let r = fw_attitude_stage(&p, roll(20.0), roll(20.0), 1.0);
        assert!((r.z - crate::ONE_G * 20.0f32.to_radians().sin() / 5.5).abs() < 1e-4, "{r:?}");
        // And it is limited as any rate is: at 30 degrees it would be 0.891, over the 50 degrees a
        // second (0.873) the yaw rate may be.
        let r = fw_attitude_stage(&p, roll(30.0), roll(30.0), 1.0);
        assert!((r.z - 50.0f32.to_radians()).abs() < 1e-6);
    }

    #[test]
    fn the_rate_law_scales_with_airspeed() {
        let p = defaults();
        // At the trim speed: P on the error and the feed-forward on the setpoint. A roll rate of
        // 0.5 rad/s asked from none: 0.05 x 0.5 + 0.5 x 0.5 = 0.275.
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.5, 0.0, 0.0), Vec3::ZERO, 9.0, 0.004);
        assert!((u.x - 0.275).abs() < 1e-6 && u.y == 0.0 && u.z == 0.0, "{u:?}");
        // At twice the trim speed the scaling is a half: the P part a quarter, the feed-forward a
        // half (it is divided by the scaling first): 0.25 x (0.025 + 0.5).
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.5, 0.0, 0.0), Vec3::ZERO, 18.0, 0.004);
        assert!((u.x - 0.25 * (0.025 + 0.5)).abs() < 1e-6, "{u:?}");
        // Under the stall speed the scaling is the stall speed's, not more.
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.1, 0.0, 0.0), Vec3::ZERO, 1.0, 0.004);
        let k = 9.0f32 / 5.5;
        assert!((u.x - k * k * (0.005 + 0.5 / k * 0.1)).abs() < 1e-6, "{u:?}");
        // The output is never past the surface's travel.
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(50.0, -50.0, 0.0), Vec3::ZERO, 9.0, 0.004);
        assert_eq!((u.x, u.y), (1.0, -1.0));
    }

    #[test]
    fn the_integral_and_the_trims() {
        let mut p = defaults();
        p.rate_ff = Vec3::ZERO;
        let mut s = FwState::reset();
        // An error of 0.2 rad/s held 1 s: the integral is I x fade x error x t, the fade
        // 1 - (0.2 / 6.981)^2.
        for _ in 0..250 {
            fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.0, 0.2, 0.0), Vec3::ZERO, 9.0, 0.004);
        }
        let want = 0.1 * (1.0 - (0.2f32 / 400.0f32.to_radians()).powi(2)) * 0.2;
        assert!((s.rate_int.y - want).abs() < 1e-5, "{}", s.rate_int.y);
        // A pitch trim is added whole at the trim speed, and with the minimum's extra at the least.
        p.trim = Vec3::new(0.0, -0.1, 0.0);
        p.dtrim_vmin = Vec3::new(0.0, 0.05, 0.0);
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, 9.0, 0.004);
        assert!((u.y + 0.1).abs() < 1e-6);
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, 7.0, 0.004);
        let k = 9.0f32 / 7.0;
        assert!((u.y - (-0.1 * k * k + 0.05)).abs() < 1e-6, "{u:?}");
        // The roll torque fed forward to yaw.
        p.trim = Vec3::ZERO;
        p.dtrim_vmin = Vec3::ZERO;
        p.roll_to_yaw_ff = 0.2;
        p.rate_ff = Vec3::new(0.5, 0.0, 0.0);
        let mut s = FwState::reset();
        let u = fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.4, 0.0, 0.0), Vec3::ZERO, 9.0, 0.004);
        assert!((u.z - 0.2 * u.x).abs() < 1e-6 && u.x > 0.0);
    }

    #[test]
    fn gain_compression_brings_a_ringing_torque_down_and_lets_a_steady_one_be() {
        let mut p = defaults();
        p.gain_compression = 1;
        p.rate_ff = Vec3::ZERO;
        // A rate error that rings at 20 Hz with an amplitude of 5 rad/s (a torque of 0.25): after
        // 2 s the gain is well under 1. A steady error leaves it at 1.
        let mut s = FwState::reset();
        for k in 0..500 {
            let e = 5.0 * (core::f32::consts::TAU * 20.0 * k as f32 * 0.004).sin();
            fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(e, 0.0, 0.0), Vec3::ZERO, 9.0, 0.004);
        }
        assert!(s.gc_gain.x < 0.8 && s.gc_gain.x >= 0.3, "{}", s.gc_gain.x);
        assert_eq!(s.gc_gain.y, 1.0);
        let mut s = FwState::reset();
        for _ in 0..500 {
            fw_rate_stage(&p, &mut s, Vec3::ZERO, Vec3::new(0.5, 0.0, 0.0), Vec3::ZERO, 9.0, 0.004);
        }
        assert!(s.gc_gain.x > 0.999, "{}", s.gc_gain.x);
    }
}
