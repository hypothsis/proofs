/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos622.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos622. -/
import Mathlib

namespace Thesis.Erdos622

/-!
# Erdős problem 622

*Source:* https://www.erdosproblems.com/622

Stated on the Thesis board for state unit 2477 and accepted after review.
-/

namespace Erdos622

/-- A vertex set `S` of `G` is cyclic if some cycle of `G` has vertex set exactly `S`; equivalently, the induced subgraph `G[S]` has a Hamiltonian cycle. A cycle has at least three vertices. -/
def IsCyclicSet {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∃ (v : V) (p : G.Walk v v), p.IsCycle ∧ ∀ x : V, x ∈ p.support ↔ x ∈ S

/-- `Cyc G`, the number of cyclic vertex subsets of `G`. -/
noncomputable def cyc {V : Type*} [Fintype V] (G : SimpleGraph V) : ℕ :=
  Nat.card {S : Finset V // IsCyclicSet G S}

/-- Let $n$ be a positive integer and let $G$ be a graph with $2n$ vertices in which every vertex has degree $n+1$. Call $S \subseteq V(G)$ cyclic if the induced subgraph $G[S]$ contains a cycle using every vertex of $S$, and write $\operatorname{Cyc}(G)$ for the number of cyclic subsets. There is an absolute constant $c > 0$, independent of both $n$ and $G$, such that $\operatorname{Cyc}(G) \geq c\,2^{2n}$ for every such $G$. -/
theorem erdos_622 :
    ∃ c : ℝ, 0 < c ∧
      ∀ n : ℕ, 0 < n →
        ∀ (G : SimpleGraph (Fin (2 * n))) [DecidableRel G.Adj],
          G.IsRegularOfDegree (n + 1) →
            c * 2 ^ (2 * n) ≤ (cyc G : ℝ) := by
  sorry

end Erdos622

end Thesis.Erdos622
