/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2021P6.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2021P6; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2021P6

open scoped Finset

namespace IMO2021P6

theorem result {m : ℕ} (hm : 2 ≤ m) (A : Finset ℤ) (B : Fin m → Finset ℤ) (hBA : ∀ i, B i ⊆ A)
    (hB : ∀ k, ∑ i ∈ B k, i = m ^ ((k : ℕ) + 1)) : (m : ℚ) / 2 ≤ #A := by
  sorry

end IMO2021P6

end IMOLean.IMO2021P6
