/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), TutteFiveFlow.lean, under the MIT License. Vendored by Thesis as Thesis.TutteFiveFlow. -/
import Mathlib
import ThesisLib.Multigraph.Flow

namespace Thesis.TutteFiveFlow

/-!
# Tutte's 5-flow conjecture

*References:*
- [Tu54] Tutte, W. T., *A contribution to the theory of chromatic polynomials*. Canadian Journal of Mathematics 6 (1954), 80–91.
- [Se81] Seymour, P. D., *Nowhere-zero 6-flows*. Journal of Combinatorial Theory, Series B 30 (1981), 130–135.
- [Wikipedia](https://en.wikipedia.org/wiki/Nowhere-zero_flow)
- [Open Problem Garden](https://www.openproblemgarden.org/op/5_flow_conjecture)

A finite multigraph is given by a finite vertex type `V`, a finite edge type `E`, and two maps `src tgt : E → V`. Loops and parallel edges are allowed. The pair `(src, tgt)` is a reference orientation; whether a nowhere-zero flow exists does not depend on it, since reversing an edge and negating its value preserves a flow.
-/

namespace TutteFiveFlow

open ThesisLib.Multigraph

/-- Every finite bridgeless multigraph has a nowhere-zero 5-flow. Tutte conjectured this in 1954. The Petersen graph shows that 5 cannot be lowered to 4. Jaeger proved that 8 suffices and Seymour that 6 suffices; the value 5 is open. -/
theorem tutte_five_flow (V E : Type) [Fintype V] [Fintype E] [DecidableEq V] (src tgt : E → V)
    (h : Bridgeless src tgt) : HasNowhereZeroFlow src tgt 5 := by
  sorry

end TutteFiveFlow

end Thesis.TutteFiveFlow
