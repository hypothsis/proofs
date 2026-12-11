/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos925.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos925. -/
import Mathlib

namespace Thesis.Erdos925

/-!
# Erdős problem 925

*Source:* https://www.erdosproblems.com/925

Stated on the Thesis board for state unit 2529 and accepted after review.
-/

namespace Erdos925

/-- A graph `G` admits a triangle-free two-coloring of its edges: there is a red subgraph
`R ≤ G` such that neither the red edges `R` nor the blue edges `G \ R` contain a triangle. -/
def AdmitsTriangleFreeTwoColoring {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ R : SimpleGraph V, R ≤ G ∧ R.CliqueFree 3 ∧ (G \ R).CliqueFree 3

/-- Are there absolute constants $\delta > 0$, $c > 0$, and $n_0$ such that every finite simple
graph $G$ on $n \ge n_0$ vertices whose edges admit a red/blue coloring with no monochromatic
triangle satisfies $\alpha(G) \ge c\, n^{1/3 + \delta}$? Stated as the answer being yes. -/
theorem erdos_925 :
    ∃ δ : ℝ, 0 < δ ∧ ∃ c : ℝ, 0 < c ∧ ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      ∀ G : SimpleGraph (Fin n), AdmitsTriangleFreeTwoColoring G →
        ∃ s : Finset (Fin n), G.IsIndepSet (s : Set (Fin n)) ∧
          c * (n : ℝ) ^ ((1 : ℝ) / 3 + δ) ≤ (s.card : ℝ) := by
  sorry

end Erdos925

end Thesis.Erdos925
