/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/85.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H85. -/
import Mathlib

namespace FATE.H85

open Submodule
open Finset
open Submodule

/--
Let $A$ be a Noetherian ring and let $\mathfrak{a}, \mathfrak{b}$ be ideals in $A$. If $M$ is
any $A$-module, let $M_{\mathfrak{a}}$, $M_{\mathfrak{b}}$ denote its $\mathfrak{a}$-adic and
$\mathfrak{b}$-adic completions respectively. If $M$ is finitely generated, prove that
$(M_{\mathfrak{a}})_{\mathfrak{b}} \cong M_{\mathfrak{a} + \mathfrak{b}}$.
-/
theorem nonempty_adicCompletion_adicCompletion_linearEquiv {A M : Type} [CommRing A]
    [IsNoetherianRing A] (𝒜 : Ideal A) [AddCommGroup M]
    [Module A M] [Module.Finite A M] (ℬ : Ideal A) :
    Nonempty (AdicCompletion ℬ (AdicCompletion 𝒜 M) ≃ₗ[A] AdicCompletion (𝒜 + ℬ) M) := by
  sorry

end FATE.H85
