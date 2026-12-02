//! The aero force model for nexus (NEXUS_FORK.md, Phase 2): [`model`], plain functions of a body's
//! state, and [`types`], a surface and a thruster as data. The GPU kernels
//! (`nexus_aero_shaders3d`) and the CPU twin (`nexus_aero_rapier3d`) call the same functions, so
//! the same state gives the same wrench; this crate has no GPU runtime, so the twin has none.

#![cfg_attr(any(target_arch = "spirv", target_arch = "nvptx64"), no_std)]
#![allow(clippy::too_many_arguments)]

pub use glamx;

#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub mod calibrate;
pub mod model;
pub mod types;

pub use model::*;
pub use types::*;
