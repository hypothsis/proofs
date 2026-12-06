/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/36.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M36. -/
import Mathlib

namespace FATE.M36

/--
Assume $R$ is commutative. Prove that if $P$ is a prime ideal of $R$ and $P$ contains no zero
divisors then $R$ is an integral domain.
-/
theorem isDomain_of_ideal_isPrime_noZeroDivisors {R : Type*} [CommRing R]
    {P : Ideal R} [Nontrivial P] (_ : P.IsPrime)
    (hz : ∀ a : P, ∀ b : R, a * b = 0 → a = 0 ∨ b = 0) : IsDomain R := by
  sorry

end FATE.M36
