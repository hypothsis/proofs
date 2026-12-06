/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/56.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M56. -/
import Mathlib

namespace FATE.M56

/--
Show that $\mathbb{Z}_{p}$ has no proper nontrivial subgroups if $p$ is a prime number.
-/
theorem ZMod.subgroup_eq_bot_or_top_of_prime {G : Type} [Group G] [Fintype G] (H : Subgroup G)
    (p : ℕ) [Fact p.Prime] (hGp : Fintype.card G = p) : H = ⊥ ∨ H = ⊤ := by
  sorry

end FATE.M56
