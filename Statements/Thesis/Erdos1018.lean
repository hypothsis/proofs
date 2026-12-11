/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos1018.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1018. -/
import Mathlib

namespace Thesis.Erdos1018

/-!
# Erdős problem 1018

*Source:* https://www.erdosproblems.com/1018

Stated on the Thesis board for state unit 2353 and accepted after review.
-/

namespace Erdos1018

/-- `G` is planar: it has a drawing in the plane `ℝ²` in which vertices are distinct points, each edge `uv` is a simple arc (a continuous injective image of `[0, 1]`) from the point of `u` to the point of `v` whose interior meets no vertex, and the interiors of the arcs of two different edges are disjoint. (An arc is given for each ordered adjacent pair; only one per edge is needed, and the arcs `u v` and `v u` of the same edge are not required to be disjoint.) -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → EuclideanSpace ℝ (Fin 2)) (γ : V → V → unitInterval → EuclideanSpace ℝ (Fin 2)),
    Function.Injective p ∧
    ∀ u v, G.Adj u v →
      Continuous (γ u v) ∧ Function.Injective (γ u v) ∧ γ u v 0 = p u ∧ γ u v 1 = p v ∧
      (∀ t, t ≠ 0 → t ≠ 1 → ∀ w, γ u v t ≠ p w) ∧
      ∀ x y, G.Adj x y → s(u, v) ≠ s(x, y) →
        ∀ t r, t ≠ 0 → t ≠ 1 → r ≠ 0 → r ≠ 1 → γ u v t ≠ γ x y r

/-- Erdős Problem 1018. Let `ε > 0`. Is there a constant `C_ε` such that, for all large `n`, every graph on `n` vertices with at least `n^{1+ε}` edges must contain a subgraph on at most `C_ε` vertices which is non-planar? Stated as the answer being yes. -/
theorem erdos_1018 :
    ∀ ε : ℝ, 0 < ε → ∃ C : ℕ, ∃ N : ℕ, ∀ n ≥ N, ∀ G : SimpleGraph (Fin n),
      (n : ℝ) ^ (1 + ε) ≤ G.edgeSet.ncard →
        ∃ H : G.Subgraph, H.verts.ncard ≤ C ∧ ¬ IsPlanar H.coe := by
  sorry

end Erdos1018

end Thesis.Erdos1018
