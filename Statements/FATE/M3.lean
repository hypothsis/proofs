/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/3.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M3. -/
import Mathlib

namespace FATE.M3

/--
If $f:G\to H$ and $g:H\to K$ are surjective homomorphisms of groups, then the composition
$g\circ f:G\to K$ is also a surjective homomorphism.
-/
theorem comp_surjective_of_surjective {G H K : Type*} [Group G] [Group H] [Group K]
    (f : G →* H) (g : H →* K) (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (g.comp f) := by
  sorry

end FATE.M3
