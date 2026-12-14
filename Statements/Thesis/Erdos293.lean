/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos293.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos293. -/
import Mathlib

namespace Thesis.Erdos293

/-!
# Erdős problem 293

*Source:* https://www.erdosproblems.com/293

Stated on the Thesis board for state unit 2416 and accepted after review.
-/

namespace Erdos293

/-- `m` is one of the $n_i$ in some solution of $1 = \frac1{n_1}+\cdots+\frac1{n_k}$ with
$1 \le n_1 < \cdots < n_k$: a set of $k$ distinct positive integers whose reciprocals sum to $1$
and which contains `m`. -/
def Appears (k m : ℕ) : Prop :=
  ∃ S : Finset ℕ, S.card = k ∧ 0 ∉ S ∧ ∑ n ∈ S, (1 : ℚ) / n = 1 ∧ m ∈ S

/-- $v(k)$: the least positive integer that is not one of the $n_i$ in any such solution. There
are finitely many solutions for each $k$, so the set is nonempty and `sInf` is its minimum. -/
noncomputable def v (k : ℕ) : ℕ :=
  sInf {m : ℕ | 1 ≤ m ∧ ¬ Appears k m}

/-- Erdős problem 293. Let $k\ge 1$ and let $v(k)$ be the minimal integer which does not appear
as some $n_i$ in a solution to $1=\frac{1}{n_1}+\cdots+\frac{1}{n_k}$ with
$1\le n_1<\cdots<n_k$. Estimate the growth of $v(k)$. The growth is known to be doubly
exponential in $k$ (upper bound $v(k) \le k c_0^{2^k}$ by induction, with the Vardi constant
$c_0$; lower bound $\log\log v(k) \gg k$, Bloom and van Doorn), and this is stated:
$\log\log v(k) \asymp k$, that is, it lies between two positive constant multiples of $k$ for all
large $k$ (natural logarithms). -/
theorem erdos_293 :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
      c * k ≤ Real.log (Real.log (v k)) ∧ Real.log (Real.log (v k)) ≤ C * k := by
  sorry

end Erdos293

end Thesis.Erdos293
