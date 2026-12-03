//! PX4's fixed-wing height and course control (v1.18.0) for a path given in offboard: a line through
//! a place along a direction, flown at the place's height and at the trim airspeed.
//!
//! What PX4 runs for a `SET_POSITION_TARGET_LOCAL_NED` with a place and a velocity's north and
//! east (`fw_mode_manager`'s `control_auto_path`), from its guidance down to the attitude setpoint
//! its attitude stage takes:
//!
//! - [`guide_to_path`]: `lib/npfg/DirectionalGuidance.cpp`, the course to fly for a line.
//! - [`fw_path_stage`]: `fw_lateral_longitudinal_control/FwLateralLongitudinalControl.cpp`'s `Run`:
//!   the airspeed setpoint and its slew, TECS for the pitch and the throttle, the course held by a
//!   lateral acceleration (`lib/npfg/AirspeedDirectionController.cpp`) and that as a bank.
//! - [`tecs_update`]: `lib/tecs/TECS.cpp` (the airspeed filter, the altitude reference with
//!   `lib/motion_planning/VelocitySmoothing.cpp`, the energy loops), with
//!   `lib/fw_performance_model/PerformanceModel.cpp`'s trim throttle.
//!
//! Plain functions with their parameters and state as data, in the kernel's subset. Still air:
//! PX4's wind estimate is taken as none (`guide_to_path` takes a wind; the stage gives it none),
//! and with it the course setpoint is the heading setpoint. Not here: a height rate setpoint
//! (`ManualVelocitySmoothingZ`), flaps, a service ceiling, PX4's low-height and landing
//! configurations, its other path types (waypoints, loiters, takeoff, landing).

use crate::types::Px4State;
use crate::{EPS, ONE_G};
use glamx::Quat;
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// PX4's `math::constrain`: no panic where the least is over the most (the least wins below it).
#[inline]
pub fn constrain(x: f32, lo: f32, hi: f32) -> f32 {
    if x < lo {
        lo
    } else if x > hi {
        hi
    } else {
        x
    }
}

/// The path stage's parameters, by what PX4's modules make of theirs (192 bytes).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct FwPathParams {
    /// The guidance: `NPFG_PERIOD`, `NPFG_DAMPING`, `NPFG_ROLL_TC`, `NPFG_PERIOD_SF`, and whether
    /// the period's lower and upper bounds are on (`NPFG_LB_PERIOD`, `NPFG_UB_PERIOD`; 0 or 1).
    pub npfg_period: f32,
    pub npfg_damping: f32,
    pub npfg_roll_tc: f32,
    pub npfg_period_sf: f32,
    pub npfg_lb: u32,
    pub npfg_ub: u32,
    /// The heading controller's gain, 4 pi damping / period (`setPGainFromPeriodAndDamping`).
    pub heading_p: f32,
    /// The most lateral acceleration, tan(`FW_R_LIM`) g, and the roll setpoint's slew
    /// (`FW_PN_R_SLEW_MAX`, rad/s).
    pub lateral_accel_max: f32,
    pub roll_slew: f32,
    /// `FW_GND_SPD_MIN`, m/s.
    pub gnd_spd_min: f32,
    /// True airspeed over equivalent, sqrt(1.225 / the air's density), and the trim throttle's
    /// scale for the density (`getAirDensityThrottleScale`).
    pub eas2tas: f32,
    pub throttle_density_scale: f32,
    /// `FW_AIRSPD_MIN`, `_TRIM`, `_MAX` (m/s), and the weight ratio (`getWeightRatio`).
    pub airspeed_min: f32,
    pub airspeed_trim: f32,
    pub airspeed_max: f32,
    pub weight_ratio: f32,
    /// `FW_THR_TRIM`, `FW_THR_ASPD_MIN`, `FW_THR_ASPD_MAX`, `FW_THR_MIN`, `FW_THR_MAX`.
    pub thr_trim: f32,
    pub thr_aspd_min: f32,
    pub thr_aspd_max: f32,
    pub thr_min: f32,
    pub thr_max: f32,
    /// TECS: the most climb rate (`FW_T_CLMB_MAX` over the weight ratio), the most and the least
    /// sink rate (`FW_T_SINK_MAX`; `FW_T_SINK_MIN` for the weight and the density), the climb and
    /// sink rates it aims at (`FW_T_CLMB_R_SP`, `FW_T_SINK_R_SP`), m/s; the vertical acceleration
    /// limit (`FW_T_VERT_ACC`).
    pub max_climb: f32,
    pub max_sink: f32,
    pub min_sink: f32,
    pub climb_target: f32,
    pub sink_target: f32,
    pub vert_acc: f32,
    /// 1 / `FW_T_ALT_TC`, `FW_T_HRATE_FF`, 1 / `FW_T_TAS_TC`, `FW_T_SPDWEIGHT`.
    pub alt_error_gain: f32,
    pub alt_rate_ff: f32,
    pub tas_error_gain: f32,
    pub speed_weight: f32,
    /// `FW_T_PTCH_DAMP`, `FW_T_I_GAIN_PIT`, `FW_T_SEB_R_FF`.
    pub pitch_damp: f32,
    pub integ_pitch: f32,
    pub seb_rate_ff: f32,
    /// `FW_T_THR_DAMPING`, `FW_T_THR_INTEG`, `FW_THR_SLEW_MAX`, `FW_T_STE_R_TC`, `FW_T_RLL2THR`.
    pub thr_damp: f32,
    pub integ_thr: f32,
    pub thr_slew: f32,
    pub ste_rate_tc: f32,
    pub load_factor_correction: f32,
    /// `FW_T_F_ALT_ERR` (m; at or under 0 is no fast descent).
    pub fast_alt_err: f32,
    /// `FW_P_LIM_MIN`, `FW_P_LIM_MAX`, `FW_PSP_OFF`, rad.
    pub pitch_min: f32,
    pub pitch_max: f32,
    pub psp_off: f32,
    /// The stage runs every this many steps (PX4: with its local position, every second step of
    /// 4 ms).
    pub every: u32,
    pub _pad0: u32,
    pub _pad1: u32,
    pub _pad2: u32,
    pub _pad3: u32,
}

/// [`FwPathState::flags`]: the stage has run since the path was first asked.
pub const PATH_STARTED: u32 = 1;

/// The path stage's state (96 bytes).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct FwPathState {
    /// What the stage last handed the attitude stage: an attitude and a thrust.
    pub att_sp: Quat,
    pub thrust: f32,
    pub flags: u32,
    /// Steps since the path was first asked.
    pub ticks: u32,
    /// The roll setpoint's slew.
    pub roll: f32,
    /// The airspeed setpoint's slew, and the least airspeed the guidance asked at its last run.
    pub airspeed_sp: f32,
    pub min_airspeed: f32,
    /// TECS's airspeed filter (equivalent airspeed and its rate).
    pub eas: f32,
    pub eas_rate: f32,
    /// TECS's altitude reference: its acceleration, rate and height.
    pub alt_a: f32,
    pub alt_v: f32,
    pub alt_x: f32,
    /// TECS's integrators, its setpoints (the pitch's over the trim's), its filtered total energy
    /// rate, how undersped it is and how far into a fast descent, and for how long (s).
    pub pitch_integ: f32,
    pub thr_integ: f32,
    pub pitch_sp: f32,
    pub thr_sp: f32,
    pub ste_rate: f32,
    pub undersped: f32,
    pub fast_descend: f32,
    pub fast_since: f32,
    pub _pad0: f32,
}

impl FwPathState {
    pub fn reset() -> FwPathState {
        FwPathState {
            att_sp: Quat::IDENTITY,
            thrust: 0.0,
            flags: 0,
            ticks: 0,
            roll: 0.0,
            airspeed_sp: 0.0,
            min_airspeed: 0.0,
            eas: 0.0,
            eas_rate: 0.0,
            alt_a: 0.0,
            alt_v: 0.0,
            alt_x: 0.0,
            pitch_integ: 0.0,
            thr_integ: 0.0,
            pitch_sp: 0.0,
            thr_sp: 0.0,
            ste_rate: 0.0,
            undersped: 0.0,
            fast_descend: 0.0,
            fast_since: 0.0,
            _pad0: 0.0,
        }
    }
}

// --- The guidance (lib/npfg/DirectionalGuidance.cpp) ---

const NPFG_EPSILON: f32 = 1.0e-6;
const AIRSPEED_BUFFER: f32 = 1.5;
const MIN_RADIUS: f32 = 0.5;
const PI: f32 = core::f32::consts::PI;

#[inline]
fn cross2(a: (f32, f32), b: (f32, f32)) -> f32 {
    a.0 * b.1 - a.1 * b.0
}

#[inline]
fn dot2(a: (f32, f32), b: (f32, f32)) -> f32 {
    a.0 * b.0 + a.1 * b.1
}

#[inline]
fn norm2(a: (f32, f32)) -> f32 {
    (a.0 * a.0 + a.1 * a.1).sqrt()
}

/// `bearingFeasibility` (`DirectionalGuidance.cpp:251`).
fn bearing_feasibility(wind_cross_bearing: f32, wind_dot_bearing: f32, airspeed: f32, wind_speed: f32) -> f32 {
    let cross = if wind_dot_bearing < 0.0 { wind_speed } else { wind_cross_bearing.abs() };
    let s = (PI * 0.5 * constrain((airspeed - cross) / AIRSPEED_BUFFER, 0.0, 1.0)).sin();
    s * s
}

/// `trackErrorBound` (`:214`).
fn track_error_bound(ground_speed: f32, time_const: f32) -> f32 {
    if ground_speed > 1.0 { ground_speed * time_const } else { 0.5 * time_const * (ground_speed * ground_speed + 1.0) }
}

/// `lookAheadAngle` of a normalised track error (`:229`).
fn look_ahead_angle(normalized_track_error: f32) -> f32 {
    PI * 0.5 * (normalized_track_error - 1.0) * (normalized_track_error - 1.0)
}

/// `periodLowerBound` (`:195`).
fn period_lower_bound(p: &FwPathParams, air_turn_rate: f32, wind_factor: f32, feas_on_track: f32) -> f32 {
    let period_lb = PI * p.npfg_roll_tc / p.npfg_damping;
    if air_turn_rate * wind_factor < NPFG_EPSILON || p.npfg_damping < 0.5 {
        period_lb
    } else {
        let windy = 4.0 * PI * p.npfg_roll_tc * p.npfg_damping;
        windy * feas_on_track + (1.0 - feas_on_track) * period_lb
    }
}

/// `adaptPeriod` (`:105`): the nominal period within its stability bounds.
fn adapt_period(p: &FwPathParams, ground_speed: f32, airspeed: f32, wind_speed: f32, track_error: f32, curvature: f32, feas_on_track: f32) -> f32 {
    let mut period = p.npfg_period;
    let air_turn_rate = (curvature * airspeed).abs();
    // `windFactor` (`:168`).
    let wind_factor = if wind_speed > airspeed || airspeed < NPFG_EPSILON { 2.0 } else { 2.0 * (1.0 - (1.0 - (wind_speed / airspeed).min(1.0)).sqrt()) };
    if p.npfg_lb != 0 && p.npfg_roll_tc > NPFG_EPSILON {
        let lb_zero = period_lower_bound(p, 0.0, wind_factor, feas_on_track) * p.npfg_period_sf;
        let mut lb = period_lower_bound(p, air_turn_rate, wind_factor, feas_on_track) * p.npfg_period_sf;
        let bound = track_error_bound(ground_speed, lb_zero * p.npfg_damping);
        let s = look_ahead_angle(constrain(track_error / bound, 0.0, 1.0)).sin();
        let proximity = s * s;
        lb = lb * proximity + (1.0 - proximity) * lb_zero;
        period = lb.max(period);
        if p.npfg_ub != 0 && air_turn_rate * wind_factor > NPFG_EPSILON {
            // `periodUpperBound` (`:184`).
            let ub = 4.0 * PI * p.npfg_damping / (air_turn_rate * wind_factor * feas_on_track);
            if period > ub {
                let adapted = lb.max(ub);
                period = adapted * proximity + (1.0 - proximity) * period;
            }
        }
    }
    period
}

/// The course to fly (rad from north) and the lateral acceleration to feed forward (m/s^2) for the
/// line through `on_path` along the unit vector `tangent`, of curvature `curvature`, from `pos`
/// with ground velocity `ground_vel` in a wind `wind`; all north, east
/// (`DirectionalGuidance::guideToPath`, `DirectionalGuidance.cpp:47`).
pub fn guide_to_path(p: &FwPathParams, pos: (f32, f32), ground_vel: (f32, f32), wind: (f32, f32), tangent: (f32, f32), on_path: (f32, f32), curvature: f32) -> (f32, f32) {
    let ground_speed = norm2(ground_vel);
    let airspeed = norm2((ground_vel.0 - wind.0, ground_vel.1 - wind.1));
    let wind_speed = norm2(wind);
    let signed_track_error = cross2(tangent, (pos.0 - on_path.0, pos.1 - on_path.1));
    let wind_cross_upt = cross2(wind, tangent);
    let wind_dot_upt = dot2(wind, tangent);
    let feas_on_track = bearing_feasibility(wind_cross_upt, wind_dot_upt, airspeed, wind_speed);
    let track_error = signed_track_error.abs();
    let period = adapt_period(p, ground_speed, airspeed, wind_speed, track_error, curvature, feas_on_track);
    let bound = track_error_bound(ground_speed, period * p.npfg_damping);
    let look_ahead = look_ahead_angle(constrain(track_error / bound, 0.0, 1.0));
    let (sin_la, cos_la) = (look_ahead.sin(), look_ahead.cos());
    let proximity = sin_la * sin_la;
    // `bearingVec` (`:235`): toward the path, turning along it as the path nears.
    let normal = (-tangent.1, tangent.0);
    let side = if signed_track_error < 0.0 { 1.0 } else { -1.0 };
    let bearing = (cos_la * side * normal.0 + sin_la * tangent.0, cos_la * side * normal.1 + sin_la * tangent.1);
    let feas = bearing_feasibility(cross2(wind, bearing), dot2(wind, bearing), airspeed, wind_speed);
    // `lateralAccelFF` (`:267`).
    let path_frame_curvature = curvature / (1.0 - curvature * signed_track_error).max(curvature.abs() * MIN_RADIUS);
    let tangent_ground_speed = dot2(ground_vel, tangent).max(0.0);
    let on_bearing = (airspeed * airspeed - wind_cross_upt * wind_cross_upt).max(0.0).sqrt();
    let speed_ratio = 1.0 + wind_dot_upt / on_bearing.max(NPFG_EPSILON);
    let ff = airspeed * speed_ratio * path_frame_curvature * tangent_ground_speed * feas * feas_on_track * proximity;
    (bearing.1.atan2(bearing.0), ff)
}

// --- TECS (lib/tecs/TECS.cpp) ---

/// `TECSAirspeedFilter`'s gains (`TECS.hpp:135`).
const KG00: f32 = 1.919_402_8;
const KG01: f32 = 0.259_259_26;
const KG10: f32 = 2.116_402_1;
const KG11: f32 = 0.671_791;
/// The altitude reference's jerk limit, m/s^3 (`TECS.hpp:740`).
const JERK_MAX: f32 = 1000.0;
/// How far under its least the true airspeed is "undersped", a part of the trim (`TECS.hpp:761`).
const TAS_ERROR_PERCENTAGE: f32 = 0.15;
/// `FAST_DESCEND_RAMP_UP_TIME`, s.
const FAST_DESCEND_RAMP: f32 = 2.0;

#[inline]
fn sign(x: f32) -> f32 {
    if x > 0.0 {
        1.0
    } else if x < 0.0 {
        -1.0
    } else {
        0.0
    }
}

/// `VelocitySmoothing::evaluatePoly`: (a, v, x) a time `t` on at a jerk `jt`.
#[inline]
fn poly(jt: f32, a0: f32, v0: f32, x0: f32, t: f32) -> (f32, f32, f32) {
    let t2 = t * t;
    (a0 + jt * t, v0 + a0 * t + 0.5 * jt * t2, x0 + v0 * t + 0.5 * a0 * t2 + 1.0 / 6.0 * jt * t2 * t)
}

/// A jerk-limited trajectory (acceleration, velocity, position) a step `dt` on toward the velocity
/// `vel_sp` (`VelocitySmoothing::updateDurations` then `updateTraj`, `VelocitySmoothing.cpp`): the
/// durations of its three parts worked out again from the state now, as TECS's altitude reference
/// does every update.
pub fn velocity_smoothing(state: (f32, f32, f32), vel_sp: f32, max_jerk: f32, max_accel: f32, max_vel: f32, dt: f32) -> (f32, f32, f32) {
    let (a, v, x) = state;
    let vel_sp = constrain(vel_sp, -max_vel, max_vel);
    // `computeDirection`.
    let mut vel_zero_acc = v;
    if a.abs() > EPS {
        let j_zero = -sign(a) * max_jerk;
        let t_zero = -a / j_zero;
        vel_zero_acc = v + a * t_zero + 0.5 * j_zero * t_zero * t_zero;
    }
    let mut direction = sign(vel_sp - vel_zero_acc);
    if direction == 0.0 {
        direction = sign(a);
    }
    // `updateDurationsMinimizeTotalTime`.
    let j = direction * max_jerk;
    let dv = vel_sp - v;
    let (mut t1, mut t2, mut t3) = (0.0f32, 0.0f32, 0.0f32);
    if j.abs() > EPS {
        // `computeT1(a0, v3, j_max, a_max)`.
        let delta = 2.0 * a * a + 4.0 * j * dv;
        if delta >= 0.0 {
            let sq = delta.sqrt();
            let plus = (-a + 0.5 * sq) / j;
            let minus = (-a - 0.5 * sq) / j;
            if plus >= 0.0 && a / j + plus >= 0.0 {
                t1 = plus;
            } else if minus >= 0.0 && a / j + minus >= 0.0 {
                t1 = minus;
            }
            // `saturateT1ForAccel`.
            let accel_t1 = a + j * t1;
            if accel_t1 > max_accel {
                t1 = (max_accel - a) / j;
            } else if accel_t1 < -max_accel {
                t1 = (-max_accel - a) / j;
            }
            t1 = t1.max(0.0);
        }
        t3 = (a / j + t1).max(0.0);
        let den = a + j * t1;
        if den.abs() > EPS {
            t2 = ((-0.5 * t1 * t1 * j - t1 * t3 * j - t1 * a + 0.5 * t3 * t3 * j - t3 * a + dv) / den).max(0.0);
        }
    }
    // `updateTraj` from the state now.
    let mut remain = dt;
    let first = remain.min(t1);
    let mut st = poly(j, a, v, x, first);
    remain -= first;
    if remain > 0.0 {
        let second = remain.min(t2);
        st = poly(0.0, st.0, st.1, st.2, second);
        remain -= second;
    }
    if remain > 0.0 {
        let third = remain.min(t3);
        st = poly(-j, st.0, st.1, st.2, third);
        remain -= third;
    }
    if remain > 0.0 {
        st = poly(0.0, 0.0, st.1, st.2, remain);
    }
    st
}

/// What TECS is given at an update.
#[derive(Copy, Clone, Debug)]
pub struct TecsInput {
    /// Height and height rate, m and m/s up; the height asked.
    pub altitude: f32,
    pub altitude_rate: f32,
    pub altitude_sp: f32,
    /// Equivalent airspeed, m/s, and the one asked.
    pub eas: f32,
    pub eas_sp: f32,
    /// The least equivalent airspeed at this load factor, the load factor, the trim throttle.
    pub eas_min: f32,
    pub load_factor: f32,
    pub throttle_trim: f32,
}

/// The specific energy rates' setpoints and estimates and what goes with them, a TECS update's
/// middle.
#[derive(Copy, Clone)]
struct Energy {
    spe_sp: f32,
    ske_sp: f32,
    spe_est: f32,
    ske_est: f32,
    tas: f32,
    pitch_min: f32,
    pitch_max: f32,
    ste_max: f32,
    ste_min: f32,
}

/// `_calcPitchControlSebRate` with `_updateSpeedAltitudeWeights`: the energy balance rate's
/// setpoint and estimate.
fn seb_rate(p: &FwPathParams, s: &FwPathState, e: &Energy) -> (f32, f32) {
    let max_ratio = s.undersped.max(s.fast_descend);
    let weight = max_ratio * 2.0 + (1.0 - max_ratio) * constrain(p.speed_weight, 0.0, 2.0);
    let (spe_w, ske_w) = (constrain(2.0 - weight, 0.0, 2.0), constrain(weight, 0.0, 2.0));
    (e.spe_sp * spe_w - e.ske_sp * ske_w, e.spe_est * spe_w - e.ske_est * ske_w)
}

/// `_calcPitchControlOutput`.
fn pitch_output(p: &FwPathParams, s: &FwPathState, e: &Energy, seb: (f32, f32)) -> f32 {
    let airspeed = if e.tas > EPS { e.tas } else { p.airspeed_trim };
    let correction = (seb.0 - seb.1) * p.pitch_damp + p.seb_rate_ff * seb.0;
    constrain(correction / (airspeed * ONE_G) + s.pitch_integ, e.pitch_min, e.pitch_max)
}

/// `_calcThrottleControlSteRate`'s setpoint.
fn ste_setpoint(p: &FwPathParams, e: &Energy, load_factor: f32) -> f32 {
    constrain(e.spe_sp + e.ske_sp + p.load_factor_correction * (load_factor - 1.0), e.ste_min, e.ste_max)
}

/// `_calcThrottleControlOutput`.
fn throttle_output(p: &FwPathParams, s: &FwPathState, e: &Energy, ste_sp: f32, throttle_trim: f32) -> f32 {
    let to_throttle = 1.0 / (e.ste_max - e.ste_min);
    let predicted = if ste_sp >= EPS { throttle_trim + ste_sp * (p.thr_max - throttle_trim) / e.ste_max } else { throttle_trim - ste_sp * (throttle_trim - p.thr_min) / e.ste_min };
    let throttle = (ste_sp - s.ste_rate) * p.thr_damp * to_throttle + predicted + s.thr_integ;
    constrain(s.undersped * p.thr_max + (1.0 - s.undersped) * throttle, p.thr_min, p.thr_max)
}

/// TECS a step `dt` on, or begun (`TECS::update`, `TECS.cpp:718`, with an airspeed sensor and its
/// underspeed detection on): the pitch setpoint over the trim's and the throttle setpoint are left
/// in `s`. `begin` is its first update, or one after it has not run.
pub fn tecs_update(p: &FwPathParams, s: &mut FwPathState, x: &TecsInput, dt: f32, begin: bool) {
    let tas_min = p.eas2tas * x.eas_min;
    let tas_max = p.eas2tas * p.airspeed_max;
    let ste_max = p.max_climb.max(EPS) * ONE_G;
    let ste_min = -p.min_sink.max(EPS) * ONE_G;
    let mut e = Energy { spe_sp: 0.0, ske_sp: 0.0, spe_est: 0.0, ske_est: 0.0, tas: 0.0, pitch_min: p.pitch_min - p.psp_off, pitch_max: p.pitch_max - p.psp_off, ste_max, ste_min };
    // `_detectUnderspeed`.
    let underspeed = |tas: f32| {
        let bound = TAS_ERROR_PERCENTAGE * p.airspeed_trim;
        let fully = (tas_min - bound - bound).max(0.0);
        let starting = (tas_min - bound).max(fully);
        1.0 - constrain((tas - fully) / (starting - fully).max(EPS), 0.0, 1.0)
    };
    // `_calcAirspeedControlOutput`.
    let tas_rate_sp = |tas_sp: f32, tas: f32, fast_descend: f32| {
        let scale = fast_descend * 0.5 + 0.5;
        constrain((tas_sp - tas) * p.tas_error_gain, scale * ste_min / tas.max(EPS), scale * ste_max / tas.max(EPS))
    };
    if begin {
        // `TECS::initialize` and `TECSControl::initialize`: the reference at the height and rate it
        // has, the airspeed setpoint the airspeed it has, the setpoints as the laws give them.
        s.alt_a = 0.0;
        s.alt_v = x.altitude_rate;
        s.alt_x = x.altitude;
        s.eas = x.eas;
        s.eas_rate = 0.0;
        s.pitch_integ = 0.0;
        s.thr_integ = 0.0;
        s.fast_descend = 0.0;
        s.fast_since = 0.0;
        let tas = p.eas2tas * x.eas;
        e.tas = tas;
        let alt_rate_sp = constrain(p.alt_rate_ff * x.altitude_rate, -p.max_sink, p.max_climb);
        e.spe_sp = alt_rate_sp * ONE_G;
        e.ske_sp = tas * tas_rate_sp(tas, tas, 0.0);
        e.spe_est = x.altitude_rate * ONE_G;
        e.ske_est = 0.0;
        s.undersped = underspeed(tas);
        let seb = seb_rate(p, s, &e);
        s.pitch_sp = pitch_output(p, s, &e, seb);
        s.ste_rate = e.spe_est + e.ske_est;
        let ste_sp = ste_setpoint(p, &e, x.load_factor);
        s.thr_sp = throttle_output(p, s, &e, ste_sp, x.throttle_trim);
        return;
    }
    // `_setFastDescend`.
    if p.fast_alt_err > EPS && x.altitude_sp + p.fast_alt_err < x.altitude {
        s.fast_descend = constrain(s.fast_descend.max(s.fast_since / FAST_DESCEND_RAMP), 0.0, 1.0);
        s.fast_since += dt;
    } else if s.fast_descend > EPS && p.fast_alt_err > EPS {
        s.fast_descend = constrain((x.altitude - x.altitude_sp - 5.0) / p.fast_alt_err, 0.0, 1.0);
        s.fast_since = 0.0;
    } else {
        s.fast_descend = 0.0;
        s.fast_since = 0.0;
    }
    // `TECSAirspeedFilter::update`, with no airspeed rate measured.
    let predicted = s.eas + dt * s.eas_rate;
    let (i0, i1) = (x.eas - predicted, -s.eas_rate);
    let mut speed = predicted + dt * (KG00 * i0 + KG01 * i1);
    let mut rate = s.eas_rate + dt * (KG10 * i0 + KG11 * i1);
    if speed < EPS {
        speed = 0.0;
        let wanted = (-predicted / dt - KG01 * i1) / KG00;
        rate = s.eas_rate + dt * (KG10 * wanted + KG11 * i1);
    }
    s.eas = speed;
    s.eas_rate = rate;
    // `TECSAltitudeReferenceModel::update` for a height asked.
    if 1.0 - s.fast_descend < EPS {
        s.alt_a = 0.0;
        s.alt_v = x.altitude_rate;
        s.alt_x = x.altitude;
    } else {
        let to_target = x.altitude_sp - s.alt_x;
        // `computeMaxSpeedFromDistance` (`TrajMath.hpp:61`) to a stop.
        let b = 4.0 * p.vert_acc * p.vert_acc / JERK_MAX;
        let c = -2.0 * p.vert_acc * to_target.abs();
        let max_speed = (0.5 * (-b + (b * b - 4.0 * c).sqrt())).max(0.0);
        let rate_target = constrain(if to_target < 0.0 { -max_speed } else { max_speed }, -p.sink_target.min(p.max_sink), p.climb_target.min(p.max_climb));
        let st = velocity_smoothing((s.alt_a, s.alt_v, s.alt_x), rate_target, JERK_MAX, p.vert_acc, p.max_climb.max(p.max_sink), dt);
        s.alt_a = st.0;
        s.alt_v = st.1;
        s.alt_x = st.2;
    }
    // `TECSControl::update`.
    let tas_sp = p.eas2tas * x.eas_sp + (tas_max - p.eas2tas * x.eas_sp) * s.fast_descend;
    let tas = p.eas2tas * s.eas;
    e.tas = tas;
    let alt_rate_sp = constrain((s.alt_x - x.altitude) * p.alt_error_gain + p.alt_rate_ff * s.alt_v, -p.max_sink, p.max_climb);
    e.spe_sp = alt_rate_sp * ONE_G;
    e.ske_sp = tas_sp * tas_rate_sp(tas_sp, tas, s.fast_descend);
    e.spe_est = x.altitude_rate * ONE_G;
    e.ske_est = tas * (p.eas2tas * s.eas_rate);
    s.undersped = underspeed(tas);
    // `_calcPitchControl`.
    let seb = seb_rate(p, s, &e);
    if p.integ_pitch > EPS {
        let mut input = (seb.0 - seb.1) * p.integ_pitch / (tas.max(tas_min) * ONE_G);
        if s.pitch_sp >= e.pitch_max {
            input = input.min(0.0);
        } else if s.pitch_sp <= e.pitch_min {
            input = input.max(0.0);
        }
        s.pitch_integ += input * dt;
    } else {
        s.pitch_integ = 0.0;
    }
    let pitch = pitch_output(p, s, &e, seb);
    let increment = dt * p.vert_acc / tas.max(EPS);
    s.pitch_sp = constrain(constrain(pitch, s.pitch_sp - increment, s.pitch_sp + increment), e.pitch_min, e.pitch_max);
    // `_calcThrottleControl`.
    s.ste_rate += crate::filters::alpha_of(dt, p.ste_rate_tc) * (e.spe_est + e.ske_est - s.ste_rate);
    let ste_sp = ste_setpoint(p, &e, x.load_factor);
    let mut throttle = p.thr_min;
    if 1.0 - s.fast_descend >= EPS {
        if p.integ_thr > EPS {
            let mut input = (ste_sp - s.ste_rate) * p.integ_thr * dt / (ste_max - ste_min) * (1.0 - s.undersped);
            if s.thr_sp >= p.thr_max {
                input = input.min(0.0);
            }
            if s.thr_sp <= p.thr_min {
                input = input.max(0.0);
            }
            s.thr_integ += input;
        } else {
            s.thr_integ = 0.0;
        }
        throttle = (1.0 - s.fast_descend) * throttle_output(p, s, &e, ste_sp, x.throttle_trim) + s.fast_descend * p.thr_min;
    }
    if p.thr_slew.abs() > EPS {
        let limit = dt * (p.thr_max - p.thr_min) * p.thr_slew;
        throttle = constrain(throttle, s.thr_sp - limit, s.thr_sp + limit);
    }
    s.thr_sp = constrain(throttle, p.thr_min, p.thr_max);
}

/// The throttle that holds level flight at an equivalent airspeed (`PerformanceModel::getTrimThrottle`).
pub fn trim_throttle(p: &FwPathParams, eas_sp: f32) -> f32 {
    let mut trim = p.thr_trim;
    if p.thr_aspd_min > EPS && eas_sp < p.airspeed_trim && p.airspeed_trim - p.airspeed_min > EPS {
        trim = p.thr_trim - (p.thr_trim - p.thr_aspd_min) / (p.airspeed_trim - p.airspeed_min) * (p.airspeed_trim - eas_sp);
    } else if p.thr_aspd_max > EPS && eas_sp > p.airspeed_trim && p.airspeed_max - p.airspeed_trim > EPS {
        trim = p.thr_trim + (p.thr_aspd_max - p.thr_trim) / (p.airspeed_max - p.airspeed_trim) * (eas_sp - p.airspeed_trim);
    }
    constrain(trim * p.throttle_density_scale, p.thr_min, p.thr_max)
}

/// Roll, pitch and yaw of an attitude as PX4's `Eulerf` has them (`matrix/Euler.hpp:84`).
pub fn euler(q: Quat) -> (f32, f32, f32) {
    let theta = constrain(-2.0 * (q.x * q.z - q.w * q.y), -1.0, 1.0).asin();
    if (theta - PI * 0.5).abs() < 1.0e-3 {
        (0.0, theta, (2.0 * (q.y * q.z - q.w * q.x)).atan2(2.0 * (q.x * q.z + q.w * q.y)))
    } else if (theta + PI * 0.5).abs() < 1.0e-3 {
        (0.0, theta, (-2.0 * (q.y * q.z - q.w * q.x)).atan2(-2.0 * (q.x * q.z + q.w * q.y)))
    } else {
        ((2.0 * (q.y * q.z + q.w * q.x)).atan2(1.0 - 2.0 * (q.x * q.x + q.y * q.y)), theta, (2.0 * (q.x * q.y + q.w * q.z)).atan2(1.0 - 2.0 * (q.y * q.y + q.z * q.z)))
    }
}

/// The attitude of a roll, a pitch and a yaw (`Quatf(Eulerf)`).
pub fn from_euler(roll: f32, pitch: f32, yaw: f32) -> Quat {
    let (sr, cr) = ((roll * 0.5).sin(), (roll * 0.5).cos());
    let (sp, cp) = ((pitch * 0.5).sin(), (pitch * 0.5).cos());
    let (sy, cy) = ((yaw * 0.5).sin(), (yaw * 0.5).cos());
    Quat::from_xyzw(sr * cp * cy - cr * sp * sy, cr * sp * cy + sr * cp * sy, cr * cp * sy - sr * sp * cy, cr * cp * cy + sr * sp * sy)
}

/// The path stage a run on (every [`FwPathParams::every`] steps; `dt` is the time since its last):
/// the attitude and thrust setpoints, left in `s`, for the body `x` (PX4's frames) flying the
/// equivalent airspeed `eas`, asked the line through `place` (north, east, down) along `along`
/// (north, east) at the place's height. `FixedWingModeManager::control_auto_path` and
/// `FwLateralLongitudinalControl::Run`.
pub fn fw_path_stage(p: &FwPathParams, s: &mut FwPathState, x: &Px4State, eas: f32, place: glamx::Vec3, along: (f32, f32), dt: f32) {
    let begin = (s.flags & PATH_STARTED) == 0;
    let (roll_now, _pitch_now, yaw) = euler(x.q);
    let load_factor = 1.0 / roll_now.cos().max(EPS);
    let eas_min = p.airspeed_min * (p.weight_ratio * load_factor).sqrt();
    // `adapt_airspeed_setpoint`: the trim airspeed, no less than the guidance asked at its last
    // run, within the least and the most, slewed at 1 m/s^2. PX4's slew begins from the airspeed
    // it has only at the controller's first run ever, which is on the ground before it is armed
    // (the controller runs in any mode that holds a place or a height), where it comes to the
    // trim within seconds and is left there: so a path begun in flight begins at the trim. (Measured
    // against PX4 flying 10.3 m/s with a trim of 9: its throttle's first four values on a path
    // were 0.2526, 0.2069, 0.2022, 0.1983; the port's begun from the airspeed it had 0.252, 0.249,
    // 0.244, and begun at the trim 0.2531, 0.2063, 0.2016, 0.1979.)
    let trim = constrain(p.airspeed_trim * p.weight_ratio.sqrt(), p.airspeed_min, p.airspeed_max);
    let asked = constrain(trim.max(s.min_airspeed), eas_min, p.airspeed_max);
    if begin {
        s.airspeed_sp = asked;
    } else if s.airspeed_sp < eas_min {
        s.airspeed_sp = eas_min;
    } else if s.airspeed_sp > p.airspeed_max {
        s.airspeed_sp = p.airspeed_max;
    } else {
        s.airspeed_sp += constrain(asked - s.airspeed_sp, -dt, dt);
    }
    let eas_sp = s.airspeed_sp;

    // The height: TECS, the pitch's trim taken out before it and put back after.
    let input = TecsInput { altitude: -x.position.z, altitude_rate: -x.velocity.z, altitude_sp: -place.z, eas, eas_sp, eas_min, load_factor, throttle_trim: trim_throttle(p, eas_sp) };
    tecs_update(p, s, &input, dt, begin);
    let pitch_sp = s.pitch_sp + p.psp_off;

    // The course: the guidance's for the line, held by a lateral acceleration, flown as a bank.
    let ground_vel = (x.velocity.x, x.velocity.y);
    let length = norm2(along);
    let (course, ff) = if length <= EPS { (0.0, 0.0) } else { guide_to_path(p, (x.position.x, x.position.y), ground_vel, (0.0, 0.0), (along.0 / length, along.1 / length), (place.x, place.y), 0.0) };
    // `getMinAirspeedForCurrentBearing` in still air, for the next run.
    s.min_airspeed = (if p.gnd_spd_min > 0.0 { p.gnd_spd_min } else { 0.0 }).min(p.airspeed_max * p.eas2tas) / p.eas2tas;
    // `AirspeedDirectionController::controlHeading`.
    let airspeed = norm2(ground_vel);
    let heading = ground_vel.1.atan2(ground_vel.0);
    let air = (heading.cos() * airspeed, heading.sin() * airspeed);
    let unit_sp = (course.cos(), course.sin());
    let (dot, cross) = (dot2(air, unit_sp), cross2(air, unit_sp));
    let mut lateral = if dot < 0.0 { p.heading_p * if cross < 0.0 { -airspeed } else { airspeed } } else { p.heading_p * cross };
    lateral = constrain(lateral + ff, -p.lateral_accel_max, p.lateral_accel_max);
    let roll_sp = (lateral / ONE_G).atan();
    s.roll += constrain(roll_sp - s.roll, -p.roll_slew * dt, p.roll_slew * dt);

    s.att_sp = from_euler(s.roll, pitch_sp, yaw);
    s.thrust = s.thr_sp;
    s.flags |= PATH_STARTED;
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
pub(crate) mod tests {
    use super::*;
    use glamx::Vec3;

    /// PX4 v1.18.0's defaults with a 9 m/s aeroplane's airspeeds and trim throttle (0.2), at sea
    /// level.
    pub(crate) fn defaults() -> FwPathParams {
        let rad = PI / 180.0;
        FwPathParams {
            npfg_period: 10.0,
            npfg_damping: 0.7,
            npfg_roll_tc: 0.5,
            npfg_period_sf: 1.5,
            npfg_lb: 1,
            npfg_ub: 1,
            heading_p: 4.0 * PI * 0.7 / 10.0,
            lateral_accel_max: (50.0 * rad).tan() * ONE_G,
            roll_slew: 90.0 * rad,
            gnd_spd_min: 5.0,
            eas2tas: 1.0,
            throttle_density_scale: 1.0,
            airspeed_min: 7.0,
            airspeed_trim: 9.0,
            airspeed_max: 16.0,
            weight_ratio: 1.0,
            thr_trim: 0.2,
            thr_aspd_min: 0.0,
            thr_aspd_max: 0.0,
            thr_min: 0.0,
            thr_max: 1.0,
            max_climb: 5.0,
            max_sink: 5.0,
            min_sink: 2.0,
            climb_target: 3.0,
            sink_target: 2.0,
            vert_acc: 7.0,
            alt_error_gain: 1.0 / 5.0,
            alt_rate_ff: 0.5,
            tas_error_gain: 1.0 / 5.0,
            speed_weight: 1.0,
            pitch_damp: 0.1,
            integ_pitch: 0.1,
            seb_rate_ff: 1.0,
            thr_damp: 0.05,
            integ_thr: 0.02,
            thr_slew: 0.0,
            ste_rate_tc: 0.4,
            load_factor_correction: 15.0,
            fast_alt_err: -1.0,
            pitch_min: -30.0 * rad,
            pitch_max: 30.0 * rad,
            psp_off: 0.0,
            every: 2,
            _pad0: 0,
            _pad1: 0,
            _pad2: 0,
            _pad3: 0,
        }
    }

    #[test]
    fn the_gpu_s_layouts_are_multiples_of_16_bytes() {
        assert_eq!(core::mem::size_of::<FwPathParams>(), 192);
        assert_eq!(core::mem::size_of::<FwPathState>(), 96);
    }

    #[test]
    fn the_guidance_flies_along_the_path_on_it_and_at_it_from_far_off() {
        let p = defaults();
        let north = (1.0, 0.0);
        // On the path: its direction, and nothing fed forward on a straight line.
        let (course, ff) = guide_to_path(&p, (50.0, 0.0), (9.0, 0.0), (0.0, 0.0), north, (0.0, 0.0), 0.0);
        assert!(course.abs() < 1.0e-6 && ff == 0.0, "{course} {ff}");
        // Beyond the track error bound (9 m/s x 10 s x 0.7 = 63 m) to its east: due west, at it.
        let (course, _) = guide_to_path(&p, (50.0, 100.0), (9.0, 0.0), (0.0, 0.0), north, (0.0, 0.0), 0.0);
        assert!((course + PI / 2.0).abs() < 1.0e-6, "{course}");
        // Half the bound to its west: the look-ahead angle is pi/2 x (0.5 - 1)^2 = 22.5 degrees, so
        // the course is 90 - 22.5 = 67.5 degrees east of north.
        let (course, _) = guide_to_path(&p, (50.0, -0.5 * 9.0 * 10.0 * 0.7), (9.0, 0.0), (0.0, 0.0), north, (0.0, 0.0), 0.0);
        assert!((course.to_degrees() - 67.5).abs() < 1.0e-3, "{}", course.to_degrees());
    }

    #[test]
    fn the_trajectory_comes_to_a_velocity_within_its_acceleration() {
        // From rest to 2 m/s at no more than 7 m/s^2 and 1000 m/s^3: 2 / 7 s and the jerk's 7 ms.
        let (mut st, mut most) = ((0.0f32, 0.0f32, 0.0f32), 0.0f32);
        for k in 0..125 {
            st = velocity_smoothing(st, 2.0, 1000.0, 7.0, 5.0, 0.008);
            most = most.max(st.0);
            if k == 12 {
                assert!((st.1 - 7.0 * (0.104 - 0.0035)).abs() < 0.03, "{st:?}");
            }
        }
        assert!(most <= 7.0 + 1.0e-3 && (st.1 - 2.0).abs() < 1.0e-4 && st.0.abs() < 1.0e-3, "{st:?} {most}");
        // The height it came through: 2 m/s for a second, less the 0.29 s of getting there.
        assert!((st.2 - (2.0 - 2.0 * 0.5 * (2.0 / 7.0 + 0.007))).abs() < 0.01, "{st:?}");
    }

    #[test]
    fn tecs_begins_at_the_trim_and_climbs_when_asked_higher() {
        let p = defaults();
        let mut s = FwPathState::reset();
        let level = TecsInput { altitude: 100.0, altitude_rate: 0.0, altitude_sp: 100.0, eas: 9.0, eas_sp: 9.0, eas_min: 7.0, load_factor: 1.0, throttle_trim: 0.2 };
        tecs_update(&p, &mut s, &level, 0.008, true);
        // Level at the airspeed asked: no pitch over the trim's, the trim throttle.
        assert!(s.pitch_sp.abs() < 1.0e-6 && (s.thr_sp - 0.2).abs() < 1.0e-6, "{} {}", s.pitch_sp, s.thr_sp);
        // Held there asked 10 m higher, a second on: the reference climbs at the 3 m/s it aims at
        // and is 2.4 m up, so the climb rate asked is 2.4 / 5 + 0.5 x 3 = 1.97 m/s, 19.3 m^2/s^3 of
        // the 49 a full throttle is taken to give: 0.2 + 0.8 x 19.3 / 49 = 0.52, and a hundredth
        // each from the damping and the integrator.
        let higher = TecsInput { altitude_sp: 110.0, ..level };
        for _ in 0..125 {
            tecs_update(&p, &mut s, &higher, 0.008, false);
        }
        assert!((s.alt_v - 3.0).abs() < 1.0e-3 && s.alt_x > 102.0, "{} {}", s.alt_v, s.alt_x);
        assert!(s.pitch_sp > 0.1 && (s.thr_sp - 0.54).abs() < 0.02, "{} {}", s.pitch_sp, s.thr_sp);
        // Slow by half the airspeed: fully undersped, the throttle wide open.
        let slow = TecsInput { eas: 2.0, ..level };
        for _ in 0..500 {
            tecs_update(&p, &mut s, &slow, 0.008, false);
        }
        assert!(s.undersped > 0.99 && (s.thr_sp - 1.0).abs() < 1.0e-6, "{} {}", s.undersped, s.thr_sp);
    }

    #[test]
    fn euler_angles_and_back() {
        let q = from_euler(0.3, -0.2, 1.1);
        let (r, p, y) = euler(q);
        assert!((r - 0.3).abs() < 1.0e-6 && (p + 0.2).abs() < 1.0e-6 && (y - 1.1).abs() < 1.0e-6);
    }

    #[test]
    fn the_stage_banks_toward_a_course_to_its_right() {
        let p = defaults();
        let mut s = FwPathState::reset();
        // Flying north at 9 m/s, 100 m up, on a line that runs north-east through where it is.
        let x = Px4State { q: Quat::IDENTITY, rates: Vec3::ZERO, position: Vec3::new(0.0, 0.0, -100.0), velocity: Vec3::new(9.0, 0.0, 0.0) };
        for _ in 0..63 {
            fw_path_stage(&p, &mut s, &x, 9.0, Vec3::new(0.0, 0.0, -100.0), (1.0, 1.0), 0.008);
        }
        // The heading error is 45 degrees: 0.8796 x 9 x sin(45) = 5.60 m/s^2, a bank of 29.7 degrees,
        // come to at 90 degrees a second.
        let (roll, pitch, _) = euler(s.att_sp);
        assert!((roll.to_degrees() - (5.598f32 / ONE_G).atan().to_degrees()).abs() < 0.1, "{}", roll.to_degrees());
        assert!(pitch.abs() < 0.02 && (s.thrust - 0.2).abs() < 0.3, "{pitch} {}", s.thrust);
    }
}
