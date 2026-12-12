/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1967_b5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1967_b5.lean. -/
import Mathlib

open Nat Topology Filter

namespace PutnamBench

theorem putnam_1967_b5 (n : ℕ)
(hn : n > 0)
: (1 : ℚ)/2 = ∑ i ∈ Finset.range n, (Nat.choose (n + i - 1) i) * (2 : ℚ)^(-(n : ℤ) - i) :=
  sorry

end PutnamBench
