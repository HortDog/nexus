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

/// A second-order low-pass's coefficients (b0, b1, b2, a1, a2) for a sample rate and a cutoff
/// (`DigitalBiquadFilter::compute_params`, `LowPassFilter2p.cpp:49`): a Butterworth, its cutoff
/// held under 0.4 of the sample rate. `None` for a cutoff of 0: no filter.
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub fn lp2_params(sample_hz: f32, cutoff_hz: f32) -> Option<[f32; 5]> {
    let cutoff = cutoff_hz.min(sample_hz * 0.4);
    if cutoff <= 0.0 || sample_hz <= 0.0 {
        return None;
    }
    let fr = sample_hz / cutoff;
    let ohm = (core::f32::consts::PI / fr).tan();
    let c = 1.0 + 2.0 * (core::f32::consts::PI / 4.0).cos() * ohm + ohm * ohm;
    let b0 = ohm * ohm / c;
    Some([b0, 2.0 * b0, b0, 2.0 * (ohm * ohm - 1.0) / c, (1.0 - 2.0 * (core::f32::consts::PI / 4.0).cos() * ohm + ohm * ohm) / c])
}

/// The filter a sample on (`DigitalBiquadFilter::apply`, `LowPassFilter2p.cpp:19`): the two delays
/// in `d1` and `d2`, the coefficients `b` (b0, b1, b2), `a1` and `a2`.
pub fn lp2(b: glamx::Vec3, a1: f32, a2: f32, d1: &mut glamx::Vec3, d2: &mut glamx::Vec3, sample: glamx::Vec3) -> glamx::Vec3 {
    let d0 = sample - *d1 * a1 - *d2 * a2;
    let out = d0 * b.x + *d1 * b.y + *d2 * b.z;
    *d2 = *d1;
    *d1 = d0;
    out
}

/// The delays of a filter that has always had `value` (`DigitalBiquadFilter::reset`, `:43`).
pub fn lp2_settled(a1: f32, a2: f32, value: glamx::Vec3) -> glamx::Vec3 {
    value * (1.0 / (1.0 + a1 + a2))
}

/// The rate ArduPilot takes its simulated inertial sensor to sample at, after `updates` of its
/// estimate (`AP_InertialSensor_Backend::_update_sensor_rate`, `AP_InertialSensor_Backend.cpp:74`):
/// from the sensor's nominal rate, a fifth of the way each second to the rate it sees, which it
/// takes to be no less than half and no more than twice what it has. Its low-passes are made for
/// this rate, and are set by it only until it is armed or 30 s have gone (`:62`, `:848`): a
/// simulator that gives it a sample a frame at 400 Hz and arms it after 31 s leaves it at the
/// 27th value, 401.55 Hz.
#[cfg(not(any(target_arch = "spirv", target_arch = "nvptx64")))]
pub fn sensor_rate_estimate(nominal_hz: f32, seen_hz: f32, updates: u32) -> f32 {
    let mut rate = nominal_hz;
    for _ in 0..updates {
        rate = 0.8 * rate + 0.2 * seen_hz.clamp(rate * 0.5, rate * 2.0);
    }
    rate
}

#[cfg(all(test, not(any(target_arch = "spirv", target_arch = "nvptx64"))))]
mod lp2_tests {
    use super::*;
    use glamx::Vec3;

    #[test]
    fn the_sensor_s_rate_goes_a_fifth_of_the_way_a_second() {
        // 1 000 nominal, 400 seen: 900, 810, 729 (each held to half of what it has), then
        // 0.8 * 729 + 80 = 663.2, ...; the eighth is 507.8 and the 27th 401.55 (F4.md, 4.4).
        assert!((sensor_rate_estimate(1000.0, 400.0, 3) - 729.0).abs() < 1e-3);
        assert!((sensor_rate_estimate(1000.0, 400.0, 4) - 663.2).abs() < 1e-2);
        assert!((sensor_rate_estimate(1000.0, 400.0, 8) - 507.8).abs() < 0.05);
        assert!((sensor_rate_estimate(1000.0, 400.0, 27) - 401.55).abs() < 0.05);
    }

    #[test]
    fn a_settled_two_pole_filter_passes_what_it_has_and_lags_a_ramp() {
        let c = lp2_params(401.55, 20.0).unwrap();
        let (b, a1, a2) = (Vec3::new(c[0], c[1], c[2]), c[3], c[4]);
        let mut d1 = lp2_settled(a1, a2, Vec3::splat(0.5));
        let mut d2 = d1;
        assert!((lp2(b, a1, a2, &mut d1, &mut d2, Vec3::splat(0.5)).x - 0.5).abs() < 1e-6);
        // A ramp of 1 a second sampled at 400 Hz: once settled the output lags by the filter's
        // delay, sqrt 2 / (2 pi 20) s of the 401.55 Hz it was made for, 11.29 ms of real time.
        let (mut d1, mut d2, mut out) = (Vec3::ZERO, Vec3::ZERO, 0.0);
        for k in 0..2000 {
            out = lp2(b, a1, a2, &mut d1, &mut d2, Vec3::splat(k as f32 / 400.0)).x;
        }
        let lag = 1999.0 / 400.0 - out;
        assert!((lag - 0.01129).abs() < 2e-4, "{lag}");
        assert!(lp2_params(400.0, 0.0).is_none());
    }
}
