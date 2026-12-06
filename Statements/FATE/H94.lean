/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/94.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H94. -/
import Mathlib

namespace FATE.H94

/--
Suppose that a ring $S$ is integral over the image of a ring homomorphism $R \to S$. Show that
the Krull dimension of $M$ as an $S$-module is the same as the Krull dimension of $M$ as an
$R$-module.
-/
theorem ringKrullDim_quot_annihilator_eq {R S M : Type} [CommRing R] [CommRing S] [AddCommGroup M] [Algebra R S]
    [Module S M] [Module R M] [IsScalarTower R S M] [Algebra.IsIntegral R S] :
    ringKrullDim (S ⧸ (Module.annihilator S M)) = ringKrullDim (R ⧸ (Module.annihilator R M)) := by
  sorry

end FATE.H94
