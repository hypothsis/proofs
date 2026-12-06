/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/56.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X56. -/
import Mathlib

namespace FATE.X56

namespace Problem56

/--
Let \( R \to S \) be a faithfully flat ring map. Let \( M \) be an \( R \)-module.
If the \( S \)-module \( S \otimes_{R} M \) is projective, then \( M \) is projective.
-/
theorem projective_of_faithfullyFlat_base_change (R S M : Type) [CommRing R] [CommRing S]
    [Algebra R S] [Module.FaithfullyFlat R S] [AddCommGroup M] [Module R M]
    [Module.Projective S (TensorProduct R S M)] : Module.Projective R M := by
  sorry

end Problem56

end FATE.X56
