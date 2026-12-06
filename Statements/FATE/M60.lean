/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/60.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M60. -/
import Mathlib

namespace FATE.M60

open scoped Pointwise

open MulOpposite

/--
Let $H$ be a subgroup of a group $G$ such that $g^{-1} h g \in H$ for all $g \in G$ and all
$h \in H$. Show that every left coset $g H$ is the same as the right coset $\mathrm{Hg}$.
-/
theorem leftCoset_eq_rightCoset_of_cong_mem {G : Type*} [Group G] (H : Subgroup G)
    (h : ∀ (h : H), ∀ (g : G), g * h * g⁻¹ ∈ H) :
    ∀ (g : G),  g • (H : Set G) = op g • (H : Set G) := by
  sorry

end FATE.M60
