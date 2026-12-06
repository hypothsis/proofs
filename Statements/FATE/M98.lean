/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/98.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M98. -/
import Mathlib

namespace FATE.M98

open Classical

/--
Prove that a group of order $p^{2}, p$ a prime, has a normal subgroup of order $p$.
-/
theorem exist_subgroup_normal_of_card_prime_pow_two {G : Type*} {p : ℕ} [Group G] [Fintype G]
    (pp : p.Prime) (ord : Fintype.card G = p ^ 2) :
    ∃ P : Subgroup G, (P.Normal) ∧ (Fintype.card P = p) := by
  sorry

end FATE.M98
