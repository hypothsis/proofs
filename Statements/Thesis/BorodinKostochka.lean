/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), BorodinKostochka.lean, under the MIT License. Vendored by Thesis as Thesis.BorodinKostochka. -/
import Mathlib

namespace Thesis.BorodinKostochka

/-!
# The Borodin–Kostochka conjecture

*References:*
- [BK77] Borodin, O. V. and Kostochka, A. V., *On an upper bound of a graph's chromatic number, depending on the graph's degree and density*. Journal of Combinatorial Theory, Series B 23 (1977), 247–250.
- [Re99] Reed, B., *A strengthening of Brooks' theorem*. Journal of Combinatorial Theory, Series B 76 (1999), 136–149.
- [CR13] Cranston, D. W. and Rabern, L., *Conjectures equivalent to the Borodin–Kostochka conjecture that appear weaker*. European Journal of Combinatorics 44 (2015), 23–42. [arXiv:1203.5380](https://arxiv.org/abs/1203.5380)
- [Open Problem Garden](https://www.openproblemgarden.org/op/the_borodin_kostochka_conjecture)
-/

namespace BorodinKostochka

/--
Let $G$ be a finite graph with maximum degree $\Delta \ge 9$ that has no clique on $\Delta$ vertices. Then $G$ can be properly colored with $\Delta - 1$ colors. Borodin and Kostochka conjectured this in 1977.

Brooks' theorem gives $\Delta$ colors when $G$ has no clique on $\Delta + 1$ vertices; the conjecture says one more color can be saved once the clique number is at most $\Delta - 1$. The bound 9 is needed: the lexicographic product of a 5-cycle with a triangle has $\Delta = 8$, clique number 6, and chromatic number 8. Reed proved the conjecture for $\Delta \ge 10^{14}$; it is open in general. Here "no clique on $\Delta$ vertices" is `G.CliqueFree G.maxDegree`.
-/
theorem borodin_kostochka (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hΔ : 9 ≤ G.maxDegree) (hω : G.CliqueFree G.maxDegree) :
    G.Colorable (G.maxDegree - 1) := by
  sorry

end BorodinKostochka

end Thesis.BorodinKostochka
