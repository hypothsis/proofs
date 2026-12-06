/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/66.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M66. -/
import Mathlib

namespace FATE.M66

/--
Let $G$ be a group, and $a, b, c \in G$.
Prove that the equation $a x c=b$ has a unique solution in $G$.
-/
theorem existUnique_mul_eq {G : Type*} [Group G] (a b c : G) : ∃! x : G, a * x * b = c := by
  sorry

end FATE.M66
