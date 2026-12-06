/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/59.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H59. -/
import Mathlib

namespace FATE.H59

/--
Show that \( x^7 - 11 \) has no root in the splitting field of \(x^7 - 12\) over \(\mathbb{Q}\).
-/
theorem rootSet_isEmpty_in_splittingField :
    (.X ^ 7 - 11 : Polynomial ℚ).rootSet ((.X ^ 7 - 12 : Polynomial ℚ).SplittingField) = ⊥ := by
  sorry

end FATE.H59
