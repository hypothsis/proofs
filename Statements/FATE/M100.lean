/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/100.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M100. -/
import Mathlib

namespace FATE.M100

/--
If $G$ is a group and $H \triangleleft G$, show that if $a \in G$ has finite order $o(a)$,
then $H a$ in $G / H$ has finite order $m$, where $m \mid o(a)$.
-/
theorem QuotientGroup.orderOf_dvd {G : Type*} [Group G] (H : Subgroup G) [H.Normal] (a : G)
    (h : 0 < orderOf a) : (orderOf <| QuotientGroup.mk (s := H) a) ∣ orderOf a := by
  sorry

end FATE.M100
