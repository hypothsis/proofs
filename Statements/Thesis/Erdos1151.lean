/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos1151.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1151. -/
import Mathlib

namespace Thesis.Erdos1151

/-!
# Erdős problem 1151

*Source:* https://www.erdosproblems.com/1151

Stated on the Thesis board for state unit 2375 and accepted after review.
-/

namespace Erdos1151

open Filter Real

/-- The Chebyshev nodes `X_n`: the `n` zeros `cos ((2k+1)π/(2n))`, `0 ≤ k < n`, of the Chebyshev
polynomial `T_n`. This finset is the right side of Mathlib's `Polynomial.Chebyshev.roots_T_real`. -/
noncomputable def chebyshevNodes (n : ℕ) : Finset ℝ :=
  (Finset.range n).image (fun k : ℕ => Real.cos ((2 * k + 1) * π / (2 * n)))

/-- `L(f, X_n, x)`: the value at `x` of the Lagrange interpolation polynomial of `f` on the
Chebyshev nodes `X_n`, the unique polynomial of degree `< n` that agrees with `f` on `X_n`. -/
noncomputable def lagrangeCheb (f : ℝ → ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  (Lagrange.interpolate (chebyshevNodes n) id f).eval x

/-- Let $X_n$ be the Chebyshev nodes and $L(f,X_n,x)$ the Lagrange interpolant of a continuous
$f$ at $x$. For every fixed $x\in[-1,1]$ and every nonempty closed set $A\subseteq[-1,1]$ there is
a function $f$ continuous on $[-1,1]$ such that the set of limit points of the sequence
$\big(L(f,X_n,x)\big)_{n\ge 1}$, taken in $[-\infty,\infty]$, is exactly $A$. -/
theorem erdos_1151 :
    ∀ x ∈ Set.Icc (-1 : ℝ) 1, ∀ A : Set ℝ, IsClosed A → A ⊆ Set.Icc (-1) 1 → A.Nonempty →
      ∃ f : ℝ → ℝ, ContinuousOn f (Set.Icc (-1) 1) ∧
        {y : EReal | MapClusterPt y atTop (fun n : ℕ => ((lagrangeCheb f n x : ℝ) : EReal))} =
          (fun a : ℝ => (a : EReal)) '' A := by
  sorry

end Erdos1151

end Thesis.Erdos1151
