/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos62.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos62. -/
import Mathlib

namespace Thesis.Erdos62

/-!
# Erdős problem 62

*Source:* https://www.erdosproblems.com/62

Stated on the Thesis board for state unit 2476 and accepted after review.
-/

namespace Erdos62

universe u

/-- The chromatic number of `G` as a cardinal: the least cardinality of a set of colors admitting a proper coloring of `G`. The set is never empty, since `V` itself colors `G` by the identity. -/
noncomputable def chromaticCardinal {V : Type u} (G : SimpleGraph V) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ α : Type u, Cardinal.mk α = κ ∧ Nonempty (G.Coloring α)}

/-- If $G_1, G_2$ are two graphs with chromatic number $\aleph_1$, then there exists a graph $G$ with chromatic number $4$ which is a subgraph of both $G_1$ and $G_2$ (that is, isomorphic to a subgraph of each). -/
theorem erdos_62 :
    ∀ (V₁ V₂ : Type) (G₁ : SimpleGraph V₁) (G₂ : SimpleGraph V₂),
      chromaticCardinal G₁ = Cardinal.aleph 1 → chromaticCardinal G₂ = Cardinal.aleph 1 →
      ∃ (W : Type) (G : SimpleGraph W),
        G.chromaticNumber = 4 ∧ G.IsContained G₁ ∧ G.IsContained G₂ := by
  sorry

end Erdos62

end Thesis.Erdos62
