/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_2.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath2; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath2

abbrev hackmath_2_solution : ℕ :=
  336

theorem hackmath_2 (sols : Finset (Fin 8 → Fin 4))
    (h_sols : ∀ f, f ∈ sols ↔
      ((List.ofFn f).count 0 = 1) ∧ ((List.ofFn f).count 1 = 1) ∧ ((List.ofFn f).count 2 = 1)) :
    sols.card = hackmath_2_solution := by sorry

end CombiBench.Hackmath2
