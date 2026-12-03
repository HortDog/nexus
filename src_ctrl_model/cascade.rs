//! The cascade a step on: what PX4 does with one IMU sample, from the body's state and the
//! setpoint to the motor commands.
//!
//! **The order is PX4's work queues'.** In PX4 the rate stage and allocation run on one queue,
//! woken by the gyro; the estimator, the attitude stage and the position stage run on others. So
//! at a sample the rate stage flies the rate setpoint the attitude stage made at the sample
//! before, the attitude stage flies the attitude setpoint the position stage last made, and what
//! allocation could not give reaches the rate stage's integrator a step late. Here that is the
//! order of the calls: rate and allocation first, on what the last step left; then attitude; then,
//! every `pos_every`th step, position. (In PX4 the queues race, and a stage sometimes has this
//! sample's setpoint: Sighthound's docs/aero/F3.md, 3.3, measures what that does.)
//!
//! In place of PX4's estimator the body's true state is used. In place of its sensors module the
//! body rates are low-passed here as PX4's are, and differentiated for the rate stage's D term.

use crate::allocation::allocate;
use crate::attitude::{attitude_stage, take_setpoint};
use crate::filters::{alpha_step, lp2, lp2_reset};
use crate::position::position_stage;
use crate::rate::rate_stage;
use crate::types::{BodyState, CtrlParams, CtrlState, ENTRY_ATTITUDE, ENTRY_POSITION, ENTRY_RATES, FLAG_ATT_WAITING, FLAG_REF, FLAG_STARTED, MAX_MOTORS, Px4State, Setpoint};
use glamx::{Vec3, Vec4};
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// One step: `body` and `sp` to each motor's command (0 to 1; the first `p.motors` of them), with
/// the controller's state `s` moved on. `mix` and `effect` are the motors' rows
/// ([`crate::types::MotorMix`]). For a setpoint whose entry is none of the three, the commands are
/// all 0 and the state is not touched: the caller leaves its controls alone.
pub fn step(p: &CtrlParams, mix: &[Vec4; MAX_MOTORS], effect: &[Vec4; MAX_MOTORS], s: &mut CtrlState, sp: &Setpoint, body: &BodyState) -> [f32; MAX_MOTORS] {
    if sp.entry > ENTRY_POSITION {
        return [0.0; MAX_MOTORS];
    }
    let x = Px4State::of(body, p);
    let dt = p.dt;

    // The gyro: low-passed, and its derivative low-passed again
    // (`VehicleAngularVelocity::FilterAngularVelocity`, `FilterAngularAcceleration`).
    let rate;
    if (s.flags & FLAG_STARTED) == 0 {
        rate = lp2_reset(p.gyro_b, p.gyro_a1, p.gyro_a2, &mut s.gyro_d1, &mut s.gyro_d2, x.rates);
        s.dgyro = Vec3::ZERO;
        s.flags |= FLAG_STARTED;
    } else {
        rate = lp2(p.gyro_b, p.gyro_a1, p.gyro_a2, &mut s.gyro_d1, &mut s.gyro_d2, x.rates);
        s.dgyro = alpha_step(s.dgyro, (rate - s.gyro_prev) * (1.0 / dt), p.dgyro_alpha);
    }
    s.gyro_prev = rate;
    let accel = s.dgyro;

    // The rate stage and allocation. A rate setpoint is the rate stage's own and is taken at once.
    if sp.entry == ENTRY_RATES {
        s.rates_sp = sp.v;
        s.thrust_sp = sp.thrust;
    }
    let rates_sp = s.rates_sp;
    let torque = rate_stage(p, s, rate, rates_sp, accel, dt);
    let out = allocate(mix, effect, p.motors, p.airmode, torque, -s.thrust_sp);

    // What allocation could not give, said at most every `status_period`, for the rate stage's
    // integrator at its next step (`ControlAllocator.cpp:466`, `:665`;
    // `MulticopterRateControl.cpp:196` to `:214`).
    s.status_elapsed += dt;
    if s.status_elapsed >= p.status_period - 1.0e-6 {
        s.status_elapsed = 0.0;
        let u = out.unallocated_torque;
        s.sat_pos = Vec3::ZERO;
        s.sat_neg = Vec3::ZERO;
        if u.length_squared() >= 1.0e-6 {
            let e = crate::EPS;
            s.sat_pos = Vec3::new(if u.x > e { 1.0 } else { 0.0 }, if u.y > e { 1.0 } else { 0.0 }, if u.z > e { 1.0 } else { 0.0 });
            s.sat_neg = Vec3::new(if u.x < -e { 1.0 } else { 0.0 }, if u.y < -e { 1.0 } else { 0.0 }, if u.z < -e { 1.0 } else { 0.0 });
        }
    }

    // The attitude stage: a setpoint taken if one has arrived, then the rate setpoint for the
    // rate stage's next step.
    if sp.entry == ENTRY_ATTITUDE || sp.entry == ENTRY_POSITION {
        s.since_att_sp += dt;
        let since = if (s.flags & FLAG_REF) != 0 { s.since_att_sp } else { -1.0 };
        if sp.entry == ENTRY_ATTITUDE && sp.seq != s.seq {
            take_setpoint(p, s, sp.q, 0.0, false, since);
            s.att_thrust = sp.thrust;
            s.since_att_sp = 0.0;
            s.seq = sp.seq;
        } else if sp.entry == ENTRY_POSITION && (s.flags & FLAG_ATT_WAITING) != 0 {
            let (q, yawspeed) = (s.att_sp, s.att_yawspeed);
            take_setpoint(p, s, q, yawspeed, true, since);
            s.att_thrust = s.att_waiting_thrust;
            s.since_att_sp = 0.0;
            s.flags &= !FLAG_ATT_WAITING;
        }
        if (s.flags & FLAG_REF) != 0 {
            s.rates_sp = attitude_stage(p, s, x.q);
            s.thrust_sp = s.att_thrust;
        }
    }

    // The position stage, every `pos_every`th step: an attitude setpoint for the attitude stage's
    // next step.
    if sp.entry == ENTRY_POSITION {
        s.since_pos += dt;
        // (Not `is_multiple_of`: the shader toolchain's Rust is older than it.)
        #[allow(clippy::manual_is_multiple_of)]
        let due = s.ticks % p.pos_every.max(1) == 0;
        if due {
            let since = s.since_pos;
            position_stage(p, s, &x, sp.v, sp.yaw, since);
            s.since_pos = 0.0;
        }
    }
    s.ticks += 1;
    out.motors
}
