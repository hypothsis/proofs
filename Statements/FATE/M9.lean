/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/9.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M9. -/
import Mathlib

namespace FATE.M9

/--
Set $f:G\to H$ is a homomorphism between two groups.
If $f(a)$ is not of finite order, then $a$ is also not of finite order.
-/
theorem orderOf_eq_zero_of_monoidHom {G H : Type*} [Group G] [Group H] {f : G →* H} {a : G}
    (h : orderOf (f a) = 0) : orderOf a = 0 := by
  sorry

end FATE.M9
