/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1153.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1153. -/
import Mathlib

namespace Thesis.Erdos1153

/-!
# Erdős problem 1153

*Source:* https://www.erdosproblems.com/1153

Stated on the Thesis board for state unit 2376 and accepted after review.
-/

namespace Erdos1153

open Finset

/-- The Lagrange fundamental polynomial `l_k(t) = ∏_{i ≠ k} (t - x_i) / (x_k - x_i)` for the nodes `x`, evaluated at `t`. It agrees with `(Lagrange.basis Finset.univ x k).eval t` from Mathlib. -/
noncomputable def lagrangeFundamental {n : ℕ} (x : Fin n → ℝ) (k : Fin n) (t : ℝ) : ℝ :=
  ∏ i ∈ univ.erase k, (t - x i) / (x k - x i)

/-- The Lebesgue function `λ(t) = ∑_{k=1}^n |l_k(t)|` of the nodes `x`. -/
noncomputable def lebesgueFunction {n : ℕ} (x : Fin n → ℝ) (t : ℝ) : ℝ :=
  ∑ k, |lagrangeFundamental x k t|

/-- For distinct nodes $x_1,\ldots,x_n\in[-1,1]$ let $l_k(x)=\prod_{i\ne k}\frac{x-x_i}{x_k-x_i}$ and $\lambda(x)=\sum_{k=1}^n|l_k(x)|$. For every fixed $-1\le a<b\le 1$, $\max_{x\in[a,b]}\lambda(x)>\left(\frac2\pi-o(1)\right)\log n$, where the $o(1)$ term tends to $0$ as $n\to\infty$ uniformly over all choices of the nodes: for every $\varepsilon>0$ there is $N$ (depending on $a$, $b$, and $\varepsilon$) such that for all $n\ge N$ and all distinct $x_1,\ldots,x_n\in[-1,1]$ some $x\in[a,b]$ has $\lambda(x)>\left(\frac2\pi-\varepsilon\right)\log n$. -/
theorem erdos_1153 :
    ∀ a b : ℝ, -1 ≤ a → a < b → b ≤ 1 →
      ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
        ∀ x : Fin n → ℝ, Function.Injective x → (∀ i, x i ∈ Set.Icc (-1 : ℝ) 1) →
          ∃ t ∈ Set.Icc a b, (2 / Real.pi - ε) * Real.log n < lebesgueFunction x t := by
  sorry

end Erdos1153

end Thesis.Erdos1153
