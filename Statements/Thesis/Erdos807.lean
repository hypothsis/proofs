/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos807.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos807. -/
import Mathlib

namespace Thesis.Erdos807

/-!
# Erdős problem 807

*Source:* https://www.erdosproblems.com/807

Stated on the Thesis board for state unit 2509 and accepted after review.
-/

namespace Erdos807

open Filter Topology

/-- The edge set $\{ab : a \in A,\ b \in B\}$ of the complete bipartite graph with vertex classes $A$ and $B$. -/
def bicliqueEdges {V : Type*} (A B : Finset V) : Set (Sym2 V) :=
  {e | ∃ a ∈ A, ∃ b ∈ B, e = s(a, b)}

/-- $\tau(G)$: the minimum number $k$ of complete bipartite subgraphs of $G$ (vertex classes $A_i, B_i$ disjoint, every edge between them an edge of $G$, not necessarily induced) whose edge sets are pairwise disjoint and have union $E(G)$. -/
noncomputable def bipartiteDecompositionNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ A B : Fin k → Finset V,
    (∀ i, Disjoint (A i) (B i)) ∧
    (∀ i, bicliqueEdges (A i) (B i) ⊆ G.edgeSet) ∧
    Pairwise (fun i j => Disjoint (bicliqueEdges (A i) (B i)) (bicliqueEdges (A j) (B j))) ∧
    (⋃ i, bicliqueEdges (A i) (B i)) = G.edgeSet}

/-- Erdős Problem 807. Let $\tau(G)$ be the minimum number of complete bipartite subgraphs of $G$ whose edge sets are pairwise disjoint and have union $E(G)$, and let $\alpha(G)$ be the independence number. Then $\Pr\left(\tau(G(n,1/2)) = n - \alpha(G(n,1/2))\right) \to 1$ as $n \to \infty$. Here $G(n,1/2)$ is the uniform distribution on the $2^{\binom{n}{2}}$ simple graphs on the vertex set $\{0, \dots, n-1\}$, so the probability is the fraction of those graphs with $\tau(G) = n - \alpha(G)$. -/
theorem erdos_807 :
    Tendsto (fun n : ℕ =>
      (Nat.card {G : SimpleGraph (Fin n) //
          bipartiteDecompositionNumber G = n - G.indepNum} : ℝ) /
        (Nat.card (SimpleGraph (Fin n)) : ℝ))
      atTop (𝓝 1) := by
  sorry

end Erdos807

end Thesis.Erdos807
