/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/81.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M81. -/
import Mathlib

namespace FATE.M81

/--
Prove, for all $i$, that $\alpha \in S_{n}$ moves $i$ if and only if $\alpha^{-1}$ moves $i$.
-/
theorem Equiv.Perm.fix_iff_inv_fix {u : Type*} (α : Equiv.Perm u) (i : u) :
    α i ≠ i ↔ α⁻¹ i ≠ i := by
  sorry

end FATE.M81
