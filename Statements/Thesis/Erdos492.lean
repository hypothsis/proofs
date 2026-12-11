/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos492.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos492. -/
import Mathlib

namespace Thesis.Erdos492

/-!
# Erdős problem 492

*Source:* https://www.erdosproblems.com/492

Stated on the Thesis board for state unit 2444 and accepted after review.
-/

namespace Erdos492

open MeasureTheory Filter Topology

/-- The relative position of `x` in the interval of the subdivision `a 0 < a 1 < ⋯` of the positive reals that contains it: for the index `i` with `a i ≤ x < a (i + 1)` (the least such index, which is the only one when `a` is strictly increasing), `h a x = (x - a i) / (a (i + 1) - a i)`. For `x < a 0` there is no such index and the value is `0`; this affects only finitely many terms `h a (n * α)` when `α > 0`. -/
noncomputable def h (a : ℕ → ℝ) (x : ℝ) : ℝ :=
  open Classical in
  if hx : ∃ i, a i ≤ x ∧ x < a (i + 1) then
    (x - a (Nat.find hx)) / (a (Nat.find hx + 1) - a (Nat.find hx))
  else 0

/-- Let $A = \{a_1 < a_2 < \cdots\}$ be a sequence of positive reals with $a_i \to \infty$ and $a_{i+1}/a_i \to 1$, as in LeVeque (1953) and Davenport–Erdős (1963). For $x \ge a_1$ let $h(x) = \frac{x - a_i}{a_{i+1} - a_i} \in [0,1)$, where $a_i \le x < a_{i+1}$. Then for Lebesgue-almost every $\alpha > 0$ the sequence $(h(n\alpha))_{n \ge 1}$ is uniformly distributed in $[0,1)$: for every $0 \le u < v \le 1$, $\lim_{N \to \infty} \frac{1}{N} \#\{1 \le n \le N : h(n\alpha) \in [u,v)\} = v - u$. -/
theorem erdos_492 :
    ∀ a : ℕ → ℝ, StrictMono a → 0 < a 0 → Tendsto a atTop atTop →
      Tendsto (fun i : ℕ => a (i + 1) / a i) atTop (𝓝 1) →
      ∀ᵐ α ∂(volume : Measure ℝ), 0 < α →
        ∀ u v : ℝ, 0 ≤ u → u < v → v ≤ 1 →
          Tendsto
            (fun N : ℕ =>
              (((Finset.Icc 1 N).filter (fun n : ℕ => h a (n * α) ∈ Set.Ico u v)).card : ℝ) / N)
            atTop (𝓝 (v - u)) := by
  sorry

end Erdos492

end Thesis.Erdos492
