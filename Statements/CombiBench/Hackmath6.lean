/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/hackmath_6.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Hackmath6; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Hackmath6

noncomputable abbrev hackmath_6_1_solution : ENNReal :=
  3 / 4

noncomputable abbrev hackmath_6_2_solution : ENNReal :=
  3 / 4

noncomputable abbrev hackmath_6_3_solution : ENNReal :=
  1 / 2

theorem hackmath_6 : PMF.binomial (1/2 : NNReal) (by norm_num) 2 1 +
    PMF.binomial (1/2 : NNReal) (by norm_num) 2 2 = hackmath_6_1_solution ∧
    PMF.binomial (1/2 : NNReal) (by norm_num) 2 0 +
    PMF.binomial (1/2 : NNReal) (by norm_num) 2 1 = hackmath_6_2_solution ∧
    PMF.binomial (1/2 : NNReal) (by norm_num) 2 1 = hackmath_6_3_solution := by sorry

end CombiBench.Hackmath6
