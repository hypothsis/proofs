/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), OverfullConjecture.lean, under the MIT License. Vendored by Thesis as Thesis.OverfullConjecture. -/
import Mathlib

namespace Thesis.OverfullConjecture

/-!
# The overfull conjecture

*References:*
- [CH86] Chetwynd, A. G. and Hilton, A. J. W., *Star multigraphs with three vertices of maximum degree*. Mathematical Proceedings of the Cambridge Philosophical Society 100 (1986), 303–317.
- [St12] Stiebitz, M., Scheide, D., Toft, B. and Favrholdt, L. M., *Graph Edge Coloring: Vizing's Theorem and Goldberg's Conjecture*. Wiley (2012).
- [Sh23] Shan, S., *Towards the Overfull Conjecture*. [arXiv:2308.16808](https://arxiv.org/abs/2308.16808)

A graph is class 2 when its chromatic index exceeds its maximum degree $\Delta$. A subgraph $H$ is overfull when $|E(H)| > \Delta(H) \lfloor |V(H)|/2 \rfloor$.
-/

namespace OverfullConjecture

open SimpleGraph

/--
Let $G$ be a finite graph on $n$ vertices with maximum degree $\Delta > n/3$. Chetwynd and Hilton conjectured (1986) that $G$ is class 2 exactly when it has an overfull subgraph $H$ with $\Delta(H) = \Delta$. One direction is easy; this is the other: if $G$ is class 2 then such an $H$ exists.

The subgraph is taken induced on a vertex set $W$, which loses nothing. The condition used is that $G[W]$ has more than $\Delta \lfloor |W|/2 \rfloor$ edges. Since $2|E(G[W])| \leq \Delta(G[W])\,|W|$, this forces $|W|$ odd, $\Delta \leq |W|$, and $\Delta(G[W]) = \Delta$, so it is the same as asking for an overfull subgraph of maximum degree $\Delta$. The conjecture is known when $\Delta \geq n - 3$ and for large dense graphs, and open in general.
-/
theorem overfull_conjecture (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (hΔ : Fintype.card V < 3 * G.maxDegree)
    (hclass2 : ¬ G.lineGraph.Colorable G.maxDegree) :
    ∃ W : Finset V, G.maxDegree * (W.card / 2) < (G.edgeFinset ∩ W.sym2).card := by
  sorry

end OverfullConjecture

end Thesis.OverfullConjecture
