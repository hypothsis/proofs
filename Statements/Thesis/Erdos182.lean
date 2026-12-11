/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos182.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos182. -/
import Mathlib

namespace Thesis.Erdos182

/-!
# Erdős problem 182

*Source:* https://www.erdosproblems.com/182

Stated on the Thesis board for state unit 2401 and accepted after review.
-/

namespace Erdos182

/-- `G` contains a `k`-regular subgraph: a (not necessarily induced) subgraph `H` of `G` with a nonempty vertex set in which every vertex of `H` has exactly `k` neighbors in `H`. The vertex type is finite in every use below, so `Set.ncard` counts the neighbors exactly. -/
def HasRegularSubgraph {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ H : G.Subgraph, H.verts.Nonempty ∧ ∀ v ∈ H.verts, (H.neighborSet v).ncard = k

/-- For fixed $k \ge 3$, let $f_k(n)$ be the largest number of edges in an $n$-vertex graph with no $k$-regular subgraph. Then $f_k(n) = n^{1+o(1)}$: for every $\varepsilon > 0$ and all sufficiently large $n$, every $n$-vertex graph with more than $n^{1+\varepsilon}$ edges contains a $k$-regular subgraph, and some $n$-vertex graph with at least $n^{1-\varepsilon}$ edges contains none. -/
theorem erdos_182 :
    ∀ k : ℕ, 3 ≤ k →
      (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ G : SimpleGraph (Fin n),
          (n : ℝ) ^ (1 + ε) < (G.edgeSet.ncard : ℝ) → HasRegularSubgraph G k) ∧
      (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ G : SimpleGraph (Fin n),
          (n : ℝ) ^ (1 - ε) ≤ (G.edgeSet.ncard : ℝ) ∧ ¬ HasRegularSubgraph G k) := by
  sorry

end Erdos182

end Thesis.Erdos182
