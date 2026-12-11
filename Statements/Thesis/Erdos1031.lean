/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1031.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1031. -/
import Mathlib

namespace Thesis.Erdos1031

/-!
# Erdős problem 1031

*Source:* https://www.erdosproblems.com/1031

Stated on the Thesis board for state unit 2355 and accepted after review.
-/

namespace Erdos1031

open Classical

/-- Erdős Problem 1031 (Erdős, Fajtlowicz, and Staton), stated as the answer being yes. For a finite simple graph $G$ let $\operatorname{hom}(G)$ be the larger of its clique number and its independence number. For every constant $C > 0$ there are constants $c = c(C) > 0$ and $N = N(C)$ such that for every $n \ge N$ and every graph $G$ on $n$ vertices with $\operatorname{hom}(G) < C \log n$, there is a vertex set $U$ with $|U| \ge c \log n$ for which the induced subgraph $G[U]$ is regular and is neither complete nor empty. The hypothesis $\operatorname{hom}(G) < C \log n$ is written as: every clique and every independent set of $G$ has fewer than $C \log n$ vertices. Since $C$ is universally quantified, the choice of logarithm base only rescales $C$ and $c$, so the natural logarithm is used; Erdős's original $10 \log n$ is the case $C = 10$ under any base. -/
theorem erdos_1031 :
    ∀ C : ℝ, 0 < C → ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n ≥ N, ∀ G : SimpleGraph (Fin n),
      (∀ S : Finset (Fin n), G.IsClique (S : Set (Fin n)) ∨ G.IsIndepSet (S : Set (Fin n)) →
        (S.card : ℝ) < C * Real.log n) →
      ∃ S : Finset (Fin n), c * Real.log n ≤ S.card ∧
        (∃ d : ℕ, (G.induce (S : Set (Fin n))).IsRegularOfDegree d) ∧
        ¬ G.IsClique (S : Set (Fin n)) ∧ ¬ G.IsIndepSet (S : Set (Fin n)) := by
  sorry

end Erdos1031

end Thesis.Erdos1031
