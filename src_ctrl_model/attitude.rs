//! The attitude stage: PX4's `AttitudeControl`
//! (`mc_att_control/AttitudeControl/AttitudeControl.cpp`): a reference model that the setpoint
//! moves, and the law that tracks the reference, tilt before yaw.
//!
//! A quaternion here is a rotation of the body's axes (x forward, y right, z down) to north, east,
//! down, as PX4's is; `glamx`'s product is PX4's (Hamilton's).

use crate::types::{CtrlParams, CtrlState, FLAG_REF};
use glamx::{Quat, Vec3};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// The body's z axis (down) in the world: the third column of the rotation (`Quaternion::dcm_z`).
pub fn dcm_z(q: Quat) -> Vec3 {
    let (a, b, c, d) = (q.w, q.x, q.y, q.z);
    Vec3::new(2.0 * (a * c + b * d), 2.0 * (c * d - a * b), a * a - b * b - c * c + d * d)
}

/// A quaternion with its first component that is not 0 made positive (`Quaternion::canonical`):
/// of the two that are one rotation, always the same one.
pub fn canonical(q: Quat) -> Quat {
    let e = crate::EPS;
    let negative = if q.w.abs() > e {
        q.w < 0.0
    } else if q.x.abs() > e {
        q.x < 0.0
    } else if q.y.abs() > e {
        q.y < 0.0
    } else if q.z.abs() > e {
        q.z < 0.0
    } else {
        false
    };
    if negative { Quat::from_xyzw(-q.x, -q.y, -q.z, -q.w) } else { q }
}

/// The shortest rotation taking `src` to `dst` (`Quaternion(src, dst)`, `Quaternion.hpp`).
pub fn between(src: Vec3, dst: Vec3) -> Quat {
    let mut cr = src.cross(dst);
    let dt = src.dot(dst);
    let w;
    if cr.length() < 1.0e-5 && dt < 0.0 {
        // Opposite: a half turn about an axis square to `src`.
        let a = src.abs();
        cr = if a.x < a.y {
            if a.x < a.z { Vec3::X } else { Vec3::Z }
        } else if a.y < a.z {
            Vec3::Y
        } else {
            Vec3::Z
        };
        w = 0.0;
        cr = src.cross(cr);
    } else {
        w = dt + (src.length_squared() * dst.length_squared()).sqrt();
    }
    Quat::from_xyzw(cr.x, cr.y, cr.z, w).normalize()
}

/// A rotation vector (axis times angle) as a quaternion (`Quaternion(AxisAngle)`).
pub fn from_rotation_vector(v: Vec3) -> Quat {
    let angle = v.length();
    if angle < 1.0e-10 {
        return Quat::IDENTITY;
    }
    let axis = v * (1.0 / angle);
    let (s, c) = ((angle / 2.0).sin(), (angle / 2.0).cos());
    Quat::from_xyzw(axis.x * s, axis.y * s, axis.z * s, c)
}

/// A new attitude setpoint `qd` taken, `dt` seconds after the last, with a yaw rate that goes with
/// it if `has_yawspeed` (`AttitudeControl::setAttitudeSetpoint`, `:66` to `:93`): the first snaps
/// the reference to it; each after moves the reference toward it.
pub fn take_setpoint(p: &CtrlParams, s: &mut CtrlState, qd: Quat, yawspeed: f32, has_yawspeed: bool, dt: f32) {
    let norm = qd.length();
    // A zero quaternion has no attitude (PX4 also drops a NaN one): keep the last reference.
    if norm < 1.0e-3 {
        return;
    }
    let qd = qd * (1.0 / norm);
    if (s.flags & FLAG_REF) != 0 && dt > 0.0 {
        propagate(p, s, qd, yawspeed, has_yawspeed, dt);
    } else {
        s.q_ref = qd;
        s.omega_correction = Vec3::ZERO;
        s.omega_command = Vec3::ZERO;
        s.flags |= FLAG_REF;
    }
}

/// The reference model `dt` on toward `qd` (`propagateReferenceModel`, `:95` to `:138`): second
/// order, critically damped at the natural frequency, discretised exactly.
fn propagate(p: &CtrlParams, s: &mut CtrlState, qd: Quat, yawspeed: f32, has_yawspeed: bool, dt: f32) {
    let omega_n = p.ref_omega_n.max(0.1);
    let kq = omega_n * omega_n;
    let q_ref_inv = s.q_ref.conjugate();
    // The world's yaw axis in the reference's body axes.
    let yaw_axis_body = dcm_z(q_ref_inv);
    let omega_command = if has_yawspeed { yaw_axis_body * yawspeed } else { Vec3::ZERO };

    let q_err = canonical(q_ref_inv * qd);
    let e = Vec3::new(q_err.x, q_err.y, q_err.z) * 2.0;

    let w_dt = omega_n * dt;
    let emt = (-w_dt).exp();
    let a = (1.0 + w_dt) * emt;
    let b = dt * emt;
    let gamma = kq * dt * emt;
    let delta = (1.0 - w_dt) * emt;

    let delta_phi = e * (1.0 - a) + s.omega_correction * b + omega_command * dt;
    s.omega_correction = e * gamma + s.omega_correction * delta;

    // With a yaw rate commanded, the error-driven rate about the yaw axis is dropped.
    if has_yawspeed && yawspeed.abs() > crate::EPS {
        s.omega_correction -= yaw_axis_body * s.omega_correction.dot(yaw_axis_body);
    }
    s.omega_command = omega_command;
    s.q_ref = (s.q_ref * from_rotation_vector(delta_phi)).normalize();
}

/// The rate setpoint for attitude `q` (`AttitudeControl::update`, `:148` to `:218`): the reduced
/// attitude (the tilt first, the yaw by its weight), a gain on the error, the reference's rates,
/// and the limits.
pub fn attitude_stage(p: &CtrlParams, s: &CtrlState, q: Quat) -> Vec3 {
    let mut qd = s.q_ref;
    // The rotation from the body's z to the reference's, neglecting yaw.
    let e_z = dcm_z(q);
    let e_z_d = dcm_z(qd);
    let mut qd_red = between(e_z, e_z_d);
    if qd_red.x.abs() > (1.0 - 1.0e-5) || qd_red.y.abs() > (1.0 - 1.0e-5) {
        // Thrust the opposite way: take the whole attitude.
        qd_red = qd;
    } else {
        qd_red *= q;
    }

    // qd = qd_red * qd_dyaw: the yaw part alone, scaled by its weight.
    let mut dyaw = canonical(qd_red.conjugate() * qd);
    dyaw.w = dyaw.w.clamp(-1.0, 1.0);
    dyaw.z = dyaw.z.clamp(-1.0, 1.0);
    let yaw_w = p.yaw_weight;
    qd = qd_red * Quat::from_xyzw(0.0, 0.0, (yaw_w * dyaw.z.asin()).sin(), (yaw_w * dyaw.w.acos()).cos());

    // The error from q to qd, as sin(angle / 2) times its axis, doubled.
    let qe = canonical(q.conjugate() * qd);
    let eq = Vec3::new(qe.x, qe.y, qe.z) * 2.0;
    let mut rate_sp = eq * p.att_p;

    // The reference's rates in the body's axes: the commanded one whole, the model's by its gain
    // and limit.
    let q_rel = q.conjugate() * s.q_ref;
    rate_sp += q_rel * s.omega_command;
    let mut omega_ff = (q_rel * s.omega_correction) * p.ref_ff_gain;
    if p.ref_ff_max > 0.0 {
        omega_ff = omega_ff.clamp(Vec3::splat(-p.ref_ff_max), Vec3::splat(p.ref_ff_max));
    }
    rate_sp += omega_ff;
    rate_sp.clamp(-p.rate_limit, p.rate_limit)
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;
    use crate::host::{Gains, params};

    fn setup() -> (CtrlParams, CtrlState) {
        (params(&Gains::px4_defaults(), 0.004, Quat::IDENTITY, Quat::IDENTITY, 4), CtrlState::reset(0.5))
    }

    fn roll(deg: f32) -> Quat {
        Quat::from_rotation_x(deg.to_radians())
    }

    fn yaw(deg: f32) -> Quat {
        Quat::from_rotation_z(deg.to_radians())
    }

    #[test]
    fn the_helpers_are_px4_s() {
        // dcm_z of no rotation is down; rolled 90 degrees right (about x), the body's down points
        // to the world's -y (west of a nose pointing north: to the left).
        assert!((dcm_z(Quat::IDENTITY) - Vec3::Z).length() < 1e-6);
        assert!((dcm_z(roll(90.0)) - Vec3::new(0.0, -1.0, 0.0)).length() < 1e-6);
        assert!((dcm_z(roll(90.0)) - roll(90.0) * Vec3::Z).length() < 1e-6);
        // The shortest rotation between two vectors takes the first to the second.
        let (a, b) = (Vec3::new(0.2, -0.3, 0.9).normalize(), Vec3::new(-0.5, 0.1, 0.4).normalize());
        assert!((between(a, b) * a - b).length() < 1e-6);
        // Opposite vectors: a half turn.
        let h = between(Vec3::Z, -Vec3::Z);
        assert!(h.w.abs() < 1e-6 && (h * Vec3::Z + Vec3::Z).length() < 1e-6);
        // A rotation vector of 0.3 rad about z.
        let q = from_rotation_vector(Vec3::new(0.0, 0.0, 0.3));
        assert!(q.angle_between(Quat::from_rotation_z(0.3)) < 1e-6);
        assert_eq!(canonical(Quat::from_xyzw(0.1, 0.2, 0.3, -0.9)), Quat::from_xyzw(-0.1, -0.2, -0.3, 0.9));
    }

    #[test]
    fn at_the_setpoint_no_rate_is_asked() {
        let (p, mut s) = setup();
        let q = (yaw(30.0) * roll(10.0)).normalize();
        take_setpoint(&p, &mut s, q, 0.0, false, -1.0);
        assert!(attitude_stage(&p, &s, q).length() < 1e-5);
    }

    #[test]
    fn a_small_error_is_the_gain_times_the_angle() {
        // 2 degrees of roll asked from level: 2 sin(1 degree) = 0.034905 times MC_ROLL_P (4).
        let (p, mut s) = setup();
        take_setpoint(&p, &mut s, roll(2.0), 0.0, false, -1.0);
        let r = attitude_stage(&p, &s, Quat::IDENTITY);
        assert!((r.x - 4.0 * 2.0 * 1.0f32.to_radians().sin()).abs() < 1e-5 && r.y.abs() < 1e-6 && r.z.abs() < 1e-6, "{r:?}");
        // The same in yaw is weighted: the gain is MC_YAW_P / weight (2.8 / 0.4 = 7), the angle
        // scaled by the weight: 7 x 2 sin(0.4 degrees) = 0.09774.
        let (p, mut s) = setup();
        take_setpoint(&p, &mut s, yaw(2.0), 0.0, false, -1.0);
        let r = attitude_stage(&p, &s, Quat::IDENTITY);
        assert!((r.z - 7.0 * 2.0 * 0.4f32.to_radians().sin()).abs() < 1e-5 && r.x.abs() < 1e-6, "{r:?}");
    }

    #[test]
    fn the_rates_are_limited() {
        // A half turn of roll asked: the roll rate is its limit, 220 degrees a second.
        let (p, mut s) = setup();
        take_setpoint(&p, &mut s, roll(170.0), 0.0, false, -1.0);
        let r = attitude_stage(&p, &s, Quat::IDENTITY);
        assert!((r.x - 220.0f32.to_radians()).abs() < 1e-5, "{r:?}");
    }

    #[test]
    fn the_first_setpoint_snaps_the_reference_and_the_next_moves_it() {
        let (p, mut s) = setup();
        take_setpoint(&p, &mut s, Quat::IDENTITY, 0.0, false, -1.0);
        assert_eq!(s.q_ref, Quat::IDENTITY);
        // 20 degrees of roll asked 20 ms later: the reference goes (1 - (1 + w dt) e^(-w dt)) of the
        // way in tangent space, w dt = 1: 1 - 2 / e = 0.26424 of e = 2 sin(10 degrees).
        take_setpoint(&p, &mut s, roll(20.0), 0.0, false, 0.02);
        let moved = 2.0 * (s.q_ref.x / s.q_ref.w).atan();
        let want = 0.264_241_1 * 2.0 * 10.0f32.to_radians().sin();
        assert!((moved - want).abs() < 1e-5, "{moved} {want}");
        // Asked again and again, it arrives: after 0.3 s it is within a thousandth of a degree.
        for _ in 0..15 {
            take_setpoint(&p, &mut s, roll(20.0), 0.0, false, 0.02);
        }
        assert!(s.q_ref.angle_between(roll(20.0)).to_degrees() < 1e-2);
        // A zero quaternion is not a setpoint.
        let before = s.q_ref;
        take_setpoint(&p, &mut s, Quat::from_xyzw(0.0, 0.0, 0.0, 0.0), 0.0, false, 0.02);
        assert_eq!(s.q_ref, before);
    }

    /// The body turned at the rate asked, step after step, as PX4's own test does it
    /// (`AttitudeControlTest.cpp`, `checkConvergence`): how many steps until no rate is asked, and
    /// the attitude then; with the tilt and the heading error along the way.
    fn fly(start: Quat, goal: Quat) -> (usize, Quat, Vec<(f32, f32)>) {
        let (p, mut s) = setup();
        take_setpoint(&p, &mut s, goal, 0.0, false, -1.0);
        let mut q = start;
        let mut errors = Vec::new();
        for n in 0..5000 {
            let rate = attitude_stage(&p, &s, q);
            // Angles by their sine and cosine together: an arc cosine alone is blind near 0.
            let (a, b) = (dcm_z(q), dcm_z(goal));
            let tilt = a.cross(b).length().atan2(a.dot(b));
            let e = q.conjugate() * goal;
            let whole = 2.0 * Vec3::new(e.x, e.y, e.z).length().atan2(e.w.abs());
            errors.push((tilt, whole));
            if rate.length() < 1.0e-4 {
                return (n, q, errors);
            }
            q = (q * from_rotation_vector(rate * 0.004)).normalize();
        }
        (5000, q, errors)
    }

    #[test]
    fn any_attitude_is_reached_from_any_other() {
        // PX4's `AttitudeControlTest`, `ConvergenceTest`: from each of a set of attitudes to each
        // other, flying the rate asked reaches the goal, and the error never grows on the way.
        let set = [
            Quat::IDENTITY,
            roll(30.0),
            (yaw(90.0) * roll(30.0)).normalize(),
            Quat::from_rotation_y(-0.8),
            (yaw(-170.0) * Quat::from_rotation_y(0.5) * roll(-1.0)).normalize(),
            Quat::from_xyzw(0.1, -0.5, 0.3, -0.8).normalize(),
            roll(179.0),
        ];
        for start in set {
            for goal in set {
                let (steps, end, errors) = fly(start, goal);
                assert!(steps < 5000, "{start:?} to {goal:?} did not settle");
                assert!((end.conjugate() * goal).w.abs() > 1.0 - 1.0e-6, "{start:?} to {goal:?} ended at {end:?}");
                for pair in errors.windows(2) {
                    assert!(pair[1].1 <= pair[0].1 + 1.0e-5, "{start:?} to {goal:?}: the error grew, {} to {}", pair[0].1, pair[1].1);
                }
            }
        }
    }

    #[test]
    fn tilt_comes_before_yaw() {
        // Asked 30 degrees of tilt and 90 of heading at once, from level: the tilt is halved well
        // before the heading is (measured: in 45 steps against 65; the gain on tilt is 4, on heading
        // 2.8 with its rate limited to 200 degrees a second).
        let goal = (yaw(90.0) * roll(30.0)).normalize();
        let (_, _, errors) = fly(Quat::IDENTITY, goal);
        let tilt_0 = errors[0].0;
        let half_tilt = errors.iter().position(|e| e.0 < tilt_0 / 2.0).unwrap();
        let yaw_error = |i: usize| (errors[i].1 * errors[i].1 - errors[i].0 * errors[i].0).max(0.0).sqrt();
        let half_yaw = (0..errors.len()).position(|i| yaw_error(i) < yaw_error(0) / 2.0).unwrap();
        assert!(half_tilt + 10 < half_yaw, "tilt halved in {half_tilt} steps, heading in {half_yaw}");
    }
}
