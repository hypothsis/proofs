/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1091.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1091. -/
import Mathlib

namespace Thesis.Erdos1091

/-!
# Erdős problem 1091

*Source:* https://www.erdosproblems.com/1091

Stated on the Thesis board for state unit 2362 and accepted after review.
-/

namespace Erdos1091

/-- The diagonals (chords) of a closed walk `p` in `G`: the edges of `G` whose two ends both lie on `p` and that are not edges of `p`. For a cycle these are exactly the edges of `G` joining two vertices of the cycle that are not consecutive on it. -/
def diagonals {V : Type*} {G : SimpleGraph V} {v : V} (p : G.Walk v v) : Set (Sym2 V) :=
  {e | e ∈ G.edgeSet ∧ (∀ x ∈ e, x ∈ p.support) ∧ e ∉ p.edges}

/-- `G` contains an odd cycle with at least `k` diagonals. -/
def HasOddCycleWithDiagonals {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ (v : V) (p : G.Walk v v), p.IsCycle ∧ Odd p.length ∧ k ≤ (diagonals p).ncard

/-- Let $G$ be a $K_4$-free graph with chromatic number $4$. Then $G$ contains an odd cycle with at least two diagonals. More generally, there is some $f(r) \to \infty$ such that every graph with chromatic number $4$, in which every subgraph on $\le r$ vertices has chromatic number $\le 3$, contains an odd cycle with at least $f(r)$ diagonals. -/
theorem erdos_1091 :
    (∀ (V : Type) [Fintype V] (G : SimpleGraph V),
        G.CliqueFree 4 → G.chromaticNumber = 4 → HasOddCycleWithDiagonals G 2) ∧
    (∃ f : ℕ → ℕ, Filter.Tendsto f Filter.atTop Filter.atTop ∧
      ∀ (r : ℕ) (V : Type) [Fintype V] (G : SimpleGraph V), G.chromaticNumber = 4 →
        (∀ s : Finset V, s.card ≤ r → (G.induce (s : Set V)).chromaticNumber ≤ 3) →
        HasOddCycleWithDiagonals G (f r)) := by
  sorry

end Erdos1091

end Thesis.Erdos1091
