/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1040.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1040. -/
import Mathlib

namespace Thesis.Erdos1040

/-!
# Erdős problem 1040

*Source:* https://www.erdosproblems.com/1040

Stated on the Thesis board for state unit 2357 and accepted after review.
-/

open MeasureTheory ENNReal

namespace Erdos1040

/-- The `n`-th diameter of `F ⊆ ℂ`: the supremum over `z_1, …, z_n ∈ F` of `(∏_{i<j} |z_i - z_j|)^{2/(n(n-1))}`. -/
noncomputable def nthDiameter (F : Set ℂ) (n : ℕ) : ℝ≥0∞ :=
  ⨆ (z : Fin n → ℂ) (_ : ∀ i, z i ∈ F),
    ((∏ i : Fin n, ∏ j ∈ Finset.Ioi i, ‖z i - z j‖₊ : NNReal) : ℝ≥0∞) ^ ((2 : ℝ) / (n * (n - 1)))

/-- The transfinite diameter of `F ⊆ ℂ` (Fekete): the limit of the non-increasing sequence of `n`-th diameters, which equals their infimum over `n ≥ 2` (`⊤` when `F` is unbounded). -/
noncomputable def transfiniteDiameter (F : Set ℂ) : ℝ≥0∞ :=
  ⨅ (n : ℕ) (_ : 2 ≤ n), nthDiameter F n

/-- `μ(F)`: the infimum of the area (Lebesgue measure) of `{z : |f(z)| < 1}` over all polynomials `f = ∏_{i=1}^n (z - z_i)` with `n ≥ 1` and every `z_i ∈ F`. -/
noncomputable def mu (F : Set ℂ) : ℝ≥0∞ :=
  ⨅ (n : ℕ) (_ : 1 ≤ n) (z : Fin n → ℂ) (_ : ∀ i, z i ∈ F),
    volume {x : ℂ | ‖∏ i, (x - z i)‖ < 1}

/-- Erdős Problem 1040 (Erdős, Herzog, and Piranian). Let `F ⊆ ℂ` be a closed infinite set, and let `μ(F)` be the infimum of `|{z : |f(z)| < 1}|` as `f` ranges over all polynomials of the shape `∏ (z - z_i)` with `z_i ∈ F`. Is `μ(F)` determined by the transfinite diameter of `F`? In particular, is `μ(F) = 0` whenever the transfinite diameter of `F` is `≥ 1`? The particular question is stated, as its answer being yes. -/
theorem erdos_1040 :
    ∀ F : Set ℂ, IsClosed F → F.Infinite → 1 ≤ transfiniteDiameter F → mu F = 0 := by
  sorry

end Erdos1040

end Thesis.Erdos1040
