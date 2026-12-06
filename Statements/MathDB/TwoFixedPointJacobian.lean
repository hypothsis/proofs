/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/380823/ATwoFixedPointJacobian.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.TwoFixedPointJacobian: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic

namespace MathDB.TwoFixedPointJacobian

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

/-- The real Jacobian in the standard basis, with entries included in the complex numbers. -/
noncomputable def complexJacobian {n : ℕ}
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) : Matrix (Fin n) (Fin n) ℂ :=
  fun i j => ((fderiv ℝ f x (WithLp.toLp 2 (Pi.single j (1 : ℝ)))) i : ℂ)

/-- A pair of distinct fixed points forces a nonzero eigenvalue somewhere. -/
theorem two_fixed_point_jacobian :
  ∀ n : ℕ, 0 < n →
    ∀ f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
      ContDiff ℝ 1 f →
      (∃ a b, a ≠ b ∧ f a = a ∧ f b = b) →
        ∃ x : EuclideanSpace ℝ (Fin n), ∃ z : ℂ,
          z ≠ 0 ∧ (complexJacobian f x).charpoly.eval z = 0 := by
  sorry
end Problem

end MathDB.TwoFixedPointJacobian
