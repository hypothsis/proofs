/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos744.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos744. -/
import Mathlib

namespace Thesis.Erdos744

/-!
# Erdős problem 744

*Source:* https://www.erdosproblems.com/744

Stated on the Thesis board for state unit 2492 and accepted after review.
-/

namespace Erdos744

open SimpleGraph

/-- `G` is critical `k`-chromatic: its chromatic number is `k` and every proper subgraph (fewer vertices or fewer edges) has chromatic number less than `k`. -/
def IsCriticalChromatic {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  G.chromaticNumber = k ∧ ∀ H : G.Subgraph, H ≠ ⊤ → H.coe.chromaticNumber < k

/-- The least number of edges of `G` whose deletion makes `G` bipartite. On a finite vertex type the set is nonempty (delete every edge), so this is a true minimum. -/
noncomputable def bipartiteDeletion {V : Type*} [Fintype V] (G : SimpleGraph V) : ℕ :=
  sInf {m : ℕ | ∃ S : Finset (Sym2 V), (S : Set (Sym2 V)) ⊆ G.edgeSet ∧ S.card = m ∧
    (G.deleteEdges (S : Set (Sym2 V))).IsBipartite}

/-- For fixed large `k`, let `f_k(n)` be the minimum, over all critical `k`-chromatic graphs `G` on `n` vertices, of the least number of edges whose deletion makes `G` bipartite. Then `f_k(n) → ∞` as `n → ∞`: there is `K` such that for every fixed `k ≥ K` and every bound `M`, every critical `k`-chromatic graph on at least `N(k, M)` vertices needs at least `M` deletions. "Fixed large `k`" is read literally as all sufficiently large `k`. The follow-up "in particular, is `f_4(n) ≫ log n`?" is a separate question and is not part of this statement. -/
theorem erdos_744 :
    ∃ K : ℕ, ∀ k ≥ K, ∀ M : ℕ, ∃ N : ℕ, ∀ n ≥ N, ∀ G : SimpleGraph (Fin n),
        IsCriticalChromatic G k → M ≤ bipartiteDeletion G := by
  sorry

end Erdos744

end Thesis.Erdos744
