/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos788.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos788. -/
import Mathlib

namespace Thesis.Erdos788

/-!
# Erdős problem 788

*Source:* https://www.erdosproblems.com/788

Stated on the Thesis board for state unit 2503 and accepted after review.
-/

namespace Erdos788

open Filter

/-- $\alpha_n(B)$: the largest size of a set $C \subseteq I_n = (n,2n)\cap\mathbb N$ such that $c_1 + c_2 \notin B$ for all distinct $c_1, c_2 \in C$. The empty set always qualifies, so the supremum is a maximum. -/
def alpha (n : ℕ) (B : Finset ℕ) : ℕ :=
  (((Finset.Ioo n (2 * n)).powerset).filter
    (fun C => ∀ c₁ ∈ C, ∀ c₂ ∈ C, c₁ ≠ c₂ → c₁ + c₂ ∉ B)).sup Finset.card

/-- $f(n) = \min_{B \subseteq J_n} \bigl(|B| + \alpha_n(B)\bigr)$, where $J_n = (2n,4n)\cap\mathbb N$. -/
def f (n : ℕ) : ℕ :=
  ((Finset.Ioo (2 * n) (4 * n)).powerset).inf' ⟨∅, Finset.empty_mem_powerset _⟩
    (fun B => B.card + alpha n B)

/-- For $I_n = (n,2n)\cap\mathbb N$, $J_n = (2n,4n)\cap\mathbb N$, and $\alpha_n(B)$ the largest size of a $C \subseteq I_n$ with $c_1 + c_2 \notin B$ for all distinct $c_1, c_2 \in C$, let $f(n) = \min_{B \subseteq J_n}(|B| + \alpha_n(B))$. Then $f(n) \le n^{1/2 + o(1)}$ as $n \to \infty$: for every $\varepsilon > 0$, $f(n) \le n^{1/2 + \varepsilon}$ for all sufficiently large $n$. -/
theorem erdos_788 :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, (f n : ℝ) ≤ (n : ℝ) ^ ((1 : ℝ) / 2 + ε) := by
  sorry

end Erdos788

end Thesis.Erdos788
