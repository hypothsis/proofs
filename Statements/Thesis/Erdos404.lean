/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos404.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos404. -/
import Mathlib

namespace Thesis.Erdos404

/-!
# Erdős problem 404

*Source:* https://www.erdosproblems.com/404

Stated on the Thesis board for state unit 2431 and accepted after review.
-/

namespace Erdos404

/-- There exist a prime $p$ and an infinite strictly increasing sequence of positive integers $a_1 < a_2 < \cdots$ such that the exponent $m_k = v_p\left(\sum_{i=1}^{k} a_i!\right)$ of the highest power of $p$ dividing the partial sum tends to infinity as $k \to \infty$. Here the sequence is indexed from $0$, so the partial sum of the first $k + 1$ terms is $\sum_{i < k+1} a_i!$. -/
theorem erdos_404 :
    ∃ p : ℕ, p.Prime ∧ ∃ a : ℕ → ℕ, StrictMono a ∧ 0 < a 0 ∧
      Filter.Tendsto (fun k : ℕ => padicValNat p (∑ i ∈ Finset.range (k + 1), (a i).factorial))
        Filter.atTop Filter.atTop := by
  sorry

end Erdos404

end Thesis.Erdos404
