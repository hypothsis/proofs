/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos129.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos129. -/
import Mathlib

namespace Thesis.Erdos129

/-!
# Erdős problem 129

*Source:* https://www.erdosproblems.com/129

Stated on the Thesis board for state unit 2390 and accepted after review.
-/

namespace Erdos129

/-- In the edge colouring `c` of the complete graph on `Fin N`, the vertex set `S` contains a triangle all of whose edges have colour `i`. -/
def HasMonoTriangle {N r : ℕ} (c : Sym2 (Fin N) → Fin r) (S : Finset (Fin N)) (i : Fin r) : Prop :=
  ∃ x ∈ S, ∃ y ∈ S, ∃ z ∈ S, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧
    c s(x, y) = i ∧ c s(y, z) = i ∧ c s(x, z) = i

/-- $R(n;3,r)$: the smallest $N$ such that for every $r$-colouring of the edges of $K_N$ there is a set of $n$ vertices which contains no triangle in at least one of the $r$ colours. An edge colouring of $K_N$ is a map `Sym2 (Fin N) → Fin r`; its values on the diagonal `s(x, x)` play no role. For $r \ge 2$ the set of such $N$ is nonempty by Ramsey's theorem (a monochromatic $K_n$ in one colour has no triangle in another), so the infimum is attained. -/
noncomputable def R (n r : ℕ) : ℕ :=
  sInf {N : ℕ | ∀ c : Sym2 (Fin N) → Fin r, ∃ S : Finset (Fin N), S.card = n ∧
    ∃ i : Fin r, ¬ HasMonoTriangle c S i}

/-- Let $R(n;k,r)$ be the smallest $N$ such that if the edges of $K_N$ are $r$-coloured then there is a set of $n$ vertices which does not contain a copy of $K_k$ in at least one of the $r$ colours. Prove that there is a constant $C=C(r)>1$ such that $R(n;3,r) < C^{\sqrt{n}}$.

The constant may depend on $r$, and the bound is asked for every $n$. The number of colours is at least $2$: with one colour no set of $n \ge 3$ vertices avoids a triangle, so $R(n;3,1)$ does not exist. -/
theorem erdos_129 :
    ∀ r : ℕ, 2 ≤ r → ∃ C : ℝ, 1 < C ∧ ∀ n : ℕ, (R n r : ℝ) < C ^ Real.sqrt n := by
  sorry

end Erdos129

end Thesis.Erdos129
