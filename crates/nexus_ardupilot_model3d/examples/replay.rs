//! The port's stages run on what ArduPilot itself logged, stage by stage, with no loop closed: an
//! error is in the stage it shows in.
//!
//! The folder is a flight recorded through a simulator's bridge: `rows.csv` (a row a simulator
//! step: the state ArduPilot was sent and the motor commands it answered with) and ArduPilot's own
//! log as a file a message (`RATE.csv`, `PIDR.csv`, ...), each with its time in microseconds of
//! ArduPilot's clock.
//!
//! ```text
//! cargo run -p nexus_ardupilot_model3d --release --example replay -- <folder> [--alt 450]
//! ```

use glamx::{Quat, Vec3};
use nexus_ardupilot_model3d::attitude::{self, AttParams, AttState};
use nexus_ardupilot_model3d::filters;
use nexus_ardupilot_model3d::motors::{self, MotorParams, MotorState};
use nexus_ardupilot_model3d::pid::{self, PidParams, PidState};
use std::collections::HashMap;
use std::path::Path;

/// A CSV file: its columns by name.
struct Table {
    columns: HashMap<String, Vec<f64>>,
    rows: usize,
}

impl Table {
    fn read(path: &Path) -> Result<Table, String> {
        let text = std::fs::read_to_string(path).map_err(|e| format!("{}: {e}", path.display()))?;
        let mut lines = text.lines();
        let names: Vec<&str> = lines.next().ok_or("an empty file")?.split(',').collect();
        let mut columns: Vec<Vec<f64>> = vec![Vec::new(); names.len()];
        let mut rows = 0;
        for line in lines {
            for (k, cell) in line.split(',').enumerate().take(names.len()) {
                columns[k].push(cell.parse::<f64>().unwrap_or(f64::NAN));
            }
            rows += 1;
        }
        Ok(Table { columns: names.iter().map(|n| n.to_string()).zip(columns).collect(), rows })
    }

    fn col(&self, name: &str) -> &[f64] {
        self.columns.get(name).unwrap_or_else(|| panic!("no column {name}"))
    }
}

/// A parameter's value from ArduPilot's own log (`PARM.csv`: its name and its value as logged).
fn params(folder: &Path) -> Result<HashMap<String, f64>, String> {
    let text = std::fs::read_to_string(folder.join("PARM.csv")).map_err(|e| format!("PARM.csv: {e}"))?;
    let mut out = HashMap::new();
    for line in text.lines().skip(1) {
        let cells: Vec<&str> = line.split(',').collect();
        if cells.len() >= 3
            && let Ok(v) = cells[2].parse::<f64>()
        {
            out.insert(cells[1].to_string(), v);
        }
    }
    Ok(out)
}

fn main() -> Result<(), String> {
    let args: Vec<String> = std::env::args().collect();
    let folder = Path::new(args.get(1).ok_or("a folder")?);
    let alt = args.iter().position(|a| a == "--alt").and_then(|i| args.get(i + 1)).and_then(|v| v.parse::<f32>().ok());
    let rows = Table::read(&folder.join("rows.csv"))?;
    let rate = Table::read(&folder.join("RATE.csv"))?;
    let parm = params(folder)?;
    let get = |name: &str| parm.get(name).copied().ok_or_else(|| format!("the log has no parameter {name}"));

    // The sequence's rows of the simulator, and the loops of ArduPilot's in the same seconds.
    let (t0, t1) = (rows.col("t")[0], rows.col("t")[rows.rows - 1]);
    let times = rate.col("TimeUS");
    let first = times.iter().position(|t| *t >= (t0 - 0.02) * 1e6).ok_or("the log ends before the sequence")?;
    let loops: Vec<usize> = (first..rate.rows).filter(|k| times[*k] <= (t1 + 0.02) * 1e6).collect();
    println!("{} rows of the simulator from {t0} s to {t1} s; {} loops of ArduPilot's in them", rows.rows, loops.len());

    // Which row a loop's gyro is: the shift (in steps) at which the logged gyro is the row's rates.
    let step_of = |us: f64| ((us * 1e-6 - t0) * 400.0).round() as i64;
    let gyro = [rate.col("R"), rate.col("P"), rate.col("Y")];
    let truth = [rows.col("p"), rows.col("q"), rows.col("r")];
    let mut best = (0i64, f64::MAX);
    for shift in -12..=12i64 {
        let (mut sum, mut n) = (0.0, 0);
        for k in &loops {
            let row = step_of(times[*k]) + shift;
            if row < 0 || row as usize >= rows.rows {
                continue;
            }
            for axis in 0..3 {
                sum += (gyro[axis][*k].to_radians() - truth[axis][row as usize]).abs();
            }
            n += 3;
        }
        if n > 0 && sum / (n as f64) < best.1 {
            best = (shift, sum / n as f64);
        }
    }
    println!("the gyro a loop logs is the row {} steps from its time's: {:.6} rad/s apart on average (its noise is 0.0007)", best.0, best.1);

    // --- The motors: the mix and the pulses, from the rate controllers' outputs and the throttle
    // each loop logged. ---
    let p = MotorParams {
        spin_min: get("MOT_SPIN_MIN")? as f32,
        spin_max: get("MOT_SPIN_MAX")? as f32,
        pwm_min: get("MOT_PWM_MIN")? as f32,
        pwm_max: get("MOT_PWM_MAX")? as f32,
        yaw_headroom: get("MOT_YAW_HEADROOM")? as f32 * 0.001,
        throttle_hover: get("MOT_THST_HOVER")? as f32,
        motors: 4,
        density_comp: 1,
    };
    if get("MOT_THST_EXPO")? != 0.0 || get("MOT_BAT_VOLT_MAX")? != 0.0 {
        return Err("the port has no thrust curve and no voltage compensation: MOT_THST_EXPO and MOT_BAT_VOLT_MAX must be 0".into());
    }
    let mix = motors::factors(&motors::QUAD_X);
    // ArduPilot's outputs in the vehicle's order of controls (front right, front left, back left,
    // back right): its outputs are front right, back left, front left, back right.
    let vehicle_of = [0usize, 2, 1, 3];
    let flown = [rows.col("m0"), rows.col("m1"), rows.col("m2"), rows.col("m3")];
    let height = rows.col("d");
    let home = alt.unwrap_or(get("SIM_OPOS_ALT").unwrap_or(0.0) as f32);
    let mix_ratio = 0.5f32;
    let mut out_rows = Vec::new();
    for k in &loops {
        let rpy = Vec3::new(rate.col("ROut")[*k] as f32, rate.col("POut")[*k] as f32, rate.col("YOut")[*k] as f32);
        let throttle = rate.col("AOut")[*k] as f32;
        let mut s = MotorState::flying(throttle);
        // The average the mix may raise the motors to: the throttle, or a mix of it and the hover
        // throttle if that is more (`AC_AttitudeControl_Multi::get_throttle_avg_max`).
        s.throttle_avg_max = throttle.max(throttle * (1.0 - mix_ratio).max(0.0) + p.throttle_hover * mix_ratio);
        let row = (step_of(times[*k]) + best.0).clamp(0, rows.rows as i64 - 1) as usize;
        let density = motors::air_density_ratio(home - height[row] as f32);
        out_rows.push((step_of(times[*k]), motors::motors_output(&p, &mut s, &mix, rpy, density, 0.0025)));
    }
    // Which row has a loop's pulses: the shift at which they are nearest.
    let mut best_m = (0i64, f64::MAX, 0.0f64, 0usize, 0usize);
    for shift in -12..=12i64 {
        let (mut sum, mut worst, mut n, mut off) = (0.0f64, 0.0f64, 0usize, 0usize);
        for (step, out) in &out_rows {
            let row = step + shift;
            if row < 0 || row as usize >= rows.rows {
                continue;
            }
            for (motor, control) in vehicle_of.iter().enumerate() {
                let d = (out[motor] as f64 - flown[*control][row as usize]).abs();
                sum += d;
                worst = worst.max(d);
                n += 1;
                if d > 0.5e-3 {
                    off += 1;
                }
            }
        }
        if n > 0 && sum / (n as f64) < best_m.1 {
            best_m = (shift, sum / n as f64, worst, off, n);
        }
    }
    println!(
        "motors: a loop's pulses are the row {} steps from its time's; of {} commands {} are not ArduPilot's pulse, the furthest {:.4} (a pulse is 0.001), {:.6} apart on average; the air {:.4} of the sea's at {:.0} m",
        best_m.0,
        best_m.4,
        best_m.3,
        best_m.2,
        best_m.1,
        motors::air_density_ratio(home + 10.0),
        home + 10.0
    );
    // --- The gyro: the true rates through ArduPilot's low-pass, against the gyro each loop logged. ---
    let updates = args.iter().position(|a| a == "--rate-updates").and_then(|i| args.get(i + 1)).and_then(|v| v.parse::<u32>().ok()).unwrap_or(27);
    let sensor_hz = filters::sensor_rate_estimate(1000.0, 400.0, updates);
    let c = filters::lp2_params(sensor_hz, get("INS_GYRO_FILTER")? as f32).ok_or("no gyro filter")?;
    let (b, a1, a2) = (Vec3::new(c[0], c[1], c[2]), c[3], c[4]);
    let truth_at = |row: usize| Vec3::new(truth[0][row] as f32, truth[1][row] as f32, truth[2][row] as f32);
    let mut d1 = filters::lp2_settled(a1, a2, truth_at(0));
    let mut d2 = d1;
    let filtered: Vec<Vec3> = (0..rows.rows).map(|row| filters::lp2(b, a1, a2, &mut d1, &mut d2, truth_at(row))).collect();
    let mut best_g = (0i64, f64::MAX, 0.0f64);
    for shift in -3..=3i64 {
        let (mut sum, mut worst, mut n) = (0.0f64, 0.0f64, 0usize);
        for k in &loops {
            let row = step_of(times[*k]) + shift;
            // The filter's first rows are its settling from a guess.
            if row < 100 || row as usize >= rows.rows {
                continue;
            }
            let f = filtered[row as usize];
            for (axis, x) in [f.x, f.y, f.z].iter().enumerate() {
                let d = (gyro[axis][*k].to_radians() - *x as f64).abs();
                sum += d * d;
                worst = worst.max(d);
                n += 1;
            }
        }
        if n > 0 && (sum / n as f64).sqrt() < best_g.1 {
            best_g = (shift, (sum / n as f64).sqrt(), worst);
        }
    }
    println!(
        "gyro: the true rates through a {} Hz low-pass made for {sensor_hz:.2} Hz (ArduPilot's estimate after {updates} updates; its log says {:.0}) are the gyro a loop logs, the row {} steps from its time's: {:.6} rad/s rms apart, {:.6} at most (its sensor's noise is 0.0007 before the filter)",
        get("INS_GYRO_FILTER")?,
        Table::read(&folder.join("IMU.csv"))?.col("GHz").iter().copied().find(|g| g.is_finite()).unwrap_or(f64::NAN),
        best_g.0,
        best_g.1,
        best_g.2
    );

    // --- The rate controllers: each PID on the target and the gyro it logged, from the state it
    // logged a loop before. ---
    for (axis, file, name, des) in [(0usize, "PIDR.csv", "RLL", "RDes"), (1, "PIDP.csv", "PIT", "PDes"), (2, "PIDY.csv", "YAW", "YDes")] {
        let log = Table::read(&folder.join(file))?;
        let g = |k: &str| get(&format!("ATC_RAT_{name}_{k}")).map(|v| v as f32);
        if g("SMAX")? != 0.0 || g("NTF")? != 0.0 || g("NEF")? != 0.0 {
            return Err(format!("the port has no slew limit and no notch: ATC_RAT_{name}_SMAX, _NTF and _NEF must be 0"));
        }
        let pp = PidParams { kp: g("P")?, ki: g("I")?, kd: g("D")?, kff: g("FF")?, kdff: g("D_FF")?, imax: g("IMAX")?, filt_t_hz: g("FLTT")?, filt_e_hz: g("FLTE")?, filt_d_hz: g("FLTD")?, pdmax: g("PDMX")?, _pad0: 0.0, _pad1: 0.0 };
        // A loop's rows by its time: the PID's and the RATE's.
        let by_time: HashMap<i64, usize> = (0..log.rows).map(|k| (log.col("TimeUS")[k] as i64, k)).collect();
        let rate_by_time: HashMap<i64, usize> = (0..rate.rows).map(|k| (times[k] as i64, k)).collect();
        // The target the PID had was the one logged the loop before, or this loop's: tried both.
        let mut report = Vec::new();
        for back in [0usize, 1] {
            let mut state: Option<PidState> = None;
            let (mut worst, mut worst_out, mut n) = ([0.0f64; 5], 0.0f64, 0usize);
            for k in &loops {
                let Some(pk) = by_time.get(&(times[*k] as i64)) else {
                    state = None;
                    continue;
                };
                let logged = |c: &str| log.col(c)[*pk];
                if let (Some(mut st), true) = (state, *k >= back) {
                    let Some(rk) = rate_by_time.get(&(times[*k - back] as i64)) else {
                        state = None;
                        continue;
                    };
                    let target = (rate.col(des)[*rk] as f32).to_radians();
                    let limit = (logged("Flags") as u32) & 1 != 0;
                    let out = pid::pid_update(&pp, &mut st, target, logged("Act") as f32, 0.0025, limit, 1.0, 1.0);
                    for (j, (mine, theirs)) in [(st.target, "Tar"), (st.error, "Err"), (st.p, "P"), (st.integrator, "I"), (st.d, "D")].iter().enumerate() {
                        worst[j] = worst[j].max((*mine as f64 - logged(theirs)).abs());
                    }
                    let out_col = ["ROut", "POut", "YOut"][axis];
                    worst_out = worst_out.max((out as f64 + pid::pid_ff(&pp, &st) as f64 - rate.col(out_col)[*k]).abs());
                    n += 1;
                }
                // The next loop starts from what this one logged, so that an error does not carry.
                state = Some(PidState {
                    target: logged("Tar") as f32,
                    error: logged("Err") as f32,
                    derivative: if pp.kd != 0.0 { logged("D") as f32 / pp.kd } else { 0.0 },
                    integrator: logged("I") as f32,
                    target_derivative: 0.0,
                    reset: 0.0,
                    p: 0.0,
                    d: 0.0,
                });
            }
            report.push((back, worst, worst_out, n));
        }
        let (back, worst, worst_out, n) = if report[0].1[0] <= report[1].1[0] { report[0] } else { report[1] };
        println!(
            "rate {name}: over {n} loops, each from the state the loop before logged and the target logged {back} loop{} before, the furthest the port's is from ArduPilot's: target {:.2e}, error {:.2e}, P {:.2e}, I {:.2e}, D {:.2e}, the output {:.2e}",
            if back == 1 { "" } else { "s" },
            worst[0], worst[1], worst[2], worst[3], worst[4], worst_out
        );
    }
    // --- The attitude controller: what GUIDED was asked and the true attitude in, the body rates
    // it asks of the rate controllers out, its own state carried from the sequence's start. ---
    let guia = Table::read(&folder.join("GUIA.csv"))?;
    let ang = Table::read(&folder.join("ANG.csv"))?;
    let rates_asked = args.iter().any(|a| a == "--rates");
    let deg = |name: &str| get(name).map(|v| (v as f32).to_radians());
    let ap = AttParams {
        angle_p: Vec3::new(get("ATC_ANG_RLL_P")? as f32, get("ATC_ANG_PIT_P")? as f32, get("ATC_ANG_YAW_P")? as f32),
        input_tc: get("ATC_INPUT_TC")? as f32,
        accel_max: Vec3::new(deg("ATC_ACC_R_MAX")?, deg("ATC_ACC_P_MAX")?, deg("ATC_ACC_Y_MAX")?),
        rate_rp_tc: get("ACRO_RP_RATE_TC")? as f32,
        ang_vel_max: Vec3::new(deg("ATC_RATE_R_MAX")?, deg("ATC_RATE_P_MAX")?, deg("ATC_RATE_Y_MAX")?),
        rate_y_tc: get("PILOT_Y_RATE_TC")? as f32,
        rate_ff_enabled: get("ATC_RATE_FF_ENAB")? as u32,
        use_sqrt_controller: 1,
        angle_boost: get("ATC_ANGLE_BOOST")? as u32,
        slew_yaw_max: (get("ATC_RATE_WPY_MAX")? as f32).to_radians(),
        angle_limit_tc: get("ATC_ANG_LIM_TC")? as f32,
        thr_mix_min: get("ATC_THR_MIX_MIN")? as f32,
        thr_mix_max: get("ATC_THR_MIX_MAX")? as f32,
        yaw_rate_kp: get("ATC_RAT_YAW_P")? as f32,
    };
    // Roll, pitch and yaw (degrees) as a rotation: yaw, then pitch, then roll.
    let from_euler = |r: f64, p: f64, y: f64| {
        Quat::from_rotation_z((y as f32).to_radians()) * Quat::from_rotation_y((p as f32).to_radians()) * Quat::from_rotation_x((r as f32).to_radians())
    };
    let ang_by_time: HashMap<i64, usize> = (0..ang.rows).map(|k| (ang.col("TimeUS")[k] as i64, k)).collect();
    let attitude_at = |row: usize| Quat::from_xyzw(rows.col("qx")[row] as f32, rows.col("qy")[row] as f32, rows.col("qz")[row] as f32, rows.col("qw")[row] as f32);
    let guia_times = guia.col("TimeUS");
    let mut best_a: Option<(i64, i64, f64, f64, f64, usize)> = None;
    for att_shift in 0..=2i64 {
        for late in 0..=1i64 {
            let mut state: Option<AttState> = None;
            let (mut sum, mut worst, mut worst_target, mut n) = (0.0f64, 0.0f64, 0.0f64, 0usize);
            for k in &loops {
                let t = times[*k] as i64;
                // What GUIDED had been asked by this loop.
                let asked = (0..guia.rows).rev().find(|g| (guia_times[*g] as i64) + late * 2500 <= t && guia_times[*g] >= (t0 - 0.02) * 1e6);
                let (Some(g), Some(ak)) = (asked, ang_by_time.get(&t)) else {
                    continue;
                };
                let row = step_of(times[*k]) + att_shift;
                if row < 0 || row as usize >= rows.rows {
                    continue;
                }
                let body = attitude_at(row as usize);
                let gyro_now = Vec3::new((gyro[0][*k] as f32).to_radians(), (gyro[1][*k] as f32).to_radians(), (gyro[2][*k] as f32).to_radians());
                // From the target ArduPilot had the loop before the first setpoint, at rest.
                let s = state.get_or_insert_with(|| {
                    let before = ak.saturating_sub(1);
                    AttState::holding(from_euler(ang.col("DesRoll")[before], ang.col("DesPitch")[before], ang.col("DesYaw")[before]), rate.col("AOut")[*k] as f32)
                });
                if rates_asked {
                    let r = Vec3::new((guia.col("RollRt")[g] as f32).to_radians(), (guia.col("PitchRt")[g] as f32).to_radians(), (guia.col("YawRt")[g] as f32).to_radians());
                    attitude::input_rate_bf(&ap, s, r, body, gyro_now, 0.0025);
                } else {
                    let desired = from_euler(guia.col("Roll")[g], guia.col("Pitch")[g], guia.col("Yaw")[g]);
                    attitude::input_quaternion(&ap, s, desired, Vec3::ZERO, body, gyro_now, 0.0025);
                }
                if att_shift == 1 && late == 1 && std::env::var("REPLAY_TRACE").is_ok() && (n / 3) % 100 < 2 {
                    println!("  loop {} t {:.4}: port {:?} ardupilot [{:.6} {:.6} {:.6}] target err {:.5} deg", n / 3, times[*k] * 1e-6, s.ang_vel_body, rate.col("RDes")[*k].to_radians(), rate.col("PDes")[*k].to_radians(), rate.col("YDes")[*k].to_radians(), (s.attitude_target.angle_between(from_euler(ang.col("DesRoll")[*ak], ang.col("DesPitch")[*ak], ang.col("DesYaw")[*ak])) as f64).to_degrees());
                }
                for (axis, des) in ["RDes", "PDes", "YDes"].iter().enumerate() {
                    let d = ([s.ang_vel_body.x, s.ang_vel_body.y, s.ang_vel_body.z][axis] as f64 - rate.col(des)[*k].to_radians()).abs();
                    sum += d * d;
                    worst = worst.max(d);
                    n += 1;
                }
                let theirs = from_euler(ang.col("DesRoll")[*ak], ang.col("DesPitch")[*ak], ang.col("DesYaw")[*ak]);
                worst_target = worst_target.max(s.attitude_target.angle_between(theirs) as f64);
            }
            if n > 0 {
                let rms = (sum / n as f64).sqrt();
                if best_a.is_none_or(|b| rms < b.2) {
                    best_a = Some((att_shift, late, rms, worst, worst_target, n / 3));
                }
            }
        }
    }
    if let Some((att_shift, late, rms, worst, worst_target, n)) = best_a {
        println!(
            "attitude: over {n} loops from the first setpoint, its own state carried, the body rates the port asks are ArduPilot's to {rms:.6} rad/s rms, {worst:.6} at most, and its attitude target within {:.4} degrees (the attitude a loop has is the row {att_shift} steps from its time's; a setpoint is flown {late} loop{} after it is logged)",
            worst_target.to_degrees(),
            if late == 1 { "" } else { "s" }
        );
    }
    Ok(())
}
