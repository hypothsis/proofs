/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/101.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M101. -/
import Mathlib

namespace FATE.M101

/--
Let $A$ be a normal subgroup of a group $G$, and suppose that $b \in G$ is an element of
prime order $p$, and that $b \notin A$. Show that $A \cap(b)=(e)$.
-/
theorem inf_zpowers_eq_bot_of_orderOr_prime {G : Type*} [Group G] (A : Subgroup G) [A.Normal]
    (b : G) (hb : (orderOf b).Prime) (h4 : b ∉ A) : A ⊓ (Subgroup.zpowers b) = ⊥ := by
  sorry

end FATE.M101
