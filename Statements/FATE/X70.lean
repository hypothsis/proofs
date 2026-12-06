/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/70.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X70. -/
import Mathlib

namespace FATE.X70

namespace Problem70

/--
All rings considered are noetherian.
Show that if \( R \) is an integral domain contained in the local ring \( (S, Q) \),
then there is a minimal prime of \( S \) contracting to \( 0 \) in \( R \).
-/
theorem exists_minimalPrime_map_zero (R S : Type) [CommRing R] [IsDomain R] [IsNoetherianRing R]
    [CommRing S] [IsNoetherianRing S] [IsLocalRing S] [Algebra R S] [NoZeroSMulDivisors R S] :
    ∃ (p : minimalPrimes S), Ideal.comap (algebraMap R S) p.1 = ⊥ := by
  sorry

end Problem70

end FATE.X70
