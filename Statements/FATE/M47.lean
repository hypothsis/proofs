/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/47.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M47. -/
import Mathlib

namespace FATE.M47

/--
Let $U$ and $V$ have the same dimension $n$. Prove that $h$ is injective iff $h$ is surjective.
-/
theorem LinearMap.injective_iff_surjective_of_finiteDimentional
    {K : Type} [Field K] {U V : Type} [AddCommGroup U] [Module K U] [AddCommGroup V]
    [Module K V] [FiniteDimensional K U] [FiniteDimensional K V]
    (h : Module.finrank K U = Module.finrank K V) (f : U →ₗ[K] V) :
    Function.Injective f ↔ Function.Surjective f := by
  sorry

end FATE.M47
