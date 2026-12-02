//! The aero kernels. So far one: `gpu_aero_probe`, which calls every function of [`crate::model`]
//! on states given to it, so that a host can set the GPU's wrench beside the CPU's for the same
//! state (the fork plan's parity test) and see that each backend lowers what the model uses
//! (atan2, exp, sin, cos, sqrt). The once-a-step kernel, `gpu_aero_wrenches`, follows Layer A.

use crate::model::{lag, surface_forces, thruster_wrench};
use crate::types::{AeroSurface, Thruster};
use glamx::{Quat, Vec3};
use khal_std::glamx::UVec3;
use khal_std::index::MaybeIndexUnchecked;
use khal_std::macros::{spirv, spirv_bindgen};

/// A body's state, for the probe: its pose, centre of mass, velocities, the wind, the air's
/// density, a control value, a thrust command and a lag's state and time step.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct ProbeState {
    pub rotation: Quat,
    pub translation: Vec3,
    pub rho: f32,
    pub com: Vec3,
    pub control: f32,
    pub linvel: Vec3,
    pub thrust: f32,
    pub angvel: Vec3,
    pub lag_state: f32,
    pub wind: Vec3,
    pub dt: f32,
}

/// What the probe gives for a state: the surface's force and torque, lift, drag, alpha and q;
/// the thruster's force and torque; the lag a step on.
#[repr(C)]
#[derive(Copy, Clone, Debug, Default, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct ProbeOut {
    pub force: Vec3,
    pub alpha: f32,
    pub torque: Vec3,
    pub q: f32,
    pub lift: Vec3,
    pub lagged: f32,
    pub drag: Vec3,
    pub _pad0: f32,
    pub thrust_force: Vec3,
    pub _pad1: f32,
    pub thrust_torque: Vec3,
    pub _pad2: f32,
}

/// The model on state `i`, with surface and thruster `i` modulo their counts.
#[cfg(any(feature = "entry-points", not(target_arch = "spirv")))]
#[spirv_bindgen]
#[spirv(compute(threads(64)))]
pub fn gpu_aero_probe(
    #[spirv(global_invocation_id)] invocation_id: UVec3,
    #[spirv(storage_buffer, descriptor_set = 0, binding = 0)] states: &[ProbeState],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 1)] surfaces: &[AeroSurface],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 2)] thrusters: &[Thruster],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 3)] out: &mut [ProbeOut],
) {
    let i = invocation_id.x as usize;
    if i >= states.len() || i >= out.len() || surfaces.is_empty() || thrusters.is_empty() {
        return;
    }
    let st = states.read(i);
    let s = surfaces.read(i % surfaces.len());
    let t = thrusters.read(i % thrusters.len());
    let so = surface_forces(st.rotation, st.translation, st.com, st.linvel, st.angvel, st.wind, st.rho, st.control, &s);
    let (tf, tt) = thruster_wrench(st.rotation, st.translation, st.com, st.thrust, &t);
    out.write(
        i,
        ProbeOut {
            force: so.force,
            alpha: so.alpha,
            torque: so.torque,
            q: so.q,
            lift: so.lift,
            lagged: lag(st.lag_state, st.control, st.dt, t.lag),
            drag: so.drag,
            _pad0: 0.0,
            thrust_force: tf,
            _pad1: 0.0,
            thrust_torque: tt,
            _pad2: 0.0,
        },
    );
}

/// A body's surfaces and thrusters: ranges into the surface and thruster arrays, by its local slot
/// (the same in every environment: one template).
#[repr(C)]
#[derive(Copy, Clone, Debug, Default, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct BodyAeroRange {
    pub surf_start: u32,
    pub surf_len: u32,
    pub thr_start: u32,
    pub thr_len: u32,
}

/// The step's numbers for the wrench kernel.
#[repr(C)]
#[derive(Copy, Clone, Debug, Default, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct AeroParams {
    /// Bodies a batch (the local slots), and batches.
    pub bodies: u32,
    pub batches: u32,
    /// Controls an environment (each environment's row of `controls`).
    pub controls: u32,
    /// Thrusters a batch.
    pub thrusters: u32,
    /// The step's time (s), for the thrusters' lag.
    pub dt: f32,
    /// Where in the `env` buffer each environment's air starts (4 words a batch: wind x, y, z, the
    /// density) and the thrusters' lags (one a thruster and batch, `t * batches + batch`); its
    /// controls start at 0. One buffer, so the kernel binds 8 storage buffers, WebGPU's least limit.
    pub air_offset: u32,
    pub lag_offset: u32,
    /// Where each surface's scale starts (one a surface and batch, `s * batches + batch`; 1 unless
    /// set): its force and torque times it, which is its area times it. A sweep of a surface's area
    /// over the environments (Sighthound's F1.md, 1.10).
    pub scale_offset: u32,
}

/// Each body's aero force and torque for this step, from last step's state (NEXUS_FORK.md, Phase 2):
/// one thread per body of every batch (`global = local * batches + batch`, as the rigid-body buffers
/// are interleaved). A free body only: its pose, its centre of mass's velocity and its centre of mass
/// from the rigid-body buffers. Each of its thrusters' lag a step on (only this thread touches them),
/// then its surfaces and thrusters summed, into `forces` (Layer A's `body_forces`).
#[cfg(any(feature = "entry-points", not(target_arch = "spirv")))]
#[spirv_bindgen]
#[spirv(compute(threads(64)))]
pub fn gpu_aero_wrenches(
    #[spirv(global_invocation_id)] invocation_id: UVec3,
    #[spirv(uniform, descriptor_set = 0, binding = 0)] params: &AeroParams,
    #[spirv(storage_buffer, descriptor_set = 0, binding = 1)] poses: &[nexus_rbd_shaders3d::Pose],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 2)] vels: &[nexus_rbd_shaders3d::dynamics::Velocity],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 3)] local_mprops: &[nexus_rbd_shaders3d::dynamics::LocalMassProperties],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 4)] ranges: &[BodyAeroRange],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 5)] surfaces: &[AeroSurface],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 6)] thrusters: &[Thruster],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 7)] env: &mut [f32],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 8)] forces: &mut [nexus_rbd_shaders3d::dynamics::Velocity],
) {
    let g = invocation_id.x;
    let nb = params.batches;
    if g >= params.bodies * nb {
        return;
    }
    let (local, batch) = (g / nb, g % nb);
    let gi = g as usize;
    let range = ranges.read(local as usize);
    let mut force = Vec3::ZERO;
    let mut torque = Vec3::ZERO;
    if range.surf_len > 0 || range.thr_len > 0 {
        let pose = poses.read(gi);
        let v = vels.read(gi);
        // The centre of mass where the pose puts it now: the world mass properties' is the last
        // step's when this runs, before the step, and 0.106 m stale gave the glider 1 N m of
        // pitching moment it does not have (F1.md, 1.6).
        let com = pose.translation + pose.rotation * local_mprops.read(gi).com;
        let air = (params.air_offset + 4 * batch) as usize;
        let wind = Vec3::new(env.read(air), env.read(air + 1), env.read(air + 2));
        let rho = env.read(air + 3);
        let row = (batch * params.controls) as usize;
        for k in 0..range.thr_len {
            let t_index = range.thr_start + k;
            let t = thrusters.read(t_index as usize);
            let slot = (params.lag_offset + t_index * nb + batch) as usize;
            let command = if (t.control as u32) < params.controls { env.read(row + t.control as usize) } else { 0.0 };
            let state = lag(env.read(slot), command.clamp(0.0, 1.0), params.dt, t.lag);
            env.write(slot, state);
            let (f, tq) = thruster_wrench(pose.rotation, pose.translation, com, t.max_thrust * state, &t);
            force += f;
            torque += tq;
        }
        for k in 0..range.surf_len {
            let s_index = range.surf_start + k;
            let s = surfaces.read(s_index as usize);
            let control = if s.control >= 0 && (s.control as u32) < params.controls { env.read(row + s.control as usize) } else { 0.0 };
            let out = surface_forces(pose.rotation, pose.translation, com, v.linear, v.angular, wind, rho, control, &s);
            let scale = env.read((params.scale_offset + s_index * nb + batch) as usize);
            force += out.force * scale;
            torque += out.torque * scale;
        }
    }
    let mut out = forces.read(gi);
    out.linear = force;
    out.angular = torque;
    forces.write(gi, out);
}
