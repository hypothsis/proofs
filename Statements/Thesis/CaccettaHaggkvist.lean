/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), CaccettaHaggkvist.lean, under the MIT License. Vendored by Thesis as Thesis.CaccettaHaggkvist. -/
import Mathlib

namespace Thesis.CaccettaHaggkvist

/-!
# The Caccetta–Häggkvist conjecture

*References:*
- [CH78] Caccetta, L. and Häggkvist, R., *On minimal digraphs with given girth*. Proceedings of the Ninth Southeastern Conference on Combinatorics, Graph Theory and Computing (1978), Congressus Numerantium XXI, 181–187.
- [Wikipedia](https://en.wikipedia.org/wiki/Caccetta%E2%80%93H%C3%A4ggkvist_conjecture)
- [Open Problem Garden](https://www.openproblemgarden.org/op/caccetta_haggkvist_conjecture)

A digraph is modeled by its arc relation `adj` on a finite vertex type, with no loops. Parallel arcs play no role here, and a pair of opposite arcs `u → v`, `v → u` counts as a directed cycle of length two.
-/

namespace CaccettaHaggkvist

/-- `c` lists the vertices of a directed cycle of length `k` in order: `k ≥ 1`, the vertices are distinct, and each vertex has an arc to the next one, the last to the first. -/
def IsDirectedCycle {V : Type*} (adj : V → V → Prop) {k : ℕ} (c : Fin k → V) : Prop :=
  0 < k ∧ Function.Injective c ∧ ∀ i, adj (c i) (c (finRotate k i))

/--
Let $r \geq 1$ and let $D$ be a loopless digraph on $n \geq 1$ vertices in which every vertex has out-degree at least $r$. Caccetta and Häggkvist conjectured in 1978 that $D$ has a directed cycle of length at most $\lceil n/r \rceil$. Here $\lceil n/r \rceil$ is written `(n + r - 1) / r`.

Caccetta and Häggkvist proved the case $r = 2$, Hamidoune the case $r = 3$, and Hoàng and Reed the cases $r = 4, 5$. The general statement is open.
-/
theorem caccetta_haggkvist (n r : ℕ) (hn : 0 < n) (hr : 0 < r)
    (adj : Fin n → Fin n → Prop) [DecidableRel adj] (hloop : ∀ v, ¬ adj v v)
    (hdeg : ∀ v, r ≤ (Finset.univ.filter (adj v)).card) :
    ∃ k, k ≤ (n + r - 1) / r ∧ ∃ c : Fin k → Fin n, IsDirectedCycle adj c := by
  sorry

end CaccettaHaggkvist

end Thesis.CaccettaHaggkvist
