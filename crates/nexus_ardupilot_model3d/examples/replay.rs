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

use glamx::Vec3;
use nexus_ardupilot_model3d::motors::{self, MotorParams, MotorState};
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
    Ok(())
}
