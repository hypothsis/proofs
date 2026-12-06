/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2026P6.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2026P6; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2026P6

namespace IMO2026P6

theorem result {a : ℕ → ℕ} (one_lt : ∀ i, 1 < a i)
    (one_lt_gcd : ∀ n, IsLeast {m | a n < m ∧ ∀ i ≤ n, 1 < Nat.gcd m (a i)} (a (n + 1))) :
    ∃ (T L : ℕ), 0 < T ∧ 0 < L ∧ ∀ n, a (n + T) = a n + L := by
  sorry

end IMO2026P6

end IMOLean.IMO2026P6
