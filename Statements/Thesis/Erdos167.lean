/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos167.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos167. -/
import Mathlib

namespace Thesis.Erdos167

/-!
# Erdős problem 167

*Source:* https://www.erdosproblems.com/167

Stated on the Thesis board for state unit 2396 and accepted after review.
-/

namespace Erdos167

/-- A family `T` of pairwise edge-disjoint triangles of `G`: every member is a 3-clique, and two distinct members share at most one vertex (two distinct triangles share an edge exactly when they share two vertices). -/
def IsEdgeDisjointTriangles {V : Type} [DecidableEq V] (G : SimpleGraph V) (T : Finset (Finset V)) : Prop :=
  (∀ t ∈ T, G.IsNClique 3 t) ∧ (T : Set (Finset V)).Pairwise fun s t => (s ∩ t).card ≤ 1

/-- An edge set `E` of `G` meeting every triangle of `G`: deleting `E` leaves a triangle-free graph. -/
def IsTriangleCover {V : Type} (G : SimpleGraph V) (E : Finset (Sym2 V)) : Prop :=
  (E : Set (Sym2 V)) ⊆ G.edgeSet ∧ (G.deleteEdges (E : Set (Sym2 V))).CliqueFree 3

/-- Tuza's conjecture. For every finite graph $G$ and every integer $k \geq 0$ with $\nu(G) \leq k$, where $\nu(G)$ is the maximum number of pairwise edge-disjoint triangles in $G$, one has $\tau(G) \leq 2k$, where $\tau(G)$ is the minimum number of edges meeting every triangle of $G$; equivalently $\tau(G) \leq 2\nu(G)$. -/
theorem erdos_167 :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ),
      (∀ T : Finset (Finset V), IsEdgeDisjointTriangles G T → T.card ≤ k) →
      ∃ E : Finset (Sym2 V), IsTriangleCover G E ∧ E.card ≤ 2 * k := by
  sorry

end Erdos167

end Thesis.Erdos167
