/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/96.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M96. -/
import Mathlib

namespace FATE.M96

/--
If $p$ is a prime, show that the only solutions of $x^{2} \equiv 1 \bmod p$ are $x \equiv$
$1 \bmod p$ or $x \equiv-1 \bmod p$.
-/
theorem pow_two_mod_prime_one {p : ℕ} [Fact p.Prime] (x : ℕ) :
    x ^ 2 ≡ 1 [MOD p] → x - 1 ≡ 0 [MOD p] ∨ x + 1 ≡ 0 [MOD p] := by
  sorry

end FATE.M96
