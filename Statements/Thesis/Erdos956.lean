/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos956.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos956. -/
import Mathlib

namespace Thesis.Erdos956

/-!
# Erdős problem 956

*Source:* https://www.erdosproblems.com/956

Stated on the Thesis board for state unit 2533 and accepted after review.
-/

open Filter

namespace Erdos956

/-- The Euclidean plane `ℝ²`. -/
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- `δ(C, D) = inf_{c ∈ C, d ∈ D} ‖c - d‖`. -/
noncomputable def δ (C D : Set E2) : ℝ :=
  sInf ((fun p : E2 × E2 => ‖p.1 - p.2‖) '' (C ×ˢ D))

/-- The translate `C + x`. -/
def tr (C : Set E2) (x : E2) : Set E2 := (fun y => y + x) '' C

open Classical in
/-- The number of unordered pairs `{x₁, x₂} ⊆ X`, `x₁ ≠ x₂`, with `δ(C + x₁, C + x₂) = 1`. -/
noncomputable def unitPairs (C : Set E2) (X : Finset E2) : ℕ :=
  ((X.powersetCard 2).filter fun S => ∃ x₁ ∈ S, ∃ x₂ ∈ S, x₁ ≠ x₂ ∧ δ (tr C x₁) (tr C x₂) = 1).card

/-- Erdős Problem 956. For `C, D ⊆ ℝ²` let `δ(C, D) = inf_{c ∈ C, d ∈ D} ‖c - d‖`. Let `h(n)` be the
maximal number of unit distances between disjoint convex translates: the maximal `m` such that
there are a compact convex set `C ⊆ ℝ²` and a set `X` of `n` points such that the translates
`(C + x)_{x ∈ X}` are pairwise disjoint and there are `m` pairs `x₁, x₂ ∈ X` with
`δ(C + x₁, C + x₂) = 1`. Determine `h(n)`; in particular, prove that there is a constant `c > 0`
with `h(n) > n^{1+c}` for all large `n`.

This states the particular claim. Since `h(n)` is a maximum, `h(n) > n^{1+c}` is written as the
existence of one admissible configuration with more than `n^{1+c}` such pairs. `C` is taken
nonempty (for the empty set every translate is empty and `δ` is meaningless). -/
theorem erdos_956 :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop,
      ∃ C : Set E2, IsCompact C ∧ Convex ℝ C ∧ C.Nonempty ∧
        ∃ X : Finset E2, X.card = n ∧
          (X : Set E2).Pairwise (fun x₁ x₂ => Disjoint (tr C x₁) (tr C x₂)) ∧
          (n : ℝ) ^ (1 + c) < unitPairs C X := by
  sorry

end Erdos956

end Thesis.Erdos956
