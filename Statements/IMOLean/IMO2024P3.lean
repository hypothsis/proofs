/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2024P3.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2024P3; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2024P3

open scoped Finset

namespace IMO2024P3

def EventuallyPeriodic (b : ℕ → ℕ) : Prop := ∃ p M, 0 < p ∧ ∀ m, M ≤ m → b (m + p) = b m

theorem result {a : ℕ → ℕ} {N : ℕ} (h0 : ∀ i, 0 < a i)
    (ha : ∀ n, N < n → a n = #{i ∈ (Finset.range n) | a i = a (n - 1)}) :
    EventuallyPeriodic (fun i ↦ a (2 * i)) ∨ EventuallyPeriodic (fun i ↦ a (2 * i + 1)) := by
  sorry

end IMO2024P3

end IMOLean.IMO2024P3
