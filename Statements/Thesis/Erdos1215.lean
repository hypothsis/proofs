/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1215.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1215. -/
import Mathlib

namespace Thesis.Erdos1215

/-!
# Erdős problem 1215

*Source:* https://www.erdosproblems.com/1215

Stated on the Thesis board for state unit 2386 and accepted after review.
-/

namespace Erdos1215

open Polynomial Set

/-- Erdős problem 1215, as asked (the recorded answer is no, by Mac Lane): there is a constant `C` such that for every complex polynomial `P` of positive degree with `P(0) = 1` and all roots on the unit circle, there is a continuous path `γ : [0, 1] → ℂ` from `0` to a point of the unit circle, lying in `{z : |P z| < 1}`, of length (total variation) at most `C`. -/
theorem erdos_1215 :
    ∃ C : ℝ, ∀ P : ℂ[X], 0 < P.natDegree → P.eval 0 = 1 → (∀ z : ℂ, P.IsRoot z → ‖z‖ = 1) →
      ∃ γ : ℝ → ℂ, ContinuousOn γ (Icc 0 1) ∧ γ 0 = 0 ∧ ‖γ 1‖ = 1 ∧
        (∀ t ∈ Icc (0 : ℝ) 1, ‖P.eval (γ t)‖ < 1) ∧
        eVariationOn γ (Icc 0 1) ≤ ENNReal.ofReal C := by
  sorry

end Erdos1215

end Thesis.Erdos1215
