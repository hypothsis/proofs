/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/95.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M95. -/
import Mathlib

namespace FATE.M95

open MulOpposite Pointwise

/--
If $M$ is a subgroup of $G$ such that $x^{-1} M x \subset M$ for all $x \in G$,
prove that actually $x^{-1} M x=M$.
-/
theorem leftCoset_eq_self_of_subset {G : Type*} [Group G] (M:Subgroup G)
    (sub : ∀ (x : G), op x • (x⁻¹ • (M : Set G)) ⊆ (M : Set G)) :
    (∀ (x : G),(op x) • (x⁻¹ • (M : Set G)) = (M : Set G)):= by
  sorry

end FATE.M95
