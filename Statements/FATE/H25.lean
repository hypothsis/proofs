/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/25.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H25. -/
import Mathlib

namespace FATE.H25

open Polynomial
/--
Let $R=\mathbb{Z}+x\mathbb{Q}[x]\subset \mathbb{Q}[x]$be the set of polynomials in x with rational
coefficients whose constant term is an integer. Prove that $R$ is not a U.F.D.
-/
theorem not_uniqueFactorizationMonoid_adjoin_int : ¬ UniqueFactorizationMonoid
    (Algebra.adjoin ℤ ({f | ∃ h : ℚ[X], f = X * h} : Set ℚ[X])) := by
  sorry

end FATE.H25
