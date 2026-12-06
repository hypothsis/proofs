/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/52.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M52. -/
import Mathlib

namespace FATE.M52

/--
Let $G$ be a group and suppose that $a * b * c=e$ for $a, b, c \in G$. Show that $b * c * a=e$ also.
-/
theorem mul_mul_eq_one {G : Type*} [Group G] (a b c : G) (h : a * b * c = 1) : b * c * a = 1 := by
  sorry

end FATE.M52
