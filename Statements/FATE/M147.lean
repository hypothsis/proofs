/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/147.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M147. -/
import Mathlib

namespace FATE.M147

/--
Suppose $|G|=p^2q$ where $p>q$ are primes. Let $P$ be a Sylow $p$-subgroup of $G$, then $P\lhd G$.
-/
theorem Sylow.normal_of_card_eq_p_pow_two_q {G : Type} [Group G] [Fintype G]
    {p q : ℕ} (pp : Nat.Prime p) (pq : Nat.Prime q)
    (h₁ : Fintype.card G = p ^ 2 * q) (h₂ : q < p) (P : Sylow p G): P.Normal := by
  sorry

end FATE.M147
