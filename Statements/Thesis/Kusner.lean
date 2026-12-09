/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), Kusner.lean, under the MIT License. Vendored by Thesis as Thesis.Kusner. -/
import Mathlib

namespace Thesis.Kusner

/-!
# Kusner's conjecture on equilateral sets in $\ell_1^d$

*References:*
- [Gu83] Guy, R. K., *An olla-podrida of open problems, often oddly posed*. American Mathematical Monthly 90 (1983), 196–200.
- [KLS00] Koolen, J., Laurent, M. and Schrijver, A., *Equilateral dimension of the rectilinear space*. Designs, Codes and Cryptography 21 (2000), 149–164.
- [AP03] Alon, N. and Pudlák, P., *Equilateral sets in $\ell_p^n$*. Geometric and Functional Analysis 13 (2003), 467–482.
- [Sw04] Swanepoel, K. J., *A problem of Kusner on equilateral sets*. Archiv der Mathematik 83 (2004), 164–170.
-/

namespace Kusner

/-- The $\ell_1$ distance $\sum_i |x_i - y_i|$ on $\mathbb{R}^d$. -/
def l1Dist {d : ℕ} (x y : Fin d → ℝ) : ℝ :=
  ∑ i, |x i - y i|

/--
For $d \ge 1$, an equilateral set in $\mathbb{R}^d$ with the $\ell_1$ distance, that is, a set of points all at the same positive distance from each other, has at most $2d$ points. Kusner posed this in 1983 (reported by Guy). The $2d$ points $\pm e_i$ show the bound would be sharp.

Koolen, Laurent and Schrijver proved it for $d \le 4$, and Alon and Pudlák proved the bound $O(d \log d)$; it is open for $d \ge 5$. (Kusner's companion question for $\ell_p$ with $1 < p < \infty$, bound $d + 1$, is a different statement.) The distance is written out explicitly because the default norm on `Fin d → ℝ` in Mathlib is the sup norm. The case $d = 0$ is excluded: a single point is equilateral and $2d = 0$.
-/
theorem kusner (d : ℕ) (hd : 1 ≤ d) (S : Finset (Fin d → ℝ)) (r : ℝ) (hr : 0 < r)
    (hS : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → l1Dist x y = r) : S.card ≤ 2 * d := by
  sorry

end Kusner

end Thesis.Kusner
