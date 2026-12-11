/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), ThomassenGirth.lean, under the MIT License. Vendored by Thesis as Thesis.ThomassenGirth. -/
import Mathlib

namespace Thesis.ThomassenGirth

/-!
# Thomassen's conjecture on subgraphs of large girth and large minimum degree

*References:*
- [Th83] Thomassen, C., *Girth in graphs*. Journal of Combinatorial Theory, Series B 35 (1983), 129–141.
- [KO04] Kühn, D. and Osthus, D., *Every graph of sufficiently large average degree contains a $C_4$-free subgraph of large average degree*. Combinatorica 24 (2004).
-/

namespace ThomassenGirth

/--
For all $k$ and $g$ there is a $d$ such that every finite nonempty graph of minimum degree at least $d$ contains a nonempty subgraph of minimum degree at least $k$ and girth at least $g$. Thomassen conjectured this in 1983.

Taking minimum or average degree in the hypothesis gives equivalent statements, since a graph of average degree at least $2d$ has a subgraph of minimum degree greater than $d$; the minimum degree form is stated. Kühn and Osthus proved it for girth up to 6 (their 2004 paper treats subgraphs without 4-cycles), and it is true for regular graphs; it is open for $g \ge 7$. The hypothesis that the graph is nonempty is needed, since otherwise the degree condition holds vacuously and there is no subgraph to find. Degrees are counted with `Set.ncard`, which is exact since the graph is finite. Girth at least $g$ means every cycle of the subgraph has length at least $g$.
-/
theorem thomassen_girth (k g : ℕ) :
    ∃ d : ℕ, ∀ (V : Type) [Fintype V] [Nonempty V] (G : SimpleGraph V),
      (∀ v, d ≤ (G.neighborSet v).ncard) →
      ∃ H : G.Subgraph, H.verts.Nonempty ∧ (∀ v ∈ H.verts, k ≤ (H.neighborSet v).ncard) ∧
        ∀ (u : H.verts) (c : H.coe.Walk u u), c.IsCycle → g ≤ c.length := by
  sorry

end ThomassenGirth

end Thesis.ThomassenGirth
