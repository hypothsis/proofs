/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), ListEdgeColoring.lean, under the MIT License. Vendored by Thesis as Thesis.ListEdgeColoring. -/
import Mathlib

namespace Thesis.ListEdgeColoring

/-!
# The list edge coloring conjecture

*References:*
- [BH85] Bollobás, B. and Harris, A. J., *List-colourings of graphs*. Graphs and Combinatorics 1 (1985), 115–127.
- [Ga95] Galvin, F., *The list chromatic index of a bipartite multigraph*. Journal of Combinatorial Theory, Series B 63 (1995), 153–158.
- [JT95] Jensen, T. R. and Toft, B., *Graph Coloring Problems*. Wiley (1995).
- [Wikipedia](https://en.wikipedia.org/wiki/List_edge-coloring)
- [Open Problem Garden](https://www.openproblemgarden.org/op/edge_list_coloring_conjecture)

Edges of `G` are the vertices of its line graph `G.lineGraph`, where two distinct edges are adjacent when they share an end. A proper edge coloring is a proper coloring of the line graph.
-/

namespace ListEdgeColoring

open SimpleGraph

/--
For every finite graph, the list chromatic index equals the chromatic index. Stated as: if the edges of $G$ can be properly colored with $k$ colors, then for any assignment of a list of at least $k$ colors to each edge there is a proper edge coloring that takes each edge's color from its list. Colors are natural numbers, which loses nothing since the lists are finite.

The conjecture was proposed independently by several authors (Vizing, Gupta, Albertson and Collins, Bollobás and Harris). Galvin proved it for bipartite multigraphs (1995) and Kahn proved an asymptotic form. It is open in general. The usual form is for multigraphs; this is the simple-graph case, which is itself open.
-/
theorem list_edge_coloring (V : Type) [Fintype V] (G : SimpleGraph V) (k : ℕ)
    (hk : G.lineGraph.Colorable k) (L : G.edgeSet → Finset ℕ) (hL : ∀ e, k ≤ (L e).card) :
    ∃ f : G.edgeSet → ℕ, (∀ e, f e ∈ L e) ∧ ∀ e₁ e₂, G.lineGraph.Adj e₁ e₂ → f e₁ ≠ f e₂ := by
  sorry

end ListEdgeColoring

end Thesis.ListEdgeColoring
