//! Where does a multibody chain with no contacts part from Rapier (fork Phase 0)?
//!
//! One environment on the CPU backend: a root and `links` children on revolute joints about Z,
//! laid along X, with nothing to touch. The root and the last link are read every step from Nexus
//! and from Rapier, for 1 to 5 links, a free root and a fixed one, under gravity, and with the
//! joints driven by velocity motors and no gravity (a free root whose chain bends: what a control
//! surface is). The first step where the last link is 1 cm apart is printed, then for a few cases
//! the largest gap with Nexus's step i set beside Rapier's step i and beside its step i - 1: a
//! pose read back one step stale matches the second, whatever the motion.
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
    /// Every joint's motor target velocity (rad/s; 0: no motor).
    motor: f32,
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
        ColliderBuilder::cuboid(root_half(), 0.1, 0.1).density(density()).build(),
        Vec3::ZERO,
        Vec3::ZERO,
    ));
    for link in 1..=case.links {
        out.push((
            RigidBodyBuilder::dynamic()
                .translation(Vec3::new(link as f32 * 0.6, 10.0, 0.0))
                .build(),
            ColliderBuilder::cuboid(0.25, 0.05, 0.1).density(density()).build(),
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
///
/// `--damping 0` also zeroes the multibody's joint damping: Rapier gives every free angular DOF of
/// a multibody 0.1 by default (`MultibodyJoint::default_damping`, the free root's three included),
/// and Nexus copies it; with bodies of a few grams it is most of what happens.
fn self_contacts(world: &mut PhysicsWorld, body: RigidBodyHandle) {
    let link = world.multibody_joints.rigid_body_link(body).copied().expect("a link");
    let mb = world
        .multibody_joints
        .get_multibody_mut(link.multibody)
        .expect("the multibody");
    if arg("--self-contacts", 1) == 0 {
        mb.set_self_contacts_enabled(false);
    }
    if arg("--damping", 1) == 0 {
        mb.damping_mut().fill(0.0);
    }
}

/// `--density` (kg/m^3; default 1, Rapier's): 1000 makes the root 20 kg and a link 10 kg.
fn density() -> f32 {
    arg("--density", 1) as f32
}

/// The motors' factor (Rapier's `motor_velocity` damping): `--motor-factor 100` (default 100).
fn motor_factor() -> f32 {
    arg("--motor-factor", 100) as f32
}

/// A joint of the chain. A motor only when one is asked for: `motor_velocity(0, 0)` still turns
/// the motor on, and it holds the joint still in both engines.
fn revolute(case: Case, a1: Vec3, a2: Vec3) -> RevoluteJointBuilder {
    let joint = RevoluteJointBuilder::new(Vec3::Z)
        .local_anchor1(a1)
        .local_anchor2(a2)
        .contacts_enabled(joint_contacts());
    if case.motor != 0.0 {
        joint.motor_velocity(case.motor, motor_factor())
    } else {
        joint
    }
}

fn gravity(case: Case) -> Vec3 {
    if case.gravity {
        Vec3::new(0.0, -9.81, 0.0)
    } else {
        Vec3::ZERO
    }
}

/// The root's and the last link's places every step, by Rapier on the CPU.
fn rapier(case: Case, substeps: u32, steps: u32) -> Vec<[Vec3; 2]> {
    let mut world = PhysicsWorld::default();
    world.gravity = gravity(case);
    world.integration_parameters.num_solver_iterations = substeps as usize;
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let (h, _) = world.insert(b, c);
        if i > 0 {
            let joint = revolute(case, a1, a2);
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
            [
                world.bodies[handles[0]].translation(),
                world.bodies[last].translation(),
            ]
        })
        .collect()
}

async fn nexus(backend: &GpuBackend, case: Case, substeps: u32, steps: u32) -> Vec<[Vec3; 2]> {
    let mut state = NexusState::default();
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let h = state.insert_rigid_body_in(0, b, c, RbdCoupling::None);
        if i > 0 {
            let joint = revolute(case, a1, a2);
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
    let root = state.rigid_body_gpu_index(0, handles[0]).expect("index") as usize;
    let mut out = Vec::new();
    for _ in 0..steps {
        pipeline
            .simulate(backend, &mut state, None)
            .await
            .expect("step");
        let poses = state.read_rigid_body_poses(backend).await;
        out.push([poses[root].translation, poses[last].translation]);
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

/// Every body's place after `steps`, by Rapier.
fn rapier_all(case: Case, substeps: u32, steps: u32) -> Vec<Vec3> {
    let mut world = PhysicsWorld::default();
    world.gravity = gravity(case);
    world.integration_parameters.num_solver_iterations = substeps as usize;
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let (h, _) = world.insert(b, c);
        if i > 0 {
            world
                .insert_multibody_joint(handles[i - 1], h, revolute(case, a1, a2))
                .expect("a multibody joint");
        }
        handles.push(h);
    }
    self_contacts(&mut world, *handles.last().unwrap());
    for _ in 0..steps {
        world.step();
    }
    handles.iter().map(|h| world.bodies[*h].translation()).collect()
}

/// Every body's place after `steps`, by Nexus.
async fn nexus_all(backend: &GpuBackend, case: Case, substeps: u32, steps: u32) -> Vec<Vec3> {
    let mut state = NexusState::default();
    let mut handles = Vec::new();
    for (i, (b, c, a1, a2)) in bodies(case).into_iter().enumerate() {
        let h = state.insert_rigid_body_in(0, b, c, RbdCoupling::None);
        if i > 0 {
            state
                .insert_multibody_joint_in(0, handles[i - 1], h, revolute(case, a1, a2))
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
    for _ in 0..steps {
        pipeline.simulate(backend, &mut state, None).await.expect("step");
    }
    let poses = state.read_rigid_body_poses(backend).await;
    handles
        .iter()
        .map(|h| poses[state.rigid_body_gpu_index(0, *h).expect("index") as usize].translation)
        .collect()
}

/// The largest distance between the two series of one body, Nexus's step i beside Rapier's
/// step i - shift.
fn gap(n: &[[Vec3; 2]], r: &[[Vec3; 2]], body: usize, shift: usize) -> f32 {
    (shift..n.len())
        .map(|i| n[i][body].distance(r[i - shift][body]))
        .fold(0.0, f32::max)
}

fn main() {
    let steps = arg("--steps", 150);
    let substeps = arg("--substeps", 1);
    pollster::block_on(async {
        let backend = GpuBackend::Cpu;
        println!(
            "{steps} steps at {substeps} substeps, the root {} m long, contacts across a joint {}, density {}, joint damping {};",
            2.0 * root_half(),
            joint_contacts(),
            density(),
            if arg("--damping", 1) == 0 { "0" } else { "Rapier's default" }
        );
        println!("the last link's place, Nexus against Rapier");
        println!("| root | gravity | motors | links | first step 1 cm apart | there: Nexus | Rapier | at the end: Nexus | Rapier |");
        println!("|---|---|---|---|---|---|---|---|---|");
        let fmt = |v: Vec3| format!("({:.3}, {:.3}, {:.3})", v.x, v.y, v.z);
        for (fixed_root, grav, motor) in [
            (false, true, 0.0),
            (false, false, 1.0),
            (true, true, 0.0),
            (true, false, 1.0),
        ] {
            for links in 1..=5 {
                let case = Case { links, fixed_root, gravity: grav, motor };
                let r = rapier(case, substeps, steps);
                let n = nexus(&backend, case, substeps, steps).await;
                let first = n.iter().zip(&r).position(|(a, b)| !(a[1].distance(b[1]) < 0.01));
                let (at, ni, ri) = match first {
                    Some(i) => ((i + 1).to_string(), fmt(n[i][1]), fmt(r[i][1])),
                    None => ("none".into(), String::new(), String::new()),
                };
                println!(
                    "| {} | {grav} | {motor} | {links} | {at} | {ni} | {ri} | {} | {} |",
                    if fixed_root { "fixed" } else { "free" },
                    fmt(n.last().unwrap()[1]),
                    fmt(r.last().unwrap()[1]),
                );
            }
        }
        // A free root, no gravity, the joints driven: nothing outside acts, so the centre of mass
        // must not move (masses from the colliders' volumes, one density).
        println!();
        println!("a free root, no gravity, motors on: the centre of mass at the end (it starts still)");
        println!("| links | at the start | Nexus | Rapier |");
        println!("|---|---|---|---|");
        for links in 1..=3 {
            let case = Case { links, fixed_root: false, gravity: false, motor: 1.0 };
            let r = rapier_all(case, substeps, steps);
            let n = nexus_all(&backend, case, substeps, steps).await;
            let masses: Vec<f32> = bodies(case).iter().map(|(_, c, _, _)| c.volume()).collect();
            let com = |ps: &[Vec3]| {
                ps.iter().zip(&masses).map(|(p, m)| *p * *m).sum::<Vec3>() / masses.iter().sum::<f32>()
            };
            let start: Vec<Vec3> = bodies(case).iter().map(|(b, _, _, _)| b.translation()).collect();
            println!("| {links} | {} | {} | {} |", fmt(com(&start)), fmt(com(&n)), fmt(com(&r)));
        }
        println!();
        println!("the largest gap over the run (m), Nexus's step i beside Rapier's step i and step i - 1");
        println!("| root | gravity | motors | links | root: i | root: i - 1 | last link: i | last link: i - 1 |");
        println!("|---|---|---|---|---|---|---|---|");
        for (fixed_root, grav, motor, links) in [
            (false, true, 0.0, 1),
            (true, true, 0.0, 1),
            (true, true, 0.0, 2),
            (false, false, 1.0, 2),
            (false, true, 1.0, 2),
        ] {
            let case = Case { links, fixed_root, gravity: grav, motor };
            let r = rapier(case, substeps, steps);
            let n = nexus(&backend, case, substeps, steps).await;
            println!(
                "| {} | {grav} | {motor} | {links} | {:.2e} | {:.2e} | {:.2e} | {:.2e} |",
                if fixed_root { "fixed" } else { "free" },
                gap(&n, &r, 0, 0),
                gap(&n, &r, 0, 1),
                gap(&n, &r, 1, 0),
                gap(&n, &r, 1, 1),
            );
        }
    });
}
