//! Aerodynamic surfaces and thrusters for nexus (the aero fork's Layer B; NEXUS_FORK.md, Phase 2).
//!
//! The force model and the surfaces and thrusters are `nexus_aero_model3d`'s, re-exported here: the
//! kernels and the CPU twin (`nexus_aero_rapier3d`) call the same functions, so the same state
//! gives the same wrench. [`kernels`] has the kernels (with `entry-points`).

#![cfg_attr(target_arch_is_gpu, no_std)]
#![cfg_attr(target_arch = "spirv", feature(asm_experimental_arch))]
#![allow(clippy::too_many_arguments)]
#![cfg_attr(all(target_arch = "spirv", not(feature = "entry-points")), allow(dead_code, unused_imports))]

pub use glamx;

pub mod kernels;

pub use nexus_aero_model3d::{model, types};
pub use nexus_aero_model3d::model::*;
pub use nexus_aero_model3d::types::*;
