/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos778.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos778. -/
import Mathlib

namespace Thesis.Erdos778

/-!
# Erdős problem 778

*Source:* https://www.erdosproblems.com/778

Stated on the Thesis board for state unit 2500 and accepted after review.
-/

namespace Erdos778

/-- The edge set $E(K_n) = \binom{V}{2}$ of the complete graph on $V = \mathrm{Fin}\,n$: all non-diagonal unordered pairs. -/
def allEdges (n : ℕ) : Finset (Sym2 (Fin n)) :=
  Finset.univ.filter (fun e => ¬ e.IsDiag)

/-- The edges of $K_n$ claimed by neither player when Alice holds $A$ and Bob holds $B$. -/
def unclaimed (n : ℕ) (A B : Finset (Sym2 (Fin n))) : Finset (Sym2 (Fin n)) :=
  allEdges n \ (A ∪ B)

/-- The graph $(V, S)$ with vertex set $V = \mathrm{Fin}\,n$ and edge set $S$. -/
def graphOf (n : ℕ) (S : Finset (Sym2 (Fin n))) : SimpleGraph (Fin n) :=
  SimpleGraph.fromEdgeSet (S : Set (Sym2 (Fin n)))

/-- `bobWinsFrom n k aliceToMove A B` holds when, from the position in which Alice has claimed $A$, Bob has claimed $B$, $k$ edges of $K_n$ remain unclaimed, and `aliceToMove` says whether Alice moves next, Bob can force the final position to satisfy $\omega((V,A)) \le \omega((V,B))$, that is, Alice does not win. It is the backward-induction value of the game: at Alice's turn every unclaimed edge she may take must leave a Bob win, at Bob's turn some unclaimed edge must. Started from $(\emptyset, \emptyset)$ with $k = |E(K_n)|$, the number of unclaimed edges stays equal to $k$, so the game ends exactly when $k = 0$. -/
def bobWinsFrom (n : ℕ) : ℕ → Bool → Finset (Sym2 (Fin n)) → Finset (Sym2 (Fin n)) → Prop
  | 0, _, A, B => (graphOf n A).cliqueNum ≤ (graphOf n B).cliqueNum
  | k + 1, true, A, B => ∀ e ∈ unclaimed n A B, bobWinsFrom n k false (insert e A) B
  | k + 1, false, A, B => ∃ e ∈ unclaimed n A B, bobWinsFrom n k true A (insert e B)

/-- For every integer $n \geq 3$, in the game where Alice and Bob alternately claim previously unclaimed edges of $K_n$ on $V = [n]$, Alice first, until every edge is claimed, with Alice's edges $A$ and Bob's edges $B$, and Alice winning exactly when $\omega((V,A)) > \omega((V,B))$, Bob has a winning strategy (Erdős's conjecture). -/
theorem erdos_778 : ∀ n : ℕ, 3 ≤ n → bobWinsFrom n (allEdges n).card true ∅ ∅ := by
  sorry

end Erdos778

end Thesis.Erdos778
