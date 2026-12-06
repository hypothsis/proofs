/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2020P2.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2020P2; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2020P2

namespace IMO2020P2

theorem result {a b c d : ℝ} (hd0 : 0 < d) (hdc : d ≤ c) (hcb : c ≤ b) (hba : b ≤ a)
    (h1 : a + b + c + d = 1) : (a + 2 * b + 3 * c + 4 * d) * a ^ a * b ^ b * c ^ c * d ^ d < 1 := by
  sorry

end IMO2020P2

end IMOLean.IMO2020P2
