/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos574.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos574. -/
import Mathlib

namespace Thesis.Erdos574

/-!
# Erdős problem 574

*Source:* https://www.erdosproblems.com/574

Stated on the Thesis board for state unit 2463 and accepted after review.
-/

namespace Erdos574

open SimpleGraph Finset Filter Asymptotics

open scoped Classical in
/-- $\mathrm{ex}(n;\{C_{2k-1},C_{2k}\})$: the maximum number of edges of a simple graph on $n$ vertices that contains no copy (not necessarily induced) of the cycle $C_{2k-1}$ and no copy of the cycle $C_{2k}$. Mathlib's `cycleGraph j` is the cycle of length $j$ for $j \ge 3$. -/
noncomputable def exOddEvenCycles (n k : ℕ) : ℕ :=
  sup {G : SimpleGraph (Fin n) | (cycleGraph (2 * k - 1)).Free G ∧ (cycleGraph (2 * k)).Free G}
    (#·.edgeFinset)

/-- Erdős Problem 574 (Erdős and Simonovits, 1982) asks whether, for every fixed integer $k \ge 2$, $\mathrm{ex}(n;\{C_{2k-1},C_{2k}\}) = (1+o(1))\left(\frac n2\right)^{1+1/k}$ as $n \to \infty$. The recorded answer is no, and this statement is that answer: the asymptotic fails for some $k \ge 2$.

For $k = 3$ and $k = 5$, Lazebnik, Ustimenko, and Woldar construct bipartite graphs with no $C_{2k}$, hence no $C_{2k-1}$, and $\left(\frac{k-1}{k^{1+1/k}}+o(1)\right)n^{1+1/k}$ edges. Their leading coefficient exceeds $2^{-(1+1/k)}$. Füredi, Naor, and Verstraëte give a second disproof for $k = 3$. The case $k = 2$, $\mathrm{ex}(n;\{C_3,C_4\}) \sim (n/2)^{3/2}$, is still open and is Erdős Problem 573, stated separately. -/
theorem erdos_574 :
    ¬ ∀ k : ℕ, 2 ≤ k →
      (fun n : ℕ => (exOddEvenCycles n k : ℝ)) ~[atTop]
        (fun n : ℕ => ((n : ℝ) / 2) ^ (1 + 1 / (k : ℝ))) := by
  sorry

end Erdos574

end Thesis.Erdos574
