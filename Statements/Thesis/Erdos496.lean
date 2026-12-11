/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos496.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos496. -/
import Mathlib

namespace Thesis.Erdos496

/-!
# Erdős problem 496

*Source:* https://www.erdosproblems.com/496

Stated on the Thesis board for state unit 2445 and accepted after review.
-/

namespace Erdos496

/-- For every irrational real number $\alpha > 0$ and every $\varepsilon > 0$ there exist positive integers $x, y, z$ such that $\left|x^2 + y^2 - \alpha z^2\right| < \varepsilon$. -/
theorem erdos_496 :
    ∀ α : ℝ, Irrational α → 0 < α →
      ∀ ε : ℝ, 0 < ε →
        ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧
          |((x : ℝ) ^ 2 + (y : ℝ) ^ 2 - α * (z : ℝ) ^ 2)| < ε := by
  sorry

end Erdos496

end Thesis.Erdos496
