/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos880.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos880. -/
import Mathlib

namespace Thesis.Erdos880

/-!
# Erdős problem 880

*Source:* https://www.erdosproblems.com/880

Stated on the Thesis board for state unit 2521 and accepted after review.
-/

namespace Erdos880

open scoped BigOperators

/-- The unrestricted sums of at most `k` elements of `A`, repetition allowed: $\bigcup_{j=0}^{k} jA$, with $0A = \{0\}$ given by the empty multiset. -/
def unrestrictedSums (A : Set ℕ) (k : ℕ) : Set ℕ :=
  {n | ∃ s : Multiset ℕ, Multiset.card s ≤ k ∧ (∀ a ∈ s, a ∈ A) ∧ s.sum = n}

/-- The restricted sums $B_k(A) = \bigcup_{j=1}^{k} j \times A$: sums of between $1$ and `k` pairwise distinct elements of `A`. -/
def restrictedSums (A : Set ℕ) (k : ℕ) : Set ℕ :=
  {n | ∃ s : Finset ℕ, (↑s : Set ℕ) ⊆ A ∧ 1 ≤ s.card ∧ s.card ≤ k ∧ ∑ a ∈ s, a = n}

/-- Let $k \ge 1$ and let $A$ be a set of positive integers such that every sufficiently large positive integer is a sum of at most $k$ elements of $A$, repetition allowed, that is $\bigcup_{j=0}^{k} jA$ contains all but finitely many positive integers. Writing $B_k(A) = \bigcup_{j=1}^{k} j \times A = \{b_1 < b_2 < \cdots\}$ for the sums of at most $k$ pairwise distinct elements of $A$, must $\limsup_{n \to \infty} (b_{n+1} - b_n) < \infty$? Stated as the answer being yes: the gaps of $B_k(A)$ are bounded, which for the infinite set $B_k(A) \supseteq A$ is the same as a finite limsup of consecutive gaps. -/
theorem erdos_880 (k : ℕ) (hk : 1 ≤ k) (A : Set ℕ) (hA : ∀ a ∈ A, 0 < a)
    (hbasis : ∃ N : ℕ, ∀ n ≥ N, n ∈ unrestrictedSums A k) :
    ∃ C : ℕ, ∀ x ∈ restrictedSums A k, ∃ y ∈ restrictedSums A k, x < y ∧ y ≤ x + C := by
  sorry

end Erdos880

end Thesis.Erdos880
