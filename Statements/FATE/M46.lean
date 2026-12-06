/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/46.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M46. -/
import Mathlib

namespace FATE.M46

open Polynomial

/--
Suppose $a(x)$ and $b(x)$ have degree $ < n$. If $a(c)=b(c)$ for $n$ values of $c$,
prove that $a(x)=b(x)$.
-/
theorem Polynomial.eq_of_roots_eq {R : Type*} [CommRing R] [IsDomain R] {n : ℕ} (a b : R[X])
    (ha : degree a < n) (hb : degree b < n) (hc : Multiset.card (roots (a - b)) = n) : a = b := by
  sorry

end FATE.M46
