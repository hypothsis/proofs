/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1039.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1039. -/
import Mathlib

namespace Thesis.Erdos1039

/-!
# Erdős problem 1039

*Source:* https://www.erdosproblems.com/1039

Stated on the Thesis board for state unit 2356 and accepted after review.
-/

namespace Erdos1039

/-- Erdős Problem 1039 (Erdős, Herzog, and Piranian). Let `f(z) = ∏_{i=1}^n (z - z_i) ∈ ℂ[z]` with `|z_i| ≤ 1` for all `i`. Let `ρ(f)` be the radius of the largest disc which is contained in `{z : |f(z)| < 1}`. Determine the behaviour of `ρ(f)`; in particular, is it always true that `ρ(f) ≫ 1/n`? Stated as the answer being yes: there is `c > 0` such that for every `n ≥ 1` and all `z_1, …, z_n` in the closed unit disc, the set `{z : |f(z)| < 1}` contains an open disc of radius `c / n`. -/
theorem erdos_1039 :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n → ∀ z : Fin n → ℂ, (∀ i, ‖z i‖ ≤ 1) →
      ∃ w : ℂ, Metric.ball w (c / n) ⊆ {x : ℂ | ‖∏ i, (x - z i)‖ < 1} := by
  sorry

end Erdos1039

end Thesis.Erdos1039
