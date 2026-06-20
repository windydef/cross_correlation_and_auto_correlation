# Cross Correlation, Auto Correlation, and 2nd-Order Kernel

Biomodeling course assignment exploring signal correlation (cross- and auto-) and second-order Volterra kernel modeling, implemented as an interactive GUI program.

## Overview

The project covers three areas:

1. **Correlation** — detecting similarity between two signals.
   - *Cross-correlation* `r_xy(ℓ) = Σ x(n) y(n−ℓ)` — similarity between two (possibly different) signals, one shifted by lag `ℓ`.
   - *Auto-correlation* `r_xx(ℓ) = Σ x(n) x(n−ℓ)` — a signal's similarity with a shifted copy of itself.
2. **2nd-order Volterra kernel** — modeling a nonlinear (memory/dynamic) system via the Volterra series, approximated parametrically with a **Linear–Nonlinear Cascade (LNC)** of an RC system.
3. **GUI program** — generates configurable signals (sine, impulse, Gaussian white noise) and computes/plots their correlation, plus a 3D kernel surface view.

## Theory

### Correlation properties
- Zero-lag auto-correlation equals signal energy: `E_x = Σ x²(n) = r_xx(0)`.
- Cauchy–Schwarz bound: `|r_xy(ℓ)| ≤ √(r_xx(0)·r_yy(0)) = √(E_x·E_y)`.
- Normalized correlation: `ρ_xy(ℓ) = r_xy(ℓ) / √(r_xx(0)·r_yy(0))`, with `|ρ_xy(ℓ)| ≤ 1`.

### Input–output view
Correlation maps onto an LTI block: for cross-correlation, input `= x(n)`, `h(n) = y(n)`; for auto-correlation, input `= x(n)`, `h(n) = x(n)` (signal correlated with itself).

### Applications
Radar, sonar, geology, and digital communication — e.g., locating a detected object. A received echo `y(n) = a·x(n−D) + w(n)` (attenuated, time-shifted transmit signal plus noise); correlating with the known transmit signal `x(n)` peaks at the delay `D`, while the uncorrelated noise term stays small.

### Volterra kernel modeling
- Linear systems → convolution. Nonlinear systems split into **non-memory (static)** → Taylor series, and **memory (dynamic)** → Volterra series.
- The 2nd-order Volterra kernel is not linear, so it's approximated parametrically via LNC:
  `h(τ₁, τ₂) = (1/RC)² · e^(−(τ₁+τ₂)RC)`
- Kernel order estimation methods: Explicit Least Squares — Orthogonal algorithms (OOA/FOA) and Basis Expansion (BEA / Laguerre expansion). Laguerre expansion reduces the kernel's polynomial coefficients.

## Experiments & Parameters

### Correlation experiments
1. Auto-correlation of `x[n]` (f₀, sampled at fs = 10·f₀).
2. Cross-correlation of `x[n]` and `y[n] = x[n−k]` for varying `k`.
3. Cross-correlation of two sines with different frequencies (f₂ > f₁), sampled at fs = 10·f₂.
4. Auto-correlation of `x[n]` plus Gaussian white noise (mean 0, σ = 0.5).
5. Cross-correlation of noisy `x[n]` and `y[n] = x[n−k]` (mean 0, σ = 0.5).

Typical settings: f = 10 Hz, A = 1 V, N = 100, Fs = 100 Hz; noise mean 0, σ ∈ {0, 0.5, 1}.

### 2nd-order kernel test parameters
| Parameter | Value |
|---|---|
| Resistor (R) | 10000 Ω (also tested 3 kΩ, 19 kΩ) |
| Capacitor (C) | 33 µF (also tested 3 µF, 15 µF) |
| Sampling frequency (Fs) | 1000 Hz |
| τ₁ | 100 |
| τ₂ | 100 |

## Key Findings

- Auto-correlation of a (noisy) sine yields a decaying oscillation peaking at lag 0; its period follows the input's. *(See note on damping terminology below.)*
- Cross-correlating a signal with a shifted copy of itself peaks at the shift `k`; sequences 0…(k−1) are oscillatory, and the result matches the auto-correlation displaced by `k`.
- Cross-correlating two different-frequency sines resembles the sum of the signals — useful for detecting an unknown signal's frequency by correlating against a known one.
- Two signals with different characteristics (e.g., white noise vs. sine) cross-correlate to ~0.
- White-noise auto-correlation approaches 0 for lag > 0 and peaks at lag 0 (no self-similarity except at zero shift).
- Adding white noise makes the cross-correlation's pre-peak oscillation amplitude unstable, tracking the noisy input amplitude.
- The 2nd-order kernel surface resembles a low-pass filter; increasing R and C raises the surface (larger amplitude) and affects bandwidth while preserving the low-pass shape.

## References

1. https://slideplayer.info/slide/3130777/
2. https://en.wikipedia.org/wiki/Volterra_series
3. https://repository.ugm.ac.id/135076/1/isnan%20manado.pdf
4. Vasilis Z. Marmarelis, *Nonlinear Dynamic Modeling of Physiological Systems*, IEEE, 2004.

---

### Notes on the source documents (not in the originals)

- **Auto-correlation equation:** Both PDFs print Eq. (2) as `Σ x(n)x(n)`, omitting the lag term. The correct definition `Σ x(n)x(n−ℓ)` is used above.
- **Swapped definitions:** Both PDFs' prose label cross- vs. auto-correlation inconsistently (the line describing "a signal with itself" is attached to *cross*-correlation). The standard convention is used above.
- **Damping terminology conflict:** The reports variously call the sine auto-/cross-correlation result "overdamp" and "underdamp." A decaying *oscillation* is properly **underdamped** (oscillatory with a decaying envelope); "overdamped" implies no oscillation. This needs verification against the intended meaning. [Medium confidence — based on standard control/signal terminology.]

---

## Author

**Windy Deftia M**  
Created in: 2018

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)