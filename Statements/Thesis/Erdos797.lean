/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos797.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos797. -/
import Mathlib

namespace Thesis.Erdos797

/-!
# Erdős problem 797

*Source:* https://www.erdosproblems.com/797

Stated on the Thesis board for state unit 2506 and accepted after review.
-/

namespace Erdos797

/-- A colouring `c` of `G` is acyclic when it is proper and, for every two colours `i` and `j`, the subgraph of `G` induced by the vertices coloured `i` or `j` is a forest. -/
def IsAcyclicColoring {V α : Type*} (G : SimpleGraph V) (c : V → α) : Prop :=
  (∀ u v, G.Adj u v → c u ≠ c v) ∧
    ∀ i j : α, (G.induce {v | c v = i ∨ c v = j}).IsAcyclic

/-- Let $a(d) = \max\{\chi_a(G) : \Delta(G) \le d\}$, the largest acyclic chromatic number of a finite graph of maximum degree at most $d$. Then $\lim_{d\to\infty} a(d)/d^2 = 0$, that is, $a(d) = o(d^2)$: for every $\varepsilon > 0$ there is $D$ such that for all $d \ge D$, every finite graph $G$ with $\Delta(G) \le d$ has an acyclic colouring with at most $\varepsilon d^2$ colours. -/
theorem erdos_797 :
    ∀ ε : ℝ, 0 < ε → ∃ D : ℕ, ∀ d : ℕ, D ≤ d →
      ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
        G.maxDegree ≤ d →
          ∃ (k : ℕ) (c : V → Fin k),
            IsAcyclicColoring G c ∧ (k : ℝ) ≤ ε * (d : ℝ) ^ 2 := by
  sorry

end Erdos797

end Thesis.Erdos797
