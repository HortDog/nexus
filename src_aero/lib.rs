//! Aerodynamic surfaces and thrusters for nexus on the GPU (the aero fork's Layer B host side;
//! NEXUS_FORK.md, Phase 2). So far the probe kernel, which sets the GPU's wrench for a state
//! beside the CPU's (`examples/aero_parity.rs`); the force hook follows Layer A.

use khal::re_exports::include_dir::{Dir, include_dir};
use khal::Shader;

pub use nexus_aero_shaders3d as shaders;
pub use nexus_aero_shaders3d::kernels::GpuAeroProbe;

pub static SPIRV_DIR: Dir<'static> = include_dir!("$OUT_DIR/shaders-spirv");

/// The probe's kernel, made for a backend.
#[derive(Shader)]
pub struct AeroProbe {
    pub probe: GpuAeroProbe,
}
