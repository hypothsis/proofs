/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/129.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M129. -/
import Mathlib

namespace FATE.M129

/--
Prove that if $H$ is a subgroup of $G$ then $\langle H\rangle=H$.
-/
theorem Subgroup.closure_eq_self {G : Type*} [Group G] (H : Subgroup G) :
    Subgroup.closure H.carrier = H := by
  sorry

end FATE.M129
