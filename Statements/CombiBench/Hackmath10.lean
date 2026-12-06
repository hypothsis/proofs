/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_10.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath10; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath10

abbrev hackmath_10_solution : ℕ :=
  756

theorem hackmath_10 (sols : Finset (Fin 3 → (ℕ × ℕ)))
    (h_sols : ∀ f, f ∈ sols ↔ (∑ i, (f i).1 = 7 ∧ ∑ i, (f i).2 = 5)) :
    sols.card = hackmath_10_solution := by sorry

end CombiBench.Hackmath10
