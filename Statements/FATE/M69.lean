/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/69.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M69. -/
import Mathlib

namespace FATE.M69

/--
A finite group cannot be isomorphic to a proper subgroup of itself.
-/
theorem not_mulEquiv_subgroup_of_finite {G : Type} [Fintype G][Group G] (H : Subgroup G)
    (h1 : H < ⊤) : Nonempty (G ≃* H) → False:= by
  sorry

end FATE.M69
