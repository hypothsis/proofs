/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/360607/AReciprocalQuadraticRiemannSums.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.ReciprocalQuadraticRiemannSums: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace MathDB.ReciprocalQuadraticRiemannSums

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

/-- The reciprocal quadratic whose uniform Riemann sums are being studied. -/
noncomputable def reciprocalQuadratic (b x : ℝ) : ℝ := 1 / (1 - b * x + x ^ 2)

/-- Left sum on `n+1` subintervals of `[0,1]`. -/
noncomputable def leftSum (b : ℝ) (n : ℕ) : ℝ :=
  (∑ k ∈ Finset.range (n + 1), reciprocalQuadratic b ((k : ℝ) / ((n : ℝ) + 1))) /
    ((n : ℝ) + 1)

/-- Right sum on `n+1` subintervals of `[0,1]`. -/
noncomputable def rightSum (b : ℝ) (n : ℕ) : ℝ :=
  (∑ k ∈ Finset.range (n + 1),
    reciprocalQuadratic b (((k : ℝ) + 1) / ((n : ℝ) + 1))) / ((n : ℝ) + 1)

/-- The critical parameter from the source. -/
noncomputable def beta : ℝ := (3 + Real.sqrt 13) / 4

/-- All parts of Conjecture 3.2, with their distinct parameter intervals. -/
theorem reciprocal_quadratic_riemann_sums :
  (∀ b ∈ Set.Ioo (1 / 2 : ℝ) 1, ¬ Monotone (leftSum b) ∧ ¬ Antitone (leftSum b)) ∧
  (∀ b ∈ Set.Ioc beta 2, Monotone (leftSum b)) ∧
  (∀ b ∈ Set.Ioo (1 : ℝ) (3 / 2), ¬ Monotone (rightSum b) ∧ ¬ Antitone (rightSum b)) ∧
  (∀ b ∈ Set.Ioo beta 2, Antitone (rightSum b)) := by
  sorry
end Problem

end MathDB.ReciprocalQuadraticRiemannSums
