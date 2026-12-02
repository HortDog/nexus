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
