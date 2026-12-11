/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos439.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos439. -/
import Mathlib

namespace Thesis.Erdos439

/-!
# Erdős problem 439

*Source:* https://www.erdosproblems.com/439

Stated on the Thesis board for state unit 2435 and accepted after review.
-/

namespace Erdos439

/-- For every integer exponent $q \ge 2$, every positive integer $r$, and every colouring $c : \mathbb{N} \to \{1, \ldots, r\}$ of the positive integers, there exist distinct positive integers $x, y$ and a positive integer $n$ with $c(x) = c(y)$ and $x + y = n^q$. The case $q = 2$ is the square question; the colours $\{1, \ldots, r\}$ are modelled by `Fin r`, and the value of $c$ at $0$ plays no role. -/
theorem erdos_439 (q : ℕ) (hq : 2 ≤ q) (r : ℕ) (hr : 0 < r) (c : ℕ → Fin r) :
    ∃ x y n : ℕ, 0 < x ∧ 0 < y ∧ 0 < n ∧ x ≠ y ∧ c x = c y ∧ x + y = n ^ q := by
  sorry

end Erdos439

end Thesis.Erdos439
