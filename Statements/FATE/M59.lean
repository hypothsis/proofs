/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/59.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M59. -/
import Mathlib

namespace FATE.M59

/--
Prove that if a finite abelian group has order a power of a prime $p$,
then the order of every element in the group is a power of $p$.
-/
theorem orderOf_eq_pow_of_card_pow {G : Type*} [CommGroup G] [Fintype G] (hp : p.Prime)
    (order : Fintype.card G = p ^ n) :
    ∀ (g : G), ∃ k ≤ n, orderOf g = p ^ k := by
  sorry

end FATE.M59
