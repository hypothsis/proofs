/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/24.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M24. -/
import Mathlib

namespace FATE.M24

/--
Let $R$ be an integral domain. An element $p \in R$ is a prime element if and only if the principal
ideal $\langle p \rangle$ is a nonzero prime ideal of $R$.
-/
theorem isPrime_singleton {R : Type*} [CommRing R] [IsDomain R] {p : R} (hp : p ≠ 0) :
    Ideal.IsPrime (Ideal.span {p}) ↔ Prime p:= by
  sorry

end FATE.M24
