/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/84.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M84. -/
import Mathlib

namespace FATE.M84

/--
Prove that every element in a dihedral group $D_{2 n}$ has a unique factorization of the
form $a^{i} b^{j}$, where $0 \leq i < a$ and $j=0$ or 1.
-/
theorem DihedralGroup.eq_r_or_sr (g : DihedralGroup n) :
    ∃ (t : ZMod n) , g = (DihedralGroup.r t) ∨ g = (DihedralGroup.sr t) := by
  sorry

end FATE.M84
