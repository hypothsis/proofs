/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/138.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M138. -/
import Mathlib

namespace FATE.M138

/--
Prove that a finite $p$-group $G$ is simple if and only if $|G|=p$.
-/
theorem IsPGroup.isSimpleGroup_iff_card_eq_prime {G : Type*} [Group G] [Fintype G] {p : ℕ}
    [Fact (Nat.Prime p)] (h : IsPGroup p G) : IsSimpleGroup G ↔ Fintype.card G = p := by
  sorry

end FATE.M138
