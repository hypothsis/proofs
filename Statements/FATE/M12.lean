/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/12.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M12. -/
import Mathlib

namespace FATE.M12

/--
Let $R$ be a ring with unit. Then there is a unique homomorphism
$f:\mathbb Z\to R$ such that $1\mapsto 1_R$.
-/
theorem existUnique_ringHom_int {R : Type*} [Ring R] : ∃! f : ℤ →+* R, True := by
  sorry

end FATE.M12
