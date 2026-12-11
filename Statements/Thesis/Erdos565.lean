/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos565.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos565. -/
import Mathlib

namespace Thesis.Erdos565

/-!
# Erdős problem 565

*Source:* https://www.erdosproblems.com/565

Stated on the Thesis board for state unit 2462 and accepted after review.
-/

namespace Erdos565

/-- $F \xrightarrow{\mathrm{ind}} H$: every red/blue colouring of the edges of $F$ has an induced copy of $H$ in $F$ whose edges all have the same colour. A colouring is a map `Sym2 V → Bool`; only its values on edges of $F$ matter. A Mathlib embedding `H ↪g F` is induced: it preserves both adjacency and nonadjacency. -/
def InducedArrows {V W : Type*} (F : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  ∀ c : Sym2 V → Bool, ∃ f : H ↪g F, ∃ b : Bool, ∀ u v : W, H.Adj u v → c s(f u, f v) = b

/-- There is an absolute constant $C>0$ such that, for every integer $n \geq 1$ and every graph $H$ with $v(H)=n$, $R_{\mathrm{ind}}(H) \leq 2^{Cn}$; that is, some graph $F$ with $v(F) \leq 2^{Cn}$ satisfies $F \xrightarrow{\mathrm{ind}} H$. -/
theorem erdos_565 : ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ H : SimpleGraph (Fin n),
    ∃ N : ℕ, (N : ℝ) ≤ (2 : ℝ) ^ (C * n) ∧ ∃ F : SimpleGraph (Fin N), InducedArrows F H := by
  sorry

end Erdos565

end Thesis.Erdos565
