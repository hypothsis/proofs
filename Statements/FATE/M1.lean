/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/1.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M1. -/
import Mathlib

namespace FATE.M1

/--
Inductively define $G^n=G\times G\times\cdots \times G$, the product of $n$ same groups $G$.
If $G$ is a finite group, prove that this group has order $|G|^n$.
-/
theorem prod_card_eq_card_pow {G : Type*} [Fintype G] [Group G] (n : ℕ) :
    Fintype.card (Π _ : Fin n, G) = (Fintype.card G) ^ n := by
  sorry

end FATE.M1
