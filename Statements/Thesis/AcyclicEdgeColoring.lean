/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), AcyclicEdgeColoring.lean, under the MIT License. Vendored by Thesis as Thesis.AcyclicEdgeColoring. -/
import Mathlib

namespace Thesis.AcyclicEdgeColoring

/-!
# The acyclic edge coloring conjecture

*References:*
- [Fi78] Fiamčík, J., *The acyclic chromatic class of a graph* (in Russian). Mathematica Slovaca 28 (1978), 139–145.
- [ASZ01] Alon, N., Sudakov, B. and Zaks, A., *Acyclic edge colorings of graphs*. Journal of Graph Theory 37 (2001), 157–167.
- [FLP20] Fialho, P. M. S., de Lima, B. N. B. and Procacci, A., *A new bound on the acyclic edge chromatic number*. Discrete Mathematics 343 (2020).
- [Open Problem Garden](https://www.openproblemgarden.org/op/acyclic_edge_coloring)
-/

namespace AcyclicEdgeColoring

/-- `c` is an acyclic edge coloring of `G`: distinct edges of `G` with a common end get different colors, and every cycle of `G` uses at least three colors (so no cycle is two-colored). Only the values of `c` on edges of `G` matter. -/
def IsAcyclicEdgeColoring {V α : Type*} [DecidableEq α] (G : SimpleGraph V) (c : Sym2 V → α) :
    Prop :=
  (∀ e ∈ G.edgeSet, ∀ f ∈ G.edgeSet, e ≠ f → (∃ v, v ∈ e ∧ v ∈ f) → c e ≠ c f) ∧
  ∀ (u : V) (p : G.Walk u u), p.IsCycle → 3 ≤ (p.edges.map c).toFinset.card

/--
Every finite simple graph of maximum degree $\Delta$ has an acyclic edge coloring with $\Delta + 2$ colors: a proper edge coloring in which the union of any two color classes is a forest. Fiamčík (1978) and, independently, Alon, Sudakov and Zaks (2001) conjectured this.

A proper edge coloring has no two-colored cycle exactly when every cycle sees at least three colors. Alon, Sudakov and Zaks proved the conjecture for graphs of large girth, and it is known for $\Delta \le 3$ and for several sparse and planar classes; the general bounds proved so far exceed $\Delta + 2$, and the conjecture is open in general.
-/
theorem acyclic_edge_coloring (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∃ c : Sym2 V → Fin (G.maxDegree + 2), IsAcyclicEdgeColoring G c := by
  sorry

end AcyclicEdgeColoring

end Thesis.AcyclicEdgeColoring
