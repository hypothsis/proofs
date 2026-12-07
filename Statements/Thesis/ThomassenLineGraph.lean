/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), ThomassenLineGraph.lean, under the MIT License. Vendored by Thesis as Thesis.ThomassenLineGraph. -/
import Mathlib

namespace Thesis.ThomassenLineGraph

/-!
# Thomassen's conjecture on Hamiltonian line graphs

*References:*
- [Th86] Thomassen, C., *Reflections on graph theory*. Journal of Graph Theory 10 (1986), 309–324.
- [MS84] Matthews, M. M. and Sumner, D. P., *Hamiltonian results in K_{1,3}-free graphs*. Journal of Graph Theory 8 (1984), 139–146.
- [Ry97] Ryjáček, Z., *On a closure concept in claw-free graphs*. Journal of Combinatorial Theory, Series B 70 (1997), 217–224.
- [Open Problem Garden](https://www.openproblemgarden.org/op/hamiltonian_cycles_in_line_graphs)
-/

namespace ThomassenLineGraph

open SimpleGraph

/-- `G` is `k`-connected: it has more than `k` vertices and stays connected after deleting any fewer than `k` vertices. -/
def IsKConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  k < Nat.card V ∧ ∀ S : Finset V, S.card < k → (G.induce ((S : Set V)ᶜ)).Connected

/--
Every 4-connected line graph is Hamiltonian. Thomassen conjectured this in 1986. By Ryjáček's closure it is equivalent to the Matthews–Sumner conjecture that every 4-connected claw-free graph is Hamiltonian. It is open.

The line graph of `G` has the edges of `G` as vertices, two being adjacent when they share an end. A 4-connected graph has at least five vertices, so Hamiltonian here means it has a Hamiltonian cycle.
-/
theorem thomassen_line_graph (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (hG : IsKConnected G.lineGraph 4) : G.lineGraph.IsHamiltonian := by
  sorry

end ThomassenLineGraph

end Thesis.ThomassenLineGraph
