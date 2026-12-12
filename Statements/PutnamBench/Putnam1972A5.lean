/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1972_a5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1972_a5.lean. -/
import Mathlib

open EuclideanGeometry Filter Topology Set

namespace PutnamBench

theorem putnam_1972_a5 (n : ℕ)
(hn : n > 1)
: ¬((n : ℤ) ∣ 2^n - 1) :=
  sorry

end PutnamBench
