/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos916.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos916. -/
import Mathlib

namespace Thesis.Erdos916

/-!
# Erdős problem 916

*Source:* https://www.erdosproblems.com/916

Stated on the Thesis board for state unit 2526 and accepted after review.
-/

namespace Erdos916

/-- For every integer $n \ge 4$, every finite simple graph $G$ with $|V(G)| = n$ and $|E(G)| = 2n - 2$ contains a cycle $C$ and a vertex $v \in V(G) \setminus V(C)$ adjacent to at least three distinct vertices of $C$, that is, $|N_G(v) \cap V(C)| \ge 3$. -/
theorem erdos_916 :
    ∀ n : ℕ, 4 ≤ n → ∀ G : SimpleGraph (Fin n), G.edgeSet.ncard = 2 * n - 2 →
      ∃ (u : Fin n) (C : G.Walk u u), C.IsCycle ∧
        ∃ v : Fin n, v ∉ C.support ∧
          3 ≤ (G.neighborSet v ∩ {w | w ∈ C.support}).ncard := by
  sorry

end Erdos916

end Thesis.Erdos916
