/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1006.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1006. -/
import Mathlib

namespace Thesis.Erdos1006

/-!
# Erdős problem 1006

*Source:* https://www.erdosproblems.com/1006

Stated on the Thesis board for state unit 2348 and accepted after review.
-/

namespace Erdos1006

/-- `D` is an orientation of `G`: every arc of `D` is an edge of `G`, and each edge of `G` is directed in exactly one of its two directions. -/
def IsOrientation {V : Type} (G : SimpleGraph V) (D : V → V → Prop) : Prop :=
  (∀ u v, D u v → G.Adj u v) ∧ (∀ u v, G.Adj u v → (D u v ↔ ¬ D v u))

/-- The directed graph `D` has no directed cycle: no vertex reaches itself by a nonempty directed path. -/
def IsAcyclic {V : Type} (D : V → V → Prop) : Prop :=
  ∀ v, ¬ Relation.TransGen D v v

/-- The orientation obtained from `D` by reversing the arc `u → v` (to `v → u`) and keeping every other arc. -/
def reverseArc {V : Type} (D : V → V → Prop) (u v : V) : V → V → Prop :=
  fun x y => (D x y ∧ ¬ (x = u ∧ y = v)) ∨ (x = v ∧ y = u)

/-- Erdős Problem 1006 (credited to Ore). Let `G` be a (finite) graph with girth `> 4`, that is, with no cycles of length `3` or `4`. Can the edges of `G` always be directed so that there is no directed cycle, and reversing the direction of any one edge also creates no directed cycle? Stated as the answer being yes: every such graph has an acyclic orientation `D` such that, for every arc `u → v` of `D`, the orientation with that arc reversed is again acyclic. -/
theorem erdos_1006 :
    ∀ (V : Type) [Finite V] (G : SimpleGraph V), 4 < G.egirth →
      ∃ D : V → V → Prop, IsOrientation G D ∧ IsAcyclic D ∧
        ∀ u v, D u v → IsAcyclic (reverseArc D u v) := by
  sorry

end Erdos1006

end Thesis.Erdos1006
