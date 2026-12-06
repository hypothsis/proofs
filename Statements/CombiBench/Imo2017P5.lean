/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2017_p5.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2017P5; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2017P5

open Equiv Finset

theorem imo_2017_p5 (N : ℕ) (h_N : N ≥ 2) (height : Perm (Fin (N * (N + 1)))) :
    ∃ kept : Fin (2 * N) ↪o Fin (N * (N + 1)),
    -- For any i, j, such that the ith kept player in the line has an even number kept players shorter than them
    ∀ i j, Even #{l | height (kept l) < height (kept i)} →
      -- and the jth kept player has one more kept player shorter than them
      #{l | height (kept l) < height (kept i)} + 1 = #{l | height (kept l) < height (kept j)} →
        -- There is no kept player between the ith and jth kept players
         (¬ ∃ k, (i < k ∧ k < j) ∨ (j < k ∧ k < i)) := by sorry

end CombiBench.Imo2017P5
