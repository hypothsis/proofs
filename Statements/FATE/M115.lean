/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/115.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M115. -/
import Mathlib

namespace FATE.M115

/--
$R$ is a relation on set $A$, $R^{-1} := \{ (x,y) ~|~ (y,x) \in R\}$,
prove that $R$ is transitive if and only if $R^{-1}$ is transitive.
-/
theorem transitive_iff {A : Type} (R : A → A → Prop) :
  (Transitive R) ↔ (Transitive (fun x y => R y x)) := by
  sorry

end FATE.M115
