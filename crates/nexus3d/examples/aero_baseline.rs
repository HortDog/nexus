//! The aero fork's performance baseline (Phase 0): the scenes later phases are measured against.
//!
//! - Scene A: N environments, each one free box, no contacts (a stand-in for a quadrotor).
//! - Scene B: N environments, each a 6-link free-root multibody chain, no contacts (a stand-in
//!   for a fixed wing with control surfaces).
//!
//! Each at 1, 4 and 8 substeps (`RbdSimParams::num_solver_iterations`, the same in every
//! environment), stepped in `--repeats` windows (default 3) of `--steps` steps (default 1000)
//! after 50 steps of warm-up, with no reads in between and one `synchronize` closing each window, so what is timed is the GPU's work
//! and not only its submission. Compute graphs are on where the backend has them (CUDA); WebGPU
//! has none, and its rows say so. The median, the least and the most of the windows are
//! printed. After them the scene is checked: every pose finite, the counts, environment 0's box
//! against falling freely (A) and its chain's joints holding (B).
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

#[allow(unreachable_code)]
async fn backend() -> GpuBackend {
    // Native CUDA when built with `cuda` (or `cuda-oxide`): khal's own choice would take it only
    // on a Blackwell card (sm_120 and up) and WebGPU on this one.
    #[cfg(feature = "cuda")]
    {
        let cuda = khal::backend::Cuda::new(0).expect("a CUDA device");
        println!("backend: cuda (compute capability {:?})", cuda.compute_capability().ok());
        return GpuBackend::Cuda(cuda);
    }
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

/// The scene in every environment, and the handles of environment 0's bodies (the root first).
fn build(scene: Scene, envs: usize, substeps: u32) -> (NexusState, Vec<RigidBodyHandle>) {
    // `--pairs`: collision pairs reserved per environment (upstream's default 4096). WebGPU caps
    // the total at what one storage binding holds; CUDA does not cap it (`max_collision_pairs`),
    // and 4096 x 4096 environments ran the card out of memory. The scenes have no contacts.
    let mut capacities = nexus3d::prelude::NexusCapacities::default();
    capacities.rbd.collisions_capacity = arg("--pairs", 4096);
    let mut state = NexusState::new(capacities);
    let mut first = Vec::new();
    for env in 0..envs {
        if env > 0 {
            state.add_environment();
        }
        let mut bodies = Vec::new();
        match scene {
            Scene::A => {
                bodies.push(
                    state.insert_rigid_body_in(
                        env,
                        RigidBodyBuilder::dynamic()
                            .translation(Vec3::new(0.0, 10.0, 0.0))
                            .angvel(Vec3::new(0.3, 0.2, 0.1))
                            .build(),
                        ColliderBuilder::cuboid(0.2, 0.05, 0.2).build(),
                        RbdCoupling::None,
                    ),
                );
            }
            Scene::B => {
                // No contacts: no ground, and no two bodies touching. A multibody's links do
                // collide by default (Rapier's self-contacts are on, and so is each joint's
                // `contacts_enabled`, which Nexus ignores): with a root 1 m long the root and
                // the first link overlapped by 0.15 m from the start, and Nexus blew the chain
                // up pushing them apart (`aero_chain_probe`). The root is 0.5 m long.
                let mut parent = state.insert_rigid_body_in(
                    env,
                    RigidBodyBuilder::dynamic()
                        .translation(Vec3::new(0.0, 10.0, 0.0))
                        .build(),
                    ColliderBuilder::cuboid(0.25, 0.1, 0.1).build(),
                    RbdCoupling::None,
                );
                bodies.push(parent);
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
                    bodies.push(child);
                    parent = child;
                }
            }
        }
        if env == 0 {
            first = bodies;
        }
        let mut params = state.rbd_sim_params(env).expect("the environment's params");
        params.num_solver_iterations = substeps;
        state.set_rbd_sim_params(env, params);
    }
    // `--graphs 0` turns compute graphs off where the backend has them (CUDA).
    state.set_compute_graphs_enabled(arg("--graphs", 1) != 0);
    (state, first)
}

const WARM_UP: u32 = 50;

/// Scene B's chain in a Rapier world of its own, stepped `steps` times on the CPU by Rapier:
/// the root's height, to set beside Nexus's (the same bodies, joints and substeps).
fn rapier_chain_root(substeps: u32, steps: u32) -> f32 {
    let mut world = PhysicsWorld::default();
    world.integration_parameters.num_solver_iterations = substeps as usize;
    let (root, _) = world.insert(
        RigidBodyBuilder::dynamic()
            .translation(Vec3::new(0.0, 10.0, 0.0))
            .build(),
        ColliderBuilder::cuboid(0.25, 0.1, 0.1).build(),
    );
    let mut parent = root;
    for link in 1..6 {
        let (child, _) = world.insert(
            RigidBodyBuilder::dynamic()
                .translation(Vec3::new(link as f32 * 0.6, 10.0, 0.0))
                .build(),
            ColliderBuilder::cuboid(0.25, 0.05, 0.1).build(),
        );
        let joint = RevoluteJointBuilder::new(Vec3::Z)
            .local_anchor1(Vec3::new(0.3, 0.0, 0.0))
            .local_anchor2(Vec3::new(-0.3, 0.0, 0.0));
        world
            .insert_multibody_joint(parent, child, joint)
            .expect("a multibody joint");
        parent = child;
    }
    for _ in 0..steps {
        world.step();
    }
    world.bodies[root].translation().y
}

/// Each timed window's ms a step, after the warm-up; then the scene checked.
async fn run(
    backend: &GpuBackend,
    scene: Scene,
    envs: usize,
    substeps: u32,
    steps: u32,
    repeats: u32,
) -> Vec<f64> {
    let (mut state, first) = build(scene, envs, substeps);
    let mut pipeline = NexusPipeline::default();
    state.finalize(backend).await.expect("finalize");
    for _ in 0..WARM_UP {
        pipeline
            .simulate(backend, &mut state, None)
            .await
            .expect("warm-up step");
    }
    backend.synchronize().expect("synchronize");
    let mut windows = Vec::new();
    for _ in 0..repeats {
        let t0 = std::time::Instant::now();
        for _ in 0..steps {
            pipeline
                .simulate(backend, &mut state, None)
                .await
                .expect("step");
        }
        backend.synchronize().expect("synchronize");
        windows.push(t0.elapsed().as_secs_f64() * 1000.0 / steps as f64);
    }
    check(
        backend,
        &state,
        scene,
        envs,
        substeps,
        WARM_UP + steps * repeats,
        &first,
    )
    .await;
    windows
}

/// Is the scene what it says: every pose finite, the counts right, environment 0's box where
/// falling freely puts it (scene A), its chain's joints holding (scene B).
async fn check(
    backend: &GpuBackend,
    state: &NexusState,
    scene: Scene,
    envs: usize,
    substeps: u32,
    stepped: u32,
    first: &[RigidBodyHandle],
) {
    let counts = state.counts();
    let poses = state.read_rigid_body_poses(backend).await;
    let bad = poses
        .iter()
        .filter(|p| !(p.translation.is_finite() && p.rotation.is_finite()))
        .count();
    if bad > 0 {
        println!(
            "    CHECK FAILED: {bad} of {} poses not finite after {stepped} steps",
            poses.len()
        );
        return;
    }
    let per_env = match scene {
        Scene::A => 1,
        Scene::B => 6,
    };
    assert_eq!(counts.rigid_bodies, envs * per_env, "bodies: {counts:?}");
    let pose =
        |h: RigidBodyHandle| poses[state.rigid_body_gpu_index(0, h).expect("index") as usize];
    match scene {
        Scene::A => {
            // Semi-implicit Euler at the substep h, M substeps from rest: y0 - g h^2 M(M+1)/2.
            let h = (1.0 / 60.0) / substeps as f64;
            let m = (stepped * substeps) as f64;
            let expected = 10.0 - 9.81 * h * h * m * (m + 1.0) / 2.0;
            let y = pose(first[0]).translation.y as f64;
            println!(
                "    check: {} bodies; the box at y = {y:.1} m after {stepped} steps, falling freely {expected:.1} m ({:+.2e} of it)",
                counts.rigid_bodies,
                (y - expected) / expected.abs()
            );
        }
        Scene::B => {
            let worst = first
                .windows(2)
                .map(|w| {
                    let a = pose(w[0]).transform_point(Vec3::new(0.3, 0.0, 0.0));
                    let b = pose(w[1]).transform_point(Vec3::new(-0.3, 0.0, 0.0));
                    a.distance(b)
                })
                .fold(0.0f32, f32::max);
            println!(
                "    check: {} bodies, {} multibodies, {} degrees of freedom; the joints' anchors at most {:.2e} m apart; the root at y = {:.1} m",
                counts.rigid_bodies,
                counts.multibodies,
                counts.multibody_dofs,
                worst,
                pose(first[0]).translation.y
            );
            println!(
                "    reference: Rapier on the CPU puts the same chain's root at y = {:.1} m",
                rapier_chain_root(substeps, stepped)
            );
            assert_eq!(counts.multibodies, envs, "multibodies: {counts:?}");
            if worst >= 1e-2 {
                println!("    CHECK FAILED: a joint has come apart: {worst} m");
            }
        }
    }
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
    let repeats = arg("--repeats", 3).max(1);
    pollster::block_on(async {
        let backend = backend().await;
        let graphs = backend.supports_graphs() && arg("--graphs", 1) != 0;
        println!("collision pairs reserved per environment: {}", arg("--pairs", 4096));
        println!(
            "{envs} environments, {repeats} windows of {steps} steps after {WARM_UP} of warm-up, compute graphs: {graphs}"
        );
        println!(
            "| scene | substeps | ms a step: median | min | max | env-steps a second (median) |"
        );
        println!("|---|---|---|---|---|---|");
        // `--scene 1` scene A alone, `--scene 2` scene B alone.
        let scenes: &[Scene] = match arg("--scene", 0) {
            1 => &[Scene::A],
            2 => &[Scene::B],
            _ => &[Scene::A, Scene::B],
        };
        for &scene in scenes {
            for substeps in [1, 4, 8] {
                let mut ms = run(&backend, scene, envs, substeps, steps, repeats).await;
                ms.sort_by(f64::total_cmp);
                let median = ms[ms.len() / 2];
                println!(
                    "| {scene:?} | {substeps} | {median:.3} | {:.3} | {:.3} | {:.0} |",
                    ms[0],
                    ms[ms.len() - 1],
                    envs as f64 * 1000.0 / median
                );
            }
        }
    });
}
