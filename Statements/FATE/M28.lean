/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/28.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M28. -/
import Mathlib

namespace FATE.M28

/--
Suppose $E / F$ and $K / F$ are normal extension. Prove that $E K / F$ is normal extension too.
-/
theorem IntermediateField.normal_of_normal_normal
    {F F₀ : Type*} [Field F] [Field F₀] [Algebra F F₀]
    (E K : IntermediateField F F₀) [Normal F E] [Normal F K]
    [Normal F E] [Normal F K] :
  Normal F (E ⊔ K : IntermediateField F F₀) := by
  sorry

end FATE.M28
