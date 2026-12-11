/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos991.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos991. -/
import Mathlib

namespace Thesis.Erdos991

/-!
# Erdős problem 991

*Source:* https://www.erdosproblems.com/991

Stated on the Thesis board for state unit 2538 and accepted after review.
-/

open MeasureTheory Filter

namespace Erdos991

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

/-- The product of the distances `|wᵢ - wⱼ|` over ordered pairs `i ≠ j` of points of `A`: the square
of the product over unordered pairs `i < j`, so it has the same maximizers. -/
noncomputable def distProd (A : Finset E3) : ℝ :=
  ∏ p ∈ A.offDiag, dist p.1 p.2

/-- `A` is an `n`-point subset of `S²` maximizing the product of pairwise distances among all
`n`-point subsets of `S²`. -/
def IsMaxProduct (n : ℕ) (A : Finset E3) : Prop :=
  A.card = n ∧ (A : Set E3) ⊆ S2 ∧
    ∀ B : Finset E3, B.card = n → (B : Set E3) ⊆ S2 → distProd B ≤ distProd A

/-- Erdős Problem 991. For each `n ≥ 1` let `Aₙ = {w₁, …, wₙ} ⊆ S²` maximize
`∏_{i<j} |wᵢ - wⱼ|` among all `n`-point subsets of the unit sphere. For a spherical cap `C` let `α_C`
be its surface area divided by that of `S²`. Is it true that, for every such sequence `(Aₙ)`,
`max_C ||Aₙ ∩ C| - n α_C| = o(n)` as `n → ∞`, the maximum over all spherical caps?

The `o(n)` is unfolded: for every `ε > 0`, for all large `n`, every cap has
`||Aₙ ∩ C| - n α_C| ≤ ε n`. Caps are the closed caps `{x ∈ S² : ⟪x, c⟫ ≥ t}`, `‖c‖ = 1`; open caps
give the same supremum for a finite set. -/
theorem erdos_991 :
    ∀ A : ℕ → Finset E3, (∀ n ≥ 1, IsMaxProduct n (A n)) →
      ∀ ε > (0 : ℝ), ∀ᶠ n in atTop, ∀ c : E3, ‖c‖ = 1 → ∀ t : ℝ,
        |((A n : Set E3) ∩ cap c t).ncard - n * areaFrac (cap c t)| ≤ ε * n := by
  sorry

end Erdos991

end Thesis.Erdos991
