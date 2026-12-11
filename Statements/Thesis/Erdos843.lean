/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos843.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos843. -/
import Mathlib

namespace Thesis.Erdos843

/-!
# Erdős problem 843

*Source:* https://www.erdosproblems.com/843

Stated on the Thesis board for state unit 2514 and accepted after review.
-/

namespace Erdos843

/-- Let $Q = \{m^2 : m \in \mathbb{Z}_{>0}\}$ be the set of positive squares. For every two-coloring $c : Q \to \{1, 2\}$ there is a threshold $N_c$ such that every integer $n \ge N_c$ is the sum $\sum_{t \in T} t$ of a finite subset $T \subseteq Q$ (so the summands are distinct) on which $c$ is constant. The coloring is given as a map on all natural numbers, of which only its values on the positive squares matter. -/
theorem erdos_843 :
    ∀ c : ℕ → Fin 2, ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∃ T : Finset ℕ, (∀ t ∈ T, 0 < t ∧ IsSquare t) ∧
        (∃ i : Fin 2, ∀ t ∈ T, c t = i) ∧ ∑ t ∈ T, t = n := by
  sorry

end Erdos843

end Thesis.Erdos843
