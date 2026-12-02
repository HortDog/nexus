//! The aero model on Rapier (NEXUS_FORK.md, Phase 6): the CPU twin of nexus's GPU aerodynamics.
//!
//! [`RapierAero`] applies `nexus_aero_model3d`'s forces, the functions the GPU kernels call, to a
//! Rapier world's bodies before each step: each thruster's lag a step on, then each body's
//! surfaces and thrusters summed about its centre of mass and added as a force and a torque (its
//! previous ones taken off first). Rapier's `linvel` is the centre of mass's velocity, as Nexus's
//! is. No GPU and no Nexus core.

use glamx::Vec3;
use nexus_aero_model3d::{AeroSurface, SurfaceOut, Thruster, lag, surface_forces, thruster_wrench};
use rapier3d::prelude::{RigidBodyHandle, RigidBodySet};

/// The surfaces and thrusters of a world, each on its body, and how many controls drive them.
#[derive(Clone, Debug, Default)]
pub struct AeroModel {
    pub surfaces: Vec<(RigidBodyHandle, AeroSurface)>,
    pub thrusters: Vec<(RigidBodyHandle, Thruster)>,
    pub controls: usize,
}

/// What the model did at the last [`RapierAero::apply`]: each surface's forces and their parts,
/// each thruster's thrust (N).
#[derive(Clone, Debug, Default)]
pub struct AeroDebug {
    pub surfaces: Vec<SurfaceOut>,
    pub thrusts: Vec<f32>,
}

/// The model on a Rapier world.
#[derive(Clone, Debug)]
pub struct RapierAero {
    pub model: AeroModel,
    controls: Vec<f32>,
    wind: Vec3,
    rho: f32,
    /// Each thruster's command a lag behind, 0 to 1.
    lagged: Vec<f32>,
    /// The forces and torques this added to each body last, to take off before adding anew
    /// (a body's other forces are not this crate's to reset).
    added: Vec<(RigidBodyHandle, Vec3, Vec3)>,
    debug: AeroDebug,
}

/// Air at sea level in the International Standard Atmosphere (kg/m^3).
pub const RHO_SEA_LEVEL: f32 = 1.225;

impl RapierAero {
    pub fn new(model: AeroModel) -> RapierAero {
        let n = model.thrusters.len();
        RapierAero {
            controls: vec![0.0; model.controls],
            wind: Vec3::ZERO,
            rho: RHO_SEA_LEVEL,
            lagged: vec![0.0; n],
            added: Vec::new(),
            debug: AeroDebug::default(),
            model,
        }
    }

    /// The controls, in the model's order (the GPU's control row).
    pub fn set_controls(&mut self, controls: &[f32]) {
        let n = self.controls.len().min(controls.len());
        self.controls[..n].copy_from_slice(&controls[..n]);
    }

    pub fn controls(&self) -> &[f32] {
        &self.controls
    }

    /// The wind, the way it blows to (m/s, the world's axes).
    pub fn set_wind(&mut self, wind: Vec3) {
        self.wind = wind;
    }

    pub fn set_density(&mut self, rho: f32) {
        self.rho = rho;
    }

    /// Each thruster's lag put at its command now: no spin-up from rest (a vehicle that starts
    /// hovering, or an episode's reset).
    pub fn settle(&mut self) {
        for (i, (_, t)) in self.model.thrusters.iter().enumerate() {
            self.lagged[i] = self.command(t);
        }
    }

    fn command(&self, t: &Thruster) -> f32 {
        self.controls.get(t.control as usize).copied().unwrap_or(0.0).clamp(0.0, 1.0)
    }

    /// The model's forces onto the bodies for a step of `dt`: call before each step.
    pub fn apply(&mut self, bodies: &mut RigidBodySet, dt: f32) {
        for (h, f, t) in self.added.drain(..) {
            if let Some(b) = bodies.get_mut(h) {
                b.add_force(-f, false);
                b.add_torque(-t, false);
            }
        }
        let mut sums: Vec<(RigidBodyHandle, Vec3, Vec3)> = Vec::new();
        let mut add = |sums: &mut Vec<(RigidBodyHandle, Vec3, Vec3)>, h: RigidBodyHandle, f: Vec3, t: Vec3| {
            match sums.iter_mut().find(|s| s.0 == h) {
                Some(s) => {
                    s.1 += f;
                    s.2 += t;
                }
                None => sums.push((h, f, t)),
            }
        };
        self.debug.thrusts.clear();
        for (i, (h, t)) in self.model.thrusters.iter().enumerate() {
            let command = self.command(t);
            self.lagged[i] = lag(self.lagged[i], command, dt, t.lag);
            let thrust = t.max_thrust * self.lagged[i];
            self.debug.thrusts.push(thrust);
            if let Some(b) = bodies.get(*h) {
                let p = b.position();
                let (f, tq) = thruster_wrench(p.rotation, p.translation, b.center_of_mass(), thrust, t);
                add(&mut sums, *h, f, tq);
            }
        }
        self.debug.surfaces.clear();
        for (h, s) in &self.model.surfaces {
            let Some(b) = bodies.get(*h) else {
                self.debug.surfaces.push(SurfaceOut::default());
                continue;
            };
            let p = b.position();
            let control = if s.control >= 0 { self.controls.get(s.control as usize).copied().unwrap_or(0.0) } else { 0.0 };
            let out = surface_forces(p.rotation, p.translation, b.center_of_mass(), b.linvel(), b.angvel(), self.wind, self.rho, control, s);
            self.debug.surfaces.push(out);
            add(&mut sums, *h, out.force, out.torque);
        }
        for (h, f, t) in sums {
            if let Some(b) = bodies.get_mut(h) {
                b.add_force(f, true);
                b.add_torque(t, true);
                self.added.push((h, f, t));
            }
        }
    }

    pub fn debug(&self) -> &AeroDebug {
        &self.debug
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use glamx::Quat;
    use rapier3d::prelude::*;

    /// The force the twin puts on a body is the model's for that body's state, to the bit, and is
    /// taken off again before the next.
    #[test]
    fn the_twin_applies_the_model_s_force() {
        let mut world = PhysicsWorld::default();
        let (h, _) = world.insert(
            RigidBodyBuilder::dynamic().translation(Vec3::new(1.0, 2.0, 3.0)).linvel(Vec3::new(15.0, 0.0, -1.0)).build(),
            ColliderBuilder::cuboid(0.1, 0.01, 0.5).build(),
        );
        let surface = AeroSurface {
            rotation: Quat::IDENTITY,
            position: Vec3::new(0.05, 0.0, 0.0),
            area: 0.2,
            chord: 0.2,
            cl0: 0.3,
            cl_alpha: 5.24,
            cd0: 0.012,
            k: 0.0374,
            cm0: -0.05,
            alpha0: 0.2,
            blend: 50.0,
            control: 0,
            control_tau: 0.1,
            _pad: [0; 2],
        };
        let mut aero = RapierAero::new(AeroModel { surfaces: vec![(h, surface)], thrusters: vec![], controls: 1 });
        aero.set_controls(&[0.5]);
        aero.apply(&mut world.bodies, 1.0 / 60.0);
        let b = &world.bodies[h];
        let p = b.position();
        let want = surface_forces(p.rotation, p.translation, b.center_of_mass(), b.linvel(), b.angvel(), Vec3::ZERO, RHO_SEA_LEVEL, 0.5, &surface);
        assert_eq!(b.user_force(), want.force);
        assert_eq!(b.user_torque(), want.torque);
        // A second apply replaces the first, not adds to it.
        aero.apply(&mut world.bodies, 1.0 / 60.0);
        assert_eq!(world.bodies[h].user_force(), want.force);
    }
}
