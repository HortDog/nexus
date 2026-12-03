//! PX4's two filters as the cascade uses them (`lib/mathlib/math/filter`): a second-order low-pass
//! and a first-order one.

use glamx::Vec3;
#[allow(unused_imports)]
use khal_std::num_traits::Float;

/// A second-order Butterworth low-pass a sample on (`LowPassFilter2p.hpp:79`, `apply`): the two
/// delays in `d1` and `d2`, the coefficients `b` (b0, b1, b2), `a1` and `a2`.
pub fn lp2(b: Vec3, a1: f32, a2: f32, d1: &mut Vec3, d2: &mut Vec3, sample: Vec3) -> Vec3 {
    let d0 = sample - *d1 * a1 - *d2 * a2;
    let out = d0 * b.x + *d1 * b.y + *d2 * b.z;
    *d2 = *d1;
    *d1 = d0;
    out
}

/// The same filter set to a value as if it had always been there (`LowPassFilter2p.hpp:101`,
/// `reset`), and that value through it.
pub fn lp2_reset(b: Vec3, a1: f32, a2: f32, d1: &mut Vec3, d2: &mut Vec3, sample: Vec3) -> Vec3 {
    let sum = 1.0 + a1 + a2;
    let d = if sum.abs() > crate::EPS { sample * (1.0 / sum) } else { sample };
    *d1 = d;
    *d2 = d;
    lp2(b, a1, a2, d1, d2, sample)
}

/// A first-order low-pass a sample on (`AlphaFilter.hpp:133`): `state` toward `sample` by `alpha`.
pub fn alpha_step(state: Vec3, sample: Vec3, alpha: f32) -> Vec3 {
    state + (sample - state) * alpha
}

/// The alpha of a first-order low-pass of time constant `tc` over a step `dt`
/// (`AlphaFilter.hpp:63`, `setParameters`); 1 where both are 0.
pub fn alpha_of(dt: f32, tc: f32) -> f32 {
    let denominator = tc + dt;
    if denominator > crate::EPS { dt / denominator } else { 1.0 }
}

/// A second-order low-pass's coefficients for a sample rate and a cutoff (`LowPassFilter2p.hpp:56`,
/// `set_cutoff_frequency`): (b, a1, a2). Not achievable (a cutoff of 0, or at or over half the
/// sample rate) is no filter: ((1, 0, 0), 0, 0).
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub fn lp2_coefficients(sample_freq: f32, cutoff_freq: f32) -> (Vec3, f32, f32) {
    let none = (Vec3::new(1.0, 0.0, 0.0), 0.0, 0.0);
    if sample_freq <= 0.0 || cutoff_freq <= 0.0 || cutoff_freq >= sample_freq / 2.0 || !sample_freq.is_finite() || !cutoff_freq.is_finite() {
        return none;
    }
    let cutoff = cutoff_freq.max(sample_freq * 0.001);
    let fr = sample_freq / cutoff;
    let ohm = (core::f32::consts::PI / fr).tan();
    let cos45 = (core::f32::consts::PI / 4.0).cos();
    let c = 1.0 + 2.0 * cos45 * ohm + ohm * ohm;
    let b0 = ohm * ohm / c;
    let (b1, b2) = (2.0 * b0, b0);
    let a1 = 2.0 * (ohm * ohm - 1.0) / c;
    let a2 = (1.0 - 2.0 * cos45 * ohm + ohm * ohm) / c;
    if !(b0.is_finite() && a1.is_finite() && a2.is_finite()) {
        return none;
    }
    (Vec3::new(b0, b1, b2), a1, a2)
}

/// A first-order low-pass's alpha for a sample rate and a cutoff (`AlphaFilter.hpp:74`,
/// `setCutoffFreq`), or `None` where PX4 says the cutoff is not achievable (and then does not
/// filter).
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub fn alpha_coefficient(sample_freq: f32, cutoff_freq: f32) -> Option<f32> {
    if sample_freq <= 0.0 || cutoff_freq <= 0.0 || cutoff_freq >= sample_freq / 2.0 || !sample_freq.is_finite() || !cutoff_freq.is_finite() {
        return None;
    }
    Some(alpha_of(1.0 / sample_freq, 1.0 / (core::f32::consts::TAU * cutoff_freq)))
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod tests {
    use super::*;

    #[test]
    fn the_low_pass_passes_what_is_constant_and_stops_what_is_fast() {
        let (b, a1, a2) = lp2_coefficients(250.0, 40.0);
        // Unity gain at 0 Hz: (b0 + b1 + b2) / (1 + a1 + a2) = 1.
        assert!(((b.x + b.y + b.z) / (1.0 + a1 + a2) - 1.0).abs() < 1e-5);
        // Reset to a value, it gives that value and goes on giving it.
        let (mut d1, mut d2) = (Vec3::ZERO, Vec3::ZERO);
        let x = Vec3::new(0.3, -0.7, 2.0);
        assert!((lp2_reset(b, a1, a2, &mut d1, &mut d2, x) - x).length() < 1e-5);
        assert!((lp2(b, a1, a2, &mut d1, &mut d2, x) - x).length() < 1e-5);
        // A Butterworth is 3 dB down at its cutoff: a 40 Hz sine at 250 Hz comes out at 0.707.
        let (mut d1, mut d2) = (Vec3::ZERO, Vec3::ZERO);
        let mut peak = 0.0f32;
        for n in 0..2000 {
            let s = (core::f32::consts::TAU * 40.0 * n as f32 / 250.0).sin();
            let y = lp2(b, a1, a2, &mut d1, &mut d2, Vec3::splat(s)).x;
            if n > 1000 {
                peak = peak.max(y.abs());
            }
        }
        assert!((peak - core::f32::consts::FRAC_1_SQRT_2).abs() < 0.01, "{peak}");
        // A cutoff at half the sample rate or over is no filter.
        assert_eq!(lp2_coefficients(250.0, 125.0), (Vec3::new(1.0, 0.0, 0.0), 0.0, 0.0));
        assert_eq!(lp2_coefficients(250.0, 0.0), (Vec3::new(1.0, 0.0, 0.0), 0.0, 0.0));
    }

    #[test]
    fn the_first_order_low_pass_is_dt_over_tc_plus_dt() {
        // 5 Hz at 125 Hz: tc = 1 / (2 pi 5) = 0.03183, dt = 0.008: alpha 0.2008.
        let a = alpha_coefficient(125.0, 5.0).unwrap();
        assert!((a - 0.008 / (0.008 + 0.031831)).abs() < 1e-5, "{a}");
        assert_eq!(alpha_coefficient(125.0, 0.0), None);
        assert_eq!(alpha_of(0.0, 0.0), 1.0);
        let s = alpha_step(Vec3::ZERO, Vec3::ONE, a);
        assert!((s.x - a).abs() < 1e-7);
    }
}
