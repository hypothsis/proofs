/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos736.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos736. -/
import Mathlib

namespace Thesis.Erdos736

/-!
# Erdős problem 736

*Source:* https://www.erdosproblems.com/736

Stated on the Thesis board for state unit 2490 and accepted after review.
-/

namespace Erdos736

universe u v

open Cardinal SimpleGraph

/-- The chromatic number of `G` as a cardinal: the least cardinality of a set of colors `α` for which `G` has a proper coloring `G →g ⊤` with values in `α`. The set is nonempty, since the identity map is a proper coloring with `V` colors. -/
noncomputable def cardChromaticNumber {V : Type u} (G : SimpleGraph V) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ (α : Type u) (_ : G.Coloring α), Cardinal.mk α = κ}

/-- If $G$ has chromatic number $\aleph_1$, then every cardinal $m$ admits a graph $G_m$ of chromatic number $m$ such that every finite subgraph of $G_m$ occurs as a (not necessarily induced) subgraph of $G$. -/
theorem erdos_736 {V : Type u} (G : SimpleGraph V) (hG : cardChromaticNumber G = ℵ₁)
    (m : Cardinal.{v}) :
    ∃ (W : Type v) (Gm : SimpleGraph W), cardChromaticNumber Gm = m ∧
      ∀ H : Gm.Subgraph, H.verts.Finite → H.coe ⊑ G := by
  sorry

end Erdos736

end Thesis.Erdos736
