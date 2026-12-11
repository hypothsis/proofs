/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos585.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos585. -/
import Mathlib

namespace Thesis.Erdos585

/-!
# Erdős problem 585

*Source:* https://www.erdosproblems.com/585

Stated on the Thesis board for state unit 2468 and accepted after review.
-/

namespace Erdos585

/-- `G` contains two edge-disjoint cycles with the same vertex set: cycles `p` and `q` (Mathlib's `Walk.IsCycle`, so simple cycles of length at least $3$) whose supports contain the same vertices and which share no edge. -/
def HasTwoEdgeDisjointCyclesSameVertexSet {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (u w : V) (p : G.Walk u u) (q : G.Walk w w),
    p.IsCycle ∧ q.IsCycle ∧ (∀ x : V, x ∈ p.support ↔ x ∈ q.support) ∧
      ∀ e ∈ p.edges, e ∉ q.edges

/-- Let $M(n)$ be the largest number of edges of an $n$-vertex graph that contains no two edge-disjoint cycles with the same vertex set. The question asks to determine $M(n)$; Pyber, Rödl, and Szemerédi showed $M(n) = \Omega(n \log\log n)$, and Chakraborti, Janzer, Methuku, and Montgomery asked whether the upper bound can be improved to $O(n \log\log n)$. Stated here: $M(n) = O(n \log\log n)$, that is, there is a constant $C > 0$ such that for all sufficiently large $n$, every graph on $n$ vertices with more than $C n \log\log n$ edges contains two edge-disjoint cycles with the same vertex set. -/
theorem erdos_585 :
    ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ G : SimpleGraph (Fin n),
      C * (n : ℝ) * Real.log (Real.log (n : ℝ)) < (G.edgeSet.ncard : ℝ) →
        HasTwoEdgeDisjointCyclesSameVertexSet G := by
  sorry

end Erdos585

end Thesis.Erdos585
