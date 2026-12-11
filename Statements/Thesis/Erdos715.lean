/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos715.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos715. -/
import Mathlib

namespace Thesis.Erdos715

/-!
# Erdős problem 715

*Source:* https://www.erdosproblems.com/715

Stated on the Thesis board for state unit 2488 and accepted after review.
-/

namespace Erdos715

/-- Does every $4$-regular graph contain a $3$-regular subgraph? (More generally, is there an integer $r$ such that every $r$-regular graph contains a $3$-regular subgraph? The case $r = 4$ of the first question answers this one.) Stated for finite simple graphs with at least one vertex, and the $3$-regular subgraph must have at least one vertex: every finite, nonempty, $4$-regular simple graph $G$ has a subgraph $H$ with a nonempty vertex set in which every vertex of $H$ has exactly $3$ neighbors in $H$. -/
theorem erdos_715 :
    ∀ (V : Type) [Fintype V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.IsRegularOfDegree 4 →
        ∃ H : G.Subgraph, H.verts.Nonempty ∧ ∀ v ∈ H.verts, (H.neighborSet v).ncard = 3 := by
  sorry

end Erdos715

end Thesis.Erdos715
