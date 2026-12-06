/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/108.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M108. -/
import Mathlib

namespace FATE.M108

open Equiv Equiv.Perm

/--
Prove that if $\tau_{1}, \tau_{2}$, and $\tau_{3}$ are transpositions, then
$\tau_{1} \tau_{2} \tau_{3} \neq e$, the identity element of $S_{n}$.
-/
theorem IsSwap.mul_mul_mul_ne_one (n : ℕ)
    (τ₁ : Perm (Fin n)) (τ₂ : Perm (Fin n)) (τ₃ : Perm (Fin n))
    (h₁ : IsSwap τ₁) (h₂ : IsSwap τ₂) (h₃ : IsSwap τ₃) : τ₁ * τ₂ * τ₃ ≠ 1 := by
  sorry

end FATE.M108
