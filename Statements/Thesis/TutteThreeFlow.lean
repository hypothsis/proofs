/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), TutteThreeFlow.lean, under the MIT License. Vendored by Thesis as Thesis.TutteThreeFlow. -/
import Mathlib
import ThesisLib.Multigraph.Flow

namespace Thesis.TutteThreeFlow

/-!
# Tutte's 3-flow conjecture

*References:*
- [Th12] Thomassen, C., *The weak 3-flow conjecture and the weak circular flow conjecture*. Journal of Combinatorial Theory, Series B 102 (2012), 521–529.
- [LTWZ13] Lovász, L. M., Thomassen, C., Wu, Y. and Zhang, C.-Q., *Nowhere-zero 3-flows and modulo k-orientations*. Journal of Combinatorial Theory, Series B 103 (2013), 587–598.
- [Wikipedia](https://en.wikipedia.org/wiki/Nowhere-zero_flow)
- [Open Problem Garden](https://www.openproblemgarden.org/op/3_flow_conjecture)

A finite multigraph is given by a finite vertex type `V`, a finite edge type `E`, and two maps `src tgt : E → V`. Loops and parallel edges are allowed. The pair `(src, tgt)` is a reference orientation; whether a nowhere-zero flow exists does not depend on it.
-/

namespace TutteThreeFlow

open ThesisLib.Multigraph

/-- Every finite 4-edge-connected multigraph has a nowhere-zero 3-flow, that is, values in $\{\pm 1, \pm 2\}$. Tutte posed this in the early 1970s. Thomassen proved it for 8-edge-connected graphs (2012), and Lovász, Thomassen, Wu and Zhang for 6-edge-connected graphs (2013). The 4-edge-connected case is open. -/
theorem tutte_three_flow (V E : Type) [Fintype V] [Fintype E] [DecidableEq V] (src tgt : E → V)
    (h : EdgeConnected src tgt 4) : HasNowhereZeroFlow src tgt 3 := by
  sorry

end TutteThreeFlow

end Thesis.TutteThreeFlow
