//! PX4's multicopter control cascade, and its fixed wing's attitude and rate stages ([`FwHook`]),
//! for nexus on the GPU: the host side of `nexus_ctrl_shaders3d`'s kernels.
//!
//! [`CtrlHook`] is the cascade on every environment of a `NexusState` that has an
//! [`AeroHook`](nexus_aero3d::AeroHook): before each step, and before the aero hook, it dispatches
//! `gpu_ctrl_cascade`, which reads each environment's root body and setpoint and writes its motor
//! commands into the aero hook's controls. Nothing is read back: a policy's actions are written
//! (the setpoints), and the controller's state stays on the GPU.
//!
//! The laws are `nexus_ctrl_model3d`'s, a port of PX4 v1.18.0 (BSD 3-Clause; its notice is in that
//! crate); [`nexus_ctrl_model3d::host::Cascade`] is the same cascade on the CPU.

use khal::backend::{Backend, Encoder, GpuBackend, GpuBackendError, GpuBuffer};
use khal::re_exports::include_dir::{Dir, include_dir};
use khal::{BufferUsages, Shader};
use nexus_aero3d::AeroHook;
use nexus_ctrl_model3d::host::{Rotor, mixer};
use nexus_ctrl_model3d::{CtrlParams, CtrlState, MotorMix, Setpoint};
use nexus_ctrl_model3d::fixed_wing::{FwParams, FwState};
use nexus_ctrl_shaders3d::kernels::{CtrlKernelParams, FwKernelParams, GpuCtrlCascade, GpuCtrlFixedWing};
use nexus3d::prelude::NexusState;
use nexus3d::rapier::prelude::RigidBodyHandle;

pub use nexus_ctrl_model3d as model;
pub use nexus_ctrl_shaders3d as shaders;

pub static SPIRV_DIR: Dir<'static> = include_dir!("$OUT_DIR/shaders-spirv");

/// The cascade's kernel, made for a backend.
#[derive(Shader)]
pub struct CtrlKernels {
    pub cascade: GpuCtrlCascade,
}

/// The fixed wing's kernel, made for a backend.
#[derive(Shader)]
pub struct FwKernels {
    pub fixed_wing: GpuCtrlFixedWing,
}

/// The motors' rows as the kernel's buffer has them.
pub fn mix_rows(rotors: &[Rotor]) -> Vec<MotorMix> {
    let (mix, effect) = mixer(rotors);
    (0..rotors.len()).map(|i| MotorMix { mix: mix[i], effect: effect[i] }).collect()
}

/// The cascade on every environment of a `NexusState`.
pub struct CtrlHook {
    kernels: CtrlKernels,
    params: CtrlKernelParams,
    params_buf: GpuBuffer<CtrlKernelParams>,
    mix: GpuBuffer<MotorMix>,
    setpoints: GpuBuffer<Setpoint>,
    states: GpuBuffer<CtrlState>,
}

impl CtrlHook {
    /// The cascade for the vehicle whose root body is `root` (environment 0's handle; every
    /// environment is built alike, which the aero hook has checked) and whose rotors are `rotors`,
    /// in the order of the aero hook's first controls: motor `i` is control `i`. Every environment
    /// starts with no setpoint (its controls are left alone) and a controller at rest flying
    /// `params.hover_thrust`.
    pub fn new(backend: &GpuBackend, state: &NexusState, aero: &AeroHook, root: RigidBodyHandle, mut params: CtrlParams, rotors: &[Rotor]) -> Result<CtrlHook, String> {
        let rbd = state.rbd.as_ref().ok_or("the state is not finalized")?;
        let nb = rbd.num_batches();
        if rotors.len() as u32 > aero.controls() {
            return Err(format!("{} rotors but {} controls an environment", rotors.len(), aero.controls()));
        }
        params.root = state.rigid_body_gpu_index(0, root).ok_or("the root body has no GPU slot")? / nb.max(1);
        params.motors = rotors.len() as u32;
        let kernel_params = CtrlKernelParams { ctrl: params, batches: nb, controls: aero.controls(), _pad0: 0, _pad1: 0 };
        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let e = |e: GpuBackendError| format!("{e:?}");
        Ok(CtrlHook {
            kernels: CtrlKernels::from_backend(backend).map_err(e)?,
            params: kernel_params,
            params_buf: backend.init_buffer(&[kernel_params], BufferUsages::UNIFORM | BufferUsages::COPY_DST).map_err(e)?,
            mix: backend.init_buffer(&mix_rows(rotors), rw).map_err(e)?,
            setpoints: backend.init_buffer(&vec![Setpoint::none(); nb as usize], rw).map_err(e)?,
            states: backend.init_buffer(&vec![CtrlState::reset(params.hover_thrust); nb as usize], rw).map_err(e)?,
        })
    }

    pub fn params(&self) -> &CtrlParams {
        &self.params.ctrl
    }

    /// Every environment's setpoint: a policy's actions, or a test's sequence.
    pub fn set_setpoints(&mut self, backend: &GpuBackend, setpoints: &[Setpoint]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, 0, setpoints)
    }

    /// One environment's setpoint.
    pub fn set_setpoint(&mut self, backend: &GpuBackend, env: usize, setpoint: &Setpoint) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, env as u64, core::slice::from_ref(setpoint))
    }

    /// An environment's controller back to having done nothing, flying `thrust` until its first
    /// setpoint is taken: with the environment's reset.
    pub fn reset(&mut self, backend: &GpuBackend, env: usize, thrust: f32) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.states, env as u64, &[CtrlState::reset(thrust)])
    }

    /// Every environment's controller state, read back (a test's; it waits on the GPU).
    pub async fn read_states(&self, backend: &GpuBackend) -> Result<Vec<CtrlState>, GpuBackendError> {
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
        let mut pass = enc.begin_pass("[ctrl] cascade", None);
        self.kernels.cascade.call(&mut pass, [self.params.batches, 1, 1], &self.params_buf, poses, vels, &self.mix, &self.setpoints, &mut self.states, aero.controls_buffer())?;
        drop(pass);
        backend.submit(enc)
    }
}

/// PX4's fixed-wing attitude and rate stages on every environment of a `NexusState`, as
/// [`CtrlHook`] is the multicopter's cascade: before each step and before the aero hook it
/// dispatches `gpu_ctrl_fixed_wing`. Its setpoints' entries are rates or attitude
/// (`nexus_ctrl_model3d::host::FwCascade` is the same on the CPU).
pub struct FwHook {
    kernels: FwKernels,
    params: FwKernelParams,
    params_buf: GpuBuffer<FwKernelParams>,
    mix: GpuBuffer<MotorMix>,
    setpoints: GpuBuffer<Setpoint>,
    states: GpuBuffer<FwState>,
}

impl FwHook {
    /// The stages for the vehicle whose root body is `root` and whose controls' rows of the mix
    /// are `rows` (`nexus_ctrl_model3d::host::fw_rows`: row `i` is control `i`'s). Every
    /// environment starts with no setpoint and a controller at rest flying `thrust`.
    pub fn new(backend: &GpuBackend, state: &NexusState, aero: &AeroHook, root: RigidBodyHandle, mut params: FwParams, rows: &[MotorMix], thrust: f32) -> Result<FwHook, String> {
        let rbd = state.rbd.as_ref().ok_or("the state is not finalized")?;
        let nb = rbd.num_batches();
        if rows.len() as u32 > aero.controls() || rows.len() > nexus_ctrl_model3d::MAX_MOTORS {
            return Err(format!("{} rows of the mix but {} controls an environment (at most {})", rows.len(), aero.controls(), nexus_ctrl_model3d::MAX_MOTORS));
        }
        params.root = state.rigid_body_gpu_index(0, root).ok_or("the root body has no GPU slot")? / nb.max(1);
        params.actuators = rows.len() as u32;
        let kernel_params = FwKernelParams { fw: params, batches: nb, controls: aero.controls(), _pad0: 0, _pad1: 0 };
        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let e = |e: GpuBackendError| format!("{e:?}");
        Ok(FwHook {
            kernels: FwKernels::from_backend(backend).map_err(e)?,
            params: kernel_params,
            params_buf: backend.init_buffer(&[kernel_params], BufferUsages::UNIFORM | BufferUsages::COPY_DST).map_err(e)?,
            mix: backend.init_buffer(rows, rw).map_err(e)?,
            setpoints: backend.init_buffer(&vec![Setpoint::none(); nb as usize], rw).map_err(e)?,
            states: backend.init_buffer(&vec![FwState::flying(thrust); nb as usize], rw).map_err(e)?,
        })
    }

    pub fn params(&self) -> &FwParams {
        &self.params.fw
    }

    /// Every environment's setpoint.
    pub fn set_setpoints(&mut self, backend: &GpuBackend, setpoints: &[Setpoint]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, 0, setpoints)
    }

    /// One environment's setpoint.
    pub fn set_setpoint(&mut self, backend: &GpuBackend, env: usize, setpoint: &Setpoint) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.setpoints, env as u64, core::slice::from_ref(setpoint))
    }

    /// An environment's controller back to having done nothing, flying `thrust`.
    pub fn reset(&mut self, backend: &GpuBackend, env: usize, thrust: f32) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.states, env as u64, &[FwState::flying(thrust)])
    }

    /// Every environment's controller state, read back (a test's; it waits on the GPU).
    pub async fn read_states(&self, backend: &GpuBackend) -> Result<Vec<FwState>, GpuBackendError> {
        backend.slow_read_vec(&self.states).await
    }

    /// The controls for the next step from the state now, written into the aero hook's controls.
    pub fn apply(&mut self, backend: &GpuBackend, state: &mut NexusState, aero: &mut AeroHook) -> Result<(), GpuBackendError> {
        let Some(rbd) = state.rbd.as_mut() else {
            return Ok(());
        };
        let (poses, vels, _, _) = rbd.force_hook_buffers();
        let mut enc = backend.begin_encoding();
        let mut pass = enc.begin_pass("[ctrl] fixed wing", None);
        self.kernels.fixed_wing.call(&mut pass, [self.params.batches, 1, 1], &self.params_buf, poses, vels, &self.mix, &self.setpoints, &mut self.states, aero.controls_buffer())?;
        drop(pass);
        backend.submit(enc)
    }
}
