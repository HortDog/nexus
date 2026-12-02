//! The aero fork's Phase 0 checks: what the code alone could not settle, run on a backend.
//!
//! 1. Is `MultibodyLinkStatic::rb_id` a global (batch-interleaved) body slot or a per-batch one?
//! 2. Is a link's workspace `rb_vels` its centre of mass's velocity (as a free body's `vels` is)?
//! 3. Is the free-body `vels` slot of a multibody link kept up to date?
//! 4. Fact 10: a collider-less dynamic body, and a collider-less multibody link, placed after
//!    every body with a collider: are they simulated?
//! 5. Must every environment be the same template (body count and order)?
//!
//! ```text
//! cargo run --release -p nexus3d --example aero_phase0_checks --features rbd,mpm[,cpu]
//! ```

use khal::backend::{Backend, GpuBackend};
use nexus3d::prelude::{NexusPipeline, NexusState, RbdCoupling};
use nexus3d::rapier::prelude::*;
use nexus3d::rbd::shaders::dynamics::{ls_soa_to_structs, MultibodyLinkStatic, MultibodyLinkWorkspace};

const DT: f32 = 1.0 / 60.0;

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
        println!("backend: webgpu on {} ({:?})", info.name, info.device_type);
        assert!(info.device_type != wgpu::DeviceType::Cpu, "a CPU adapter: not a GPU result");
        let limits = adapter.limits();
        drop(adapter);
        GpuBackend::WebGpu(
            khal::backend::WebGpu::new(wgpu::Features::default(), limits)
                .await
                .expect("WebGPU device"),
        )
    }
}

/// A fixed anchor and one hanging link on a revolute joint about Z, its collider set off from its
/// origin so that its centre of mass is not its origin. Returns (anchor, link).
fn pendulum(state: &mut NexusState, env: usize, x: f32) -> (RigidBodyHandle, RigidBodyHandle) {
    let anchor = state.insert_rigid_body_in(
        env,
        RigidBodyBuilder::fixed().translation(Vec3::new(x, 10.0, 0.0)).build(),
        ColliderBuilder::cuboid(0.05, 0.05, 0.05).build(),
        RbdCoupling::None,
    );
    let link = state.insert_rigid_body_in(
        env,
        RigidBodyBuilder::dynamic().translation(Vec3::new(x + 0.5, 10.0, 0.0)).build(),
        ColliderBuilder::cuboid(0.2, 0.05, 0.05)
            .translation(Vec3::new(0.3, 0.0, 0.0))
            .build(),
        RbdCoupling::None,
    );
    let joint = RevoluteJointBuilder::new(Vec3::Z)
        .local_anchor1(Vec3::ZERO)
        .local_anchor2(Vec3::new(-0.5, 0.0, 0.0));
    state
        .insert_multibody_joint_in(env, anchor, link, joint)
        .expect("a multibody joint");
    (anchor, link)
}

async fn finalize(backend: &GpuBackend, state: &mut NexusState) -> Result<(), String> {
    state.finalize(backend).await.map_err(|e| format!("{e:?}"))
}

async fn step(backend: &GpuBackend, state: &mut NexusState, pipeline: &mut NexusPipeline) {
    pipeline.simulate(backend, state, None).await.expect("step");
}

async fn links_static(backend: &GpuBackend, state: &NexusState) -> (Vec<MultibodyLinkStatic>, u32) {
    let mbs = state.rbd.as_ref().expect("rbd").multibodies();
    let mut raw = vec![nexus3d::rbd::glamx::UVec4::ZERO; mbs.links_static().len() as usize];
    backend
        .slow_read_buffer(mbs.links_static().buffer(), &mut raw)
        .await
        .expect("read links_static");
    (ls_soa_to_structs(&raw, mbs.num_batches()), mbs.num_batches())
}

/// Check 1: every link's `rb_id` in a two-environment scene, beside the body's GPU slot.
async fn check_rb_id(backend: &GpuBackend) {
    println!("\n1. rb_id: two environments, a pendulum in each");
    let mut state = NexusState::default();
    state.add_environment();
    let handles = [pendulum(&mut state, 0, 0.0), pendulum(&mut state, 1, 0.0)];
    finalize(backend, &mut state).await.expect("finalize");
    let (statics, nb) = links_static(backend, &state).await;
    let lpb = statics.len() as u32 / nb;
    println!("   {nb} batches, {lpb} link slots a batch (decoded link-major: link * nb + batch)");
    let mut global = true;
    let mut local = true;
    for env in 0..2u32 {
        for link in 0..lpb {
            let s = statics[(link * nb + env) as usize];
            let (anchor, body) = handles[env as usize];
            let expect = state
                .rigid_body_gpu_index(env as usize, if link == 0 { anchor } else { body })
                .expect("index");
            println!(
                "   env {env} link {link}: rb_id {} (parent {}), the body's GPU slot {expect}",
                s.rb_id, s.parent_link_id as i64
            );
            global &= s.rb_id == expect;
            local &= s.rb_id * nb + env == expect;
        }
    }
    let verdict = match (global, local) {
        (true, _) => "the global, batch-interleaved slot",
        (false, true) => "the per-environment slot: the global one is rb_id * num_batches + env",
        _ => "neither the global slot nor the per-environment one",
    };
    println!("   => rb_id is {verdict}");
}

/// Checks 2 and 3: a swinging pendulum, its link's workspace velocity and its free-body velocity
/// slot against finite differences of its centre of mass and of its origin.
async fn check_velocities(backend: &GpuBackend) {
    println!("\n2, 3. a link's velocities: a pendulum swinging under gravity, its centre of mass 0.3 m off its origin");
    let mut state = NexusState::default();
    let (_, link) = pendulum(&mut state, 0, 0.0);
    finalize(backend, &mut state).await.expect("finalize");
    let mut pipeline = NexusPipeline::default();
    let slot = state.rigid_body_gpu_index(0, link).expect("index") as usize;
    let (statics, nb) = links_static(backend, &state).await;
    // The link's static record (link 1 of batch 0) and its local centre of mass.
    let local_com: Vec3 = statics[nb as usize].local_mprops.com.into();
    println!("   local centre of mass from links_static: {local_com:?}");

    let mut prev: Option<(Vec3, Vec3)> = None;
    let mut rows = Vec::new();
    for k in 1..=12 {
        step(backend, &mut state, &mut pipeline).await;
        let ws: Vec<MultibodyLinkWorkspace> = state.read_multibody_links(backend).await;
        let w = ws[1]; // environment-major: env 0, link 1
        let pose = state.read_rigid_body_poses(backend).await[slot];
        let free_vel = state.read_rigid_body_velocities(backend).await[slot];
        let origin = pose.translation;
        let com = pose.transform_point(local_com);
        let ws_origin = w.local_to_world.translation;
        if let Some((po, pc)) = prev {
            rows.push((
                k,
                (com - pc) / DT,
                (origin - po) / DT,
                Vec3::from(w.rb_vels.linear),
                Vec3::from(free_vel.linear),
                (ws_origin - origin).length(),
                w.rb_vels.angular.z,
                free_vel.angular.z,
            ));
        }
        prev = Some((origin, com));
    }
    println!("   | step | d(com)/dt | d(origin)/dt | workspace rb_vels.linear | free-body vels.linear | ws pose - body pose (m) | ws angvel z | free angvel z | |v| / |w| (m) |");
    println!("   |---|---|---|---|---|---|---|---|---|");
    let f = |v: Vec3| format!("({:.4}, {:.4})", v.x, v.y);
    for (k, dcom, dorg, wsv, fv, dpose, wa, fa) in &rows {
        println!(
            "   | {k} | {} | {} | {} | {} | {dpose:.2e} | {wa:.4} | {fa:.4} | {:.4} |",
            f(*dcom),
            f(*dorg),
            f(*wsv),
            f(*fv),
            wsv.length() / wa.abs()
        );
    }
    // Which finite difference does each velocity track, at the same step and one step later?
    let near = |a: Vec3, b: Vec3| (a - b).length();
    let mut err = [[0.0f32; 4]; 2]; // [ws, free] x [com same, com next, origin same, origin next]
    for i in 0..rows.len() - 1 {
        for (j, v) in [rows[i].3, rows[i].4].into_iter().enumerate() {
            err[j][0] = err[j][0].max(near(v, rows[i].1));
            err[j][1] = err[j][1].max(near(v, rows[i + 1].1));
            err[j][2] = err[j][2].max(near(v, rows[i].2));
            err[j][3] = err[j][3].max(near(v, rows[i + 1].2));
        }
    }
    for (j, name) in ["workspace rb_vels", "free-body vels"].iter().enumerate() {
        println!(
            "   {name}: the largest gap (m/s) to d(com)/dt over the step ending at its read {:.2e}, over the next step {:.2e}; to d(origin)/dt {:.2e}, {:.2e}",
            err[j][0], err[j][1], err[j][2], err[j][3]
        );
    }
}

/// Is a link's pose that of its joint coordinate now, or of the one before the last substep?
/// A pendulum with its joint damping zeroed: the link's angle from its pose against the joint's
/// coordinate read at the same time and the step before. And a free ball's `vels` beside it, the
/// control for check 3: it should be -g t.
async fn check_pose_age(backend: &GpuBackend) {
    println!("\n3b. a link's pose against its own joint coordinate (joint damping zeroed), and a free ball's vels slot");
    let mut state = NexusState::default();
    let (_, link) = pendulum(&mut state, 0, 0.0);
    let ball = state.insert_rigid_body_in(
        0,
        RigidBodyBuilder::dynamic().translation(Vec3::new(5.0, 10.0, 0.0)).build(),
        ColliderBuilder::ball(0.1).build(),
        RbdCoupling::None,
    );
    {
        let world = state.rbd_world_mut(0);
        let l = world.multibody_joints.rigid_body_link(link).copied().expect("a link");
        world
            .multibody_joints
            .get_multibody_mut(l.multibody)
            .expect("the multibody")
            .damping_mut()
            .fill(0.0);
    }
    finalize(backend, &mut state).await.expect("finalize");
    let mut pipeline = NexusPipeline::default();
    let slot = state.rigid_body_gpu_index(0, link).expect("index") as usize;
    let ball_slot = state.rigid_body_gpu_index(0, ball).expect("index") as usize;
    let mut prev_q = 0.0f32;
    let (mut now_gap, mut prev_gap) = (0.0f32, 0.0f32);
    println!("   | step | angle from the pose | joint coordinate now | the step before | ball vels.y | -g t |");
    println!("   |---|---|---|---|---|---|");
    for k in 1..=30 {
        step(backend, &mut state, &mut pipeline).await;
        // A revolute joint keeps its angle in `coords[3 + its free angular axis]`, in the joint's
        // own frame, where Rapier puts the hinge on X (`gpu_mb_integrate`): `coords[3]` here.
        let q = state.read_multibody_links(backend).await[1].coords[3];
        let r = state.read_rigid_body_poses(backend).await[slot].rotation;
        let angle = 2.0 * r.z.atan2(r.w);
        let vy = state.read_rigid_body_velocities(backend).await[ball_slot].linear.y;
        if k > 1 {
            now_gap = now_gap.max((angle - q).abs());
            prev_gap = prev_gap.max((angle - prev_q).abs());
        }
        if k <= 4 || k % 10 == 0 {
            println!("   | {k} | {angle:.6} | {q:.6} | {prev_q:.6} | {vy:.4} | {:.4} |", -9.81 * DT * k as f32);
        }
        prev_q = q;
    }
    println!("   the largest gap (rad), the pose's angle to the coordinate read with it {now_gap:.2e}, to the one the step before {prev_gap:.2e}");
}

/// Check 4: collider-less bodies after every collider-owning body.
async fn check_colliderless(backend: &GpuBackend) {
    println!("\n4. fact 10: collider-less bodies placed after the bodies with colliders");
    let mut state = NexusState::default();
    for i in 0..3 {
        state.insert_rigid_body_in(
            0,
            RigidBodyBuilder::dynamic()
                .translation(Vec3::new(i as f32 * 2.0, 10.0, 0.0))
                .build(),
            ColliderBuilder::ball(0.2).build(),
            RbdCoupling::None,
        );
    }
    let (_, link_with) = pendulum(&mut state, 0, 20.0);
    // A free dynamic body with no collider (mass given directly).
    let free = state.rbd_world_mut(0).insert_body(
        RigidBodyBuilder::dynamic()
            .translation(Vec3::new(10.0, 10.0, 0.0))
            .additional_mass(1.0),
    );
    // A collider-less multibody link hanging from the pendulum's link.
    let bare = state.rbd_world_mut(0).insert_body(
        RigidBodyBuilder::dynamic()
            .translation(Vec3::new(21.3, 10.0, 0.0))
            .additional_mass_properties(MassProperties::new(Vec3::ZERO, 1.0, Vec3::splat(0.01))),
    );
    state
        .rbd_world_mut(0)
        .insert_multibody_joint(
            link_with,
            bare,
            RevoluteJointBuilder::new(Vec3::Z)
                .local_anchor1(Vec3::new(0.5, 0.0, 0.0))
                .local_anchor2(Vec3::new(-0.3, 0.0, 0.0)),
        )
        .expect("a multibody joint");
    finalize(backend, &mut state).await.expect("finalize");
    let rbd = state.rbd.as_ref().expect("rbd");
    println!(
        "   colliders a batch: {}; bodies counted: {}",
        state.rbd_world(0).colliders.len(),
        state.counts().rigid_bodies
    );
    let free_slot = state.rigid_body_gpu_index(0, free);
    let bare_slot = state.rigid_body_gpu_index(0, bare);
    let _ = rbd;
    println!("   free collider-less body: GPU slot {free_slot:?}; collider-less link: GPU slot {bare_slot:?}");
    let mut pipeline = NexusPipeline::default();
    let before = state.read_rigid_body_poses(backend).await;
    for _ in 0..60 {
        step(backend, &mut state, &mut pipeline).await;
    }
    let after = state.read_rigid_body_poses(backend).await;
    for (name, slot) in [("free collider-less body", free_slot), ("collider-less link", bare_slot)] {
        match slot {
            Some(s) => {
                let (a, b) = (before[s as usize].translation, after[s as usize].translation);
                println!("   {name}: from {a:?} to {b:?} after 60 steps (free fall: y down 4.98 m)");
            }
            None => println!("   {name}: no GPU slot, so not simulated at all"),
        }
    }
}

/// Check 5: two environments built from different worlds.
async fn check_templates(backend: &GpuBackend) {
    println!("\n5. environments of different templates: env 0 one ball, env 1 two balls and a box");
    let mut state = NexusState::default();
    state.add_environment();
    let a = state.insert_rigid_body_in(
        0,
        RigidBodyBuilder::dynamic().translation(Vec3::new(0.0, 10.0, 0.0)).build(),
        ColliderBuilder::ball(0.2).build(),
        RbdCoupling::None,
    );
    let mut env1 = Vec::new();
    for (i, y) in [20.0f32, 30.0, 40.0].iter().enumerate() {
        let c = if i == 2 {
            ColliderBuilder::cuboid(0.2, 0.2, 0.2).build()
        } else {
            ColliderBuilder::ball(0.2).build()
        };
        env1.push(state.insert_rigid_body_in(
            1,
            RigidBodyBuilder::dynamic().translation(Vec3::new(5.0, *y, 0.0)).build(),
            c,
            RbdCoupling::None,
        ));
    }
    let hook = std::panic::take_hook();
    std::panic::set_hook(Box::new(|_| {}));
    let result = std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
        pollster::block_on(finalize(backend, &mut state))
    }))
    .map_err(|e| {
        e.downcast_ref::<String>()
            .cloned()
            .or_else(|| e.downcast_ref::<&str>().map(|s| s.to_string()))
            .unwrap_or_else(|| "a panic".into())
    });
    std::panic::set_hook(hook);
    match result {
        Err(e) => {
            println!("   finalize panicked: {e}");
            return;
        }
        Ok(Err(e)) => {
            println!("   finalize refused it: {e}");
            return;
        }
        Ok(Ok(())) => println!("   finalize accepted it"),
    }
    let mut pipeline = NexusPipeline::default();
    for _ in 0..30 {
        step(backend, &mut state, &mut pipeline).await;
    }
    let poses = state.read_rigid_body_poses(backend).await;
    let fall = 9.81 * DT * DT * 30.0 * 31.0 / 2.0;
    let show = |env: usize, h: RigidBodyHandle, y0: f32| match state.rigid_body_gpu_index(env, h) {
        Some(s) if (s as usize) < poses.len() => println!(
            "   env {env} body from y {y0}: slot {s}, now y {:.3} (falling freely: {:.3})",
            poses[s as usize].translation.y,
            y0 - fall
        ),
        other => println!("   env {env} body from y {y0}: slot {other:?}, not readable"),
    };
    show(0, a, 10.0);
    for (h, y) in env1.iter().zip([20.0, 30.0, 40.0]) {
        show(1, *h, y);
    }
}

/// Check 5b: the same collider count in each environment, in a different order and with
/// different shapes and heights: is each body stepped as its own?
async fn check_order(backend: &GpuBackend) {
    println!("\n5b. the same count, another order: env 0 a ball at 10 m then a box at 20 m, env 1 a box at 30 m then a ball at 40 m");
    let mut state = NexusState::default();
    state.add_environment();
    let mut bodies = Vec::new();
    for (env, first_ball, y0, y1) in [(0usize, true, 10.0f32, 20.0f32), (1, false, 30.0, 40.0)] {
        for (i, y) in [y0, y1].into_iter().enumerate() {
            let ball = (i == 0) == first_ball;
            let c = if ball {
                ColliderBuilder::ball(0.2).build()
            } else {
                ColliderBuilder::cuboid(0.2, 0.2, 0.2).build()
            };
            let h = state.insert_rigid_body_in(
                env,
                RigidBodyBuilder::dynamic()
                    .translation(Vec3::new(5.0 * env as f32 + i as f32, y, 0.0))
                    .build(),
                c,
                RbdCoupling::None,
            );
            bodies.push((env, h, y, if ball { "ball" } else { "box" }));
        }
    }
    finalize(backend, &mut state).await.expect("finalize");
    let mut pipeline = NexusPipeline::default();
    for _ in 0..30 {
        step(backend, &mut state, &mut pipeline).await;
    }
    let poses = state.read_rigid_body_poses(backend).await;
    // Semi-implicit Euler at the environment's substeps (Nexus's default is 4).
    let m = state.rbd_sim_params(0).expect("params").num_solver_iterations as f32;
    let h = DT / m;
    let fall = 9.81 * h * h * (30.0 * m) * (30.0 * m + 1.0) / 2.0;
    let mut worst = 0.0f32;
    for (env, h, y0, kind) in bodies {
        let s = state.rigid_body_gpu_index(env, h).expect("index") as usize;
        let p = poses[s].translation;
        worst = worst.max((p.y - (y0 - fall)).abs());
        println!("   env {env} {kind} from y {y0}: slot {s}, now ({:.3}, {:.3}), falling freely y {:.3}", p.x, p.y, y0 - fall);
    }
    println!("   => the largest gap to falling freely: {worst:.2e} m");
}

fn main() {
    pollster::block_on(async {
        let backend = backend().await;
        check_rb_id(&backend).await;
        check_velocities(&backend).await;
        check_pose_age(&backend).await;
        check_colliderless(&backend).await;
        check_templates(&backend).await;
        check_order(&backend).await;
    });
}
