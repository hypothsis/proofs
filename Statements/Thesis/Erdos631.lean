/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos631.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos631. -/
import Mathlib

namespace Thesis.Erdos631

/-!
# Erdős problem 631

*Source:* https://www.erdosproblems.com/631

Stated on the Thesis board for state unit 2479 and accepted after review.
-/

namespace Erdos631

/-- `G` is planar: it has a drawing in the plane `ℝ²` in which the vertices are distinct points, each edge `uv` is a simple arc (a continuous injective map from `[0, 1]`) from the point of `u` to the point of `v` whose interior meets no vertex, and the interiors of the arcs of two different edges are disjoint. Copied from `ThesisLib.IsPlanar`. -/
def IsPlanar {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (p : V → EuclideanSpace ℝ (Fin 2)) (γ : V → V → unitInterval → EuclideanSpace ℝ (Fin 2)),
    Function.Injective p ∧
    ∀ u v, G.Adj u v →
      Continuous (γ u v) ∧ Function.Injective (γ u v) ∧ γ u v 0 = p u ∧ γ u v 1 = p v ∧
      (∀ t, t ≠ 0 → t ≠ 1 → ∀ w, γ u v t ≠ p w) ∧
      ∀ x y, G.Adj x y → s(u, v) ≠ s(x, y) →
        ∀ t r, t ≠ 0 → t ≠ 1 → r ≠ 0 → r ≠ 1 → γ u v t ≠ γ x y r

/-- `G` is $k$-choosable: every list assignment $L$ with $|L(v)| = k$ for all $v \in V(G)$ admits an $L$-colouring, a map $c$ with $c(v) \in L(v)$ for every vertex and $c(u) \ne c(v)$ whenever $uv \in E(G)$. The list chromatic number $\chi_L(G)$ is the least $k$ for which `G` is $k$-choosable. -/
def IsChoosable {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ (α : Type) (L : V → Finset α), (∀ v, (L v).card = k) →
    ∃ c : V → α, (∀ v, c v ∈ L v) ∧ ∀ u v, G.Adj u v → c u ≠ c v

/-- Every finite planar graph $G$ satisfies $\chi_L(G) \le 5$, that is, $G$ is $5$-choosable; and the bound is sharp: some finite planar graph has $\chi_L(G) = 5$, that is, it is $5$-choosable but not $4$-choosable. -/
theorem erdos_631 :
    (∀ (V : Type) [Fintype V] (G : SimpleGraph V), IsPlanar G → IsChoosable G 5) ∧
    (∃ (V : Type) (_ : Fintype V) (G : SimpleGraph V),
      IsPlanar G ∧ IsChoosable G 5 ∧ ¬ IsChoosable G 4) := by
  sorry

end Erdos631

end Thesis.Erdos631
