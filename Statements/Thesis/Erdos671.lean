/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos671.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos671. -/
import Mathlib

namespace Thesis.Erdos671

/-!
# Erdős problem 671

*Source:* https://www.erdosproblems.com/671

Stated on the Thesis board for state unit 2486 and accepted after review.
-/

namespace Erdos671

open Filter Topology

/-- The Lebesgue function $\sum_{i=1}^n |p_i^n(x)|$ of the nodes `a`, where $p_i^n(x)=\prod_{j\ne i}\frac{x-a_j}{a_i-a_j}$ is the cardinal polynomial (Mathlib's `Lagrange.basis`, the product of the factors `basisDivisor (a i) (a j)` over $j\ne i$; the empty product for $n=1$ is $1$). -/
noncomputable def lebesgueSum {n : ℕ} (a : Fin n → ℝ) (x : ℝ) : ℝ :=
  ∑ i, |(Lagrange.basis Finset.univ a i).eval x|

/-- $\mathcal L^n f(x)=\sum_{i=1}^n f(a_i)\,p_i^n(x)$, the value at `x` of the interpolation polynomial of `f` at the nodes `a` (Mathlib's `Lagrange.interpolate`, which is $\sum_i f(a_i)\,p_i^n$). -/
noncomputable def lagrangeValue {n : ℕ} (a : Fin n → ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (Lagrange.interpolate Finset.univ a (fun i => f (a i))).eval x

/-- Erdős's first (main) question, stated as the answer being yes: there is a choice of node arrays, for each $n$ pairwise distinct nodes $a_1^n,\ldots,a_n^n\in[-1,1]$, such that for every continuous $f:[-1,1]\to\mathbb R$ there is a point $x_f\in[-1,1]$ at which both $\limsup_{n\to\infty}\sum_{i=1}^n|p_i^n(x_f)|=\infty$ and $\mathcal L^n f(x_f)\to f(x_f)$. Here $\limsup=\infty$ is written as: for every $M$, frequently $\sum_i|p_i^n(x_f)|>M$. The point $x_f$ may depend on $f$, and the divergence and the convergence are required at the same point. A continuous $f$ on $[-1,1]$ is a function $\mathbb R\to\mathbb R$ continuous on $[-1,1]$; only its values on $[-1,1]$ enter. The second question (the limsup is infinite at every $x\in[-1,1]$, and every continuous $f$ has a point of convergence) implies this one with the same array, so a refutation of this statement answers both questions no, and a proof answers the main question yes. The second question is not stated here; the board may add it as a separate unit if it allows more than one. -/
theorem erdos_671 :
    ∃ a : (n : ℕ) → Fin n → ℝ,
      (∀ n, Function.Injective (a n)) ∧
      (∀ n i, a n i ∈ Set.Icc (-1 : ℝ) 1) ∧
      ∀ f : ℝ → ℝ, ContinuousOn f (Set.Icc (-1 : ℝ) 1) →
        ∃ x ∈ Set.Icc (-1 : ℝ) 1,
          (∀ M : ℝ, ∃ᶠ n in atTop, M < lebesgueSum (a n) x) ∧
          Tendsto (fun n => lagrangeValue (a n) f x) atTop (𝓝 (f x)) := by
  sorry

end Erdos671

end Thesis.Erdos671
