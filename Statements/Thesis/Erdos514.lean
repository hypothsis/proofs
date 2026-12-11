/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos514.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos514. -/
import Mathlib

namespace Thesis.Erdos514

/-!
# Erdős problem 514

*Source:* https://www.erdosproblems.com/514

Stated on the Thesis board for state unit 2447 and accepted after review.
-/

namespace Erdos514

/-- Erdős Problem 514, first question only; erdosproblems.com reports that Boas proved this part (unpublished). Let $f$ be an entire transcendental function, that is, an entire function which is not a polynomial. Then there is a path $L$ to infinity, given as a continuous $\gamma : \mathbb{R} \to \mathbb{C}$ with $\lvert \gamma(t) \rvert \to \infty$ as $t \to \infty$, such that for every $n \in \mathbb{N}$, $\lvert f(\gamma(t))/\gamma(t)^n \rvert \to \infty$ as $t \to \infty$. The problem's other two questions are not stated here: estimating the length of $L$ in terms of $M(r) = \max_{\lvert z \rvert = r} \lvert f(z) \rvert$, and finding a path along which $\lvert f \rvert$ grows faster than a fixed function of $M(r)$, such as $M(r)^\varepsilon$. -/
theorem erdos_514 (f : ℂ → ℂ) (hf : Differentiable ℂ f)
    (htrans : ¬ ∃ p : Polynomial ℂ, ∀ z, f z = p.eval z) :
    ∃ γ : ℝ → ℂ, Continuous γ ∧
      Filter.Tendsto (fun t => ‖γ t‖) Filter.atTop Filter.atTop ∧
      ∀ n : ℕ, Filter.Tendsto (fun t => ‖f (γ t) / γ t ^ n‖) Filter.atTop Filter.atTop := by
  sorry

end Erdos514

end Thesis.Erdos514
