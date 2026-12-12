/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1989_b2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1989_b2.lean. -/
import Mathlib

open Nat

namespace PutnamBench

-- Note: This formalization uses "Type" rather than "Type*" as the underlying structure for a semigroup.
noncomputable abbrev putnam_1989_b2_solution : Prop :=
  True

theorem putnam_1989_b2 :
    (∀ (S : Type) [Nonempty S] [Semigroup S] [IsCancelMul S]
      (h_fin : ∀ a : S, {(a * ·)^[n] a | n : ℕ}.Finite),
      ∃ e : S, ∀ x, e * x = x ∧ x * e = x ∧ ∃ y, x * y = e ∧ y * x = e) ↔
    putnam_1989_b2_solution :=
  sorry

end PutnamBench
