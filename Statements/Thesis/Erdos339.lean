/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos339.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos339. -/
import Mathlib

namespace Thesis.Erdos339

/-!
# Erdős problem 339

*Source:* https://www.erdosproblems.com/339

Stated on the Thesis board for state unit 2423 and accepted after review.
-/

namespace Erdos339

open Filter

/-- $jA$: the sums of exactly $j$ elements of $A$, repetitions allowed. -/
def sumsOf (A : Set ℕ) (j : ℕ) : Set ℕ :=
  {n | ∃ f : Fin j → ℕ, (∀ i, f i ∈ A) ∧ ∑ i, f i = n}

/-- Every sufficiently large nonnegative integer lies in $\bigcup_{j=1}^{r} jA$. -/
def CoversAtMost (A : Set ℕ) (r : ℕ) : Prop :=
  ∀ᶠ n in atTop, ∃ j, 1 ≤ j ∧ j ≤ r ∧ n ∈ sumsOf A j

/-- $A$ is an additive basis of order $r$: $r$ is the least positive integer such that every
sufficiently large nonnegative integer belongs to $\bigcup_{j=1}^{r} jA$. -/
def IsBasisOfOrder (A : Set ℕ) (r : ℕ) : Prop :=
  1 ≤ r ∧ CoversAtMost A r ∧ ∀ s, 1 ≤ s → s < r → ¬ CoversAtMost A s

/-- The restricted sumset $r \times A$: sums $a_1 + \cdots + a_r$ of $r$ pairwise distinct
elements of $A$. -/
def restrictedSums (A : Set ℕ) (r : ℕ) : Set ℕ :=
  {n | ∃ s : Finset ℕ, (s : Set ℕ) ⊆ A ∧ s.card = r ∧ ∑ a ∈ s, a = n}

/-- $|X \cap [0,x]|$. -/
noncomputable def countUpTo (X : Set ℕ) (x : ℕ) : ℕ :=
  by classical exact ((Finset.range (x + 1)).filter (· ∈ X)).card

/-- Positive lower asymptotic density, $\underline d(X) = \liminf_{x\to\infty} |X\cap[0,x]|/x > 0$,
in the equivalent form: for some $c > 0$, $|X \cap [0,x]| \ge c x$ for all sufficiently large
$x$. -/
def HasPosLowerDensity (X : Set ℕ) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ᶠ x : ℕ in atTop, c * (x : ℝ) ≤ (countUpTo X x : ℝ)

/-- Let $A \subseteq \mathbb Z_{\ge 0}$ be an additive basis of order $r$, that is, $r$ is the least
positive integer such that every sufficiently large nonnegative integer belongs to
$\bigcup_{j=1}^{r} jA$, where $jA$ is the set of sums of exactly $j$ elements of $A$ with
repetitions allowed. Then the restricted sumset
$r \times A = \{a_1 + \cdots + a_r : a_i \in A,\ a_i \ne a_k \text{ for } i \ne k\}$ has positive
lower asymptotic density, $\underline d(r \times A) > 0$. -/
theorem erdos_339 :
    ∀ (A : Set ℕ) (r : ℕ), IsBasisOfOrder A r → HasPosLowerDensity (restrictedSums A r) := by
  sorry

end Erdos339

end Thesis.Erdos339
