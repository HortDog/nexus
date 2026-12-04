//! The port's whole cascade run on what ArduPilot was sent while it flew places asked of it, with
//! no loop closed: every stage against what ArduPilot itself logged of it, step for step.
//!
//! The folder is a flight recorded through a simulator's bridge: `sent.csv` (a row a simulator
//! step: the gyro, accelerometer, attitude, place and velocity ArduPilot was sent, and the place
//! and heading asked of it ahead of that step), `rows.csv` (the motor commands it answered with)
//! and ArduPilot's own log as a file a message (`PIDN.csv`, `PSCN.csv`, `RATE.csv`, `ANG.csv`, ...),
//! each with its time in microseconds of ArduPilot's clock.
//!
//! The port starts from the state ArduPilot logged the loop before the first row, and is then
//! given only what ArduPilot was given.
//!
//! ```text
//! cargo run -p nexus_ardupilot_model3d --release --example replay_position -- <folder> --home -37.5622,143.8503,440 [--gravity 9.81] [--true-place]
//! ```

use glamx::{Quat, Vec2, Vec3};
use nexus_ardupilot_model3d::attitude::to_euler;
use nexus_ardupilot_model3d::cascade::{ApState, Vehicle, step};
use nexus_ardupilot_model3d::host::{self, Sensor, SitlPlace};
use nexus_ardupilot_model3d::pid::PidState;
use nexus_ctrl_model3d::{ENTRY_NONE, ENTRY_POSITION, Setpoint};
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

    /// The last row at or before a time, microseconds.
    fn at(&self, us: f64) -> usize {
        let t = self.col("TimeUS");
        t.partition_point(|x| *x <= us).saturating_sub(1)
    }

    fn f(&self, name: &str, row: usize) -> f32 {
        self.col(name)[row] as f32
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

/// What the port had after a step, in the units ArduPilot logs.
#[derive(Clone, Copy, Default)]
struct Had {
    place: [f64; 3],
    pos_desired: [f32; 3],
    vel_desired: [f32; 3],
    accel_desired: [f32; 3],
    vel_target: [f32; 3],
    accel_target: [f32; 3],
    vel_error: [f32; 2],
    vel_p: [f32; 2],
    vel_i: [f32; 2],
    vel_d: [f32; 2],
    accel_d_error: f32,
    accel_d_p: f32,
    accel_d_i: f32,
    accel_d_est: f32,
    throttle: f32,
    target_deg: [f32; 3],
    rates_deg: [f32; 3],
    mix: f32,
    avg_max: f32,
    motors: [f32; 4],
}

/// Roll, pitch and yaw (degrees) as a rotation: yaw, then pitch, then roll.
fn from_euler_deg(r: f32, p: f32, y: f32) -> Quat {
    Quat::from_rotation_z(y.to_radians()) * Quat::from_rotation_y(p.to_radians()) * Quat::from_rotation_x(r.to_radians())
}

/// The difference of two angles in degrees, the short way round.
fn deg_apart(a: f32, b: f32) -> f32 {
    let d = (a - b).rem_euclid(360.0);
    if d > 180.0 { d - 360.0 } else { d }
}

fn main() -> Result<(), String> {
    let args: Vec<String> = std::env::args().collect();
    let folder = Path::new(args.get(1).ok_or("a folder")?);
    let arg = |name: &str| args.iter().position(|a| a == name).and_then(|i| args.get(i + 1));
    let home: Vec<f64> = arg("--home").ok_or("--home lat,lon,alt")?.split(',').filter_map(|v| v.parse().ok()).collect();
    if home.len() != 3 {
        return Err("--home lat,lon,alt".into());
    }
    let gravity = arg("--gravity").and_then(|v| v.parse::<f32>().ok()).unwrap_or(9.81);
    let true_place = args.iter().any(|a| a == "--true-place");
    let sent = Table::read(&folder.join("sent.csv"))?;
    let rows = Table::read(&folder.join("rows.csv"))?;
    let parm = params(folder)?;
    let get = |name: &str| parm.get(name).map(|v| *v as f32).ok_or_else(|| format!("the log has no parameter {name}"));
    let (p, mix) = host::params(&get, Quat::IDENTITY, Quat::IDENTITY, home[2] as f32, gravity, Sensor::sim_400_armed_late())?;

    let log = |name: &str| Table::read(&folder.join(format!("{name}.csv")));
    let (pidn, pide, pida, rate, ang) = (log("PIDN")?, log("PIDE")?, log("PIDA")?, log("RATE")?, log("ANG")?);
    let (pscn, psce, pscd) = (log("PSCN")?, log("PSCE")?, log("PSCD")?);
    let (pidr, pidp, pidy) = (log("PIDR")?, log("PIDP")?, log("PIDY")?);

    // A loop's time in ArduPilot's log is the step before the one whose frame it flew (4.5).
    let first = sent.col("step")[0] as i64;
    let time_of = |step: i64| (step - 1) as f64 * 2500.0;
    let before = time_of(first) - 2500.0;

    // --- The state ArduPilot had the loop before the first row. ---
    let (a, r) = (ang.at(before), rate.at(before));
    let throttle = rate.f("AOut", r);
    let mut s = ApState::flying(from_euler_deg(ang.f("DesRoll", a), ang.f("DesPitch", a), ang.f("DesYaw", a)), throttle);
    s.att.althold_lean_angle_max = (throttle / 0.8).clamp(0.0, 1.0).acos();
    s.att.ang_vel_body = Vec3::new(rate.f("RDes", r).to_radians(), rate.f("PDes", r).to_radians(), rate.f("YDes", r).to_radians());
    s.motors.throttle_cutoff = 2.0;
    let seeded = |t: &Table, kd: f32| {
        let k = t.at(before);
        PidState { target: t.f("Tar", k), error: t.f("Err", k), derivative: if kd != 0.0 { t.f("D", k) / kd } else { 0.0 }, integrator: t.f("I", k), target_derivative: 0.0, reset: 0.0, p: 0.0, d: 0.0 }
    };
    s.roll = seeded(&pidr, p.roll.kd);
    s.pitch = seeded(&pidp, p.pitch.kd);
    s.yaw = seeded(&pidy, p.yaw.kd);
    let (n, e, d) = (pscn.at(before), psce.at(before), pscd.at(before));
    s.pos.active = 1.0;
    s.pos.pos_desired = Vec3::new(pscn.f("DPN", n), psce.f("DPE", e), pscd.f("DPD", d));
    s.pos.vel_desired = Vec3::new(pscn.f("DVN", n), psce.f("DVE", e), pscd.f("DVD", d));
    s.pos.accel_desired = Vec3::new(pscn.f("DAN", n), psce.f("DAE", e), pscd.f("DAD", d));
    s.pos.vel_target = Vec3::new(pscn.f("TVN", n), psce.f("TVE", e), pscd.f("TVD", d));
    s.pos.accel_target = Vec3::new(pscn.f("TAN", n), psce.f("TAE", e), pscd.f("TAD", d));
    let (kn, ke, ka) = (pidn.at(before), pide.at(before), pida.at(before));
    s.pos.vel_ne_error = Vec2::new(pidn.f("Err", kn), pide.f("Err", ke));
    s.pos.vel_ne_integrator = Vec2::new(pidn.f("I", kn), pide.f("I", ke));
    if p.pos.ne_vel.kd != 0.0 {
        s.pos.vel_ne_derivative = Vec2::new(pidn.f("D", kn), pide.f("D", ke)) / p.pos.ne_vel.kd;
    }
    s.pos.vel_ne_reset = 0.0;
    s.pos.vel_d_error = pscd.f("TVD", d) - pscd.f("VD", d);
    s.pos.vel_d_reset = 0.0;
    s.pos.accel_d = PidState { target: pida.f("Tar", ka), error: pida.f("Err", ka), derivative: 0.0, integrator: pida.f("I", ka), target_derivative: 0.0, reset: 0.0, p: 0.0, d: 0.0 };
    println!(
        "{} steps from step {first}; the port starts from ArduPilot's log at {:.4} s: the path at ({:.4}, {:.4}, {:.4}), the vertical integrator {:.5}, the throttle {:.5}",
        sent.rows,
        before * 1e-6,
        s.pos.pos_desired.x,
        s.pos.pos_desired.y,
        s.pos.pos_desired.z,
        s.pos.accel_d.integrator,
        throttle
    );

    // --- The flight, on what ArduPilot was sent. ---
    let mut place = SitlPlace::new(home[0], home[1], home[2]);
    // The simulator's place is cut toward a point it moves once a second from its start: brought
    // to the flight's first step by the steps before it, at the place the flight starts from.
    let c = |name: &str, k: usize| sent.col(name)[k];
    for step in 0..first {
        place.read([c("n", 0), c("e", 0), c("d", 0)], (step as f64 * 2.500001) as u32);
    }
    let mut had = Vec::with_capacity(sent.rows);
    // ArduPilot's outputs in the vehicle's order of controls (front right, front left, back left,
    // back right): its outputs are front right, back left, front left, back right.
    let vehicle_of = [0usize, 2, 1, 3];
    for k in 0..sent.rows {
        let at = first + k as i64;
        let seen = place.read([c("n", k), c("e", k), c("d", k)], (at as f64 * 2.500001) as u32);
        let position = if true_place { Vec3::new(c("n", k) as f32, c("e", k) as f32, c("d", k) as f32) } else { Vec3::new(seen[0] as f32, seen[1] as f32, seen[2] as f32) };
        let x = Vehicle {
            q: Quat::from_xyzw(c("qx", k) as f32, c("qy", k) as f32, c("qz", k) as f32, c("qw", k) as f32),
            rates: Vec3::new(c("gx", k) as f32, c("gy", k) as f32, c("gz", k) as f32),
            position,
            velocity: Vec3::new(c("vn", k) as f32, c("ve", k) as f32, c("vd", k) as f32),
            accel: Vec3::new(c("ax", k) as f32, c("ay", k) as f32, c("az", k) as f32),
        };
        // What was asked ahead of a step is flown from the step after (4.5).
        let j = k.saturating_sub(1);
        let sp = if c("asked_n", j).is_nan() {
            Setpoint { entry: ENTRY_NONE, ..Setpoint::none() }
        } else {
            Setpoint { v: Vec3::new(c("asked_n", j) as f32, c("asked_e", j) as f32, c("asked_d", j) as f32), yaw: c("asked_yaw", j) as f32, entry: ENTRY_POSITION, seq: 1, ..Setpoint::none() }
        };
        let out = step(&p, &mix, &mut s, &sp, &x);
        let euler = to_euler(s.att.attitude_target);
        let mut motors = [0.0; 4];
        for (motor, control) in vehicle_of.iter().enumerate() {
            motors[*control] = out[motor];
        }
        had.push(Had {
            place: seen,
            pos_desired: s.pos.pos_desired.to_array(),
            vel_desired: s.pos.vel_desired.to_array(),
            accel_desired: s.pos.accel_desired.to_array(),
            vel_target: s.pos.vel_target.to_array(),
            accel_target: s.pos.accel_target.to_array(),
            vel_error: s.pos.vel_ne_error.to_array(),
            vel_p: (s.pos.vel_ne_error * p.pos.ne_vel.kp).to_array(),
            vel_i: s.pos.vel_ne_integrator.to_array(),
            vel_d: (s.pos.vel_ne_derivative * p.pos.ne_vel.kd).to_array(),
            accel_d_error: s.pos.accel_d.error,
            accel_d_p: s.pos.accel_d.p,
            accel_d_i: s.pos.accel_d.integrator,
            accel_d_est: nexus_ardupilot_model3d::position::estimated_accel_d(&s.pos),
            throttle: s.motors.throttle_filter,
            target_deg: [euler.x.to_degrees(), euler.y.to_degrees(), euler.z.to_degrees()],
            rates_deg: [s.att.ang_vel_body.x.to_degrees(), s.att.ang_vel_body.y.to_degrees(), s.att.ang_vel_body.z.to_degrees()],
            mix: s.att.throttle_rpy_mix,
            avg_max: s.motors.throttle_avg_max,
            motors,
        });
    }

    // --- Each thing ArduPilot logged against the port's, a loop's log beside the step it flew
    // (and beside the steps about it, to say which it is). ---
    let report = |what: &str, unit: &str, table: &Table, column: &str, port: &dyn Fn(&Had) -> f64, angle: bool| {
        let times = table.col("TimeUS");
        let mut best: Option<(i64, f64, f64, usize, f64)> = None;
        for shift in -1..=2i64 {
            let (mut sum, mut worst, mut n, mut when) = (0.0f64, 0.0f64, 0usize, 0.0f64);
            for (row, t) in times.iter().enumerate() {
                let k = (t / 2500.0).round() as i64 + 1 + shift - first;
                if k < 1 || k as usize >= had.len() {
                    continue;
                }
                let theirs = table.col(column)[row];
                let mine = port(&had[k as usize]);
                let d = if angle { deg_apart(mine as f32, theirs as f32) as f64 } else { mine - theirs };
                if !d.is_finite() {
                    continue;
                }
                sum += d * d;
                if d.abs() > worst {
                    worst = d.abs();
                    when = t * 1e-6;
                }
                n += 1;
            }
            if n > 0 {
                let rms = (sum / n as f64).sqrt();
                if best.is_none_or(|b| rms < b.1) {
                    best = Some((shift, rms, worst, n, when));
                }
            }
        }
        match best {
            Some((shift, rms, worst, n, when)) => println!("  {what:<34} {rms:>10.6} rms {worst:>10.6} at most ({when:.3} s) {unit}, over {n} loops{}", if shift == 0 { String::new() } else { format!(" [a loop's is the step {shift:+} from its own]") }),
            None => println!("  {what:<34} nothing logged in the flight"),
        }
    };
    println!("the place ArduPilot has, against the simulator's place as SITL cuts it{}:", if true_place { " (the port was given the true place)" } else { "" });
    for (axis, (table, column)) in [(&pscn, "PN"), (&psce, "PE"), (&pscd, "PD")].iter().enumerate() {
        report(column, "m", table, column, &|h: &Had| h.place[axis], false);
    }
    println!("the path (10 a second in the log):");
    for (axis, (table, name)) in [(&pscn, "N"), (&psce, "E"), (&pscd, "D")].iter().enumerate() {
        report(&format!("place desired {name}"), "m", table, &format!("DP{name}"), &|h: &Had| h.pos_desired[axis] as f64, false);
        report(&format!("velocity desired {name}"), "m/s", table, &format!("DV{name}"), &|h: &Had| h.vel_desired[axis] as f64, false);
        report(&format!("acceleration desired {name}"), "m/s^2", table, &format!("DA{name}"), &|h: &Had| h.accel_desired[axis] as f64, false);
        report(&format!("velocity asked {name}"), "m/s", table, &format!("TV{name}"), &|h: &Had| h.vel_target[axis] as f64, false);
        report(&format!("acceleration asked {name}"), "m/s^2", table, &format!("TA{name}"), &|h: &Had| h.accel_target[axis] as f64, false);
    }
    println!("the velocity controllers across (every loop):");
    for (axis, (table, name)) in [(&pidn, "N"), (&pide, "E")].iter().enumerate() {
        report(&format!("velocity asked {name}"), "m/s", table, "Tar", &|h: &Had| h.vel_target[axis] as f64, false);
        report(&format!("its error {name}"), "m/s", table, "Err", &|h: &Had| h.vel_error[axis] as f64, false);
        report(&format!("P {name}"), "m/s^2", table, "P", &|h: &Had| h.vel_p[axis] as f64, false);
        report(&format!("I {name}"), "m/s^2", table, "I", &|h: &Had| h.vel_i[axis] as f64, false);
        report(&format!("D {name}"), "m/s^2", table, "D", &|h: &Had| h.vel_d[axis] as f64, false);
    }
    println!("the vertical acceleration's controller and the throttle (every loop):");
    report("acceleration asked D", "m/s^2", &pida, "Tar", &|h: &Had| h.accel_target[2] as f64, false);
    report("the accelerometer's D", "m/s^2", &pida, "Act", &|h: &Had| h.accel_d_est as f64, false);
    report("its error", "m/s^2", &pida, "Err", &|h: &Had| h.accel_d_error as f64, false);
    report("P", "of throttle", &pida, "P", &|h: &Had| h.accel_d_p as f64, false);
    report("I", "of throttle", &pida, "I", &|h: &Had| h.accel_d_i as f64, false);
    report("the throttle through its filter", "of throttle", &rate, "AOut", &|h: &Had| h.throttle as f64, false);
    println!("the attitude controller (every loop):");
    for (axis, name) in ["Roll", "Pitch", "Yaw"].iter().enumerate() {
        report(&format!("its target's {name}"), "degrees", &ang, &format!("Des{name}"), &|h: &Had| h.target_deg[axis] as f64, true);
    }
    for (axis, name) in ["RDes", "PDes", "YDes"].iter().enumerate() {
        report(&format!("the body rate asked {name}"), "degrees/s", &rate, name, &|h: &Had| h.rates_deg[axis] as f64, false);
    }

    // The motors: a step's commands against the commands ArduPilot answered that step with.
    let flown = [rows.col("m0"), rows.col("m1"), rows.col("m2"), rows.col("m3")];
    let (mut off, mut worst, mut n, mut sum) = (0usize, 0.0f64, 0usize, 0.0f64);
    for (k, h) in had.iter().enumerate().skip(1) {
        for m in 0..4 {
            let d = (h.motors[m] as f64 - flown[m][k]).abs();
            sum += d * d;
            worst = worst.max(d);
            n += 1;
            if d > 0.5e-3 {
                off += 1;
            }
        }
    }
    println!("the motors: of {n} commands {off} are not ArduPilot's pulse, the furthest {worst:.4} (a pulse is 0.001), {:.6} rms", (sum / n as f64).sqrt());
    println!("the throttle's mix, by the most the motors' average may be raised to (10 a second in the log):");
    report("the most the average may be", "of throttle", &log("MOTB")?, "ThrAvMx", &|h: &Had| h.avg_max as f64, false);
    let mixes: Vec<f32> = had.iter().map(|h| h.mix).collect();
    println!("the throttle's mix in the port: from {:.3} to {:.3}", mixes.iter().copied().fold(f32::MAX, f32::min), mixes.iter().copied().fold(0.0, f32::max));

    // The port's own numbers, a row a step, beside the folder's others.
    let mut text = String::from("step,place_n,place_e,place_d,dpn,dpe,dpd,dvn,dve,dvd,dan,dae,dad,tvn,tve,tvd,tan,tae,tad,errn,erre,in,ie,dn,de,aerr,ap,ai,aest,throttle,troll,tpitch,tyaw,rdes,pdes,ydes,mix,avg_max,m0,m1,m2,m3");
    for (k, h) in had.iter().enumerate() {
        text += &format!("\n{},{},{},{}", first + k as i64, h.place[0], h.place[1], h.place[2]);
        for v in [h.pos_desired, h.vel_desired, h.accel_desired, h.vel_target, h.accel_target] {
            text += &format!(",{},{},{}", v[0], v[1], v[2]);
        }
        text += &format!(",{},{},{},{},{},{}", h.vel_error[0], h.vel_error[1], h.vel_i[0], h.vel_i[1], h.vel_d[0], h.vel_d[1]);
        text += &format!(",{},{},{},{},{}", h.accel_d_error, h.accel_d_p, h.accel_d_i, h.accel_d_est, h.throttle);
        text += &format!(",{},{},{},{},{},{},{}", h.target_deg[0], h.target_deg[1], h.target_deg[2], h.rates_deg[0], h.rates_deg[1], h.rates_deg[2], h.mix);
        text += &format!(",{}", h.avg_max);
        text += &format!(",{},{},{},{}", h.motors[0], h.motors[1], h.motors[2], h.motors[3]);
    }
    std::fs::write(folder.join("port.csv"), text + "\n").map_err(|e| e.to_string())?;
    Ok(())
}
