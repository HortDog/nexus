//! The host's side: the parameters made from PX4's own values, the mix made from the rotors, and a
//! CPU caller of the cascade. Not compiled for a GPU.

use crate::filters::{alpha_coefficient, lp2_coefficients};
use crate::types::{BodyState, CtrlParams, CtrlState, MAX_MOTORS, Setpoint};
use glamx::{Quat, Vec3, Vec4};

/// PX4's parameters that the cascade reads, by PX4's names (lower case) and in PX4's units
/// (degrees where PX4 has degrees). [`params`] does to them what PX4's modules do when they read
/// their parameters.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Gains {
    pub mc_rollrate_k: f32,
    pub mc_rollrate_p: f32,
    pub mc_rollrate_i: f32,
    pub mc_rollrate_d: f32,
    pub mc_rollrate_ff: f32,
    pub mc_pitchrate_k: f32,
    pub mc_pitchrate_p: f32,
    pub mc_pitchrate_i: f32,
    pub mc_pitchrate_d: f32,
    pub mc_pitchrate_ff: f32,
    pub mc_yawrate_k: f32,
    pub mc_yawrate_p: f32,
    pub mc_yawrate_i: f32,
    pub mc_yawrate_d: f32,
    pub mc_yawrate_ff: f32,
    pub mc_rr_int_lim: f32,
    pub mc_pr_int_lim: f32,
    pub mc_yr_int_lim: f32,
    /// Hz.
    pub mc_yaw_tq_cutoff: f32,
    pub imu_gyro_cutoff: f32,
    pub imu_dgyro_cutoff: f32,
    pub mc_roll_p: f32,
    pub mc_pitch_p: f32,
    pub mc_yaw_p: f32,
    pub mc_yaw_weight: f32,
    /// Degrees a second.
    pub mc_rollrate_max: f32,
    pub mc_pitchrate_max: f32,
    pub mc_yawrate_max: f32,
    /// rad/s.
    pub mc_ref_w_n: f32,
    pub mc_ref_ff: f32,
    /// Degrees a second.
    pub mc_ref_ff_max: f32,
    pub mc_airmode: u32,
    pub mpc_xy_p: f32,
    pub mpc_z_p: f32,
    pub mpc_xy_vel_p_acc: f32,
    pub mpc_xy_vel_i_acc: f32,
    pub mpc_xy_vel_d_acc: f32,
    pub mpc_z_vel_p_acc: f32,
    pub mpc_z_vel_i_acc: f32,
    pub mpc_z_vel_d_acc: f32,
    /// m/s.
    pub mpc_xy_vel_max: f32,
    pub mpc_z_vel_max_up: f32,
    pub mpc_z_vel_max_dn: f32,
    /// Degrees.
    pub mpc_tiltmax_air: f32,
    pub mpc_thr_min: f32,
    pub mpc_thr_max: f32,
    pub mpc_thr_hover: f32,
    pub mpc_thr_xy_marg: f32,
    pub mpc_acc_decouple: u32,
    /// Hz; 0 is none.
    pub mpc_vel_lp: f32,
    pub mpc_veld_lp: f32,
    /// PX4's release these are from (major, minor, patch) and the first four bytes of its commit.
    pub release: [u8; 3],
    pub commit: u32,
}

impl Gains {
    /// PX4 v1.18.0's own defaults for a multicopter (its `rc.mc_defaults`), with a hover thrust of
    /// 0.5: for this crate's tests. A vehicle's are read from PX4 on its airframe.
    pub fn px4_defaults() -> Gains {
        Gains {
            mc_rollrate_k: 1.0,
            mc_rollrate_p: 0.15,
            mc_rollrate_i: 0.2,
            mc_rollrate_d: 0.003,
            mc_rollrate_ff: 0.0,
            mc_pitchrate_k: 1.0,
            mc_pitchrate_p: 0.15,
            mc_pitchrate_i: 0.2,
            mc_pitchrate_d: 0.003,
            mc_pitchrate_ff: 0.0,
            mc_yawrate_k: 1.0,
            mc_yawrate_p: 0.2,
            mc_yawrate_i: 0.1,
            mc_yawrate_d: 0.0,
            mc_yawrate_ff: 0.0,
            mc_rr_int_lim: 0.3,
            mc_pr_int_lim: 0.3,
            mc_yr_int_lim: 0.3,
            mc_yaw_tq_cutoff: 2.0,
            imu_gyro_cutoff: 40.0,
            imu_dgyro_cutoff: 20.0,
            mc_roll_p: 4.0,
            mc_pitch_p: 4.0,
            mc_yaw_p: 2.8,
            mc_yaw_weight: 0.4,
            mc_rollrate_max: 220.0,
            mc_pitchrate_max: 220.0,
            mc_yawrate_max: 200.0,
            mc_ref_w_n: 50.0,
            mc_ref_ff: 0.0,
            mc_ref_ff_max: 100.0,
            mc_airmode: 0,
            mpc_xy_p: 0.95,
            mpc_z_p: 1.0,
            mpc_xy_vel_p_acc: 1.8,
            mpc_xy_vel_i_acc: 0.4,
            mpc_xy_vel_d_acc: 0.2,
            mpc_z_vel_p_acc: 4.0,
            mpc_z_vel_i_acc: 2.0,
            mpc_z_vel_d_acc: 0.0,
            mpc_xy_vel_max: 12.0,
            mpc_z_vel_max_up: 3.0,
            mpc_z_vel_max_dn: 1.5,
            mpc_tiltmax_air: 45.0,
            mpc_thr_min: 0.12,
            mpc_thr_max: 1.0,
            mpc_thr_hover: 0.5,
            mpc_thr_xy_marg: 0.3,
            mpc_acc_decouple: 1,
            mpc_vel_lp: 0.0,
            mpc_veld_lp: 5.0,
            release: [1, 18, 0],
            commit: 0x935a_ddf1,
        }
    }
}

/// How often PX4's position stage runs: on its estimator's local position, every 8 ms
/// (Sighthound's docs/aero/F3.md, 3.1: 125 Hz measured), s.
pub const POSITION_PERIOD: f32 = 0.008;
/// The least time between allocation's reports of what it could not give (`ControlAllocator.cpp:466`), s.
pub const STATUS_PERIOD: f32 = 0.005;

/// The cascade's parameters for a step of `dt` seconds, from PX4's values: what PX4's modules make
/// of their parameters (`MulticopterRateControl::parameters_updated`,
/// `MulticopterAttitudeControl::parameters_updated`, `AttitudeControl::setProportionalGain`,
/// `MulticopterPositionControl::parameters_update`, `VehicleAngularVelocity::ResetFilters`), with
/// the two rotations that take nexus's axes to PX4's.
pub fn params(g: &Gains, dt: f32, body_to_frd: Quat, world_to_ned: Quat, motors: u32) -> CtrlParams {
    let rad = core::f32::consts::PI / 180.0;
    let k = Vec3::new(g.mc_rollrate_k, g.mc_pitchrate_k, g.mc_yawrate_k);
    let (gyro_b, gyro_a1, gyro_a2) = lp2_coefficients(1.0 / dt, g.imu_gyro_cutoff);
    let yaw_weight = g.mc_yaw_weight.clamp(0.0, 1.0);
    let pos_every = (POSITION_PERIOD / dt).round().max(1.0) as u32;
    let pos_rate = 1.0 / (pos_every as f32 * dt);
    let lp = |cutoff: f32| if cutoff > 0.0 { alpha_coefficient(pos_rate, cutoff).unwrap_or(1.0) } else { 1.0 };
    CtrlParams {
        body_to_frd,
        world_to_ned,
        rate_p: k * Vec3::new(g.mc_rollrate_p, g.mc_pitchrate_p, g.mc_yawrate_p),
        yaw_torque_tc: if g.mc_yaw_tq_cutoff > crate::EPS { 1.0 / (core::f32::consts::TAU * g.mc_yaw_tq_cutoff) } else { 0.0 },
        rate_i: k * Vec3::new(g.mc_rollrate_i, g.mc_pitchrate_i, g.mc_yawrate_i),
        dgyro_alpha: if g.imu_dgyro_cutoff > 0.0 { alpha_coefficient(1.0 / dt, g.imu_dgyro_cutoff).unwrap_or(1.0) } else { 1.0 },
        rate_d: k * Vec3::new(g.mc_rollrate_d, g.mc_pitchrate_d, g.mc_yawrate_d),
        dt,
        rate_ff: Vec3::new(g.mc_rollrate_ff, g.mc_pitchrate_ff, g.mc_yawrate_ff),
        status_period: STATUS_PERIOD,
        rate_int_lim: Vec3::new(g.mc_rr_int_lim, g.mc_pr_int_lim, g.mc_yr_int_lim),
        _pad0: 0.0,
        gyro_b,
        gyro_a1,
        // The yaw gain is divided by the yaw weight, which the law multiplies the yaw error by.
        att_p: Vec3::new(g.mc_roll_p, g.mc_pitch_p, if yaw_weight > 1.0e-4 { g.mc_yaw_p / yaw_weight } else { g.mc_yaw_p }),
        yaw_weight,
        rate_limit: Vec3::new(g.mc_rollrate_max, g.mc_pitchrate_max, g.mc_yawrate_max) * rad,
        gyro_a2,
        ref_omega_n: g.mc_ref_w_n,
        ref_ff_gain: g.mc_ref_ff,
        ref_ff_max: g.mc_ref_ff_max * rad,
        root: 0,
        motors,
        airmode: g.mc_airmode,
        pos_every,
        decouple: g.mpc_acc_decouple,
        pos_p: Vec3::new(g.mpc_xy_p, g.mpc_xy_p, g.mpc_z_p),
        hover_thrust: g.mpc_thr_hover,
        vel_p: Vec3::new(g.mpc_xy_vel_p_acc, g.mpc_xy_vel_p_acc, g.mpc_z_vel_p_acc),
        thr_min: g.mpc_thr_min,
        vel_i: Vec3::new(g.mpc_xy_vel_i_acc, g.mpc_xy_vel_i_acc, g.mpc_z_vel_i_acc),
        thr_max: g.mpc_thr_max,
        vel_d: Vec3::new(g.mpc_xy_vel_d_acc, g.mpc_xy_vel_d_acc, g.mpc_z_vel_d_acc),
        thr_xy_margin: g.mpc_thr_xy_marg,
        lim_vel_horizontal: g.mpc_xy_vel_max,
        lim_vel_up: g.mpc_z_vel_max_up,
        lim_vel_down: g.mpc_z_vel_max_dn,
        lim_tilt: g.mpc_tiltmax_air * rad,
        vel_lp_alpha: lp(g.mpc_vel_lp),
        veld_lp_alpha: lp(g.mpc_veld_lp),
        release: (g.release[0] as u32) << 16 | (g.release[1] as u32) << 8 | g.release[2] as u32,
        commit: g.commit,
    }
}

/// A rotor as PX4's allocation is told of it (`CA_ROTORn_PX`, `_PY`, `_PZ`, `_CT`, `_KM`): its
/// place from the centre of mass in PX4's body axes (m), its thrust coefficient, and its moment
/// ratio (its torque over its thrust; positive for one turning anticlockwise seen from above).
/// It pushes up (PX4's multirotor: `AxisConfiguration::FixedUpwards`).
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Rotor {
    pub position: [f32; 3],
    pub thrust_coef: f32,
    pub moment_ratio: f32,
}

type M = Vec<Vec<f32>>;

fn zeros(r: usize, c: usize) -> M {
    vec![vec![0.0; c]; r]
}

fn mul(a: &M, b: &M) -> M {
    let mut out = zeros(a.len(), b[0].len());
    for i in 0..a.len() {
        for j in 0..b[0].len() {
            let mut sum = 0.0;
            for (k, bk) in b.iter().enumerate() {
                sum += a[i][k] * bk[j];
            }
            out[i][j] = sum;
        }
    }
    out
}

fn transpose(a: &M) -> M {
    let mut out = zeros(a[0].len(), a.len());
    for i in 0..a.len() {
        for j in 0..a[0].len() {
            out[j][i] = a[i][j];
        }
    }
    out
}

/// The Cholesky factor of a symmetric matrix that need not be of full rank, and its rank
/// (`fullRankCholesky`, `matrix/PseudoInverse.hpp`).
fn full_rank_cholesky(a: &M) -> (M, usize) {
    let n = a.len();
    let diag_max = (0..n).map(|i| a[i][i]).fold(f32::MIN, f32::max);
    let tol = n as f32 * f32::EPSILON * diag_max;
    let mut l = zeros(n, n);
    let mut r = 0;
    for k in 0..n {
        for i in k..n {
            let mut ll = 0.0;
            for j in 0..r {
                ll += l[i][j] * l[k][j];
            }
            l[i][r] = a[i][k] - ll;
        }
        if l[k][r] > tol {
            l[k][r] = l[k][r].sqrt();
            for i in k + 1..n {
                l[i][r] /= l[k][r];
            }
            r += 1;
        }
    }
    (l, r)
}

/// The inverse of the leading `rank` by `rank` block of `a`, by LU with a row swap where a pivot
/// is 0 (`inv(A, X, rank)`, `matrix/SquareMatrix.hpp`); the rest of the result is 0.
fn inverse_leading(a: &M, rank: usize) -> Option<M> {
    let n = a.len();
    let mut u = a.clone();
    let mut l = zeros(n, n);
    let mut p = zeros(n, n);
    for i in 0..n {
        l[i][i] = 1.0;
        p[i][i] = 1.0;
    }
    for k in 0..rank {
        if u[k][k].abs() < f32::EPSILON {
            for i in k + 1..rank {
                if u[i][k].abs() > f32::EPSILON {
                    u.swap(i, k);
                    p.swap(i, k);
                    l.swap(i, k);
                    for row in l.iter_mut() {
                        row.swap(i, k);
                    }
                    break;
                }
            }
        }
        if u[k][k].abs() < f32::EPSILON {
            return None;
        }
        for i in k + 1..rank {
            l[i][k] = u[i][k] / u[k][k];
            for c in k..rank {
                u[i][c] -= l[i][k] * u[k][c];
            }
        }
    }
    for c in 0..rank {
        for i in 0..rank {
            for j in 0..i {
                p[i][c] -= l[i][j] * p[j][c];
            }
        }
    }
    for c in 0..rank {
        for k in 0..rank {
            let i = rank - 1 - k;
            for j in i + 1..rank {
                p[i][c] -= u[i][j] * p[j][c];
            }
            p[i][c] /= u[i][i];
        }
    }
    let mut out = zeros(n, n);
    for i in 0..rank {
        for j in 0..rank {
            out[i][j] = p[i][j];
        }
    }
    Some(out)
}

/// The Moore-Penrose inverse of a 6 by n matrix (`geninv`, the branch for no more rows than
/// columns, which is the one PX4 takes: its effectiveness matrix is 6 by 16).
fn geninv(g: &M) -> M {
    let gt = transpose(g);
    let a = mul(g, &gt);
    let (l, rank) = full_rank_cholesky(&a);
    let lt = transpose(&l);
    let a = mul(&lt, &l);
    let Some(x) = inverse_leading(&a, rank) else {
        return zeros(g[0].len(), g.len());
    };
    let a = mul(&mul(&x, &x), &lt);
    mul(&gt, &mul(&l, &a))
}

/// Each motor's row of the mix and its column of the effectiveness times the scale, for rotors
/// that push up: PX4's effectiveness matrix (`ActuatorEffectivenessRotors::computeEffectivenessMatrix`),
/// its pseudo-inverse, and the scaling that makes a unit of roll, pitch, yaw or thrust a unit of
/// command (`ControlAllocationPseudoInverse::updateControlAllocationMatrixScale`,
/// `normalizeControlAllocationMatrix`, with roll, pitch and yaw normalised as a multirotor asks).
pub fn mixer(rotors: &[Rotor]) -> ([Vec4; MAX_MOTORS], [Vec4; MAX_MOTORS]) {
    assert!(rotors.len() <= MAX_MOTORS, "at most {MAX_MOTORS} motors");
    // PX4's matrix has 16 columns, the unused ones 0.
    const COLS: usize = 16;
    let n = rotors.len();
    let mut e = zeros(6, COLS);
    for (i, r) in rotors.iter().enumerate() {
        let (ct, km) = (r.thrust_coef, r.moment_ratio);
        if ct.abs() < f32::EPSILON {
            continue;
        }
        // The axis is (0, 0, -1): the thrust ct x axis, the moment ct (position x axis) - ct km axis.
        let (px, py) = (r.position[0], r.position[1]);
        e[0][i] = ct * -py;
        e[1][i] = ct * px;
        e[2][i] = ct * km;
        e[5][i] = -ct;
    }
    let mut mix = geninv(&e);

    // The scale: roll and pitch alike, yaw apart, thrust by the mean of its column.
    let col_sq = |m: &M, c: usize| (0..COLS).map(|i| m[i][c] * m[i][c]).sum::<f32>();
    let count = |m: &M, c: usize, over: f32| (0..n).filter(|i| m[*i][c].abs() > over).count();
    let mut scale = [1.0f32; 6];
    let norm = |m: &M, c: usize| {
        let k = count(m, c, 1.0e-3);
        if k > 0 { (col_sq(m, c) / (k as f32 / 2.0)).sqrt() } else { 1.0 }
    };
    scale[0] = norm(&mix, 0).max(norm(&mix, 1));
    scale[1] = scale[0];
    scale[2] = (0..COLS).map(|i| mix[i][2]).fold(f32::MIN, f32::max);
    scale[5] = 1.0;
    for axis in (0..3).rev() {
        let k = count(&mix, 3 + axis, f32::EPSILON);
        let sum: f32 = (0..n).map(|i| mix[i][3 + axis].abs()).sum();
        scale[3 + axis] = if k > 0 { sum / k as f32 } else { scale[5] };
    }
    for row in mix.iter_mut() {
        if scale[0] > f32::EPSILON {
            row[0] /= scale[0];
            row[1] /= scale[1];
        }
        if scale[2] > f32::EPSILON {
            row[2] /= scale[2];
        }
        if scale[3] > f32::EPSILON {
            row[3] /= scale[3];
            row[4] /= scale[4];
            row[5] /= scale[5];
        }
        for x in row.iter_mut() {
            if x.abs() < 1.0e-3 {
                *x = 0.0;
            }
        }
    }
    let mut rows = [Vec4::ZERO; MAX_MOTORS];
    let mut effect = [Vec4::ZERO; MAX_MOTORS];
    for i in 0..n {
        rows[i] = Vec4::new(mix[i][0], mix[i][1], mix[i][2], mix[i][5]);
        effect[i] = Vec4::new(e[0][i] * scale[0], e[1][i] * scale[1], e[2][i] * scale[2], e[5][i] * scale[5]);
    }
    (rows, effect)
}

/// A fixed wing's control surface as PX4's allocation is told of it (`CA_SV_CSn_TRQ_R`, `_TRQ_P`,
/// `_TRQ_Y`): the roll, pitch and yaw torque a unit of its command gives.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Surface {
    pub torque: [f32; 3],
}

/// PX4's fixed-wing parameters that the attitude and rate stages read, by PX4's names and in its
/// units. [`fw_params`] does to them what PX4's modules do.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct FwGains {
    /// s.
    pub fw_r_tc: f32,
    pub fw_p_tc: f32,
    /// Degrees a second.
    pub fw_r_rmax: f32,
    pub fw_p_rmax_pos: f32,
    pub fw_p_rmax_neg: f32,
    pub fw_y_rmax: f32,
    pub fw_rr_p: f32,
    pub fw_rr_i: f32,
    pub fw_rr_d: f32,
    pub fw_rr_ff: f32,
    pub fw_rr_imax: f32,
    pub fw_pr_p: f32,
    pub fw_pr_i: f32,
    pub fw_pr_d: f32,
    pub fw_pr_ff: f32,
    pub fw_pr_imax: f32,
    pub fw_yr_p: f32,
    pub fw_yr_i: f32,
    pub fw_yr_d: f32,
    pub fw_yr_ff: f32,
    pub fw_yr_imax: f32,
    /// m/s.
    pub fw_airspd_stall: f32,
    pub fw_airspd_min: f32,
    pub fw_airspd_trim: f32,
    pub fw_airspd_max: f32,
    pub fw_arsp_scale_en: bool,
    pub trim_roll: f32,
    pub trim_pitch: f32,
    pub trim_yaw: f32,
    pub fw_dtrim_r_vmin: f32,
    pub fw_dtrim_p_vmin: f32,
    pub fw_dtrim_y_vmin: f32,
    pub fw_dtrim_r_vmax: f32,
    pub fw_dtrim_p_vmax: f32,
    pub fw_dtrim_y_vmax: f32,
    pub fw_rll_to_yaw_ff: f32,
    pub fw_gc_en: bool,
    pub fw_gc_gain_min: f32,
    /// Hz.
    pub imu_gyro_cutoff: f32,
    pub imu_dgyro_cutoff: f32,
    /// The height and course control's.
    pub path: FwPathGains,
}

/// PX4's parameters for a fixed wing's height and course control, by their names (degrees where
/// PX4's are), with the air's density where it flies.
#[derive(Copy, Clone, Debug, PartialEq)]
pub struct FwPathGains {
    pub npfg_period: f32,
    pub npfg_damping: f32,
    pub npfg_lb_period: bool,
    pub npfg_ub_period: bool,
    pub npfg_roll_tc: f32,
    pub npfg_period_sf: f32,
    pub fw_r_lim: f32,
    pub fw_pn_r_slew_max: f32,
    pub fw_gnd_spd_min: f32,
    pub fw_thr_trim: f32,
    pub fw_thr_aspd_min: f32,
    pub fw_thr_aspd_max: f32,
    pub fw_thr_min: f32,
    pub fw_thr_max: f32,
    pub fw_t_clmb_max: f32,
    pub fw_t_sink_max: f32,
    pub fw_t_sink_min: f32,
    pub fw_t_clmb_r_sp: f32,
    pub fw_t_sink_r_sp: f32,
    pub fw_t_vert_acc: f32,
    pub fw_t_alt_tc: f32,
    pub fw_t_hrate_ff: f32,
    pub fw_t_tas_tc: f32,
    pub fw_t_spdweight: f32,
    pub fw_t_ptch_damp: f32,
    pub fw_t_i_gain_pit: f32,
    pub fw_t_seb_r_ff: f32,
    pub fw_t_thr_damping: f32,
    pub fw_t_thr_integ: f32,
    pub fw_thr_slew_max: f32,
    pub fw_t_ste_r_tc: f32,
    pub fw_t_rll2thr: f32,
    pub fw_t_f_alt_err: f32,
    pub fw_p_lim_min: f32,
    pub fw_p_lim_max: f32,
    pub fw_psp_off: f32,
    pub weight_base: f32,
    pub weight_gross: f32,
    /// The air's density as PX4 has it from its barometer and temperature, kg/m^3.
    pub rho: f32,
    /// The stage runs every this many steps (2: PX4's local position at 125 Hz of a 250 Hz step).
    pub every: u32,
}

impl FwPathGains {
    /// PX4 v1.18.0's defaults (`fw_lat_long_params.yaml`, `fw_mode_manager_params.yaml`,
    /// `performance_model_params.yaml`), at sea level.
    pub fn px4_defaults() -> FwPathGains {
        FwPathGains {
            npfg_period: 10.0,
            npfg_damping: 0.7,
            npfg_lb_period: true,
            npfg_ub_period: true,
            npfg_roll_tc: 0.5,
            npfg_period_sf: 1.5,
            fw_r_lim: 50.0,
            fw_pn_r_slew_max: 90.0,
            fw_gnd_spd_min: 5.0,
            fw_thr_trim: 0.6,
            fw_thr_aspd_min: 0.0,
            fw_thr_aspd_max: 0.0,
            fw_thr_min: 0.0,
            fw_thr_max: 1.0,
            fw_t_clmb_max: 5.0,
            fw_t_sink_max: 5.0,
            fw_t_sink_min: 2.0,
            fw_t_clmb_r_sp: 3.0,
            fw_t_sink_r_sp: 2.0,
            fw_t_vert_acc: 7.0,
            fw_t_alt_tc: 5.0,
            fw_t_hrate_ff: 0.5,
            fw_t_tas_tc: 5.0,
            fw_t_spdweight: 1.0,
            fw_t_ptch_damp: 0.1,
            fw_t_i_gain_pit: 0.1,
            fw_t_seb_r_ff: 1.0,
            fw_t_thr_damping: 0.05,
            fw_t_thr_integ: 0.02,
            fw_thr_slew_max: 0.0,
            fw_t_ste_r_tc: 0.4,
            fw_t_rll2thr: 15.0,
            fw_t_f_alt_err: -1.0,
            fw_p_lim_min: -30.0,
            fw_p_lim_max: 30.0,
            fw_psp_off: 0.0,
            weight_base: -1.0,
            weight_gross: -1.0,
            rho: 1.225,
            every: 2,
        }
    }
}

/// The path stage's parameters from PX4's values (`FwLateralLongitudinalControl::parameters_update`,
/// `FixedWingModeManager::parameters_update`, `PerformanceModel`), with the airspeeds `g` has.
pub fn fw_path_params(g: &FwGains) -> crate::fw_path::FwPathParams {
    let rad = core::f32::consts::PI / 180.0;
    let q = &g.path;
    // `getWeightRatio`.
    let weight_ratio = if q.weight_base > f32::EPSILON && q.weight_gross > f32::EPSILON { (q.weight_gross / q.weight_base).clamp(0.5, 2.0) } else { 1.0 };
    // `sanitiseAirDensity`, `getAirDensityThrottleScale`: sea level's 1.225 and 11 km's 0.3639.
    let rho = q.rho.max(0.3639);
    let eas2tas = (1.225 / rho).sqrt();
    let damping = q.npfg_damping.clamp(1.0e-6, 1.0);
    let period = q.npfg_period.max(1.0e-6);
    crate::fw_path::FwPathParams {
        npfg_period: period,
        npfg_damping: damping,
        npfg_roll_tc: q.npfg_roll_tc,
        npfg_period_sf: q.npfg_period_sf,
        npfg_lb: q.npfg_lb_period as u32,
        npfg_ub: q.npfg_ub_period as u32,
        // The heading controller takes the parameters as they are (`setPGainFromPeriodAndDamping`).
        heading_p: 4.0 * core::f32::consts::PI * q.npfg_damping / q.npfg_period.max(f32::EPSILON),
        lateral_accel_max: (q.fw_r_lim * rad).tan() * crate::ONE_G,
        roll_slew: q.fw_pn_r_slew_max * rad,
        gnd_spd_min: q.fw_gnd_spd_min,
        // The airspeed selector's ratio is held within 0.9 and 2 (`updateAirspeed`).
        eas2tas: eas2tas.clamp(0.9, 2.0),
        throttle_density_scale: eas2tas.clamp(1.0, (1.225f32 / 0.3639).sqrt()),
        airspeed_min: g.fw_airspd_min,
        airspeed_trim: g.fw_airspd_trim,
        airspeed_max: g.fw_airspd_max,
        weight_ratio,
        thr_trim: q.fw_thr_trim,
        thr_aspd_min: q.fw_thr_aspd_min,
        thr_aspd_max: q.fw_thr_aspd_max,
        thr_min: q.fw_thr_min,
        thr_max: q.fw_thr_max,
        max_climb: q.fw_t_clmb_max / weight_ratio,
        max_sink: q.fw_t_sink_max,
        min_sink: q.fw_t_sink_min * (weight_ratio * 1.225 / rho).sqrt(),
        climb_target: q.fw_t_clmb_r_sp,
        sink_target: q.fw_t_sink_r_sp,
        vert_acc: q.fw_t_vert_acc,
        alt_error_gain: 1.0 / q.fw_t_alt_tc.max(0.1),
        alt_rate_ff: q.fw_t_hrate_ff,
        tas_error_gain: 1.0 / q.fw_t_tas_tc.max(0.1),
        speed_weight: q.fw_t_spdweight,
        pitch_damp: q.fw_t_ptch_damp,
        integ_pitch: q.fw_t_i_gain_pit,
        seb_rate_ff: q.fw_t_seb_r_ff,
        thr_damp: q.fw_t_thr_damping,
        integ_thr: q.fw_t_thr_integ,
        thr_slew: q.fw_thr_slew_max,
        ste_rate_tc: q.fw_t_ste_r_tc,
        load_factor_correction: q.fw_t_rll2thr,
        fast_alt_err: q.fw_t_f_alt_err,
        pitch_min: q.fw_p_lim_min * rad,
        pitch_max: q.fw_p_lim_max * rad,
        psp_off: q.fw_psp_off * rad,
        every: q.every.max(1),
        _pad0: 0,
        _pad1: 0,
        _pad2: 0,
        _pad3: 0,
    }
}

impl FwGains {
    /// PX4 v1.18.0's fixed-wing defaults (`fw_att_control_params.yaml`, `fw_rate_control_params.yaml`,
    /// the airspeeds' from `fw_performance_model`): a 15 m/s aeroplane's airspeeds.
    pub fn px4_defaults() -> FwGains {
        FwGains {
            fw_r_tc: 0.4,
            fw_p_tc: 0.4,
            fw_r_rmax: 70.0,
            fw_p_rmax_pos: 60.0,
            fw_p_rmax_neg: 60.0,
            fw_y_rmax: 50.0,
            fw_rr_p: 0.05,
            fw_rr_i: 0.1,
            fw_rr_d: 0.0,
            fw_rr_ff: 0.5,
            fw_rr_imax: 0.2,
            fw_pr_p: 0.08,
            fw_pr_i: 0.1,
            fw_pr_d: 0.0,
            fw_pr_ff: 0.5,
            fw_pr_imax: 0.4,
            fw_yr_p: 0.05,
            fw_yr_i: 0.1,
            fw_yr_d: 0.0,
            fw_yr_ff: 0.3,
            fw_yr_imax: 0.2,
            fw_airspd_stall: 7.0,
            fw_airspd_min: 10.0,
            fw_airspd_trim: 15.0,
            fw_airspd_max: 20.0,
            fw_arsp_scale_en: true,
            trim_roll: 0.0,
            trim_pitch: 0.0,
            trim_yaw: 0.0,
            fw_dtrim_r_vmin: 0.0,
            fw_dtrim_p_vmin: 0.0,
            fw_dtrim_y_vmin: 0.0,
            fw_dtrim_r_vmax: 0.0,
            fw_dtrim_p_vmax: 0.0,
            fw_dtrim_y_vmax: 0.0,
            fw_rll_to_yaw_ff: 0.0,
            fw_gc_en: true,
            fw_gc_gain_min: 0.3,
            imu_gyro_cutoff: 40.0,
            imu_dgyro_cutoff: 20.0,
            path: FwPathGains::px4_defaults(),
        }
    }
}

/// The fixed-wing laws' parameters for a step of `dt` seconds from PX4's values
/// (`FixedwingAttitudeControl::parameters_update`, `FixedwingRateControl::parameters_update`,
/// `VehicleAngularVelocity::ResetFilters`).
pub fn fw_params(g: &FwGains, dt: f32, body_to_frd: Quat, world_to_ned: Quat, actuators: u32) -> crate::fixed_wing::FwParams {
    let rad = core::f32::consts::PI / 180.0;
    let (gyro_b, gyro_a1, gyro_a2) = lp2_coefficients(1.0 / dt, g.imu_gyro_cutoff);
    crate::fixed_wing::FwParams {
        att_p: Vec3::new(1.0 / g.fw_r_tc.max(0.01), 1.0 / g.fw_p_tc.max(0.01), 1.0),
        roll_rate_max: g.fw_r_rmax * rad,
        pitch_rate_max_pos: g.fw_p_rmax_pos * rad,
        pitch_rate_max_neg: g.fw_p_rmax_neg * rad,
        yaw_rate_max: g.fw_y_rmax * rad,
        rate_p: Vec3::new(g.fw_rr_p, g.fw_pr_p, g.fw_yr_p),
        rate_i: Vec3::new(g.fw_rr_i, g.fw_pr_i, g.fw_yr_i),
        rate_d: Vec3::new(g.fw_rr_d, g.fw_pr_d, g.fw_yr_d),
        rate_ff: Vec3::new(g.fw_rr_ff, g.fw_pr_ff, g.fw_yr_ff),
        rate_int_lim: Vec3::new(g.fw_rr_imax, g.fw_pr_imax, g.fw_yr_imax),
        airspeed_stall: g.fw_airspd_stall,
        airspeed_min: g.fw_airspd_min,
        airspeed_trim: g.fw_airspd_trim,
        airspeed_max: g.fw_airspd_max,
        airspeed_scaling: g.fw_arsp_scale_en as u32,
        // `_kAirspeedFilterTimeConstant` (`FixedwingRateControl.hpp:141`).
        airspeed_tc: 1.0,
        trim: Vec3::new(g.trim_roll, g.trim_pitch, g.trim_yaw),
        dtrim_vmin: Vec3::new(g.fw_dtrim_r_vmin, g.fw_dtrim_p_vmin, g.fw_dtrim_y_vmin),
        dtrim_vmax: Vec3::new(g.fw_dtrim_r_vmax, g.fw_dtrim_p_vmax, g.fw_dtrim_y_vmax),
        roll_to_yaw_ff: g.fw_rll_to_yaw_ff,
        gain_compression: g.fw_gc_en as u32,
        gain_min: g.fw_gc_gain_min,
        gyro_b,
        gyro_a1,
        gyro_a2,
        dgyro_alpha: if g.imu_dgyro_cutoff > 0.0 { alpha_coefficient(1.0 / dt, g.imu_dgyro_cutoff).unwrap_or(1.0) } else { 1.0 },
        dt,
        actuators,
        body_to_frd,
        world_to_ned,
        root: 0,
        _pad0: 0,
        _pad1: 0,
        _pad2: 0,
        path: fw_path_params(g),
    }
}

/// Each actuator's row of the mix and its limits for a fixed wing of `motors` motors pulling
/// forward and `surfaces` control surfaces: PX4's effectiveness matrix (a motor is thrust along x
/// and no torque: `enablePropellerTorque(false)`; a surface is its torques), its pseudo-inverse,
/// and the thrust's scale (`updateControlAllocationMatrixScale` with roll, pitch and yaw not
/// normalised, as PX4's default is and its fixed wing's). PX4's order: the motors, then the
/// surfaces.
pub fn fw_mixer(motors: usize, surfaces: &[Surface]) -> ([Vec4; MAX_MOTORS], [Vec4; MAX_MOTORS]) {
    let n = motors + surfaces.len();
    assert!(n <= MAX_MOTORS, "at most {MAX_MOTORS} actuators");
    const COLS: usize = 16;
    let mut e = zeros(6, COLS);
    // A motor is thrust along x. The thrust coefficient's size goes out in the scale: 1 here.
    for thrust in e[3].iter_mut().take(motors) {
        *thrust = 1.0;
    }
    for (i, s) in surfaces.iter().enumerate() {
        for axis in 0..3 {
            e[axis][motors + i] = s.torque[axis];
        }
    }
    let mut mix = geninv(&e);
    // The thrust's scale: the mean of its column over the actuators that have any.
    let count = (0..n).filter(|i| mix[*i][3].abs() > f32::EPSILON).count();
    let scale = if count > 0 { (0..n).map(|i| mix[i][3].abs()).sum::<f32>() / count as f32 } else { 1.0 };
    let mut rows = [Vec4::ZERO; MAX_MOTORS];
    let mut limits = [Vec4::ZERO; MAX_MOTORS];
    for i in 0..n {
        if scale > f32::EPSILON {
            mix[i][3] /= scale;
        }
        for x in mix[i].iter_mut() {
            if x.abs() < 1.0e-3 {
                *x = 0.0;
            }
        }
        rows[i] = Vec4::new(mix[i][0], mix[i][1], mix[i][2], mix[i][3]);
        limits[i] = if i < motors { Vec4::new(0.0, 1.0, 0.0, 0.0) } else { Vec4::new(-1.0, 1.0, 0.0, 0.0) };
    }
    (rows, limits)
}

/// The fixed wing's mix as the kernel's buffer has it, a row a control of the vehicle: `outputs[k]`
/// is which of PX4's actuators (the motors, then the surfaces) control `k` is, or none (its row is
/// nothing and its command 0). A row's `mix` is the actuator's row of the mix and its `effect` its
/// limits (least in x, most in y).
pub fn fw_rows(motors: usize, surfaces: &[Surface], outputs: &[Option<usize>]) -> Vec<crate::types::MotorMix> {
    let (mix, limits) = fw_mixer(motors, surfaces);
    outputs.iter().map(|o| o.filter(|a| *a < motors + surfaces.len()).map_or(crate::types::MotorMix { mix: Vec4::ZERO, effect: Vec4::ZERO }, |a| crate::types::MotorMix { mix: mix[a], effect: limits[a] })).collect()
}

/// The fixed wing's attitude and rate stages and allocation for one vehicle on the CPU: the same
/// [`crate::fixed_wing::fw_step_body`] the kernel calls. Its commands are PX4's actuators', the
/// motors first and then the surfaces ([`FwCascade::in_order`]: the vehicle's controls').
#[derive(Clone, Debug)]
pub struct FwCascade {
    pub params: crate::fixed_wing::FwParams,
    pub mix: [Vec4; MAX_MOTORS],
    pub limits: [Vec4; MAX_MOTORS],
    pub state: crate::fixed_wing::FwState,
}

impl FwCascade {
    pub fn new(gains: &FwGains, dt: f32, motors: usize, surfaces: &[Surface], body_to_frd: Quat, world_to_ned: Quat) -> FwCascade {
        let (mix, limits) = fw_mixer(motors, surfaces);
        FwCascade { params: fw_params(gains, dt, body_to_frd, world_to_ned, (motors + surfaces.len()) as u32), mix, limits, state: crate::fixed_wing::FwState::reset() }
    }

    /// The same cascade with its rows in the order of the vehicle's controls, as the kernel has
    /// them ([`fw_rows`]): its commands are then the controls'.
    pub fn in_order(params: crate::fixed_wing::FwParams, rows: &[crate::types::MotorMix]) -> FwCascade {
        let mut mix = [Vec4::ZERO; MAX_MOTORS];
        let mut limits = [Vec4::ZERO; MAX_MOTORS];
        for (i, r) in rows.iter().enumerate().take(MAX_MOTORS) {
            mix[i] = r.mix;
            limits[i] = r.effect;
        }
        FwCascade { params: crate::fixed_wing::FwParams { actuators: rows.len().min(MAX_MOTORS) as u32, ..params }, mix, limits, state: crate::fixed_wing::FwState::reset() }
    }

    /// The controller back to having done nothing, flying `thrust` with no rate asked until its
    /// first setpoint.
    pub fn reset(&mut self, thrust: f32) {
        self.state = crate::fixed_wing::FwState::flying(thrust);
    }

    /// A step: each actuator's command for `body` and `sp`.
    pub fn step(&mut self, body: &BodyState, sp: &Setpoint) -> [f32; MAX_MOTORS] {
        crate::fixed_wing::fw_step_body(&self.params, &self.mix, &self.limits, &mut self.state, sp, body)
    }
}

/// The cascade for one vehicle on the CPU: the same [`crate::step`] the kernel calls.
#[derive(Clone, Debug)]
pub struct Cascade {
    pub params: CtrlParams,
    pub mix: [Vec4; MAX_MOTORS],
    pub effect: [Vec4; MAX_MOTORS],
    pub state: CtrlState,
}

impl Cascade {
    /// The controller for `rotors`, at rest in the air at `params.hover_thrust`.
    pub fn new(mut params: CtrlParams, rotors: &[Rotor]) -> Cascade {
        params.motors = rotors.len() as u32;
        let (mix, effect) = mixer(rotors);
        Cascade { params, mix, effect, state: CtrlState::reset(params.hover_thrust) }
    }

    /// The controller back to having done nothing, flying `thrust` until its first setpoint.
    pub fn reset(&mut self, thrust: f32) {
        self.state = CtrlState::reset(thrust);
    }

    /// A step: the motor commands for `body` and `sp`.
    pub fn step(&mut self, body: &BodyState, sp: &Setpoint) -> [f32; MAX_MOTORS] {
        crate::step(&self.params, &self.mix, &self.effect, &mut self.state, sp, body)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::types::{ENTRY_ATTITUDE, ENTRY_POSITION, ENTRY_RATES};

    fn quad_x(arm: f32, km: f32) -> Vec<Rotor> {
        let r = |x: f32, y: f32, km: f32| Rotor { position: [x * arm, y * arm, 0.0], thrust_coef: 6.5, moment_ratio: km };
        vec![r(1.0, 1.0, km), r(1.0, -1.0, -km), r(-1.0, -1.0, km), r(-1.0, 1.0, -km)]
    }

    #[test]
    fn the_mix_is_px4_s_for_a_quadrotor() {
        // PX4's test of this (`ControlAllocationPseudoInverseTest.cpp`, and the comment in
        // `ControlAllocationSequentialDesaturationTest.cpp`): for a symmetric quadrotor in X the
        // normalised mix has roll and pitch of +-1/sqrt(2)... scaled so that the column's square sum
        // over half the motors is 1: +-0.7071 each; yaw +-1; thrust -1.
        let (mix, effect) = mixer(&quad_x(0.16, 0.016));
        let h = core::f32::consts::FRAC_1_SQRT_2;
        // Front right: to the right, so it rolls left (-), to the front, so it pitches up (+),
        // anticlockwise, so it yaws right (+).
        let want = [[-h, h, 1.0, -1.0], [h, h, -1.0, -1.0], [h, -h, 1.0, -1.0], [-h, -h, -1.0, -1.0]];
        for (row, w) in mix.iter().zip(want) {
            for (got, want) in row.to_array().iter().zip(w) {
                assert!((got - want).abs() < 1e-5, "{mix:?}");
            }
        }
        // What the commands give back is what was asked: effect x mix is the identity on the four
        // axes.
        for axis in 0..4 {
            let mut unit = [0.0f32; 4];
            unit[axis] = 1.0;
            let mut given = Vec4::ZERO;
            for i in 0..4 {
                let command: f32 = (0..4).map(|k| mix[i].to_array()[k] * unit[k]).sum();
                given += effect[i] * command;
            }
            for (got, want) in given.to_array().iter().zip(unit) {
                assert!((got - want).abs() < 1e-5, "axis {axis}: {given:?}");
            }
        }
    }

    #[test]
    fn a_fixed_wing_s_mix_is_a_command_an_axis() {
        // One motor, an aileron channel, an elevator and a rudder of torque 1 (PX4's actuators'
        // order: the motor first): the motor is the thrust, each surface the torque of its axis.
        let surfaces = [Surface { torque: [1.0, 0.0, 0.0] }, Surface { torque: [0.0, 1.0, 0.0] }, Surface { torque: [0.0, 0.0, 1.0] }];
        let (mix, limits) = fw_mixer(1, &surfaces);
        let want = [[0.0, 0.0, 0.0, 1.0], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 0.0]];
        for (row, w) in mix.iter().zip(want) {
            assert!((*row - Vec4::from(w)).length() < 1e-6, "{mix:?}");
        }
        assert_eq!((limits[0].x, limits[0].y, limits[1].x, limits[1].y), (0.0, 1.0, -1.0, 1.0));
        // Two aileron channels of torque 0.5 against each other's sign (PX4's own planes): each is
        // the roll torque asked, with its sign.
        let pair = [Surface { torque: [-0.5, 0.0, 0.0] }, Surface { torque: [0.5, 0.0, 0.0] }];
        let (mix, _) = fw_mixer(1, &pair);
        assert!((mix[1].x + 1.0).abs() < 1e-5 && (mix[2].x - 1.0).abs() < 1e-5, "{mix:?}");
    }

    #[test]
    fn a_wider_quadrotor_has_the_same_mix() {
        // The mix is normalised: the arm's length and the thrust coefficient go out of it.
        let (a, _) = mixer(&quad_x(0.16, 0.016));
        let (b, _) = mixer(&quad_x(0.5, 0.05));
        for (x, y) in a.iter().zip(b.iter()) {
            assert!((*x - *y).length() < 1e-5);
        }
    }

    #[test]
    fn the_pseudo_inverse_is_one() {
        // g x geninv(g) x g = g, for a matrix of rank less than its rows (a quadrotor's: no thrust
        // along x or y).
        let mut g = zeros(6, 16);
        for (i, r) in quad_x(0.2, 0.05).iter().enumerate() {
            g[0][i] = -r.position[1];
            g[1][i] = r.position[0];
            g[2][i] = r.moment_ratio;
            g[5][i] = -1.0;
        }
        let back = mul(&mul(&g, &geninv(&g)), &g);
        for i in 0..6 {
            for j in 0..16 {
                assert!((back[i][j] - g[i][j]).abs() < 1e-5, "{i} {j}: {} {}", back[i][j], g[i][j]);
            }
        }
    }

    fn cascade() -> Cascade {
        let p = params(&Gains::px4_defaults(), 0.004, Quat::IDENTITY, Quat::IDENTITY, 4);
        Cascade::new(p, &quad_x(0.16, 0.016))
    }

    fn still() -> BodyState {
        BodyState { rotation: Quat::IDENTITY, position: Vec3::ZERO, linvel: Vec3::ZERO, angvel: Vec3::ZERO }
    }

    #[test]
    fn level_and_still_every_entry_gives_the_hover_thrust_on_every_motor() {
        for entry in [ENTRY_RATES, ENTRY_ATTITUDE, ENTRY_POSITION] {
            let mut c = cascade();
            let sp = Setpoint { q: Quat::IDENTITY, v: Vec3::ZERO, thrust: 0.5, yaw: 0.0, entry, seq: 1, _pad: 0 };
            let mut m = [0.0; MAX_MOTORS];
            for _ in 0..50 {
                m = c.step(&still(), &sp);
            }
            for x in &m[..4] {
                assert!((x - 0.5).abs() < 1e-5, "entry {entry}: {m:?}");
            }
            assert_eq!(&m[4..], &[0.0; 4]);
        }
    }

    #[test]
    fn a_roll_rate_asked_raises_the_left_motors() {
        // A positive roll rate (right side down) asked from rest: the left motors (y < 0: the
        // second and third) go up, the right ones down, by P x 1 rad/s x the mix's 0.7071.
        let mut c = cascade();
        let sp = Setpoint { q: Quat::IDENTITY, v: Vec3::X, thrust: 0.5, yaw: 0.0, entry: ENTRY_RATES, seq: 1, _pad: 0 };
        let m = c.step(&still(), &sp);
        let d = 0.15 * core::f32::consts::FRAC_1_SQRT_2;
        let want = [0.5 - d, 0.5 + d, 0.5 + d, 0.5 - d];
        for (x, w) in m.iter().zip(want) {
            assert!((x - w).abs() < 1e-5, "{m:?}");
        }
    }

    #[test]
    fn an_attitude_asked_reaches_the_motors_a_step_later() {
        // The attitude stage's rate setpoint is the rate stage's at the next step, as PX4's queues
        // have it: the step the setpoint arrives, the motors are still level.
        let mut c = cascade();
        let level = Setpoint { q: Quat::IDENTITY, v: Vec3::ZERO, thrust: 0.5, yaw: 0.0, entry: ENTRY_ATTITUDE, seq: 1, _pad: 0 };
        c.step(&still(), &level);
        let rolled = Setpoint { q: Quat::from_rotation_x(0.3), seq: 2, ..level };
        let first = c.step(&still(), &rolled);
        assert!(first[..4].iter().all(|m| (m - 0.5).abs() < 1e-6), "{first:?}");
        let second = c.step(&still(), &Setpoint { seq: 2, ..rolled });
        assert!(second[1] > 0.5 + 1e-4 && second[0] < 0.5 - 1e-4, "{second:?}");
    }

    #[test]
    fn the_frames_are_turned_by_the_parameters() {
        // A body whose own axes are x forward, y up, z right in a world of x east, y up, z south
        // (Sighthound's): turning about its own x at 1 rad/s is a roll rate of 1; about the world's
        // up, with its nose east, a yaw rate of -1.
        let h = core::f32::consts::FRAC_1_SQRT_2;
        let body_to_frd = Quat::from_xyzw(-h, 0.0, 0.0, h);
        let world_to_ned = Quat::from_xyzw(-0.5, -0.5, 0.5, 0.5);
        let p = params(&Gains::px4_defaults(), 0.004, body_to_frd, world_to_ned, 4);
        let body = BodyState { rotation: Quat::IDENTITY, position: Vec3::new(3.0, 10.0, -2.0), linvel: Vec3::new(1.0, 2.0, 3.0), angvel: Vec3::new(1.0, 1.0, 0.0) };
        let x = crate::types::Px4State::of(&body, &p);
        assert!((x.rates - Vec3::new(1.0, 0.0, -1.0)).length() < 1e-6, "{:?}", x.rates);
        // 2 m north (the world's -z), 3 m east, 10 m up.
        assert!((x.position - Vec3::new(2.0, 3.0, -10.0)).length() < 1e-5, "{:?}", x.position);
        assert!((x.velocity - Vec3::new(-3.0, 1.0, -2.0)).length() < 1e-5, "{:?}", x.velocity);
        // Its nose east: to PX4 a yaw of 90 degrees.
        assert!(x.q.angle_between(Quat::from_rotation_z(core::f32::consts::FRAC_PI_2)) < 1e-5);
    }
}
