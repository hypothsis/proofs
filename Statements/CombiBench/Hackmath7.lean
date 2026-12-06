/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_7.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath7; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath7

abbrev hackmath_7_solution : ℕ :=
  462

theorem hackmath_7 (sols : Finset (Finpartition (@Finset.univ (Fin 10))))
    (h_sols : ∀ f, f ∈ sols ↔ (f.parts.card = 2) ∧ (∀ i, i ∈ f.parts → i.card ≥ 4)) :
    sols.card = hackmath_7_solution := by sorry

end CombiBench.Hackmath7
