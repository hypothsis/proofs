/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_3.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath3; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath3

abbrev hackmath_3_solution : ℕ :=
  24

theorem hackmath_3 (sol : Finset ℕ)
    (h_sol : ∀ s, s ∈ sol ↔ 1000 ≤ s ∧ s ≤ 9999 ∧ (Nat.digits 10 s).toFinset = {3, 5, 8, 9}) :
    sol.card = hackmath_3_solution := by sorry

end CombiBench.Hackmath3
