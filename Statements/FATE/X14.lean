/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/14.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X14. -/
import Mathlib

namespace FATE.X14

namespace Problem14

/--
Show that if $R$ is a unique factorization domain such that the quotient field of $R$ is isomorphic
to $\mathbb{R}$, then R is isomorphic to $\mathbb{R}$.
-/
theorem isomorphic_real_of_fractionRing_isomorphic_real_of_UFD (R : Type) [CommRing R] [IsDomain R]
    [UniqueFactorizationMonoid R] (h : Nonempty ((FractionRing R) ≃+* ℝ)) :
    Nonempty (R ≃+* ℝ) := by
  sorry

end Problem14

end FATE.X14
