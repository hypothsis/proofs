/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/78.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H78. -/
import Mathlib

namespace FATE.H78

/--
Let \( R' / R \) be an integral extension of rings. Show that \( \text{rad}(R) = \text{rad}(R') \cap R \),
where $\text{rad}(R)$ denotes the nilpotent radical of $R$.
-/
theorem nilpotent_eq_contraction_nilpotent_of_integral (R R' : Type) [CommRing R] [CommRing R']
    [Algebra R R'] (int : Algebra.IsIntegral R R') :
    nilradical R = Ideal.comap (algebraMap R R') (nilradical R') := by
  sorry

end FATE.H78
