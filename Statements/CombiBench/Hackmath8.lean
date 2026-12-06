/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_8.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath8; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath8

abbrev hackmath_8_solution : ℕ :=
  286

theorem hackmath_8 (sols : Finset ((Fin 13 → Fin 2) × (Fin 7 → Fin 2)))
    (h_sols : ∀ f, f ∈ sols ↔ (∀ i, f.2 i = 0) ∧ ∀ k, ((List.ofFn f.1).count k  + (List.ofFn f.2).count k = 10)) :
    sols.card = hackmath_8_solution := by sorry

end CombiBench.Hackmath8
