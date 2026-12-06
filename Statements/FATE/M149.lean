/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/149.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M149. -/
import Mathlib

namespace FATE.M149

/--
If $H$ is a subgroup of $G$ and if $x \in H$, prove that $$C_{H}(x)=H \cap C_{G}(x).$$
-/
theorem Subgroup.centralizer_eq_self_inf_centralizer
    {G : Type*} [Group G] (H : Subgroup G) (x : H) :
    Subgroup.map H.subtype (Subgroup.centralizer {x}) = H ⊓ Subgroup.centralizer {x.1} := by
  sorry

end FATE.M149
