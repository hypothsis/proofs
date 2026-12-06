/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), BermondThomassen.lean, under the MIT License. Vendored by Thesis as Thesis.BermondThomassen. -/
import Mathlib

namespace Thesis.BermondThomassen

/-!
# The Bermond–Thomassen conjecture

*References:*
- [BT81] Bermond, J.-C. and Thomassen, C., *Cycles in digraphs — a survey*. Journal of Graph Theory 5 (1981), 1–43.
- [Th83] Thomassen, C., *Disjoint cycles in digraphs*. Combinatorica 3 (1983), 393–396.
- [LPS09] Lichiardopol, N., Pór, A. and Sereni, J.-S., *A step toward the Bermond–Thomassen conjecture about disjoint cycles in digraphs*. SIAM Journal on Discrete Mathematics 23 (2009), 979–992.
- [Open Problem Garden](https://www.openproblemgarden.org/op/the_bermond_thomassen_conjecture)

A digraph is modeled by its arc relation `adj` on a finite vertex type, with no loops. Opposite arcs `u → v`, `v → u` form a directed cycle of length two. Parallel arcs are not allowed; with them the statement would fail (two vertices joined by many arcs each way).
-/

namespace BermondThomassen

/-- `c` lists the vertices of a directed cycle of length `m`: `m ≥ 1`, the vertices are distinct, and each vertex has an arc to the next one, the last to the first. -/
def IsDirectedCycle {V : Type*} (adj : V → V → Prop) {m : ℕ} (c : Fin m → V) : Prop :=
  0 < m ∧ Function.Injective c ∧ ∀ i, adj (c i) (c (finRotate m i))

/--
Every finite nonempty loopless digraph in which every vertex has out-degree at least $2k - 1$ contains $k$ pairwise vertex-disjoint directed cycles. Bermond and Thomassen conjectured this in 1981. Thomassen proved $k = 2$, and Lichiardopol, Pór and Sereni proved $k = 3$. It is open in general.

The digraph must be nonempty: the empty digraph satisfies the degree condition vacuously.
-/
theorem bermond_thomassen (V : Type) [Fintype V] [Nonempty V] (adj : V → V → Prop)
    [DecidableRel adj] (hloop : ∀ v, ¬ adj v v) (k : ℕ)
    (hdeg : ∀ v, 2 * k - 1 ≤ (Finset.univ.filter (adj v)).card) :
    ∃ (len : Fin k → ℕ) (c : (i : Fin k) → Fin (len i) → V),
      (∀ i, IsDirectedCycle adj (c i)) ∧
      ∀ i j, i ≠ j → Disjoint (Set.range (c i)) (Set.range (c j)) := by
  sorry

end BermondThomassen

end Thesis.BermondThomassen
