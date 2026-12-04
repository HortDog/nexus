//! ArduCopter's control cascade as plain functions, with their parameters and their state as
//! data: what a GPU kernel and a CPU caller both call, so that the same state and setpoint give
//! the same motor commands. This crate has no GPU runtime.
//!
//! **Ported from ArduPilot Copter-4.7.3** (commit d9c5097c3d8333435712ffed86bca8ce00c4bb46),
//! which is Copyright (C) the ArduPilot authors and free software under the GNU General Public
//! License, version 3 or (at your option) any later version. This crate is a derived work of it
//! and is under the same licence:
//!
//! > This program is free software: you can redistribute it and/or modify it under the terms of
//! > the GNU General Public License as published by the Free Software Foundation, either version
//! > 3 of the License, or (at your option) any later version. This program is distributed in the
//! > hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
//! > MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
//! > more details.
//!
//! The licence's text is `COPYING-ARDUPILOT` beside this file. Each function says which of
//! ArduPilot's files and lines it is. The laws are ArduPilot's; the gains are a caller's to give,
//! and are meant to be ArduPilot's own.
//!
//! Everything here is in ArduPilot's frames: a body's axes x forward, y right, z down; the world
//! north, east, down; an attitude the rotation of the first to the second.
//!
//! The vehicle is taken to be flying: armed, its motors' spool state `THROTTLE_UNLIMITED`
//! (`AP_MotorsMulticopter.cpp:805`). ArduPilot's spool-up, its thrust boost for a lost motor and
//! its land detector are not here, but for the detector's filter on the acceleration and the
//! throttle's mix the vehicle sets by it ([`cascade::update_throttle_mix`]).

#![cfg_attr(any(target_arch = "spirv", target_arch = "nvptx64"), no_std)]
#![allow(clippy::too_many_arguments)]

pub use glamx;

pub mod attitude;
pub mod cascade;
pub mod control;
pub mod filters;
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub mod host;
pub mod motors;
pub mod pid;
pub mod position;

pub use cascade::{ApParams, ApState, Vehicle, step, step_body, vehicle};

/// The most motors a vehicle has.
pub const MAX_MOTORS: usize = 8;
/// ArduPilot's standard gravity (`GRAVITY_MSS`, `AP_Math/definitions.h:45`), m/s^2.
pub const GRAVITY_MSS: f32 = 9.80665;
