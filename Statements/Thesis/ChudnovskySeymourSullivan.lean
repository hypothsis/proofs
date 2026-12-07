/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), ChudnovskySeymourSullivan.lean, under the MIT License. Vendored by Thesis as Thesis.ChudnovskySeymourSullivan. -/
import Mathlib

namespace Thesis.ChudnovskySeymourSullivan

/-!
# The Chudnovsky–Seymour–Sullivan conjecture on dense digraphs

*References:*
- [CSS08] Chudnovsky, M., Seymour, P. and Sullivan, B., *Cycles in dense digraphs*. Combinatorica 28 (2008), 1–18.
- [DHP11] Dunkum, M., Hamburger, P. and Pór, A., *Destroying cycles in digraphs*. Combinatorica 31 (2011).
- [Open Problem Garden](https://www.openproblemgarden.org/op/non_edges_vs_feedback_edge_sets_in_digraphs)

A digraph is modeled by its arc relation `adj` on a finite vertex type.
-/

namespace ChudnovskySeymourSullivan

/-- `c` lists the vertices of a directed cycle of length `k` in order: `k ≥ 1`, the vertices are distinct, and each vertex has an arc to the next one, the last to the first. -/
def IsDirectedCycle {V : Type*} (r : V → V → Prop) {k : ℕ} (c : Fin k → V) : Prop :=
  0 < k ∧ Function.Injective c ∧ ∀ i, r (c i) (c (finRotate k i))

/-- The relation `r` has no directed cycle. -/
def Acyclic {V : Type*} (r : V → V → Prop) : Prop :=
  ∀ (k : ℕ) (c : Fin k → V), ¬ IsDirectedCycle r c

/-- $\gamma(D)$: the number of unordered pairs of distinct vertices with no arc in either direction. It is half the number of such ordered pairs, which is even. -/
def gamma {V : Type*} [Fintype V] [DecidableEq V] (adj : V → V → Prop) [DecidableRel adj] : ℕ :=
  (Finset.univ.filter (fun p : V × V => p.1 ≠ p.2 ∧ ¬ adj p.1 p.2 ∧ ¬ adj p.2 p.1)).card / 2

/--
Let $D$ be a finite digraph with no directed cycle of length at most 3 (no loops, no pair of opposite arcs, and no directed triangle), and let $\gamma(D)$ be the number of unordered pairs of distinct nonadjacent vertices. Then $D$ can be made acyclic by deleting at most $\gamma(D)/2$ arcs. Chudnovsky, Seymour and Sullivan conjectured this in 2008.

They proved the bound $\gamma(D)$; Dunkum, Hamburger and Pór improved it to $0.88\,\gamma(D)$, and later work lowered the constant further, but $1/2$ is open. The deleted arcs form the finite set `F` of ordered pairs, and `2 * F.card ≤ gamma adj` states $|F| \le \gamma(D)/2$.
-/
theorem chudnovsky_seymour_sullivan (V : Type) [Fintype V] [DecidableEq V]
    (adj : V → V → Prop) [DecidableRel adj] (hloop : ∀ v, ¬ adj v v)
    (hdigon : ∀ u v, adj u v → ¬ adj v u) (htri : ∀ u v w, adj u v → adj v w → ¬ adj w u) :
    ∃ F : Finset (V × V), 2 * F.card ≤ gamma adj ∧ Acyclic (fun u v => adj u v ∧ (u, v) ∉ F) := by
  sorry

end ChudnovskySeymourSullivan

end Thesis.ChudnovskySeymourSullivan
