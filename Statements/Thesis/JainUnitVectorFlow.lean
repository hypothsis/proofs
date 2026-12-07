/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), JainUnitVectorFlow.lean, under the MIT License. Vendored by Thesis as Thesis.JainUnitVectorFlow. -/
import Mathlib
import ThesisLib.Multigraph.Flow

namespace Thesis.JainUnitVectorFlow

/-!
# Jain's unit vector flow conjecture

*References:*
- [Th14] Thomassen, C., *Group flow, complex flow, unit vector flow, and the (2+ε)-flow conjecture*. Journal of Combinatorial Theory, Series B 108 (2014), 81–91.
- [Open Problem Garden](https://www.openproblemgarden.org/op/unit_vector_flows)

A finite multigraph is given by a finite vertex type `V`, a finite edge type `E`, and two maps `src tgt : E → V`. Loops and parallel edges are allowed. The pair `(src, tgt)` is a reference orientation; reversing an edge and negating its vector preserves a flow, so the existence of a unit vector flow does not depend on it.
-/

namespace JainUnitVectorFlow

open ThesisLib.Multigraph

/--
Every finite bridgeless multigraph has an $S^2$-flow: an assignment of a unit vector of $\mathbb{R}^3$ to each edge such that at every vertex the sum of the vectors on edges leaving equals the sum on edges entering. Kamal Jain posed this conjecture; it is recorded in the Open Problem Garden and discussed by Thomassen (2014).

A graph with a bridge has no such flow, so the hypothesis is necessary. A graph with a nowhere-zero 4-flow has an $S^2$-flow, by Tutte's decomposition of a 4-flow into 2-flows; together with a companion conjecture of Jain on labelings of the sphere, the statement would imply Tutte's 5-flow conjecture. It is open; a 2026 preprint (Ulyanov) reports counterexamples to the companion labeling conjecture, which does not affect this one. A loop contributes its vector to both sums at its vertex and so imposes no condition.
-/
theorem jain_unit_vector_flow (V E : Type) [Fintype V] [Fintype E] [DecidableEq V]
    (src tgt : E → V) (h : Bridgeless src tgt) :
    ∃ f : E → EuclideanSpace ℝ (Fin 3), (∀ e, ‖f e‖ = 1) ∧
      ∀ v, ∑ e ∈ Finset.univ.filter (fun e => src e = v), f e =
        ∑ e ∈ Finset.univ.filter (fun e => tgt e = v), f e := by
  sorry

end JainUnitVectorFlow

end Thesis.JainUnitVectorFlow
