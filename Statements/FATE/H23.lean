/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/23.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H23. -/
import Mathlib

namespace FATE.H23

/--
Prove that if $\#G = 1053$ then $G$ is not simple.
-/
theorem not_isSimpleGroup_of_card_eq_1053 (G : Type) [Group G]
    [Finite G] (h_card : Nat.card G = 1053) : ¬ IsSimpleGroup G := by
  sorry

end FATE.H23
