/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/315779/AJacobianConjectureTwoVariables_prove.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.JacobianConjectureTwoVariables: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.JacobianConjectureTwoVariables

/-
Copyright 2025 The Formal Conjectures Authors.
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


open MvPolynomial RegularFunction

namespace Problem

/-- The Jacobian conjecture for the ring `k` and the variable index type `σ`: every regular
function `kᵠ → kᵠ` whose Jacobian determinant is a unit has a regular inverse on both sides. -/
def JacobianConjectureProp (k σ : Type) [CommRing k] [Fintype σ] [DecidableEq σ] : Prop :=
  ∀ (F : RegularFunction k σ σ), IsUnit F.Jacobian.det →
    ∃ (G : RegularFunction k σ σ), G.comp F = RegularFunction.id k σ ∧
    F.comp G = RegularFunction.id k σ

/-- The Jacobian conjecture holds in two variables over every field of characteristic zero. -/
theorem jacobian_conjecture_two_variables :
  ∀ (k : Type) [Field k] [CharZero k], JacobianConjectureProp k (Fin 2) := by
  sorry
end Problem

end MathDB.JacobianConjectureTwoVariables
