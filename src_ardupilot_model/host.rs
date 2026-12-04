//! The host's side: the cascade's parameters from ArduPilot's own, by their names, and a caller
//! for one vehicle on the CPU. Not in a kernel.

use crate::MAX_MOTORS;
use crate::attitude::AttParams;
use crate::cascade::{ApParams, ApState, step_body};
use crate::filters::{lp2_params, sensor_rate_estimate};
use crate::motors::{MotorParams, QUAD_X, factors};
use crate::pid::PidParams;
use glamx::{Quat, Vec3, Vec4};
use nexus_ctrl_model3d::{BodyState, Setpoint};

/// What the port does not have, each by the parameter that turns it on and the value it must
/// have: a vehicle whose parameters ask for one is refused, not flown without it.
pub const NOT_PORTED: [(&str, f32, &str); 17] = [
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
];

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
/// axes to ArduPilot's; `home_alt` is the height above mean sea level of the world's origin.
pub fn params(get: &dyn Fn(&str) -> Result<f32, String>, body_to_frd: Quat, world_to_ned: Quat, home_alt: f32, sensor: Sensor) -> Result<(ApParams, [Vec4; MAX_MOTORS]), String> {
    for (name, must, why) in NOT_PORTED {
        let value = get(name)?;
        if value != must {
            return Err(format!("{name} is {value}: {why}"));
        }
    }
    // In GUIDED a thrust asked is a thrust only with this option; without it, it is a climb rate.
    if (get("GUID_OPTIONS")? as u32) & 8 == 0 {
        return Err("GUID_OPTIONS has not bit 3: a thrust asked would be a climb rate, which is not ported".into());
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
        _pad0: 0,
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
    };
    Ok((p, factors(&QUAD_X)))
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
        step_body(&self.params, &self.mix, &mut self.state, sp, body.rotation, body.position, body.angvel)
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
        let more: [(&str, f32); 13] = [
            ("ATC_THR_MIX_MIN", 0.1), ("ATC_THR_MIX_MAX", 0.5), ("ACRO_RP_RATE_TC", 0.0), ("PILOT_Y_RATE_TC", 0.0), ("MOT_SPIN_MIN", 0.15),
            ("MOT_SPIN_MAX", 0.95), ("MOT_PWM_MIN", 1000.0), ("MOT_PWM_MAX", 2000.0), ("MOT_YAW_HEADROOM", 200.0), ("MOT_THST_HOVER", 0.25045),
            ("SCHED_LOOP_RATE", 400.0), ("INS_GYRO_FILTER", 20.0), ("PILOT_THR_FILT", 0.0),
        ];
        table.iter().chain(more.iter()).find(|(n, _)| *n == name).map(|(_, v)| *v).ok_or_else(|| format!("no parameter {name}"))
    }

    fn cascade() -> Cascade {
        // Nexus's axes are ArduPilot's here: the test's bodies are given in them.
        let (p, mix) = params(&defaults, Quat::IDENTITY, Quat::IDENTITY, 0.0, Sensor::sim_400_armed_late()).unwrap();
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
        for (name, value) in [("MOT_THST_EXPO", 0.65), ("MOT_BAT_VOLT_MAX", 12.8), ("FRAME_TYPE", 0.0), ("ATC_RAT_RLL_SMAX", 50.0), ("GUID_OPTIONS", 0.0)] {
            let changed = |n: &str| if n == name { Ok(value) } else { defaults(n) };
            let refused = params(&changed, Quat::IDENTITY, Quat::IDENTITY, 0.0, Sensor::sim_400_armed_late());
            assert!(refused.is_err(), "{name}");
        }
        assert!(params(&|n| if n == "ATC_INPUT_TC" { Err("gone".into()) } else { defaults(n) }, Quat::IDENTITY, Quat::IDENTITY, 0.0, Sensor::sim_400_armed_late()).is_err());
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
