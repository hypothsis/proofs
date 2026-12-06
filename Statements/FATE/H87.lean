/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/87.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H87. -/
import Mathlib

namespace FATE.H87

/--
If $R$ is a valuation ring of Krull dimension 1 and $K$ its field of fractions, then there do
not exist any rings intermediate between $R$ and $K$.
-/
theorem eq_bot_or_eq_top_of_ringKrullDim_eq_one {R K : Type} [CommRing R] [IsDomain R]
    [Field K] [Algebra R K] [IsFractionRing R K] [ValuationRing R] (hD : ringKrullDim R = 1)
    (S : Subalgebra R K) : S = ⊥ ∨ S = ⊤ := by
  sorry

end FATE.H87
