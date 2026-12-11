/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos255.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos255. -/
import Mathlib

namespace Thesis.Erdos255

/-!
# Erdős problem 255

*Source:* https://www.erdosproblems.com/255

Stated on the Thesis board for state unit 2409 and accepted after review.
-/

namespace Erdos255

open MeasureTheory

open Classical in
/-- The discrepancy $D_N(I) = \#\{n \le N : x_n \in I\} - N|I|$ of the set $I$ through the first $N$ terms $x_1, \dots, x_N$ of the sequence, where $|I|$ is the Lebesgue measure of $I$ (the length, for an interval). -/
noncomputable def discrepancy (x : ℕ → ℝ) (I : Set ℝ) (N : ℕ) : ℝ :=
  (((Finset.Icc 1 N).filter (fun n => x n ∈ I)).card : ℝ) - (N : ℝ) * (volume I).toReal

/-- Let $(x_n)_{n \ge 1}$ be any infinite sequence in $[0,1]$, with repetitions allowed, and for an interval $I \subseteq [0,1]$ let $D_N(I) = \#\{n \le N : x_n \in I\} - N|I|$. Then there is an interval $I \subseteq [0,1]$ of positive length with $\limsup_{N \to \infty} |D_N(I)| = \infty$, that is, for every $M$ there are arbitrarily large $N$ with $|D_N(I)| > M$. -/
theorem erdos_255 :
    ∀ x : ℕ → ℝ, (∀ n, 1 ≤ n → x n ∈ Set.Icc (0 : ℝ) 1) →
      ∃ I : Set ℝ, I.OrdConnected ∧ I.Nontrivial ∧ I ⊆ Set.Icc 0 1 ∧
        ∀ M : ℝ, ∃ᶠ N in Filter.atTop, M < |discrepancy x I N| := by
  sorry

end Erdos255

end Thesis.Erdos255
