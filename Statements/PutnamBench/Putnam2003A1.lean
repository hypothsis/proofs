/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2003_a1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2003_a1.lean. -/
import Mathlib

open MvPolynomial

namespace PutnamBench

-- Note: uses (ℕ → ℤ) instead of (Fin k → ℤ)
noncomputable abbrev putnam_2003_a1_solution : ℕ → ℕ :=
  fun n => n

theorem putnam_2003_a1 (n : ℕ) (hn : n > 0)
: Set.encard {a : ℕ → ℤ |
  ∃ k > 0, (∑ i : Fin k, a i = n) ∧
    (∀ i : Fin k, a i > 0) ∧
    (∀ i : Fin (k - 1), a i ≤ a (i + 1)) ∧
    a (k - 1) ≤ a 0 + 1 ∧ (∀ i ≥ k, a i = 0)}
  = putnam_2003_a1_solution n :=
  sorry

end PutnamBench
