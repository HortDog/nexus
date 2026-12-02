//! Aerodynamic surfaces and thrusters for nexus (the aero fork's Layer B; NEXUS_FORK.md, Phase 2).
//!
//! [`model`] is the force model as plain functions of a body's state: the GPU kernels and the CPU
//! twin (`nexus_aero_rapier3d`) call the same ones, so the same state gives the same wrench.
//! [`types`] are the surfaces and thrusters as the GPU holds them. [`kernels`] has the kernels
//! (with `entry-points`).

#![cfg_attr(target_arch_is_gpu, no_std)]
#![cfg_attr(target_arch = "spirv", feature(asm_experimental_arch))]
#![allow(clippy::too_many_arguments)]
#![cfg_attr(all(target_arch = "spirv", not(feature = "entry-points")), allow(dead_code, unused_imports))]

pub use glamx;

pub mod kernels;
pub mod model;
pub mod types;

pub use model::*;
pub use types::*;
