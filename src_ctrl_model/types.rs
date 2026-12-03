//! The cascade's parameters, an environment's setpoint and its state, as the GPU holds them: plain
//! data, each a multiple of 16 bytes.

use glamx::{Quat, Vec3, Vec4};

/// The most motors a vehicle has.
pub const MAX_MOTORS: usize = 8;

/// Where a setpoint enters the cascade (the plan's "entry point is selectable per env").
/// Body rates and a thrust: the rate stage and allocation only, as PX4's offboard
/// `SET_ATTITUDE_TARGET` with rates.
pub const ENTRY_RATES: u32 = 0;
/// An attitude and a thrust: from the attitude stage down.
pub const ENTRY_ATTITUDE: u32 = 1;
/// A place and a heading: the whole cascade.
pub const ENTRY_POSITION: u32 = 2;
/// No controller: the environment's controls are left as the host wrote them.
pub const ENTRY_NONE: u32 = 3;

/// The cascade's parameters for one vehicle (every environment's: one template). Made on the host
/// by [`crate::host::params`] from PX4's own parameter values; the comments name the parameter
/// each comes from.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct CtrlParams {
    /// The rotation taking a vector in the body's axes as nexus has them to PX4's (x forward, y
    /// right, z down), and the world's to north, east, down.
    pub body_to_frd: Quat,
    pub world_to_ned: Quat,

    /// The rate stage's gains, each axis: `MC_*RATE_K` times `_P`, `_I`, `_D`; `_FF`; the
    /// integrator's limit (`MC_RR_INT_LIM`, `MC_PR_INT_LIM`, `MC_YR_INT_LIM`).
    pub rate_p: Vec3,
    /// The time constant (s) of the low-pass on the yaw torque, 1 / (2 pi `MC_YAW_TQ_CUTOFF`); 0 is
    /// none.
    pub yaw_torque_tc: f32,
    pub rate_i: Vec3,
    /// The low-pass on the angular acceleration (the D term's), `IMU_DGYRO_CUTOFF` at the step's
    /// rate, as its alpha; 1 is none.
    pub dgyro_alpha: f32,
    pub rate_d: Vec3,
    /// A step's time, s.
    pub dt: f32,
    pub rate_ff: Vec3,
    /// How often allocation says what it could not give (PX4: at most every 5 ms), s.
    pub status_period: f32,
    pub rate_int_lim: Vec3,
    pub _pad0: f32,

    /// The low-pass on the body rates, `IMU_GYRO_CUTOFF` at the step's rate: a second-order
    /// Butterworth's b0, b1, b2 and a1, a2 ([`crate::filters::lp2`]); (1, 0, 0), 0, 0 is none.
    pub gyro_b: Vec3,
    pub gyro_a1: f32,

    /// The attitude stage's gains (`MC_ROLL_P`, `MC_PITCH_P`, and `MC_YAW_P` over the yaw weight),
    /// the yaw weight (`MC_YAW_WEIGHT`), and the rate limits (`MC_*RATE_MAX`, rad/s).
    pub att_p: Vec3,
    pub yaw_weight: f32,
    pub rate_limit: Vec3,
    pub gyro_a2: f32,
    /// The reference model: its natural frequency (`MC_REF_W_N`, rad/s), its feed-forward's gain
    /// (`MC_REF_FF`) and limit (`MC_REF_FF_MAX`, rad/s; 0 is none).
    pub ref_omega_n: f32,
    pub ref_ff_gain: f32,
    pub ref_ff_max: f32,
    /// The root body's slot in an environment (a kernel reads its pose and velocity there).
    pub root: u32,

    /// Motors (the rows of the mix table), `MC_AIRMODE` (0 off, 1 roll and pitch, 2 with yaw), every
    /// how many steps the position stage runs (PX4's at 125 Hz of a 250 Hz step: 2), and whether the
    /// tilt is worked out without the vertical acceleration (`MPC_ACC_DECOUPLE`).
    pub motors: u32,
    pub airmode: u32,
    pub pos_every: u32,
    pub decouple: u32,

    /// The position stage: its gain on position (`MPC_XY_P` twice, `MPC_Z_P`), and on velocity
    /// (`MPC_XY_VEL_P_ACC`, `_I_ACC`, `_D_ACC` twice each, and `MPC_Z_VEL_*`).
    pub pos_p: Vec3,
    /// The thrust that hovers, 0 to 1 (`MPC_THR_HOVER`).
    pub hover_thrust: f32,
    pub vel_p: Vec3,
    pub thr_min: f32,
    pub vel_i: Vec3,
    pub thr_max: f32,
    pub vel_d: Vec3,
    /// Thrust kept for the horizontal when the vertical wants it all (`MPC_THR_XY_MARG`).
    pub thr_xy_margin: f32,
    /// Speed limits (m/s: `MPC_XY_VEL_MAX`, `MPC_Z_VEL_MAX_UP`, `MPC_Z_VEL_MAX_DN`) and the most
    /// tilt (rad: `MPC_TILTMAX_AIR`).
    pub lim_vel_horizontal: f32,
    pub lim_vel_up: f32,
    pub lim_vel_down: f32,
    pub lim_tilt: f32,
    /// The low-passes on the velocity (`MPC_VEL_LP`) and on its derivative (`MPC_VELD_LP`) at the
    /// position stage's rate, as alphas; 1 is none.
    pub vel_lp_alpha: f32,
    pub veld_lp_alpha: f32,
    /// PX4's release these laws and gains are from, as (major << 16) | (minor << 8) | patch, and
    /// the first four bytes of its commit.
    pub release: u32,
    pub commit: u32,
}

/// A motor's row of the mix (roll, pitch, yaw torque and thrust along the body's z to its command)
/// and its column of the effectiveness times the scale (what its command gives back): made on the
/// host by [`crate::host::mixer`].
#[repr(C)]
#[derive(Copy, Clone, Debug, Default, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct MotorMix {
    pub mix: Vec4,
    pub effect: Vec4,
}

/// What an environment is asked to fly: the host's (a policy's action, a test's sequence).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct Setpoint {
    /// [`ENTRY_ATTITUDE`]: the attitude asked (PX4's body axes to north, east, down).
    pub q: Quat,
    /// [`ENTRY_RATES`]: body rates (roll, pitch, yaw; rad/s). [`ENTRY_POSITION`]: a place north,
    /// east, down (m).
    pub v: Vec3,
    /// [`ENTRY_RATES`] and [`ENTRY_ATTITUDE`]: the thrust, 0 to 1.
    pub thrust: f32,
    /// [`ENTRY_POSITION`]: the heading (rad from north, clockwise seen from above).
    pub yaw: f32,
    pub entry: u32,
    /// Counted up each time a setpoint is given, even the same one again: PX4's attitude stage
    /// moves its reference when a setpoint arrives, by the time since the last
    /// (`mc_att_control_main.cpp:319` to `:334`), so when they arrive is part of what is asked.
    pub seq: u32,
    pub _pad: u32,
}

impl Setpoint {
    pub fn none() -> Setpoint {
        Setpoint { q: Quat::IDENTITY, v: Vec3::ZERO, thrust: 0.0, yaw: 0.0, entry: ENTRY_NONE, seq: 0, _pad: 0 }
    }
}

/// `CtrlState::flags`: the gyro's filters have a first sample; the reference model has a first
/// setpoint; the position stage has a first velocity; an attitude setpoint is waiting (from the
/// position stage, for the attitude stage).
pub const FLAG_STARTED: u32 = 1;
pub const FLAG_REF: u32 = 2;
pub const FLAG_POS: u32 = 4;
pub const FLAG_ATT_WAITING: u32 = 8;

/// An environment's controller state: integrators, filters, the reference model, what one stage
/// has handed the next, and the step count. All zero is a reset ([`CtrlState::reset`]).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct CtrlState {
    /// The rate stage's integral, and its yaw torque's low-pass.
    pub rate_int: Vec3,
    pub yaw_torque: f32,
    /// The gyro's low-pass (two delays) and the last filtered rate (for the derivative).
    pub gyro_d1: Vec3,
    pub ticks: u32,
    pub gyro_d2: Vec3,
    pub flags: u32,
    pub gyro_prev: Vec3,
    /// Time since allocation last said what it could not give, s.
    pub status_elapsed: f32,
    /// The angular acceleration's low-pass.
    pub dgyro: Vec3,
    /// The thrust the rate stage flies (0 to 1): its own setpoint's, or the attitude stage's.
    pub thrust_sp: f32,
    /// Which torque axes allocation could not give, upward and downward (1 or 0): held between
    /// its reports.
    pub sat_pos: Vec3,
    /// The thrust of the attitude setpoint in force.
    pub att_thrust: f32,
    pub sat_neg: Vec3,
    /// Time since the attitude stage last took a setpoint, s.
    pub since_att_sp: f32,
    /// The rate setpoint the attitude stage last made, for the rate stage's next step.
    pub rates_sp: Vec3,
    /// The setpoint's count last taken.
    pub seq: u32,
    /// The reference model: its attitude, its error-driven rate and its commanded rate.
    pub q_ref: Quat,
    pub omega_correction: Vec3,
    /// The yaw rate that goes with the waiting attitude setpoint.
    pub att_yawspeed: f32,
    pub omega_command: Vec3,
    /// The thrust that goes with the waiting attitude setpoint.
    pub att_waiting_thrust: f32,
    /// The attitude setpoint the position stage last made, waiting for the attitude stage.
    pub att_sp: Quat,
    /// The position stage: its velocity integral and its filters.
    pub vel_int: Vec3,
    /// Time since the position stage last ran, s.
    pub since_pos: f32,
    pub vel_lp: Vec3,
    pub _pad0: f32,
    pub veld_lp: Vec3,
    pub _pad1: f32,
}

impl CtrlState {
    /// A controller that has done nothing yet, flying `thrust` (0 to 1) with no rate asked until
    /// its first setpoint is taken: an episode's start in the air at a hover.
    pub fn reset(thrust: f32) -> CtrlState {
        CtrlState {
            rate_int: Vec3::ZERO,
            yaw_torque: 0.0,
            gyro_d1: Vec3::ZERO,
            ticks: 0,
            gyro_d2: Vec3::ZERO,
            flags: 0,
            gyro_prev: Vec3::ZERO,
            status_elapsed: 0.0,
            dgyro: Vec3::ZERO,
            thrust_sp: thrust,
            sat_pos: Vec3::ZERO,
            att_thrust: thrust,
            sat_neg: Vec3::ZERO,
            since_att_sp: 0.0,
            rates_sp: Vec3::ZERO,
            seq: 0,
            q_ref: Quat::IDENTITY,
            omega_correction: Vec3::ZERO,
            att_yawspeed: 0.0,
            omega_command: Vec3::ZERO,
            att_waiting_thrust: thrust,
            att_sp: Quat::IDENTITY,
            vel_int: Vec3::ZERO,
            since_pos: 0.0,
            vel_lp: Vec3::ZERO,
            _pad0: 0.0,
            veld_lp: Vec3::ZERO,
            _pad1: 0.0,
        }
    }
}

impl Default for CtrlState {
    fn default() -> CtrlState {
        CtrlState::reset(0.0)
    }
}

/// A body as nexus has it: its rotation (its own axes to the world's), its place, the velocity of
/// its centre of mass and its angular velocity, all in the world's axes.
#[derive(Copy, Clone, Debug, PartialEq)]
pub struct BodyState {
    pub rotation: Quat,
    pub position: Vec3,
    pub linvel: Vec3,
    pub angvel: Vec3,
}

/// A body in PX4's frames: what the cascade is fed, in place of PX4's estimator (the true state;
/// a noise or a delay is the caller's to add before).
#[derive(Copy, Clone, Debug, PartialEq)]
pub struct Px4State {
    /// The body's axes (x forward, y right, z down) to north, east, down.
    pub q: Quat,
    /// Body rates: roll, pitch, yaw, rad/s.
    pub rates: Vec3,
    /// North, east, down: m and m/s.
    pub position: Vec3,
    pub velocity: Vec3,
}

impl Px4State {
    /// A nexus body turned into PX4's frames by the parameters' two rotations.
    pub fn of(body: &BodyState, params: &CtrlParams) -> Px4State {
        let q = (params.world_to_ned * body.rotation * params.body_to_frd.conjugate()).normalize();
        Px4State {
            q,
            rates: params.body_to_frd * (body.rotation.conjugate() * body.angvel),
            position: params.world_to_ned * body.position,
            velocity: params.world_to_ned * body.linvel,
        }
    }
}
