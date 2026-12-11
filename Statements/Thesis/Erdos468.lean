/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos468.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos468. -/
import Mathlib

namespace Thesis.Erdos468

/-!
# Erdős problem 468

*Source:* https://www.erdosproblems.com/468

Stated on the Thesis board for state unit 2440 and accepted after review.
-/

namespace Erdos468

/-- $D_n$: the initial partial sums $d_1, d_1 + d_2, \ldots, d_1 + \cdots + d_{k(n)}$ of the divisors $1 < d_1 < \cdots < d_{k(n)}$ of $n$. The partial sum ending at the divisor $d > 1$ is the sum of all divisors $e$ of $n$ with $1 < e \le d$. In particular $D_0 = D_1 = \varnothing$. -/
def D (n : ℕ) : Finset ℕ :=
  (n.divisors.filter (fun d => 1 < d)).image
    (fun d => ∑ e ∈ n.divisors.filter (fun e => 1 < e ∧ e ≤ d), e)

/-- $f(N) = \min\{n \ge 1 : N \in D_n\}$. For an $N$ in no $D_n$ this is `sInf ∅ = 0`, but the statement below only looks at $N$ that lie in some $D_n$. -/
noncomputable def f (N : ℕ) : ℕ := sInf {n : ℕ | N ∈ D n}

/-- Erdős Problem 468. For $n \ge 1$ let $1 < d_1 < \cdots < d_{k(n)}$ be the divisors of $n$ greater than $1$ and $D_n = \{\sum_{i=1}^{r} d_i : 1 \le r \le k(n)\}$. For a positive integer $N$ lying in some $D_n$, let $f(N) = \min\{n \ge 1 : N \in D_n\}$. Is $f(N) = o(N)$, as $N \to \infty$ through the integers that lie in some $D_n$? Stated with the answer yes. -/
theorem erdos_468 :
    (fun N : ℕ => (f N : ℝ)) =o[Filter.atTop ⊓ Filter.principal {N : ℕ | ∃ n, N ∈ D n}]
      (fun N : ℕ => (N : ℝ)) := by
  sorry

end Erdos468

end Thesis.Erdos468
