/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1181.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1181. -/
import Mathlib

namespace Thesis.Erdos1181

/-!
# Erdős problem 1181

*Source:* https://www.erdosproblems.com/1181

Stated on the Thesis board for state unit 2383 and accepted after review.
-/

namespace Erdos1181

/-- `q n k` is the least prime that does not divide `∏_{1 ≤ i ≤ k} (n + i)`. -/
noncomputable def q (n k : ℕ) : ℕ :=
  sInf {p : ℕ | p.Prime ∧ ¬ p ∣ ∏ i ∈ Finset.Icc 1 k, (n + i)}

/-- Erdős problem 1181: there is a constant `c > 0` such that `q(n, ⌊log n⌋) < (1 - c) (log n)^2` for all sufficiently large `n`. The number of factors `k = log n` is read as the integer `⌊log n⌋` (natural logarithm). -/
theorem erdos_1181 :
    ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      (q n ⌊Real.log n⌋₊ : ℝ) < (1 - c) * Real.log n ^ 2 := by
  sorry

end Erdos1181

end Thesis.Erdos1181
