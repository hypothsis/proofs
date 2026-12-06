/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/366243/AFullMeasureStrongMeagerness.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.FullMeasureStrongMeagerness: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Topology.Perfect

namespace MathDB.FullMeasureStrongMeagerness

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

/-- Universality for all sets whose complement has Lebesgue measure zero. -/
def FullMeasureUniversal (X : Set ℝ) : Prop :=
  ∀ E : Set ℝ, volume Eᶜ = 0 →
    ∃ a b : ℝ, a ≠ 0 ∧ (fun x => a * x + b) '' X ⊆ E

/-- No sum with a Lebesgue-null set covers the real line. -/
def StronglyMeager (X : Set ℝ) : Prop :=
  ∀ M : Set ℝ, volume M = 0 → Set.image2 (· + ·) X M ≠ Set.univ

/-- Both parts of Conjecture 4.3. -/
theorem full_measure_strong_meagerness :
  (∀ X : Set ℝ, FullMeasureUniversal X ↔ StronglyMeager X) ∧
    (∀ P : Set ℝ, P.Nonempty → Perfect P → ¬ FullMeasureUniversal P) := by
  sorry
end Problem

end MathDB.FullMeasureStrongMeagerness
