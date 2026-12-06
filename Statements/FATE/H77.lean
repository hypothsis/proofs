/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/77.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H77. -/
import Mathlib

namespace FATE.H77

/--
Let \( k \) be a field, \( A \) a local \( k \)-algebra with maximal ideal \( \mathfrak{m} \).
Assume that \( A \) is a localization of a \( k \)-algebra \( R \) and that \( A / \mathfrak{m} = k
\). Prove that there exists maximal ideal \( \mathfrak{n} \) of \( R \) with \( R_{\mathfrak{n}} = A
\).
-/
theorem exists_isMaximal_atPrime_of_bijective {k R A : Type} [Field k] [CommRing R] [CommRing A] [Algebra k R]
    [Algebra R A] [Algebra k A] [IsScalarTower k R A] [IsLocalRing A]
    (h : Function.Bijective <| (IsLocalRing.residue A).comp (algebraMap k A))
    (S : Submonoid R) [IsLocalization S A] :
    ∃ n : Ideal R, ∃ hn : n.IsMaximal, IsLocalization.AtPrime A n := by
  sorry

end FATE.H77
