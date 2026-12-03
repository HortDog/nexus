//! The cascades' kernels: the multicopter's, and the fixed wing's attitude and rate stages.

use glamx::Vec4;
use khal_std::glamx::UVec3;
use khal_std::index::MaybeIndexUnchecked;
use khal_std::macros::{spirv, spirv_bindgen};
use nexus_ctrl_model3d::types::{BodyState, CtrlParams, CtrlState, ENTRY_POSITION, MAX_MOTORS, MotorMix, Setpoint};

/// The kernel's numbers: the cascade's parameters, and where things are in the buffers.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct CtrlKernelParams {
    pub ctrl: CtrlParams,
    /// Batches (environments).
    pub batches: u32,
    /// Controls an environment (each environment's row of the aero kernel's `env` buffer, at its
    /// start): motor `i`'s command is written to the row's `i`th entry.
    pub controls: u32,
    // Two words, not an array of two: an array in a uniform block must start on 16 bytes.
    pub _pad0: u32,
    pub _pad1: u32,
}

/// Each environment's motor commands for this step, from its root body's state now and its
/// setpoint: one thread an environment. An environment whose setpoint has no entry point is left
/// alone (its controls are the host's). Only this thread touches its environment's state and
/// controls.
#[cfg(any(feature = "entry-points", not(target_arch = "spirv")))]
#[spirv_bindgen]
#[spirv(compute(threads(64)))]
pub fn gpu_ctrl_cascade(
    #[spirv(global_invocation_id)] invocation_id: UVec3,
    #[spirv(uniform, descriptor_set = 0, binding = 0)] params: &CtrlKernelParams,
    #[spirv(storage_buffer, descriptor_set = 0, binding = 1)] poses: &[nexus_rbd_shaders3d::Pose],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 2)] vels: &[nexus_rbd_shaders3d::dynamics::Velocity],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 3)] mixes: &[MotorMix],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 4)] setpoints: &[Setpoint],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 5)] states: &mut [CtrlState],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 6)] env: &mut [f32],
) {
    let batch = invocation_id.x;
    let nb = params.batches;
    if batch >= nb {
        return;
    }
    let b = batch as usize;
    let sp = setpoints.read(b);
    if sp.entry > ENTRY_POSITION {
        return;
    }
    let p = params.ctrl;
    // The root body: bodies are interleaved, `local * batches + batch`.
    let g = (p.root * nb + batch) as usize;
    let pose = poses.read(g);
    let v = vels.read(g);
    let body = BodyState { rotation: pose.rotation, position: pose.translation, linvel: v.linear, angvel: v.angular };
    let mut mix = [Vec4::ZERO; MAX_MOTORS];
    let mut effect = [Vec4::ZERO; MAX_MOTORS];
    let mut i = 0;
    while i < p.motors as usize && i < MAX_MOTORS {
        let m = mixes.read(i);
        mix[i] = m.mix;
        effect[i] = m.effect;
        i += 1;
    }
    let mut state = states.read(b);
    let motors = nexus_ctrl_model3d::step(&p, &mix, &effect, &mut state, &sp, &body);
    states.write(b, state);
    let row = (batch * params.controls) as usize;
    let mut i = 0;
    while i < p.motors as usize && i < MAX_MOTORS && (i as u32) < params.controls {
        env.write(row + i, motors[i]);
        i += 1;
    }
}

/// The fixed wing's kernel's numbers.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct FwKernelParams {
    pub fw: nexus_ctrl_model3d::fixed_wing::FwParams,
    /// Batches (environments).
    pub batches: u32,
    /// Controls an environment, as [`CtrlKernelParams::controls`]: row `i` of the mix is control
    /// `i`'s.
    pub controls: u32,
    pub _pad0: u32,
    pub _pad1: u32,
}

/// Each environment's controls for this step from its root body's state now and its setpoint, by
/// PX4's fixed-wing stages (a path's height and course, attitude, rates): one thread an environment. `mixes` has a row a
/// control (its `mix` the actuator's row, its `effect` the actuator's limits). An environment
/// whose setpoint has no entry is left alone; a position entry is a path
/// (`nexus_ctrl_model3d::fw_path`).
#[cfg(any(feature = "entry-points", not(target_arch = "spirv")))]
#[spirv_bindgen]
#[spirv(compute(threads(64)))]
pub fn gpu_ctrl_fixed_wing(
    #[spirv(global_invocation_id)] invocation_id: UVec3,
    #[spirv(uniform, descriptor_set = 0, binding = 0)] params: &FwKernelParams,
    #[spirv(storage_buffer, descriptor_set = 0, binding = 1)] poses: &[nexus_rbd_shaders3d::Pose],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 2)] vels: &[nexus_rbd_shaders3d::dynamics::Velocity],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 3)] mixes: &[MotorMix],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 4)] setpoints: &[Setpoint],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 5)] states: &mut [nexus_ctrl_model3d::fixed_wing::FwState],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 6)] env: &mut [f32],
) {
    let batch = invocation_id.x;
    let nb = params.batches;
    if batch >= nb {
        return;
    }
    let b = batch as usize;
    let sp = setpoints.read(b);
    if sp.entry > ENTRY_POSITION {
        return;
    }
    let p = params.fw;
    let g = (p.root * nb + batch) as usize;
    let pose = poses.read(g);
    let v = vels.read(g);
    let body = BodyState { rotation: pose.rotation, position: pose.translation, linvel: v.linear, angvel: v.angular };
    let mut mix = [Vec4::ZERO; MAX_MOTORS];
    let mut limits = [Vec4::ZERO; MAX_MOTORS];
    let mut i = 0;
    while i < p.actuators as usize && i < MAX_MOTORS {
        let m = mixes.read(i);
        mix[i] = m.mix;
        limits[i] = m.effect;
        i += 1;
    }
    let mut state = states.read(b);
    let out = nexus_ctrl_model3d::fixed_wing::fw_step_body(&p, &mix, &limits, &mut state, &sp, &body);
    states.write(b, state);
    let row = (batch * params.controls) as usize;
    let mut i = 0;
    while i < p.actuators as usize && i < MAX_MOTORS && (i as u32) < params.controls {
        env.write(row + i, out[i]);
        i += 1;
    }
}
