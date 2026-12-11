/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos1019.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1019. -/
import Mathlib

namespace Thesis.Erdos1019

/-!
# Erdős problem 1019

*Source:* https://www.erdosproblems.com/1019

Stated on the Thesis board for state unit 2354 and accepted after review.
-/

namespace Erdos1019

/-- `G` is planar: it has a drawing in the plane `ℝ²` in which the vertices are distinct points, each edge `uv` is a simple arc (a continuous injective map from `[0, 1]`) from the point of `u` to the point of `v` whose interior meets no vertex, and the interiors of the arcs of two different edges are disjoint. An arc is given for each ordered adjacent pair; the arcs `u v` and `v u` of one edge are not required to agree, since one arc per edge already gives a drawing. (Copied from `ThesisLib.IsPlanar`.) -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → EuclideanSpace ℝ (Fin 2)) (γ : V → V → unitInterval → EuclideanSpace ℝ (Fin 2)),
    Function.Injective p ∧
    ∀ u v, G.Adj u v →
      Continuous (γ u v) ∧ Function.Injective (γ u v) ∧ γ u v 0 = p u ∧ γ u v 1 = p v ∧
      (∀ t, t ≠ 0 → t ≠ 1 → ∀ w, γ u v t ≠ p w) ∧
      ∀ x y, G.Adj x y → s(u, v) ≠ s(x, y) →
        ∀ t r, t ≠ 0 → t ≠ 1 → r ≠ 0 → r ≠ 1 → γ u v t ≠ γ x y r

/-- Erdős Problem 1019. For an integer $n \ge 4$, let $G$ be a simple graph on $n$ vertices with exactly $\lfloor n^2/4 \rfloor + \lfloor (n+1)/2 \rfloor$ edges. A planar graph $H$ on $v(H) \ge 3$ vertices is saturated if it has the maximum possible number $3v(H) - 6$ of edges. Must every such $G$ contain a (not necessarily induced) subgraph $H$ with $v(H) > 3$ that is planar and has $e(H) = 3v(H) - 6$? Stated as the answer being yes (Simonovits, as reported by Erdős in 1971). For $n = 1, 2, 3$ the edge count exceeds $\binom{n}{2}$, and at $n = 0$ the floors give $0$, so the bound $n \ge 4$ from the wording is kept as a hypothesis. -/
theorem erdos_1019 :
    ∀ (n : ℕ), 4 ≤ n → ∀ (G : SimpleGraph (Fin n)),
      G.edgeSet.ncard = n ^ 2 / 4 + (n + 1) / 2 →
      ∃ H : G.Subgraph, 3 < H.verts.ncard ∧ IsPlanar H.coe ∧
        H.edgeSet.ncard = 3 * H.verts.ncard - 6 := by
  sorry

end Erdos1019

end Thesis.Erdos1019
