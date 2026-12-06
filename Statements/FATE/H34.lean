/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/34.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H34. -/
import Mathlib

namespace FATE.H34

open Polynomial
/--
Let \( E \) be a field of characteristic zero. Consider a prime \( q \) and an element \( b
\in E^\times \) that isn’t a \( q \)-th power. Let \( E' = E(a) \) with \( a^q = b \). Show that
\( X^q - b \) is reducible over \( E \) if and only if \( [E' : E] < q \)
-/
theorem not_irreducible_iff_finrank_lt {E E': Type} [Field E] [CharZero E] [Field E'] [Algebra E E'] {q : ℕ}
    [Fact q.Prime] {b : E} (hb : b ≠ 0) (not_pow : ∀ c : E, c ^ q ≠ b) {a : E'}
    (ha : a ^ q = algebraMap E E' b) (haE : ⊤ = IntermediateField.adjoin E {a}) :
    ¬ Irreducible (X ^ q - C b) ↔ Module.finrank E E' < q := by
  sorry

end FATE.H34
