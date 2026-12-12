/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/354639/AFiniteFieldRadialExceptions.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.FiniteFieldRadialExceptions: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Module.Pi
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card

namespace MathDB.FiniteFieldRadialExceptions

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

/-- Distinct full lines through `y` and a point of `E` different from `y`. -/
noncomputable def radialLines {F : Type} [Field F] {d : ℕ}
    (E : Finset (Fin d → F)) (y : Fin d → F) :
    Finset (AffineSubspace F (Fin d → F)) := by
  classical
  exact (E.erase y).image (fun x => line[F, y, x])

/-- Centers for which the number of projected lines is strictly below one tenth of `|E|`. -/
noncomputable def exceptionalCenters {F : Type} [Field F] [Fintype F] {d : ℕ}
    (E : Finset (Fin d → F)) : Finset (Fin d → F) := by
  classical
  exact Finset.univ.filter (fun y => 10 * (radialLines E y).card < E.card)

/-- Conjecture 1.6, with the field order supplied by its cardinality. -/
theorem finite_field_radial_exceptions :
  ∀ (F : Type) [Field F] [Fintype F], ∀ d k : ℕ, 1 ≤ k → k < d →
    ∀ E : Finset (Fin d → F),
      Fintype.card F ^ (k - 1) < E.card → E.card ≤ Fintype.card F ^ k →
        (exceptionalCenters E).card ≤ 10 * Fintype.card F ^ k := by
  sorry
end Problem

end MathDB.FiniteFieldRadialExceptions
