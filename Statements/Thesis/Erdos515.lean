/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos515.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos515. -/
import Mathlib

namespace Thesis.Erdos515

/-!
# Erdős problem 515

*Source:* https://www.erdosproblems.com/515

Stated on the Thesis board for state unit 2448 and accepted after review.
-/

namespace Erdos515

open Filter MeasureTheory ENNReal

/-- Let $f\colon\mathbb C\to\mathbb C$ be an entire function that is not a polynomial. Then there is a single locally rectifiable path $C$ tending to infinity such that $\int_C |f(z)|^{-\lambda}\,|dz|<\infty$ for every real $\lambda>0$. The path is given by a $1$-Lipschitz parametrization $\gamma\colon[0,\infty)\to\mathbb C$ with $|\gamma(t)|\to\infty$ (every locally rectifiable path has one, its arclength parametrization), and the arclength integral is $\int_0^\infty |f(\gamma(t))|^{-\lambda}\,|\gamma'(t)|\,dt$, taken in $[0,\infty]$ so that $|f|^{-\lambda}=\infty$ at zeros of $f$. -/
theorem erdos_515 (f : ℂ → ℂ) (hf : Differentiable ℂ f)
    (hpoly : ∀ p : Polynomial ℂ, f ≠ fun z => p.eval z) :
    ∃ γ : ℝ → ℂ, LipschitzWith 1 γ ∧ Tendsto (fun t => ‖γ t‖) atTop atTop ∧
      ∀ l : ℝ, 0 < l →
        ∫⁻ t in Set.Ioi (0 : ℝ), ‖f (γ t)‖ₑ ^ (-l) * ‖deriv γ t‖ₑ < ∞ := by
  sorry

end Erdos515

end Thesis.Erdos515
