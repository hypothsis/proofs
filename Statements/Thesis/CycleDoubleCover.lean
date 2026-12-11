/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), CycleDoubleCover.lean, under the MIT License. Vendored by Thesis as Thesis.CycleDoubleCover. -/
import Mathlib

namespace Thesis.CycleDoubleCover

/-!
# The cycle double cover conjecture

*References:*
- [Sz73] Szekeres, G., *Polyhedral decompositions of cubic graphs*. Bulletin of the Australian Mathematical Society 8 (1973), 367–387.
- [Se79] Seymour, P. D., *Sums of circuits*. In *Graph Theory and Related Topics*, Academic Press (1979), 341–355.
- [Wikipedia](https://en.wikipedia.org/wiki/Cycle_double_cover)
- [Open Problem Garden](https://www.openproblemgarden.org/op/cycle_double_cover_conjecture)

The statement is for finite simple graphs. The multigraph version reduces to it by subdividing edges, which preserves bridgelessness and turns cycle double covers into cycle double covers both ways.
-/

namespace CycleDoubleCover

open SimpleGraph

/--
Every finite bridgeless graph has a cycle double cover: a finite list of cycles, repetitions allowed, such that every edge lies on exactly two of them. Szekeres (1973) and Seymour (1979) posed this independently. It is open.

A cycle is recorded by its edge set `C i`, which must be the edge set of some cycle walk of `G`. Bridgeless means that no edge of `G` is a bridge; Mathlib's `IsBridge` also holds for some non-edges, so the hypothesis is restricted to `G.edgeSet`.
-/
theorem cycle_double_cover (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : ∀ e ∈ G.edgeSet, ¬ G.IsBridge e) :
    ∃ (m : ℕ) (C : Fin m → Finset (Sym2 V)),
      (∀ i, ∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ C i = w.edges.toFinset) ∧
      ∀ e ∈ G.edgeSet, (Finset.univ.filter (fun i => e ∈ C i)).card = 2 := by
  sorry

end CycleDoubleCover

end Thesis.CycleDoubleCover
