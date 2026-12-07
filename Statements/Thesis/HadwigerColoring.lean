/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), HadwigerColoring.lean, under the MIT License. Vendored by Thesis as Thesis.HadwigerColoring. -/
import Mathlib

namespace Thesis.HadwigerColoring

/-!
# Hadwiger's conjecture

*References:*
- [Ha43] Hadwiger, H., *Über eine Klassifikation der Streckenkomplexe*. Vierteljahrsschrift der Naturforschenden Gesellschaft in Zürich 88 (1943), 133–142.
- [RST93] Robertson, N., Seymour, P. and Thomas, R., *Hadwiger's conjecture for $K_6$-free graphs*. Combinatorica 13 (1993), 279–361.
- [Wikipedia](https://en.wikipedia.org/wiki/Hadwiger_conjecture_(graph_theory))

A clique minor of order `t` is given by its branch sets: `t` pairwise disjoint vertex sets, each inducing a connected subgraph, with an edge between every two of them. Contracting each branch set gives the complete graph $K_t$.
-/

namespace HadwigerColoring

open SimpleGraph

/-- `G` has a $K_t$ minor: `t` pairwise disjoint vertex sets, each inducing a connected (so nonempty) subgraph, with an edge of `G` between any two of them. -/
def HasCliqueMinor {V : Type*} (G : SimpleGraph V) (t : ℕ) : Prop :=
  ∃ B : Fin t → Set V, (∀ i, (G.induce (B i)).Connected) ∧
    (∀ i j, i ≠ j → Disjoint (B i) (B j)) ∧
    ∀ i j, i ≠ j → ∃ u ∈ B i, ∃ v ∈ B j, G.Adj u v

/--
Every finite graph that is not $t$-colorable has a $K_{t+1}$ minor; equivalently, a graph with no $K_{t+1}$ minor can be properly colored with $t$ colors. Hadwiger conjectured this in 1943.

The cases $t \le 3$ are elementary, $t = 4$ is equivalent to the four color theorem (Wagner), and $t = 5$ was proved by Robertson, Seymour and Thomas (1993), also using the four color theorem. It is open for every $t \ge 6$, that is, for $K_7$ minors and beyond.
-/
theorem hadwiger (V : Type) [Fintype V] (G : SimpleGraph V) (t : ℕ) (hχ : ¬ G.Colorable t) :
    HasCliqueMinor G (t + 1) := by
  sorry

end HadwigerColoring

end Thesis.HadwigerColoring
