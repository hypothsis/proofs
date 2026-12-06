/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/apmo_1991_p2.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Apmo1991P2; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Apmo1991P2

noncomputable def red_points {k} (points : Fin k → ℝ × ℝ) : Finset (ℝ × ℝ) :=
  (((Finset.univ (α := Fin k × Fin k)) \ (Finset.univ).image (fun i => (i, i))).image
    (fun x => midpoint ℝ (points x.1) (points x.2)))

theorem apmo_1991_p2 (points : Fin 997 → ℝ × ℝ) (hpoints : Function.Injective points) :
    (red_points points).card ≥ 1991 := by sorry

end CombiBench.Apmo1991P2
