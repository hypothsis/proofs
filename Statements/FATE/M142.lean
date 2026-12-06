/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/142.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M142. -/
import Mathlib

namespace FATE.M142

/--
Let $f: R \rightarrow S$ be a ring homomorphism,with $R$ and $S$ commutative.
If $P$ is a prime ideal of $S$, show that the preimage $f^{-1}(P)$ is a prime ideal of $R$.
-/
theorem comap_isPrime_of_isPrime {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (P : Ideal S)
    (HP : Ideal.IsPrime P) : Ideal.IsPrime (Ideal.comap f P) := by
  sorry

end FATE.M142
