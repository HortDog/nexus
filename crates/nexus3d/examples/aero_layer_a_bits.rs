//! The bit reference for the aero fork's Layer A (NEXUS_FORK.md, Phase 1: "with no forces set, the
//! step stays bit-identical to upstream"): stacks of boxes on a ground in 8 environments, each its
//! own height, deterministic, on the CPU backend, 300 steps; every pose's bits hashed. Run it before
//! a change to the step and after: the same hash, or the change moved something with no force set.
//!
//! ```text
//! cargo run --release -p nexus3d --example aero_layer_a_bits --features rbd,mpm,cpu
//! ```

use khal::backend::GpuBackend;
use nexus3d::prelude::{NexusPipeline, NexusState, RbdCoupling};
use nexus3d::rapier::prelude::*;

fn main() {
    pollster::block_on(async {
        let backend = GpuBackend::Cpu;
        let mut state = NexusState::default();
        for env in 0..8 {
            if env > 0 {
                state.add_environment();
            }
            state.insert_rigid_body_in(env, RigidBodyBuilder::fixed().build(), ColliderBuilder::cuboid(10.0, 0.5, 10.0).build(), RbdCoupling::None);
            for k in 0..6 {
                state.insert_rigid_body_in(
                    env,
                    RigidBodyBuilder::dynamic()
                        .translation(Vec3::new(0.01 * k as f32, 1.0 + 0.55 * k as f32 + 0.1 * env as f32, 0.0))
                        .angvel(Vec3::new(0.0, 0.3 * env as f32, 0.0))
                        .build(),
                    ColliderBuilder::cuboid(0.4, 0.25, 0.4).build(),
                    RbdCoupling::None,
                );
            }
        }
        state.finalize(&backend).await.expect("finalize");
        state.set_deterministic(&backend, true);
        let mut pipeline = NexusPipeline::default();
        for _ in 0..300 {
            pipeline.simulate(&backend, &mut state, None).await.expect("step");
        }
        let poses = state.read_rigid_body_poses(&backend).await;
        let mut h: u64 = 0xcbf2_9ce4_8422_2325;
        for p in &poses {
            let r = p.rotation;
            for x in [p.translation.x, p.translation.y, p.translation.z, r.x, r.y, r.z, r.w] {
                for b in x.to_bits().to_le_bytes() {
                    h ^= b as u64;
                    h = h.wrapping_mul(0x0000_0100_0000_01b3);
                }
            }
        }
        let top = poses.iter().map(|p| p.translation.y).fold(f32::MIN, f32::max);
        println!("{} poses after 300 steps; the highest box at y = {top:.4}; hash {h:016x}", poses.len());
    });
}
