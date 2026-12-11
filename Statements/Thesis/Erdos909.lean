/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos909.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos909. -/
import Mathlib

namespace Thesis.Erdos909

/-!
# Erdős problem 909

*Source:* https://www.erdosproblems.com/909

Stated on the Thesis board for state unit 2525 and accepted after review.
-/

namespace Erdos909

open TopologicalSpace

/-- For each integer $n > 1$ there exists a topological space $S$ with $\dim S = n$ and $\dim(S \times S) = n$, where $S \times S$ carries the product topology. The space is taken separable and metrizable, the class in which the question arose (Erdős's rational points of Hilbert space, Anderson and Keisler's examples) and in which the small inductive, large inductive, and covering dimensions coincide, so Mathlib's small inductive dimension stands for $\dim$. -/
theorem erdos_909 :
    ∀ n : ℕ, 1 < n → ∃ (S : Type) (_ : TopologicalSpace S),
      SeparableSpace S ∧ MetrizableSpace S ∧
      smallInductiveDimension S = (n : WithBot ℕ∞) ∧
      smallInductiveDimension (S × S) = (n : WithBot ℕ∞) := by
  sorry

end Erdos909

end Thesis.Erdos909
