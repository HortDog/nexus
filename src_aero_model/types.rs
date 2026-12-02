//! A surface and a thruster as the GPU holds them: plain data, each a multiple of 16 bytes.

use glamx::{Quat, Vec3};

/// A lifting surface on a body (NEXUS_FORK.md, Phase 2, "Surface frame and model").
///
/// Its own +x is its chord toward the leading edge, +z its normal on the lift side, +y its span
/// (z cross x); `rotation` takes those axes to the body's, `position` is its aerodynamic centre
/// in the body's frame, where its force acts.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct AeroSurface {
    pub rotation: Quat,
    pub position: Vec3,
    /// m^2
    pub area: f32,
    /// m
    pub chord: f32,
    pub cl0: f32,
    /// Per radian.
    pub cl_alpha: f32,
    pub cd0: f32,
    /// Induced drag: CD = cd0 + k CL^2 below the stall.
    pub k: f32,
    pub cm0: f32,
    /// The stall angle (radians), where the flat plate takes over.
    pub alpha0: f32,
    /// How sharply it takes over (Beard and McLain's M, per radian).
    pub blend: f32,
    /// The control that moves it (an index into the controls), or -1 for none.
    pub control: i32,
    /// Radians of angle of attack a unit of that control adds (the plan's tau).
    pub control_tau: f32,
    pub _pad: [u32; 2],
}

/// A thruster on a body: pushes along `axis` (unit, the body's frame) at `position`, up to
/// `max_thrust` at a command of 1 through a first-order lag of `lag` seconds, and resists with a
/// torque about its axis of `torque` metres times its thrust, against its spin.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct Thruster {
    pub position: Vec3,
    /// N
    pub max_thrust: f32,
    pub axis: Vec3,
    /// m: the rotor's drag torque over its thrust.
    pub torque: f32,
    /// +1 a rotor turning anticlockwise seen from where its axis points, -1 clockwise.
    pub spin: f32,
    /// s; 0 is none.
    pub lag: f32,
    /// The control that drives it (an index into the controls).
    pub control: i32,
    pub _pad: u32,
}
