/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/izho_2014_p3.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Izho2014P3; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Izho2014P3

structure goodPairs (s : Fin 100 ↪ ℕ+) where
    (i j : Fin 100)
    (ratio : s i = 2 * s j ∨ s i = 3 * s j)
deriving Fintype

abbrev izho_2014_p3_solution : ℕ :=
  180

theorem izho_2014_p3 :
    IsGreatest (Set.range fun x => Fintype.card (goodPairs x)) izho_2014_p3_solution := by sorry

end CombiBench.Izho2014P3
