/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos630.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos630. -/
import Mathlib

namespace Thesis.Erdos630

/-!
# Erdős problem 630

*Source:* https://www.erdosproblems.com/630

Stated on the Thesis board for state unit 2478 and accepted after review.
-/

namespace Erdos630

/-- `G` is planar: it has a drawing in the plane `ℝ²` in which the vertices are distinct points, each edge `uv` is a simple arc (a continuous injective map from `[0, 1]`) from the point of `u` to the point of `v` whose interior meets no vertex, and the interiors of the arcs of two different edges are disjoint. Copied from `ThesisLib.IsPlanar`. -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → EuclideanSpace ℝ (Fin 2)) (γ : V → V → unitInterval → EuclideanSpace ℝ (Fin 2)),
    Function.Injective p ∧
    ∀ u v, G.Adj u v →
      Continuous (γ u v) ∧ Function.Injective (γ u v) ∧ γ u v 0 = p u ∧ γ u v 1 = p v ∧
      (∀ t, t ≠ 0 → t ≠ 1 → ∀ w, γ u v t ≠ p w) ∧
      ∀ x y, G.Adj x y → s(u, v) ≠ s(x, y) →
        ∀ t r, t ≠ 0 → t ≠ 1 → r ≠ 0 → r ≠ 1 → γ u v t ≠ γ x y r

/-- Every finite simple planar bipartite graph $G$ is $3$-choosable, $\chi_L(G) \le 3$: for every list assignment $L$ with $|L(v)| = 3$ for all $v \in V(G)$ there is a proper $L$-colouring, a map $c$ with $c(v) \in L(v)$ for every vertex and $c(u) \ne c(v)$ whenever $uv \in E(G)$. -/
theorem erdos_630 :
    ∀ (V : Type) [Fintype V] (G : SimpleGraph V), IsPlanar G → G.IsBipartite →
      ∀ (α : Type) (L : V → Finset α), (∀ v, (L v).card = 3) →
        ∃ c : V → α, (∀ v, c v ∈ L v) ∧ ∀ u v, G.Adj u v → c u ≠ c v := by
  sorry

end Erdos630

end Thesis.Erdos630
