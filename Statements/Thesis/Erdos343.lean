/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos343.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos343. -/
import Mathlib

namespace Thesis.Erdos343

/-!
# Erdős problem 343

*Source:* https://www.erdosproblems.com/343

Stated on the Thesis board for state unit 2424 and accepted after review.
-/

namespace Erdos343

/-- The finite subset sums of the sequence `s`: all sums $\sum_{i \in F} s_i$ over nonempty finite sets $F$ of indices. Indices, not values, are chosen, so a value repeated in the sequence (a multiset) may be used as often as it occurs. -/
def subsetSums (s : ℕ → ℕ) : Set ℕ :=
  {m | ∃ F : Finset ℕ, F.Nonempty ∧ ∑ i ∈ F, s i = m}

/-- Let $S = (s_1, s_2, \dots)$ be a nondecreasing sequence of positive integers with $s_n \le C n$ for some constant $C$ and every $n$. Then the finite subset sums of $S$ contain an infinite arithmetic progression $\{a + kd : k \ge 0\}$ with $d \ge 1$. The sequence is indexed from $0$ here, so $s(n)$ is the $(n+1)$-th term and the bound reads $s(n) \le C (n+1)$. -/
theorem erdos_343 :
    ∀ s : ℕ → ℕ, Monotone s → (∀ n, 0 < s n) → (∃ C : ℕ, ∀ n, s n ≤ C * (n + 1)) →
      ∃ a d : ℕ, 0 < d ∧ ∀ k : ℕ, a + k * d ∈ subsetSums s := by
  sorry

end Erdos343

end Thesis.Erdos343
