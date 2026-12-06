/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2023_b5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2023_b5.lean. -/
import Mathlib

open Nat Topology Filter

namespace PutnamBench

noncomputable abbrev putnam_2023_b5_solution : Set ℕ :=
  {n : ℕ | n = 1 ∨ n ≡ 2 [MOD 4]}

theorem putnam_2023_b5 (n : ℕ) :
  n ∈ putnam_2023_b5_solution ↔
    0 < n ∧
    (∀ m : ℤ, IsRelPrime m n → ∃ p : Equiv.Perm (Fin n),
      ∀ k : Fin n, (p (p k)).1 + 1 ≡ m * (k.1 + 1) [ZMOD n]) :=
  sorry

end PutnamBench
