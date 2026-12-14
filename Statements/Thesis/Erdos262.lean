/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos262.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos262. -/
import Mathlib

namespace Thesis.Erdos262

/-!
# Erdős problem 262

*Source:* https://www.erdosproblems.com/262

Stated on the Thesis board for state unit 2411 and accepted after review.
-/

namespace Erdos262

/-- An irrationality sequence in the sense of the problem: a strictly increasing sequence of
positive integers $a_1 < a_2 < \cdots$ such that $\sum_n \frac{1}{t_n a_n}$ is irrational for every
sequence of integers $t_n \ge 1$. Indexed from $0$ here; shifting the index changes neither
property in the statement (a finite change of the series adds a rational number). If a series
diverges, its `tsum` is $0$, which is not irrational, so such a sequence does not qualify; the
problem's sums are meant to converge, and every irrationality sequence has $a_n^{1/n}\to\infty$. -/
def IsIrrationalitySequence (a : ℕ → ℕ) : Prop :=
  StrictMono a ∧ 0 < a 0 ∧
    ∀ t : ℕ → ℕ, (∀ n, 1 ≤ t n) → Irrational (∑' n, (1 : ℝ) / (t n * a n))

/-- Erdős problem 262. Suppose $a_1<a_2<\cdots$ is a sequence of integers such that for all
integer sequences $t_n$ with $t_n\ge 1$ the sum $\sum_{n=1}^\infty\frac{1}{t_na_n}$ is irrational.
How slowly can $a_n$ grow? The answer is known (Hančl), and it is stated: every such sequence has
$\limsup_{n\to\infty}\frac{\log_2\log_2 a_n}{n}\ge 1$, written as: for every $\varepsilon>0$,
$\log_2\log_2 a_n \ge (1-\varepsilon)n$ for infinitely many $n$; and this is best possible, since
$a_n = 2^{2^n}$ is such a sequence (Erdős) with $\log_2\log_2 a_n = n$. -/
theorem erdos_262 :
    (∀ a : ℕ → ℕ, IsIrrationalitySequence a → ∀ ε : ℝ, 0 < ε →
      ∃ᶠ n in Filter.atTop, (1 - ε) * n ≤ Real.logb 2 (Real.logb 2 (a n))) ∧
    IsIrrationalitySequence (fun n => 2 ^ 2 ^ n) := by
  sorry

end Erdos262

end Thesis.Erdos262
