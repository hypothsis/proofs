/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos870.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos870. -/
import Mathlib

namespace Thesis.Erdos870

/-!
# Erdős problem 870

*Source:* https://www.erdosproblems.com/870

Stated on the Thesis board for state unit 2518 and accepted after review.
-/

namespace Erdos870

/-- $A \subseteq \mathbb{N}$ is an (asymptotic) additive basis of order $k$: every sufficiently large integer is a sum of exactly $k$ elements of $A$, repetitions allowed. -/
def IsAddBasisOfOrder (A : Set ℕ) (k : ℕ) : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∃ s : Multiset ℕ, Multiset.card s = k ∧ (∀ a ∈ s, a ∈ A) ∧ s.sum = n

/-- $A$ is a minimal additive basis of order $k$: it is a basis of order $k$ and no proper subset of it is a basis of order $k$. -/
def IsMinimalAddBasisOfOrder (A : Set ℕ) (k : ℕ) : Prop :=
  IsAddBasisOfOrder A k ∧ ∀ B : Set ℕ, B ⊂ A → ¬ IsAddBasisOfOrder B k

/-- $r_A(n)$: the number of representations of $n$ as a sum of at most $k$ elements of $A$, a representation being a multiset of elements of $A$ (unordered, repetitions allowed). The set counted is finite, since every element of such a multiset is at most $n$ and it has at most $k$ elements, so `ncard` is its true size. -/
noncomputable def repCount (A : Set ℕ) (k n : ℕ) : ℕ :=
  {s : Multiset ℕ | Multiset.card s ≤ k ∧ (∀ a ∈ s, a ∈ A) ∧ s.sum = n}.ncard

/-- For every integer $k \geq 3$ there is a constant $c(k) > 0$ such that every additive basis $A$ of order $k$ (every sufficiently large integer is a sum of exactly $k$ elements of $A$) for which there is an $N$ with $r_A(n) \geq c(k) \log n$ for all $n \geq N$, where $r_A(n)$ counts the representations of $n$ as a sum of at most $k$ elements of $A$, contains a minimal basis of order $k$. -/
theorem erdos_870 :
    ∀ k : ℕ, 3 ≤ k → ∃ c : ℝ, 0 < c ∧
      ∀ A : Set ℕ, IsAddBasisOfOrder A k →
        (∃ N : ℕ, ∀ n : ℕ, N ≤ n → c * Real.log n ≤ (repCount A k n : ℝ)) →
        ∃ B : Set ℕ, B ⊆ A ∧ IsMinimalAddBasisOfOrder B k := by
  sorry

end Erdos870

end Thesis.Erdos870
