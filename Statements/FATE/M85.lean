/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/85.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M85. -/
import Mathlib

namespace FATE.M85

open Classical

/--
If $H$ and $K$ are subgroups of a group $G$ and if $|H|$ and $|K|$ are relatively prime,
prove that $H \cap K=\{1\}$.
-/
theorem inf_eq_bot_of_card_coprime {G : Type*} [Group G] [Fintype G] (H : Subgroup G) (K : Subgroup G)
    (h : Nat.Coprime (Fintype.card H) (Fintype.card K)) : H ⊓ K = ⊥ := by
  sorry

end FATE.M85
