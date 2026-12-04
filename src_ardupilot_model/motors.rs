//! The motors: ArduPilot's `AP_MotorsMulticopter::output` for a matrix frame that is flying
//! (`libraries/AP_Motors/AP_MotorsMulticopter.cpp:269`): the throttle's filter, the mix
//! (`AP_MotorsMatrix::output_armed_stabilizing`, `AP_MotorsMatrix.cpp:213`), each motor's thrust as
//! an actuator's command and that as a pulse.

use crate::MAX_MOTORS;
use crate::filters::{lowpass, lowpass_alpha};
use glamx::{Vec3, Vec4};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// The motors' parameters. Made on the host from ArduPilot's own values; the comments name the
/// parameter each comes from.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct MotorParams {
    /// A motor's command at no thrust and at all of it, 0 to 1 (`MOT_SPIN_MIN`, `MOT_SPIN_MAX`).
    pub spin_min: f32,
    pub spin_max: f32,
    /// The pulse, microseconds, of a command of 0 and of 1 (`MOT_PWM_MIN`, `MOT_PWM_MAX`).
    pub pwm_min: f32,
    pub pwm_max: f32,
    /// The yaw the mix always leaves room for, 0 to 1 (`MOT_YAW_HEADROOM` over 1 000).
    pub yaw_headroom: f32,
    /// The throttle that holds it up, 0 to 1 (`MOT_THST_HOVER`).
    pub throttle_hover: f32,
    /// How many motors.
    pub motors: u32,
    /// 1 if thrust is scaled for the air's density (ArduCopter's is: `AP_MOTORS_DENSITY_COMP`).
    pub density_comp: u32,
}

/// The motors' state: what the attitude controller gave them, the throttle's filter, and what the
/// mix could not give (the rate controllers hold their integrators by it).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct MotorState {
    /// The throttle asked, 0 to 1 (`AP_Motors::set_throttle`), and the cutoff of its filter, Hz
    /// (`set_throttle_filter_cutoff`; 0 is none).
    pub throttle_in: f32,
    pub throttle_cutoff: f32,
    /// The throttle through its filter (`_throttle_filter`).
    pub throttle_filter: f32,
    /// The most the average of the motors may be raised to for the attitude's sake
    /// (`set_throttle_avg_max`).
    pub throttle_avg_max: f32,
    /// The throttle the mix gave (`_throttle_out`).
    pub throttle_out: f32,
    /// 1 where the mix could not give what was asked (`AP_Motors::limit`).
    pub limit_roll: f32,
    pub limit_pitch: f32,
    pub limit_yaw: f32,
    pub limit_throttle_lower: f32,
    pub limit_throttle_upper: f32,
    pub _pad0: f32,
    pub _pad1: f32,
}

impl MotorState {
    /// Flying a throttle of `throttle` with nothing limited.
    pub fn flying(throttle: f32) -> MotorState {
        MotorState {
            throttle_in: throttle,
            throttle_cutoff: 0.0,
            throttle_filter: throttle,
            throttle_avg_max: throttle,
            throttle_out: throttle,
            limit_roll: 0.0,
            limit_pitch: 0.0,
            limit_yaw: 0.0,
            limit_throttle_lower: 0.0,
            limit_throttle_upper: 0.0,
            _pad0: 0.0,
            _pad1: 0.0,
        }
    }
}

/// The air's density over sea level's (1.225 kg/m^3) at a height above mean sea level, by the 1976
/// standard atmosphere's lowest layer as ArduPilot has it (`AP_Baro::get_air_density_for_alt_amsl`,
/// `AP_Baro_atmosphere.cpp:211`, with the table's first row, `:83`: from 5 000 m below sea level,
/// 320.65 K and 1.930467 kg/m^3 there, a lapse of 6.5 K a kilometre; good to 11 km).
pub fn air_density_ratio(alt_amsl: f32) -> f32 {
    const RADIUS_EARTH: f32 = 6356.766e3;
    const R_SPECIFIC: f32 = 287.053_07;
    const BASE_M: f32 = -5000.0;
    const BASE_K: f32 = 320.65;
    const BASE_DENSITY: f32 = 1.930_467;
    const LAPSE: f32 = -6.5e-3;
    // `geometric_alt_to_geopotential` (`:131`).
    let alt = (RADIUS_EARTH * alt_amsl) / (RADIUS_EARTH + alt_amsl);
    let temp = BASE_K + LAPSE * (alt - BASE_M);
    let fac = crate::GRAVITY_MSS / (LAPSE * R_SPECIFIC);
    let rho = BASE_DENSITY * (temp / BASE_K).powf(-(fac + 1.0));
    rho / 1.225
}

/// The gain every thrust is given for the air's density (`Thrust_Linearization::get_compensation_gain`,
/// `AP_Motors_Thrust_Linearization.cpp:190`): 1 over the density ratio held to 0.5 to 1.25, if the
/// ratio is between 0.3 and 1.5. The ratio is to sea level: at 440 m it is 0.958, and every thrust
/// is 1.043 of what was asked. (No battery's voltage is compensated for: `lift_max` is 1.)
pub fn compensation_gain(p: &MotorParams, density_ratio: f32) -> f32 {
    if p.density_comp != 0 && density_ratio > 0.3 && density_ratio < 1.5 {
        1.0 / density_ratio.clamp(0.5, 1.25)
    } else {
        1.0
    }
}

/// A step of the motors: each motor's command, 0 to 1, for the roll, pitch and yaw asked (`rpy`:
/// each the rate controller's output with its feed-forward, -1 to 1) and the throttle `s` has, in
/// air of `density_ratio` of sea level's. `mix` has a row a motor: its roll, pitch, yaw and
/// throttle factors ([`crate::motors::factors`]).
///
/// `AP_MotorsMulticopter::output` (`AP_MotorsMulticopter.cpp:269`), its spool state
/// `THROTTLE_UNLIMITED`:
/// - `update_throttle_filter` (`:344`): the throttle through its low-pass, held to 0 to 1;
/// - `output_logic` (`:805`): the limits cleared, the most throttle 1;
/// - `AP_MotorsMatrix::output_armed_stabilizing` (`AP_MotorsMatrix.cpp:213` to `:404`), with no
///   motor lost (its thrust boost's ratio 0): roll and pitch first, then as much yaw as fits (never
///   less than the headroom), the whole scaled to fit if it must, then the throttle as near what
///   was asked as the room left allows;
/// - `output_to_motors` (`:143`): a thrust as an actuator's command, `spin_min` to `spin_max`
///   (`Thrust_Linearization::thrust_to_actuator`, with no curve: `MOT_THST_EXPO` 0) and that as a
///   pulse, a whole number of microseconds (`output_to_pwm`, `AP_MotorsMulticopter.cpp:457`,
///   returns an `int16_t`). No slew limit (`MOT_SLEW_UP_TIME`, `MOT_SLEW_DN_TIME` 0).
///
/// The command is the pulse over the pulses' range: one of `pwm_max - pwm_min` steps.
pub fn motors_output(p: &MotorParams, s: &mut MotorState, mix: &[Vec4; MAX_MOTORS], rpy: Vec3, density_ratio: f32, dt: f32) -> [f32; MAX_MOTORS] {
    let n = (p.motors as usize).min(MAX_MOTORS);

    // The throttle's filter.
    s.throttle_filter = lowpass(s.throttle_filter, s.throttle_in, lowpass_alpha(dt, s.throttle_cutoff)).clamp(0.0, 1.0);

    // The limits, cleared each step.
    let (mut limit_rpy, mut limit_yaw, mut lower, mut upper) = (false, false, false, false);

    let gain = compensation_gain(p, density_ratio);
    let roll_thrust = rpy.x * gain;
    let pitch_thrust = rpy.y * gain;
    let mut yaw_thrust = rpy.z * gain;
    let mut throttle_thrust = s.throttle_filter * gain;
    let mut throttle_avg_max = s.throttle_avg_max * gain;
    let throttle_thrust_max = gain;

    if throttle_thrust <= 0.0 {
        throttle_thrust = 0.0;
        lower = true;
    }
    if throttle_thrust >= throttle_thrust_max {
        throttle_thrust = throttle_thrust_max;
        upper = true;
    }
    throttle_avg_max = throttle_avg_max.clamp(throttle_thrust, throttle_thrust_max);

    // The throttle that leaves roll, pitch and yaw the most room.
    let mut throttle_thrust_best_rpy = throttle_avg_max.min(0.5);

    // Roll and pitch, and how much yaw fits beside them.
    let mut thrust = [0.0f32; MAX_MOTORS];
    let mut yaw_allowed = 1.0f32;
    let mut i = 0;
    while i < n {
        let m = mix[i];
        thrust[i] = roll_thrust * m.x + pitch_thrust * m.y;
        if m.z != 0.0 {
            let thrust_rp_best_throttle = throttle_thrust_best_rpy + thrust[i];
            let motor_room = if yaw_thrust * m.z > 0.0 { 1.0 - thrust_rp_best_throttle } else { thrust_rp_best_throttle };
            yaw_allowed = yaw_allowed.min(motor_room.max(0.0) / m.z.abs());
        }
        i += 1;
    }
    yaw_allowed = yaw_allowed.max(p.yaw_headroom);
    if yaw_thrust.abs() > yaw_allowed {
        yaw_thrust = yaw_thrust.clamp(-yaw_allowed, yaw_allowed);
        limit_yaw = true;
    }

    // Yaw added; the lowest and the highest of them.
    let mut rpy_low = 1.0f32;
    let mut rpy_high = -1.0f32;
    i = 0;
    while i < n {
        thrust[i] += yaw_thrust * mix[i].z;
        rpy_low = rpy_low.min(thrust[i]);
        rpy_high = rpy_high.max(thrust[i]);
        i += 1;
    }

    // Scaled to fit the range, if it does not.
    let mut rpy_scale = 1.0f32;
    if rpy_high - rpy_low > 1.0 {
        rpy_scale = 1.0 / (rpy_high - rpy_low);
    }
    if throttle_avg_max + rpy_low < 0.0 {
        rpy_scale = rpy_scale.min(-throttle_avg_max / rpy_low);
    }

    // How near the throttle asked the motors can come.
    rpy_high *= rpy_scale;
    rpy_low *= rpy_scale;
    throttle_thrust_best_rpy = -rpy_low;
    let mut thr_adj = throttle_thrust - throttle_thrust_best_rpy;
    if rpy_scale < 1.0 {
        // The whole range is taken by roll, pitch and yaw.
        limit_rpy = true;
        if thr_adj > 0.0 {
            upper = true;
        }
        thr_adj = 0.0;
    } else if thr_adj < 0.0 {
        // The throttle cannot be brought down to what was asked.
        thr_adj = 0.0;
    } else if thr_adj > 1.0 - (throttle_thrust_best_rpy + rpy_high) {
        // Nor up to it.
        thr_adj = 1.0 - (throttle_thrust_best_rpy + rpy_high);
        upper = true;
    }

    let throttle_thrust_best_plus_adj = throttle_thrust_best_rpy + thr_adj;
    s.throttle_out = throttle_thrust_best_plus_adj / gain;
    let flag = |b: bool| if b { 1.0 } else { 0.0 };
    s.limit_roll = flag(limit_rpy);
    s.limit_pitch = flag(limit_rpy);
    s.limit_yaw = flag(limit_rpy || limit_yaw);
    s.limit_throttle_lower = flag(lower);
    s.limit_throttle_upper = flag(upper);

    // Each motor's thrust, as its actuator's command, as a pulse.
    let mut out = [0.0f32; MAX_MOTORS];
    i = 0;
    while i < n {
        let t = (throttle_thrust_best_plus_adj * mix[i].w + rpy_scale * thrust[i]).clamp(0.0, 1.0);
        // At all of its thrust a motor's command is `spin_max` itself, not the sum that makes it: a
        // GPU that fuses the multiply and the add lands a rounding under it, and the pulse is then
        // one lower (0.949 for ArduPilot's 0.950, in every saturated row: found by the kernel's
        // parity on WebGPU).
        let actuator = if t >= 1.0 { p.spin_max } else { p.spin_min + (p.spin_max - p.spin_min) * t }.clamp(0.0, 1.0);
        let pwm = (p.pwm_min + (p.pwm_max - p.pwm_min) * actuator).floor();
        out[i] = (pwm - p.pwm_min) / (p.pwm_max - p.pwm_min);
        i += 1;
    }
    out
}

/// A matrix frame's mix: for each motor, its roll, pitch, yaw and throttle factors, from where it
/// stands (degrees clockwise from the nose seen from above) and its yaw factor (1 for a propeller
/// turning anticlockwise, -1 clockwise), in the order of ArduPilot's outputs.
///
/// `AP_MotorsMatrix::add_motor` (`AP_MotorsMatrix.cpp:537`: the roll factor the cosine of the
/// angle and 90 degrees, the pitch factor the cosine of the angle) and `normalise_rpy_factors`
/// (`:1353`): each axis scaled so that its greatest is a half, the throttle so that its greatest is 1.
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub fn factors(motors: &[(f32, f32)]) -> [Vec4; MAX_MOTORS] {
    let mut mix = [Vec4::ZERO; MAX_MOTORS];
    let n = motors.len().min(MAX_MOTORS);
    for (row, (angle, yaw)) in mix.iter_mut().zip(motors).take(n) {
        *row = Vec4::new((angle + 90.0).to_radians().cos(), angle.to_radians().cos(), *yaw, 1.0);
    }
    let most = |f: &dyn Fn(&Vec4) -> f32| mix[..n].iter().map(f).fold(0.0f32, f32::max);
    let (roll, pitch, yaw, throttle) = (most(&|m| m.x.abs()), most(&|m| m.y.abs()), most(&|m| m.z.abs()), most(&|m| m.w.max(0.0)));
    for row in mix.iter_mut().take(n) {
        if roll != 0.0 {
            row.x = 0.5 * row.x / roll;
        }
        if pitch != 0.0 {
            row.y = 0.5 * row.y / pitch;
        }
        if yaw != 0.0 {
            row.z = 0.5 * row.z / yaw;
        }
        if throttle != 0.0 {
            row.w = (row.w / throttle).max(0.0);
        }
    }
    mix
}

/// ArduPilot's quadrotor X (`FRAME_CLASS` 1, `FRAME_TYPE` 1; `AP_MotorsMatrix.cpp:592`): front
/// right and back left turning anticlockwise, front left and back right clockwise.
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub const QUAD_X: [(f32, f32); 4] = [(45.0, 1.0), (-135.0, 1.0), (-45.0, -1.0), (135.0, -1.0)];

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    fn params() -> MotorParams {
        // ArduCopter's defaults, a pulse of 1 000 to 2 000.
        MotorParams { spin_min: 0.15, spin_max: 0.95, pwm_min: 1000.0, pwm_max: 2000.0, yaw_headroom: 0.2, throttle_hover: 0.25, motors: 4, density_comp: 1 }
    }

    #[test]
    fn the_air_at_ballarat_is_thinner_than_at_the_sea() {
        // The 1976 standard atmosphere: 1.225 kg/m^3 at the sea, 1.1740 at 440 m (0.9584 of it),
        // 1.1117 at 1 000 m.
        assert!((air_density_ratio(0.0) - 1.0).abs() < 2e-4, "{}", air_density_ratio(0.0));
        assert!((air_density_ratio(440.0) - 0.9584).abs() < 3e-4, "{}", air_density_ratio(440.0));
        assert!((air_density_ratio(1000.0) - 1.1117 / 1.225).abs() < 3e-4);
        let p = params();
        assert!((compensation_gain(&p, air_density_ratio(450.0)) - 1.0443).abs() < 5e-4);
        assert_eq!(compensation_gain(&MotorParams { density_comp: 0, ..p }, 0.9), 1.0);
    }

    #[test]
    fn the_quadrotor_s_x_is_a_half_each_way() {
        let mix = factors(&QUAD_X);
        // Front right: rolling right takes it down, pitching up takes it up, it turns it right.
        let near = |a: Vec4, b: [f32; 4]| (a - Vec4::from_array(b)).abs().max_element() < 1e-6;
        assert!(near(mix[0], [-0.5, 0.5, 0.5, 1.0]) && near(mix[1], [0.5, -0.5, 0.5, 1.0]), "{mix:?}");
        assert!(near(mix[2], [0.5, 0.5, -0.5, 1.0]) && near(mix[3], [-0.5, -0.5, -0.5, 1.0]), "{mix:?}");
    }

    #[test]
    fn a_hover_is_the_throttle_through_the_motors_range_as_whole_pulses() {
        // A throttle of 0.25045 at the sea: 0.15 + 0.8 * 0.25045 = 0.35036, a pulse of 1350.36,
        // which is 1350: a command of 0.350. In Ballarat's air (0.9584): 0.25045 / 0.9584 =
        // 0.26132, 0.15 + 0.8 * 0.26132 = 0.35906, 1359: 0.359, as ArduPilot flies it (F4.md, 4.5).
        let p = params();
        let mix = factors(&QUAD_X);
        let mut s = MotorState::flying(0.25045);
        let out = motors_output(&p, &mut s, &mix, Vec3::ZERO, 1.0, 0.0025);
        assert_eq!(&out[..5], &[0.350, 0.350, 0.350, 0.350, 0.0]);
        assert!((s.throttle_out - 0.25045).abs() < 1e-6 && s.limit_yaw == 0.0 && s.limit_throttle_upper == 0.0);
        let out = motors_output(&p, &mut s, &mix, Vec3::ZERO, 0.9584, 0.0025);
        assert_eq!(&out[..4], &[0.359, 0.359, 0.359, 0.359]);
        assert!((s.throttle_out - 0.25045).abs() < 1e-6);
    }

    #[test]
    fn roll_goes_to_the_two_sides_and_yaw_to_the_two_spins() {
        // A roll of 0.1 at a throttle of 0.4: the right motors 0.05 down and the left 0.05 up, as
        // thrust; 0.15 + 0.8 * (0.35, 0.45) = 0.43, 0.51.
        let p = params();
        let mix = factors(&QUAD_X);
        let mut s = MotorState::flying(0.4);
        let out = motors_output(&p, &mut s, &mix, Vec3::new(0.1, 0.0, 0.0), 1.0, 0.0025);
        let near = |a: f32, b: f32| (a - b).abs() < 1.5e-3;
        assert!(near(out[0], 0.43) && near(out[1], 0.51) && near(out[2], 0.51) && near(out[3], 0.43), "{out:?}");
        // A yaw of 0.1: the anticlockwise two up.
        let out = motors_output(&p, &mut s, &mix, Vec3::new(0.0, 0.0, 0.1), 1.0, 0.0025);
        assert!(near(out[0], 0.51) && near(out[1], 0.51) && near(out[2], 0.43) && near(out[3], 0.43), "{out:?}");
        assert_eq!((s.limit_roll, s.limit_yaw), (0.0, 0.0));
    }

    #[test]
    fn more_yaw_than_fits_is_cut_and_said() {
        // At a throttle of 0.1 with its average allowed up to 0.1, a yaw of 1 asked: the room below
        // a motor is 0.1, over a yaw factor of a half 0.2, which is the headroom too: yaw 0.2, the
        // clockwise two at no thrust (0.15) and the others 0.2 of thrust (0.31).
        let p = params();
        let mix = factors(&QUAD_X);
        let mut s = MotorState::flying(0.1);
        let out = motors_output(&p, &mut s, &mix, Vec3::new(0.0, 0.0, 1.0), 1.0, 0.0025);
        let near = |a: f32, b: f32| (a - b).abs() < 1.5e-3;
        assert!(near(out[0], 0.31) && near(out[1], 0.31) && near(out[2], 0.15) && near(out[3], 0.15), "{out:?}");
        assert_eq!((s.limit_yaw, s.limit_roll), (1.0, 0.0));
        assert!((s.throttle_out - 0.1).abs() < 1e-6);
    }

    #[test]
    fn full_throttle_is_every_motor_at_its_top_and_said() {
        let p = params();
        let mix = factors(&QUAD_X);
        let mut s = MotorState::flying(1.0);
        let out = motors_output(&p, &mut s, &mix, Vec3::ZERO, 1.0, 0.0025);
        assert_eq!(&out[..4], &[0.95, 0.95, 0.95, 0.95]);
        assert_eq!(s.limit_throttle_upper, 1.0);
    }
}
