/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/103.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M103. -/
import Mathlib

namespace FATE.M103

/--
If $P \triangleleft G, P$ a $p$-Sylow subgroup of $G$,
prove that $\varphi(P)=P$ for every automorphism $\varphi$ of $G$.
-/
theorem sylow_fixedBy_mulEquiv {G : Type*} {p : ℕ} [Group G] [Fintype G] [Fact p.Prime] (P : Sylow p G) [pn : P.Normal]
    (φ : G ≃* G) : φ '' P = P := by
  sorry

end FATE.M103
