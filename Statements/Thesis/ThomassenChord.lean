/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), ThomassenChord.lean, under the MIT License. Vendored by Thesis as Thesis.ThomassenChord. -/
import Mathlib

namespace Thesis.ThomassenChord

/-!
# Thomassen's chord conjecture

*References:*
- [Th97] Thomassen, C., *Chords of longest cycles in cubic graphs*. Journal of Combinatorial Theory, Series B 71 (1997), 211–214.
- [Open Problem Garden](https://www.openproblemgarden.org/op/chords_of_longest_cycles)
-/

namespace ThomassenChord

open SimpleGraph

/-- `G` is `k`-connected: it has more than `k` vertices and stays connected after deleting any fewer than `k` vertices. -/
def IsKConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  k < Nat.card V ∧ ∀ S : Finset V, S.card < k → (G.induce ((S : Set V)ᶜ)).Connected

/--
Every longest cycle in a finite 3-connected graph has a chord: an edge of the graph joining two vertices of the cycle that is not itself an edge of the cycle. Thomassen conjectured this in 1976. He proved it for cubic graphs (1997), and it is open in general.

A longest cycle is a cycle walk `c` at least as long as every cycle walk of `G`.
-/
theorem thomassen_chord (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : IsKConnected G 3) (v : V) (c : G.Walk v v) (hc : c.IsCycle)
    (hlong : ∀ (u : V) (d : G.Walk u u), d.IsCycle → d.length ≤ c.length) :
    ∃ x y, x ∈ c.support ∧ y ∈ c.support ∧ G.Adj x y ∧ s(x, y) ∉ c.edges := by
  sorry

end ThomassenChord

end Thesis.ThomassenChord
