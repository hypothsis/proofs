/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/139.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M139. -/
import Mathlib

namespace FATE.M139

/--
Prove that if $G$ is a group and has exactly one subgroup $H$ of order $n$,
then $H$ is a normal subgroup of $G$.
-/
theorem normal_of_card_eq_unique {G : Type*} [Group G] {H : Subgroup G}
    (hH : ∀ K : Subgroup G, (Nat.card K = Nat.card H) → (K = H)) : H.Normal := by
  sorry

end FATE.M139
