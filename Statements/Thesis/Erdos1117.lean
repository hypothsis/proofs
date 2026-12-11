/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1117.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1117. -/
import Mathlib

namespace Thesis.Erdos1117

/-!
# Erdős problem 1117

*Source:* https://www.erdosproblems.com/1117

Stated on the Thesis board for state unit 2365 and accepted after review.
-/

namespace Erdos1117

/-- `f` is a monomial: `f z = c * z ^ n` for some `c : ℂ` and `n : ℕ`; constants, including `0`, are the case `n = 0`. -/
def IsMonomial (f : ℂ → ℂ) : Prop :=
  ∃ (c : ℂ) (n : ℕ), ∀ z : ℂ, f z = c * z ^ n

/-- The maximum-modulus points of `f` on the circle `|z| = r`: the points `z` with `|z| = r` and `|f(z)| = M(r,f) = max_{|w|=r} |f(w)|`. -/
def maxModulusPoints (f : ℂ → ℂ) (r : ℝ) : Set ℂ :=
  {z | ‖z‖ = r ∧ ∀ w : ℂ, ‖w‖ = r → ‖f w‖ ≤ ‖f z‖}

/-- `ν_f(r)`, the number of maximum-modulus points of `f` on `|z| = r`, as an extended natural number (`⊤` when the set is infinite, which happens only for monomials). -/
noncomputable def nu (f : ℂ → ℂ) (r : ℝ) : ℕ∞ :=
  (maxModulusPoints f r).encard

/-- There is an entire function $f\colon\mathbb{C}\to\mathbb{C}$ that is not a monomial such that $\liminf_{r\to\infty}\nu_f(r)=\infty$, where $\nu_f(r)=\#\{z : |z|=r,\ |f(z)|=M(r,f)\}$ and $M(r,f)=\max_{|z|=r}|f(z)|$; that is, for every $N$, $\nu_f(r)\ge N$ for all sufficiently large $r$. This is the second question; it implies the first, $\limsup_{r\to\infty}\nu_f(r)=\infty$. -/
theorem erdos_1117 :
    ∃ f : ℂ → ℂ, Differentiable ℂ f ∧ ¬ IsMonomial f ∧
      ∀ N : ℕ, ∀ᶠ r in Filter.atTop, (N : ℕ∞) ≤ nu f r := by
  sorry

end Erdos1117

end Thesis.Erdos1117
