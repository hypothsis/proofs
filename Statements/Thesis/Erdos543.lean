/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos543.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos543. -/
import Mathlib

namespace Thesis.Erdos543

/-!
# Erdős problem 543

*Source:* https://www.erdosproblems.com/543

Stated on the Thesis board for state unit 2458 and accepted after review.
-/

namespace Erdos543

open Filter Asymptotics

/-- Every element of `G` is the sum $\sum_{x \in S} x$ of some subset $S \subseteq A$; the empty subset gives $0$. -/
def SubsetSumsCover {G : Type*} [AddCommGroup G] (A : Finset G) : Prop :=
  ∀ g : G, ∃ S ⊆ A, ∑ x ∈ S, x = g

open Classical in
/-- `Good N k`: for every abelian group $G$ of order $N$, a uniformly random $k$-element subset $A \subseteq G$ satisfies `SubsetSumsCover A` with probability at least $1/2$, that is, at least half of the $\binom{N}{k}$ subsets of size $k$ do. -/
def Good (N k : ℕ) : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G], Fintype.card G = N →
    N.choose k ≤ 2 * (((Finset.univ : Finset G).powersetCard k).filter SubsetSumsCover).card

/-- $f(N)$ is the least $k$ with `Good N k`. The set is nonempty for every $N$: for $k = N$ the only $N$-subset is $A = G$, which is good. -/
noncomputable def f (N : ℕ) : ℕ :=
  sInf {k : ℕ | Good N k}

/-- Let $f(N)$ be the minimal $k$ such that, if $G$ is an abelian group of size $N$ and $A \subseteq G$ is a random set of size $k$, then with probability $\geq 1/2$ every element of $G$ can be written as $\sum_{x \in S} x$ for some $S \subseteq A$. Then $f(N) \leq \log_2 N + o(\log \log N)$. -/
theorem erdos_543 :
    ∃ g : ℕ → ℝ, g =o[atTop] (fun N : ℕ => Real.log (Real.log N)) ∧
      ∀ᶠ N : ℕ in atTop, (f N : ℝ) ≤ Real.logb 2 N + g N := by
  sorry

end Erdos543

end Thesis.Erdos543
