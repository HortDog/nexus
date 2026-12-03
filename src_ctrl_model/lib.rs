//! PX4's multicopter control cascade as plain functions: the position and velocity stage, the
//! attitude stage, the rate stage and allocation, with their parameters and their state as data.
//! The GPU kernel (`nexus_ctrl_shaders3d`) and a CPU caller ([`host::Cascade`]) call the same
//! functions, so the same state and setpoint give the same motor commands; this crate has no GPU
//! runtime.
//!
//! **Ported from PX4-Autopilot v1.18.0** (commit 935addf1d6bec6e955b155494a52e7eb4b750eb3), which
//! is Copyright (c) 2012 - 2025 PX4 Development Team and BSD 3-Clause: its notice and licence are
//! `LICENSE-PX4` beside this file. Each function says which of PX4's files and lines it is. The
//! laws are PX4's; the gains are a caller's to give, and are meant to be PX4's own
//! ([`host::Gains`] has them by PX4's parameter names).
//!
//! Everything here is in PX4's frames: a body's axes x forward, y right, z down; the world north,
//! east, down; an attitude the rotation of the first to the second. [`cascade::step`] takes a body
//! as nexus has it and turns it by the two rotations its parameters carry.
//!
//! What PX4 marks with NaN ("not set") is a flag or an entry point here: a kernel cannot rely on
//! NaN.

#![cfg_attr(any(target_arch = "spirv", target_arch = "nvptx64"), no_std)]
#![allow(clippy::too_many_arguments)]

pub use glamx;

pub mod allocation;
pub mod attitude;
pub mod cascade;
pub mod filters;
pub mod fixed_wing;
pub mod fw_path;
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub mod host;
pub mod position;
pub mod rate;
pub mod types;

pub use cascade::step;
pub use types::*;

/// PX4's standard gravity (`CONSTANTS_ONE_G`), m/s^2: what its position stage takes a hover's
/// thrust to hold up.
pub const ONE_G: f32 = 9.80665;
/// `FLT_EPSILON`, as PX4's comparisons use it.
pub const EPS: f32 = 1.1920929e-7;
