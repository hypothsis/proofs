/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1076.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1076. -/
import Mathlib

namespace Thesis.Erdos1076

/-!
# Erdős problem 1076

*Source:* https://www.erdosproblems.com/1076

Stated on the Thesis board for state unit 2360 and accepted after review.
-/

namespace Erdos1076

/-- A 3-uniform hypergraph on the vertex set `Fin n`: a set of triples. -/
def IsThreeUniform {n : ℕ} (H : Finset (Finset (Fin n))) : Prop :=
  ∀ e ∈ H, e.card = 3

/-- `H` contains no subgraph isomorphic to a member of `F_k` (a 3-uniform hypergraph with
exactly `k` vertices and `k - 2` edges): every set of `k` vertices contains fewer than `k - 2`
edges of `H`. -/
def FkFree (k : ℕ) {n : ℕ} (H : Finset (Finset (Fin n))) : Prop :=
  ∀ S : Finset (Fin n), S.card = k → (H.filter (· ⊆ S)).card < k - 2

open Classical in
/-- `ex₃(n, F_k)`: the maximum number of edges of a 3-uniform hypergraph on `n` vertices
containing no subgraph isomorphic to a member of `F_k`. -/
noncomputable def ex3 (k n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Finset (Finset (Fin n)))).filter
    (fun H => IsThreeUniform H ∧ FkFree k H)).sup Finset.card

/-- For integers $n \ge k \ge 5$, let $F_k$ be the family of all 3-uniform hypergraphs with
exactly $k$ vertices and $k-2$ edges, and let $\mathrm{ex}_3(n,F_k)$ be the maximum number of
edges in a 3-uniform hypergraph on $n$ vertices containing no subgraph isomorphic to any member
of $F_k$. Then for every fixed integer $k \ge 5$,
$\mathrm{ex}_3(n,F_k) \sim \frac{n^2}{6}$ as $n \to \infty$. -/
theorem erdos_1076 :
    ∀ k : ℕ, 5 ≤ k →
      Asymptotics.IsEquivalent Filter.atTop (fun n : ℕ => (ex3 k n : ℝ))
        (fun n : ℕ => (n : ℝ) ^ 2 / 6) := by
  sorry

end Erdos1076

end Thesis.Erdos1076
