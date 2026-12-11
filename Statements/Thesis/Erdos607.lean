/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos607.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos607. -/
import Mathlib

namespace Thesis.Erdos607

/-!
# Erdős problem 607

*Source:* https://www.erdosproblems.com/607

Stated on the Thesis board for state unit 2472 and accepted after review.
-/

namespace Erdos607

/-- The set-valued multiplicity profile $A(P)=\{|P\cap\ell| : \ell\in\mathcal L(P)\}$ of a finite point set $P$ in the Euclidean plane, where $\mathcal L(P)$ is the set of lines through at least two points of $P$; each such line is the affine span of two distinct points of $P$. -/
def profile (P : Finset (EuclideanSpace ℝ (Fin 2))) : Set ℕ :=
  {k | ∃ p ∈ P, ∃ q ∈ P, p ≠ q ∧
    k = ((P : Set (EuclideanSpace ℝ (Fin 2))) ∩ (line[ℝ, p, q] : Set (EuclideanSpace ℝ (Fin 2)))).ncard}

/-- The family $\{A(P) : P\subset\mathbb R^2,\ |P|=n\}$ of profiles realized by $n$-point sets; $F(n)$ is its size. -/
def profiles (n : ℕ) : Set (Set ℕ) :=
  {A | ∃ P : Finset (EuclideanSpace ℝ (Fin 2)), P.card = n ∧ profile P = A}

/-- For an $n$-point set $P\subset\mathbb R^2$ let $A(P)=\{|P\cap\ell| : \ell\in\mathcal L(P)\}$, where $\mathcal L(P)$ is the set of lines containing at least two points of $P$, and let $F(n)$ be the number of distinct sets $A(P)$ over all $n$-point sets $P$. There is an absolute constant $c>0$ such that $F(n)<\exp(c\sqrt n)$ for every $n\ge 2$. Here $F(n)<\exp(c\sqrt n)$ is stated as: every finite subfamily of the realized profiles has fewer than $\exp(c\sqrt n)$ members. -/
theorem erdos_607 :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 2 ≤ n →
      ∀ S : Finset (Set ℕ), (S : Set (Set ℕ)) ⊆ profiles n →
        (S.card : ℝ) < Real.exp (c * Real.sqrt n) := by
  sorry

end Erdos607

end Thesis.Erdos607
