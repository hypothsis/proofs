/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/83.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H83. -/
import Mathlib

namespace FATE.H83

/--
Let $M$ be a finitely-generated module over a Dedekind domain. Prove that $M$ is flat if and
only if $M$ is torsion-free.
-/
theorem flat_iff_noZeroSMulDivisor {R M : Type} [CommRing R] [AddCommGroup M]
    [Module R M] [IsDedekindDomain R] [Module.Finite R M] :
    Module.Flat R M ↔ NoZeroSMulDivisors R M := by
  sorry

end FATE.H83
