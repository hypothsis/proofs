/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), HarmoniousTrees.lean, under the MIT License. Vendored by Thesis as Thesis.HarmoniousTrees. -/
import Mathlib

namespace Thesis.HarmoniousTrees

/-!
# The harmonious tree conjecture of Graham and Sloane

*References:*
- [GS80] Graham, R. L. and Sloane, N. J. A., *On additive bases and harmonious graphs*. SIAM Journal on Algebraic and Discrete Methods 1 (1980), 382–404.
- [Ga] Gallian, J. A., *A dynamic survey of graph labeling*. Electronic Journal of Combinatorics, Dynamic Survey DS6.
-/

namespace HarmoniousTrees

/--
Every finite tree with $q \ge 1$ edges is harmonious: its $q + 1$ vertices can be labeled by elements of $\mathbb{Z}/q\mathbb{Z}$, with exactly one label used twice and every other label used once, so that the sums $f(u) + f(v)$ over the edges $uv$ are pairwise distinct in $\mathbb{Z}/q\mathbb{Z}$. Graham and Sloane conjectured this in 1980.

A map from $q + 1$ vertices onto the $q$ residues uses exactly one residue twice, so "exactly one label repeated" is written as surjectivity. The conjecture has been verified by computer for small trees and proved for caterpillars and several other families (see Gallian's survey); it is open in general. A claimed proof by Gnang, O'Connor and Williams (arXiv, 2022) has not been accepted, and later work (Montgomery, Pokrovskiy and Sudakov; Müyesser and Pokrovskiy) treats the conjecture as open. The tree has $q + 1$ vertices, so the modulus is `Fintype.card V - 1`.
-/
theorem harmonious_tree (V : Type) [Fintype V] (T : SimpleGraph V) (hT : T.IsTree)
    (h2 : 2 ≤ Fintype.card V) :
    ∃ f : V → ZMod (Fintype.card V - 1), Function.Surjective f ∧
      ∀ u v x y, T.Adj u v → T.Adj x y → f u + f v = f x + f y → s(u, v) = s(x, y) := by
  sorry

end HarmoniousTrees

end Thesis.HarmoniousTrees
