/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos612.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos612. -/
import Mathlib

namespace Thesis.Erdos612

/-!
# Erdős problem 612

*Source:* https://www.erdosproblems.com/612

Stated on the Thesis board for state unit 2475 and accepted after review.
-/

namespace Erdos612

/-- Let $r \ge 2$ and let $G$ be a connected graph with $n$ vertices, minimum degree $d$, and diameter $D$. If $G$ contains no $K_{2r+1}$ and $(3r-1) \mid d$, then $D \le \frac{3r-1}{r}\frac{n}{d} + O(1)$. As in Erdős, Pach, Pollack, and Tuza, $r$ and $d$ are fixed and $n \to \infty$, so the constant in $O(1)$ may depend on $r$ and $d$ but not on $n$ or $G$. The companion bound for $K_{2r}$-free graphs, $D \le \frac{2(r-1)(3r+2)}{2r^2-1}\frac{n}{d} + O(1)$ when $(r-1)(3r+2) \mid d$, was disproved by Czabarka, Singgih, and Székely and is left out; the case $r = 1$ of the stated bound is the triangle-free theorem of Erdős, Pach, Pollack, and Tuza. -/
theorem erdos_612 :
    ∀ r : ℕ, 2 ≤ r → ∀ d : ℕ, 3 * r - 1 ∣ d →
      ∃ C : ℝ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
        G.Connected → G.minDegree = d → G.CliqueFree (2 * r + 1) →
          (G.diam : ℝ) ≤ (3 * (r : ℝ) - 1) / (r : ℝ) * ((n : ℝ) / (d : ℝ)) + C := by
  sorry

end Erdos612

end Thesis.Erdos612
