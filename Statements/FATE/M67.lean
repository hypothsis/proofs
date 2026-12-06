/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/67.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M67. -/
import Mathlib

namespace FATE.M67

/--
Suppose that $G$ and $H$ are groups with operations $\circ$ and $*$ and suppose
$g, k \in G$ are inverses; that is, $g \circ k=e_{G}$. If $\varphi: G \rightarrow H$ is a group
isomorphism, prove that $\varphi(g)$ and $\varphi(k)$ are inverses in $H$.
-/
theorem MonoidHom.map_inv_eq_inv_map {G H : Type*} [Group G] [Group H] (φ : G →* H)
    (g k : G) (hgk : g = k⁻¹) : φ g = (φ k)⁻¹ := by
  sorry

end FATE.M67
