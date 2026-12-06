/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), LovaszPathRemoval.lean, under the MIT License. Vendored by Thesis as Thesis.LovaszPathRemoval. -/
import Mathlib

namespace Thesis.LovaszPathRemoval

/-!
# Lovász's path removal conjecture

*References:*
- [Lo75] Lovász, L., *Problems in graph theory*. Recent Advances in Graph Theory (Proc. Second Czechoslovak Sympos., Prague, 1974), Academia, Prague (1975).
- [CGY03] Chen, G., Gould, R. J. and Yu, X., *Graph connectivity after path removal*. Combinatorica 23 (2003), 185–203.
- [KLRW08] Kawarabayashi, K., Lee, O., Reed, B. and Wollan, P., *A weaker version of Lovász' path removal conjecture*. Journal of Combinatorial Theory, Series B 98 (2008).
- [Open Problem Garden](https://www.openproblemgarden.org/op/lovasz_path_removal_conjecture)
-/

namespace LovaszPathRemoval

/-- `G` is `k`-connected: it has more than `k` vertices and stays connected after deleting any fewer than `k` vertices. -/
def IsKConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  k < Nat.card V ∧ ∀ S : Finset V, S.card < k → (G.induce ((S : Set V)ᶜ)).Connected

/--
For every $k$ there is an $f(k)$ such that the following holds: if $G$ is a finite $f(k)$-connected graph and $s, t$ are vertices of $G$, then $G$ has a path $P$ from $s$ to $t$ such that the graph obtained from $G$ by deleting the vertices of $P$ is $k$-connected. Lovász posed this conjecture in 1975.

The case $k = 1$ follows from a theorem of Tutte (3-connected graphs suffice), and the case $k = 2$ was proved by Chen, Gould and Yu. Kawarabayashi, Lee, Reed and Wollan proved a weaker version in which only the edges of the path are deleted. Even the existence of $f(3)$ is open. The conjecture is open for $k \ge 3$. Here the remaining graph is `G` induced on the vertices off the support of `p`.
-/
theorem lovasz_path_removal (k : ℕ) :
    ∃ f : ℕ, ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), IsKConnected G f →
      ∀ s t : V, ∃ p : G.Walk s t, p.IsPath ∧ IsKConnected (G.induce {v | v ∉ p.support}) k := by
  sorry

end LovaszPathRemoval

end Thesis.LovaszPathRemoval
