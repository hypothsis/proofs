/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/389103/AAndersonExtendedStates.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.AndersonExtendedStates: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.AndersonExtendedStates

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
open scoped InnerProductSpace ENNReal

namespace Problem

/-- The lattice `ℤ^d`. -/
abbrev Lattice (d : ℕ) := Fin d → ℤ

/-- Square-summable complex functions on `ℤ^d`, a Hilbert space. -/
noncomputable abbrev L2 (d : ℕ) := lp (fun _ : Lattice d => ℂ) 2

/-- The standard basis vector `δ_x`. -/
noncomputable def delta {d : ℕ} (x : Lattice d) : L2 d := lp.single 2 x (1 : ℂ)

/-- `IsAndersonOperator d lam ω H`: `H` is the bounded operator on `ℓ²(ℤ^d)` whose matrix in the
standard basis is the adjacency matrix of the lattice -- the discrete Laplacian without its
diagonal term, which only shifts the spectrum -- plus `lam` times the diagonal potential `ω`:
`⟨δ_x, H δ_y⟩` is `1` when `x` and `y` differ by one in exactly one coordinate, `lam * ω x` when
`x = y`, and `0` otherwise. A bounded operator is determined by these matrix elements, and for a
bounded potential exactly one such operator exists. -/
def IsAndersonOperator (d : ℕ) (lam : ℝ) (ω : Lattice d → unitInterval)
    (H : L2 d →L[ℂ] L2 d) : Prop :=
  ∀ x y : Lattice d, ⟪delta x, H (delta y)⟫_ℂ =
    if (∑ i, |x i - y i|) = 1 then 1
    else if x = y then ((lam * (ω x : ℝ) : ℝ) : ℂ) else 0

/-- `IsSpectralMeasure H ψ μ`: `μ` is the spectral measure of the self-adjoint operator `H` at
the vector `ψ`, characterised by its moments: `μ` is a finite measure on `ℝ` with compact
support and `∫ tⁿ dμ = ⟨ψ, Hⁿ ψ⟩` for every `n`. Such a measure exists (the spectral theorem)
and is unique (a compactly supported finite measure is determined by its moments). -/
def IsSpectralMeasure {d : ℕ} (H : L2 d →L[ℂ] L2 d) (ψ : L2 d) (μ : Measure ℝ) : Prop :=
  IsFiniteMeasure μ ∧ (∃ R : ℝ, μ (Set.Icc (-R) R)ᶜ = 0) ∧
    ∀ n : ℕ, ∫ t, t ^ n ∂μ = (⟪ψ, (H ^ n) ψ⟫_ℂ).re

/-- `H` has non-empty absolutely continuous spectrum: some non-zero vector has a spectral
measure that is absolutely continuous with respect to Lebesgue measure. -/
def HasAbsolutelyContinuousSpectrum {d : ℕ} (H : L2 d →L[ℂ] L2 d) : Prop :=
  ∃ ψ : L2 d, ψ ≠ 0 ∧ ∃ μ : Measure ℝ, IsSpectralMeasure H ψ μ ∧ μ ≪ volume

/-- The random potential: independent values, uniform on `[0, 1]`, at every lattice site. -/
noncomputable def disorder (d : ℕ) : Measure (Lattice d → unitInterval) :=
  Measure.infinitePi fun _ => (volume : Measure unitInterval)

/-- The extended-states conjecture for the Anderson model in dimension `d ≥ 3`: at weak enough
disorder, almost every realisation of the potential gives a Hamiltonian with non-empty
absolutely continuous spectrum. -/
theorem anderson_extended_states :
  ∀ d : ℕ, 3 ≤ d → ∃ lam₀ : ℝ, 0 < lam₀ ∧ ∀ lam : ℝ, 0 < lam → lam < lam₀ →
    ∀ᵐ ω ∂(disorder d), ∃ H : L2 d →L[ℂ] L2 d,
      IsSelfAdjoint H ∧ IsAndersonOperator d lam ω H ∧ HasAbsolutelyContinuousSpectrum H := by
  sorry
end Problem

end MathDB.AndersonExtendedStates
