/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos460.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos460. -/
import Mathlib

namespace Thesis.Erdos460

/-!
# Erdős problem 460

*Source:* https://www.erdosproblems.com/460

Stated on the Thesis board for state unit 2438 and accepted after review.
-/

namespace Erdos460

/-- `seq n k` is $a_k(n)$: $a_0 = 0$, $a_1 = 1$, and for $k \ge 2$, $a_k$ is the least integer $m > a_{k-1}$ with $\gcd(n - m, n - a_i) = 1$ for all $0 \le i < k$, the gcd being the nonnegative one (`Int.gcd`). Every integer above $a_{k-1} \ge 0$ is a natural number, so the terms live in `ℕ`. Such an $m$ always exists (since no $a_i$ equals $n$, any $m$ with $m - n$ a prime larger than every $|n - a_i|$ works), so the `sInf` is never taken over the empty set. -/
noncomputable def seq (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | k + 2 => sInf {m : ℕ | seq n (k + 1) < m ∧
      ∀ i, i < k + 2 → Int.gcd ((n : ℤ) - m) ((n : ℤ) - seq n i) = 1}

open Classical in
/-- For each integer $n \ge 2$ let $a_0 = 0$, $a_1 = 1$, and for $k \ge 2$ let $a_k = a_k(n)$ be the least integer greater than $a_{k-1}$ with $\gcd(n - a_k, n - a_i) = 1$ for all $0 \le i < k$. Then $\sum_{i \ge 0,\ 0 < a_i(n) < n} 1/a_i(n) \to \infty$ as $n \to \infty$. The sequence is strictly increasing, so the sum over indices $i$ with $0 < a_i(n) < n$ equals the sum of $1/a$ over the terms $a$ of the sequence with $0 < a < n$. -/
theorem erdos_460 :
    Filter.Tendsto
      (fun n : ℕ => ∑ m ∈ Finset.Ioo 0 n with m ∈ Set.range (seq n), (1 : ℝ) / m)
      Filter.atTop Filter.atTop := by
  sorry

end Erdos460

end Thesis.Erdos460
