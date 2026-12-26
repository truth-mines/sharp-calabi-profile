/- SPDX-License-Identifier: MIT -/
module

public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Challenge: Sharp Finite-Interval Bound and Stability in Calabi's Focusing Criterion

For a continuous nonnegative focusing potential `K` on `(0, L)` (`L = 1/r` for `r > 0`, `L = ∞`
for `r = 0`) admitting a positive `C²` supersolution `y'' + K y ≤ 0`, `sharp_calabi_profile`
establishes the sharp strict finite-interval bound
`∫_a^b √K + (1/2) ∫_a^b (√K - m)² / m < arcosh √(b(1 - r a) / (a(1 - r b)))`
(with nonnegative weighted `L²` defect `defect r a b K` around the optimal profile
`m = profile r a b`) together with smooth localized exact-solution witnesses (`Model r a b K`)
whose integrals `∫_a^b √K` approach the bound arbitrarily closely.
-/

@[expose] public section

open Real Set
open scoped ContDiff

namespace SharpCalabiProfile
noncomputable section

/-- For `r = 0` the domain is the entire positive half-line `(0, ∞)`. For `r > 0` the right endpoint
is `1 / r`. -/
def ray (r : ℝ) : Set ℝ := {x | 0 < x ∧ r * x < 1}

/-- Nonnegative continuous focusing potential on `ray r` admitting a positive `C²` supersolution of
`y'' + K y ≤ 0`. -/
def Admissible (r : ℝ) (K : ℝ → ℝ) : Prop :=
  ContinuousOn K (ray r) ∧ (∀ x ∈ ray r, 0 ≤ K x) ∧
  ∃ y : ℝ → ℝ, ContDiffOn ℝ 2 y (ray r) ∧
    ∀ x ∈ ray r, 0 < y x ∧ deriv (deriv y) x + K x * y x ≤ 0

/-- Smooth localized witness supported in `(a, b)` solving the scalar Jacobi equation `y'' + K y = 0`
with a smooth positive solution on `ray r`. -/
def Model (r a b : ℝ) (K : ℝ → ℝ) : Prop :=
  ContDiffOn ℝ ∞ K (ray r) ∧
  (∀ x ∈ ray r, x ∉ Ioo a b → K x = 0) ∧
  ∃ y : ℝ → ℝ, ContDiffOn ℝ ∞ y (ray r) ∧
    ∀ x ∈ ray r, 0 < y x ∧ deriv (deriv y) x + K x * y x = 0

/-- Sharp finite-interval Calabi focusing threshold `arcosh √(b (1 - r a) / (a (1 - r b)))`. -/
def bound (r a b : ℝ) : ℝ :=
  arcosh √(b * (1 - r * a) / (a * (1 - r * b)))

/-- Optimal profile for `√K` on `[a, b]`. -/
def profile (r a b x : ℝ) : ℝ :=
  √(b * (b - a) * (1 - r * a)) /
    (2 * b * x - (1 + r * (b - a)) * x ^ 2 - a * b)

/-- Total square-root curvature mass `∫_a^b √(K x) dx`. -/
def mass (a b : ℝ) (K : ℝ → ℝ) : ℝ := ∫ x in a..b, √(K x)

/-- Weighted `L²` stability remainder `(1/2) ∫_a^b (√(K x) - profile r a b x)² / profile r a b x dx`. -/
def defect (r a b : ℝ) (K : ℝ → ℝ) : ℝ :=
  ∫ x in a..b, (√(K x) - profile r a b x) ^ 2 / (2 * profile r a b x)

/-- Sharp strict bound with nonnegative stability defect, and optimality at every interior window
`[a, b] ⊂ ray r`, witnessed by smooth localized potentials admitting positive exact Jacobi
solutions. -/
theorem sharp_calabi_profile :
    ∀ r a b : ℝ, 0 ≤ r → 0 < a → a < b → r * b < 1 →
      (∀ K : ℝ → ℝ, Admissible r K →
        0 ≤ defect r a b K ∧ mass a b K + defect r a b K < bound r a b) ∧
      ∀ c < bound r a b, ∃ K : ℝ → ℝ,
        Admissible r K ∧ Model r a b K ∧ c < mass a b K := by
  sorry

end
end SharpCalabiProfile

end
