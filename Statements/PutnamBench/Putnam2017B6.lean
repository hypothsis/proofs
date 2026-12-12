/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2017_b6.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2017_b6.lean. -/
import Mathlib

open Topology Filter Real Function Nat

namespace PutnamBench

noncomputable abbrev putnam_2017_b6_solution : ℕ :=
  2016! / 1953! - 63! * 2016

theorem putnam_2017_b6 (S : Finset (Finset.range 64 → Finset.Icc 1 2017))
  (hs : ∀ x, x ∈ S ↔ (Injective x ∧ (2017 ∣ (∑ i : Finset.range 64, if i ≤ (⟨1, by norm_num⟩ : Finset.range 64) then (x i : ℤ) else i * (x i : ℤ))))) :
  S.card = putnam_2017_b6_solution :=
  sorry

end PutnamBench
