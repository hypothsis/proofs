/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/50.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X50. -/
import Mathlib

namespace FATE.X50

namespace Problem50

/--
Let \((A, \mathfrak{m}, K)\) be a complete local ring containing a field,
and suppose that \(\mathfrak{m}\) is finitely generated over \(A\). Then \(A\) is Noetherian.
-/
theorem isNoetherianRing_of_isLocalRing_of_field_inj_of_adicComplete_of_maximalIdeal_finite
    (R : Type) [CommRing R] [IsLocalRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    (k : Type) [Field k] [Algebra k R] [NoZeroSMulDivisors k R]
    (hfg : (IsLocalRing.maximalIdeal R).FG) : IsNoetherianRing R := by
  sorry

end Problem50

end FATE.X50
