/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/20.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M20. -/
import Mathlib

namespace FATE.M20

/--
In a field $F$, as a ring, it has only ideals $(0)=\{0\},(1)=F$.
-/
theorem Field.ideal_eq_bot_or_top {F : Type*} [Field F] (I : Ideal F) : I = 0 ∨ I = ⊤ := by
  sorry

end FATE.M20
