/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), HajosCycleDecomposition.lean, under the MIT License. Vendored by Thesis as Thesis.HajosCycleDecomposition. -/
import Mathlib

namespace Thesis.HajosCycleDecomposition

/-!
# Hajós' cycle decomposition conjecture

*References:*
- [Lo68] Lovász, L., *On covering of graphs*. Theory of Graphs (Proc. Colloq., Tihany, 1966), Academic Press, New York (1968), 231–236.
- [GM87] Granville, A. and Moisiadis, A., *On Hajós' conjecture*. Congressus Numerantium 56 (1987), 183–187.
- [HNS17] Heinrich, I., Natale, M. and Streicher, M., *Hajós' cycle conjecture for small graphs*. Preprint (2017), arXiv.
- [Open Problem Garden](https://www.openproblemgarden.org/op/decomposing_an_eulerian_graph_into_cycles)
-/

namespace HajosCycleDecomposition

/--
Every finite simple graph on $n$ vertices in which every vertex has even degree can be decomposed into at most $\lfloor (n-1)/2 \rfloor$ cycles: its edge set is the disjoint union of the edge sets of at most $\lfloor (n-1)/2 \rfloor$ cycles. The conjecture is due to Hajós and was reported by Lovász in 1968.

Veblen's theorem gives some decomposition into cycles; the conjecture bounds their number. The complete graph on $2k+1$ vertices needs $k$ cycles, so the bound is best possible. The conjecture is usually stated for connected graphs, and the version here for all even-degree graphs follows from it by applying it to each component. It is known for graphs of maximum degree 4 (Granville and Moisiadis), planar graphs (Seyffarth), graphs of pathwidth at most 6, and graphs on at most 12 vertices (Heinrich, Natale and Streicher). A 2026 preprint proving the Erdős–Gallai cycle decomposition conjecture would give $O(n)$ cycles, which is weaker; the exact bound is open.

The decomposition is a family of cycle walks `C i`, `i < m`, no two sharing an edge, covering every edge of `G`. The bound is written `(Fintype.card V - 1) / 2` with natural-number subtraction and division, which is $\lfloor (n-1)/2 \rfloor$ for $n \ge 1$ and $0$ for $n = 0$.
-/
theorem hajos_cycle_decomposition (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (heven : ∀ v, Even (G.degree v)) :
    ∃ (m : ℕ) (u : Fin m → V) (C : (i : Fin m) → G.Walk (u i) (u i)),
      m ≤ (Fintype.card V - 1) / 2 ∧ (∀ i, (C i).IsCycle) ∧
      (∀ i j, i ≠ j → ∀ e ∈ (C i).edges, e ∉ (C j).edges) ∧
      ∀ e ∈ G.edgeSet, ∃ i, e ∈ (C i).edges := by
  sorry

end HajosCycleDecomposition

end Thesis.HajosCycleDecomposition
