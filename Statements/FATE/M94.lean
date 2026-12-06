/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/94.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M94. -/
import Mathlib

namespace FATE.M94

/--
Show that $a \in Z(G)$ if and only if $C(a)=G$.
-/
theorem mem_center_iff_centralizer_eq_top {G : Type*} [Group G] (a : G) :
    a ∈ Subgroup.center G ↔ Subgroup.centralizer {a} = ⊤ := by
  sorry

end FATE.M94
