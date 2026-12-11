/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), RotaBasis.lean, under the MIT License. Vendored by Thesis as Thesis.RotaBasis. -/
import Mathlib

namespace Thesis.RotaBasis

/-!
# Rota's basis conjecture

*References:*
- [HR94] Huang, R. and Rota, G.-C., *On the relations of various conjectures on Latin squares and straightening coefficients*. Discrete Mathematics 128 (1994), 225–236.
- [Po20] Pokrovskiy, A., *Rota's basis conjecture holds asymptotically*. [arXiv:2008.06045](https://arxiv.org/abs/2008.06045)
- [BKPS18] Bucić, M., Kwan, M., Pokrovskiy, A. and Sudakov, B., *Halfway to Rota's basis conjecture*. [arXiv:1810.07462](https://arxiv.org/abs/1810.07462)
- [Wikipedia](https://en.wikipedia.org/wiki/Rota%27s_basis_conjecture)
-/

namespace RotaBasis

/--
Let $B_1, \ldots, B_n$ be bases of an $n$-dimensional vector space over a field $K$. Rota conjectured (1989) that the $n^2$ vectors can be arranged in an $n \times n$ grid so that row $i$ consists of the vectors of $B_i$ and every column is also a basis.

Here $B_i$ is the family `B i : Fin n → (Fin n → K)`, and row $i$ of the grid is `B i` reordered by a permutation `σ i`; column $j$ is then `fun i => B i (σ i j)`. A family of $n$ linearly independent vectors in $K^n$ is a basis. The conjecture is known in special cases (for example, for some $n$ in characteristic zero through the Alon–Tarsi conjecture, and asymptotically by Pokrovskiy) and is open in general. The generalization to matroids is a stronger statement.
-/
theorem rota_basis (K : Type) [Field K] (n : ℕ) (B : Fin n → Fin n → (Fin n → K))
    (hB : ∀ i, LinearIndependent K (B i)) :
    ∃ σ : Fin n → Equiv.Perm (Fin n), ∀ j, LinearIndependent K (fun i => B i (σ i j)) := by
  sorry

end RotaBasis

end Thesis.RotaBasis
