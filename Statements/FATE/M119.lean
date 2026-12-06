/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/119.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M119. -/
import Mathlib

namespace FATE.M119

/--
Let $R_1$ be a commutative ring with identity $1$ and $R_2$ be an integral domain.
Let $f: R_1 \rightarrow R_2$ be a ring homomorphism, prove that $\operatorname{Ker}(f)$ is a
prime ideal in $R_1$.
-/
theorem ker_isPrime_of_isDomain {R R' F: Type*} [CommRing R] [CommRing R'] [IsDomain R']
    (f : R →+* R') : Ideal.IsPrime (RingHom.ker f) := by
  sorry

end FATE.M119
