/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos256.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos256. -/
import Mathlib

namespace Thesis.Erdos256

/-!
# Erdős problem 256

*Source:* https://www.erdosproblems.com/256

Stated on the Thesis board for state unit 2410 and accepted after review.
-/

namespace Erdos256

/-- The maximum of $\left|\prod_{i=1}^{n}(1-z^{a_i})\right|$ over the unit circle $|z| = 1$, for a tuple of exponents $a = (a_1, \dots, a_n)$. The circle is compact and the function is continuous, so this supremum is attained and bounded, hence a true maximum. -/
noncomputable def circleMax {n : ℕ} (a : Fin n → ℕ) : ℝ :=
  ⨆ z : {z : ℂ // ‖z‖ = 1}, ‖∏ i, (1 - (z : ℂ) ^ a i)‖

/-- $f(n) = \inf_{1 \le a_1 \le \cdots \le a_n} \max_{|z|=1} \left|\prod_{i=1}^{n}(1-z^{a_i})\right|$, the infimum over all nondecreasing $n$-tuples of positive integer exponents, repetitions allowed. The family is nonempty (all $a_i = 1$) and bounded below by $0$, so the infimum is the true one. -/
noncomputable def f (n : ℕ) : ℝ :=
  ⨅ a : {a : Fin n → ℕ // (∀ i, 1 ≤ a i) ∧ Monotone a}, circleMax a.1

/-- Erdős Problem 256: there is a constant $c > 0$ such that $\log f(n) \gg n^c$, that is, there are constants $c > 0$ and $C > 0$ with $\log f(n) \ge C n^c$ for all sufficiently large $n$, where $f(n) = \inf_{1 \le a_1 \le \cdots \le a_n} \max_{|z|=1} \left|\prod_{i=1}^{n}(1-z^{a_i})\right|$ over positive integer exponents. -/
theorem erdos_256 :
    ∃ c : ℝ, 0 < c ∧ ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      C * (n : ℝ) ^ c ≤ Real.log (f n) := by
  sorry

end Erdos256

end Thesis.Erdos256
