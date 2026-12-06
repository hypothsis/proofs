/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/140.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M140. -/
import Mathlib

namespace FATE.M140

open Pointwise

/--
In a group $G$, show that the intersection of a left coset of $H \leqq G$ and a left coset of
$K \leqq G$ is either empty or a left coset of $H \cap K$.
-/
theorem leftCoset_inter_eq_bot_or_eq_leftCoset {G : Type*} [Group G] (H K : Subgroup G) (a b : G) :
    (a • H.carrier) ∩ (b • K) = ⊥ ∨ ∃ c : G,  (a • H.carrier) ∩ (b • K) = c • (H ⊓ K) := by
  sorry

end FATE.M140
