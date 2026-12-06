/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/29.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H29. -/
import Mathlib

namespace FATE.H29

open IntermediateField Polynomial

/--
Show that if $F$ has characteristic $p$, then all degree $p$ Galois extension of $F$ is to
adjoin a zero of $x^p-x-a$ for some $a \in F$.
-/
theorem exists_nonempty_adjoin_root_X_pow_p_sub_X_sub_C
    {F E : Type} [Field F] {p : ℕ} [Fact p.Prime] [CharP F p] [Field E]
    [Algebra F E] [IsGalois F E] (h_deg : Module.finrank F E = p) :
    ∃ a : F, Nonempty (AdjoinRoot (X ^ p - X - C a : F[X]) ≃+* E) := by
  sorry

end FATE.H29
