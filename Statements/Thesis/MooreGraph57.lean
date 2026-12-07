/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), MooreGraph57.lean, under the MIT License. Vendored by Thesis as Thesis.MooreGraph57. -/
import Mathlib

namespace Thesis.MooreGraph57

/-!
# The Moore graph of degree 57

*References:*
- [HS60] Hoffman, A. J. and Singleton, R. R., *On Moore graphs with diameters 2 and 3*. IBM Journal of Research and Development 4 (1960), 497–504.
- [MS10] Mačaj, M. and Širáň, J., *Search for properties of the missing Moore graph*. Linear Algebra and its Applications 432 (2010), 2381–2398.
- [Open Problem Garden](https://www.openproblemgarden.org/op/57_regular_moore_graph)

A Moore graph of diameter two and degree $d$ has $d^2 + 1$ vertices, the most a $d$-regular graph of diameter two can have; for $d = 57$ that is 3250. On that many vertices, a 57-regular graph in which any two distinct nonadjacent vertices have a common neighbor is exactly such a graph (it then has girth 5).
-/

namespace MooreGraph57

/--
Does a Moore graph of degree 57 exist: a 57-regular graph on 3250 vertices in which any two distinct nonadjacent vertices have a common neighbor? Hoffman and Singleton showed in 1960 that a Moore graph of diameter two has degree 2, 3, 7, or 57, and the first three exist (the 5-cycle, the Petersen graph, and the Hoffman–Singleton graph). Whether one of degree 57 exists is open; Higman showed it could not be vertex-transitive, and Mačaj and Širáň bounded the order of its automorphism group.

This states that it exists. The question is open either way, so the negation is posted too.
-/
theorem moore_graph_57 :
    ∃ (G : SimpleGraph (Fin 3250)) (_ : DecidableRel G.Adj), G.IsRegularOfDegree 57 ∧
      ∀ u v, u ≠ v → ¬ G.Adj u v → ∃ w, G.Adj u w ∧ G.Adj w v := by
  sorry

end MooreGraph57

end Thesis.MooreGraph57
