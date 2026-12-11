/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos783.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos783. -/
import Mathlib

namespace Thesis.Erdos783

/-!
# Erdős problem 783

*Source:* https://www.erdosproblems.com/783

Stated on the Thesis board for state unit 2501 and accepted after review.
-/

namespace Erdos783

/-- $U_N(A)$: the number of integers $1 \le m \le N$ divisible by no element of $A$. -/
def uncovered (N : ℕ) (A : Finset ℕ) : ℕ :=
  ((Finset.Icc 1 N).filter (fun m => ∀ a ∈ A, ¬ a ∣ m)).card

/-- $A \in \mathcal A_N(C)$: $A \subseteq \{2,\ldots,N\}$, the elements of $A$ are pairwise coprime, and $\sum_{a\in A} 1/a \le C$. -/
def Admissible (N : ℕ) (C : ℝ) (A : Finset ℕ) : Prop :=
  A ⊆ Finset.Icc 2 N ∧ (A : Set ℕ).Pairwise Nat.Coprime ∧ ∑ a ∈ A, (1 / (a : ℝ)) ≤ C

/-- The prime-tail set $A_N^{\mathrm{pr}} = \{q_1,\ldots,q_k\}$, where $N \ge q_1 > q_2 > \cdots$ are the primes at most $N$ and $k$ is the largest index with $\sum_{i\le k} 1/q_i \le C$. Since $\sum_{i \le j} 1/q_i = \sum_{q_j \le p \le N,\ p \text{ prime}} 1/p$ is strictly increasing in $j$, this is the set of primes $q \le N$ with $\sum_{q \le p \le N,\ p \text{ prime}} 1/p \le C$. -/
noncomputable def primeTail (N : ℕ) (C : ℝ) : Finset ℕ :=
  (Finset.Icc 2 N).filter
    (fun q => q.Prime ∧ ∑ p ∈ (Finset.Icc q N).filter Nat.Prime, (1 / (p : ℝ)) ≤ C)

/-- Fix a real constant $C > 0$. The prime-tail set $A_N^{\mathrm{pr}}$ is asymptotically optimal: for every $\varepsilon > 0$ and all sufficiently large $N$ (depending on $C$ and $\varepsilon$), $U_N(A_N^{\mathrm{pr}}) \le U_N(A) + \varepsilon N$ for every $A \in \mathcal A_N(C)$, that is, every $A \subseteq \{2,\ldots,N\}$ with $\gcd(a,b) = 1$ for all distinct $a, b \in A$ and $\sum_{a \in A} 1/a \le C$. Equivalently, $U_N(A_N^{\mathrm{pr}}) = \min_{A \in \mathcal A_N(C)} U_N(A) + o(N)$ uniformly in $A$, so the minimum $(\rho(e^C) + o(1))N$ is attained by the prime tail up to $o(N)$. The exact form ($U_N(A_N^{\mathrm{pr}}) \le U_N(A)$ for all large $N$) is not stated: small perturbations of the prime tail improve on it, as the problem record notes. -/
theorem erdos_783 :
    ∀ C : ℝ, 0 < C → ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∀ A : Finset ℕ, Admissible N C A →
        (uncovered N (primeTail N C) : ℝ) ≤ (uncovered N A : ℝ) + ε * N := by
  sorry

end Erdos783

end Thesis.Erdos783
