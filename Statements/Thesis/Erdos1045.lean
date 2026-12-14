/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1045.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1045. -/
import Mathlib

namespace Thesis.Erdos1045

/-!
# Erdős problem 1045

*Source:* https://www.erdosproblems.com/1045

Stated on the Thesis board for state unit 2358 and accepted after review.
-/

namespace Erdos1045

open Complex

/-- `Δ(z) = ∏_{i ≠ j} |z_i - z_j|`, over ordered pairs of distinct indices. -/
noncomputable def Delta {n : ℕ} (z : Fin n → ℂ) : ℝ :=
  ∏ p ∈ (Finset.univ : Finset (Fin n)).offDiag, ‖z p.1 - z p.2‖

/-- The vertices of the regular `n`-gon whose largest pairwise distance is exactly `2`. For odd `n` the circumradius is `1 / cos (π / (2n))`, since the longest diagonal is `2 R cos (π / (2n))`. -/
noncomputable def regularPolygon (n : ℕ) : Fin n → ℂ :=
  fun k => ((1 / Real.cos (Real.pi / (2 * n)) : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * (k : ℕ) / n)

/-- Erdős problem 1045, the part the source records as open: for every odd `n ≥ 3`, among all `n` complex numbers with `|z_i - z_j| ≤ 2` for all `i, j`, the value `Δ = ∏_{i ≠ j} |z_i - z_j|` is largest for the vertices of the regular `n`-gon of diameter `2`. -/
theorem erdos_1045 : ∀ n : ℕ, 3 ≤ n → Odd n →
    ∀ z : Fin n → ℂ, (∀ i j, ‖z i - z j‖ ≤ 2) → Delta z ≤ Delta (regularPolygon n) := by
  sorry

end Erdos1045

end Thesis.Erdos1045
