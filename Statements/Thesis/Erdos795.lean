/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos795.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos795. -/
import Mathlib

namespace Thesis.Erdos795

/-!
# Erdős problem 795

*Source:* https://www.erdosproblems.com/795

Stated on the Thesis board for state unit 2505 and accepted after review.
-/

namespace Erdos795

/-- A finite set $A$ of natural numbers has distinct subset products: distinct subsets $B \ne C$ of $A$ have $\prod_{b \in B} b \ne \prod_{c \in C} c$ (the empty product is $1$). -/
def HasDistinctSubsetProducts (A : Finset ℕ) : Prop :=
  Set.InjOn (fun B : Finset ℕ => ∏ b ∈ B, b) (A.powerset : Set (Finset ℕ))

/-- $g(N)$ is the largest cardinality of a set $A \subseteq [N] = \{1, \ldots, N\}$ with distinct subset products. The set of cardinalities contains $0$ (take $A = \emptyset$) and is bounded by $N$, so the supremum is a maximum. -/
noncomputable def g (N : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ HasDistinctSubsetProducts A ∧ A.card = k}

/-- Erdős Problem 795. Let $g(N)$ be the largest size of a set $A \subseteq \{1, \ldots, N\}$ such that distinct subsets of $A$ have distinct products, and let $\pi(x)$ count the primes at most $x$. Then, as $N \to \infty$,
$$g(N) \le \pi(N) + \pi(\sqrt N) + o\!\left(\frac{\sqrt N}{\log N}\right).$$
Here $\pi(\sqrt N) = \pi(\lfloor \sqrt N \rfloor)$, and the error term is a function $f$ with $f(N) = o(\sqrt N / \log N)$. -/
theorem erdos_795 :
    ∃ f : ℕ → ℝ, f =o[Filter.atTop] (fun N : ℕ => Real.sqrt N / Real.log N) ∧
      ∀ N : ℕ, 1 ≤ N →
        (g N : ℝ) ≤ (Nat.primeCounting N : ℝ) + (Nat.primeCounting (Nat.sqrt N) : ℝ) + f N := by
  sorry

end Erdos795

end Thesis.Erdos795
