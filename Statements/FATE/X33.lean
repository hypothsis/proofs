/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/33.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X33. -/
import Mathlib

namespace FATE.X33

namespace Problem33

/--
Let $A\subset B$ be commutative rings such that $B$ is finitely generated as a module over $A$.
If $B$ is a noetherian ring, show that $A$ is also a noetherian ring.
-/
theorem isNoetherianRing_of_fg_of_isNoetherianRing (B : Type) [CommRing B] [IsNoetherianRing B]
    (A : Subring B) (h : Module.Finite A B) : IsNoetherianRing A := by
  sorry

end Problem33

end FATE.X33
