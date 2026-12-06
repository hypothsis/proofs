/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/33.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M33. -/
import Mathlib

namespace FATE.M33

/--
Prove that in a Boolean ring, every prime ideal is a maximal ideal.
-/
theorem BooleanRing.isMaximal_of_isPrime {R : Type*} [BooleanRing R] {I : Ideal R}
    (hi : I.IsPrime) : I.IsMaximal := by
  sorry

end FATE.M33
