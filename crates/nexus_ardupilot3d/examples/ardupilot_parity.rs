//! ArduCopter's cascade's kernel on a backend against the same functions on the CPU ("one
//! controller formula"): 1 112 environments (1 001 of them controlled, by rates, by attitude and
//! by a place in turn), each with its own run of setpoints and body states drawn from seed 1916,
//! stepped 10 times (10 010 states and setpoints), the kernel's motor commands and controller state
//! beside `nexus_ardupilot_model3d::host::Cascade`'s for the same inputs.
//!
//! A motor command is a whole pulse, one of a thousand steps. On the CPU backend every command
//! and every word of the state is the CPU caller's bits. On a GPU the sines, arc-cosines and
//! powers are other implementations and a division need not round the same, so a command is the
//! same pulse or one near it: the bar is two pulses, with no more than one row in a thousand over
//! one. (These states are drawn, not flown: an attitude anywhere each step and rates to 6 rad/s
//! put most rows at a limit of the mix, where a rounding decides which side of it a row is. On an
//! RTX 4060 Ti: 9 514 of 10 010 rows the same pulses, 5 with a command two off; the state's
//! words a millionth apart at the median.)
//!
//! ```text
//! cargo run --release -p nexus_ardupilot3d --example ardupilot_parity                                    # WebGPU
//! cargo run --release -p nexus_ardupilot3d --example ardupilot_parity --no-default-features --features cpu
//! ```

use glamx::{Quat, Vec3, Vec4};
use khal::backend::{Backend, Encoder, GpuBackend};
use khal::{BufferUsages, Shader};
use nexus_ardupilot3d::ApKernels;
use nexus_ardupilot3d::model::host::{Cascade, Sensor, params};
use nexus_ardupilot3d::model::{ApState, MAX_MOTORS};
use nexus_ardupilot3d::shaders::kernels::ApKernelParams;
use nexus_ctrl_model3d::{BodyState, ENTRY_ATTITUDE, ENTRY_NONE, ENTRY_POSITION, ENTRY_RATES, Setpoint};
use nexus3d::rbd::math::Pose;
use nexus3d::rbd::shaders::dynamics::Velocity;

struct Rng(u64);

impl Rng {
    fn next(&mut self) -> f32 {
        // splitmix64
        self.0 = self.0.wrapping_add(0x9E37_79B9_7F4A_7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
        ((z ^ (z >> 31)) >> 40) as f32 / (1u64 << 24) as f32
    }
    fn range(&mut self, lo: f32, hi: f32) -> f32 {
        lo + (hi - lo) * self.next()
    }
    fn vec(&mut self, r: f32) -> Vec3 {
        Vec3::new(self.range(-r, r), self.range(-r, r), self.range(-r, r))
    }
    fn turn(&mut self) -> Quat {
        Quat::from_xyzw(self.range(-1.0, 1.0), self.range(-1.0, 1.0), self.range(-1.0, 1.0), self.range(-1.0, 1.0)).normalize()
    }
}

async fn backend() -> GpuBackend {
    #[cfg(feature = "cpu")]
    {
        println!("backend: cpu");
        return GpuBackend::Cpu;
    }
    #[allow(unreachable_code)]
    {
        #[cfg(feature = "webgpu")]
        {
            let w = khal::backend::WebGpu::default().await.expect("WebGPU");
            use khal::re_exports::wgpu;
            let asked = wgpu::RequestAdapterOptions { power_preference: wgpu::PowerPreference::HighPerformance, ..Default::default() };
            match wgpu::Instance::default().request_adapter(&asked).await {
                Ok(adapter) => {
                    let info = adapter.get_info();
                    println!("backend: webgpu on {} ({:?}, {:?})", info.name, info.backend, info.device_type);
                }
                Err(_) => println!("backend: webgpu"),
            }
            return GpuBackend::WebGpu(w);
        }
        #[allow(unreachable_code)]
        {
            panic!("no backend")
        }
    }
}

/// ArduCopter 4.7.3's defaults for a simulated quadrotor X with linear thrust, as a running one
/// answered for them.
fn defaults(name: &str) -> Result<f32, String> {
    let pid = |axis: &str, p: f32, i: f32, d: f32, flte: f32| -> Vec<(String, f32)> {
        [("P", p), ("I", i), ("D", d), ("FF", 0.0), ("D_FF", 0.0), ("IMAX", 0.5), ("FLTT", 20.0), ("FLTE", flte), ("FLTD", 20.0), ("PDMX", 0.0), ("SMAX", 0.0), ("NTF", 0.0), ("NEF", 0.0)]
            .iter()
            .map(|(k, v)| (format!("ATC_RAT_{axis}_{k}"), *v))
            .collect()
    };
    let mut table: Vec<(String, f32)> = [
        ("FRAME_CLASS", 1.0), ("FRAME_TYPE", 1.0), ("MOT_THST_EXPO", 0.0), ("MOT_BAT_VOLT_MAX", 0.0), ("MOT_BAT_CURR_MAX", 0.0), ("MOT_SLEW_UP_TIME", 0.0),
        ("MOT_SLEW_DN_TIME", 0.0), ("ATC_THR_G_BOOST", 0.0), ("INS_HNTCH_ENABLE", 0.0), ("GUID_OPTIONS", 8.0), ("ATC_ANG_RLL_P", 4.5), ("ATC_ANG_PIT_P", 4.5),
        ("ATC_ANG_YAW_P", 4.5), ("ATC_INPUT_TC", 0.1), ("ATC_ACC_R_MAX", 1100.0), ("ATC_ACC_P_MAX", 1100.0), ("ATC_ACC_Y_MAX", 270.0), ("ATC_RATE_R_MAX", 0.0),
        ("ATC_RATE_P_MAX", 0.0), ("ATC_RATE_Y_MAX", 0.0), ("ATC_RATE_FF_ENAB", 1.0), ("ATC_ANGLE_BOOST", 1.0), ("ATC_ANG_LIM_TC", 1.0), ("ATC_THR_MIX_MIN", 0.1),
        ("ATC_THR_MIX_MAX", 0.5), ("ACRO_RP_RATE_TC", 0.0), ("PILOT_Y_RATE_TC", 0.0), ("MOT_SPIN_MIN", 0.15), ("MOT_SPIN_MAX", 0.95), ("MOT_PWM_MIN", 1000.0),
        ("MOT_PWM_MAX", 2000.0), ("MOT_YAW_HEADROOM", 200.0), ("MOT_THST_HOVER", 0.25045), ("SCHED_LOOP_RATE", 400.0), ("INS_GYRO_FILTER", 20.0), ("PILOT_THR_FILT", 0.0),
    ]
    .iter()
    .map(|(k, v)| (k.to_string(), *v))
    .collect();
    table.extend(pid("RLL", 0.135, 0.135, 0.0036, 0.0));
    table.extend(pid("PIT", 0.135, 0.135, 0.0036, 0.0));
    table.extend(pid("YAW", 0.3, 0.02, 0.0, 2.5));
    // The position controller's, the path's limits and the accelerometer's.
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
    table.extend(position.iter().map(|(k, v)| (k.to_string(), *v)));
    table.iter().find(|(n, _)| n == name).map(|(_, v)| *v).ok_or_else(|| format!("no parameter {name}"))
}

fn main() {
    pollster::block_on(async {
        let backend = backend().await;
        let kernels = ApKernels::from_backend(&backend).expect("the cascade's kernel");
        let mut rng = Rng(1916);
        let (envs, rounds) = (1112usize, 10usize);

        // A quadrotor X in Sighthound's frames (a body x forward, y up, z right in a world of x
        // east, y up, z south), 440 m above the sea, ArduPilot's sensor as a simulator at 400 Hz
        // that arms it late leaves it.
        let h = core::f32::consts::FRAC_1_SQRT_2;
        let (p, mix) = params(&defaults, Quat::from_xyzw(-h, 0.0, 0.0, h), Quat::from_xyzw(-0.5, -0.5, 0.5, 0.5), 440.0, 9.81, Sensor::sim_400_armed_late()).expect("the parameters");
        // ArduPilot's motors (front right, back left, front left, back right) to a vehicle's
        // controls in another order, and a fifth control that is not the cascade's.
        let outputs = [0u32, 2, 1, 3];
        let controls = 5u32;
        let kp = ApKernelParams { ap: p, batches: envs as u32, controls, root: 0, _pad0: 0 };

        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let params_buf = backend.init_buffer(&[kp], BufferUsages::UNIFORM | BufferUsages::COPY_DST).unwrap();
        let mix_buf = backend.init_buffer(&mix[..4], rw).unwrap();
        let outputs_buf = backend.init_buffer(&outputs, rw).unwrap();
        let mut poses_buf = backend.init_buffer(&vec![Pose::default(); envs], rw).unwrap();
        let zero = Velocity { linear: Vec3::ZERO, padding0: 0, angular: Vec3::ZERO, padding1: 0 };
        let mut vels_buf = backend.init_buffer(&vec![zero; envs], rw).unwrap();
        let mut sp_buf = backend.init_buffer(&vec![Setpoint::none(); envs], rw).unwrap();
        let start = ApState::flying(Quat::IDENTITY, p.motors.throttle_hover);
        let mut states_buf = backend.init_buffer(&vec![start; envs], rw).unwrap();
        let untouched = -7.0f32;
        let mut env_buf = backend.init_buffer(&vec![untouched; envs * controls as usize], rw).unwrap();

        // Each environment keeps one entry point; one in ten has none.
        let entries: Vec<u32> = (0..envs).map(|i| if i % 10 == 9 { ENTRY_NONE } else { [ENTRY_RATES, ENTRY_ATTITUDE, ENTRY_POSITION][i % 3] }).collect();
        // An environment flying to a place moves as a vehicle does: its velocity near the last.
        let mut drift: Vec<Vec3> = (0..envs).map(|_| rng.vec(2.0)).collect();
        let mut cpu: Vec<Cascade> = (0..envs).map(|_| Cascade::new(p, mix)).collect();
        let (mut worst_motor, mut worst_state, mut compared, mut exact, mut over_a_pulse, mut pulses) = (0.0f32, 0.0f32, 0usize, 0usize, 0usize, 0usize);
        let mut by_entry = [(0.0f32, 0usize, 0usize); 3];
        let mut by_word = vec![0.0f32; core::mem::size_of::<ApState>() / 4];
        let mut left_alone = true;
        for _ in 0..rounds {
            let (mut poses, mut vels, mut sps, mut want) = (Vec::with_capacity(envs), Vec::with_capacity(envs), Vec::with_capacity(envs), Vec::with_capacity(envs));
            for i in 0..envs {
                // Any attitude, upside down among them; rates to 6 rad/s; within 50 m. Flying to a
                // place: leaning up to a half radian an axis, its velocity within 2 cm/s of the
                // last step's (an acceleration to 8 m/s^2 an axis), the place asked within 4 m of
                // it at any heading.
                let to_a_place = entries[i] == ENTRY_POSITION;
                let position = rng.vec(50.0);
                if to_a_place {
                    drift[i] += rng.vec(0.02);
                }
                let lean = rng.vec(0.5);
                let body = BodyState {
                    rotation: if to_a_place { Quat::from_scaled_axis(lean) } else { rng.turn() },
                    position,
                    linvel: if to_a_place { drift[i] } else { rng.vec(20.0) },
                    angvel: if to_a_place { rng.vec(1.0) } else { rng.vec(6.0) },
                };
                // A place is asked in north, east, down: the world's turned.
                let place = p.world_to_ned * (position + rng.vec(4.0));
                let sp = Setpoint { q: rng.turn(), v: if to_a_place { place } else { rng.vec(4.0) }, thrust: rng.next(), yaw: rng.range(-3.0, 3.0), entry: entries[i], seq: 1, _pad: 0 };
                let mut pose = Pose::default();
                pose.rotation = body.rotation;
                pose.translation = body.position;
                poses.push(pose);
                vels.push(Velocity { linear: body.linvel, padding0: 0, angular: body.angvel, padding1: 0 });
                sps.push(sp);
                want.push(if entries[i] == ENTRY_NONE { [0.0; MAX_MOTORS] } else { cpu[i].step(&body, &sp) });
            }
            backend.write_buffer(&mut poses_buf, 0, &poses).unwrap();
            backend.write_buffer(&mut vels_buf, 0, &vels).unwrap();
            backend.write_buffer(&mut sp_buf, 0, &sps).unwrap();
            let mut enc = backend.begin_encoding();
            let mut pass = enc.begin_pass("ardupilot parity", None);
            kernels.cascade.call(&mut pass, [envs as u32, 1, 1], &params_buf, &poses_buf, &vels_buf, &mix_buf, &outputs_buf, &sp_buf, &mut states_buf, &mut env_buf).unwrap();
            drop(pass);
            backend.submit(enc).unwrap();
            let got: Vec<f32> = backend.slow_read_vec(&env_buf).await.unwrap();
            let states: Vec<ApState> = backend.slow_read_vec(&states_buf).await.unwrap();
            for i in 0..envs {
                let row = &got[i * controls as usize..(i + 1) * controls as usize];
                // The control past the motors is never written.
                left_alone &= row[4] == untouched;
                if entries[i] == ENTRY_NONE {
                    left_alone &= row.iter().all(|x| *x == untouched);
                    continue;
                }
                let (mut same, mut same_pulses, mut row_worst) = (true, true, 0.0f32);
                for (motor, control) in outputs.iter().enumerate() {
                    let d = (row[*control as usize] - want[i][motor]).abs();
                    worst_motor = worst_motor.max(d);
                    row_worst = row_worst.max(d);
                    same &= d == 0.0;
                    same_pulses &= d < 0.5e-3;
                }
                pulses += same_pulses as usize;
                let e = &mut by_entry[entries[i] as usize];
                e.0 = e.0.max(row_worst);
                e.1 += !same_pulses as usize;
                e.2 += 1;
                over_a_pulse += (row_worst > 1.5e-3) as usize;
                // The controller's state: every word of it.
                let (a, b): (&[f32], &[f32]) = (bytemuck::cast_slice(core::slice::from_ref(&states[i])), bytemuck::cast_slice(core::slice::from_ref(&cpu[i].state)));
                for (w, (x, y)) in a.iter().zip(b).enumerate() {
                    let d = if x.to_bits() == y.to_bits() { 0.0 } else { (x - y).abs() };
                    let d = if d.is_finite() { d } else { f32::INFINITY };
                    by_word[w] = by_word[w].max(d);
                    worst_state = worst_state.max(d);
                }
                compared += 1;
                exact += same as usize;
            }
        }
        println!("{compared} states and setpoints over {rounds} steps of {envs} environments (rates, attitude and place entries in turn)");
        println!("motor commands: at most {worst_motor:.3e} apart (a pulse is 1e-3 of a range of 1); the same pulses in {pulses} of {compared} rows (the same bits in {exact}); {over_a_pulse} rows more than a pulse apart");
        println!("the controller's state: at most {worst_state:.3e} apart");
        for (name, e) in ["rates", "attitude", "place"].iter().zip(by_entry) {
            println!("  {name} entry: motors at most {:.3e} apart, {} of {} rows not the same pulses", e.0, e.1, e.2);
        }
        let over: Vec<String> = by_word.iter().enumerate().filter(|(_, d)| **d > 1.0e-4).map(|(w, d)| format!("word {w}: {d:.2e}")).collect();
        if !over.is_empty() {
            println!("  the state's words over 1e-4 (a word is 4 bytes of ApState): {}", over.join(", "));
        }
        println!("environments with no entry point, and the control past the motors: {}", if left_alone { "left alone" } else { "WRITTEN" });
        // On the CPU backend the kernel is the same Rust: the same bits. On a GPU a command is the
        // same pulse or the one beside it.
        let ok = left_alone && if cfg!(feature = "cpu") { exact == compared && worst_state == 0.0 } else { worst_motor < 2.5e-3 && over_a_pulse * 1000 <= compared };
        println!(
            "{}",
            if exact == compared && worst_state == 0.0 {
                "ok: every command and every word of the state the CPU caller's bits".to_string()
            } else if ok {
                format!("ok: every command within two pulses of the CPU caller's; {pulses} of {compared} rows the same pulses, {over_a_pulse} with one two pulses off")
            } else {
                "FAILED".to_string()
            }
        );
        if !ok {
            std::process::exit(1);
        }
    });
}
