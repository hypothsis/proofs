/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/29.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M29. -/
import Mathlib

namespace FATE.M29

/--
Let $A \leq G$ be a subgroup of $G$. Then $C_G(C_G(C_G(A))) = C_G(A)$.
-/
theorem Subgroup.centralizer_centralizer_centralizer {G : Type*} [Group G]
    (A A₁ A₂ A₃: Subgroup G) (h₁ : A₁= Subgroup.centralizer A)
    (h₂ : A₂ = Subgroup.centralizer A₁) (h₃ : A₃ = Subgroup.centralizer A₂) : A₁ = A₃ := by
  sorry

end FATE.M29
