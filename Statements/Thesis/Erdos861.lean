/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos861.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos861. -/
import Mathlib

namespace Thesis.Erdos861

/-!
# Erdős problem 861

*Source:* https://www.erdosproblems.com/861

Stated on the Thesis board for state unit 2515 and accepted after review.
-/

namespace Erdos861

open Filter Topology

/-- A finite set $A$ of natural numbers is a Sidon set if $a + b = c + d$ with $a, b, c, d \in A$ forces $\{a, b\} = \{c, d\}$. -/
def IsSidon (A : Finset ℕ) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, ∀ d ∈ A, a + b = c + d → (a = c ∧ b = d) ∨ (a = d ∧ b = c)

instance : DecidablePred IsSidon := fun A => by
  unfold IsSidon
  infer_instance

/-- The Sidon subsets of $[N] = \{1, \ldots, N\}$. -/
def sidonSubsets (N : ℕ) : Finset (Finset ℕ) :=
  (Finset.Icc 1 N).powerset.filter IsSidon

/-- $f(N)$, the maximum size of a Sidon subset of $[N]$. -/
def maxSidon (N : ℕ) : ℕ :=
  (sidonSubsets N).sup Finset.card

/-- $A(N)$, the number of Sidon subsets of $[N]$. -/
def sidonCount (N : ℕ) : ℕ :=
  (sidonSubsets N).card

/-- Erdős Problem 861. Let $f(N)$ be the maximum size of a Sidon subset of $[N] = \{1, \ldots, N\}$ and let $A(N)$ be the number of Sidon subsets of $[N]$. Does $A(N)/2^{f(N)} \to \infty$? Is $A(N) = 2^{(1+o(1))f(N)}$? The answers stated here: yes to the first question and no to the second. Results of Kohayakawa, Lee, Rödl, and Samotij and of Saxton and Thomason (2015) give $A(N) \ge 2^{(1.16+o(1))\sqrt{N}}$, and Erdős and Turán (1941) give $f(N) \le \sqrt{N} + O(N^{1/4})$, so $A(N)/2^{f(N)} \ge 2^{(0.16+o(1))\sqrt{N}} \to \infty$ and $\log_2 A(N)/f(N) \ge 1.16 + o(1)$. The first conjunct is $A(N)/2^{f(N)} \to \infty$. The second says that no $\varepsilon(N) \to 0$ satisfies $A(N) = 2^{(1+\varepsilon(N))f(N)}$ for all sufficiently large $N$. Neither conjunct implies the other. -/
theorem erdos_861 :
    Tendsto (fun N : ℕ => (sidonCount N : ℝ) / (2 : ℝ) ^ maxSidon N) atTop atTop ∧
      ¬ ∃ ε : ℕ → ℝ, Tendsto ε atTop (𝓝 0) ∧
        ∀ᶠ N in atTop, (sidonCount N : ℝ) = (2 : ℝ) ^ ((1 + ε N) * (maxSidon N : ℝ)) := by
  sorry

end Erdos861

end Thesis.Erdos861
