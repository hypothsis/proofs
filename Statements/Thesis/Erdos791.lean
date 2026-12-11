/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos791.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos791. -/
import Mathlib

namespace Thesis.Erdos791

/-!
# Erdős problem 791

*Source:* https://www.erdosproblems.com/791

Stated on the Thesis board for state unit 2504 and accepted after review.
-/

namespace Erdos791

/-- $A \subseteq \{0, 1, \ldots, n\}$ and $\{0, 1, \ldots, n\} \subseteq A + A$, where $A + A = \{a + a' : a, a' \in A\}$ and $a = a'$ is allowed. -/
def IsBasisFor (n : ℕ) (A : Finset ℕ) : Prop :=
  (∀ a ∈ A, a ≤ n) ∧ ∀ m ≤ n, ∃ a ∈ A, ∃ a' ∈ A, a + a' = m

/-- $g(n) = \min\{|A| : A \subseteq \{0, 1, \ldots, n\},\ \{0, 1, \ldots, n\} \subseteq A + A\}$. The set is nonempty, since $A = \{0, 1, \ldots, n\}$ qualifies ($m = m + 0$), so the infimum is attained. -/
noncomputable def g (n : ℕ) : ℕ :=
  sInf {k : ℕ | ∃ A : Finset ℕ, IsBasisFor n A ∧ A.card = k}

/-- For an integer $n \ge 0$ let $g(n)$ be the least size of a set $A \subseteq \{0, 1, \ldots, n\}$ with $\{0, 1, \ldots, n\} \subseteq A + A$. Is $g(n) \sim 2\sqrt{n}$? Stated as the answer being yes: $g(n) / (2\sqrt{n}) \to 1$ as $n \to \infty$. -/
theorem erdos_791 :
    Asymptotics.IsEquivalent Filter.atTop (fun n : ℕ => (g n : ℝ))
      (fun n : ℕ => 2 * Real.sqrt n) := by
  sorry

end Erdos791

end Thesis.Erdos791
