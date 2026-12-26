# Optimal Finite-Interval Calabi Focusing Threshold with Weighted `L²` Stability

Standalone MIT-licensed Lean 4.35.0 formalization over Mathlib packaged for the [Palomar Registry](https://palomar-registry.org/).

## Mathematical Summary

For `r ≥ 0`, let `ray r = {x ∈ ℝ | 0 < x ∧ r * x < 1}` (`(0, ∞)` when `r = 0`, and `(0, 1 / r)` when `r > 0`). Suppose `K : ℝ → ℝ` is continuous and nonnegative on `ray r` and admits a positive `C²` supersolution of the scalar Jacobi inequality `y'' + K y ≤ 0` (`Admissible r K`).

For any interior window `0 < a < b` with `r * b < 1`, define:
- `bound r a b = arcosh √(b (1 - r a) / (a (1 - r b)))`
- `profile r a b x = √(b (b - a) (1 - r a)) / (2 b x - (1 + r (b - a)) x² - a b)`
- `mass a b K = ∫_a^b √(K x) dx`
- `defect r a b K = ∫_a^b (√(K x) - profile r a b x)² / (2 * profile r a b x) dx`

[`Challenge.lean`](Challenge.lean) states and [`Solution.lean`](Solution.lean) proves the headline theorem (`SharpCalabiProfile.sharp_calabi_profile`):

1. **Strict upper bound with weighted `L²` stability**: For every `Admissible r K`,
   `0 ≤ defect r a b K` and `mass a b K + defect r a b K < bound r a b`.
   In particular, the supremum `bound r a b` is never attained.
2. **Smooth localized exact-solution sharpness**: For every `c < bound r a b`, there exists `K` satisfying both `Admissible r K` and `Model r a b K` (`K` is `C^∞` on `ray r`, vanishes outside `(a, b)`, and admits a positive `C^∞` exact solution of `y'' + K y = 0` on `ray r`) with `c < mass a b K`.

At `r = 0`, `bound 0 a b = arcosh √(b / a)` is strictly smaller for every `b / a > 1` than Calabi's finite-interval threshold `√((1 + ½ log(b / a))² - 1)` ([Calabi, *Duke Math. J.* 34 (1967), 667–676](https://doi.org/10.1215/s0012-7094-67-03469-2); [Bianchini–Mari–Rigoli, *Mat. Contemp.* 40 (2011), Theorem 3, eq. (1.18)](https://doi.org/10.21711/231766362011/rmc405)).

**Scope note**: The Lean formalization proves the complete scalar ODE comparison, weighted `L²` stability, strict non-attainment, and smooth exact-solution sharpness theorem on `ray r`. Riemannian manifold volume-comparison and Lorentzian null-ray applications are motivating context and are not formalized in Lean here.

## Proof Architecture

- [`Challenge.lean`](Challenge.lean): Mathlib-only problem specification (`ray`, `Admissible`, `Model`, `bound`, `profile`, `mass`, `defect`, and `sharp_calabi_profile` with a `sorry` placeholder for Comparator).
- [`Solution.lean`](Solution.lean): Public proof matching `Challenge.lean` via the internal `SharpCalabiProfileImpl/` closure.
- `SharpCalabiProfileImpl/Results/SharpCalabiProfile/` (9 self-contained modules):
  - `Statement.lean`, `Solution.lean`: Upstream internal specification and theorem wrapper.
  - `Window.lean`, `Integral.lean`: Positivity of the quadratic denominator `P(t) = 2 b t - (1 + r (b - a)) t² - a b` on `[a, b]` and closed-form antiderivative evaluation `∫_a^b profile r a b = arcosh √(b (1 - r a) / (a (1 - r b)))`.
  - `Comparison.lean`, `Bound.lean`: Concavity boundary slope bounds `t z ≤ 1` and `(1 - r t) z ≥ -r` for `z = y' / y`, exact differential-inequality identity combining `mass + defect` with `((P z - P'/2) / (2 p))'`, and strict non-attainment.
  - `Model.lean`, `Transition.lean`, `Sharpness.lean`: Smooth monotone switching of Riccati expansions across `1 / t`, `P' / (2 P)`, and `-r / (1 - r t)` just inside `(a, b)`, exponentiating to positive `C^∞` exact Jacobi solutions approaching `bound r a b`.

## Verification and Provenance

- **Lean / Mathlib**: `leanprover/lean4:v4.35.0` and Mathlib `v4.35.0` (`lake build Challenge Solution`).
- **Axioms and hygiene**: `SharpCalabiProfile.sharp_calabi_profile` in `Solution.lean` depends strictly on `[propext, Classical.choice, Quot.sound]`, with zero `sorry` in `Solution.lean` and `SharpCalabiProfileImpl/`, zero `native_decide`, and zero `_private` constants in `Challenge.lean`.
- **Provenance**: Adapted from [`tomato414941/truth-mines`](https://github.com/tomato414941/truth-mines/tree/4d6dade46b8c48ee822f05f86506f092bc8bb82e/TruthMines/Results/SharpCalabiProfile) (commit `4d6dade46b8c48ee822f05f86506f092bc8bb82e`, PR #1717).
- **AI disclosure and review status**: AI agent workflows materially contributed to proof development, Lean formalization, and standalone packaging under the sponsorship and supervision of Toru Tanaka. No independent human mathematical peer review has been performed; only mechanical Lean 4.35.0 kernel and Palomar Comparator verification have been run.
