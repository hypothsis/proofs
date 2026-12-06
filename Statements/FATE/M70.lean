/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/70.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M70. -/
import Mathlib

namespace FATE.M70

open Classical

/--
Let $R$ be a finite ring, and consider its additive group and its group of units.
Show that these two groups cannot be isomorphic.
-/
theorem not_mulEquiv_units {R : Type} [Fintype R] [Ring R] (h1 : Nontrivial R) :
    (Multiplicative R ≃* Rˣ) → False := by
  sorry

end FATE.M70
