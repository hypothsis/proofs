/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos201.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos201. -/
import Mathlib

namespace Thesis.Erdos201

/-!
# Erdős problem 201

*Source:* https://www.erdosproblems.com/201

Stated on the Thesis board for state unit 2403 and accepted after review.
-/

namespace Erdos201

open Filter Topology

/-- $A_3(X)$: the largest cardinality of a subset of the finite set $X \subseteq \mathbb{Z}$ containing no three distinct integers $a, a+d, a+2d$ with $d \neq 0$. Mathlib's `addRothNumber X` is the largest cardinality of a `ThreeAPFree` subset of `X`, and `ThreeAPFree t` says `a + c = b + b → a = b` for `a, b, c ∈ t`, which is exactly the absence of a non-trivial three-term progression. -/
noncomputable def A3 (X : Finset ℤ) : ℕ := addRothNumber X

/-- $G_3(N) = \min_{X \subseteq \mathbb{Z},\, |X| = N} A_3(X)$. The set of values is nonempty for every $N$ (take $X = \{1, \ldots, N\}$), so `sInf` is the minimum. -/
noncomputable def G3 (N : ℕ) : ℕ := sInf (A3 '' {X : Finset ℤ | X.card = N})

/-- $R_3(N) = A_3(\{1, 2, \ldots, N\})$. -/
noncomputable def R3 (N : ℕ) : ℕ := A3 (Finset.Icc (1 : ℤ) N)

/-- For three-term progressions, $\lim_{N \to \infty} R_3(N) / G_3(N) = 1$, where $R_3(N)$ is the largest size of a subset of $\{1, \ldots, N\}$ with no three-term arithmetic progression and $G_3(N)$ is the least, over all $N$-element sets $X \subseteq \mathbb{Z}$, of the largest size of a subset of $X$ with no three-term arithmetic progression. -/
theorem erdos_201 :
    Tendsto (fun N : ℕ => (R3 N : ℝ) / (G3 N : ℝ)) atTop (𝓝 1) := by
  sorry

end Erdos201

end Thesis.Erdos201
