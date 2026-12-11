/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1216.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1216. -/
import Mathlib

namespace Thesis.Erdos1216

/-!
# Erdős problem 1216

*Source:* https://www.erdosproblems.com/1216

Stated on the Thesis board for state unit 2387 and accepted after review.
-/

namespace Erdos1216

/-- A tournament: a loopless digraph in which, for every pair of distinct vertices $u, v$, exactly one of $u \to v$ and $v \to u$ is an arc. -/
def IsTournament {V : Type*} (G : Digraph V) : Prop :=
  (∀ v, ¬ G.Adj v v) ∧ ∀ u v, u ≠ v → (G.Adj u v ↔ ¬ G.Adj v u)

/-- `G` contains a transitive subtournament on $k$ vertices: a $k$-element vertex set $S$ such that $u \to v$ and $v \to w$ imply $u \to w$ for all $u, v, w \in S$. -/
def HasTransitiveSubtournament {V : Type*} (G : Digraph V) (k : ℕ) : Prop :=
  ∃ S : Finset V, S.card = k ∧
    ∀ u ∈ S, ∀ v ∈ S, ∀ w ∈ S, G.Adj u v → G.Adj v w → G.Adj u w

/-- $f(n)$: the largest integer $k$ such that every tournament on $n$ vertices contains a transitive subtournament on $k$ vertices. The set is nonempty ($k = 0$) and bounded by $n$, so the supremum is its maximum. -/
noncomputable def f (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∀ G : Digraph (Fin n), IsTournament G → HasTransitiveSubtournament G k}

/-- For every positive integer $n$, $f(n) = \lfloor \log_2 n \rfloor + 1$, where $f(n)$ is the largest $k$ such that every tournament on $n$ vertices contains a transitive subtournament on $k$ vertices. -/
theorem erdos_1216 : ∀ n : ℕ, 1 ≤ n → f n = Nat.log 2 n + 1 := by
  sorry

end Erdos1216

end Thesis.Erdos1216
