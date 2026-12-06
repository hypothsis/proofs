/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/38.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M38. -/
import Mathlib

namespace FATE.M38

open Pointwise

/--
Let $H \leq G$ and let $g \in G$. Prove that if the right coset $H g$ equals some left coset of
$H$ in $G$ then it equals the left coset $g H$ and $g$ must be in $N_{G}(H)$.
-/
theorem coset_eq_and_mem_normalizer {G : Type*} [Group G] (H : Subgroup G) {g : G}
    (h : ∃ g' : G, MulOpposite.op g • H = g' • H.carrier) :
    MulOpposite.op g • H = g • H.carrier ∧ g ∈ Subgroup.normalizer H := by
  sorry

end FATE.M38
