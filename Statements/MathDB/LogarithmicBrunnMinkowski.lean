/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/373243/ALogarithmicBrunnMinkowski.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.LogarithmicBrunnMinkowski: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.Convex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal

namespace MathDB.LogarithmicBrunnMinkowski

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

/-- Support value in direction `u`; finite for a nonempty compact body. -/
noncomputable def supportValue {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n)))
    (u : EuclideanSpace ℝ (Fin n)) : ℝ :=
  sSup ((fun x => inner ℝ u x) '' K)

/-- The Wulff body of the geometric mean of the two support functions. -/
def logCombination {n : ℕ} (K L : Set (EuclideanSpace ℝ (Fin n))) (t : ℝ) :
    Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ u : EuclideanSpace ℝ (Fin n), ‖u‖ = 1 →
    inner ℝ u x ≤ (supportValue K u) ^ t * (supportValue L u) ^ (1 - t)}

/-- The global logarithmic Brunn-Minkowski inequality. -/
theorem logarithmic_brunn_minkowski :
  ∀ n : ℕ, 0 < n → ∀ K L : Set (EuclideanSpace ℝ (Fin n)),
    IsCompact K → Convex ℝ K → (0 : EuclideanSpace ℝ (Fin n)) ∈ interior K →
    (∀ x, x ∈ K ↔ -x ∈ K) →
    IsCompact L → Convex ℝ L → (0 : EuclideanSpace ℝ (Fin n)) ∈ interior L →
    (∀ x, x ∈ L ↔ -x ∈ L) → ∀ t ∈ Set.Icc (0 : ℝ) 1,
      (volume K) ^ t * (volume L) ^ (1 - t) ≤ volume (logCombination K L t) := by
  sorry
end Problem

end MathDB.LogarithmicBrunnMinkowski
