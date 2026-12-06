/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/23.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M23. -/
import Mathlib

namespace FATE.M23

/--
Let $R$ be a finite commutative ring with identity. Then every prime ideal $I$ of $R$ is maximal.
-/
theorem isMaximal_of_isPrime_of_fintype {R : Type*} [CommRing R] [Fintype R]
    (I : Ideal R) (hI : I.IsPrime) : I.IsMaximal := by
  sorry

end FATE.M23
