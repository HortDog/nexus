//! ArduCopter's control cascade as a kernel: one thread an environment, from the root body's
//! state and the environment's setpoint to the motor commands in the aero kernel's controls. It
//! runs ahead of the aero kernel, which runs ahead of the step.
//!
//! The laws are `nexus_ardupilot_model3d`'s (a port of ArduPilot Copter-4.7.3, GPL version 3 or
//! later: its notice and licence are in that crate, and this crate is under them too), re-exported
//! here: the kernel and a CPU caller call the same functions.

#![cfg_attr(target_arch_is_gpu, no_std)]
#![cfg_attr(target_arch = "spirv", feature(asm_experimental_arch))]
#![allow(clippy::too_many_arguments)]
#![cfg_attr(all(target_arch = "spirv", not(feature = "entry-points")), allow(dead_code, unused_imports))]

pub use glamx;

pub mod kernels;

pub use nexus_ardupilot_model3d as model;
