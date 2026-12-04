//! ArduPilot's first-order low-pass as the cascade uses it (`libraries/Filter/LowPassFilter.cpp`).

#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// The alpha of a low-pass of cutoff `cutoff_hz` over a step `dt` (`calc_lowpass_alpha_dt`,
/// `AP_Math.cpp:418`): 1 (no filter) for a cutoff of 0, dt / (dt + 1 / (2 pi cutoff)) otherwise.
pub fn lowpass_alpha(dt: f32, cutoff_hz: f32) -> f32 {
    if cutoff_hz <= 0.0 {
        return 1.0;
    }
    if dt <= 0.0 {
        return 0.0;
    }
    let rc = 1.0 / (2.0 * core::f32::consts::PI * cutoff_hz);
    dt / (dt + rc)
}

/// A low-pass a sample on (`DigitalLPF::_apply`): the output toward the sample by `alpha`.
pub fn lowpass(state: f32, sample: f32, alpha: f32) -> f32 {
    state + (sample - state) * alpha
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    #[test]
    fn a_cutoff_of_nothing_is_no_filter() {
        assert_eq!(lowpass_alpha(0.0025, 0.0), 1.0);
        assert_eq!(lowpass(0.3, 0.7, lowpass_alpha(0.0025, 0.0)), 0.7);
        // 20 Hz at 400 Hz: 0.0025 / (0.0025 + 1 / (2 pi 20)) = 0.2391.
        assert!((lowpass_alpha(0.0025, 20.0) - 0.23906).abs() < 1e-5);
    }
}
