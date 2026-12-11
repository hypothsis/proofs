/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos919.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos919. -/
import Mathlib

namespace Thesis.Erdos919

/-!
# Erdős problem 919

*Source:* https://www.erdosproblems.com/919

Stated on the Thesis board for state unit 2527 and accepted after review.
-/

namespace Erdos919

open Cardinal Ordinal

universe u

/-- The vertex set $L$: the pairs $(\alpha, \beta)$ of ordinals with $1 \le \alpha, \beta < \omega_2$. -/
def L : Set (Ordinal.{0} × Ordinal.{0}) :=
  {p | 1 ≤ p.1 ∧ p.1 < ω_ 2 ∧ 1 ≤ p.2 ∧ p.2 < ω_ 2}

/-- The lexicographic order on $L$; its order type is the ordinal product $\omega_2^2$. -/
abbrev lexLt : L → L → Prop :=
  Subrel (Prod.Lex (· < ·) (· < ·)) (· ∈ L)

/-- The order type $\operatorname{otp}(X)$ of a subset $X \subseteq L$, inherited from the lexicographic order on $L$. -/
noncomputable def otp (X : Set L) : Ordinal.{1} :=
  Ordinal.type (Subrel lexLt (· ∈ X))

/-- The chromatic number of a graph as a cardinal: the least cardinality of a set of colors that admits a proper coloring of $G$. -/
noncomputable def cardChromaticNumber {V : Type u} (G : SimpleGraph V) : Cardinal.{u} :=
  sInf {κ | ∃ α : Type u, #α = κ ∧ Nonempty (G.Coloring α)}

/-- Erdős Problem 919, first question. Let $L$ be the set of pairs $(\alpha, \beta)$ with $1 \le \alpha, \beta < \omega_2$, ordered lexicographically, so that its order type is the ordinal product $\omega_2^2$. Is there a graph $G$ on $L$ such that $\chi(G) = \aleph_2$ and $\chi(G[X]) \le \aleph_0$ for every $X \subseteq L$ with $\operatorname{otp}(X) < \omega_2^2$? The yes-or-no question is stated as its answer being yes. The problem's second question, whether such a graph exists with $\chi(G) = \aleph_1$ under the same condition, is not stated here: neither question is known to imply the other, so a proof or a refutation of this statement settles only the first question. -/
theorem erdos_919 : ∃ G : SimpleGraph L, cardChromaticNumber G = ℵ_ 2 ∧
    ∀ X : Set L, otp X < ω_ 2 ^ 2 → cardChromaticNumber (G.induce X) ≤ ℵ₀ := by
  sorry

end Erdos919

end Thesis.Erdos919
