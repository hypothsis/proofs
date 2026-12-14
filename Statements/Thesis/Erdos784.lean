/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos784.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos784. -/
import Mathlib

namespace Thesis.Erdos784

/-!
# Erdős problem 784

*Source:* https://www.erdosproblems.com/784

Stated on the Thesis board for state unit 2502 and accepted after review.
-/

namespace Erdos784

/-- Erdős problem 784. Let $C>0$. Does there exist a $c>0$ (depending on $C$) such that, for all
sufficiently large $x$, if $A\subseteq[1,x]$ has $\sum_{n\in A}\frac1n\le C$ then
$\#\{m\le x : a\nmid m \text{ for all } a\in A\}\gg\frac{x}{(\log x)^c}$? Stated as the answer
being yes, for every $C > 0$. The set $A$ is a set of integers in $[2, x]$: with $1 \in A$ no
$m$ survives and the answer is trivially no for $C \ge 1$, so, as the problem page notes, $1 \notin A$
is intended. The count is over positive integers $m \le x$, $\log$ is the natural logarithm, and
$\gg$ is: at least $K x / (\log x)^c$ for a constant $K > 0$ that may depend on $C$ (and $c$),
not on $x$ or $A$. -/
theorem erdos_784 :
    ∀ C : ℝ, 0 < C → ∃ c : ℝ, 0 < c ∧ ∃ K : ℝ, 0 < K ∧ ∃ X : ℝ, ∀ x : ℝ, X ≤ x →
      ∀ A : Finset ℕ, (∀ a ∈ A, 2 ≤ a ∧ (a : ℝ) ≤ x) → ∑ n ∈ A, (1 : ℝ) / n ≤ C →
        K * x / Real.log x ^ c ≤
          (((Finset.Icc 1 ⌊x⌋₊).filter (fun m => ∀ a ∈ A, ¬ a ∣ m)).card : ℝ) := by
  sorry

end Erdos784

end Thesis.Erdos784
