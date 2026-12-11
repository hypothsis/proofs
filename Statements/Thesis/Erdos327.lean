/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos327.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos327. -/
import Mathlib

namespace Thesis.Erdos327

/-!
# Erdős problem 327

*Source:* https://www.erdosproblems.com/327

Stated on the Thesis board for state unit 2419 and accepted after review.
-/

namespace Erdos327

/-- $f_k(N)$ is the largest size of a set $A \subseteq [N] = \{1, \ldots, N\}$ such that $a + b \nmid k a b$ for all distinct $a, b \in A$. -/
def f (k N : ℕ) : ℕ :=
  ((Finset.Icc 1 N).powerset.filter
    (fun A => ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ (a + b ∣ k * a * b))).sup Finset.card

/-- Let $f_2(N)$ be the largest size of a set $A \subseteq [N]$ such that $a + b \nmid 2ab$ for all distinct $a, b \in A$. Then $f_2(N) = o(N)$ as $N \to \infty$. -/
theorem erdos_327 :
    (fun N : ℕ => (f 2 N : ℝ)) =o[Filter.atTop] (fun N : ℕ => (N : ℝ)) := by
  sorry

end Erdos327

end Thesis.Erdos327
