/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2011_b4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2011_b4.lean. -/
import Mathlib

open Topology Filter Matrix

namespace PutnamBench

theorem putnam_2011_b4 (games : Fin 2011 → Fin 2011 → Bool)
(T W : Matrix (Fin 2011) (Fin 2011) ℂ)
(hT : T = (fun p1 p2 => ({g | games g p1 = games g p2}.ncard : ℂ)))
(hW : W = (fun p1 p2 => ({g | games g p1 ∧ !games g p2}.ncard - {g | !games g p1 ∧ games g p2}.ncard : ℂ)))
: ∃ n : ℕ, (T + Complex.I • W).det = n ∧ (2 ^ 2010) ∣ n :=
  sorry

end PutnamBench
