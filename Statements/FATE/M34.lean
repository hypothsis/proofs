/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/34.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M34. -/
import Mathlib

namespace FATE.M34

/--
Prove that $C_{G}(A)=\left\{g \in G \mid g^{-1} a g=a\right.$ for all $\left.a \in A\right\}$.
-/
theorem Subgroup.centralizer_eq {G : Type*} {A : Set G} [Group G] :
    Subgroup.centralizer A = {g : G | ∀ a ∈ A, g⁻¹ * a * g = a} := by
  sorry

end FATE.M34
