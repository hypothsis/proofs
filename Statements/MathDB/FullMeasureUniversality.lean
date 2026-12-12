/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/365068/AFullMeasureUniversality.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.FullMeasureUniversality: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

namespace MathDB.FullMeasureUniversality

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


open MeasureTheory

namespace Problem

/-- Every set with null complement contains a nondegenerate affine copy of `X`. -/
def FullMeasureUniversal (X : Set ℝ) : Prop :=
  ∀ E : Set ℝ, volume Eᶜ = 0 →
    ∃ a b : ℝ, a ≠ 0 ∧ (fun x => a * x + b) '' X ⊆ E

/-- There are no uncountable full-measure universal subsets of the real line. -/
theorem full_measure_universality :
  ∀ X : Set ℝ, FullMeasureUniversal X → X.Countable := by
  sorry
end Problem

end MathDB.FullMeasureUniversality
