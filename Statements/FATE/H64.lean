/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/64.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H64. -/
import Mathlib

namespace FATE.H64

open Polynomial
/--
Let $K$ be a finite extension of a field $F$, and let $f(x) \in K[x]$. Prove that there exists a
nonzero polynomial $g(x) \in K[x]$ such that $f(x)g(x) \in F[x]$.
-/
theorem exists_mul_eq_map_algebraMap {F K : Type} [Field F] [Field K] [Algebra F K] [FiniteDimensional F K]
    (f : K[X]) : ∃ g ≠ 0, ∃ h : F[X], f * g = h.map (algebraMap F K) := by
  sorry

end FATE.H64
