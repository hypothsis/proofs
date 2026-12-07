/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), FleischnerUniqueHamiltonian.lean, under the MIT License. Vendored by Thesis as Thesis.FleischnerUniqueHamiltonian. -/
import Mathlib

namespace Thesis.FleischnerUniqueHamiltonian

/-!
# Fleischner's conjecture: no 4-connected graph is uniquely Hamiltonian

*References:*
- [Fl14] Fleischner, H., *Uniquely Hamiltonian graphs of minimum degree 4*. Journal of Graph Theory 75 (2014), 167–177.
- [Th98] Thomassen, C., *Independent dominating sets and a second Hamiltonian cycle in regular graphs*. Journal of Combinatorial Theory, Series B 72 (1998), 104–109.
- [Open Problem Garden](https://www.openproblemgarden.org/op/4_connected_graphs_are_not_uniquely_hamiltonian)
-/

namespace FleischnerUniqueHamiltonian

/-- `G` is `k`-connected: it has more than `k` vertices and stays connected after deleting any fewer than `k` vertices. -/
def IsKConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  k < Nat.card V ∧ ∀ S : Finset V, S.card < k → (G.induce ((S : Set V)ᶜ)).Connected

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
