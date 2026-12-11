/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos738.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos738. -/
import Mathlib

namespace Thesis.Erdos738

/-!
# Erdős problem 738

*Source:* https://www.erdosproblems.com/738

Stated on the Thesis board for state unit 2491 and accepted after review.
-/

namespace Erdos738

/-- If $G$ has infinite chromatic number and is triangle-free (contains no $K_3$), then $G$ contains every (finite) tree $T$ as an induced subgraph. Here a tree on $n$ vertices is a simple graph on `Fin n` that is a tree, infinite chromatic number is `G.chromaticNumber = ⊤` (no finite proper coloring), triangle-free is `G.CliqueFree 3`, and an induced copy is an embedding `T ↪g G` (injective, preserving adjacency and non-adjacency). -/
theorem erdos_738 :
    ∀ (V : Type) (G : SimpleGraph V), G.CliqueFree 3 → G.chromaticNumber = ⊤ →
      ∀ (n : ℕ) (T : SimpleGraph (Fin n)), T.IsTree → T.IsIndContained G := by
  sorry

end Erdos738

end Thesis.Erdos738
