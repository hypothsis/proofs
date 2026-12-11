/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos356.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos356. -/
import Mathlib

namespace Thesis.Erdos356

/-!
# Erdős problem 356

*Source:* https://www.erdosproblems.com/356

Stated on the Thesis board for state unit 2425 and accepted after review.
-/

namespace Erdos356

/-- The set $S(a)=\{\sum_{i=u}^{v} a_i : 1 \le u \le v \le k\}$ of nonempty consecutive sums of a finite integer sequence $a = (a_1, \ldots, a_k)$, indexed here by `Fin k`. -/
def consecutiveSums {k : ℕ} (a : Fin k → ℤ) : Finset ℤ :=
  ((Finset.univ : Finset (Fin k × Fin k)).filter (fun p => p.1 ≤ p.2)).image
    (fun p => ∑ i ∈ Finset.Icc p.1 p.2, a i)

/-- Is there an absolute constant $c > 0$ and an integer $N_0$ such that, for every integer $N \ge N_0$, there are a positive integer $k$ and integers $1 \le a_1 < \cdots < a_k \le N$ whose set of nonempty consecutive sums $S(a) = \{\sum_{i=u}^{v} a_i : 1 \le u \le v \le k\}$ satisfies $|S(a)| \ge c N^2$? Stated as the answer being yes. -/
theorem erdos_356 :
    ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∃ k : ℕ, 0 < k ∧ ∃ a : Fin k → ℤ, StrictMono a ∧ (∀ i, 1 ≤ a i ∧ a i ≤ N) ∧
        c * (N : ℝ) ^ 2 ≤ ((consecutiveSums a).card : ℝ) := by
  sorry

end Erdos356

end Thesis.Erdos356
