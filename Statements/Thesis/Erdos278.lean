/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos278.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos278. -/
import Mathlib

namespace Thesis.Erdos278

/-!
# Erdős problem 278

*Source:* https://www.erdosproblems.com/278

Stated on the Thesis board for state unit 2415 and accepted after review.
-/

namespace Erdos278

/-- The period $L = \operatorname{lcm}(n_1, \ldots, n_r)$ of the moduli in `A` (equal to $1$ when `A` is empty). -/
def period (A : Finset ℕ) : ℕ := A.lcm id

/-- The natural density in $\mathbb Z$ of $U(\mathbf a) = \bigcup_{n \in A} (a_n + n\mathbb Z)$. The union is periodic modulo $L = \operatorname{lcm}(A)$, so its density is the number of $x \in \{0, \ldots, L - 1\}$ lying in it, divided by $L$. -/
def unionDensity (A : Finset ℕ) (a : ℕ → ℤ) : ℚ :=
  ((Finset.range (period A)).filter
      (fun x : ℕ => ∃ n ∈ A, (x : ℤ) ≡ a n [ZMOD (n : ℤ)])).card / (period A : ℚ)

/-- Let $A = \{n_1 < \cdots < n_r\}$ be a finite set of positive integers. For residues $a_i \in \{0, 1, \ldots, n_i - 1\}$ let $U(\mathbf a) = \bigcup_{i=1}^r (a_i + n_i\mathbb Z)$ and let $d(U(\mathbf a))$ be its natural density. Then the minimum of $d(U(\mathbf a))$ over all such choices is attained by a choice with all residues equal, $a_i \equiv c \pmod{n_i}$ for some integer $c$ and every $i$. -/
theorem erdos_278 :
    ∀ A : Finset ℕ, (∀ n ∈ A, 0 < n) →
      ∃ c : ℤ, ∀ a : ℕ → ℤ, (∀ n ∈ A, 0 ≤ a n ∧ a n < (n : ℤ)) →
        unionDensity A (fun n => c % (n : ℤ)) ≤ unionDensity A a := by
  sorry

end Erdos278

end Thesis.Erdos278
