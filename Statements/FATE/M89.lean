/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/89.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M89. -/
import Mathlib

namespace FATE.M89

/--
Prove that $|\operatorname{Aut}(Z/pZ)|=p-1$.
-/
theorem ZMod.addAut_card_eq_prime_sub_one {p : ℕ} [Fact p.Prime] :
    Nat.card (AddAut (ZMod p)) = p - 1 := by
  sorry

end FATE.M89
