/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos863.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos863. -/
import Mathlib

namespace Thesis.Erdos863

/-!
# Erdős problem 863

*Source:* https://www.erdosproblems.com/863

Stated on the Thesis board for state unit 2516 and accepted after review.
-/

namespace Erdos863

open Filter Asymptotics

/-- The number of solutions of $n = a + b$ with $a, b \in A$ and $a \le b$. -/
def sumReps (A : Finset ℕ) (n : ℕ) : ℕ :=
  ((A ×ˢ A).filter (fun p => p.1 ≤ p.2 ∧ p.1 + p.2 = n)).card

/-- The number of solutions of $n = a - b$ with $a, b \in B$, written as $a = b + n$. -/
def diffReps (B : Finset ℕ) (n : ℕ) : ℕ :=
  ((B ×ˢ B).filter (fun p => p.1 = p.2 + n)).card

/-- The maximal size of $A \subseteq \{1, \ldots, N\}$ such that every $n$ has at most $r$ solutions of $n = a + b$ with $a \le b$ (a $B_2[r]$ set). -/
noncomputable def maxSumSize (r N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).powerset.filter (fun A => ∀ n, sumReps A n ≤ r)).sup Finset.card

/-- The maximal size of $B \subseteq \{1, \ldots, N\}$ such that every $n \ge 1$ has at most $r$ solutions of $n = a - b$ (negative $n$ is symmetric, and $n = 0$ always has $|B|$ solutions). -/
noncomputable def maxDiffSize (r N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).powerset.filter (fun B => ∀ n, 1 ≤ n → diffReps B n ≤ r)).sup Finset.card

/-- Let $r \ge 2$, let $A \subseteq \{1, \ldots, N\}$ be of maximal size with at most $r$ solutions of $n = a + b$, $a \le b$, for every $n$, and let $B \subseteq \{1, \ldots, N\}$ be of maximal size with at most $r$ solutions of $n = a - b$ for every $n \ne 0$. If $|A| \sim c_r N^{1/2}$ and $|B| \sim c_r' N^{1/2}$ as $N \to \infty$, then $c_r \neq c_r'$. -/
theorem erdos_863 :
    ∀ r : ℕ, 2 ≤ r → ∀ c c' : ℝ,
      (fun N : ℕ => (maxSumSize r N : ℝ)) ~[atTop] (fun N : ℕ => c * Real.sqrt N) →
      (fun N : ℕ => (maxDiffSize r N : ℝ)) ~[atTop] (fun N : ℕ => c' * Real.sqrt N) →
      c ≠ c' := by
  sorry

end Erdos863

end Thesis.Erdos863
