/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1998_b4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1998_b4.lean. -/
import Mathlib

open Set Function Metric

namespace PutnamBench

noncomputable abbrev putnam_1998_b4_solution : Set (ℕ × ℕ) :=
  {nm | let ⟨n,m⟩ := nm; multiplicity 2 n ≠ multiplicity 2 m}

theorem putnam_1998_b4 (quantity : ℕ → ℕ → ℤ)
  (hquantity : quantity = fun n m => ∑ i ∈ Finset.range (m * n), (-1)^(i/m + i/n))
  (n m : ℕ)
  (hnm : n > 0 ∧ m > 0) :
  quantity n m = 0 ↔ ⟨n, m⟩ ∈ putnam_1998_b4_solution :=
  sorry

end PutnamBench
