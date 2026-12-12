/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1998_a4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1998_a4.lean. -/
import Mathlib


namespace PutnamBench

-- Note: Since 11 divides `x` iff it divides its base-10 reverse, the `reverse` below is optional.
noncomputable abbrev putnam_1998_a4_solution : Set ℕ :=
  {n | n ≡ 1 [MOD 6]}

theorem putnam_1998_a4 (A : ℕ → List ℕ)
    (hA1 : A 1 = [0])
    (hA2 : A 2 = [1])
    (hA : ∀ n > 0, A (n + 2) = A (n + 1) ++ A n) :
    {n | 1 ≤ n ∧ 11 ∣ Nat.ofDigits 10 (A n).reverse} = putnam_1998_a4_solution :=
  sorry

end PutnamBench
