/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/91.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H91. -/
import Mathlib

namespace FATE.H91

/--
If a ring \( R \), not a field, is a maximal proper subring of a field \( K \), show \( R \) is
a valuation ring of Krull dimension 1.
-/
theorem exists_toSubring_eq_and_ringKrullDim_eq_one {K : Type} [Field K] (R : Subring K)
    (h : IsCoatom R) (hR : ¬ IsField R) :
    (∃ V : ValuationSubring K, V.toSubring = R) ∧ ringKrullDim R = 1 := by
  sorry

end FATE.H91
