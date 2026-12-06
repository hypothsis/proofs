/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/53.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M53. -/
import Mathlib

namespace FATE.M53

/--
Prove that for any integer $n \geq 3, S_{n}$ has a subgroup isomorphic with $D_{n}$.
-/
theorem DihedralGroup.mulEquiv_equiv_perm_subgroup(n : ℕ) (h : n ≥ 3) :
    ∃ (D : Subgroup (Equiv.Perm (Fin n))), Nonempty (DihedralGroup n ≃* D) := by
  sorry

end FATE.M53
