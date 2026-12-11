/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos908.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos908. -/
import Mathlib

namespace Thesis.Erdos908

/-!
# Erdős problem 908

*Source:* https://www.erdosproblems.com/908

Stated on the Thesis board for state unit 2524 and accepted after review.
-/

namespace Erdos908

open MeasureTheory

/-- Let $f:\mathbb R\to\mathbb R$ be a function such that, for every $h>0$, the function $x\mapsto f(x+h)-f(x)$ is (Lebesgue) measurable. Then there are functions $g,a,r:\mathbb R\to\mathbb R$ with $g$ measurable, $a$ additive ($a(x+y)=a(x)+a(y)$ for all $x,y$), and, for every fixed $t\in\mathbb R$, $r(x+t)-r(x)=0$ for almost every $x$ (the null set may depend on $t$), such that $f(x)=g(x)+a(x)+r(x)$ for all $x\in\mathbb R$. This is Laczkovich's theorem (Functions with measurable differences, 1980), which answers the de Bruijn–Erdős question. The source wording asks for $g$ continuous; that literal version is false, since the step function $f=\mathbf 1_{[0,\infty)}$ has Borel increments while $f(x+1)-f(x)=\mathbf 1_{[-1,0)}(x)$ agrees almost everywhere with no continuous function. -/
theorem erdos_908 (f : ℝ → ℝ)
    (hf : ∀ h : ℝ, 0 < h → AEMeasurable (fun x => f (x + h) - f x) volume) :
    ∃ g a r : ℝ → ℝ, Measurable g ∧ (∀ x y, a (x + y) = a x + a y) ∧
      (∀ t : ℝ, ∀ᵐ x ∂volume, r (x + t) - r x = 0) ∧
      ∀ x, f x = g x + a x + r x := by
  sorry

end Erdos908

end Thesis.Erdos908
