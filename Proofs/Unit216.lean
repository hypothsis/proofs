import Statements.PutnamBench.Putnam2001A1

open Topology Filter
open PutnamBench

namespace Thsis.Unit216

/-- Unit 216: PutnamBench.putnam_2001_a1 (Putnam 2001 A1). Prove exactly this statement; do not change it. -/
theorem proof (S : Type*)
[Mul S]
(hS : ∀ a b : S, (a * b) * a = b)
: ∀ a b : S, a * (b * a) = b := by
  intro a b
  calc a * (b * a) = ((b * a) * b) * (b * a) := by rw [hS b a]
    _ = b := hS (b * a) b

end Thsis.Unit216

