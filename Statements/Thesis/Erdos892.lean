/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos892.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos892. -/
import Mathlib

namespace Thesis.Erdos892

/-!
# Erdős problem 892

*Source:* https://www.erdosproblems.com/892

Stated on the Thesis board for state unit 2522 and accepted after review.
-/

namespace Erdos892

/-- If $b_1<b_2<\cdots$ is an increasing sequence of positive integers such that there are no indices $k<i<j$ with $\gcd(b_i,b_j)=b_k$, then there exist a primitive sequence $a_1<a_2<\cdots$ of positive integers (no term divides a distinct term) and a constant $C>0$, independent of $n$, such that $a_n\le Cb_n$ for every $n\ge1$. Sequences are indexed from $0$ here. -/
theorem erdos_892 :
    ∀ b : ℕ → ℕ, StrictMono b → 0 < b 0 →
      (∀ k i j : ℕ, k < i → i < j → Nat.gcd (b i) (b j) ≠ b k) →
      ∃ a : ℕ → ℕ, StrictMono a ∧ (∀ n, 0 < a n) ∧
        (∀ i j : ℕ, i ≠ j → ¬ a i ∣ a j) ∧
        ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, (a n : ℝ) ≤ C * (b n : ℝ) := by
  sorry

end Erdos892

end Thesis.Erdos892
