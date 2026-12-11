/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos879.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos879. -/
import Mathlib

namespace Thesis.Erdos879

/-!
# Erdős problem 879

*Source:* https://www.erdosproblems.com/879

Stated on the Thesis board for state unit 2520 and accepted after review.
-/

namespace Erdos879

open Filter

/-- A set $S\subseteq\{1,\ldots,n\}$ is admissible if $\gcd(a,b)=1$ whenever $a,b\in S$ and $a\ne b$. -/
def Admissible (n : ℕ) (S : Finset ℕ) : Prop :=
  S ⊆ Finset.Icc 1 n ∧ ∀ a ∈ S, ∀ b ∈ S, a ≠ b → Nat.Coprime a b

instance (n : ℕ) : DecidablePred (Admissible n) := fun S => by
  unfold Admissible; infer_instance

/-- $G(n)=\max_{S\text{ admissible}}\sum_{a\in S}a$, the maximum over the admissible subsets of $\{1,\ldots,n\}$ (the empty set is admissible, so the maximum is over a nonempty finite family). -/
def G (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).powerset.filter (Admissible n)).sup fun S => ∑ a ∈ S, a

/-- $H(n)=\sum_{p<n}p+n\pi(\sqrt n)$, where $p$ runs over primes and $\pi(\sqrt n)$ is the number of primes $p\le\sqrt n$, that is, $p\le\lfloor\sqrt n\rfloor$. -/
def H (n : ℕ) : ℕ :=
  ∑ p ∈ n.primesBelow, p + n * Nat.primeCounting (Nat.sqrt n)

/-- Erdős Problem 879, first question, stated as its answer being yes: for every $\varepsilon>0$, all sufficiently large $n$ satisfy $G(n)>H(n)-n^{1+\varepsilon}$. The second question asks whether, for each fixed $k\ge2$ and all large $n$, every maximizing admissible set contains an integer with at least $k$ distinct prime factors. It is independent of this one and belongs in its own unit. -/
theorem erdos_879 :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, (H n : ℝ) - (n : ℝ) ^ (1 + ε) < G n := by
  sorry

end Erdos879

end Thesis.Erdos879
