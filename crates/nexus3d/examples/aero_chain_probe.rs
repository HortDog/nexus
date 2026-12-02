//! Where does a free-root multibody chain with no contacts go wrong (fork Phase 0)?
//!
//! One environment: a root and `links` children on revolute joints about Z, laid along X, falling
//! under gravity with nothing to touch. In free fall nothing should bend: every body falls as
//! y0 - g t^2 / 2. The root's height is read every step from Nexus and from Rapier on the CPU,
//! and the first step where they part by more than 1 cm is printed, for every chain length, for
//! a free root and a fixed one, and with or without gravity.
//!
//! ```text
//! cargo run --release -p nexus3d --example aero_chain_probe --features rbd,mpm,cpu -- [--steps 150] [--substeps 1]
//! ```

use khal::backend::GpuBackend;
use nexus3d::prelude::{NexusPipeline, NexusState, RbdCoupling};
use nexus3d::rapier::prelude::*;

#[derive(Clone, Copy, Debug)]
struct Case {
    links: usize,
    fixed_root: bool,
    gravity: bool,
    /// The children's spin about Z at the start (rad/s), so that without gravity something moves.
    spin: f32,
}

fn bodies(case: Case) -> Vec<(RigidBody, Collider, Vec3, Vec3)> {
    // (body, collider, anchor on the parent, anchor on the child)
    let mut out = Vec::new();
    let root = if case.fixed_root {
        RigidBodyBuilder::fixed()
    } else {
        RigidBodyBuilder::dynamic()
    }
    .translation(Vec3::new(0.0, 10.0, 0.0))
    .build();
    out.push((
        root,
        ColliderBuilder::cuboid(root_half(), 0.1, 0.1).build(),
        Vec3::ZERO,
        Vec3::ZERO,
    ));
    for link in 1..=case.links {
        out.push((
            RigidBodyBuilder::dynamic()
                .translation(Vec3::new(link as f32 * 0.6, 10.0, 0.0))
                .angvel(Vec3::new(0.0, 0.0, case.spin))
                .build(),
            ColliderBuilder::cuboid(0.25, 0.05, 0.1).build(),
            Vec3::new(0.3, 0.0, 0.0),
            Vec3::new(-0.3, 0.0, 0.0),
        ));
    }
    out
}

/// The root's half-length along X: 0.5 overlaps the first link (it starts at 0.35), as
/// `aero_baseline`'s scene B did; `--root-half 25` (hundredths) is clear of it.
fn root_half() -> f32 {
    arg("--root-half", 25) as f32 / 100.0
}

/// Whether the two bodies of a joint may touch (Rapier's default, true); `--joint-contacts 0`
/// turns it off on every joint.
fn joint_contacts() -> bool {
    arg("--joint-contacts", 1) != 0
}

/// `--self-contacts 0` turns off contacts among all of a multibody's links (Rapier's
/// `Multibody::set_self_contacts_enabled`, which Nexus copies), on the multibody holding `body`.
fn self_contacts(world: &mut PhysicsWorld, body: RigidBodyHandle) {
    if arg("--self-contacts", 1) == 0 {
        let link = world.multibody_joints.rigid_body_link(body).copied().expect("a link");
        world
            .multibody_joints
            .get_multibody_mut(link.multibody)
            .expect("the multibody")
            .set_self_contacts_enabled(false);
    }
}

fn gravity(case: Case) -> Vec3 {
    if case.gravity {
        Vec3::new(0.0, -9.81, 0.0)
    } else {
        Vec3::ZERO
    }
}

/// The last link's pose every step, by Rapier on the CPU.
fn rapier(case: Case, substeps: u32, steps: u32) -> Vec<Vec3> {
    let mut world = PhysicsWorld::default();
    world.gravity = gravity(case);
    world.integration_parameters.num_solver_iterations = substeps as usize;
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let (h, _) = world.insert(b, c);
        if i > 0 {
            let joint = RevoluteJointBuilder::new(Vec3::Z)
                .local_anchor1(a1)
                .local_anchor2(a2)
                .contacts_enabled(joint_contacts());
            world
                .insert_multibody_joint(handles[i - 1], h, joint)
                .expect("a multibody joint");
        }
        handles.push(h);
    }
    let last = *handles.last().unwrap();
    self_contacts(&mut world, last);
    (0..steps)
        .map(|_| {
            world.step();
            world.bodies[last].translation()
        })
        .collect()
}

async fn nexus(backend: &GpuBackend, case: Case, substeps: u32, steps: u32) -> Vec<Vec3> {
    let mut state = NexusState::default();
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let h = state.insert_rigid_body_in(0, b, c, RbdCoupling::None);
        if i > 0 {
            let joint = RevoluteJointBuilder::new(Vec3::Z)
                .local_anchor1(a1)
                .local_anchor2(a2)
                .contacts_enabled(joint_contacts());
            state
                .insert_multibody_joint_in(0, handles[i - 1], h, joint)
                .expect("a multibody joint");
        }
        handles.push(h);
    }
    self_contacts(state.rbd_world_mut(0), *handles.last().unwrap());
    let mut params = state.rbd_sim_params(0).expect("params");
    params.num_solver_iterations = substeps;
    state.set_rbd_sim_params(0, params);
    let mut pipeline = NexusPipeline::default();
    state.finalize(backend).await.expect("finalize");
    let g = gravity(case);
    state.set_rbd_gravity(backend, [g.x, g.y, g.z]);
    let last = state
        .rigid_body_gpu_index(0, *handles.last().unwrap())
        .expect("index") as usize;
    let mut out = Vec::new();
    for _ in 0..steps {
        pipeline
            .simulate(backend, &mut state, None)
            .await
            .expect("step");
        out.push(state.read_rigid_body_poses(backend).await[last].translation);
    }
    out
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
    let steps = arg("--steps", 150);
    let substeps = arg("--substeps", 1);
    pollster::block_on(async {
        let backend = GpuBackend::Cpu;
        println!("{steps} steps at {substeps} substeps, the root {} m long, contacts across a joint {};", 2.0 * root_half(), joint_contacts());
        println!(" the last link's place, Nexus against Rapier");
        println!("| root | gravity | spin | links | first step 1 cm apart | there: Nexus | Rapier | at the end: Nexus | Rapier |");
        println!("|---|---|---|---|---|---|---|---|---|");
        for (fixed_root, grav, spin) in [
            (false, true, 0.0),
            (false, false, 1.0),
            (true, true, 0.0),
            (true, false, 1.0),
        ] {
            for links in 1..=5 {
                let case = Case {
                    links,
                    fixed_root,
                    gravity: grav,
                    spin,
                };
                let r = rapier(case, substeps, steps);
                let n = nexus(&backend, case, substeps, steps).await;
                let first = n
                    .iter()
                    .zip(&r)
                    .position(|(a, b)| !(a.distance(*b) < 0.01));
                let fmt = |v: Vec3| format!("({:.3}, {:.3}, {:.3})", v.x, v.y, v.z);
                let (at, ni, ri) = match first {
                    Some(i) => ((i + 1).to_string(), fmt(n[i]), fmt(r[i])),
                    None => ("none".into(), String::new(), String::new()),
                };
                println!(
                    "| {} | {} | {spin} | {links} | {at} | {ni} | {ri} | {} | {} |",
                    if fixed_root { "fixed" } else { "free" },
                    grav,
                    fmt(*n.last().unwrap()),
                    fmt(*r.last().unwrap()),
                );
            }
        }
    });
}
