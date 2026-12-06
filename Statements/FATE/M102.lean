/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/102.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M102. -/
import Mathlib

namespace FATE.M102

open Classical

/--
If $|G|=p^{3}$ and $|Z(G)| \geq p^{2}$, prove that $G$ is abelian.
-/
theorem commutative_of_center_card_eq_prime_pow_three {G : Type*} {p : ℕ} [Group G] [Fintype G]
    (pp : p.Prime) (p3 : Fintype.card G = p ^ 3) (p2 : Fintype.card (Subgroup.center G) ≥ p ^ 2) :
    ∀ a b : G, a * b = b * a := by
  sorry

end FATE.M102
