/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/45.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M45. -/
import Mathlib

namespace FATE.M45

/--
Let $A \subseteq B$ where $A$ and $B$ are integral domains. Prove: $A$ has characteristic
$\mathrm{p}$ iff $B$ has characteristic $\mathrm{p}$.
-/
theorem ringChar_eq_prime_iff [CommRing B] [IsDomain B] (A : Subring B) : (ringChar B = p) ↔ (ringChar A = p) := by
  sorry

end FATE.M45
