/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2000_p4.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2000P4; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2000P4

abbrev Cards := Finset.Icc 1 100

abbrev Boxes := Fin 3

-- The trick is that given the sum of any two cards, the magician can tell a box number
abbrev Trick := ℕ → Boxes

-- The trick works when:
def trick_works (f : Cards → Boxes) (t : Trick) : Prop :=
  ∀ c₁ c₂ : Cards,
  -- given the sum of two cards from box 0 and box 1 then the trick gives the result of box 2 **and**
  (f c₁ = 0 → f c₂ = 1 → t (c₁.1 + c₂.1) = 2) ∧
  -- given the sum of two cards from box 0 and box 2 then the trick gives the result of box 1 **and**
  (f c₁ = 0 → f c₂ = 2 → t (c₁.1 + c₂.1) = 1) ∧
  -- given the sum of two cards from box 1 and box 2 then the trick gives the result of box 0
  (f c₁ = 1 → f c₂ = 2 → t (c₁.1 + c₂.1) = 0)

abbrev imo_2000_p4_solution : ℕ :=
  12

theorem imo_2000_p4 (good_allocations : Finset (Cards → Boxes))
    (h : ∀ f, f ∈ good_allocations ↔ Function.Surjective f ∧ ∃ (t : Trick), trick_works f t) :
    good_allocations.card = imo_2000_p4_solution := by sorry

end CombiBench.Imo2000P4
