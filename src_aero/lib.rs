//! Aerodynamic surfaces and thrusters for nexus on the GPU (the aero fork's Layer B host side;
//! NEXUS_FORK.md, Phase 2).
//!
//! [`AeroHook`] is the model on every environment of a `NexusState`: built from the same
//! `AeroModel` the CPU twin takes, it dispatches `gpu_aero_wrenches` before each step, which writes
//! Layer A's `body_forces` from last step's state. Free bodies only (a vehicle with joints is
//! refused: Nexus reads a link's state elsewhere). And the probe kernel, which sets the GPU's wrench
//! beside the CPU's (`examples/aero_parity.rs`).

use khal::backend::{Backend, Encoder, GpuBackend, GpuBackendError, GpuBuffer};
use khal::re_exports::include_dir::{Dir, include_dir};
use khal::{BufferUsages, Shader};
use nexus3d::prelude::NexusState;
use nexus_aero_rapier3d::AeroModel;
use nexus_aero_shaders3d::kernels::{AeroParams, BodyAeroRange, GpuAeroWrenches};

pub use nexus_aero_rapier3d;
pub use nexus_aero_shaders3d as shaders;
pub use nexus_aero_shaders3d::kernels::GpuAeroProbe;

pub static SPIRV_DIR: Dir<'static> = include_dir!("$OUT_DIR/shaders-spirv");

/// The probe's kernel, made for a backend.
#[derive(Shader)]
pub struct AeroProbe {
    pub probe: GpuAeroProbe,
}

#[derive(Shader)]
pub struct AeroKernels {
    pub wrenches: GpuAeroWrenches,
}

/// The aero model on every environment of a `NexusState`.
pub struct AeroHook {
    kernels: AeroKernels,
    params: AeroParams,
    params_buf: GpuBuffer<AeroParams>,
    ranges: GpuBuffer<BodyAeroRange>,
    surfaces: GpuBuffer<nexus_aero_shaders3d::AeroSurface>,
    thrusters: GpuBuffer<nexus_aero_shaders3d::Thruster>,
    /// Each environment's controls, then each batch's air (wind and density), then each thruster's
    /// lag (`AeroParams`'s offsets).
    env: GpuBuffer<f32>,
}

impl AeroHook {
    /// The model's tables for `state` (finalized): each surface and thruster by its body's local
    /// slot, which must be the same in every environment (one template). Air of 1.225 kg/m^3, still,
    /// every control 0.
    pub fn new(backend: &GpuBackend, state: &NexusState, model: &AeroModel) -> Result<AeroHook, String> {
        let rbd = state.rbd.as_ref().ok_or("the state is not finalized")?;
        let nb = rbd.num_batches();
        let envs = state.num_environments();
        let bodies = rbd.body_poses().len() as u32 / nb.max(1);
        // One template: the model is keyed by environment 0's handles, and every environment must
        // hold the same body under the same handle at the same local slot (environments built alike
        // do), or the tables would put a surface on another environment's other body.
        let local_of = |h| -> Result<u32, String> {
            let slot = state.rigid_body_gpu_index(0, h).ok_or("a body of the model has no GPU slot")? / nb;
            for env in 1..envs {
                match state.rigid_body_gpu_index(env, h) {
                    Some(g) if g == slot * nb + env as u32 => {}
                    other => {
                        return Err(format!(
                            "environment {env} is not built as environment 0: a body of the model is at {other:?} there, not slot {slot}"
                        ));
                    }
                }
            }
            Ok(slot)
        };
        if state.rbd_world(0).multibody_joints.multibodies().next().is_some() {
            return Err("a vehicle with joints: the aero hook is for free bodies only (1.6)".into());
        }
        let mut surf: Vec<(u32, nexus_aero_shaders3d::AeroSurface)> = Vec::new();
        for (h, s) in &model.surfaces {
            surf.push((local_of(*h)?, *s));
        }
        let mut thr: Vec<(u32, nexus_aero_shaders3d::Thruster)> = Vec::new();
        for (h, t) in &model.thrusters {
            thr.push((local_of(*h)?, *t));
        }
        surf.sort_by_key(|x| x.0);
        thr.sort_by_key(|x| x.0);
        let mut ranges = vec![BodyAeroRange::default(); bodies.max(1) as usize];
        for (i, (l, _)) in surf.iter().enumerate() {
            let r = &mut ranges[*l as usize];
            if r.surf_len == 0 {
                r.surf_start = i as u32;
            }
            r.surf_len += 1;
        }
        for (i, (l, _)) in thr.iter().enumerate() {
            let r = &mut ranges[*l as usize];
            if r.thr_len == 0 {
                r.thr_start = i as u32;
            }
            r.thr_len += 1;
        }
        let surfaces: Vec<_> = surf.into_iter().map(|x| x.1).collect();
        let thrusters: Vec<_> = thr.into_iter().map(|x| x.1).collect();
        let controls_len = (model.controls * envs) as u32;
        let air_offset = controls_len;
        let lag_offset = air_offset + 4 * nb;
        let scale_offset = lag_offset + thrusters.len() as u32 * nb;
        let params = AeroParams {
            bodies,
            batches: nb,
            controls: model.controls as u32,
            thrusters: thrusters.len() as u32,
            dt: rbd_dt(state),
            air_offset,
            lag_offset,
            scale_offset,
        };
        let rw = BufferUsages::STORAGE | BufferUsages::COPY_DST | BufferUsages::COPY_SRC;
        let e = |e: GpuBackendError| format!("{e:?}");
        // A buffer of nothing is not a buffer: one zero entry stands in.
        fn some<T: Copy + bytemuck::Zeroable>(v: Vec<T>) -> Vec<T> {
            if v.is_empty() { vec![T::zeroed()] } else { v }
        }
        // Controls 0; still air of 1.225 kg/m^3; lags at rest.
        let mut env = vec![0.0f32; (scale_offset + surfaces.len() as u32 * nb) as usize];
        for b in 0..nb as usize {
            env[air_offset as usize + 4 * b + 3] = 1.225;
        }
        for x in &mut env[scale_offset as usize..] {
            *x = 1.0;
        }
        Ok(AeroHook {
            kernels: AeroKernels::from_backend(backend).map_err(e)?,
            params,
            params_buf: backend.init_buffer(&[params], BufferUsages::UNIFORM | BufferUsages::COPY_DST).map_err(e)?,
            ranges: backend.init_buffer(&ranges, rw).map_err(e)?,
            surfaces: backend.init_buffer(&some(surfaces), rw).map_err(e)?,
            thrusters: backend.init_buffer(&some(thrusters), rw).map_err(e)?,
            env: backend.init_buffer(&some(env), rw).map_err(e)?,
        })
    }

    /// The buffer every environment's controls are in, a row of [`AeroHook::controls`] each from
    /// its start: for a kernel that writes them on the GPU (a controller ahead of this hook).
    pub fn controls_buffer(&mut self) -> &mut GpuBuffer<f32> {
        &mut self.env
    }

    /// Controls an environment.
    pub fn controls(&self) -> u32 {
        self.params.controls
    }

    /// Every environment's controls, a row of the model's count an environment (environment-major).
    pub fn set_controls(&mut self, backend: &GpuBackend, controls: &[f32]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.env, 0, controls)
    }

    /// Every environment's wind (m/s, the way it blows to) and the air's density (kg/m^3).
    pub fn set_air(&mut self, backend: &GpuBackend, wind_and_density: &[glamx::Vec4]) -> Result<(), GpuBackendError> {
        let words: Vec<f32> = wind_and_density.iter().flat_map(|a| [a.x, a.y, a.z, a.w]).collect();
        backend.write_buffer(&mut self.env, self.params.air_offset as u64, &words)
    }

    /// Every thruster's lag at a value (0 to 1) in every environment: at its command for a start in
    /// the air, no spin-up from rest.
    pub fn set_lagged(&mut self, backend: &GpuBackend, lagged: &[f32]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.env, self.params.lag_offset as u64, lagged)
    }

    /// One environment's thrusters' lags, each at a value (0 to 1), in the order this hook holds
    /// its thrusters (the model's, sorted by body: the model's own for a vehicle of one body): an
    /// episode's reset, the others left as they are.
    pub fn set_lagged_env(&mut self, backend: &GpuBackend, env: usize, lagged: &[f32]) -> Result<(), GpuBackendError> {
        for (t, x) in lagged.iter().enumerate().take(self.params.thrusters as usize) {
            let at = self.params.lag_offset + t as u32 * self.params.batches + env as u32;
            backend.write_buffer(&mut self.env, at as u64, core::slice::from_ref(x))?;
        }
        Ok(())
    }

    /// Every surface's scale in every environment (surface-major: `s * batches + batch`, the
    /// surfaces in the model's order): its force and torque times it, its area times it.
    pub fn set_surface_scales(&mut self, backend: &GpuBackend, scales: &[f32]) -> Result<(), GpuBackendError> {
        backend.write_buffer(&mut self.env, self.params.scale_offset as u64, scales)
    }

    /// The forces for the next step from the state now, written into Layer A's `body_forces`:
    /// submitted ahead of the step (the queue keeps the order).
    pub fn apply(&mut self, backend: &GpuBackend, state: &mut NexusState) -> Result<(), GpuBackendError> {
        let Some(rbd) = state.rbd.as_mut() else {
            return Ok(());
        };
        let (poses, vels, mprops, forces) = rbd.force_hook_buffers();
        let mut enc = backend.begin_encoding();
        let mut pass = enc.begin_pass("[aero] wrenches", None);
        self.kernels.wrenches.call(
            &mut pass,
            [self.params.bodies * self.params.batches, 1, 1],
            &self.params_buf,
            poses,
            vels,
            mprops,
            &self.ranges,
            &self.surfaces,
            &self.thrusters,
            &mut self.env,
            forces,
        )?;
        drop(pass);
        backend.submit(enc)
    }
}

/// A step's time: the environments' dt (one for all).
fn rbd_dt(state: &NexusState) -> f32 {
    state.rbd_sim_params(0).map(|p| p.dt).unwrap_or(1.0 / 60.0)
}
