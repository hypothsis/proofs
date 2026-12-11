/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), ChenLihWu.lean, under the MIT License. Vendored by Thesis as Thesis.ChenLihWu. -/
import Mathlib

namespace Thesis.ChenLihWu

/-!
# The Chen–Lih–Wu equitable $\Delta$-coloring conjecture

*References:*
- [CLW94] Chen, B.-L., Lih, K.-W. and Wu, P.-L., *Equitable coloring and the maximum degree*. European Journal of Combinatorics 15 (1994), 443–447.
- [KK12] Kierstead, H. A. and Kostochka, A. V., *Every 4-colorable graph with maximum degree 4 has an equitable 4-coloring*. Journal of Graph Theory 71 (2012).
- [Wikipedia](https://en.wikipedia.org/wiki/Equitable_coloring)
-/

namespace ChenLihWu

/-- `c` is an equitable coloring of `G` with `k` colors: a proper coloring whose color classes differ in size by at most one. -/
def IsEquitableColoring {V : Type*} [Fintype V] (G : SimpleGraph V) {k : ℕ} (c : V → Fin k) :
    Prop :=
  (∀ u v, G.Adj u v → c u ≠ c v) ∧
    ∀ i j : Fin k, (Finset.univ.filter (fun v => c v = i)).card ≤
      (Finset.univ.filter (fun v => c v = j)).card + 1

/--
Let $G$ be a finite connected graph with maximum degree $\Delta$. If $G$ is not a complete graph, not an odd cycle, and not the complete bipartite graph $K_{\Delta,\Delta}$ with $\Delta$ odd, then $G$ has an equitable coloring with $\Delta$ colors. Chen, Lih and Wu conjectured this in 1994; the three excluded families have no such coloring.

Chen, Lih and Wu proved it for $\Delta \le 3$ and for $\Delta \ge n/2$, and Kierstead and Kostochka for $\Delta = 4$ and for $\Delta \ge n/4$; it is known for bipartite, split, and several planar and sparse classes and is open in general. An odd cycle is a connected 2-regular graph on an odd number of vertices, and $K_{\Delta,\Delta}$ is a graph on $2\Delta$ vertices whose adjacency is exactly "different sides" for some 2-coloring `s`.
-/
theorem chen_lih_wu (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hconn : G.Connected) (hcomplete : ¬ ∀ u v, u ≠ v → G.Adj u v)
    (hcycle : ¬ (G.IsRegularOfDegree 2 ∧ Odd (Fintype.card V)))
    (hbip : ¬ (Odd G.maxDegree ∧ Fintype.card V = 2 * G.maxDegree ∧
      ∃ s : V → Bool, ∀ u v, G.Adj u v ↔ s u ≠ s v)) :
    ∃ c : V → Fin G.maxDegree, IsEquitableColoring G c := by
  sorry

end ChenLihWu

end Thesis.ChenLihWu
