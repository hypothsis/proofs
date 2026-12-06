/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/18.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M18. -/
import Mathlib

namespace FATE.M18

/--
Let $R$ be a commutative ring with identity and $I_1$ and $I_2$ be two ideals of $R$.
Assume that $I$ is an ideal containing $I_1$ and $I_2$, prove that $I$ contains $I_1+I_2$.
-/
theorem Ideal.add_le_of_le {R : Type*} [CommRing R] (I : Ideal R) (J : Ideal R) (K : Ideal R)
    (h₁ : I ≤ K) (h₂ : J ≤ K) : I + J ≤ K := by
  sorry

end FATE.M18
