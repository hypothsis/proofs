/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/148.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M148. -/
import Mathlib

namespace FATE.M148

/--
Let $R$ be a commutative ring and $a \in R$ a non-unit element.
Then there exists a maximal ideal $M$ of $R$ containing $a$.
-/
theorem mem_max_ideal_of_not_isUnit {R : Type*} [CommRing R] (a : R) {h₁ : ¬IsUnit a} :
    ∃ (I : Ideal R), a ∈ I ∧ Ideal.IsMaximal I := by
  sorry

end FATE.M148
