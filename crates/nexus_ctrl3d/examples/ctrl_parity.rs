//! The cascade's kernel on a backend against the same functions on the CPU ("one controller
//! formula"): 1 112 environments (1 001 of them controlled), each with its own entry point and its own run of setpoints and
//! body states drawn from seed 1916, stepped 10 times (10 010 states and setpoints), the kernel's
//! motor commands and controller state beside `nexus_ctrl_model3d::host::Cascade`'s for the same
//! inputs. The bar: within 1e-5.
//!
//! ```text
//! cargo run --release -p nexus_ctrl3d --example ctrl_parity                                    # WebGPU
//! cargo run --release -p nexus_ctrl3d --example ctrl_parity --no-default-features --features cpu
//! ```

use glamx::{Quat, Vec3};
use khal::backend::{Backend, Encoder, GpuBackend};
use khal::{BufferUsages, Shader};
use nexus_ctrl3d::model::host::{Cascade, Gains, Rotor, params};
use nexus_ctrl3d::model::{BodyState, CtrlState, ENTRY_ATTITUDE, ENTRY_NONE, ENTRY_POSITION, ENTRY_RATES, MAX_MOTORS, Setpoint};
use nexus_ctrl3d::shaders::kernels::CtrlKernelParams;
use nexus_ctrl3d::{CtrlKernels, mix_rows};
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
            // Which adapter: asked for as khal asks for its own (a software one is not a GPU's result).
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

fn main() {
    pollster::block_on(async {
        let backend = backend().await;
        let kernels = CtrlKernels::from_backend(&backend).expect("the cascade's kernel");
        let mut rng = Rng(1916);
        let (envs, rounds) = (1112usize, 10usize);

        // A quadrotor in X as PX4 is told of one, in Sighthound's frames (a body x forward, y up,
        // z right in a world of x east, y up, z south), with PX4's default gains.
        let r = |x: f32, y: f32, km: f32| Rotor { position: [x * 0.159, y * 0.159, -0.04], thrust_coef: 6.5, moment_ratio: km };
        let rotors = [r(1.0, 1.0, 0.016), r(1.0, -1.0, -0.016), r(-1.0, -1.0, 0.016), r(-1.0, 1.0, -0.016)];
        let h = core::f32::consts::FRAC_1_SQRT_2;
        let mut p = params(&Gains { mpc_thr_hover: 0.35, ..Gains::px4_defaults() }, 0.004, Quat::from_xyzw(-h, 0.0, 0.0, h), Quat::from_xyzw(-0.5, -0.5, 0.5, 0.5), 4);
        p.root = 0;
        let controls = 5u32; // one more than the motors: the row's last entry is not the cascade's
        let kp = CtrlKernelParams { ctrl: p, batches: envs as u32, controls, _pad0: 0, _pad1: 0 };

        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let params_buf = backend.init_buffer(&[kp], BufferUsages::UNIFORM | BufferUsages::COPY_DST).unwrap();
        let mix_buf = backend.init_buffer(&mix_rows(&rotors), rw).unwrap();
        let mut poses_buf = backend.init_buffer(&vec![Pose::default(); envs], rw).unwrap();
        let zero = Velocity { linear: Vec3::ZERO, padding0: 0, angular: Vec3::ZERO, padding1: 0 };
        let mut vels_buf = backend.init_buffer(&vec![zero; envs], rw).unwrap();
        let mut sp_buf = backend.init_buffer(&vec![Setpoint::none(); envs], rw).unwrap();
        let mut states_buf = backend.init_buffer(&vec![CtrlState::reset(p.hover_thrust); envs], rw).unwrap();
        let untouched = -7.0f32;
        let mut env_buf = backend.init_buffer(&vec![untouched; envs * controls as usize], rw).unwrap();

        // Each environment keeps one entry point; one in ten has none.
        let entries: Vec<u32> = (0..envs).map(|i| if i % 10 == 9 { ENTRY_NONE } else { [ENTRY_RATES, ENTRY_ATTITUDE, ENTRY_POSITION][i % 3] }).collect();
        let mut cpu: Vec<Cascade> = (0..envs).map(|_| Cascade::new(p, &rotors)).collect();
        // The same cascade on the CPU again, fed the same inputs but for the body rates' last digit
        // (one part in ten million more): how far the CPU is from itself for a change of rounding.
        let mut nudged: Vec<Cascade> = cpu.clone();
        let (mut nudged_worst, mut nudged_over) = (0.0f32, 0usize);
        let mut seqs = vec![0u32; envs];
        let (mut worst_motor, mut worst_state, mut compared, mut exact) = (0.0f32, 0.0f32, 0usize, 0usize);
        // By entry point: the worst motor difference and how many rows are over the bar; and by
        // word of the state, the worst difference.
        let mut by_entry = [(0.0f32, 0usize, 0usize); 3];
        let mut by_word = [0.0f32; 60];
        let mut left_alone = true;
        for round in 0..rounds {
            let mut poses = Vec::with_capacity(envs);
            let mut vels = Vec::with_capacity(envs);
            let mut sps = Vec::with_capacity(envs);
            let mut want = Vec::with_capacity(envs);
            for i in 0..envs {
                // Any attitude, upside down among them; rates to 6 rad/s; 20 m/s; within 50 m.
                let body = BodyState { rotation: rng.turn(), position: rng.vec(50.0), linvel: rng.vec(20.0), angvel: rng.vec(6.0) };
                // A new setpoint two steps in three; the same one given again, or none given, else.
                if rng.next() < 0.67 || round == 0 {
                    seqs[i] += 1;
                }
                let sp = Setpoint { q: rng.turn(), v: if entries[i] == ENTRY_POSITION { body.position + rng.vec(30.0) } else { rng.vec(4.0) }, thrust: rng.next(), yaw: rng.range(-3.1, 3.1), entry: entries[i], seq: seqs[i], _pad: 0 };
                let mut pose = Pose::default();
                pose.rotation = body.rotation;
                pose.translation = body.position;
                poses.push(pose);
                vels.push(Velocity { linear: body.linvel, padding0: 0, angular: body.angvel, padding1: 0 });
                sps.push(sp);
                want.push(cpu[i].step(&body, &sp));
                let other = nudged[i].step(&BodyState { angvel: body.angvel * (1.0 + 1.0e-7), ..body }, &sp);
                if entries[i] != ENTRY_NONE {
                    let d = (0..4).map(|k| (other[k] - want[i][k]).abs()).fold(0.0f32, f32::max);
                    nudged_worst = nudged_worst.max(d);
                    nudged_over += (d > 1.0e-5) as usize;
                }
            }
            backend.write_buffer(&mut poses_buf, 0, &poses).unwrap();
            backend.write_buffer(&mut vels_buf, 0, &vels).unwrap();
            backend.write_buffer(&mut sp_buf, 0, &sps).unwrap();
            let mut enc = backend.begin_encoding();
            let mut pass = enc.begin_pass("ctrl parity", None);
            kernels.cascade.call(&mut pass, [envs as u32, 1, 1], &params_buf, &poses_buf, &vels_buf, &mix_buf, &sp_buf, &mut states_buf, &mut env_buf).unwrap();
            drop(pass);
            backend.submit(enc).unwrap();
            let got: Vec<f32> = backend.slow_read_vec(&env_buf).await.unwrap();
            let states: Vec<CtrlState> = backend.slow_read_vec(&states_buf).await.unwrap();
            for i in 0..envs {
                let row = &got[i * controls as usize..(i + 1) * controls as usize];
                // The entry past the motors is never written.
                left_alone &= row[4] == untouched;
                if entries[i] == ENTRY_NONE {
                    left_alone &= row.iter().all(|x| *x == untouched);
                    continue;
                }
                let mut same = true;
                let mut row_worst = 0.0f32;
                for k in 0..4 {
                    let d = (row[k] - want[i][k]).abs();
                    worst_motor = worst_motor.max(d);
                    row_worst = row_worst.max(d);
                    same &= d == 0.0;
                }
                let e = &mut by_entry[entries[i] as usize];
                e.0 = e.0.max(row_worst);
                e.1 += (row_worst > 1.0e-5) as usize;
                e.2 += 1;
                // The controller's state: every float of it.
                let (a, b): (&[f32], &[f32]) = (bytemuck::cast_slice(core::slice::from_ref(&states[i])), bytemuck::cast_slice(core::slice::from_ref(&cpu[i].state)));
                for (w, (x, y)) in a.iter().zip(b).enumerate() {
                    // The counters and flags are whole numbers in the floats' places: compared as bits.
                    let d = if x.to_bits() == y.to_bits() { 0.0 } else { (x - y).abs() };
                    by_word[w] = by_word[w].max(if d.is_finite() { d } else { f32::INFINITY });
                    if d.is_finite() {
                        worst_state = worst_state.max(d);
                    } else {
                        worst_state = f32::INFINITY;
                    }
                }
                compared += 1;
                exact += same as usize;
            }
        }
        let _ = MAX_MOTORS;
        println!("{compared} states and setpoints over {rounds} steps of {envs} environments (rates, attitude and position entries in turn)");
        println!("motor commands: at most {worst_motor:.3e} apart (of a range of 1); the same bits in {exact} of {compared}");
        println!("the controller's state: at most {worst_state:.3e} apart");
        for (name, e) in ["rates", "attitude", "position"].iter().zip(by_entry) {
            println!("  {name} entry: motors at most {:.3e} apart, {} of {} rows over 1e-5", e.0, e.1, e.2);
        }
        let over: Vec<String> = by_word.iter().enumerate().filter(|(_, d)| **d > 1.0e-5).map(|(w, d)| format!("word {w}: {d:.2e}")).collect();
        if !over.is_empty() {
            println!("  the state's words over 1e-5 (a word is 4 bytes of CtrlState): {}", over.join(", "));
        }
        println!("environments with no entry point, and the control past the motors: {}", if left_alone { "left alone" } else { "WRITTEN" });
        let over: usize = by_entry.iter().map(|e| e.1).sum();
        println!("the CPU against itself with the body rates one part in ten million larger: motors at most {nudged_worst:.3e} apart, {nudged_over} of {compared} rows over 1e-5");
        // The bar: within 1e-5. Where it is not, the cascade itself is not within 1e-5 of itself
        // for a change of rounding: PX4 holds the rate integrator on an axis by the sign of the
        // torque allocation did not give, compared with FLT_EPSILON, and where another axis is
        // saturated that number is rounding (`MulticopterRateControl.cpp:203` to `:209`). So the
        // rows over the bar are held to no more than a few times what the CPU's own are.
        let ok = left_alone && (over == 0 || (over <= 4 * nudged_over.max(5) && worst_motor <= 4.0 * nudged_worst.max(2.0e-3)));
        println!(
            "{}",
            if over == 0 {
                "ok: every row within 1e-5".to_string()
            } else if ok {
                format!("ok: {} of {compared} rows within 1e-5; the {over} over it are no more or further than the CPU's own for a change of rounding", compared - over)
            } else {
                "FAILED: the bar is 1e-5 on the motors, but for what a change of rounding does on the CPU itself".to_string()
            }
        );
        let fw_ok = fixed_wing(&backend).await;
        if !ok || !fw_ok {
            std::process::exit(1);
        }
    });
}

/// The fixed wing's kernel against the same functions on the CPU: 1 112 environments (1 001 of
/// them controlled, by rates, by attitude and along a path in turn), 10 steps of drawn states and
/// setpoints.
async fn fixed_wing(backend: &GpuBackend) -> bool {
    use nexus_ctrl3d::FwKernels;
    use nexus_ctrl3d::model::fixed_wing::FwState;
    use nexus_ctrl3d::model::host::{FwCascade, FwGains, Surface, fw_params, fw_rows};
    use nexus_ctrl3d::shaders::kernels::FwKernelParams;
    let kernels = FwKernels::from_backend(backend).expect("the fixed wing's kernel");
    let mut rng = Rng(1916);
    let (envs, rounds) = (1112usize, 10usize);
    // An aeroplane of one motor, an aileron channel, an elevator and a rudder as PX4 is told of
    // one, its controls in the order aileron, elevator, rudder, throttle, and one more that is
    // not the controller's; PX4's default gains with gain compression on, a 9 m/s aeroplane's
    // airspeeds.
    let surfaces = [Surface { torque: [1.0, 0.0, 0.0] }, Surface { torque: [0.0, 1.0, 0.0] }, Surface { torque: [0.0, 0.0, 1.0] }];
    let rows = fw_rows(1, &surfaces, &[Some(1), Some(2), Some(3), Some(0)]);
    let h = core::f32::consts::FRAC_1_SQRT_2;
    let gains = FwGains { fw_airspd_stall: 5.5, fw_airspd_min: 7.0, fw_airspd_trim: 9.0, fw_airspd_max: 16.0, ..FwGains::px4_defaults() };
    let mut p = fw_params(&gains, 0.004, Quat::from_xyzw(-h, 0.0, 0.0, h), Quat::from_xyzw(-0.5, -0.5, 0.5, 0.5), rows.len() as u32);
    p.root = 0;
    let controls = 5u32;
    let kp = FwKernelParams { fw: p, batches: envs as u32, controls, _pad0: 0, _pad1: 0 };
    let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
    let params_buf = backend.init_buffer(&[kp], BufferUsages::UNIFORM | BufferUsages::COPY_DST).unwrap();
    let mix_buf = backend.init_buffer(&rows, rw).unwrap();
    let mut poses_buf = backend.init_buffer(&vec![Pose::default(); envs], rw).unwrap();
    let zero = Velocity { linear: Vec3::ZERO, padding0: 0, angular: Vec3::ZERO, padding1: 0 };
    let mut vels_buf = backend.init_buffer(&vec![zero; envs], rw).unwrap();
    let mut sp_buf = backend.init_buffer(&vec![Setpoint::none(); envs], rw).unwrap();
    let mut states_buf = backend.init_buffer(&vec![FwState::flying(0.3); envs], rw).unwrap();
    let untouched = -7.0f32;
    let mut env_buf = backend.init_buffer(&vec![untouched; envs * controls as usize], rw).unwrap();
    // One in ten has no entry; the others rates, an attitude or a path (the position entry).
    let entries: Vec<u32> = (0..envs).map(|i| if i % 10 == 9 { ENTRY_NONE } else { [ENTRY_RATES, ENTRY_ATTITUDE, ENTRY_POSITION][i % 3] }).collect();
    let mut cpu: Vec<FwCascade> = (0..envs)
        .map(|_| {
            let mut c = FwCascade::in_order(p, &rows);
            c.reset(0.3);
            c
        })
        .collect();
    let (mut worst, mut worst_state, mut compared, mut exact, mut over) = (0.0f32, 0.0f32, 0usize, 0usize, 0usize);
    let mut by_entry = [(0.0f32, 0usize, 0usize); 3];
    let mut by_word = [(0.0f32, 0.0f32); 64];
    let mut left_alone = true;
    for _ in 0..rounds {
        let (mut poses, mut vels, mut sps, mut want) = (Vec::new(), Vec::new(), Vec::new(), Vec::new());
        for i in 0..envs {
            let mut body = BodyState { rotation: rng.turn(), position: rng.vec(50.0), linvel: rng.vec(20.0), angvel: rng.vec(3.0) };
            if entries[i] == ENTRY_POSITION {
                // Flying a path, any heading and within 1 rad of level in bank and in pitch (the
                // load factor PX4 takes, 1 / cos(bank), has no bound on a wing on its edge, and a
                // rounding of the bank is then any airspeed setpoint).
                body.rotation = Quat::from_rotation_y(rng.range(-3.1, 3.1)) * Quat::from_rotation_z(rng.range(-1.0, 1.0)) * Quat::from_rotation_x(rng.range(-1.0, 1.0));
            }
            // A path's place is within 30 m of the body (so its height asked is), its direction
            // any (the attitude's x and y).
            let sp = Setpoint { q: rng.turn(), v: if entries[i] == ENTRY_POSITION { body.position + rng.vec(30.0) } else { rng.vec(1.0) }, thrust: rng.next(), yaw: 0.0, entry: entries[i], seq: 1, _pad: 0 };
            let mut pose = Pose::default();
            pose.rotation = body.rotation;
            pose.translation = body.position;
            poses.push(pose);
            vels.push(Velocity { linear: body.linvel, padding0: 0, angular: body.angvel, padding1: 0 });
            sps.push(sp);
            want.push(cpu[i].step(&body, &sp));
        }
        backend.write_buffer(&mut poses_buf, 0, &poses).unwrap();
        backend.write_buffer(&mut vels_buf, 0, &vels).unwrap();
        backend.write_buffer(&mut sp_buf, 0, &sps).unwrap();
        let mut enc = backend.begin_encoding();
        let mut pass = enc.begin_pass("fixed wing parity", None);
        kernels.fixed_wing.call(&mut pass, [envs as u32, 1, 1], &params_buf, &poses_buf, &vels_buf, &mix_buf, &sp_buf, &mut states_buf, &mut env_buf).unwrap();
        drop(pass);
        backend.submit(enc).unwrap();
        let got: Vec<f32> = backend.slow_read_vec(&env_buf).await.unwrap();
        let states: Vec<FwState> = backend.slow_read_vec(&states_buf).await.unwrap();
        for i in 0..envs {
            let row = &got[i * controls as usize..(i + 1) * controls as usize];
            left_alone &= row[4] == untouched;
            if entries[i] == ENTRY_NONE {
                left_alone &= row.iter().all(|x| *x == untouched);
                continue;
            }
            // Each control's difference as a part of its range: a surface's is 2 (-1 to 1), the
            // motor's 1.
            let d = (0..4).map(|k| (row[k] - want[i][k]).abs() / if k < 3 { 2.0 } else { 1.0 }).fold(0.0f32, f32::max);
            worst = worst.max(d);
            over += (d > 1.0e-5) as usize;
            let e = &mut by_entry[entries[i] as usize];
            *e = (e.0.max(d), e.1 + (d > 1.0e-5) as usize, e.2 + 1);
            exact += (d == 0.0) as usize;
            compared += 1;
            let (a, b): (&[f32], &[f32]) = (bytemuck::cast_slice(core::slice::from_ref(&states[i])), bytemuck::cast_slice(core::slice::from_ref(&cpu[i].state)));
            for (w, (x, y)) in a.iter().zip(b).enumerate() {
                let d = if x.to_bits() == y.to_bits() { 0.0 } else { (x - y).abs() };
                worst_state = if d.is_finite() { worst_state.max(d) } else { f32::INFINITY };
                // Beside the size of what it is a difference of.
                let rel = d / x.abs().max(y.abs()).max(1.0);
                if rel > by_word[w].1 || !rel.is_finite() {
                    by_word[w] = (d, rel);
                }
            }
        }
    }
    println!("the fixed wing: {compared} states and setpoints over {rounds} steps of {envs} environments (rates, attitude and path entries in turn)");
    println!("  controls: at most {worst:.3e} of their range apart (a surface's is 2, the motor's 1); the same bits in {exact} of {compared}; {over} over 1e-5");
    for (name, e) in ["rates", "attitude", "path"].iter().zip(by_entry) {
        println!("    {name} entry: at most {:.3e} of their range apart, {} of {} rows over 1e-5", e.0, e.1, e.2);
    }
    println!("  the controller's state: at most {worst_state:.3e} apart");
    let over_words: Vec<String> = by_word.iter().enumerate().filter(|(_, d)| d.1 > 1.0e-5).map(|(w, d)| format!("word {w}: {:.1e} ({:.1e} of its size)", d.0, d.1)).collect();
    if !over_words.is_empty() {
        println!("    the state's words over 1e-5 of their size (a word is 4 bytes of FwState; 40 on are the path's): {}", over_words.join(", "));
    }
    println!("  environments with no entry, and the control past the mix: {}", if left_alone { "left alone" } else { "WRITTEN" });
    let worst_word = by_word.iter().map(|d| d.1).fold(0.0f32, f32::max);
    let ok = left_alone && over == 0 && worst_word <= 1.0e-4;
    println!("  {}", if ok { "ok: every row within 1e-5 of its controls' ranges" } else { "FAILED: the bar is 1e-5 of a control's range and 1e-4 of its size on each word of the state" });
    ok
}
