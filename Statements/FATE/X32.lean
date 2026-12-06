/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/32.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X32. -/
import Mathlib

namespace FATE.X32

namespace Problem32

open IsLocalRing

/--
Let \( A \) be a Noetherian local ring such that its completion \( \widehat{A} \) is a unique
factorization domain. Then \( A \) is a unique factorization domain.
-/
theorem UFD_of_adicCompletion_UFD (R : Type) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [IsDomain (AdicCompletion (maximalIdeal R) R)]
    [UniqueFactorizationMonoid (AdicCompletion (maximalIdeal R) R)] :
    ∃ (h : IsDomain R), UniqueFactorizationMonoid R := by
  sorry

end Problem32

end FATE.X32
