/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1078.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1078. -/
import Mathlib

namespace Thesis.Erdos1078

/-!
# Erdős problem 1078

*Source:* https://www.erdosproblems.com/1078

Stated on the Thesis board for state unit 2361 and accepted after review.
-/

namespace Erdos1078

/-- For integers $r \ge 2$ and $n \ge 1$, let $G$ be a simple $r$-partite graph whose vertex classes $V_1, \ldots, V_r$ each have size $n$ (here the classes are the color classes of a proper coloring $c$ of $G$ by $r$ colors). If the minimum degree satisfies $\delta(G) \ge \left(r - \frac{3}{2}\right) n$, then $G$ contains a complete subgraph $K_r$. -/
theorem erdos_1078 :
    ∀ (r n : ℕ), 2 ≤ r → 1 ≤ n →
      ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
        (c : G.Coloring (Fin r)),
        (∀ i : Fin r, (c.colorClass i).ncard = n) →
        ((r : ℝ) - 3 / 2) * (n : ℝ) ≤ (G.minDegree : ℝ) →
        ¬ G.CliqueFree r := by
  sorry

end Erdos1078

end Thesis.Erdos1078
