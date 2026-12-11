/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos135.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos135. -/
import Mathlib

namespace Thesis.Erdos135

/-!
# Erdős problem 135

*Source:* https://www.erdosproblems.com/135

Stated on the Thesis board for state unit 2392 and accepted after review.
-/

namespace Erdos135

/-- The set $D(A) = \{\|x - y\| : x, y \in A,\ x \ne y\}$ of distinct Euclidean distances determined by a finite set $A \subset \mathbb{R}^2$. -/
noncomputable def distances (A : Finset (EuclideanSpace ℝ (Fin 2))) : Finset ℝ :=
  A.offDiag.image (fun p => dist p.1 p.2)

/-- There is an absolute constant $c > 0$ such that for every sufficiently large $n$, every $n$-point set $A \subset \mathbb{R}^2$ in which every $4$-point subset $B \subseteq A$ determines $|D(B)| \ge 5$ distinct distances satisfies $|D(A)| \ge c n^2$. -/
theorem erdos_135 :
    ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ A : Finset (EuclideanSpace ℝ (Fin 2)),
      N ≤ A.card →
      (∀ B ⊆ A, B.card = 4 → 5 ≤ (distances B).card) →
      c * (A.card : ℝ) ^ 2 ≤ ((distances A).card : ℝ) := by
  sorry

end Erdos135

end Thesis.Erdos135
