//! The aero fork's Layer A, set to work (NEXUS_FORK.md, Phase 1's tests): in zero gravity a box
//! pushed by a constant force goes as semi-implicit Euler at the substep says, x = F/m h^2 M(M+1)/2;
//! a ball turned by a torque spins at w = tau t / I; and 64 environments each with its own force
//! each move by their own (the forces are interleaved like the velocities).
//!
//! ```text
//! cargo run --release -p nexus3d --example aero_layer_a_forces --features rbd,mpm,cpu
//! cargo run --release -p nexus3d --example aero_layer_a_forces --features rbd,mpm
//! ```

use khal::backend::GpuBackend;
use nexus3d::prelude::{NexusPipeline, NexusState, RbdCoupling};
use nexus3d::rapier::prelude::*;

async fn backend() -> GpuBackend {
    #[cfg(feature = "cpu")]
    {
        println!("backend: cpu");
        GpuBackend::Cpu
    }
    #[cfg(not(feature = "cpu"))]
    {
        println!("backend: webgpu");
        GpuBackend::WebGpu(khal::backend::WebGpu::default().await.expect("WebGPU"))
    }
}

fn main() {
    pollster::block_on(async {
        let backend = backend().await;
        let envs = 64usize;
        let mut state = NexusState::default();
        let (mut boxes, mut balls) = (Vec::new(), Vec::new());
        for env in 0..envs {
            if env > 0 {
                state.add_environment();
            }
            boxes.push(state.insert_rigid_body_in(
                env,
                RigidBodyBuilder::dynamic().translation(Vec3::new(0.0, 0.0, 0.0)).build(),
                ColliderBuilder::cuboid(0.2, 0.2, 0.2).mass(2.0).build(),
                RbdCoupling::None,
            ));
            balls.push(state.insert_rigid_body_in(
                env,
                RigidBodyBuilder::dynamic().translation(Vec3::new(0.0, 50.0, 0.0)).build(),
                ColliderBuilder::ball(0.5).mass(4.0).build(),
                RbdCoupling::None,
            ));
        }
        state.finalize(&backend).await.expect("finalize");
        state.set_rbd_gravity(&backend, [0.0, 0.0, 0.0]);
        // Each environment's box its own force along x: 0.5 (1 + env) N; each ball 0.1 N m about y.
        for env in 0..envs {
            let f = 0.5 * (1.0 + env as f32);
            state.set_rigid_body_force(&backend, env, boxes[env], Vec3::new(f, 0.0, 0.0), Vec3::ZERO).unwrap();
            state.set_rigid_body_force(&backend, env, balls[env], Vec3::ZERO, Vec3::new(0.0, 0.1, 0.0)).unwrap();
        }
        let substeps = state.rbd_sim_params(0).unwrap().num_solver_iterations as f64;
        let mut pipeline = NexusPipeline::default();
        let steps = 60usize;
        for _ in 0..steps {
            pipeline.simulate(&backend, &mut state, None).await.expect("step");
        }
        let poses = state.read_rigid_body_poses(&backend).await;
        let vels = state.read_rigid_body_velocities(&backend).await;
        let h = (1.0 / 60.0) / substeps;
        let m_sub = steps as f64 * substeps;
        let mut worst_x = 0.0f64;
        let mut worst_w = 0.0f64;
        for env in 0..envs {
            let f = 0.5 * (1.0 + env as f64);
            let want = f / 2.0 * h * h * m_sub * (m_sub + 1.0) / 2.0;
            let x = poses[state.rigid_body_gpu_index(env, boxes[env]).unwrap() as usize].translation.x as f64;
            worst_x = worst_x.max(((x - want) / want).abs());
            // A ball's inertia 2/5 m r^2 = 0.4; w = tau t / I.
            let w_want = 0.1 * (steps as f64 / 60.0) / (0.4 * 4.0 * 0.25);
            let w = vels[state.rigid_body_gpu_index(env, balls[env]).unwrap() as usize].angular.y as f64;
            worst_w = worst_w.max(((w - w_want) / w_want).abs());
        }
        println!("{envs} environments, {steps} steps at {substeps} substeps, no gravity:");
        println!("  each box at x = F/m h^2 M(M+1)/2 for its own F (0.5 to 32 N, 2 kg): the worst {worst_x:.2e} off");
        println!("  each ball at w = tau t / I (0.1 N m, 0.4 kg m^2): the worst {worst_w:.2e} off");
        let ok = worst_x < 1e-4 && worst_w < 1e-4;
        println!("  {}", if ok { "ok (within 1e-4)" } else { "FAILED" });
        if !ok {
            std::process::exit(1);
        }
    });
}
