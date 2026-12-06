/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/92.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M92. -/
import Mathlib

namespace FATE.M92

open Polynomial

/--
Let $R$ be a commutative ring, and let $p(x), f(x)$, and $g(x)$ be polynomials in $R[x]$.
Prove that if $p(x)$ divides both $f(x)$ and $g(x)$ in $R[x]$,
then for any polynomials $u(x)$ and $v(x)$ in $R[x]$, $p(x)$ divides $f(x) u(x)+g(x) v(x)$.
-/
theorem combination_dvd {R : Type*} [CommRing R] (p f g : R[X]) (pdvd : p ∣ f ∧ p ∣ g) :
    ∀ u v : R[X], p ∣ f * u + g * v := by
  sorry

end FATE.M92
