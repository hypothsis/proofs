/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/izho_2019_p1.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Izho2019P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Izho2019P1

open Nat

theorem izho_2019_p1 : ((@Finset.univ 100!.Partition).filter
    (fun p => ∀ i ∈ p.parts, ∃ k ∈ Finset.Icc 1 99, i = Nat.factorial k)).card ≥ 100! := by sorry

end CombiBench.Izho2019P1
