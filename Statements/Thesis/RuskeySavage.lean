/- From Thesis (https://git.thsis.org/thsis/checker, commit a7f9ec2d840b0b34212af47bb3dfb85622086de9), RuskeySavage.lean, under the MIT License. Vendored by Thesis as Thesis.RuskeySavage. -/
import Mathlib

namespace Thesis.RuskeySavage

/-!
# The Ruskey–Savage problem: matchings extend to Hamiltonian cycles in hypercubes

*References:*
- [RS93] Ruskey, F. and Savage, C. D., *Hamilton cycles that extend transposition matchings in Cayley graphs of $S_n$*. SIAM Journal on Discrete Mathematics 6 (1993), 152–166.
- [Kr96] Kreweras, G., *Matchings and Hamiltonian cycles on hypercubes*. Bulletin of the Institute of Combinatorics and its Applications 16 (1996), 87–91.
- [Fi07] Fink, J., *Perfect matchings extend to Hamilton cycles in hypercubes*. Journal of Combinatorial Theory, Series B 97 (2007), 1074–1076.
- [Open Problem Garden](https://www.openproblemgarden.org/op/matchings_extends_to_hamilton_cycles_in_hypercubes)
-/

namespace RuskeySavage

/-- The `n`-dimensional hypercube $Q_n$: vertices are binary words of length `n`, adjacent when they differ in exactly one coordinate. -/
def hypercube (n : ℕ) : SimpleGraph (Fin n → Bool) :=
  SimpleGraph.fromRel fun x y => hammingDist x y = 1

/--
For every $n \ge 2$, every matching of the hypercube $Q_n$ is contained in a Hamiltonian cycle of $Q_n$. Ruskey and Savage asked this in 1993 (Question 3 of their paper); the expected answer is yes, and that direction is stated.

Fink proved it for perfect matchings, settling a conjecture of Kreweras, and the answer is known to be yes for $n \le 4$; it is open in general. The bound $n \ge 2$ is needed because $Q_1$ is a single edge, which is not a cycle. A matching is a set `M` of edges of $Q_n$ with every vertex on at most one of them.
-/
theorem ruskey_savage (n : ℕ) (hn : 2 ≤ n) (M : Set (Sym2 (Fin n → Bool)))
    (hM : M ⊆ (hypercube n).edgeSet) (hmatch : ∀ v, {e ∈ M | v ∈ e}.ncard ≤ 1) :
    ∃ (u : Fin n → Bool) (c : (hypercube n).Walk u u),
      c.IsHamiltonianCycle ∧ ∀ e ∈ M, e ∈ c.edges := by
  sorry

end RuskeySavage

end Thesis.RuskeySavage
