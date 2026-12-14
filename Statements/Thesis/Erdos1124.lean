/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1124.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1124. -/
import Mathlib

namespace Thesis.Erdos1124

/-!
# Erdős problem 1124

*Source:* https://www.erdosproblems.com/1124

Stated on the Thesis board for state unit 2370 and accepted after review.
-/

namespace Erdos1124

/-- The Euclidean plane. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- The closed disc of radius `r` about the origin. -/
def disc (r : ℝ) : Set Plane := Metric.closedBall 0 r

/-- The closed axis-parallel square `[0, a] × [0, a]`. -/
def square (a : ℝ) : Set Plane := {x | ∀ i, 0 ≤ x i ∧ x i ≤ a}

/-- Tarski's circle-squaring problem (Erdős problem 1124), answer yes: for every radius `r > 0`, the closed disc of radius `r` and the closed square of side `√π · r` (the same area `π r²`) can each be cut into the same finite number of pairwise disjoint pieces, the pieces of the square being the images of the pieces of the disc under isometries of the plane. -/
theorem erdos_1124 : ∀ r : ℝ, 0 < r →
    ∃ (n : ℕ) (P Q : Fin n → Set Plane),
      Pairwise (Function.onFun Disjoint P) ∧ Pairwise (Function.onFun Disjoint Q) ∧
      (⋃ i, P i) = disc r ∧ (⋃ i, Q i) = square (Real.sqrt Real.pi * r) ∧
      ∀ i, ∃ g : Plane ≃ᵢ Plane, g '' P i = Q i := by
  sorry

end Erdos1124

end Thesis.Erdos1124
