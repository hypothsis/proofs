/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos374.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos374. -/
import Mathlib

namespace Thesis.Erdos374

/-!
# Erdős problem 374

*Source:* https://www.erdosproblems.com/374

Stated on the Thesis board for state unit 2427 and accepted after review.
-/

namespace Erdos374

/-- `HasRep m k`: there are integers $1 \le a_1 < \cdots < a_k = m$ such that $a_1! \cdots a_k!$ is a perfect square. A strictly increasing tuple ending at `m` is the same as a `k`-element subset of $\{1, \dots, m\}$ containing `m`. -/
def HasRep (m k : ℕ) : Prop :=
  ∃ s : Finset ℕ, s.card = k ∧ s ⊆ Finset.Icc 1 m ∧ m ∈ s ∧
    IsSquare (∏ a ∈ s, a.factorial)

/-- $F(m)$: the least $k \ge 2$ with `HasRep m k`, and $\infty$ (`⊤`) if there is none. -/
noncomputable def F (m : ℕ) : ℕ∞ :=
  sInf ((fun k : ℕ => (k : ℕ∞)) '' {k : ℕ | 2 ≤ k ∧ HasRep m k})

/-- $D_k(n) = \#\{m : 2 \le m \le n,\ F(m) = k\}$. -/
noncomputable def D (k n : ℕ) : ℕ :=
  {m : ℕ | 2 ≤ m ∧ m ≤ n ∧ F m = k}.ncard

/-- For $m \ge 2$ let $F(m)$ be the least $k \ge 2$ such that there are integers $1 \le a_1 < \cdots < a_k = m$ with $a_1! \cdots a_k!$ a square ($F(m) = \infty$ if none exists), and let $D_6(n) = \#\{m \le n : m \ge 2,\ F(m) = 6\}$. Then $D_6(n) \gg n$: there is $c > 0$ with $D_6(n) \ge c\, n$ for all sufficiently large $n$. -/
theorem erdos_374 :
    ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n → c * (n : ℝ) ≤ (D 6 n : ℝ) := by
  sorry

end Erdos374

end Thesis.Erdos374
