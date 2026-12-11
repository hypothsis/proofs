/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos471.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos471. -/
import Mathlib

namespace Thesis.Erdos471

/-!
# Erdős problem 471

*Source:* https://www.erdosproblems.com/471

Stated on the Thesis board for state unit 2441 and accepted after review.
-/

namespace Erdos471

/-- One step of the process: adjoin to `Q` every prime that is a sum of three distinct elements of `Q`. -/
def step (Q : Finset ℕ) : Finset ℕ :=
  Q ∪ ((((Q ×ˢ Q ×ˢ Q).filter fun t => t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2).image
    fun t => t.1 + t.2.1 + t.2.2).filter Nat.Prime)

/-- Starting from a finite set of primes $Q_0$, let $Q_{i+1}$ be $Q_i$ together with every prime that is a sum of three distinct elements of $Q_i$. Is there a choice of $Q_0$ for which the sizes $|Q_i|$ are unbounded? In particular, does $Q_0 = \{3, 5, 7, 11\}$ work? Stated here: the sizes $|Q_i|$ for $Q_0 = \{3, 5, 7, 11\}$ are unbounded, which also answers the first question yes. -/
theorem erdos_471 : ∀ N : ℕ, ∃ i : ℕ, N < (step^[i] {3, 5, 7, 11}).card := by
  sorry

end Erdos471

end Thesis.Erdos471
