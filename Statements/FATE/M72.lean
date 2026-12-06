/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/72.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M72. -/
import Mathlib

namespace FATE.M72

/--
Prove that if $G$ is a finite cyclic group with more than two elements,
then $G$ has more than one element whose order equals to $|G|$.
-/
theorem exists_elements_with_max_order {G : Type*} [Group G] [IsCyclic G] [Fintype G]
    (hG_card : Fintype.card G > 2) :
    ∃ a b : G, a ≠ b ∧ orderOf a = Fintype.card G ∧ orderOf b = Fintype.card G := by
  sorry

end FATE.M72
