//! Calibration from a stand (NEXUS_FORK.md, Phase 4's calibration tool, for the parameters the
//! model has now; Sighthound's F1.md, 1.11): a surface's `cl0`, `cl_alpha`, `cd0` and `k` from its
//! lift and drag measured at angles of attack and airspeeds, by Gauss-Newton through
//! [`coefficients`] (the function the kernel runs: no second copy of the formula); a thruster's
//! `max_thrust` and `torque` from its thrust and reaction torque against its command, by least
//! squares. Its stall and blend stay as given. The plan's `fit_vane` and `fit_prop` fit a vane's
//! immersion in the wash and a propeller's `kf`, `k_h` and advance curve, which the model does not
//! have until the vectoring phase: these names are kept for them.
//!
//! [`stand_surface`] and [`stand_thruster`] make a stand's samples from the model itself, through
//! [`surface_forces`] and [`thruster_wrench`], so a round trip tests the fit's conventions (its
//! angle of attack, its dynamic pressure, its area) against the model's.

use glamx::{Quat, Vec3};

use crate::model::{coefficients, surface_forces, thruster_wrench};
use crate::types::{AeroSurface, Thruster};

/// A surface on a stand: the air at `alpha` (rad) to its chord at `airspeed` (m/s, across its
/// span) in air of `rho`; the lift (N, along the model's lift direction) and the drag (N, along
/// the air) measured.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct SurfaceSample {
    pub alpha: f32,
    pub airspeed: f32,
    pub rho: f32,
    pub lift: f32,
    pub drag: f32,
}

/// A thruster on a stand: its command (0 to 1, settled), its thrust (N) and the reaction torque
/// about its axis (N m, positive along the axis).
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct ThrustSample {
    pub command: f32,
    pub thrust: f32,
    pub torque: f32,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct SurfaceFit {
    pub cl0: f32,
    pub cl_alpha: f32,
    pub cd0: f32,
    pub k: f32,
    /// The root mean square of what is left (N), lift and drag together, and over the mean force.
    pub residual: f32,
    pub relative: f32,
    pub iterations: usize,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct ThrusterFit {
    pub max_thrust: f32,
    pub torque: f32,
    pub residual: f32,
    pub relative: f32,
}

/// A surface's samples at each angle and airspeed, made by the model through [`surface_forces`]:
/// the surface turned so the air meets it at the angle, moving through still air.
pub fn stand_surface(s: &AeroSurface, alphas: &[f32], airspeeds: &[f32], rho: f32) -> Vec<SurfaceSample> {
    let mut out = Vec::new();
    for &alpha in alphas {
        for &v in airspeeds {
            // turn = rotation * s.rotation: a turn of -alpha about the span (y) puts the air, moving
            // along +x, at alpha to the chord; the surface's own frame undone first.
            let turn = Quat::from_axis_angle(Vec3::Y, -alpha);
            let rotation = turn * s.rotation.inverse();
            let translation = -(rotation * s.position);
            let o = surface_forces(rotation, translation, Vec3::ZERO, Vec3::X * v, Vec3::ZERO, Vec3::ZERO, rho, 0.0, s);
            // The lift along the model's lift direction (the air's way crossed with the span: +z
            // here), the drag along the air.
            out.push(SurfaceSample { alpha, airspeed: v, rho, lift: o.lift.z, drag: -o.drag.x });
        }
    }
    out
}

/// A thruster's samples at each command, made by the model through [`thruster_wrench`].
pub fn stand_thruster(t: &Thruster, commands: &[f32]) -> Vec<ThrustSample> {
    commands
        .iter()
        .map(|&c| {
            let thrust = t.max_thrust * c.clamp(0.0, 1.0);
            let position = t.position;
            let (f, tq) = thruster_wrench(Quat::IDENTITY, -position, Vec3::ZERO, thrust, t);
            let axis = t.axis.normalize();
            ThrustSample { command: c, thrust: f.dot(axis), torque: tq.dot(axis) }
        })
        .collect()
}

/// A surface's `cl0`, `cl_alpha`, `cd0` and `k` fitted to its samples, from `s` as it is. Refused,
/// naming why, if the samples cannot settle a parameter: fewer than three angles under its stall
/// (two settle cl0 and cl_alpha; k needs a spread of lift), or none with air moving.
pub fn fit_surface(samples: &[SurfaceSample], s: &AeroSurface) -> Result<SurfaceFit, String> {
    let under: Vec<SurfaceSample> = samples.iter().copied().filter(|x| x.alpha.abs() < s.alpha0 && x.airspeed > 0.0 && x.rho > 0.0).collect();
    let mut angles: Vec<f32> = under.iter().map(|x| x.alpha).collect();
    angles.sort_by(f32::total_cmp);
    angles.dedup_by(|a, b| (*a - *b).abs() < 1e-6);
    if angles.len() < 2 {
        return Err(format!("{} angle(s) under its stall: cl0 and cl_alpha need two", angles.len()));
    }
    if angles.len() < 3 {
        return Err("two angles under its stall: k needs a spread of lift, three angles at the least".into());
    }
    let predict = |p: &[f64; 4], x: &SurfaceSample| -> (f64, f64) {
        let mut t = *s;
        (t.cl0, t.cl_alpha, t.cd0, t.k) = (p[0] as f32, p[1] as f32, p[2] as f32, p[3] as f32);
        let (cl, cd, _) = coefficients(x.alpha, &t);
        let qs = 0.5 * x.rho as f64 * (x.airspeed as f64).powi(2) * s.area as f64;
        (qs * cl as f64, qs * cd as f64)
    };
    // Each residual in coefficient terms (over q S), so every sample counts alike.
    let residuals = |p: &[f64; 4]| -> Vec<f64> {
        under
            .iter()
            .flat_map(|x| {
                let qs = 0.5 * x.rho as f64 * (x.airspeed as f64).powi(2) * s.area as f64;
                let (l, d) = predict(p, x);
                [(x.lift as f64 - l) / qs, (x.drag as f64 - d) / qs]
            })
            .collect()
    };
    let mut p = [s.cl0 as f64, s.cl_alpha as f64, s.cd0 as f64, s.k as f64];
    let mut iterations = 0;
    for it in 1..=50 {
        iterations = it;
        let r = residuals(&p);
        let mut j = vec![[0.0f64; 4]; r.len()];
        for k in 0..4 {
            let h = 1e-4 * p[k].abs().max(1e-2);
            let (mut up, mut down) = (p, p);
            up[k] += h;
            down[k] -= h;
            let (ru, rd) = (residuals(&up), residuals(&down));
            for (row, jr) in j.iter_mut().enumerate() {
                jr[k] = (ru[row] - rd[row]) / (2.0 * h);
            }
        }
        // (J^T J) dp = -J^T r
        let mut a = [[0.0f64; 4]; 4];
        let mut b = [0.0f64; 4];
        for (row, jr) in j.iter().enumerate() {
            for m in 0..4 {
                b[m] -= jr[m] * r[row];
                for n in 0..4 {
                    a[m][n] += jr[m] * jr[n];
                }
            }
        }
        let dp = solve4(a, b).ok_or("the samples do not settle the four parameters together")?;
        for k in 0..4 {
            p[k] += dp[k];
        }
        if dp.iter().zip(&p).all(|(d, v)| d.abs() <= 1e-9 * v.abs().max(1e-3)) {
            break;
        }
    }
    let (mut sq, mut size) = (0.0f64, 0.0f64);
    for x in &under {
        let (l, d) = predict(&p, x);
        sq += (x.lift as f64 - l).powi(2) + (x.drag as f64 - d).powi(2);
        size += (x.lift as f64).hypot(x.drag as f64);
    }
    let residual = (sq / (2 * under.len()) as f64).sqrt();
    Ok(SurfaceFit { cl0: p[0] as f32, cl_alpha: p[1] as f32, cd0: p[2] as f32, k: p[3] as f32, residual: residual as f32, relative: (residual / (size / under.len() as f64).max(1e-12)) as f32, iterations })
}

/// A thruster's `max_thrust` and `torque` fitted to its samples (its spin as given): thrust =
/// max_thrust x command, the reaction torque = -spin x torque x thrust, each by least squares.
/// Refused if no sample has a command over 0.
pub fn fit_thruster(samples: &[ThrustSample], t: &Thruster) -> Result<ThrusterFit, String> {
    let on: Vec<ThrustSample> = samples.iter().copied().filter(|x| x.command > 0.0).collect();
    if on.is_empty() {
        return Err("no sample has a command over 0: max_thrust needs one".into());
    }
    let (mut cc, mut ct) = (0.0f64, 0.0f64);
    for x in &on {
        let c = x.command.clamp(0.0, 1.0) as f64;
        cc += c * c;
        ct += c * x.thrust as f64;
    }
    let max_thrust = ct / cc;
    let (mut tt, mut tq) = (0.0f64, 0.0f64);
    for x in &on {
        tt += (x.thrust as f64).powi(2);
        tq += -(t.spin as f64) * x.torque as f64 * x.thrust as f64;
    }
    let torque = if tt > 0.0 { tq / tt } else { 0.0 };
    let (mut sq, mut size) = (0.0f64, 0.0f64);
    for x in &on {
        let thrust = max_thrust * x.command.clamp(0.0, 1.0) as f64;
        sq += (x.thrust as f64 - thrust).powi(2);
        size += x.thrust as f64;
    }
    let residual = (sq / on.len() as f64).sqrt();
    Ok(ThrusterFit { max_thrust: max_thrust as f32, torque: torque as f32, residual: residual as f32, relative: (residual / (size / on.len() as f64).max(1e-12)) as f32 })
}

/// A 4 by 4 system by Gaussian elimination with partial pivoting.
fn solve4(mut a: [[f64; 4]; 4], mut b: [f64; 4]) -> Option<[f64; 4]> {
    for c in 0..4 {
        let p = (c..4).max_by(|x, y| a[*x][c].abs().total_cmp(&a[*y][c].abs()))?;
        if a[p][c].abs() < 1e-14 {
            return None;
        }
        a.swap(c, p);
        b.swap(c, p);
        for r in c + 1..4 {
            let f = a[r][c] / a[c][c];
            for k in c..4 {
                a[r][k] -= f * a[c][k];
            }
            b[r] -= f * b[c];
        }
    }
    let mut x = [0.0; 4];
    for r in (0..4).rev() {
        x[r] = (b[r] - (r + 1..4).map(|k| a[r][k] * x[k]).sum::<f64>()) / a[r][r];
    }
    Some(x)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn wing() -> AeroSurface {
        AeroSurface {
            rotation: Quat::from_axis_angle(Vec3::X, 0.3),
            position: Vec3::new(0.2, 0.1, -0.4),
            area: 0.18,
            chord: 0.2,
            cl0: 0.3,
            cl_alpha: 4.6,
            cd0: 0.012,
            k: 0.045,
            cm0: -0.05,
            alpha0: 12f32.to_radians(),
            blend: 50.0,
            control: -1,
            control_tau: 0.0,
            _pad: [0; 2],
        }
    }

    /// A seeded noise of `size` (relative), xorshift.
    fn noisy(x: f32, size: f32, seed: &mut u64) -> f32 {
        *seed ^= *seed << 13;
        *seed ^= *seed >> 7;
        *seed ^= *seed << 17;
        let u = (*seed >> 11) as f64 / (1u64 << 53) as f64;
        x * (1.0 + size * (2.0 * u as f32 - 1.0))
    }

    fn angles() -> Vec<f32> {
        (-8..=10).map(|d| (d as f32).to_radians()).collect()
    }

    /// The round trip: samples made by the model with known constants, other than the start's, are
    /// fitted back within 1 %, without noise and with 0.5 % of it at seeds 1916, 7 and 23.
    #[test]
    fn a_surface_s_constants_come_back() {
        let truth = AeroSurface { cl0: 0.22, cl_alpha: 5.3, cd0: 0.017, k: 0.06, ..wing() };
        let samples = stand_surface(&truth, &angles(), &[8.0, 12.0, 16.0], 1.225);
        for noise in [None, Some(1916u64), Some(7), Some(23)] {
            let s: Vec<SurfaceSample> = match noise {
                None => samples.clone(),
                Some(mut seed) => samples.iter().map(|x| SurfaceSample { lift: noisy(x.lift, 0.005, &mut seed), drag: noisy(x.drag, 0.005, &mut seed), ..*x }).collect(),
            };
            let f = fit_surface(&s, &wing()).unwrap();
            for (got, want, name) in [(f.cl0, truth.cl0, "cl0"), (f.cl_alpha, truth.cl_alpha, "cl_alpha"), (f.cd0, truth.cd0, "cd0"), (f.k, truth.k, "k")] {
                assert!((got - want).abs() < 0.01 * want.abs(), "{name} {got} against {want} (noise {noise:?}): {f:?}");
            }
        }
    }

    /// Samples from another stall show in the residual: what the model cannot be fitted to says so.
    #[test]
    fn another_stall_shows_in_the_residual() {
        let truth = AeroSurface { alpha0: 8f32.to_radians(), ..wing() };
        let samples = stand_surface(&truth, &angles(), &[10.0], 1.225);
        let right = fit_surface(&stand_surface(&wing(), &angles(), &[10.0], 1.225), &wing()).unwrap();
        let wrong = fit_surface(&samples, &wing()).unwrap();
        assert!(right.relative < 1e-5, "{right:?}");
        assert!(wrong.relative > 100.0 * right.relative.max(1e-7) && wrong.relative > 0.01, "{wrong:?}");
    }

    #[test]
    fn too_few_angles_are_refused() {
        let s = stand_surface(&wing(), &[0.05], &[10.0, 12.0], 1.225);
        assert!(fit_surface(&s, &wing()).unwrap_err().contains("cl0 and cl_alpha"));
        let s = stand_surface(&wing(), &[0.0, 0.05], &[10.0], 1.225);
        assert!(fit_surface(&s, &wing()).unwrap_err().contains("k needs"));
    }

    #[test]
    fn a_thruster_s_constants_come_back() {
        let truth = Thruster { position: Vec3::new(0.1, 0.0, 0.1), max_thrust: 9.3, axis: Vec3::Y, torque: 0.021, spin: -1.0, lag: 0.03, control: 0, _pad: 0 };
        let start = Thruster { max_thrust: 5.0, torque: 0.01, ..truth };
        let samples = stand_thruster(&truth, &[0.2, 0.4, 0.6, 0.8, 1.0]);
        for noise in [None, Some(1916u64), Some(7), Some(23)] {
            let s: Vec<ThrustSample> = match noise {
                None => samples.clone(),
                Some(mut seed) => samples.iter().map(|x| ThrustSample { thrust: noisy(x.thrust, 0.005, &mut seed), torque: noisy(x.torque, 0.005, &mut seed), ..*x }).collect(),
            };
            let f = fit_thruster(&s, &start).unwrap();
            assert!((f.max_thrust - truth.max_thrust).abs() < 0.01 * truth.max_thrust, "{f:?}");
            assert!((f.torque - truth.torque).abs() < 0.01 * truth.torque, "{f:?}");
        }
    }
}
