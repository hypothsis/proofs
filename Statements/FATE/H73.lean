/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/73.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H73. -/
import Mathlib

namespace FATE.H73

/--
If $R$ is a valuation ring, then an $R$-module $A$ is flat if it is torsion-free.
-/
theorem flat_of_noZeroSMulDivisor {R A : Type} [CommRing R] [IsDomain R] [ValuationRing R] [AddCommGroup A]
    [Module R A] [NoZeroSMulDivisors R A] : Module.Flat R A := by
  sorry

end FATE.H73
