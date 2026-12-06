/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/76.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M76. -/
import Mathlib

namespace FATE.M76

open Pointwise

/--
If $H$ is a subgroup of $G$ and two cosets of $H$ share an element, then these two cosets are equal.
-/
theorem cosets_eq_of_inter_ne_empty {G : Type*} [Group G] (H : Subgroup G) (a b : G) :
    (a • (H : Set G)) ∩ (b • (H : Set G)) ≠ ∅ →
    QuotientGroup.mk (s := H) a = QuotientGroup.mk (s := H) b  := by
  sorry

end FATE.M76
