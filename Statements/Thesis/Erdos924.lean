/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos924.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos924. -/
import Mathlib

namespace Thesis.Erdos924

/-!
# Erdős problem 924

*Source:* https://www.erdosproblems.com/924

Stated on the Thesis board for state unit 2528 and accepted after review.
-/

namespace Erdos924

/-- Every colouring of the edges of `G` with `k` colours has a monochromatic `K_l`. A colouring is
given on all pairs `Sym2 V`; only its values on edges of `G` matter, so this ranges over exactly the
edge colourings `E(G) → {1, …, k}`. -/
def ArrowsMonoClique {V : Type} (G : SimpleGraph V) (k l : ℕ) : Prop :=
  ∀ c : Sym2 V → Fin k, ∃ s : Finset V, G.IsNClique l s ∧ ∃ i : Fin k,
    ∀ x ∈ s, ∀ y ∈ s, x ≠ y → c s(x, y) = i

/-- Erdős Problem 924 (Erdős and Hajnal). For integers `l ≥ 3` and `k ≥ 2`, is there a finite simple
graph `G` with no complete subgraph on `l + 1` vertices such that every edge-colouring of `G` with
colours from `{1, …, k}` has a monochromatic complete subgraph on `l` vertices? (The colours need
not all be used.) A finite graph is taken on vertex set `Fin n`. -/
theorem erdos_924 :
    ∀ l k : ℕ, 3 ≤ l → 2 ≤ k →
      ∃ n : ℕ, ∃ G : SimpleGraph (Fin n), G.CliqueFree (l + 1) ∧ ArrowsMonoClique G k l := by
  sorry

end Erdos924

end Thesis.Erdos924
