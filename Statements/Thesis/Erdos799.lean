/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos799.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos799. -/
import Mathlib

namespace Thesis.Erdos799

/-!
# Erdős problem 799

*Source:* https://www.erdosproblems.com/799

Stated on the Thesis board for state unit 2507 and accepted after review.
-/

namespace Erdos799

open Filter Topology

/-- `G` is `k`-choosable: for every assignment of a set of exactly `k` colors to each vertex, there is a proper coloring of `G` choosing each vertex's color from its assigned set. Colors are taken in `ℕ`; a finite graph uses only finitely many colors, so this loses no generality. -/
def IsKChoosable {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ L : V → Finset ℕ, (∀ v, (L v).card = k) → ∃ C : G.Coloring ℕ, ∀ v, C v ∈ L v

/-- The list chromatic number (choice number) $\chi_L(G)$: the least `k` such that `G` is `k`-choosable. For a graph on `n` vertices the set is nonempty (greedy coloring shows `n`-choosability), so this is a genuine minimum. -/
noncomputable def listChromaticNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | IsKChoosable G k}

open Classical in
/-- $\Pr(\chi_L(G_n) \ge \varepsilon n)$ for $G_n$ uniform on the simple graphs on the vertex set `Fin n`, that is $G(n, 1/2)$: the number of such graphs with $\chi_L \ge \varepsilon n$ divided by the number of all of them. -/
noncomputable def probListChromaticAtLeast (ε : ℝ) (n : ℕ) : ℝ :=
  ((Finset.univ.filter fun G : SimpleGraph (Fin n) =>
      ε * (n : ℝ) ≤ (listChromaticNumber G : ℝ)).card : ℝ) /
    (Fintype.card (SimpleGraph (Fin n)) : ℝ)

/-- Let $G_n$ be sampled uniformly from the simple graphs on a fixed set of $n$ vertices (equivalently $G(n,1/2)$), and let $\chi_L(G)$ be the list chromatic number. Then for every $\varepsilon > 0$, $\lim_{n\to\infty}\Pr\left(\chi_L(G_n) \ge \varepsilon n\right) = 0$. -/
theorem erdos_799 :
    ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ => probListChromaticAtLeast ε n) atTop (𝓝 0) := by
  sorry

end Erdos799

end Thesis.Erdos799
