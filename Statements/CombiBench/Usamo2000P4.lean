/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/usamo_2000_p4.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Usamo2000P4; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Usamo2000P4

def valid_n : Set ℕ := { n : ℕ |
  ∀ s : Finset (Fin 1000 × Fin 1000),
    s.card = n →
      ∃ a ∈ s, ∃ b ∈ s, ∃ c ∈ s,
        a ≠ b ∧ b ≠ c ∧ a ≠ c ∧
        a.1 = b.1 ∧ a.2 = c.2}

abbrev usamo_2000_p4_solution : ℕ+ :=
  1999

theorem usamo_2000_p4 : IsLeast valid_n usamo_2000_p4_solution.1 := by sorry

end CombiBench.Usamo2000P4
