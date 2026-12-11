/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), HoangReed.lean, under the MIT License. Vendored by Thesis as Thesis.HoangReed. -/
import Mathlib
import ThesisLib.Digraph.Cycle

namespace Thesis.HoangReed

/-!
# The Hoàng–Reed conjecture

*References:*
- [HR87] Hoàng, C. T. and Reed, B., *A note on short cycles in digraphs*. Discrete Mathematics 66 (1987), 103–107.
- [HTY08] Havet, F., Thomassé, S. and Yeo, A., *Hoàng–Reed conjecture holds for tournaments*. Discrete Mathematics 308 (2008).
- [Sul06] Sullivan, B. D., *A summary of problems and results related to the Caccetta–Häggkvist conjecture*. [arXiv:math/0605646](https://arxiv.org/abs/math/0605646)
- [Open Problem Garden](https://www.openproblemgarden.org/op/hoand_reed_conjecture)

A digraph is modeled by its arc relation `adj` on a finite vertex type, with no loops. Opposite arcs `u → v` and `v → u` form a directed cycle of length two.
-/

namespace HoangReed

open ThesisLib

/--
Every finite nonempty loopless digraph in which every vertex has out-degree at least $k$ contains directed cycles $C_1, \ldots, C_k$ such that, for each $j$, the cycle $C_j$ shares at most one vertex with $C_1 \cup \cdots \cup C_{j-1}$. Hoàng and Reed conjectured this in 1987.

The cycles are distinct automatically, since a loopless cycle has at least two vertices. The conjecture implies the Caccetta–Häggkvist conjecture. Thomassen proved the case $k = 2$, and Havet, Thomassé and Yeo proved it for tournaments; it is open already for $k = 3$. Cycle $j$ is `C j`, a map from `Fin (len j)` to the vertices.
-/
theorem hoang_reed (V : Type) [Fintype V] [Nonempty V] (adj : V → V → Prop) [DecidableRel adj]
    (hloop : ∀ v, ¬ adj v v) (k : ℕ) (hdeg : ∀ v, k ≤ (Finset.univ.filter (adj v)).card) :
    ∃ (len : Fin k → ℕ) (C : (j : Fin k) → Fin (len j) → V),
      (∀ j, IsDirectedCycle adj (C j)) ∧
      ∀ j, (Set.range (C j) ∩ ⋃ i, ⋃ (_ : i < j), Set.range (C i)).Subsingleton := by
  sorry

end HoangReed

end Thesis.HoangReed
