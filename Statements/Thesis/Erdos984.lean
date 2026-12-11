/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos984.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos984. -/
import Mathlib

namespace Thesis.Erdos984

/-!
# Erdős problem 984

*Source:* https://www.erdosproblems.com/984

Stated on the Thesis board for state unit 2535 and accepted after review.
-/

namespace Erdos984

/-- Erdős Problem 984 (a problem of Spencer). Does there exist a colouring `c : ℕ → {0, 1}` such
that for every real `ε > 0` there is a constant `C_ε > 0` with the following property: for all
positive integers `a, d, k`, if the arithmetic progression `{a, a + d, …, a + (k - 1)d}` is
monochromatic under `c`, then `k ≤ C_ε a^ε`? The constant depends on `ε` only, not on `a`, `d`, or
`k`. -/
theorem erdos_984 :
    ∃ c : ℕ → Fin 2, ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
      ∀ a d k : ℕ, 0 < a → 0 < d → 0 < k →
        (∀ i < k, c (a + i * d) = c a) → (k : ℝ) ≤ C * (a : ℝ) ^ ε := by
  sorry

end Erdos984

end Thesis.Erdos984
