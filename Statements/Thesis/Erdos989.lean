/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos989.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos989. -/
import Mathlib

namespace Thesis.Erdos989

/-!
# Erdős problem 989

*Source:* https://www.erdosproblems.com/989

Stated on the Thesis board for state unit 2537 and accepted after review.
-/

namespace Erdos989

/-- The Euclidean plane `ℝ²`. -/
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- The disk error at center `x` and radius `r` exceeds `M`: either infinitely many terms of the
sequence lie in the open disk `B(x, r)` (so `N_A(x,r) = ∞`), or `|N_A(x,r) - π r²| > M`, where
`N_A(x,r) = #{j : |z_j - x| < r}` counts terms with multiplicity. -/
def ErrorExceeds (z : ℕ → E2) (x : E2) (r M : ℝ) : Prop :=
  {j | dist (z j) x < r}.Infinite ∨ M < |({j | dist (z j) x < r}.ncard : ℝ) - Real.pi * r ^ 2|

/-- Erdős Problem 989. Let `A = (z_j)_{j ≥ 1}` be an infinite sequence in `ℝ²` (repeated points
counted with multiplicity), let `N_A(x,r)` be the number of terms in the open disk of radius `r`
centered at `x`, and let `f_A(r) = sup_x |N_A(x,r) - π r²|`. Must `f_A(r)` be unbounded as
`r → ∞`, for every such sequence `A`?

This states the yes-or-no part (the problem also asks for the growth rate). "Unbounded as `r → ∞`"
is read as `limsup_{r → ∞} f_A(r) = ∞`: for every `M` and `R` there are `r > R` and a center `x` with
error above `M`. -/
theorem erdos_989 :
    ∀ z : ℕ → E2, ∀ M R : ℝ, ∃ r > R, ∃ x : E2, ErrorExceeds z x r M := by
  sorry

end Erdos989

end Thesis.Erdos989
