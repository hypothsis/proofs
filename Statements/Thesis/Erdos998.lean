/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos998.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos998. -/
import Mathlib

namespace Thesis.Erdos998

/-!
# Erdős problem 998

*Source:* https://www.erdosproblems.com/998

Stated on the Thesis board for state unit 2541 and accepted after review.
-/

namespace Erdos998

/-- `visits α u v n` is $N_n(u,v) = \#\{m \in \mathbb Z : 1 \le m \le n,\ \{m\alpha\} \in [u,v)\}$, where $\{x\} = x - \lfloor x \rfloor$ is `Int.fract x`. -/
noncomputable def visits (α u v : ℝ) (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).filter fun m : ℕ => Int.fract ((m : ℝ) * α) ∈ Set.Ico u v).card

/-- Erdős Problem 998 (Erdős and Szüsz, 1964). Let $\alpha \in \mathbb R \setminus \mathbb Q$, let $0 \le u < v \le 1$, and let $N_n(u,v) = \#\{1 \le m \le n : \{m\alpha\} \in [u,v)\}$. If there are constants $C < \infty$ and $n_0$ with $|N_n(u,v) - n(v-u)| \le C$ for every integer $n \ge n_0$, then the length of the interval lies in $\mathbb Z\alpha + \mathbb Z$, that is $v - u = k\alpha + j$ for some integers $k, j$ (equivalently $v - u = \{k\alpha\}$ for some integer $k$, or $v - u = 1$).

The record's wording asks for both endpoints to be orbit points, $u = \{k\alpha\}$ and $v = \{\ell\alpha\}$. Read literally that has elementary counterexamples: by Hecke and Ostrowski every translate $[a, a + \{\alpha\})$ inside $[0,1)$ has bounded discrepancy, and $a$ can be taken off the countable orbit. Bounded discrepancy depends only on the interval's length, and the question Erdős and Szüsz posed as the converse of Hecke–Ostrowski, proved by Kesten (1966), is the length condition stated here. -/
theorem erdos_998 :
    ∀ α : ℝ, Irrational α → ∀ u v : ℝ, 0 ≤ u → u < v → v ≤ 1 →
      (∃ C : ℝ, ∃ n₀ : ℕ, ∀ n ≥ n₀, |(visits α u v n : ℝ) - n * (v - u)| ≤ C) →
      ∃ k j : ℤ, v - u = k * α + j := by
  sorry

end Erdos998

end Thesis.Erdos998
