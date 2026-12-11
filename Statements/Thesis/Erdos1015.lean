/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1015.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1015. -/
import Mathlib

namespace Thesis.Erdos1015

/-!
# Erdős problem 1015

*Source:* https://www.erdosproblems.com/1015

Stated on the Thesis board for state unit 2351 and accepted after review.
-/

namespace Erdos1015

open Filter Topology

/-- A red-blue colouring of the edges of $K_n$ is given by its red graph `G` on `Fin n` (the blue graph is the complement `Gᶜ`). `HasMonoPacking t k n G` says the colouring admits a monochromatic $K_t$-packing with $k$ copies: $k$ pairwise vertex-disjoint $t$-sets, each a red clique or a blue clique (different copies may have different colours). Packings are closed under taking subfamilies, so this holds exactly when $\nu_t(\chi)\ge k$. -/
def HasMonoPacking (t k n : ℕ) (G : SimpleGraph (Fin n)) : Prop :=
  ∃ P : Finset (Finset (Fin n)),
    P.card = k ∧ (P : Set (Finset (Fin n))).PairwiseDisjoint id ∧
      ∀ S ∈ P, G.IsNClique t S ∨ Gᶜ.IsNClique t S

/-- $f(t)$: the least $d\ge 0$ for which there is an $N(t)$ such that for every $n\ge N(t)$ and every red-blue colouring $\chi$ of the edges of $K_n$, $\nu_t(\chi)\ge\lfloor n/t\rfloor-d$ (the count-deficit normalization of the source). Truncated subtraction is harmless: when $d>\lfloor n/t\rfloor$ the required packing size is $0$, and $\nu_t(\chi)\ge\lfloor n/t\rfloor-d$ holds trivially over the integers too. For $t\ge 1$ the set is nonempty by Ramsey's theorem, so `sInf` is the true minimum. -/
noncomputable def f (t : ℕ) : ℕ :=
  sInf {d : ℕ | ∃ N : ℕ, ∀ n ≥ N, ∀ G : SimpleGraph (Fin n), HasMonoPacking t (n / t - d) n G}

/-- For an integer $t\ge 3$, let $\nu_t(\chi)$ be the maximum number of pairwise vertex-disjoint monochromatic copies of $K_t$ (colours may differ) in a red-blue colouring $\chi$ of the edges of $K_n$, and let $f(t)$ be the least $d\ge 0$ such that $\nu_t(\chi)\ge\lfloor n/t\rfloor-d$ for every colouring $\chi$ of $K_n$ and every sufficiently large $n$. Determine the growth of $f(t)$; in particular, does $f(t)^{1/t}\to 1$ as $t\to\infty$? Stated as the answer being yes. The second question, $f(t)=O(t)$, implies this one (for $t\ge 3$ one has $1\le f(t)$, so $1\le f(t)^{1/t}\le (Ct)^{1/t}\to 1$), so a disproof of this statement answers both questions no; the open-ended "determine the growth" is not stated. -/
theorem erdos_1015 :
    Tendsto (fun t : ℕ => (f t : ℝ) ^ (1 / (t : ℝ))) atTop (𝓝 1) := by
  sorry

end Erdos1015

end Thesis.Erdos1015
