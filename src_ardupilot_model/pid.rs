//! ArduPilot's PID controller (`libraries/AC_PID/AC_PID.cpp`), as its rate controllers use it.

use crate::filters::lowpass_alpha;
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// A controller's gains and filters, each by ArduPilot's parameter (`ATC_RAT_RLL_P` and so on).
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct PidParams {
    /// `_P`, `_I`, `_D`, `_FF`, `_D_FF`.
    pub kp: f32,
    pub ki: f32,
    pub kd: f32,
    pub kff: f32,
    pub kdff: f32,
    /// The most the integrator may be (`_IMAX`).
    pub imax: f32,
    /// The cutoffs, Hz, of the low-passes on the target, the error and the derivative (`_FLTT`,
    /// `_FLTE`, `_FLTD`); 0 is none.
    pub filt_t_hz: f32,
    pub filt_e_hz: f32,
    pub filt_d_hz: f32,
    /// The most P and D together may be (`_PDMX`); 0 is no limit.
    pub pdmax: f32,
    pub _pad0: f32,
    pub _pad1: f32,
}

/// A controller's state.
#[repr(C)]
#[derive(Copy, Clone, Debug, PartialEq)]
#[cfg_attr(not(any(target_arch = "spirv", target_arch = "nvptx64")), derive(bytemuck::Pod, bytemuck::Zeroable))]
pub struct PidState {
    /// The target and the error through their filters, the error's derivative through its, the
    /// integrator, and the target's derivative.
    pub target: f32,
    pub error: f32,
    pub derivative: f32,
    pub integrator: f32,
    pub target_derivative: f32,
    /// 1 until its first update: the filters then take their inputs as they are
    /// (`_flags._reset_filter`).
    pub reset: f32,
    /// The P and D terms it last gave.
    pub p: f32,
    pub d: f32,
}

impl PidState {
    /// Having done nothing.
    pub fn new() -> PidState {
        PidState { target: 0.0, error: 0.0, derivative: 0.0, integrator: 0.0, target_derivative: 0.0, reset: 1.0, p: 0.0, d: 0.0 }
    }
}

impl Default for PidState {
    fn default() -> PidState {
        PidState::new()
    }
}

/// A step: P, I and D together for `target` against `measurement`, a time `dt` on.
///
/// `AC_PID::update_all` (`AC_PID.cpp:196` to `:310`): the target through its low-pass, the error
/// (the filtered target less the measurement) through its, the error's derivative through its;
/// then the integrator (`update_i`, `:335`): it grows only if `limit` is not set or the error is
/// against it, and is held to `imax`; then P and D scaled by `pd_scale` and held to `pdmax`. The
/// first update takes the target and the error as they are and has no derivative. With no notch
/// (`_NTF`, `_NEF` 0) and no slew limit (`_SMAX` 0: its modifier is 1).
pub fn pid_update(p: &PidParams, s: &mut PidState, target: f32, measurement: f32, dt: f32, limit: bool, pd_scale: f32, i_scale: f32) -> f32 {
    if s.reset > 0.5 {
        s.reset = 0.0;
        s.target = target;
        s.error = s.target - measurement;
        s.derivative = 0.0;
        s.target_derivative = 0.0;
    } else {
        let target_last = s.target;
        s.target += lowpass_alpha(dt, p.filt_t_hz) * (target - s.target);
        let error_last = s.error;
        let error = s.target - measurement;
        s.error += lowpass_alpha(dt, p.filt_e_hz) * (error - s.error);
        if dt > 0.0 {
            let derivative = (s.error - error_last) / dt;
            s.derivative += lowpass_alpha(dt, p.filt_d_hz) * (derivative - s.derivative);
            s.target_derivative = (s.target - target_last) / dt;
        }
    }

    // The integrator.
    if p.ki != 0.0 && dt > 0.0 {
        if !limit || (s.integrator > 0.0 && s.error < 0.0) || (s.integrator < 0.0 && s.error > 0.0) {
            s.integrator += (s.error * p.ki) * i_scale * dt;
            s.integrator = s.integrator.clamp(-p.imax, p.imax);
        }
    } else {
        s.integrator = 0.0;
    }

    let mut p_out = s.error * p.kp * pd_scale;
    let mut d_out = s.derivative * p.kd * pd_scale;
    if p.pdmax > 0.0 {
        let sum = (p_out + d_out).abs();
        if sum > p.pdmax {
            let scale = p.pdmax / sum;
            p_out *= scale;
            d_out *= scale;
        }
    }
    s.p = p_out;
    s.d = d_out;
    p_out + d_out + s.integrator
}

/// The feed-forward it gives with that (`AC_PID::get_ff`, `:368`): on the filtered target and on
/// its derivative.
pub fn pid_ff(p: &PidParams, s: &PidState) -> f32 {
    s.target * p.kff + s.target_derivative * p.kdff
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    /// ArduCopter's roll rate controller by default.
    fn roll() -> PidParams {
        PidParams { kp: 0.135, ki: 0.135, kd: 0.0036, kff: 0.0, kdff: 0.0, imax: 0.5, filt_t_hz: 20.0, filt_e_hz: 0.0, filt_d_hz: 20.0, pdmax: 0.0, _pad0: 0.0, _pad1: 0.0 }
    }

    #[test]
    fn the_first_update_takes_its_inputs_as_they_are() {
        // A target of 1 rad/s at rest: the error 1, P 0.135, the integrator a step's worth
        // (0.135 * 0.0025), no derivative.
        let (p, mut s) = (roll(), PidState::new());
        let out = pid_update(&p, &mut s, 1.0, 0.0, 0.0025, false, 1.0, 1.0);
        assert!((s.error - 1.0).abs() < 1e-7 && (s.p - 0.135).abs() < 1e-7 && s.d == 0.0);
        assert!((s.integrator - 0.0003375).abs() < 1e-8 && (out - 0.1353375).abs() < 1e-7);
    }

    #[test]
    fn a_step_in_the_target_comes_through_its_low_pass() {
        // Settled at no target, then asked 1: the target moves by the 20 Hz filter's alpha at
        // 400 Hz, 0.23906, so the error is 0.23906, P 0.032273, and the derivative is
        // 0.23906 / 0.0025 = 95.62 through the same alpha: 22.86, D 0.0823.
        let (p, mut s) = (roll(), PidState::new());
        pid_update(&p, &mut s, 0.0, 0.0, 0.0025, false, 1.0, 1.0);
        pid_update(&p, &mut s, 1.0, 0.0, 0.0025, false, 1.0, 1.0);
        assert!((s.target - 0.23906).abs() < 1e-5 && (s.p - 0.032273).abs() < 1e-5, "{s:?}");
        assert!((s.derivative - 22.860).abs() < 2e-2 && (s.d - 0.08230).abs() < 1e-4, "{s:?}");
    }

    #[test]
    fn a_limited_integrator_shrinks_and_does_not_grow() {
        let (p, mut s) = (roll(), PidState::new());
        s.reset = 0.0;
        s.integrator = 0.1;
        s.target = 1.0;
        // The error with it: held.
        pid_update(&p, &mut s, 1.0, 0.0, 0.0025, true, 1.0, 1.0);
        assert_eq!(s.integrator, 0.1);
        // Against it: it shrinks.
        s.target = -1.0;
        pid_update(&p, &mut s, -1.0, 0.0, 0.0025, true, 1.0, 1.0);
        assert!(s.integrator < 0.1);
        // And it is held to its most.
        s.integrator = 0.4999;
        s.target = 5.0;
        for _ in 0..10 {
            pid_update(&p, &mut s, 5.0, 0.0, 0.0025, false, 1.0, 1.0);
        }
        assert_eq!(s.integrator, 0.5);
    }
}
