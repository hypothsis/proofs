/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/74.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H74. -/
import Mathlib

namespace FATE.H74

/--
If $R$ is a valuation ring, then an $R$-module $A$ is torsion-free if it is flat.
-/
theorem noZeroSMulDivisors_of_flat {R A : Type} [CommRing R] [IsDomain R] [ValuationRing R] [AddCommGroup A]
    [Module R A] [Module.Flat R A] : NoZeroSMulDivisors R A := by
  sorry

end FATE.H74
