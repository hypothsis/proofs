/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos718.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos718. -/
import Mathlib

namespace Thesis.Erdos718

/-!
# Erdős problem 718

*Source:* https://www.erdosproblems.com/718

Stated on the Thesis board for state unit 2489 and accepted after review.
-/

namespace Erdos718

/-- `G` contains a subdivision of the complete graph $K_r$ (a topological $K_r$): there are $r$ distinct branch vertices $b_i$ and, for each pair $i < j$, a path $P_{ij}$ in `G` from $b_i$ to $b_j$, such that no $P_{ij}$ meets a branch vertex other than its own ends $b_i, b_j$, and two different paths share no vertex other than branch vertices. Together these say the paths are internally vertex-disjoint and their interiors avoid the branch vertices; a path may be a single edge. Mathlib has no notion of subdivision or topological minor. -/
def HasSubdivisionOfComplete {V : Type*} (G : SimpleGraph V) (r : ℕ) : Prop :=
  ∃ b : Fin r ↪ V, ∃ P : ∀ i j : Fin r, i < j → G.Walk (b i) (b j),
    (∀ i j (h : i < j), (P i j h).IsPath) ∧
    (∀ i j (h : i < j), ∀ v ∈ (P i j h).support, ∀ k : Fin r, v = b k → k = i ∨ k = j) ∧
    (∀ i j (h : i < j) k l (h' : k < l), (i, j) ≠ (k, l) →
      ∀ v ∈ (P i j h).support, v ∈ (P k l h').support → v ∈ Set.range b)

/-- There is an absolute constant $C > 0$ such that every graph on $n \ge 1$ vertices with at least $C r^2 n$ edges contains a subdivision of $K_r$. -/
theorem erdos_718 :
    ∃ C : ℝ, 0 < C ∧
      ∀ r n : ℕ, 1 ≤ n → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
        C * (r : ℝ) ^ 2 * n ≤ G.edgeFinset.card → HasSubdivisionOfComplete G r := by
  sorry

end Erdos718

end Thesis.Erdos718
