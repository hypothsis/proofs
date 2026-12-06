/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2023P4.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2023P4; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2023P4

namespace IMO2023P4

noncomputable def a (x : Fin 2023 → ℝ) (n : Fin 2023) : ℝ := √((∏ i ≤ n, x i) * ∏ i ≤ n, 1 / (x i))

theorem result {x : Fin 2023 → ℝ} (hx0 : ∀ i, 0 < x i) (hxi : Function.Injective x)
    (ha : ∀ n, a x n ∈ Set.range ((↑·) : ℤ → ℝ)) : 3034 ≤ a x ⟨2022, by decide⟩ := by
  sorry

end IMO2023P4

end IMOLean.IMO2023P4
