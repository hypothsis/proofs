/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos227.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos227. -/
import Mathlib

namespace Thesis.Erdos227

/-!
# Erdős problem 227

*Source:* https://www.erdosproblems.com/227

Stated on the Thesis board for state unit 2407 and accepted after review.
-/

namespace Erdos227

open Filter Topology

/-- The maximum term $\mu(r) = \max_{n \ge 0} |a_n| r^n$ of the power series with coefficients $a_n$. -/
noncomputable def maxTerm (a : ℕ → ℂ) (r : ℝ) : ℝ :=
  ⨆ n : ℕ, ‖a n‖ * r ^ n

/-- The maximum modulus $M(r) = \max_{|z| = r} |f(z)|$ of $f(z) = \sum_{n \ge 0} a_n z^n$. -/
noncomputable def maxModulus (a : ℕ → ℂ) (r : ℝ) : ℝ :=
  ⨆ z : Metric.sphere (0 : ℂ) r, ‖∑' n : ℕ, a n * (z : ℂ) ^ n‖

/-- Let $f(z) = \sum_{n \ge 0} a_n z^n$ be a nonpolynomial entire function with complex coefficients, with maximum term $\mu(r) = \max_{n \ge 0} |a_n| r^n$ and maximum modulus $M(r) = \max_{|z| = r} |f(z)|$. If $\lim_{r \to \infty} \mu(r)/M(r)$ exists, then it equals $0$. -/
theorem erdos_227 :
    ∀ a : ℕ → ℂ, (∀ z : ℂ, Summable (fun n : ℕ => a n * z ^ n)) →
      Set.Infinite {n : ℕ | a n ≠ 0} →
      ∀ L : ℝ, Tendsto (fun r : ℝ => maxTerm a r / maxModulus a r) atTop (𝓝 L) → L = 0 := by
  sorry

end Erdos227

end Thesis.Erdos227
