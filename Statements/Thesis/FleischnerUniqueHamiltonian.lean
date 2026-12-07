/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), FleischnerUniqueHamiltonian.lean, under the MIT License. Vendored by Thesis as Thesis.FleischnerUniqueHamiltonian. -/
import Mathlib
import ThesisLib.Graph.Connectivity

namespace Thesis.FleischnerUniqueHamiltonian

/-!
# Fleischner's conjecture: no 4-connected graph is uniquely Hamiltonian

*References:*
- [Fl14] Fleischner, H., *Uniquely Hamiltonian graphs of minimum degree 4*. Journal of Graph Theory 75 (2014), 167–177.
- [Th98] Thomassen, C., *Independent dominating sets and a second Hamiltonian cycle in regular graphs*. Journal of Combinatorial Theory, Series B 72 (1998), 104–109.
- [Open Problem Garden](https://www.openproblemgarden.org/op/4_connected_graphs_are_not_uniquely_hamiltonian)
-/

namespace FleischnerUniqueHamiltonian

open ThesisLib

/--
Every finite 4-connected graph that has a Hamiltonian cycle has a second Hamiltonian cycle, one with a different edge set. Fleischner posed this conjecture in connection with his construction (2014) of uniquely Hamiltonian graphs of minimum degree 4, which shows that minimum degree 4 alone does not force a second Hamiltonian cycle.

Two Hamiltonian cycles are counted as the same when they use the same edges, so a change of starting vertex or direction does not give a second cycle. The conjecture is open.
-/
theorem fleischner_unique_hamiltonian (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : IsKConnected G 4) (u : V) (c : G.Walk u u) (hc : c.IsHamiltonianCycle) :
    ∃ (w : V) (d : G.Walk w w), d.IsHamiltonianCycle ∧ {e | e ∈ d.edges} ≠ {e | e ∈ c.edges} := by
  sorry

end FleischnerUniqueHamiltonian

end Thesis.FleischnerUniqueHamiltonian
