/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/2.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H2. -/
import Mathlib

namespace FATE.H2

/--
Prove that if $\#G = 56$ then $G$ is not simple.
-/
theorem not_isSimpleGroup_of_card_eq_56 {G : Type} [Group G] (hG : Nat.card G = 56) :
    ¬ IsSimpleGroup G := by
  sorry

end FATE.H2
