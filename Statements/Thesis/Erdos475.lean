/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos475.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos475. -/
import Mathlib

namespace Thesis.Erdos475

/-!
# Erdős problem 475

*Source:* https://www.erdosproblems.com/475

Stated on the Thesis board for state unit 2443 and accepted after review.
-/

namespace Erdos475

/-- Graham's rearrangement conjecture. For every prime $p$ and every set $A \subseteq \mathbb{F}_p \setminus \{0\}$ with $t = |A|$, there is an ordering $a_1, \ldots, a_t$ of the elements of $A$ whose nonempty partial sums are pairwise distinct: $\sum_{k=1}^{i} a_k \ne \sum_{k=1}^{j} a_k$ for every $1 \le i < j \le t$. Here the ordering is an injection $a : \{0, \ldots, t-1\} \to A$ and the $i$-th partial sum is $\sum_{k \le i} a_k$. -/
theorem erdos_475 :
    ∀ (p : ℕ), p.Prime → ∀ (A : Finset (ZMod p)), (0 : ZMod p) ∉ A →
      ∃ a : Fin A.card → ZMod p,
        Function.Injective a ∧ (∀ i, a i ∈ A) ∧
          Function.Injective (fun i : Fin A.card => ∑ k ∈ Finset.Iic i, a k) := by
  sorry

end Erdos475

end Thesis.Erdos475
