/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1131.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1131. -/
import Mathlib

namespace Thesis.Erdos1131

/-!
# Erdős problem 1131

*Source:* https://www.erdosproblems.com/1131

Stated on the Thesis board for state unit 2372 and accepted after review.
-/

namespace Erdos1131

open Polynomial Filter Topology

/-- Admissible node sets: pairwise distinct nodes $x_1,\ldots,x_n\in[-1,1]$. -/
def Nodes (n : ℕ) : Set (Fin n → ℝ) :=
  {x | Function.Injective x ∧ ∀ i, x i ∈ Set.Icc (-1 : ℝ) 1}

/-- $I(x_1,\ldots,x_n)=\int_{-1}^{1}\sum_{k=1}^{n}|l_k(x)|^2\,dx$, where $l_k(x)=\prod_{i\ne k}\frac{x-x_i}{x_k-x_i}$ is the Lagrange basis polynomial of the nodes (Mathlib's `Lagrange.basis`, the product of the factors `basisDivisor (x k) (x i)` over $i\ne k$). -/
noncomputable def lagrangeIntegral {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  ∫ t in (-1 : ℝ)..1, ∑ k : Fin n, |(Lagrange.basis Finset.univ x k).eval t| ^ 2

/-- $\min I(x_1,\ldots,x_n)$ over all pairwise distinct nodes in $[-1,1]$, taken as the infimum of the values (a nonempty set bounded below by $0$, so `sInf` is the true infimum, and it is attained). -/
noncomputable def minLagrangeIntegral (n : ℕ) : ℝ :=
  sInf (lagrangeIntegral '' Nodes n)

/-- As $n\to\infty$, $$\min_{\substack{x_1,\ldots,x_n\in[-1,1]\\x_i\ne x_j\ (i\ne j)}} I(x_1,\ldots,x_n)=2-\frac{1+o(1)}{n},$$ that is, $n\,\bigl(2-\min I\bigr)\to 1$. -/
theorem erdos_1131 :
    Tendsto (fun n : ℕ => (n : ℝ) * (2 - minLagrangeIntegral n)) atTop (𝓝 1) := by
  sorry

end Erdos1131

end Thesis.Erdos1131
