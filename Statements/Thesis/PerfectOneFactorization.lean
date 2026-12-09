/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), PerfectOneFactorization.lean, under the MIT License. Vendored by Thesis as Thesis.PerfectOneFactorization. -/
import Mathlib

namespace Thesis.PerfectOneFactorization

/-!
# Kotzig's perfect 1-factorization conjecture

*References:*
- [Ko64] Kotzig, A., *Hamilton graphs and Hamilton circuits*. Theory of Graphs and its Applications (Proc. Sympos. Smolenice, 1963), Czechoslovak Academy of Sciences, Prague (1964).
- [Wa97] Wallis, W. D., *One-Factorizations*. Kluwer (1997).
- [CS26] Cheng, Y. and Sgueglia, A., *The perfect 1-factorisation conjecture holds asymptotically*. [arXiv:2607.09459](https://arxiv.org/abs/2607.09459)
- [Wikipedia](https://en.wikipedia.org/wiki/Graph_factorization)
-/

namespace PerfectOneFactorization

/--
For every $n \ge 1$ the complete graph $K_{2n}$ has a perfect 1-factorization: its edges can be split into $2n - 1$ perfect matchings so that the union of any two of them is a Hamiltonian cycle. Kotzig conjectured this in 1964.

It is known when $2n - 1$ is prime or $n$ is prime (Kotzig, Anderson) and for many sporadic orders; a 2026 preprint shows that an asymptotic form holds. The full conjecture is open, the smallest open case being around $K_{64}$.

The factorization is a coloring `c` of the pairs of distinct vertices with $2n - 1$ colors in which edges sharing a vertex get different colors; since each vertex has degree $2n - 1$, every color class is then a perfect matching. The union of two color classes is 2-regular, so it is a Hamiltonian cycle exactly when it is connected as a graph on all $2n$ vertices.
-/
theorem perfect_one_factorization (n : ℕ) (hn : 1 ≤ n) :
    ∃ c : Sym2 (Fin (2 * n)) → Fin (2 * n - 1),
      (∀ e f : Sym2 (Fin (2 * n)), ¬ e.IsDiag → ¬ f.IsDiag → e ≠ f →
        (∃ v, v ∈ e ∧ v ∈ f) → c e ≠ c f) ∧
      ∀ i j : Fin (2 * n - 1), i ≠ j →
        (SimpleGraph.fromEdgeSet {e | c e = i ∨ c e = j}).Connected := by
  sorry

end PerfectOneFactorization

end Thesis.PerfectOneFactorization
