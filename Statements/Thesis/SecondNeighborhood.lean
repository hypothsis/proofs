/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), SecondNeighborhood.lean, under the MIT License. Vendored by Thesis as Thesis.SecondNeighborhood. -/
import Mathlib

namespace Thesis.SecondNeighborhood

/-!
# Seymour's second neighborhood conjecture

*References:*
- [DL95] Dean, N. and Latka, B. J., *Squaring the tournament: an open problem*. Congressus Numerantium 109 (1995), 73–80.
- [Fi96] Fisher, D. C., *Squaring a tournament: a proof of Dean's conjecture*. Journal of Graph Theory 23 (1996), 43–48.
- [Open Problem Garden](https://www.openproblemgarden.org/op/seymours_second_neighbourhood_conjecture)

An oriented graph is modeled by its arc relation `adj` on a finite vertex type, with no loops and no pair of opposite arcs. The second out-neighborhood of `v` is the set of vertices at directed distance exactly two from `v`.
-/

namespace SecondNeighborhood

/--
Every finite nonempty oriented graph has a vertex `v` whose second out-neighborhood is at least as large as its out-neighborhood: at least as many vertices are at directed distance exactly two from `v` as at distance one. Seymour conjectured this in 1990.

Fisher proved it for tournaments (1996, Dean's conjecture), and Chen, Shen and Yuster proved that some vertex has a second out-neighborhood at least about $0.657$ times its out-neighborhood; the conjecture is open. The second out-neighborhood of `v` is written out: vertices other than `v`, not out-neighbors of `v`, reached by an arc from some out-neighbor of `v`. Nonemptiness is needed, since an empty graph has no vertex.
-/
theorem second_neighborhood (V : Type) [Fintype V] [DecidableEq V] [Nonempty V]
    (adj : V → V → Prop) [DecidableRel adj] (hloop : ∀ v, ¬ adj v v)
    (horient : ∀ u v, adj u v → ¬ adj v u) :
    ∃ v, (Finset.univ.filter (adj v)).card ≤
      (Finset.univ.filter (fun w => w ≠ v ∧ ¬ adj v w ∧ ∃ u, adj v u ∧ adj u w)).card := by
  sorry

end SecondNeighborhood

end Thesis.SecondNeighborhood
