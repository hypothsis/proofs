/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), RyserTransversal.lean, under the MIT License. Vendored by Thesis as Thesis.RyserTransversal. -/
import Mathlib

namespace Thesis.RyserTransversal

/-!
# Ryser's conjecture on transversals of Latin squares

*References:*
- [Ry67] Ryser, H. J., *Neuere Probleme der Kombinatorik*. In *Vorträge über Kombinatorik*, Mathematisches Forschungsinstitut Oberwolfach (1967), 69–91.
- [Wa11] Wanless, I. M., *Transversals in Latin squares: a survey*. In *Surveys in Combinatorics 2011*, London Mathematical Society Lecture Note Series 392, 403–437.
- [Wikipedia](https://en.wikipedia.org/wiki/Transversal_(combinatorics)#Latin_squares)

A Latin square of order `n` is a table `L : Fin n → Fin n → Fin n` in which every row and every column contains each symbol once. A transversal is a choice of `n` cells, one in each row and each column, whose symbols are all different: cell `(i, σ i)` for a permutation `σ`.
-/

namespace RyserTransversal

/--
Every Latin square of odd order has a transversal. Ryser conjectured this in 1967. The condition that the order is odd is needed: the addition table of $\mathbb{Z}/n\mathbb{Z}$ for even $n$ has no transversal.

The related Brualdi–Stein conjecture asks for a partial transversal of size $n - 1$ in every Latin square; Montgomery proved that for all large $n$ (2023). Ryser's conjecture for odd orders is open.
-/
theorem ryser_transversal (n : ℕ) (hn : Odd n) (L : Fin n → Fin n → Fin n)
    (hrow : ∀ i, Function.Injective (L i)) (hcol : ∀ j, Function.Injective (fun i => L i j)) :
    ∃ σ : Equiv.Perm (Fin n), Function.Injective (fun i => L i (σ i)) := by
  sorry

end RyserTransversal

end Thesis.RyserTransversal
