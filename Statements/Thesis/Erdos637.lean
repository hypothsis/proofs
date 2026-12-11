/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos637.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos637. -/
import Mathlib

namespace Thesis.Erdos637

/-!
# Erdős problem 637

*Source:* https://www.erdosproblems.com/637

Stated on the Thesis board for state unit 2483 and accepted after review.
-/

namespace Erdos637

/-- The degree of `x` in the induced subgraph $G[U]$: the number of neighbors of `x` that lie in `U`. -/
def inducedDegree {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (U : Finset (Fin n)) (x : Fin n) : ℕ :=
  (U.filter (fun y => G.Adj x y)).card

/-- For every real $C > 0$ there are constants $a, b > 0$, depending only on $C$, such that for every positive integer $n$ and every $n$-vertex graph $G$ with $\operatorname{hom}(G) = \max\{\alpha(G), \omega(G)\} \le C \log_2 n$ there are sets $X \subseteq U \subseteq V(G)$ with $|U| \ge a n$, $|X| \ge b \sqrt{n}$, and $\deg_{G[U]}(x) \ne \deg_{G[U]}(y)$ for all distinct $x, y \in X$. -/
theorem erdos_637 :
    ∀ C : ℝ, 0 < C →
      ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
        ∀ n : ℕ, 0 < n →
          ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
            ((max G.indepNum G.cliqueNum : ℕ) : ℝ) ≤ C * Real.logb 2 n →
              ∃ U X : Finset (Fin n), X ⊆ U ∧
                a * n ≤ (U.card : ℝ) ∧
                b * Real.sqrt n ≤ (X.card : ℝ) ∧
                Set.InjOn (inducedDegree G U) (X : Set (Fin n)) := by
  sorry

end Erdos637

end Thesis.Erdos637
