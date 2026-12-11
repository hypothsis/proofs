/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos809.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos809. -/
import Mathlib

namespace Thesis.Erdos809

/-!
# Erdős problem 809

*Source:* https://www.erdosproblems.com/809

Stated on the Thesis board for state unit 2510 and accepted after review.
-/

namespace Erdos809

open SimpleGraph Filter Asymptotics

/-- The edge-colouring `c` of `G` makes every copy of the cycle $C_{2k+1}$ in `G` rainbow: for every subgraph of `G` isomorphic to $C_{2k+1}$, given as an injective homomorphism from `cycleGraph (2 * k + 1)` into `G`, the colours on its edges are pairwise distinct. -/
def OddCyclesRainbow {V K : Type*} (k : ℕ) (G : SimpleGraph V) (c : G.EdgeLabeling K) : Prop :=
  ∀ f : (cycleGraph (2 * k + 1)).Copy G, Function.Injective (c.pullback f.toHom)

/-- $F_k(n)$: the least integer $r$ for which there exist a graph $G$ on $n$ vertices with exactly $e_n = \lfloor n^2/4 \rfloor + 1$ edges and an edge-colouring $c : E(G) \to \{1, \ldots, r\}$ (here `Fin r`) under which every subgraph of $G$ isomorphic to $C_{2k+1}$ has pairwise distinct colours on its edges. -/
noncomputable def F (k n : ℕ) : ℕ :=
  sInf {r : ℕ | ∃ G : SimpleGraph (Fin n), G.edgeSet.ncard = n ^ 2 / 4 + 1 ∧
    ∃ c : G.EdgeLabeling (Fin r), OddCyclesRainbow k G c}

/-- For every fixed integer $k \geq 3$, $F_k(n) \sim n^2/8$ as $n \to \infty$, where $F_k(n)$ is the least $r$ such that some graph on $n$ vertices with exactly $\lfloor n^2/4 \rfloor + 1$ edges has an edge-colouring with $r$ colours in which every copy of $C_{2k+1}$ is rainbow. -/
theorem erdos_809 : ∀ k : ℕ, 3 ≤ k →
    (fun n : ℕ => (F k n : ℝ)) ~[atTop] (fun n : ℕ => (n : ℝ) ^ 2 / 8) := by
  sorry

end Erdos809

end Thesis.Erdos809
