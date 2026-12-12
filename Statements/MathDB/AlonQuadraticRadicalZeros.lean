/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/405181/AAlonQuadraticRadicalZeros.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.AlonQuadraticRadicalZeros: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace MathDB.AlonQuadraticRadicalZeros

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

/-- A real linear combination of square roots of polynomial values. -/
noncomputable def radicalSum {n : ℕ} (c : Fin n → ℝ)
    (P : Fin n → Polynomial ℝ) (x : ℝ) : ℝ :=
  ∑ i, c i * Real.sqrt ((P i).eval x)

/-- The number of distinct real zeros is at most twice the number of summands. -/
theorem alon_quadratic_radical_zeros :
  ∀ n : ℕ, 0 < n → ∀ c : Fin n → ℝ, ∀ P : Fin n → Polynomial ℝ,
    (∀ i, (P i).natDegree ≤ 2) → (∀ i x, 0 < (P i).eval x) →
      (∃ x : ℝ, radicalSum c P x ≠ 0) →
        {x : ℝ | radicalSum c P x = 0}.encard ≤ (2 * n : ℕ) := by
  sorry
end Problem

end MathDB.AlonQuadraticRadicalZeros
