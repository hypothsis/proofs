/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos608.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos608. -/
import Mathlib

namespace Thesis.Erdos608

/-!
# Erdős problem 608

*Source:* https://www.erdosproblems.com/608

Stated on the Thesis board for state unit 2473 and accepted after review.
-/

namespace Erdos608

/-- The edges of `G` that lie on some cycle of length $5$ in `G`. -/
def pentagonEdges {n : ℕ} (G : SimpleGraph (Fin n)) : Set (Sym2 (Fin n)) :=
  {e | e ∈ G.edgeSet ∧ ∃ (u : Fin n) (p : G.Walk u u), p.IsCycle ∧ p.length = 5 ∧ e ∈ p.edges}

/-- Let $G$ be a graph on $n$ vertices with more than $n^2/4$ edges. Then at least $\frac{2}{9}n^2 - O(n)$ edges of $G$ each lie in a copy of $C_5$: there is a constant $C$ such that for every $n$ and every such $G$, at least $\frac{2}{9}n^2 - Cn$ edges of $G$ lie in a $C_5$. -/
theorem erdos_608 :
    ∃ C : ℝ, ∀ n : ℕ, ∀ G : SimpleGraph (Fin n),
      (n : ℝ) ^ 2 / 4 < (G.edgeSet.ncard : ℝ) →
        (2 / 9 : ℝ) * (n : ℝ) ^ 2 - C * n ≤ ((pentagonEdges G).ncard : ℝ) := by
  sorry

end Erdos608

end Thesis.Erdos608
