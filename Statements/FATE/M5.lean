/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/5.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M5. -/
import Mathlib

namespace FATE.M5

/--
Prove that a homomorphism $\phi: G \rightarrow G^{\prime}$ is an isomorphism
(There exists a two-sided inverse map $\phi^{-1}:G'\to G$)
if and only if it is injective and surjective.
-/
theorem has_inverse_iff_isomorphism {G G' : Type*} [Group G] [Group G'] (φ : G →* G') :
    (∃ φ₁ : G' → G, Function.LeftInverse φ₁ φ ∧ Function.RightInverse φ₁ φ) ↔
    (Function.Injective φ ∧ Function.Surjective φ) := by
  sorry

end FATE.M5
