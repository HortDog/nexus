//! The force model (NEXUS_FORK.md, Phase 2): plain functions of a body's state, no buffers, so the
//! GPU kernels and the CPU twin call the same ones and the same state gives the same wrench.
//!
//! A surface's air is its velocity relative to the air, split along its chord (u), normal (w) and
//! span; alpha = atan2(-w, u), q = rho (u^2 + w^2) / 2, and a control adds tau delta to alpha. The
//! coefficients blend the linear model into a flat plate past the stall with Beard and McLain's
//! sigmoid (Small Unmanned Aircraft, 2012). Lift acts along the air's way with its span part taken
//! out, crossed with the span; drag against that way; the pitching moment q S c Cm about -span.
//! A body gets the force and r x F plus the moment, r from its centre of mass to the surface.
//! Under 1e-3 m/s of air a surface gives nothing (atan2(0, 0)).

use crate::types::{AeroSurface, Thruster};
use glamx::{Quat, Vec3};
// The GPU's maths; on the host f32's own methods are found first.
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// Below this airspeed (m/s) a surface gives nothing.
pub const MIN_AIRSPEED: f32 = 1.0e-3;

/// The share of the flat plate in the blend at angle of attack `alpha`, Beard and McLain's
/// sigma: 0 well inside the stall, 1 well past it on either side. Its exponents are held to
/// +-80 (e^80 is 5.5e34, inside f32), which changes nothing where it matters: past that the
/// share is 0 or 1 to f32.
pub fn blend(alpha: f32, alpha0: f32, m: f32) -> f32 {
    let a = (-m * (alpha - alpha0)).clamp(-80.0, 80.0).exp();
    let b = (m * (alpha + alpha0)).clamp(-80.0, 80.0).exp();
    (1.0 + a + b) / ((1.0 + a) * (1.0 + b))
}

/// A surface's lift, drag and pitching-moment coefficients at an effective angle of attack.
pub fn coefficients(alpha_e: f32, s: &AeroSurface) -> (f32, f32, f32) {
    let sigma = blend(alpha_e, s.alpha0, s.blend);
    let (sin, cos) = (alpha_e.sin(), alpha_e.cos());
    let cl_lin = s.cl0 + s.cl_alpha * alpha_e;
    let cl = (1.0 - sigma) * cl_lin + sigma * 2.0 * sin * cos;
    let cd = s.cd0 + (1.0 - sigma) * s.k * cl_lin * cl_lin + sigma * 2.0 * sin * sin;
    let cm = (1.0 - sigma) * s.cm0;
    (cl, cd, cm)
}

/// What a surface does at a moment: its force and the torque about the body's centre of mass,
/// and what they came from (for readouts and the force arrows).
#[derive(Copy, Clone, Debug, Default, PartialEq)]
pub struct SurfaceOut {
    pub force: Vec3,
    pub torque: Vec3,
    /// The lift and drag parts of `force`.
    pub lift: Vec3,
    pub drag: Vec3,
    /// Radians: the angle of attack, before the control's.
    pub alpha: f32,
    /// Pa
    pub q: f32,
}

/// A surface on a body: the body's pose (`rotation`, `translation`), its centre of mass in the
/// world, the velocity of that centre and its angular velocity, the wind, the air's density and
/// the surface's control value.
pub fn surface_forces(
    rotation: Quat,
    translation: Vec3,
    com: Vec3,
    linvel: Vec3,
    angvel: Vec3,
    wind: Vec3,
    rho: f32,
    control: f32,
    s: &AeroSurface,
) -> SurfaceOut {
    let at = translation + rotation * s.position;
    let r = at - com;
    // The surface's velocity relative to the air.
    let air = linvel + angvel.cross(r) - wind;
    let turn = rotation * s.rotation;
    let chord = turn * Vec3::X;
    let span = turn * Vec3::Y;
    let normal = turn * Vec3::Z;
    let (u, w) = (air.dot(chord), air.dot(normal));
    let speed2 = u * u + w * w;
    if speed2 < MIN_AIRSPEED * MIN_AIRSPEED {
        return SurfaceOut::default();
    }
    let alpha = (-w).atan2(u);
    let q = 0.5 * rho * speed2;
    let (cl, cd, cm) = coefficients(alpha + s.control_tau * control, s);
    // The air's way in the plane of the chord and the normal (its span part taken out).
    let way = (chord * u + normal * w) * (1.0 / speed2.sqrt());
    let lift_dir = way.cross(span);
    let qs = q * s.area;
    let lift = lift_dir * (qs * cl);
    let drag = way * (-qs * cd);
    let force = lift + drag;
    let moment = span * (-qs * s.chord * cm);
    SurfaceOut { force, torque: r.cross(force) + moment, lift, drag, alpha, q }
}

/// A thruster on a body at `thrust` newtons: its force and the torque about the body's centre of
/// mass, the rotor's reaction against its spin included.
pub fn thruster_wrench(rotation: Quat, translation: Vec3, com: Vec3, thrust: f32, t: &Thruster) -> (Vec3, Vec3) {
    let axis = rotation * t.axis;
    let at = translation + rotation * t.position;
    let force = axis * thrust;
    // A rotor turning anticlockwise about its axis pushes the body the other way.
    let reaction = axis * (-t.spin * t.torque * thrust);
    (force, (at - com).cross(force) + reaction)
}

/// A first-order lag a step on: `state` toward `command` with time constant `tau` over `dt`,
/// exact at any dt (s += (u - s)(1 - e^(-dt/tau))). No lag at tau 0.
pub fn lag(state: f32, command: f32, dt: f32, tau: f32) -> f32 {
    if tau <= 0.0 {
        command
    } else {
        state + (command - state) * (1.0 - (-dt / tau).exp())
    }
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    /// A wing of aspect ratio 10, as the glider's half wings are, with no control.
    fn wing() -> AeroSurface {
        AeroSurface {
            rotation: Quat::IDENTITY,
            position: Vec3::ZERO,
            area: 0.2,
            chord: 0.2,
            cl0: 0.0,
            cl_alpha: 5.24,
            cd0: 0.012,
            k: 0.0374,
            cm0: 0.0,
            alpha0: 12f32.to_radians(),
            blend: 50.0,
            control: -1,
            control_tau: 0.0,
            _pad: [0; 2],
        }
    }

    #[test]
    fn coefficients_are_continuous_across_the_stall() {
        let s = wing();
        for side in [-1.0f32, 1.0] {
            let a = side * s.alpha0;
            let (l0, d0, _) = coefficients(a - 1e-4, &s);
            let (l1, d1, _) = coefficients(a + 1e-4, &s);
            assert!((l0 - l1).abs() < 1e-2 && (d0 - d1).abs() < 1e-2, "{l0} {l1} {d0} {d1}");
        }
    }

    #[test]
    fn a_symmetric_surface_is_odd_in_alpha() {
        let s = wing();
        for i in 0..=180 {
            let a = (i as f32 - 90.0).to_radians();
            let (l, d, _) = coefficients(a, &s);
            let (lm, dm, _) = coefficients(-a, &s);
            assert_eq!(l, -lm, "at {a}");
            assert_eq!(d, dm, "at {a}");
        }
    }

    #[test]
    fn face_on_it_is_a_flat_plate() {
        let s = wing();
        let (cl, cd, _) = coefficients(core::f32::consts::FRAC_PI_2, &s);
        assert!(cl.abs() < 1e-6, "{cl}");
        assert!((cd - (s.cd0 + 2.0)).abs() < 1e-6, "{cd}");
    }

    #[test]
    fn blend_does_not_overflow() {
        for i in -360..=360 {
            let x = blend((i as f32).to_radians(), 0.2, 50.0);
            assert!(x.is_finite() && (0.0..=1.0 + 1e-6).contains(&x), "{i}: {x}");
        }
    }

    #[test]
    fn lift_is_along_the_normal_and_drag_against_the_motion() {
        let s = wing();
        // Flying along +x and sinking a little along -z (the surface's normal is +z): the air
        // meets it from below, a positive angle of attack.
        let v = Vec3::new(20.0, 0.0, -0.7);
        let out = surface_forces(Quat::IDENTITY, Vec3::ZERO, Vec3::ZERO, v, Vec3::ZERO, Vec3::ZERO, 1.225, 0.0, &s);
        assert!(out.alpha > 0.0);
        assert!(out.lift.dot(Vec3::Z) > 0.0, "{:?}", out.lift);
        assert!(out.drag.dot(v) < 0.0, "{:?}", out.drag);
        assert!(out.lift.dot(out.drag).abs() < 1e-4 * out.lift.length() * out.drag.length());
    }

    #[test]
    fn no_air_no_force() {
        let s = wing();
        let out = surface_forces(Quat::IDENTITY, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, 1.225, 0.0, &s);
        assert_eq!(out, SurfaceOut::default());
    }

    #[test]
    fn a_head_wind_is_the_same_as_moving() {
        let s = wing();
        let moving = surface_forces(Quat::IDENTITY, Vec3::ZERO, Vec3::ZERO, Vec3::new(15.0, 0.0, -1.0), Vec3::ZERO, Vec3::ZERO, 1.225, 0.0, &s);
        let wind = surface_forces(Quat::IDENTITY, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, Vec3::ZERO, Vec3::new(-15.0, 0.0, 1.0), 1.225, 0.0, &s);
        assert_eq!(moving, wind);
    }

    #[test]
    fn a_step_into_a_lag_reaches_63_percent_at_its_time_constant() {
        // Eight steps of a time constant.
        let (tau, dt) = (0.03f32, 0.03f32 / 8.0);
        let mut s = 0.0;
        for _ in 0..8 {
            s = lag(s, 1.0, dt, tau);
        }
        assert!((s - (1.0 - (-1.0f32).exp())).abs() < 1e-5, "{s}");
    }

    #[test]
    fn a_thruster_pushes_along_its_axis_against_its_spin() {
        let t = Thruster { position: Vec3::new(0.1, 0.0, 0.1), max_thrust: 7.0, axis: Vec3::Y, torque: 0.016, spin: 1.0, lag: 0.0, control: 0, _pad: 0 };
        let (f, tau) = thruster_wrench(Quat::IDENTITY, Vec3::ZERO, Vec3::ZERO, 3.0, &t);
        assert_eq!(f, Vec3::new(0.0, 3.0, 0.0));
        // r x F = (0.1, 0, 0.1) x (0, 3, 0) = (-0.3, 0, 0.3); the reaction -0.048 about +y.
        assert!((tau - Vec3::new(-0.3, -0.048, 0.3)).length() < 1e-6, "{tau:?}");
    }
}
