/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos632.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos632. -/
import Mathlib

namespace Thesis.Erdos632

/-!
# Erdős problem 632

*Source:* https://www.erdosproblems.com/632

Stated on the Thesis board for state unit 2480 and accepted after review.
-/

namespace Erdos632

/-- A graph `G` is `(a:b)`-choosable if for every list assignment `L` giving each vertex a set `L v` of exactly `a` colors (colors are natural numbers), there is an `(L:b)`-coloring: a choice of a subset `φ v ⊆ L v` of exactly `b` colors at every vertex such that adjacent vertices receive disjoint subsets. -/
def IsChoosable {V : Type*} (G : SimpleGraph V) (a b : ℕ) : Prop :=
  ∀ L : V → Finset ℕ, (∀ v, (L v).card = a) →
    ∃ φ : V → Finset ℕ, (∀ v, φ v ⊆ L v ∧ (φ v).card = b) ∧
      ∀ u v, G.Adj u v → Disjoint (φ u) (φ v)

/-- For all integers $1 \le b \le a$, every positive integer $m$, and every (finite) graph $G$, if $G$ is $(a:b)$-choosable then $G$ is $(am:bm)$-choosable. -/
theorem erdos_632 :
    ∀ (a b m : ℕ), 1 ≤ b → b ≤ a → 1 ≤ m →
      ∀ (V : Type) [Finite V] (G : SimpleGraph V),
        IsChoosable G a b → IsChoosable G (a * m) (b * m) := by
  sorry

end Erdos632

end Thesis.Erdos632
