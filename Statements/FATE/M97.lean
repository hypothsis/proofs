/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/97.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M97. -/
import Mathlib

namespace FATE.M97

/--
Let $G$ be a group such that all subgroups of $G$ are normal in $G$. If $a, b \in G$,
prove that $b a=a^{j} b$ for some $j$.
-/
theorem mul_eq_pow_mul_of_normal (G : Type*) [Group G] (h : ∀ N : Subgroup G, N.Normal) :
    ∀ a b : G, ∃ j : ℤ, b * a = a ^ j * b := by
  sorry

end FATE.M97
