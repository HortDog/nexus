//! ArduCopter's cascade's kernel.

use glamx::Vec4;
use khal_std::glamx::UVec3;
use khal_std::index::MaybeIndexUnchecked;
use khal_std::macros::{spirv, spirv_bindgen};
use nexus_ardupilot_model3d::{ApParams, ApState, MAX_MOTORS};
use nexus_ctrl_model3d::types::{ENTRY_POSITION, Setpoint};

/// The kernel's numbers: the cascade's parameters, and where things are in the buffers.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(target_arch_is_gpu), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct ApKernelParams {
    pub ap: ApParams,
    /// Batches (environments).
    pub batches: u32,
    /// Controls an environment (each environment's row of the aero kernel's `env` buffer, at its
    /// start).
    pub controls: u32,
    /// The root body's place among an environment's bodies.
    pub root: u32,
    pub _pad0: u32,
}

/// Each environment's motor commands for this step, from its root body's state now and its
/// setpoint: one thread an environment. `mixes` has a row a motor (its roll, pitch, yaw and
/// throttle factors) in the order of ArduPilot's outputs, and `outputs` the control each drives.
/// An environment whose setpoint is not of rates, of an attitude or of a place is left alone (its
/// controls are the host's), and its controller is not run: when it is next flown its sensors'
/// filters start again from the sample they have then, and a place asked is flown from where the
/// vehicle then is. Only this thread touches its environment's state and controls.
#[cfg(any(feature = "entry-points", not(target_arch = "spirv")))]
#[spirv_bindgen]
#[spirv(compute(threads(64)))]
pub fn gpu_ardupilot_cascade(
    #[spirv(global_invocation_id)] invocation_id: UVec3,
    #[spirv(uniform, descriptor_set = 0, binding = 0)] params: &ApKernelParams,
    #[spirv(storage_buffer, descriptor_set = 0, binding = 1)] poses: &[nexus_rbd_shaders3d::Pose],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 2)] vels: &[nexus_rbd_shaders3d::dynamics::Velocity],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 3)] mixes: &[Vec4],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 4)] outputs: &[u32],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 5)] setpoints: &[Setpoint],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 6)] states: &mut [ApState],
    #[spirv(storage_buffer, descriptor_set = 0, binding = 7)] env: &mut [f32],
) {
    let batch = invocation_id.x;
    let nb = params.batches;
    if batch >= nb {
        return;
    }
    let b = batch as usize;
    let sp = setpoints.read(b);
    if sp.entry > ENTRY_POSITION {
        let mut state = states.read(b);
        if state.started != 0.0 || state.pos.active != 0.0 {
            state.started = 0.0;
            state.pos.active = 0.0;
            states.write(b, state);
        }
        return;
    }
    let p = params.ap;
    // The root body: bodies are interleaved, `local * batches + batch`.
    let g = (params.root * nb + batch) as usize;
    let pose = poses.read(g);
    let v = vels.read(g);
    let n = p.motors.motors as usize;
    let mut mix = [Vec4::ZERO; MAX_MOTORS];
    let mut i = 0;
    while i < n && i < MAX_MOTORS {
        mix[i] = mixes.read(i);
        i += 1;
    }
    let mut state = states.read(b);
    let motors = nexus_ardupilot_model3d::step_body(&p, &mix, &mut state, &sp, pose.rotation, pose.translation, v.linear, v.angular);
    states.write(b, state);
    let row = (batch * params.controls) as usize;
    let mut i = 0;
    while i < n && i < MAX_MOTORS {
        let control = outputs.read(i);
        if control < params.controls {
            env.write(row + control as usize, motors[i]);
        }
        i += 1;
    }
}
