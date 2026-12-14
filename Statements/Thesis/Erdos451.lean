/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos451.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos451. -/
import Mathlib

namespace Thesis.Erdos451

/-!
# Erdős problem 451

*Source:* https://www.erdosproblems.com/451

Stated on the Thesis board for state unit 2437 and accepted after review.
-/

namespace Erdos451

open Filter Asymptotics

/-- $n_k$: the smallest integer $n > 2k$ such that $\prod_{1\le i\le k}(n-i)$ has no prime factor
in the open interval $(k, 2k)$. Every large multiple of the product of the primes in $(k,2k)$
qualifies, so the set is nonempty and `sInf` is its minimum. (Since $n > 2k$, each $n - i$ is a
positive integer and truncated subtraction does not occur.) -/
noncomputable def n (k : ℕ) : ℕ :=
  sInf {m : ℕ | 2 * k < m ∧ ∀ p : ℕ, p.Prime → k < p → p < 2 * k →
    ¬ p ∣ ∏ i ∈ Finset.Icc 1 k, (m - i)}

/-- Erdős problem 451. Estimate $n_k$, the smallest integer $>2k$ such that
$\prod_{1\le i\le k}(n_k-i)$ has no prime factor in $(k,2k)$. The answer is not known; the
statement is Erdős's conjectured estimate (Erdős 1979, as reported on the problem page): probably
$n_k < e^{o(k)}$, but $n_k > k^d$ for every constant $d$. Here $n_k > k^d$ is read as holding for
all sufficiently large $k$, and $n_k < e^{o(k)}$ as $\log n_k = o(k)$. -/
theorem erdos_451 :
    (∀ d : ℝ, ∀ᶠ k : ℕ in atTop, (k : ℝ) ^ d < n k) ∧
    (fun k : ℕ => Real.log (n k)) =o[atTop] (fun k : ℕ => (k : ℝ)) := by
  sorry

end Erdos451

end Thesis.Erdos451
