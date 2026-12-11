/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos301.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos301. -/
import Mathlib

namespace Thesis.Erdos301

/-!
# Erdős problem 301

*Source:* https://www.erdosproblems.com/301

Stated on the Thesis board for state unit 2417 and accepted after review.
-/

namespace Erdos301

open Filter Topology

/-- A finite set $A$ of positive integers admits no relation $\frac1a=\frac1{b_1}+\cdots+\frac1{b_k}$ with $k\ge 2$ and $a,b_1,\ldots,b_k$ pairwise distinct elements of $A$. The summands form a finset $B\subseteq A$ with $|B|=k\ge 2$ and $a\notin B$. -/
def NoUnitFractionRelation (A : Finset ℕ) : Prop :=
  ¬ ∃ a ∈ A, ∃ B ⊆ A, a ∉ B ∧ 2 ≤ B.card ∧ (1 / (a : ℚ)) = ∑ b ∈ B, 1 / (b : ℚ)

open Classical in
/-- $f(N)$: the maximum cardinality of a set $A\subseteq[N]=\{1,\ldots,N\}$ with no such relation. The empty set qualifies, so the maximum exists. -/
noncomputable def f (N : ℕ) : ℕ :=
  ((Finset.Icc 1 N).powerset.filter NoUnitFractionRelation).sup Finset.card

/-- For a positive integer $N$ let $f(N)$ be the maximum cardinality of a set $A\subseteq[N]=\{1,\ldots,N\}$ for which there are no integer $k\ge 2$ and pairwise distinct $a,b_1,\ldots,b_k\in A$ with $\frac1a=\frac1{b_1}+\cdots+\frac1{b_k}$. Then $f(N)=\left(\frac12+o(1)\right)N$ as $N\to\infty$, that is, $f(N)/N\to\frac12$. -/
theorem erdos_301 :
    Tendsto (fun N : ℕ => (f N : ℝ) / N) atTop (𝓝 (1 / 2)) := by
  sorry

end Erdos301

end Thesis.Erdos301
