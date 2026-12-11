/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), BigLineBigClique.lean, under the MIT License. Vendored by Thesis as Thesis.BigLineBigClique. -/
import Mathlib

namespace Thesis.BigLineBigClique

/-!
# The big-line-big-clique conjecture

*References:*
- [KPW05] Kára, J., Pór, A. and Wood, D. R., *On the chromatic number of the visibility graph of a set of points in the plane*. Discrete & Computational Geometry 34 (2005), 497–506.
- [ABBC11] Abel, Z., Ballinger, B., Bose, P., Collette, S., Dujmović, V., Hurtado, F., Kominers, S. D., Langerman, S., Pór, A. and Wood, D. R., *Every large point set contains many collinear points or an empty pentagon*. Graphs and Combinatorics 27 (2011), 47–60.
- [Open Problem Garden](https://www.openproblemgarden.org/op/big_line_or_big_clique_in_planar_point_sets)
-/

namespace BigLineBigClique

/--
For all $k$ and $\ell$ there is an $n$ such that every set of at least $n$ points in the plane contains $\ell$ collinear points or $k$ pairwise visible points. Two points of a set $P$ are visible when the open segment between them contains no point of $P$. Kára, Pór and Wood conjectured this in 2005.

Abel, Ballinger, Bose and others proved it for $k \le 5$, and 2026 preprints (Bonnet; Cambie) settle the case $k = 6$, $\ell = 4$; it is open in general, for example for $k = 7$, $\ell = 4$. The plane is `ℝ × ℝ`, collinearity is Mathlib's `Collinear ℝ`, and visibility uses `openSegment ℝ p q`.
-/
theorem big_line_big_clique (k ℓ : ℕ) :
    ∃ n : ℕ, ∀ P : Finset (ℝ × ℝ), n ≤ P.card →
      (∃ L ⊆ P, L.card = ℓ ∧ Collinear ℝ (L : Set (ℝ × ℝ))) ∨
      (∃ K ⊆ P, K.card = k ∧ ∀ p ∈ K, ∀ q ∈ K, p ≠ q → ∀ r ∈ P, r ∉ openSegment ℝ p q) := by
  sorry

end BigLineBigClique

end Thesis.BigLineBigClique
