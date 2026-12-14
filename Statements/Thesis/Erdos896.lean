/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos896.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos896. -/
import Mathlib

namespace Thesis.Erdos896

/-!
# Erdős problem 896

*Source:* https://www.erdosproblems.com/896

Stated on the Thesis board for state unit 2523 and accepted after review.
-/

namespace Erdos896

open Classical in
/-- $F(A,B)$: the number of integers $m$ with exactly one representation $m = ab$, $a \in A$,
$b \in B$ (as an ordered choice of $a$ and $b$). -/
noncomputable def F (A B : Finset ℕ) : ℕ :=
  (((A ×ˢ B).image fun p => p.1 * p.2).filter fun m =>
    ((A ×ˢ B).filter fun p => p.1 * p.2 = m).card = 1).card

/-- The maximum of $F(A,B)$ over all $A, B \subseteq \{1,\ldots,N\}$. -/
noncomputable def maxF (N : ℕ) : ℕ :=
  ((Finset.Icc 1 N).powerset ×ˢ (Finset.Icc 1 N).powerset).sup fun AB => F AB.1 AB.2

/-- The exponent $\delta = 1-\frac{1+\log\log 2}{\log 2}\approx 0.086$. -/
noncomputable def δ : ℝ := 1 - (1 + Real.log (Real.log 2)) / Real.log 2

/-- Erdős problem 896. Estimate the maximum of $F(A,B)$ as $A,B$ range over all subsets of
$\{1,\ldots,N\}$, where $F(A,B)$ counts the number of $m$ such that $m=ab$ has exactly one
solution (with $a\in A$ and $b\in B$). The estimate is now known (upper bound from Ford's bound on
the multiplication table, lower bound sketched on the problem page), and it is stated here:
the maximum is $\asymp \frac{N^2}{(\log N)^{\delta}(\log\log N)^{3/2}}$ with
$\delta = 1-\frac{1+\log\log 2}{\log 2}$, that is, it lies between two positive constant multiples
of that function for all large $N$. -/
theorem erdos_896 :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      c₁ * ((N : ℝ) ^ 2 / (Real.log N ^ δ * Real.log (Real.log N) ^ ((3 : ℝ) / 2))) ≤ maxF N ∧
      (maxF N : ℝ) ≤ c₂ * ((N : ℝ) ^ 2 / (Real.log N ^ δ * Real.log (Real.log N) ^ ((3 : ℝ) / 2))) := by
  sorry

end Erdos896

end Thesis.Erdos896
