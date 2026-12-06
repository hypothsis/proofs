/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/144.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M144. -/
import Mathlib

namespace FATE.M144

open Classical

/--
Let $G$ be a finite group, and let $H$ and $K$ be subgroups of $G$. Prove the following:
Suppose $H$ and $K$ are not equal, and both have order the same prime number $p$.
Then $H \cap K=\{e\}$.
-/
theorem inf_eq_bot_of_card_prime {G : Type} [Group G] [Fintype G] (p : ℕ) (H K : Subgroup G) [Fact p.Prime]
    (hH : Fintype.card H = p) (hK : Fintype.card K = p) (h : H ≠ K) :
    H ⊓ K = (⊥ : Subgroup G) := by
  sorry

end FATE.M144
