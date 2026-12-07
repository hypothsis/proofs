/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), BurrOrientedTrees.lean, under the MIT License. Vendored by Thesis as Thesis.BurrOrientedTrees. -/
import Mathlib

namespace Thesis.BurrOrientedTrees

/-!
# Burr's conjecture on oriented trees

*References:*
- [Bu80] Burr, S. A., *Subtrees of directed graphs and hypergraphs*. Proceedings of the Eleventh Southeastern Conference on Combinatorics, Graph Theory and Computing (1980), Congressus Numerantium 28, 227–239.
- [AHLSST13] Addario-Berry, L., Havet, F., Linhares Sales, C., Reed, B. and Thomassé, S., *Oriented trees in digraphs*. Discrete Mathematics 313 (2013), 967–974.
- [BGR24] Bessy, S., Gonçalves, D. and Reinald, A., *Oriented trees in $O(k\sqrt{k})$-chromatic digraphs, a subquadratic bound for Burr's conjecture*. [arXiv:2402.19351](https://arxiv.org/abs/2402.19351)
- [Open Problem Garden](https://www.openproblemgarden.org/op/oriented_trees_in_n_chromatic_digraphs)

A digraph is given by its arc relation. Its chromatic number is that of its underlying graph `SimpleGraph.fromRel adj`, where `u` and `v` are adjacent when `u ≠ v` and there is an arc between them in either direction.
-/

namespace BurrOrientedTrees

/-- `T` is an oriented tree on `Fin k`: no loops, no pair of opposite arcs, and the underlying graph is a tree. -/
def IsOrientedTree {k : ℕ} (T : Fin k → Fin k → Prop) : Prop :=
  (∀ a, ¬ T a a) ∧ (∀ a b, T a b → ¬ T b a) ∧ (SimpleGraph.fromRel T).IsTree

/--
Every digraph with chromatic number at least $2k - 2$ contains every oriented tree on $k$ vertices as a subdigraph. Burr conjectured this in 1980. It would be sharp, and it generalizes Sumner's conjecture on tournaments. The best general bounds are of order $k^2/2$ (Addario-Berry et al.) and $O(k\sqrt{k})$ (Bessy, Gonçalves and Reinald). It is open.

Chromatic number at least $2k - 2$ is written as not being $(2k - 3)$-colorable. The trivial case $k = 1$ is left out so that the truncated subtraction `2 * k - 3` on `ℕ` is never evaluated below zero.
-/
theorem burr_oriented_trees (V : Type) [Fintype V] (adj : V → V → Prop) (k : ℕ) (hk : 2 ≤ k)
    (hχ : ¬ (SimpleGraph.fromRel adj).Colorable (2 * k - 3))
    (T : Fin k → Fin k → Prop) (hT : IsOrientedTree T) :
    ∃ f : Fin k ↪ V, ∀ a b, T a b → adj (f a) (f b) := by
  sorry

end BurrOrientedTrees

end Thesis.BurrOrientedTrees
