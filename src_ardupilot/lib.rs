//! ArduCopter's control cascade for nexus on the GPU: the host side of
//! `nexus_ardupilot_shaders3d`'s kernel.
//!
//! [`ApHook`] is the cascade on every environment of a `NexusState` that has an
//! [`AeroHook`](nexus_aero3d::AeroHook): before each step, and before the aero hook, it dispatches
//! `gpu_ardupilot_cascade`, which reads each environment's root body and setpoint and writes its
//! motor commands into the aero hook's controls. Nothing is read back: the setpoints are written,
//! and the controller's state stays on the GPU.
//!
//! The laws are `nexus_ardupilot_model3d`'s, a port of ArduPilot Copter-4.7.3 (GPL version 3 or
//! later; its notice and licence are in that crate, and this crate is under them too);
//! [`nexus_ardupilot_model3d::host::Cascade`] is the same cascade on the CPU.

use glamx::{Quat, Vec4};
use khal::backend::{Backend, Encoder, GpuBackend, GpuBackendError, GpuBuffer};
use khal::re_exports::include_dir::{Dir, include_dir};
use khal::{BufferUsages, Shader};
use nexus_aero3d::AeroHook;
use nexus_ardupilot_model3d::{ApParams, ApState, MAX_MOTORS};
use nexus_ardupilot_shaders3d::kernels::{ApKernelParams, GpuArdupilotCascade};
use nexus_ctrl_model3d::Setpoint;
use nexus3d::prelude::NexusState;
use nexus3d::rapier::prelude::RigidBodyHandle;

pub use nexus_ardupilot_model3d as model;
pub use nexus_ardupilot_shaders3d as shaders;

pub static SPIRV_DIR: Dir<'static> = include_dir!("$OUT_DIR/shaders-spirv");

/// The cascade's kernel, made for a backend.
#[derive(Shader)]
pub struct ApKernels {
    pub cascade: GpuArdupilotCascade,
}

/// The cascade on every environment of a `NexusState`.
pub struct ApHook {
    kernels: ApKernels,
    params: ApKernelParams,
    params_buf: GpuBuffer<ApKernelParams>,
    mix: GpuBuffer<Vec4>,
    outputs: GpuBuffer<u32>,
    setpoints: GpuBuffer<Setpoint>,
    states: GpuBuffer<ApState>,
}

impl ApHook {
    /// The cascade for the vehicle whose root body is `root` (environment 0's handle; every
    /// environment is built alike, which the aero hook has checked), with `mix` a row for each of
    /// ArduPilot's motors and `outputs` the aero hook's control each drives. Every environment
    /// starts with no setpoint (its controls are left alone) and a controller holding `attitude`
    /// (the body's axes, forward, right, down, to north, east, down) at a throttle of `throttle`.
    pub fn new(backend: &GpuBackend, state: &NexusState, aero: &AeroHook, root: RigidBodyHandle, params: ApParams, mix: &[Vec4; MAX_MOTORS], outputs: &[u32], attitude: Quat, throttle: f32) -> Result<ApHook, String> {
        let rbd = state.rbd.as_ref().ok_or("the state is not finalized")?;
        let nb = rbd.num_batches();
        let n = params.motors.motors as usize;
        if outputs.len() != n || n > MAX_MOTORS {
            return Err(format!("{n} motors but {} outputs", outputs.len()));
        }
        if let Some(o) = outputs.iter().find(|o| **o >= aero.controls()) {
            return Err(format!("a motor's control is {o}, of {} an environment", aero.controls()));
        }
        let root = state.rigid_body_gpu_index(0, root).ok_or("the root body has no GPU slot")? / nb.max(1);
        let kernel_params = ApKernelParams { ap: params, batches: nb, controls: aero.controls(), root, _pad0: 0 };
        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let e = |e: GpuBackendError| format!("{e:?}");
        Ok(ApHook {
            kernels: ApKernels::from_backend(backend).map_err(e)?,
            params: kernel_params,
            params_buf: backend.init_buffer(&[kernel_params], BufferUsages::UNIFORM | BufferUsages::COPY_DST).map_err(e)?,
            mix: backend.init_buffer(&mix[..n], rw).map_err(e)?,
            outputs: backend.init_buffer(outputs, rw).map_err(e)?,
            setpoints: backend.init_buffer(&vec![Setpoint::none(); nb as usize], rw).map_err(e)?,
            states: backend.init_buffer(&vec![ApState::flying(attitude, throttle); nb as usize], rw).map_err(e)?,
        })
    }

    pub fn params(&self) -> &ApParams {
        &self.params.ap
    }

    /// Every environment's setpoint.
    pub fn set_setpoints(&mut self, backend: &GpuBackend, setpoints: &[Setpoint]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, 0, setpoints)
    }

    /// One environment's setpoint.
    pub fn set_setpoint(&mut self, backend: &GpuBackend, env: usize, setpoint: &Setpoint) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, env as u64, core::slice::from_ref(setpoint))
    }

    /// An environment's controller back to having done nothing, holding `attitude` at a throttle of
    /// `throttle`: with the environment's reset.
    pub fn reset(&mut self, backend: &GpuBackend, env: usize, attitude: Quat, throttle: f32) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.states, env as u64, &[ApState::flying(attitude, throttle)])
    }

    /// Every environment's controller state, read back (a test's; it waits on the GPU).
    pub async fn read_states(&self, backend: &GpuBackend) -> Result<Vec<ApState>, GpuBackendError> {
        backend.slow_read_vec(&self.states).await
    }

    /// The motor commands for the next step from the state now, written into the aero hook's
    /// controls: submitted ahead of the aero hook's kernel and the step (the queue keeps the order).
    pub fn apply(&mut self, backend: &GpuBackend, state: &mut NexusState, aero: &mut AeroHook) -> Result<(), GpuBackendError> {
        let Some(rbd) = state.rbd.as_mut() else {
            return Ok(());
        };
        let (poses, vels, _, _) = rbd.force_hook_buffers();
        let mut enc = backend.begin_encoding();
        let mut pass = enc.begin_pass("[ardupilot] cascade", None);
        self.kernels.cascade.call(&mut pass, [self.params.batches, 1, 1], &self.params_buf, poses, vels, &self.mix, &self.outputs, &self.setpoints, &mut self.states, aero.controls_buffer())?;
        drop(pass);
        backend.submit(enc)
    }
}
