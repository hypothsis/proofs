/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos584.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos584. -/
import Mathlib

namespace Thesis.Erdos584

/-!
# Erdős problem 584

*Source:* https://www.erdosproblems.com/584

Stated on the Thesis board for state unit 2467 and accepted after review.
-/

namespace Erdos584

/-- Every two distinct edges of `H` lie on a common cycle of `H` of length at most `k`. -/
def EdgesOnShortCycles {V : Type*} (H : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ e₁ ∈ H.edgeSet, ∀ e₂ ∈ H.edgeSet, e₁ ≠ e₂ →
    ∃ v : V, ∃ p : H.Walk v v, p.IsCycle ∧ p.length ≤ k ∧ e₁ ∈ p.edges ∧ e₂ ∈ p.edges

/-- Every two distinct edges of `H` that share a vertex lie on a common cycle of `H` of length exactly `4`. -/
def AdjacentEdgesOnFourCycles {V : Type*} (H : SimpleGraph V) : Prop :=
  ∀ e₁ ∈ H.edgeSet, ∀ e₂ ∈ H.edgeSet, e₁ ≠ e₂ → (∃ x : V, x ∈ e₁ ∧ x ∈ e₂) →
    ∃ v : V, ∃ p : H.Walk v v, p.IsCycle ∧ p.length = 4 ∧ e₁ ∈ p.edges ∧ e₂ ∈ p.edges

/-- Let $G$ be a graph with $n$ vertices and at least $\delta n^2$ edges. Then there are subgraphs $H_1, H_2 \subseteq G$ such that $H_1$ has at least $c\,\delta^3 n^2$ edges, every two edges of $H_1$ lie on a cycle of $H_1$ of length at most $6$, and every two edges of $H_1$ sharing a vertex lie on a cycle of $H_1$ of length $4$; and $H_2$ has at least $c\,\delta^2 n^2$ edges and every two edges of $H_2$ lie on a cycle of $H_2$ of length at most $8$. The density may depend on $n$: there is one exponent $\gamma > 0$, one absolute constant $c > 0$, and one threshold $N$ such that the claim holds for every $n \ge N$ and every $\delta \ge n^{-\gamma}$, so neither $c$ nor $N$ depends on $\delta$. This is the range $\delta = n^{-c}$ that the record calls the real challenge and the range of Fox and Sudakov's Problem 1.1. The case of fixed $\delta > 0$ with $n$ sufficiently large in terms of $\delta$ is the known case of Duke and Erdős and of Duke, Erdős, and Rödl, and is not the problem. -/
theorem erdos_584 :
    ∃ γ : ℝ, 0 < γ ∧ ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∀ δ : ℝ, (n : ℝ) ^ (-γ) ≤ δ →
      ∀ G : SimpleGraph (Fin n), δ * (n : ℝ) ^ 2 ≤ (G.edgeSet.ncard : ℝ) →
        ∃ H₁ H₂ : SimpleGraph (Fin n), H₁ ≤ G ∧ H₂ ≤ G ∧
          c * δ ^ 3 * (n : ℝ) ^ 2 ≤ (H₁.edgeSet.ncard : ℝ) ∧
          EdgesOnShortCycles H₁ 6 ∧ AdjacentEdgesOnFourCycles H₁ ∧
          c * δ ^ 2 * (n : ℝ) ^ 2 ≤ (H₂.edgeSet.ncard : ℝ) ∧
          EdgesOnShortCycles H₂ 8 := by
  sorry

end Erdos584

end Thesis.Erdos584
