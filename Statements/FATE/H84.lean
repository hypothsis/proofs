/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/84.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H84. -/
import Mathlib

namespace FATE.H84

/--
Let $A$ be a Dedekind domain and $\mathfrak{a} \neq 0$ an ideal in $A$. Show that every ideal in
 $A/\mathfrak{a}$ is principal.
-/
theorem isPrincipalIdealRing_quot_of_isDedekind {A : Type} [CommRing A]
    [IsDedekindDomain A] (a : Ideal A) (ha : a ≠ ⊥) :
    IsPrincipalIdealRing (A ⧸ a) := by
  sorry

end FATE.H84
