/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos874.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos874. -/
import Mathlib

namespace Thesis.Erdos874

/-!
# Erdős problem 874

*Source:* https://www.erdosproblems.com/874

Stated on the Thesis board for state unit 2519 and accepted after review.
-/

namespace Erdos874

open Filter Asymptotics

/-- $S_r(A)$: the set of sums $a_1 + \cdots + a_r$ of $r$ distinct elements of $A$, that is, the sums of the $r$-element subsets of $A$. -/
def sumsOfDistinct (r : ℕ) (A : Finset ℕ) : Finset ℕ :=
  (A.powersetCard r).image (fun s => s.sum id)

/-- $A$ is admissible if $S_r(A) \cap S_s(A) = \varnothing$ whenever $r \ne s$ are positive integers. -/
def Admissible (A : Finset ℕ) : Prop :=
  ∀ r s : ℕ, 0 < r → 0 < s → r ≠ s → Disjoint (sumsOfDistinct r A) (sumsOfDistinct s A)

/-- $k(N) = \max\{|A| : A \subseteq [N] \text{ is admissible}\}$, where $[N] = \{1, \ldots, N\}$. The empty set is admissible, so the maximum is over a nonempty finite family. -/
noncomputable def k (N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).powerset.filter Admissible).sup Finset.card

/-- Erdős Problem 874. For $A \subseteq [N]$ let $S_r(A)$ be the set of sums of $r$ distinct elements of $A$, call $A$ admissible if $S_r(A) \cap S_s(A) = \varnothing$ for all positive integers $r \ne s$, and let $k(N)$ be the largest size of an admissible $A \subseteq [N]$. Then $k(N) \sim 2\sqrt{N}$ as $N \to \infty$. -/
theorem erdos_874 :
    (fun N : ℕ => (k N : ℝ)) ~[atTop] (fun N : ℕ => 2 * Real.sqrt N) := by
  sorry

end Erdos874

end Thesis.Erdos874
