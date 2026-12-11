/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos746.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos746. -/
import Mathlib

namespace Thesis.Erdos746

/-!
# Erdős problem 746

*Source:* https://www.erdosproblems.com/746

Stated on the Thesis board for state unit 2493 and accepted after review.
-/

namespace Erdos746

open Filter Topology

open Classical in
/-- The probability that the uniform random graph $G_{n,m}$ on the labelled vertex set $[n]$ (here `Fin n`) with exactly $m$ edges is Hamiltonian: the number of Hamiltonian simple graphs on `Fin n` with exactly $m$ edges divided by the number of all simple graphs on `Fin n` with exactly $m$ edges. -/
noncomputable def hamiltonianProb (n m : ℕ) : ℝ :=
  ((Finset.univ.filter
      (fun G : SimpleGraph (Fin n) => G.edgeSet.ncard = m ∧ G.IsHamiltonian)).card : ℝ) /
    ((Finset.univ.filter (fun G : SimpleGraph (Fin n) => G.edgeSet.ncard = m)).card : ℝ)

/-- For every fixed $\epsilon > 0$ and every integer sequence $m = m(n)$ with $(1/2 + \epsilon) n \log n \le m(n) \le \binom{n}{2}$ (for all sufficiently large $n$), the probability that $G_{n,m(n)}$ contains a cycle through all $n$ vertices tends to $1$ as $n \to \infty$. -/
theorem erdos_746 :
    ∀ ε : ℝ, 0 < ε → ∀ m : ℕ → ℕ,
      (∀ᶠ n : ℕ in atTop, (1 / 2 + ε) * (n : ℝ) * Real.log n ≤ (m n : ℝ) ∧ m n ≤ n.choose 2) →
      Tendsto (fun n => hamiltonianProb n (m n)) atTop (𝓝 1) := by
  sorry

end Erdos746

end Thesis.Erdos746
