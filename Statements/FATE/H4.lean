/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/4.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H4. -/
import Mathlib

namespace FATE.H4

/--
Prove that if $p$ is a prime and $P$ is a non-abelian group of order $p^3$, then $|Z(P)| = p$
and $P/Z(P) \cong \mathbb{Z}/p\mathbb{Z} \times \mathbb{Z}/p\mathbb{Z}$.
-/
theorem nonempty_mulEquiv_zMod_prod_zMod {p : ℕ} [Fact p.Prime] {P : Type} [Group P] (hp : Nat.card P = p ^ 3)
    (h : ∃ (a b : P), a * b ≠ b * a) : Nat.card (Subgroup.center P) = p ∧
    Nonempty ((P ⧸ Subgroup.center P) ≃* Multiplicative ((ZMod p) × (ZMod p))) := by
  sorry

end FATE.H4
