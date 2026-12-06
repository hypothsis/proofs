/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/145.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M145. -/
import Mathlib

namespace FATE.M145

/--
Prove that the order of any $p$-group is a power of $p$.
-/
theorem IsPGroup.card_eq_pow {p : ℕ} {G : Type*} [h₁ : Group G] [Fact (Nat.Prime p)]
    [h₂ : Fintype G] (h : IsPGroup p G) : ∃ n : ℕ, Fintype.card G = p ^ n := by
  sorry

end FATE.M145
