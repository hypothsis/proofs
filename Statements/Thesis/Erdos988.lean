/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos988.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos988. -/
import Mathlib

namespace Thesis.Erdos988

/-!
# Erdős problem 988

*Source:* https://www.erdosproblems.com/988

Stated on the Thesis board for state unit 2536 and accepted after review.
-/

open MeasureTheory

namespace Erdos988

/-- Euclidean space `ℝ³`. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The unit sphere `S² ⊆ ℝ³`. -/
abbrev S2 : Set E3 := Metric.sphere 0 1

/-- The closed spherical cap `{x ∈ S² : ⟪x, c⟫ ≥ t}` with pole `c` and height `t`. -/
def cap (c : E3) (t : ℝ) : Set E3 := {x | x ∈ S2 ∧ t ≤ inner ℝ x c}

/-- The surface area of `C ⊆ S²` divided by the surface area of `S²`, using Mathlib's
rotation-invariant measure on the unit sphere (proportional to surface area). -/
noncomputable def areaFrac (C : Set E3) : ℝ :=
  ((volume : Measure E3).toSphere (Subtype.val ⁻¹' C)).toReal /
    ((volume : Measure E3).toSphere Set.univ).toReal

/-- Erdős Problem 988. For a finite `P ⊆ S²` let `D(P) = sup_C ||P ∩ C| - α_C |P||`, the supremum
over spherical caps `C`, where `α_C` is the surface area of `C` divided by that of `S²`. Is it true
that `min_{P ⊆ S², |P| = n} D(P) → ∞` as `n → ∞`?

The limit is unfolded: for every `M` there is `n₀` such that every `P ⊆ S²` with `|P| = n ≥ n₀` has
a cap `C` with `||P ∩ C| - α_C n| > M`. Caps are the closed caps `{x ∈ S² : ⟪x, c⟫ ≥ t}`,
`‖c‖ = 1`; open caps give the same supremum for a finite set. -/
theorem erdos_988 :
    ∀ M : ℝ, ∃ n₀ : ℕ, ∀ P : Finset E3, (P : Set E3) ⊆ S2 → n₀ ≤ P.card →
      ∃ c : E3, ‖c‖ = 1 ∧ ∃ t : ℝ,
        M < |((P : Set E3) ∩ cap c t).ncard - P.card * areaFrac (cap c t)| := by
  sorry

end Erdos988

end Thesis.Erdos988
