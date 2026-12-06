/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/414286/ASquareAnnulusPlanks.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.SquareAnnulusPlanks: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2

namespace MathDB.SquareAnnulusPlanks

/-
Copyright 2026 The mathdb-lean Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/


namespace Problem

/-- The closed strip between two levels of a linear functional with unit normal. -/
def plank (u : EuclideanSpace ℝ (Fin 2)) (a b : ℝ) :
    Set (EuclideanSpace ℝ (Fin 2)) :=
  {x | a ≤ inner ℝ u x ∧ inner ℝ u x ≤ b}

/-- The unit square with the concentric closed half-side square removed. -/
def squareAnnulus : Set (EuclideanSpace ℝ (Fin 2)) :=
  {x | ∀ j, x j ∈ Set.Icc 0 1} \ {x | ∀ j, x j ∈ Set.Icc (1 / 4 : ℝ) (3 / 4)}

/-- Every finite plank cover has total Euclidean width at least one. -/
theorem square_annulus_planks :
  ∀ N : ℕ, ∀ u : Fin N → EuclideanSpace ℝ (Fin 2), ∀ a b : Fin N → ℝ,
    (∀ i, ‖u i‖ = 1) → (∀ i, a i < b i) →
      squareAnnulus ⊆ (⋃ i, plank (u i) (a i) (b i)) →
        1 ≤ ∑ i, (b i - a i) := by
  sorry
end Problem

end MathDB.SquareAnnulusPlanks
