/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos941.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos941. -/
import Mathlib

namespace Thesis.Erdos941

/-!
# Erdős problem 941

*Source:* https://www.erdosproblems.com/941

Stated on the Thesis board for state unit 2531 and accepted after review.
-/

namespace Erdos941

/-- A positive integer `m` is powerful if `p² ∣ m` for every prime `p ∣ m` (so `1` is powerful). -/
def IsPowerful (m : ℕ) : Prop :=
  0 < m ∧ ∀ p : ℕ, p.Prime → p ∣ m → p ^ 2 ∣ m

/-- Erdős Problem 941. Is every sufficiently large positive integer a sum of at most three powerful
numbers? Precisely, is there `N > 0` such that for every integer `n ≥ N` there are `k ∈ {1, 2, 3}` and
powerful integers `a₁, …, a_k` with `n = a₁ + ⋯ + a_k`? -/
theorem erdos_941 :
    ∃ N : ℕ, 0 < N ∧ ∀ n ≥ N, ∃ k : ℕ, 1 ≤ k ∧ k ≤ 3 ∧
      ∃ a : Fin k → ℕ, (∀ i, IsPowerful (a i)) ∧ n = ∑ i, a i := by
  sorry

end Erdos941

end Thesis.Erdos941
