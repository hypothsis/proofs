/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), SausageConjecture.lean, under the MIT License. Vendored by Thesis as Thesis.SausageConjecture. -/
import Mathlib

namespace Thesis.SausageConjecture

/-!
# Fejes Tóth's sausage conjecture

*References:*
- [FT75] Fejes Tóth, L., *Research problem 13*. Periodica Mathematica Hungarica 6 (1975).
- [BHW94] Betke, U., Henk, M. and Wills, J. M., *Finite and infinite packings*. Journal für die reine und angewandte Mathematik 453 (1994).
- [BH98] Betke, U. and Henk, M., *Finite packings of spheres*. Discrete & Computational Geometry 19 (1998).
- [Wikipedia](https://en.wikipedia.org/wiki/Finite_sphere_packing)
-/

namespace SausageConjecture

/--
Let $d \ge 5$. For any $n$ unit balls in $\mathbb{R}^d$ with pairwise disjoint interiors, the volume of the convex hull of their union is at least the volume of the convex hull of $n$ unit balls whose centers lie on a line at consecutive distance 2 (a "sausage"). Fejes Tóth conjectured this in 1975.

In dimensions 3 and 4 the sausage is not optimal for large $n$ (the "sausage catastrophe"), which is why $d \ge 5$ is assumed. Betke and Henk proved the conjecture for $d \ge 42$; it is open for $5 \le d \le 41$. Disjoint interiors of unit balls means the centers are at distance at least 2. The sausage centers are $2i\,e_1$ for $i < n$.
-/
theorem sausage (d : ℕ) (hd : 5 ≤ d) (n : ℕ) (c : Fin n → EuclideanSpace ℝ (Fin d))
    (hc : ∀ i j, i ≠ j → 2 ≤ dist (c i) (c j)) :
    MeasureTheory.volume (convexHull ℝ (⋃ i, Metric.closedBall
        (EuclideanSpace.single (⟨0, by omega⟩ : Fin d) (2 * (i : ℝ))) 1)) ≤
      MeasureTheory.volume (convexHull ℝ (⋃ i, Metric.closedBall (c i) 1)) := by
  sorry

end SausageConjecture

end Thesis.SausageConjecture
