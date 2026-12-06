/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/121.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M121. -/
import Mathlib

namespace FATE.M121

/--
Suppose $G$ is a group and $\alpha$ is an automorphism of G.
Prove that if for any $g \in G, g^{-1} \alpha(g) \in Z(G)$, then for any $a $ in $G^{\prime}$,
we have $\alpha(a)=a$.
-/
theorem fixedBy_commutator_of_conj_mem_center {G : Type*} [Group G] (α : G ≃* G)
    (h : ∀ g, g⁻¹ * α g ∈ Subgroup.center G) : ∀ a ∈ commutator G, α a = a := by
  sorry

end FATE.M121
