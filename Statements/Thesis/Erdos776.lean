/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos776.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos776. -/
import Mathlib

namespace Thesis.Erdos776

/-!
# Erdős problem 776

*Source:* https://www.erdosproblems.com/776

Stated on the Thesis board for state unit 2499 and accepted after review.
-/

namespace Erdos776

open Filter Topology

/-- A family `A` of subsets of $\{1,\ldots,n\}$ (here `Fin n`) as in the problem, with `r`
copies per size: no member is contained in another ($A_i \not\subseteq A_j$ for $i \ne j$, so the
members are distinct and form an antichain), every size that occurs is the size of at least `r`
members, and exactly `s` distinct sizes occur. -/
def GoodFamily (n r s : ℕ) (A : Finset (Finset (Fin n))) : Prop :=
  IsAntichain (· ⊆ ·) (A : Set (Finset (Fin n))) ∧
  (∀ t : ℕ, (∃ B ∈ A, B.card = t) → r ≤ (A.filter fun B => B.card = t).card) ∧
  (A.image Finset.card).card = s

/-- $n_0(r)$: the least $N$ such that for every $n > N$ some such family on $\{1,\ldots,n\}$
achieves $n - 3$ distinct sizes (`sInf`; for $r \ge 2$ such an $N$ exists, as the problem page
reports). -/
noncomputable def n₀ (r : ℕ) : ℕ :=
  sInf {N : ℕ | ∀ n : ℕ, N < n → ∃ A : Finset (Finset (Fin n)), GoodFamily n r (n - 3) A}

/-- Erdős problem 776 (Erdős and Trotter). Let $r\ge 2$ and $A_1,\ldots,A_m\subseteq\{1,\ldots,n\}$
be such that $A_i\not\subseteq A_j$ for all $i\ne j$ and, for any $t$, if some $A_i$ has size $t$
then at least $r$ sets have that size. How large must $n$ be (as a function of $r$) to ensure that
there is such a family which achieves $n-3$ distinct sizes of sets? The answer is known to leading
order (He and Tang: $n_0(2) = 3$, $n_0(3) = 8$, and $2r+2 \le n_0(r) \le 2r + 2\log_2 r + O(\log\log r)$
for $r \ge 4$), and it is stated: $n_0(r) \sim 2r$ as $r \to \infty$, where $n_0(r)$ is the least
threshold beyond which every $n$ admits such a family. -/
theorem erdos_776 :
    Tendsto (fun r : ℕ => (n₀ r : ℝ) / (2 * r)) atTop (𝓝 1) := by
  sorry

end Erdos776

end Thesis.Erdos776
