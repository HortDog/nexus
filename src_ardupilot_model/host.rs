//! The host's side: the cascade's parameters from ArduPilot's own, by their names, and a caller
//! for one vehicle on the CPU. Not in a kernel.

use crate::MAX_MOTORS;
use crate::attitude::AttParams;
use crate::cascade::{ApParams, ApState, step, step_body, vehicle};
use crate::filters::{lp2_params, sensor_rate_estimate};
use crate::motors::{MotorParams, QUAD_X, factors};
use crate::pid::PidParams;
use crate::position::{self, BasicParams, PosParams};
use glamx::{Quat, Vec3, Vec4};
use nexus_ctrl_model3d::{BodyState, Setpoint};

/// What the port does not have, each by the parameter that turns it on and the value it must
/// have: a vehicle whose parameters ask for one is refused, not flown without it.
pub const NOT_PORTED: [(&str, f32, &str); 20] = [
    ("FRAME_CLASS", 1.0, "the port is of a quadrotor"),
    ("FRAME_TYPE", 1.0, "the port's mix is the X frame's"),
    ("MOT_THST_EXPO", 0.0, "no thrust curve is ported (a motor whose thrust is linear in its command)"),
    ("MOT_BAT_VOLT_MAX", 0.0, "no battery's voltage is compensated for"),
    ("MOT_BAT_CURR_MAX", 0.0, "no current limit is ported"),
    ("MOT_SLEW_UP_TIME", 0.0, "no slew limit on the motors is ported"),
    ("MOT_SLEW_DN_TIME", 0.0, "no slew limit on the motors is ported"),
    ("ATC_THR_G_BOOST", 0.0, "the gain boost on a fast throttle is not ported"),
    ("INS_HNTCH_ENABLE", 0.0, "no notch on the gyro is ported"),
    ("ATC_RAT_RLL_SMAX", 0.0, "no slew limit in the rate controllers is ported"),
    ("ATC_RAT_PIT_SMAX", 0.0, "no slew limit in the rate controllers is ported"),
    ("ATC_RAT_YAW_SMAX", 0.0, "no slew limit in the rate controllers is ported"),
    ("ATC_RAT_RLL_NTF", 0.0, "no notch in the rate controllers is ported"),
    ("ATC_RAT_RLL_NEF", 0.0, "no notch in the rate controllers is ported"),
    ("ATC_RAT_PIT_NTF", 0.0, "no notch in the rate controllers is ported"),
    ("ATC_RAT_PIT_NEF", 0.0, "no notch in the rate controllers is ported"),
    ("ATC_RAT_YAW_NTF", 0.0, "no notch in the rate controllers is ported"),
    ("PSC_D_ACC_SMAX", 0.0, "no slew limit in the vertical acceleration controller is ported"),
    ("PSC_D_ACC_NTF", 0.0, "no notch in the vertical acceleration controller is ported"),
    ("PSC_D_ACC_NEF", 0.0, "no notch in the vertical acceleration controller is ported"),
];

/// The bits of `GUID_OPTIONS` that would have GUIDED fly a place another way than the port does
/// (`ArduCopter/mode.h:1205` to `:1207`): position or velocity not stabilized, or the waypoint
/// navigator used for a place.
const GUID_OPTIONS_NOT_PORTED: u32 = (1 << 4) | (1 << 5) | (1 << 6);
/// The waypoint navigator's horizontal acceleration where `WP_ACC` is not positive, m/s^2
/// (`WPNAV_ACCELERATION_MS`, `AC_WPNav.h:15`).
const WPNAV_ACCELERATION: f32 = 2.5;

/// Where a simulator leaves ArduPilot's estimate of its inertial sensor's rate: the sensor's
/// nominal rate (ArduPilot's simulated one is 1 000 Hz), the rate the simulator gives it samples
/// at, and how many times ArduPilot has updated its estimate when it is armed
/// ([`sensor_rate_estimate`]).
#[derive(Copy, Clone, Debug, PartialEq)]
pub struct Sensor {
    pub nominal_hz: f32,
    pub seen_hz: f32,
    pub updates: u32,
}

impl Sensor {
    /// A simulator that gives a sample a frame at 400 Hz and arms ArduPilot after 31 s: 27 updates
    /// (they stop at 30 s), 401.55 Hz.
    pub fn sim_400_armed_late() -> Sensor {
        Sensor { nominal_hz: 1000.0, seen_hz: 400.0, updates: 27 }
    }

    pub fn rate_hz(&self) -> f32 {
        sensor_rate_estimate(self.nominal_hz, self.seen_hz, self.updates)
    }
}

/// The cascade's parameters and its mix from ArduPilot's own parameters, `get` giving each by its
/// name (as a running ArduPilot answers for them). `body_to_frd` and `world_to_ned` turn nexus's
/// axes to ArduPilot's; `home_alt` is the height above mean sea level of the world's origin, and
/// `gravity` the world's, m/s^2 (what the accelerometer reads against).
pub fn params(get: &dyn Fn(&str) -> Result<f32, String>, body_to_frd: Quat, world_to_ned: Quat, home_alt: f32, gravity: f32, sensor: Sensor) -> Result<(ApParams, [Vec4; MAX_MOTORS]), String> {
    for (name, must, why) in NOT_PORTED {
        let value = get(name)?;
        if value != must {
            return Err(format!("{name} is {value}: {why}"));
        }
    }
    // In GUIDED a thrust asked is a thrust only with this option; without it, it is a climb rate.
    let options = get("GUID_OPTIONS")? as u32;
    if options & 8 == 0 {
        return Err("GUID_OPTIONS has not bit 3: a thrust asked would be a climb rate, which is not ported".into());
    }
    if options & GUID_OPTIONS_NOT_PORTED != 0 {
        return Err(format!("GUID_OPTIONS is {options}: with bit 4, 5 or 6 a place is flown unstabilized or by the waypoint navigator, which are not ported"));
    }
    let rad = |name: &str| get(name).map(f32::to_radians);
    let pid = |axis: &str| -> Result<PidParams, String> {
        let g = |k: &str| get(&format!("ATC_RAT_{axis}_{k}"));
        Ok(PidParams { kp: g("P")?, ki: g("I")?, kd: g("D")?, kff: g("FF")?, kdff: g("D_FF")?, imax: g("IMAX")?, filt_t_hz: g("FLTT")?, filt_e_hz: g("FLTE")?, filt_d_hz: g("FLTD")?, pdmax: g("PDMX")?, _pad0: 0.0, _pad1: 0.0 })
    };
    let yaw = pid("YAW")?;
    let att = AttParams {
        angle_p: Vec3::new(get("ATC_ANG_RLL_P")?, get("ATC_ANG_PIT_P")?, get("ATC_ANG_YAW_P")?),
        input_tc: get("ATC_INPUT_TC")?,
        accel_max: Vec3::new(rad("ATC_ACC_R_MAX")?, rad("ATC_ACC_P_MAX")?, rad("ATC_ACC_Y_MAX")?),
        rate_rp_tc: get("ACRO_RP_RATE_TC")?,
        ang_vel_max: Vec3::new(rad("ATC_RATE_R_MAX")?, rad("ATC_RATE_P_MAX")?, rad("ATC_RATE_Y_MAX")?),
        rate_y_tc: get("PILOT_Y_RATE_TC")?,
        rate_ff_enabled: (get("ATC_RATE_FF_ENAB")? != 0.0) as u32,
        use_sqrt_controller: 1,
        angle_boost: (get("ATC_ANGLE_BOOST")? != 0.0) as u32,
        slew_yaw_max: {
            let (wp, most) = (rad("ATC_RATE_WPY_MAX")?, rad("ATC_RATE_Y_MAX")?);
            if most > 0.0 { wp.min(most) } else { wp }
        },
        angle_limit_tc: get("ATC_ANG_LIM_TC")?,
        thr_mix_min: get("ATC_THR_MIX_MIN")?,
        thr_mix_max: get("ATC_THR_MIX_MAX")?,
        yaw_rate_kp: yaw.kp,
    };
    let motors = MotorParams {
        spin_min: get("MOT_SPIN_MIN")?,
        spin_max: get("MOT_SPIN_MAX")?,
        pwm_min: get("MOT_PWM_MIN")?,
        pwm_max: get("MOT_PWM_MAX")?,
        yaw_headroom: get("MOT_YAW_HEADROOM")? * 0.001,
        throttle_hover: get("MOT_THST_HOVER")?,
        motors: QUAD_X.len() as u32,
        density_comp: 1,
    };
    let loop_hz = get("SCHED_LOOP_RATE")?;
    if loop_hz <= 0.0 {
        return Err(format!("SCHED_LOOP_RATE is {loop_hz}"));
    }
    let gyro = lp2_params(sensor.rate_hz(), get("INS_GYRO_FILTER")?).unwrap_or([0.0; 5]);
    let pos = pos_params(get, &att, &motors, gravity, sensor)?;
    let p = ApParams {
        body_to_frd,
        world_to_ned,
        att,
        roll: pid("RLL")?,
        pitch: pid("PIT")?,
        yaw,
        motors,
        gyro_b: Vec3::new(gyro[0], gyro[1], gyro[2]),
        gyro_a1: gyro[3],
        gyro_a2: gyro[4],
        dt: 1.0 / loop_hz,
        home_alt,
        throttle_filt: get("PILOT_THR_FILT")?,
        pos,
    };
    Ok((p, factors(&QUAD_X)))
}

/// The position controller's parameters: its gains by their names (`PSC_`), and the path's limits
/// as GUIDED sets them when it takes a place to fly (`pva_control_start`,
/// `ArduCopter/mode_guided.cpp:252`: the waypoint navigator's speeds and accelerations, `WP_SPD`,
/// `WP_SPD_UP`, `WP_SPD_DN`, `WP_ACC`, `WP_ACC_Z`, for the path and for the corrections both).
///
/// The accelerometer's low-pass is made for the sensor's nominal rate and, unlike the gyro's,
/// never again for the rate ArduPilot finds it has (`AP_InertialSensor_Backend.cpp:886`).
fn pos_params(get: &dyn Fn(&str) -> Result<f32, String>, att: &AttParams, motors: &MotorParams, gravity: f32, sensor: Sensor) -> Result<PosParams, String> {
    let basic = |axis: &str| -> Result<BasicParams, String> {
        let g = |k: &str| get(&format!("PSC_{axis}_VEL_{k}"));
        Ok(BasicParams { kp: g("P")?, ki: g("I")?, kd: g("D")?, kff: g("FF")?, imax: g("IMAX")?, filt_e_hz: g("FLTE")?, filt_d_hz: g("FLTD")?, _pad0: 0.0 })
    };
    let a = |k: &str| get(&format!("PSC_D_ACC_{k}"));
    // The integrator must be able to carry the hover throttle (`AC_PosControl.cpp:1120`).
    let d_accel = PidParams { kp: a("P")?, ki: a("I")?, kd: a("D")?, kff: a("FF")?, kdff: a("D_FF")?, imax: a("IMAX")?.max(motors.throttle_hover), filt_t_hz: a("FLTT")?, filt_e_hz: a("FLTE")?, filt_d_hz: a("FLTD")?, pdmax: a("PDMX")?, _pad0: 0.0, _pad1: 0.0 };
    let (ne_pos_p, d_pos_p) = (get("PSC_NE_POS_P")?, get("PSC_D_POS_P")?);
    let (speed, speed_up, speed_down) = (get("WP_SPD")?.abs(), get("WP_SPD_UP")?.abs(), get("WP_SPD_DN")?.abs());
    let wp_acc = get("WP_ACC")?;
    let accel_ne = if wp_acc > 0.0 { wp_acc } else { WPNAV_ACCELERATION };
    let accel_d = get("WP_ACC_Z")?.abs();
    if speed_down == 0.0 || speed_up == 0.0 || accel_d == 0.0 {
        return Err("WP_SPD_UP, WP_SPD_DN and WP_ACC_Z must not be 0: the path's limits would be what the mode before left".into());
    }
    let [ne_error_max, ne_d1_max] = position::p_2d_limits(ne_pos_p, speed, accel_ne, 0.0);
    let [d_error_min, d_error_max, d_d1_max] = position::p_1d_limits(d_pos_p, -speed_down, speed_up, accel_d, 0.0);
    let psc_angle = get("PSC_ANGLE_MAX")?;
    let lean = if psc_angle > 0.0 { psc_angle } else { get("ATC_ANGLE_MAX")?.clamp(position::ANGLE_LIMIT_MIN_DEG, position::ANGLE_LIMIT_MAX_DEG) };
    let accel = lp2_params(sensor.nominal_hz, get("INS_ACCEL_FILTER")?).unwrap_or([0.0; 5]);
    Ok(PosParams {
        ne_vel: basic("NE")?,
        d_vel: basic("D")?,
        d_accel,
        ne_pos_p,
        d_pos_p,
        ne_error_max,
        ne_d1_max,
        d_error_min,
        d_error_max,
        d_d1_max,
        lean_angle_max: lean.to_radians(),
        vel_max_ne: speed,
        accel_max_ne: accel_ne,
        jerk_max_ne: position::ne_jerk_max(att, get("PSC_NE_JERK")?, accel_ne),
        vel_max_up: speed_up,
        vel_max_down: speed_down,
        accel_max_d: accel_d,
        jerk_max_d: position::d_jerk_max(&d_accel, get("PSC_D_JERK")?, accel_d),
        gravity,
        accel_b: Vec3::new(accel[0], accel[1], accel[2]),
        accel_a1: accel[3],
        accel_offset: Vec3::new(get("INS_ACCOFFS_X")?, get("INS_ACCOFFS_Y")?, get("INS_ACCOFFS_Z")?),
        accel_a2: accel[4],
        accel_scale: Vec3::new(get("INS_ACCSCAL_X")?, get("INS_ACCSCAL_Y")?, get("INS_ACCSCAL_Z")?),
        _pad0: 0.0,
    })
}

/// The vehicle's place as ArduPilot's simulator gives it to ArduPilot, which with the simulator's
/// truth for an estimator (`AHRS_EKF_TYPE` 10) is the place ArduPilot's position controller has.
///
/// **It is not the place the simulator was sent.** SITL keeps the vehicle's place as a latitude
/// and a longitude in whole 1e-7 degrees (1.11 cm north, less east by the latitude's cosine) and a
/// height in whole centimetres (`SIM_Aircraft.cpp:163` to `:166`), cut toward a point it moves to
/// the vehicle once a second (`:193` to `:204`) and toward the ground; and the estimator reads its
/// place back from those (`AP_AHRS_SIM.cpp:7` and `:70`). A port flown beside ArduPilot is given
/// its place through this, or the two are not flying on the same measurement.
#[derive(Clone, Debug, PartialEq)]
pub struct SitlPlace {
    /// Home: latitude and longitude, 1e-7 degrees, and height, cm.
    home: [i32; 2],
    home_alt_cm: i32,
    /// The point places are cut toward: the vehicle's, as of the last whole second.
    origin: [i32; 2],
    last_one_hz_ms: u32,
}

/// Metres a 1e-7 degree of latitude, and its inverse, as ArduPilot has them: single-precision
/// constants (`LOCATION_SCALING_FACTOR`, `Location.h:217`), with the digits it writes them by
/// (`AP_Math/definitions.h:52`).
#[allow(clippy::excessive_precision)]
const LATLON_TO_M: f64 = 0.011131884502145034_f32 as f64;
#[allow(clippy::excessive_precision)]
const LATLON_TO_M_INV: f64 = 89.83204953368922_f32 as f64;

impl SitlPlace {
    /// For a home at a latitude and a longitude, degrees, and a height above mean sea level, m.
    pub fn new(lat_deg: f64, lon_deg: f64, alt_m: f64) -> SitlPlace {
        let home = [(lat_deg * 1.0e7) as i32, (lon_deg * 1.0e7) as i32];
        SitlPlace { home, home_alt_cm: (alt_m * 100.0) as i32, origin: home, last_one_hz_ms: 0 }
    }

    /// `Location::longitude_scale` (`Location.cpp:528`).
    fn longitude_scale(lat: i32) -> f64 {
        (lat as f64 * (1.0e-7 * core::f64::consts::PI / 180.0)).cos().max(0.01)
    }

    /// The place ArduPilot has for a vehicle the simulator was sent at `place` (north, east, down
    /// of home, m), at `now_ms` of ArduPilot's clock.
    pub fn read(&mut self, place: [f64; 3], now_ms: u32) -> [f64; 3] {
        // The place from the moving origin (`SIM_JSON.cpp:402`).
        let north = place[0] + (self.home[0] - self.origin[0]) as f64 * LATLON_TO_M;
        let east = place[1] + (self.home[1] - self.origin[1]) as f64 * LATLON_TO_M * Self::longitude_scale((self.origin[0] + self.home[0]) / 2);
        // `Location::offset_latlng` (`Location.cpp:480`): whole 1e-7 degrees, cut toward the origin.
        let dlat = (north * LATLON_TO_M_INV) as i32;
        let dlng = ((east * LATLON_TO_M_INV) / Self::longitude_scale(self.origin[0] + dlat / 2)) as i64;
        let (lat, lng) = (self.origin[0] + dlat, (self.origin[1] as i64 + dlng) as i32);
        // Whole centimetres (`SIM_Aircraft.cpp:166`: the product is with a single-precision 100).
        let alt_cm = (self.home_alt_cm as f64 - place[2] * 100.0_f32 as f64) as i32;
        if now_ms.wrapping_sub(self.last_one_hz_ms) >= 1000 {
            self.last_one_hz_ms = now_ms;
            self.origin = [lat, lng];
        }
        // The flight model's degrees and metres (`:391`), and the estimator's whole units from
        // those (`AP_AHRS_SIM.cpp:15`).
        let lat = ((lat as f64 * 1.0e-7) * 1e7) as i32;
        let lng = ((lng as f64 * 1.0e-7) * 1e7) as i32;
        let altitude = alt_cm as f64 * 1.0e-2;
        // From home (`Location::get_distance_NE_postype`, `Location.cpp:467`; `AP_AHRS_SIM.cpp:84`,
        // where home's height in metres is a single-precision product).
        let home_alt = (self.home_alt_cm as f32 * 0.01_f32) as f64;
        [(lat - self.home[0]) as f64 * LATLON_TO_M, (lng - self.home[1]) as f64 * LATLON_TO_M * Self::longitude_scale((self.home[0] + lat) / 2), -(altitude - home_alt)]
    }
}

/// The cascade for one vehicle on the CPU: the same [`crate::step`] a kernel calls. Its outputs
/// are ArduPilot's, in the order of its motors (for the X frame: front right, back left, front
/// left, back right).
#[derive(Clone, Debug)]
pub struct Cascade {
    pub params: ApParams,
    pub mix: [Vec4; MAX_MOTORS],
    pub state: ApState,
}

impl Cascade {
    /// Flying level at its hover throttle until [`Cascade::reset`] says otherwise.
    pub fn new(params: ApParams, mix: [Vec4; MAX_MOTORS]) -> Cascade {
        Cascade { params, mix, state: ApState::flying(Quat::IDENTITY, params.motors.throttle_hover) }
    }

    /// The controller back to having done nothing: holding the attitude `body` has, at a throttle
    /// of `throttle`.
    pub fn reset(&mut self, body: &BodyState, throttle: f32) {
        let q = (self.params.world_to_ned * body.rotation * self.params.body_to_frd.conjugate()).normalize();
        self.state = ApState::flying(q, throttle);
    }

    /// A step: each of ArduPilot's motors' command for `body` and `sp`.
    pub fn step(&mut self, body: &BodyState, sp: &Setpoint) -> [f32; MAX_MOTORS] {
        step_body(&self.params, &self.mix, &mut self.state, sp, body.rotation, body.position, body.linvel, body.angvel)
    }

    /// [`Cascade::step`] with the vehicle's place given apart from its body: north, east, down, as
    /// ArduPilot has it (beside a real ArduPilot in its simulator, [`SitlPlace::read`]'s).
    pub fn step_at(&mut self, body: &BodyState, sp: &Setpoint, place: Vec3) -> [f32; MAX_MOTORS] {
        let mut x = vehicle(&self.params, &mut self.state, body.rotation, body.position, body.linvel, body.angvel);
        x.position = place;
        step(&self.params, &self.mix, &mut self.state, sp, &x)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use nexus_ctrl_model3d::{ENTRY_ATTITUDE, ENTRY_RATES};

    /// ArduCopter 4.7.3's defaults for a simulated copter, as a running one answered (docs of the
    /// vehicle that flew them: a quadrotor X, linear thrust, a hover throttle of 0.25045).
    pub fn defaults(name: &str) -> Result<f32, String> {
        let table: [(&str, f32); 61] = [
            ("FRAME_CLASS", 1.0), ("FRAME_TYPE", 1.0), ("MOT_THST_EXPO", 0.0), ("MOT_BAT_VOLT_MAX", 0.0), ("MOT_BAT_CURR_MAX", 0.0),
            ("MOT_SLEW_UP_TIME", 0.0), ("MOT_SLEW_DN_TIME", 0.0), ("ATC_THR_G_BOOST", 0.0), ("INS_HNTCH_ENABLE", 0.0), ("GUID_OPTIONS", 8.0),
            ("ATC_RAT_RLL_P", 0.135), ("ATC_RAT_RLL_I", 0.135), ("ATC_RAT_RLL_D", 0.0036), ("ATC_RAT_RLL_FF", 0.0), ("ATC_RAT_RLL_D_FF", 0.0),
            ("ATC_RAT_RLL_IMAX", 0.5), ("ATC_RAT_RLL_FLTT", 20.0), ("ATC_RAT_RLL_FLTE", 0.0), ("ATC_RAT_RLL_FLTD", 20.0), ("ATC_RAT_RLL_PDMX", 0.0),
            ("ATC_RAT_RLL_SMAX", 0.0), ("ATC_RAT_RLL_NTF", 0.0), ("ATC_RAT_RLL_NEF", 0.0),
            ("ATC_RAT_PIT_P", 0.135), ("ATC_RAT_PIT_I", 0.135), ("ATC_RAT_PIT_D", 0.0036), ("ATC_RAT_PIT_FF", 0.0), ("ATC_RAT_PIT_D_FF", 0.0),
            ("ATC_RAT_PIT_IMAX", 0.5), ("ATC_RAT_PIT_FLTT", 20.0), ("ATC_RAT_PIT_FLTE", 0.0), ("ATC_RAT_PIT_FLTD", 20.0), ("ATC_RAT_PIT_PDMX", 0.0),
            ("ATC_RAT_PIT_SMAX", 0.0), ("ATC_RAT_PIT_NTF", 0.0), ("ATC_RAT_PIT_NEF", 0.0),
            ("ATC_RAT_YAW_P", 0.3), ("ATC_RAT_YAW_I", 0.02), ("ATC_RAT_YAW_D", 0.0), ("ATC_RAT_YAW_FF", 0.0), ("ATC_RAT_YAW_D_FF", 0.0),
            ("ATC_RAT_YAW_IMAX", 0.5), ("ATC_RAT_YAW_FLTT", 20.0), ("ATC_RAT_YAW_FLTE", 2.5), ("ATC_RAT_YAW_FLTD", 20.0), ("ATC_RAT_YAW_PDMX", 0.0),
            ("ATC_RAT_YAW_SMAX", 0.0), ("ATC_RAT_YAW_NTF", 0.0),
            ("ATC_ANG_RLL_P", 4.5), ("ATC_ANG_PIT_P", 4.5), ("ATC_ANG_YAW_P", 4.5), ("ATC_INPUT_TC", 0.1), ("ATC_ACC_R_MAX", 1100.0),
            ("ATC_ACC_P_MAX", 1100.0), ("ATC_ACC_Y_MAX", 270.0), ("ATC_RATE_R_MAX", 0.0), ("ATC_RATE_P_MAX", 0.0), ("ATC_RATE_Y_MAX", 0.0),
            ("ATC_RATE_FF_ENAB", 1.0), ("ATC_ANGLE_BOOST", 1.0), ("ATC_ANG_LIM_TC", 1.0),
        ];
        let position: [(&str, f32); 46] = [
            ("PSC_NE_POS_P", 1.0), ("PSC_D_POS_P", 1.0), ("PSC_NE_VEL_P", 2.0), ("PSC_NE_VEL_I", 1.0), ("PSC_NE_VEL_D", 0.25), ("PSC_NE_VEL_FF", 0.0),
            ("PSC_NE_VEL_IMAX", 10.0), ("PSC_NE_VEL_FLTE", 5.0), ("PSC_NE_VEL_FLTD", 5.0), ("PSC_D_VEL_P", 5.0), ("PSC_D_VEL_I", 0.0), ("PSC_D_VEL_D", 0.0),
            ("PSC_D_VEL_FF", 0.0), ("PSC_D_VEL_IMAX", 10.0), ("PSC_D_VEL_FLTE", 5.0), ("PSC_D_VEL_FLTD", 5.0), ("PSC_D_ACC_P", 0.05), ("PSC_D_ACC_I", 0.1),
            ("PSC_D_ACC_D", 0.0), ("PSC_D_ACC_FF", 0.0), ("PSC_D_ACC_D_FF", 0.0), ("PSC_D_ACC_IMAX", 0.8), ("PSC_D_ACC_FLTT", 0.0), ("PSC_D_ACC_FLTE", 20.0),
            ("PSC_D_ACC_FLTD", 0.0), ("PSC_D_ACC_PDMX", 0.0), ("PSC_D_ACC_SMAX", 0.0), ("PSC_D_ACC_NTF", 0.0), ("PSC_D_ACC_NEF", 0.0), ("PSC_NE_JERK", 5.0),
            ("PSC_D_JERK", 5.0), ("PSC_ANGLE_MAX", 0.0), ("ATC_ANGLE_MAX", 30.0), ("ATC_RATE_WPY_MAX", 60.0), ("WP_SPD", 10.0), ("WP_SPD_UP", 2.5),
            ("WP_SPD_DN", 1.5), ("WP_ACC", 2.5), ("WP_ACC_Z", 1.0), ("INS_ACCEL_FILTER", 50.0), ("INS_ACCOFFS_X", 0.001), ("INS_ACCOFFS_Y", 0.001),
            ("INS_ACCOFFS_Z", 0.001), ("INS_ACCSCAL_X", 1.001), ("INS_ACCSCAL_Y", 1.001), ("INS_ACCSCAL_Z", 1.001),
        ];
        let more: [(&str, f32); 13] = [
            ("ATC_THR_MIX_MIN", 0.1), ("ATC_THR_MIX_MAX", 0.5), ("ACRO_RP_RATE_TC", 0.0), ("PILOT_Y_RATE_TC", 0.0), ("MOT_SPIN_MIN", 0.15),
            ("MOT_SPIN_MAX", 0.95), ("MOT_PWM_MIN", 1000.0), ("MOT_PWM_MAX", 2000.0), ("MOT_YAW_HEADROOM", 200.0), ("MOT_THST_HOVER", 0.25045),
            ("SCHED_LOOP_RATE", 400.0), ("INS_GYRO_FILTER", 20.0), ("PILOT_THR_FILT", 0.0),
        ];
        table.iter().chain(more.iter()).chain(position.iter()).find(|(n, _)| *n == name).map(|(_, v)| *v).ok_or_else(|| format!("no parameter {name}"))
    }

    fn cascade() -> Cascade {
        // Nexus's axes are ArduPilot's here: the test's bodies are given in them.
        let (p, mix) = params(&defaults, Quat::IDENTITY, Quat::IDENTITY, 0.0, 9.81, Sensor::sim_400_armed_late()).unwrap();
        Cascade::new(p, mix)
    }

    fn level() -> BodyState {
        BodyState { rotation: Quat::IDENTITY, position: Vec3::ZERO, linvel: Vec3::ZERO, angvel: Vec3::ZERO }
    }

    #[test]
    fn the_parameters_are_ardupilot_s_and_what_is_not_ported_is_refused() {
        let c = cascade();
        assert_eq!((c.params.dt, c.params.motors.motors, c.params.att.yaw_rate_kp), (0.0025, 4, 0.3));
        assert!((c.params.att.accel_max.x - 19.19862).abs() < 1e-4 && c.params.gyro_b.x > 0.0);
        for (name, value) in [("MOT_THST_EXPO", 0.65), ("MOT_BAT_VOLT_MAX", 12.8), ("FRAME_TYPE", 0.0), ("ATC_RAT_RLL_SMAX", 50.0), ("GUID_OPTIONS", 0.0), ("GUID_OPTIONS", 72.0), ("PSC_D_ACC_SMAX", 10.0)] {
            let changed = |n: &str| if n == name { Ok(value) } else { defaults(n) };
            let refused = params(&changed, Quat::IDENTITY, Quat::IDENTITY, 0.0, 9.81, Sensor::sim_400_armed_late());
            assert!(refused.is_err(), "{name}");
        }
        assert!(params(&|n| if n == "ATC_INPUT_TC" { Err("gone".into()) } else { defaults(n) }, Quat::IDENTITY, Quat::IDENTITY, 0.0, 9.81, Sensor::sim_400_armed_late()).is_err());
    }

    #[test]
    fn the_simulator_s_place_is_in_whole_units_cut_toward_where_the_vehicle_was() {
        // Ballarat, 440 m. A hover a millimetre off home, 9.9998 m up: no whole 1e-7 degree
        // either way, and the height cut to the centimetre below.
        let mut place = SitlPlace::new(-37.5622, 143.8503, 440.0);
        let seen = place.read([-0.00149, 0.00127, -9.999776], 0);
        assert!(seen[0] == 0.0 && seen[1] == 0.0 && (seen[2] + 9.99).abs() < 1e-9, "{seen:?}");
        // 0.80625 m north is 72.4 units of 1.1132 cm: 72 of them, 0.8015 m (ArduPilot logged
        // 0.80150 there).
        let seen = place.read([0.80625, 0.0, -10.0], 100);
        assert!((seen[0] - 0.80150).abs() < 1e-5 && (seen[2] + 10.0).abs() < 1e-9, "{seen:?}");
        // A second on, the point places are cut toward is where the vehicle is seen (unit 453,
        // 5.0427 m, for 5.0444 m): coming back south of it the place is cut toward it, so north of
        // the truth (5.0357 m is unit 452.4: still seen at 453, as ArduPilot logged).
        place.read([5.0444, 0.0, -10.0], 1000);
        let seen = place.read([5.0357, 0.0, -10.0], 1100);
        assert!((seen[0] - 5.04274).abs() < 1e-5, "{seen:?}");
        // East, a unit is the latitude's cosine of that: 0.7927 * 1.1132 = 0.8825 cm.
        let mut place = SitlPlace::new(-37.5622, 143.8503, 440.0);
        let seen = place.read([0.0, 0.02, -10.0], 0);
        assert!((seen[1] - 2.0 * 0.008825).abs() < 1e-5, "{seen:?}");
    }

    #[test]
    fn a_place_asked_is_flown_by_the_position_controller_from_where_the_vehicle_is() {
        // Level at its hover throttle, still, asked the place it is at: the first step makes the
        // controller ready there, and the throttle stays the hover's (0.35 of a motor's range).
        let mut c = cascade();
        let here = BodyState { rotation: Quat::IDENTITY, position: Vec3::new(1.0, 2.0, -10.0), linvel: Vec3::ZERO, angvel: Vec3::ZERO };
        let hold = Setpoint { v: here.position, yaw: 0.0, entry: nexus_ctrl_model3d::ENTRY_POSITION, seq: 1, ..Setpoint::none() };
        for _ in 0..40 {
            c.step(&here, &hold);
        }
        assert!(c.state.pos.active == 1.0 && (c.state.pos.pos_desired - here.position).length() < 1e-5, "{:?}", c.state.pos.pos_desired);
        // The plant's gravity is 9.81 and ArduPilot's 9.80665, and the accelerometer is 0.1 % out:
        // it reads 0.0142 m/s^2 of climb at rest, and the vertical integrator takes it up slowly.
        assert!((c.state.motors.throttle_in - 0.25045).abs() < 2e-3, "{}", c.state.motors.throttle_in);
        // Asked a place 5 m north: the path starts, the target leans nose down, and the rear
        // motors (ArduPilot's second and fourth) come up over the front two.
        let north = Setpoint { v: here.position + Vec3::new(5.0, 0.0, 0.0), ..hold };
        let mut out = [0.0; MAX_MOTORS];
        for _ in 0..80 {
            out = c.step(&here, &north);
        }
        assert!(c.state.pos.vel_desired.x > 0.05 && crate::attitude::to_euler(c.state.att.attitude_target).y < -0.01, "{:?}", c.state.pos.vel_desired);
        assert!(out[1] > out[0] && out[3] > out[2], "{out:?}");
        // Asked an attitude instead, the position controller is left; asked a place again, it is
        // made ready again where the vehicle is, at rest (but for the 0.0142 m/s^2 the
        // accelerometer reads, which the path starts with).
        c.step(&here, &Setpoint { q: Quat::IDENTITY, thrust: 0.25, entry: ENTRY_ATTITUDE, seq: 1, ..Setpoint::none() });
        assert_eq!(c.state.pos.active, 0.0);
        c.step(&here, &hold);
        assert!(c.state.pos.active == 1.0 && c.state.pos.vel_desired.length() < 1e-4, "{:?}", c.state.pos.vel_desired);
        // And so after a step with nothing asked.
        c.step(&here, &Setpoint::none());
        assert_eq!(c.state.pos.active, 0.0);
    }

    #[test]
    fn level_at_its_hover_throttle_every_motor_is_the_hover_s() {
        // At the sea, level and still, asked level at 0.25045: each motor 0.15 + 0.8 * 0.25045 =
        // 0.35036, a pulse of 1350: 0.350.
        let mut c = cascade();
        let sp = Setpoint { q: Quat::IDENTITY, thrust: 0.25045, entry: ENTRY_ATTITUDE, seq: 1, ..Setpoint::none() };
        for _ in 0..10 {
            let out = c.step(&level(), &sp);
            assert_eq!(&out[..5], &[0.350, 0.350, 0.350, 0.350, 0.0]);
        }
    }

    #[test]
    fn what_is_asked_reaches_the_motors_a_loop_after_it_is_flown() {
        // A roll rate asked: the step it is first flown in makes the next step's target, so the
        // motors do not move until the step after; and then (a few steps on: the target's rate
        // comes within its jerk, and a command is a whole pulse) the left two go up and the right
        // two down.
        let mut c = cascade();
        let hold = Setpoint { v: Vec3::ZERO, thrust: 0.4, entry: ENTRY_RATES, seq: 1, ..Setpoint::none() };
        let mut before = [0.0; MAX_MOTORS];
        for _ in 0..5 {
            before = c.step(&level(), &hold);
        }
        let roll = Setpoint { v: Vec3::new(2.0, 0.0, 0.0), ..hold };
        assert_eq!(c.step(&level(), &roll), before);
        assert_ne!(c.step(&level(), &roll), before);
        let mut after = before;
        for _ in 0..10 {
            after = c.step(&level(), &roll);
        }
        // ArduPilot's motors: front right, back left, front left, back right.
        assert!(after[1] > before[1] && after[2] > before[2] && after[0] < before[0] && after[3] < before[3], "{after:?} {before:?}");
    }
}
