/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/73.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M73. -/
import Mathlib

namespace FATE.M73

/--
If $G$ is a finite group where every non-identity element is a generator of $G$,
show that the order of $G$ is prime or $1$.
-/
theorem card_prime_or_one_of_generator {G : Type*} [Group G] [Fintype G]
    (h : ∀ x : G, x ≠ 1 → Subgroup.zpowers x = ⊤) :
    (Fintype.card G).Prime ∨ Fintype.card G = 1 := by
  sorry

end FATE.M73
