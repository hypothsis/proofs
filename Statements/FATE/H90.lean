/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/90.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H90. -/
import Mathlib

namespace FATE.H90

/--
Suppose that \( R \) is a Noetherian local ring with maximal ideal \( \mathfrak{m} \) and residue
field \( \kappa \). In this case the projective dimension of \( \kappa \) is
\( \geq \dim_{\kappa} \mathfrak{m} / \mathfrak{m}^{2} \).
-/
theorem not_hasProjectiveDimensionLT_finrank_cotangentSpace {R : Type} [CommRing R] [IsLocalRing R]
    [IsNoetherianRing R] :
      ¬ CategoryTheory.HasProjectiveDimensionLT
        (ModuleCat.of R (IsLocalRing.ResidueField R))
          (Module.finrank (IsLocalRing.ResidueField R) (IsLocalRing.CotangentSpace R)) := by
  sorry

end FATE.H90
