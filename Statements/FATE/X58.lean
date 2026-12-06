/- From FATE (https://github.com/frenzymath, commit a6fb49ee85fd05bb8ce9fc66e1c66797b5a0592d), FATEX/58.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.X58. -/
import Mathlib

namespace FATE.X58

namespace Problem58

open TensorProduct

/--
Suppose that $(R, \mathfrak{P})$ is a local Noetherian ring,
and let $(S, \mathfrak{Q})$ be a local Noetherian $R$-algebra such that
$\mathfrak{P}S \subseteq \mathfrak{Q}$.
If $M$ is a finitely generated $S$-module, show that $M$ is flat as an $R$-module
if $M / \mathfrak{P}^n M$ is flat as an $R / \mathfrak{P}^n$-module for every $n$.
-/
theorem flat_of_flat_over_quotient (R S : Type) [CommRing R] [CommRing S]
    [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing R] [IsNoetherianRing S] [Algebra R S]
    (h_map : Ideal.map (algebraMap R S) (IsLocalRing.maximalIdeal R) ≤ IsLocalRing.maximalIdeal S)
    (M : Type) [AddCommGroup M] [Module S M] [Module R M] [IsScalarTower R S M] [Module.Finite S M]
    (h_flat_quotient : ∀ (n : ℕ), Module.Flat (R ⧸ (IsLocalRing.maximalIdeal R) ^ n) ((R ⧸ (IsLocalRing.maximalIdeal R) ^ n) ⊗[R] M)) :
    Module.Flat R M := by
  sorry

end Problem58

end FATE.X58
