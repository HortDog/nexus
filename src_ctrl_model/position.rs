//! The position and velocity stage: PX4's `PositionControl`
//! (`mc_pos_control/PositionControl/PositionControl.cpp`, `ControlMath.cpp`) and the filters
//! `mc_pos_control` puts round it (`MulticopterPositionControl.cpp:330` to `:356`).
//!
//! The setpoint is a place and a heading (PX4's `trajectory_setpoint` with its velocity and
//! acceleration not set, as offboard gives it): a P on position into a velocity, a PID on velocity
//! into an acceleration, the acceleration into a thrust vector within the tilt and thrust limits,
//! and that into an attitude setpoint and a thrust for the attitude stage.

use crate::ONE_G;
use crate::filters::alpha_step;
use crate::types::{CtrlParams, CtrlState, FLAG_ATT_WAITING, FLAG_POS, Px4State};
use glamx::{Quat, Vec3};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// `body_unit` (a unit vector) brought within `max_angle` of the world's down
/// (`ControlMath::limitTilt`, `ControlMath.cpp:53` to `:68`).
pub fn limit_tilt(body_unit: Vec3, max_angle: f32) -> Vec3 {
    let dot = body_unit.z;
    let angle = dot.clamp(-1.0, 1.0).acos().min(max_angle);
    let mut rejection = Vec3::new(body_unit.x, body_unit.y, 0.0);
    if rejection.length_squared() < crate::EPS {
        rejection = Vec3::X;
    }
    Vec3::Z * angle.cos() + rejection.normalize() * angle.sin()
}

/// The attitude whose body z is along `body_z` and whose heading is `yaw`
/// (`ControlMath::bodyzToAttitude`, `:70` to `:112`, and `Quaternion(Dcm)`).
pub fn body_z_to_attitude(body_z: Vec3, yaw: f32) -> Quat {
    let mut z = body_z;
    if z.length_squared() < crate::EPS {
        z = Vec3::Z;
    }
    let z = z.normalize();
    // The heading's direction turned a quarter, in the horizontal.
    let y_c = Vec3::new(-yaw.sin(), yaw.cos(), 0.0);
    let mut x = y_c.cross(z);
    // Nose to the front even upside down.
    if z.z < 0.0 {
        x = -x;
    }
    if z.z.abs() < 0.000001 {
        // Thrust in the horizontal: the heading means nothing.
        x = Vec3::Z;
    }
    let x = x.normalize();
    let y = z.cross(x);
    // The rotation whose columns are x, y, z, as a quaternion (R(i, j): row i, column j).
    let (r00, r01, r02) = (x.x, y.x, z.x);
    let (r10, r11, r12) = (x.y, y.y, z.y);
    let (r20, r21, r22) = (x.z, y.z, z.z);
    let trace = r00 + r11 + r22;
    if trace > 0.0 {
        let t = (1.0 + trace).sqrt();
        let s = 0.5 / t;
        Quat::from_xyzw((r21 - r12) * s, (r02 - r20) * s, (r10 - r01) * s, 0.5 * t)
    } else if r00 > r11 && r00 > r22 {
        let t = (1.0 + r00 - r11 - r22).sqrt();
        let s = 0.5 / t;
        Quat::from_xyzw(0.5 * t, (r10 + r01) * s, (r02 + r20) * s, (r21 - r12) * s)
    } else if r11 > r22 {
        let t = (1.0 - r00 + r11 - r22).sqrt();
        let s = 0.5 / t;
        Quat::from_xyzw((r10 + r01) * s, 0.5 * t, (r21 + r12) * s, (r02 - r20) * s)
    } else {
        let t = (1.0 - r00 - r11 + r22).sqrt();
        let s = 0.5 / t;
        Quat::from_xyzw((r02 + r20) * s, (r21 + r12) * s, 0.5 * t, (r10 - r01) * s)
    }
}

/// The position stage a run on, `dt` seconds after its last: the state `x` against the place
/// `pos_sp` (north, east, down) and the heading `yaw_sp`. It leaves an attitude setpoint and a
/// thrust waiting in `s` for the attitude stage.
pub fn position_stage(p: &CtrlParams, s: &mut CtrlState, x: &Px4State, pos_sp: Vec3, yaw_sp: f32, dt: f32) {
    // PX4 guards its measured step (`MulticopterPositionControl.cpp:373`).
    let dt = dt.clamp(0.002, 0.04);

    // The velocity through its low-pass, and its derivative through another
    // (`set_vehicle_states`). PX4's filters start at rest on the ground; here the first run starts
    // them at the velocity it finds, with no acceleration.
    if (s.flags & FLAG_POS) == 0 {
        s.vel_lp = x.velocity;
        s.veld_lp = Vec3::ZERO;
        s.flags |= FLAG_POS;
    } else {
        let before = s.vel_lp;
        s.vel_lp = alpha_step(before, x.velocity, p.vel_lp_alpha);
        s.veld_lp = alpha_step(s.veld_lp, (s.vel_lp - before) * (1.0 / dt), p.veld_lp_alpha);
    }
    let vel = s.vel_lp;
    let vel_dot = s.veld_lp;

    // `_positionControl` (`:111` to `:126`): P on position; the horizontal speed limited, the
    // vertical too.
    let mut vel_sp = (pos_sp - x.position) * p.pos_p;
    let horizontal = (vel_sp.x * vel_sp.x + vel_sp.y * vel_sp.y).sqrt();
    if horizontal > p.lim_vel_horizontal {
        let k = p.lim_vel_horizontal / horizontal;
        vel_sp.x *= k;
        vel_sp.y *= k;
    }
    vel_sp.z = vel_sp.z.clamp(-p.lim_vel_up, p.lim_vel_down);

    // `_velocityControl` (`:128` to `:192`): PID on velocity into an acceleration.
    s.vel_int.z = s.vel_int.z.clamp(-ONE_G, ONE_G);
    let mut vel_error = vel_sp - vel;
    let acc_sp = vel_error * p.vel_p + s.vel_int - vel_dot * p.vel_d;

    // `_accelerationControl` (`:194` to `:213`): the acceleration into a thrust vector. A hover's
    // thrust is taken to hold up standard gravity.
    let mut z_specific_force = -ONE_G;
    if p.decouple == 0 {
        z_specific_force += acc_sp.z;
    }
    let body_z = limit_tilt(Vec3::new(-acc_sp.x, -acc_sp.y, -z_specific_force).normalize(), p.lim_tilt);
    let thr_min = p.thr_min.max(10.0e-4);
    let thrust_ned_z = acc_sp.z * (p.hover_thrust / ONE_G) - p.hover_thrust;
    let collective = (thrust_ned_z / body_z.z).min(-thr_min);
    let mut thr_sp = body_z * collective;

    // The vertical integrator does not wind up against a thrust limit.
    if (thr_sp.z >= -thr_min && vel_error.z >= 0.0) || (thr_sp.z <= -p.thr_max && vel_error.z <= 0.0) {
        vel_error.z = 0.0;
    }

    // The vertical first, with a margin kept for the horizontal.
    let xy_norm = (thr_sp.x * thr_sp.x + thr_sp.y * thr_sp.y).sqrt();
    let max_sq = p.thr_max * p.thr_max;
    let kept = xy_norm.min(p.thr_xy_margin);
    thr_sp.z = thr_sp.z.max(-(max_sq - kept * kept).sqrt());
    let max_xy_sq = max_sq - thr_sp.z * thr_sp.z;
    let max_xy = if max_xy_sq > 0.0 { max_xy_sq.sqrt() } else { 0.0 };
    if xy_norm > max_xy {
        let k = max_xy / xy_norm;
        thr_sp.x *= k;
        thr_sp.y *= k;
    }

    // The horizontal integrator tracks what the thrust really gives while it is saturated.
    let k = ONE_G / p.hover_thrust;
    let (produced_x, produced_y) = (thr_sp.x * k, thr_sp.y * k);
    if acc_sp.x * acc_sp.x + acc_sp.y * acc_sp.y > produced_x * produced_x + produced_y * produced_y {
        let arw = 2.0 / p.vel_p.x;
        vel_error.x -= arw * (acc_sp.x - produced_x);
        vel_error.y -= arw * (acc_sp.y - produced_y);
    }
    s.vel_int += vel_error * p.vel_i * dt;

    // `getAttitudeSetpoint` (`:268` to `:272`; `ControlMath::thrustToAttitude`): the attitude that
    // points the thrust, and the thrust's size. No yaw rate goes with it (PX4 sends 0).
    s.att_sp = body_z_to_attitude(-thr_sp, yaw_sp);
    s.att_waiting_thrust = thr_sp.length();
    s.att_yawspeed = 0.0;
    s.flags |= FLAG_ATT_WAITING;
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;
    use crate::host::{Gains, params};

    fn setup() -> (CtrlParams, CtrlState) {
        (params(&Gains::px4_defaults(), 0.004, Quat::IDENTITY, Quat::IDENTITY, 4), CtrlState::reset(0.5))
    }

    fn at(position: Vec3, velocity: Vec3) -> Px4State {
        Px4State { q: Quat::IDENTITY, rates: Vec3::ZERO, position, velocity }
    }

    #[test]
    fn tilt_is_limited() {
        // PX4's `ControlMathTest`, `LimitTilt*`: within the limit a vector is left alone; past it,
        // it is brought to the limit in the same vertical plane; straight up is left straight up.
        let up = limit_tilt(Vec3::Z, 0.5);
        assert!((up - Vec3::Z).length() < 1e-6);
        let v = Vec3::new(1.0, 0.0, 1.0).normalize();
        assert!((limit_tilt(v, 1.0) - v).length() < 1e-6);
        let l = limit_tilt(v, 0.3);
        assert!((l.z.acos() - 0.3).abs() < 1e-5 && l.y.abs() < 1e-6 && l.x > 0.0, "{l:?}");
    }

    #[test]
    fn a_thrust_straight_up_is_level_with_the_heading_asked() {
        // PX4's `ControlMathTest`, `ThrottleAttitudeMapping`: thrust up, heading 0: no rotation.
        let q = body_z_to_attitude(Vec3::Z, 0.0);
        assert!(q.angle_between(Quat::IDENTITY) < 1e-6);
        // Heading 90 degrees: a quarter turn about down.
        let q = body_z_to_attitude(Vec3::Z, core::f32::consts::FRAC_PI_2);
        let want = Quat::from_rotation_z(core::f32::consts::FRAC_PI_2);
        assert!((q.w - want.w).abs() < 1e-6 && (q.z - want.z).abs() < 1e-6 && q.x.abs() < 1e-6 && q.y.abs() < 1e-6, "{q:?}");
        // Any attitude it makes has its z where asked and its nose along the heading.
        let z = Vec3::new(0.3, -0.2, 0.9).normalize();
        let q = body_z_to_attitude(z, 0.7);
        assert!((q * Vec3::Z - z).length() < 1e-5);
        let nose = q * Vec3::X;
        assert!((nose.y.atan2(nose.x) - 0.7).abs() < 0.08, "{nose:?}");
    }

    #[test]
    fn at_the_setpoint_and_still_it_hovers() {
        // PX4's `PositionControlTest`'s `NoInputSetpoint`'s other side: at its place with no speed
        // it asks the hover thrust, level, and its integrator stays empty.
        let (p, mut s) = setup();
        let x = at(Vec3::new(1.0, 2.0, -10.0), Vec3::ZERO);
        position_stage(&p, &mut s, &x, x.position, 0.0, 0.008);
        assert!((s.att_waiting_thrust - p.hover_thrust).abs() < 1e-6);
        assert!(s.att_sp.angle_between(Quat::IDENTITY) < 1e-6);
        assert_eq!(s.vel_int, Vec3::ZERO);
        assert!(s.flags & FLAG_ATT_WAITING != 0);
    }

    #[test]
    fn a_place_to_the_north_tilts_the_nose_down_and_is_limited() {
        // 1 m north of it: a velocity setpoint of MPC_XY_P (0.95 m/s), an acceleration of 0.95 x
        // MPC_XY_VEL_P_ACC (1.8) = 1.71 m/s^2 north, so a tilt of atan(1.71 / 9.80665) = 9.89
        // degrees, nose down (a negative pitch).
        let (p, mut s) = setup();
        let x = at(Vec3::ZERO, Vec3::ZERO);
        position_stage(&p, &mut s, &x, Vec3::new(1.0, 0.0, 0.0), 0.0, 0.008);
        let down = s.att_sp * Vec3::Z;
        let tilt = down.z.acos().to_degrees();
        assert!((tilt - (1.71f32 / 9.80665).atan().to_degrees()).abs() < 1e-3, "{tilt}");
        // The thrust points up and north: the body's down points south.
        assert!(down.x < 0.0 && down.y.abs() < 1e-6);
        // A kilometre north: the speed asked is the limit (12 m/s), the tilt the limit (45 degrees).
        let (p, mut s) = setup();
        position_stage(&p, &mut s, &x, Vec3::new(1000.0, 0.0, 0.0), 0.0, 0.008);
        let tilt = (s.att_sp * Vec3::Z).z.acos().to_degrees();
        assert!((tilt - 45.0).abs() < 1e-3, "{tilt}");
    }

    #[test]
    fn climbing_is_limited_and_its_integrator_does_not_wind_up() {
        // 100 m under its place: the climb asked is MPC_Z_VEL_MAX_UP (3 m/s), its acceleration
        // 3 x MPC_Z_VEL_P_ACC (4) = 12 m/s^2 up, and the thrust is over the top: limited to 1, and
        // the vertical integrator does not grow.
        let (p, mut s) = setup();
        let x = at(Vec3::ZERO, Vec3::ZERO);
        for _ in 0..100 {
            position_stage(&p, &mut s, &x, Vec3::new(0.0, 0.0, -100.0), 0.0, 0.008);
        }
        assert!((s.att_waiting_thrust - 1.0).abs() < 1e-6, "{}", s.att_waiting_thrust);
        assert_eq!(s.vel_int.z, 0.0);
    }
}
