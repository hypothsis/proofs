/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/406477/ACubeAnnulusPlanks.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.CubeAnnulusPlanks: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2

namespace MathDB.CubeAnnulusPlanks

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

/-- A closed Euclidean plank, with unit-normal and positive-width conditions in the target. -/
def plank {d : ℕ} (u : EuclideanSpace ℝ (Fin d)) (a b : ℝ) :
    Set (EuclideanSpace ℝ (Fin d)) :=
  {x | a ≤ inner ℝ u x ∧ inner ℝ u x ≤ b}

/-- The centered cube annulus of outer side one and inner side `δ`. -/
def cubeAnnulus (d : ℕ) (δ : ℝ) : Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∀ j, x j ∈ Set.Icc (-1 / 2 : ℝ) (1 / 2)} \
    {x | ∀ j, x j ∈ Set.Icc (-δ / 2) (δ / 2)}

/-- The threshold `δ ≤ 1 - 1/d` forces total covering width at least one. -/
theorem cube_annulus_planks :
  ∀ d : ℕ, 2 ≤ d → ∀ δ : ℝ, 0 < δ → δ < 1 → δ ≤ 1 - 1 / (d : ℝ) →
    ∀ N : ℕ, ∀ u : Fin N → EuclideanSpace ℝ (Fin d), ∀ a b : Fin N → ℝ,
      (∀ i, ‖u i‖ = 1) → (∀ i, a i < b i) →
        cubeAnnulus d δ ⊆ (⋃ i, plank (u i) (a i) (b i)) →
          1 ≤ ∑ i, (b i - a i) := by
  sorry
end Problem

end MathDB.CubeAnnulusPlanks
