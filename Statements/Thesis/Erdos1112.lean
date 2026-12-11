/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos1112.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1112. -/
import Mathlib

namespace Thesis.Erdos1112

/-!
# Erdős problem 1112

*Source:* https://www.erdosproblems.com/1112

Stated on the Thesis board for state unit 2364 and accepted after review.
-/

namespace Erdos1112

/-- `B = {b_0 < b_1 < ⋯}` is a strictly increasing sequence of positive integers with ratio at least `r`: $b_{i+1} \ge r\, b_i$ for every $i$. -/
def IsLacunaryWith (r : ℕ) (b : ℕ → ℕ) : Prop :=
  StrictMono b ∧ 0 < b 0 ∧ ∀ i, r * b i ≤ b (i + 1)

/-- `A = {a_0 < a_1 < ⋯}` is a sequence of positive integers whose consecutive gaps lie in $[d_1, d_2]$, written additively to avoid natural-number subtraction. -/
def HasGapsIn (d₁ d₂ : ℕ) (a : ℕ → ℕ) : Prop :=
  0 < a 0 ∧ ∀ i, a i + d₁ ≤ a (i + 1) ∧ a (i + 1) ≤ a i + d₂

/-- The $k$-fold sumset $kA = \{a_{i_1} + \cdots + a_{i_k}\}$ (repeated summands allowed) misses every term of `b`. -/
def SumsetAvoids (k : ℕ) (a b : ℕ → ℕ) : Prop :=
  ∀ (f : Fin k → ℕ) (n : ℕ), ∑ j, a (f j) ≠ b n

/-- The ratio `r` works for `k, d₁, d₂`: every lacunary `B` with ratio at least `r` admits a sequence `A` with gaps in $[d_1, d_2]$ and $(kA) \cap B = \emptyset$. -/
def RatioWorks (k d₁ d₂ r : ℕ) : Prop :=
  ∀ b : ℕ → ℕ, IsLacunaryWith r b → ∃ a : ℕ → ℕ, HasGapsIn d₁ d₂ a ∧ SumsetAvoids k a b

/-- Let $1 \le d_1 < d_2$ and $k \ge 3$. Does there exist an integer $r$ such that for every lacunary sequence of positive integers $B = \{b_1 < \cdots\}$ with $b_{i+1} \ge r b_i$ there is a sequence of positive integers $A = \{a_1 < \cdots\}$ with $d_1 \le a_{i+1} - a_i \le d_2$ for all $i \ge 1$ and $(kA) \cap B = \emptyset$, where $kA$ is the $k$-fold sumset? Read for all such $(d_1, d_2, k)$ at once the answer is no (for $d_1 = 1, d_2 = 2$ elementarily, and for $(d_1, d_2, k) = (2, 3, 3)$ by Bollobás, Hegyvári, and Jin), so the problem is which triples admit such an $r$; the statement is the proposed answer: such an $r$ exists exactly when $d_2 \ge k + 1$. -/
theorem erdos_1112 :
    ∀ k d₁ d₂ : ℕ, 3 ≤ k → 1 ≤ d₁ → d₁ < d₂ →
      ((∃ r : ℕ, RatioWorks k d₁ d₂ r) ↔ k + 1 ≤ d₂) := by
  sorry

end Erdos1112

end Thesis.Erdos1112
