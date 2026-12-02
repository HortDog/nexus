//! The aero fork's performance baseline (Phase 0): the scenes later phases are measured against.
//!
//! - Scene A: N environments, each one free box, no contacts (a stand-in for a quadrotor).
//! - Scene B: N environments, each a 6-link free-root multibody chain, no contacts (a stand-in
//!   for a fixed wing with control surfaces).
//!
//! Each at 1, 4 and 8 substeps (`RbdSimParams::num_solver_iterations`, the same in every
//! environment), stepped `--steps` times (default 1000) after 50 steps of warm-up, with no reads
//! in between and one `synchronize` inside the timed window, so what is timed is the GPU's work
//! and not only its submission. Compute graphs are on where the backend has them (CUDA); WebGPU
//! has none, and its rows say so.
//!
//! ```text
//! cargo run --release -p nexus3d --example aero_baseline --features rbd,mpm -- [--envs 4096] [--steps 1000]
//! ```
//!
//! On WebGPU the adapter is printed and a CPU adapter (llvmpipe) is refused: a number taken on
//! it is not a GPU number. The device asks for the adapter's own buffer limits, since wgpu's
//! default binding limit (128 MB) stopped 2048 humanoids in an earlier spike.

use khal::backend::{Backend, GpuBackend};
use nexus3d::prelude::{NexusPipeline, NexusState, RbdCoupling};
use nexus3d::rapier::prelude::*;

#[derive(Clone, Copy, Debug)]
enum Scene {
    /// One free box an environment.
    A,
    /// A free root and five links on revolute multibody joints.
    B,
}

async fn backend() -> GpuBackend {
    #[cfg(feature = "cpu")]
    {
        println!("backend: cpu");
        GpuBackend::Cpu
    }
    #[cfg(not(feature = "cpu"))]
    {
        use khal::re_exports::wgpu;
        let instance = wgpu::Instance::default();
        let adapter = instance
            .request_adapter(&wgpu::RequestAdapterOptions {
                power_preference: wgpu::PowerPreference::HighPerformance,
                ..Default::default()
            })
            .await
            .expect("no WebGPU adapter");
        let info = adapter.get_info();
        println!(
            "backend: webgpu on {} ({:?}, {:?}, driver {} {})",
            info.name, info.device_type, info.backend, info.driver, info.driver_info
        );
        assert!(
            info.device_type != wgpu::DeviceType::Cpu,
            "a CPU adapter ({}): not a GPU result",
            info.name
        );
        let limits = adapter.limits();
        println!(
            "limits: storage binding {} MB, buffer {} MB",
            limits.max_storage_buffer_binding_size >> 20,
            limits.max_buffer_size >> 20
        );
        drop(adapter);
        GpuBackend::WebGpu(
            khal::backend::WebGpu::new(wgpu::Features::default(), limits)
                .await
                .expect("WebGPU device"),
        )
    }
}

fn build(scene: Scene, envs: usize, substeps: u32) -> NexusState {
    let mut state = NexusState::default();
    for env in 0..envs {
        if env > 0 {
            state.add_environment();
        }
        match scene {
            Scene::A => {
                state.insert_rigid_body_in(
                    env,
                    RigidBodyBuilder::dynamic()
                        .translation(Vec3::new(0.0, 10.0, 0.0))
                        .angvel(Vec3::new(0.3, 0.2, 0.1))
                        .build(),
                    ColliderBuilder::cuboid(0.2, 0.05, 0.2).build(),
                    RbdCoupling::None,
                );
            }
            Scene::B => {
                // No contacts: no ground, and a multibody's links do not collide with each
                // other by default.
                let mut parent = state.insert_rigid_body_in(
                    env,
                    RigidBodyBuilder::dynamic()
                        .translation(Vec3::new(0.0, 10.0, 0.0))
                        .build(),
                    ColliderBuilder::cuboid(0.5, 0.1, 0.1).build(),
                    RbdCoupling::None,
                );
                for link in 1..6 {
                    let child = state.insert_rigid_body_in(
                        env,
                        RigidBodyBuilder::dynamic()
                            .translation(Vec3::new(link as f32 * 0.6, 10.0, 0.0))
                            .build(),
                        ColliderBuilder::cuboid(0.25, 0.05, 0.1).build(),
                        RbdCoupling::None,
                    );
                    let joint = RevoluteJointBuilder::new(Vec3::Z)
                        .local_anchor1(Vec3::new(0.3, 0.0, 0.0))
                        .local_anchor2(Vec3::new(-0.3, 0.0, 0.0));
                    state
                        .insert_multibody_joint_in(env, parent, child, joint)
                        .expect("a multibody joint");
                    parent = child;
                }
            }
        }
        let mut params = state.rbd_sim_params(env).expect("the environment's params");
        params.num_solver_iterations = substeps;
        state.set_rbd_sim_params(env, params);
    }
    state.set_compute_graphs_enabled(true);
    state
}

async fn run(backend: &GpuBackend, scene: Scene, envs: usize, substeps: u32, steps: u32) -> f64 {
    let mut state = build(scene, envs, substeps);
    let mut pipeline = NexusPipeline::default();
    state.finalize(backend).await.expect("finalize");
    for _ in 0..50 {
        pipeline.simulate(backend, &mut state, None).await.expect("warm-up step");
    }
    backend.synchronize().expect("synchronize");
    let t0 = std::time::Instant::now();
    for _ in 0..steps {
        pipeline.simulate(backend, &mut state, None).await.expect("step");
    }
    backend.synchronize().expect("synchronize");
    t0.elapsed().as_secs_f64() * 1000.0 / steps as f64
}

fn arg(name: &str, default: u32) -> u32 {
    let args: Vec<String> = std::env::args().collect();
    args.iter()
        .position(|a| a == name)
        .and_then(|i| args.get(i + 1))
        .map(|v| v.parse().expect("a number"))
        .unwrap_or(default)
}

fn main() {
    let envs = arg("--envs", 4096) as usize;
    let steps = arg("--steps", 1000);
    pollster::block_on(async {
        let backend = backend().await;
        let graphs = backend.supports_graphs();
        println!("{envs} environments, {steps} steps after 50 of warm-up, compute graphs: {graphs}");
        println!("| scene | substeps | ms a step | env-steps a second |");
        println!("|---|---|---|---|");
        for scene in [Scene::A, Scene::B] {
            for substeps in [1, 4, 8] {
                let ms = run(&backend, scene, envs, substeps, steps).await;
                println!(
                    "| {scene:?} | {substeps} | {ms:.3} | {:.0} |",
                    envs as f64 * 1000.0 / ms
                );
            }
        }
    });
}
