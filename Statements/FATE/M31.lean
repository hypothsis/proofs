/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/31.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M31. -/
import Mathlib

namespace FATE.M31

/--
Show that $G L_{n}(F)$ is non-abelian for any $n \geq 2$ and any $F$.
-/
theorem GL_not_commutative {F : Type*} [Field F] {n : ℕ} (h : n ≥ 2) :
    ∃ a b : (GL (Fin n) F) , a * b ≠ b * a := by
  sorry

end FATE.M31
