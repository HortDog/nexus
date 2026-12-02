//! The aero model on a GPU backend against the same functions on the CPU (NEXUS_FORK.md, Phase 2's
//! parity test; F1.md, 1.5: "one force formula"): 10 000 states drawn from seed 1916 (every angle
//! of attack, stall and face-on among them; spinning, in wind, with a control and a thrust), the
//! probe kernel's wrench beside `model::surface_forces` and `model::thruster_wrench` called here.
//! The plan's bar: within 1e-5 relative.
//!
//! ```text
//! cargo run --release -p nexus_aero3d --example aero_parity                        # WebGPU
//! cargo run --release -p nexus_aero3d --example aero_parity --no-default-features --features cpu
//! cargo +nightly-2026-04-03 run --release -p nexus_aero3d --example aero_parity --no-default-features --features cuda-oxide
//! ```

use glamx::{Quat, Vec3};
use khal::backend::{Backend, Encoder, GpuBackend};
use khal::{BufferUsages, Shader};
use nexus_aero3d::AeroProbe;
use nexus_aero3d::shaders::kernels::{ProbeOut, ProbeState};
use nexus_aero3d::shaders::{AeroSurface, Thruster, lag, surface_forces, thruster_wrench};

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
}

async fn backend() -> GpuBackend {
    #[cfg(feature = "cuda")]
    {
        let cuda = khal::backend::Cuda::new(0).expect("a CUDA device");
        println!("backend: cuda {:?}", cuda.compute_capability().ok());
        return GpuBackend::Cuda(cuda);
    }
    #[cfg(all(feature = "cpu", not(feature = "cuda")))]
    {
        println!("backend: cpu");
        return GpuBackend::Cpu;
    }
    #[allow(unreachable_code)]
    {
        #[cfg(feature = "webgpu")]
        {
            let w = khal::backend::WebGpu::default().await.expect("WebGPU");
            println!("backend: webgpu");
            return GpuBackend::WebGpu(w);
        }
        #[allow(unreachable_code)]
        {
            panic!("no backend")
        }
    }
}

fn surface(rng: &mut Rng, kind: usize) -> AeroSurface {
    let turn = Quat::from_xyzw(rng.range(-1.0, 1.0), rng.range(-1.0, 1.0), rng.range(-1.0, 1.0), rng.range(-1.0, 1.0)).normalize();
    let (area, chord, cl0, cl_alpha, cd0, k, cm0, stall, tau) = match kind {
        0 => (0.2, 0.2, 0.3, 5.24, 0.012, 0.0374, -0.05, 12.0f32, 8.0f32),
        1 => (0.048, 0.12, 0.0, 3.93, 0.01, 0.112, 0.0, 12.0, -15.0),
        _ => (0.25, 0.5, 0.0, 1.483, 0.01, 0.354, 0.0, 15.0, 0.0),
    };
    AeroSurface {
        rotation: turn,
        position: rng.vec(0.5),
        area,
        chord,
        cl0,
        cl_alpha,
        cd0,
        k,
        cm0,
        alpha0: stall.to_radians(),
        blend: 50.0,
        control: if tau == 0.0 { -1 } else { 0 },
        control_tau: tau.to_radians(),
        _pad: [0; 2],
    }
}

fn main() {
    pollster::block_on(async {
        let backend = backend().await;
        let kernels = AeroProbe::from_backend(&backend).expect("the probe's kernel");
        let far = std::env::args().any(|a| a == "--far");
        println!("bodies within {} m of the origin", if far { 100 } else { 1 });
        let mut rng = Rng(1916);
        let surfaces: Vec<AeroSurface> = (0..3).map(|k| surface(&mut rng, k)).collect();
        let thrusters = vec![
            Thruster { position: Vec3::new(0.159, 0.035, 0.159), max_thrust: 7.0, axis: Vec3::Y, torque: 0.016, spin: 1.0, lag: 0.03, control: 0, _pad: 0 },
            Thruster { position: Vec3::new(-0.2, 0.0, 0.05), max_thrust: 12.0, axis: Vec3::new(1.0, 0.1, 0.0).normalize(), torque: 0.02, spin: -1.0, lag: 0.0, control: 1, _pad: 0 },
        ];
        let n = 10_000usize;
        let mut states: Vec<ProbeState> = Vec::with_capacity(n);
        for _ in 0..n {
            // `--far`: bodies up to 100 m from the origin, where the lever arm r (the surface's
            // place less the centre of mass) is the difference of two numbers near 100 that f32
            // holds to 1e-5 m; without it, within 1 m, as a twin in a local frame has them.
            let translation = rng.vec(if far { 100.0 } else { 1.0 });
            let rotation = Quat::from_xyzw(rng.range(-1.0, 1.0), rng.range(-1.0, 1.0), rng.range(-1.0, 1.0), rng.range(-1.0, 1.0)).normalize();
            states.push(ProbeState {
                rotation,
                translation,
                rho: rng.range(0.9, 1.3),
                com: translation + rng.vec(0.1),
                control: rng.range(-1.0, 1.0),
                linvel: rng.vec(40.0),
                thrust: rng.range(0.0, 7.0),
                angvel: rng.vec(5.0),
                lag_state: rng.next(),
                wind: rng.vec(10.0),
                dt: 1.0 / 240.0,
            });
        }
        let states_buf = backend.init_buffer(&states, BufferUsages::STORAGE).unwrap();
        let surf_buf = backend.init_buffer(&surfaces, BufferUsages::STORAGE).unwrap();
        let thr_buf = backend.init_buffer(&thrusters, BufferUsages::STORAGE).unwrap();
        let mut out_buf = backend.init_buffer(&vec![ProbeOut::default(); n], BufferUsages::STORAGE | BufferUsages::COPY_SRC).unwrap();
        let mut enc = backend.begin_encoding();
        let mut pass = enc.begin_pass("aero probe", None);
        kernels.probe.call(&mut pass, [n as u32, 1, 1], &states_buf, &surf_buf, &thr_buf, &mut out_buf).unwrap();
        drop(pass);
        backend.submit(enc).unwrap();
        let got: Vec<ProbeOut> = backend.slow_read_vec(&out_buf).await.unwrap();

        // The largest difference of each output, relative to the size of the CPU's (a vector's
        // length; a floor of 1e-6 of the largest seen, so a near-zero does not make a ratio of
        // rounding).
        let names = ["force", "torque", "lift", "drag", "thrust force", "thrust torque"];
        let mut worst = [0.0f64; 6];
        let mut largest = [0.0f64; 6];
        let mut want_all = Vec::with_capacity(n);
        let mut scales: Vec<[f64; 6]> = Vec::with_capacity(n);
        let mut worst_scaled = [0.0f64; 6];
        for (i, st) in states.iter().enumerate() {
            let s = &surfaces[i % surfaces.len()];
            let t = &thrusters[i % thrusters.len()];
            let so = surface_forces(st.rotation, st.translation, st.com, st.linvel, st.angvel, st.wind, st.rho, st.control, s);
            let (tf, tt) = thruster_wrench(st.rotation, st.translation, st.com, st.thrust, t);
            let want = [so.force, so.torque, so.lift, so.drag, tf, tt];
            for k in 0..6 {
                largest[k] = largest[k].max(want[k].length() as f64);
            }
            // The surface's own scale of force: its dynamic pressure on the whole of its air (span
            // part too) times its area; and of torque, that times its arm and chord.
            let at = st.translation + st.rotation * s.position;
            let air = st.linvel + st.angvel.cross(at - st.com) - st.wind;
            let qs = 0.5 * st.rho * air.length_squared() * s.area;
            let scale_f = qs as f64;
            let scale_t = (qs * ((at - st.com).length() + s.chord)) as f64;
            let t_at = st.translation + st.rotation * t.position;
            let scale_tt = (st.thrust * ((t_at - st.com).length() + t.torque)) as f64;
            scales.push([scale_f, scale_t, scale_f, scale_f, st.thrust as f64, scale_tt]);
            want_all.push((want, so.alpha, so.q, lag(st.lag_state, st.control, st.dt, t.lag)));
        }
        let (mut alpha_worst, mut q_worst, mut lag_worst, mut exact) = (0.0f64, 0.0f64, 0.0f64, 0usize);
        for ((g, (want, alpha, q, lagged)), scale) in got.iter().zip(&want_all).zip(&scales) {
            let have = [g.force, g.torque, g.lift, g.drag, g.thrust_force, g.thrust_torque];
            let mut same = true;
            for k in 0..6 {
                let d = (have[k] - want[k]).length() as f64;
                same &= d == 0.0;
                worst[k] = worst[k].max(d / (want[k].length() as f64).max(1e-6 * largest[k]));
                if scale[k] > 0.0 {
                    worst_scaled[k] = worst_scaled[k].max(d / scale[k]);
                }
            }
            same &= g.alpha == *alpha && g.q == *q && g.lagged == *lagged;
            exact += same as usize;
            alpha_worst = alpha_worst.max((g.alpha - alpha).abs() as f64);
            q_worst = q_worst.max(((g.q - q).abs() / q.max(1e-6)) as f64);
            lag_worst = lag_worst.max((g.lagged - lagged).abs() as f64);
        }
        println!("{n} states; the same bits as the CPU in every output: {exact}");
        println!("| output | largest difference, relative to the output | relative to its own scale (q|v|^2 S; thrust) | |");
        println!("|---|---|---|---|");
        for k in 0..6 {
            println!("| {} | {:.2e} | {:.2e} | {} |", names[k], worst[k], worst_scaled[k], if worst_scaled[k] <= 1e-5 { "within 1e-5 of its scale" } else { "OVER 1e-5 of its scale" });
        }
        println!("| alpha (rad, absolute) | {alpha_worst:.2e} | |");
        println!("| q (relative) | {q_worst:.2e} | |");
        println!("| lag (absolute) | {lag_worst:.2e} | |");
    });
}
