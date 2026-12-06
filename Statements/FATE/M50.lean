/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/50.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M50. -/
import Mathlib

namespace FATE.M50

/--
Let $G$ be a group with a finite number of elements. Show that for any $a \in G$,
there exists an $n \in \mathbb{Z}^{+}$such that $a^{n}=e$.
-/
theorem exist_pow_eq_one {G : Type*} [Group G] [Fintype G] :
    ∀ a : G, ∃ n : ℕ, n ≠ 0 ∧ a ^ n = 1 := by
  sorry

end FATE.M50
