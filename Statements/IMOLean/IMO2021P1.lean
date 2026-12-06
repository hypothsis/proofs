/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2021P1.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2021P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2021P1

namespace IMO2021P1

theorem result {n : ℕ} (hn : 100 ≤ n) {S : Finset ℕ} (hS : S ⊆ Finset.Icc n (2 * n)) :
    (∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ IsSquare (a + b)) ∨
    (∃ a ∈ Finset.Icc n (2 * n) \ S, ∃ b ∈ Finset.Icc n (2 * n) \ S,
      a ≠ b ∧ IsSquare (a + b)) := by
  sorry

end IMO2021P1

end IMOLean.IMO2021P1
