/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/32.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M32. -/
import Mathlib

namespace FATE.M32

/--
Let $G$ be a finite group which possesses an automorphism $\sigma$ such that $\sigma(g)=g$
if and only if $g=1$. If $\sigma^{2}$ is the identity map from $G$ to $G$, prove that $G$ is
abelian (such an automorphism $\sigma$ is called fixed point free of order 2).
-/
theorem commutative_of_idempotent_mulEquiv {G : Type*} [Group G] [Finite G] (σ : MulEquiv G G)
    (h : ∀ g, σ g = g ↔ g = 1) (ids : σ ∘ σ = id) : ∀ a b : G, a * b = b * a := by
  sorry

end FATE.M32
