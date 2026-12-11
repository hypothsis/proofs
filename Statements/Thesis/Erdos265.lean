/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos265.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos265. -/
import Mathlib

namespace Thesis.Erdos265

/-!
# Erdős problem 265

*Source:* https://www.erdosproblems.com/265

Stated on the Thesis board for state unit 2412 and accepted after review.
-/

namespace Erdos265

open Filter

/-- Let $(a_n)_{n \ge 1}$ be a strictly increasing sequence of integers with $a_1 \ge 2$ such that both series $\sum_{n=1}^{\infty} \frac{1}{a_n}$ and $\sum_{n=1}^{\infty} \frac{1}{a_n - 1}$ converge to rational numbers. How rapidly can $a_n \to \infty$? In particular, can such a sequence satisfy $\limsup_{n \to \infty} a_n^{1/2^n} > 1$? This states the particular question with the answer yes. Here `a n` is $a_{n+1}$, so its root is $a_{n+1}^{1/2^{n+1}}$, and the limsup is taken in the extended reals, so an unbounded sequence of roots has limsup $+\infty$. -/
theorem erdos_265 :
    ∃ a : ℕ → ℤ, StrictMono a ∧ 2 ≤ a 0 ∧
      (∃ p : ℚ, HasSum (fun n => 1 / (a n : ℝ)) (p : ℝ)) ∧
      (∃ q : ℚ, HasSum (fun n => 1 / ((a n : ℝ) - 1)) (q : ℝ)) ∧
      (1 : EReal) <
        limsup (fun n : ℕ => (((a n : ℝ) ^ ((1 : ℝ) / 2 ^ (n + 1)) : ℝ) : EReal)) atTop := by
  sorry

end Erdos265

end Thesis.Erdos265
