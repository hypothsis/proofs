/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos518.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos518. -/
import Mathlib

namespace Thesis.Erdos518

/-!
# Erdős problem 518

*Source:* https://www.erdosproblems.com/518

Stated on the Thesis board for state unit 2449 and accepted after review.
-/

namespace Erdos518

/-- The graph of the edges of $K_n$ that the two-colouring `c` paints with colour `γ`;
`fromEdgeSet` drops the diagonal, so the values of `c` on loops are ignored. -/
def monoGraph {n : ℕ} (c : Sym2 (Fin n) → Fin 2) (γ : Fin 2) : SimpleGraph (Fin n) :=
  SimpleGraph.fromEdgeSet {e | c e = γ}

/-- Erdős–Gyárfás: for every positive integer $n$ and every red–blue colouring
$c : E(K_n) \to \{\mathrm{red}, \mathrm{blue}\}$, there are a colour $\gamma$, an integer
$k$ with $1 \le k \le \lfloor \sqrt n \rfloor$, and $\gamma$-monochromatic paths
$P_1, \ldots, P_k$ (a single vertex counts as a path, the paths need not be disjoint) with
$V(K_n) = \bigcup_{i=1}^{k} V(P_i)$. -/
theorem erdos_518 :
    ∀ n : ℕ, 1 ≤ n → ∀ c : Sym2 (Fin n) → Fin 2,
      ∃ γ : Fin 2, ∃ k : ℕ, 1 ≤ k ∧ k ≤ Nat.sqrt n ∧
        ∃ (u v : Fin k → Fin n) (P : ∀ i, (monoGraph c γ).Walk (u i) (v i)),
          (∀ i, (P i).IsPath) ∧ ∀ x : Fin n, ∃ i, x ∈ (P i).support := by
  sorry

end Erdos518

end Thesis.Erdos518
