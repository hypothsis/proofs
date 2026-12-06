/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2001_p3.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2001P3; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2001P3

def solved_by_at_least_three {n : ℕ} (problem : ℕ) (solved_problems: Fin n → Finset ℕ) : Prop :=
  ∃ a b c, a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ problem ∈ solved_problems a ∩ solved_problems b ∩ solved_problems c

theorem imo_2001_p3 (solved_problems_girls: Fin 21 → Finset ℕ)
    (solved_problems_boys: Fin 21 → Finset ℕ)
    (h_max_6_girls: ∀ girl: Fin 21, (solved_problems_girls girl).card ≤ 6)
    (h_max_6_boys: ∀ boy: Fin 21, (solved_problems_boys boy).card ≤ 6)
    (h_pairs: ∀ boy girl: Fin 21, solved_problems_boys boy ∩ solved_problems_girls girl ≠ ∅):
    ∃ problem: ℕ, solved_by_at_least_three problem solved_problems_girls ∧
    solved_by_at_least_three problem solved_problems_boys := by sorry

end CombiBench.Imo2001P3
