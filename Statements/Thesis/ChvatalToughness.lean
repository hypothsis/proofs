/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), ChvatalToughness.lean, under the MIT License. Vendored by Thesis as Thesis.ChvatalToughness. -/
import Mathlib

namespace Thesis.ChvatalToughness

/-!
# Chvátal's toughness conjecture

*References:*
- [Ch73] Chvátal, V., *Tough graphs and hamiltonian circuits*. Discrete Mathematics 5 (1973), 215–228.
- [BBV00] Bauer, D., Broersma, H. J. and Veldman, H. J., *Not every 2-tough graph is Hamiltonian*. Discrete Applied Mathematics 99 (2000), 317–321.
- [Wikipedia](https://en.wikipedia.org/wiki/Graph_toughness)
-/

namespace ChvatalToughness

open SimpleGraph

/-- `G` is `t`-tough: whenever deleting a vertex set `S` leaves at least two components, the number of components is at most `|S| / t`. -/
def IsTough {V : Type*} (G : SimpleGraph V) (t : ℝ) : Prop :=
  ∀ S : Finset V, 2 ≤ Nat.card (G.induce ((S : Set V)ᶜ)).ConnectedComponent →
    t * Nat.card (G.induce ((S : Set V)ᶜ)).ConnectedComponent ≤ S.card

/--
There is a constant $t$ such that every $t$-tough graph on at least three vertices is Hamiltonian. Chvátal conjectured this in 1973. Bauer, Broersma and Veldman showed that $t$ would have to be at least $9/4$. The conjecture is open.

The bound $n \geq 3$ is needed because the complete graph on two vertices is $t$-tough for every $t$ (no vertex set disconnects it) but has no Hamiltonian cycle.
-/
theorem chvatal_toughness :
    ∃ t : ℝ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 3 ≤ n → IsTough G t → G.IsHamiltonian := by
  sorry

end ChvatalToughness

end Thesis.ChvatalToughness
