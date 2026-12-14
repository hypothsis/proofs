/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos758.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos758. -/
import Mathlib

namespace Thesis.Erdos758

/-!
# Erdős problem 758

*Source:* https://www.erdosproblems.com/758

Stated on the Thesis board for state unit 2496 and accepted after review.
-/

namespace Erdos758

/-- `cochromatic G` is the least number `k` of colours of a vertex colouring `c : V → Fin k` in which every colour class induces a complete or an empty graph. -/
noncomputable def cochromatic {V : Type} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | ∃ c : V → Fin k, ∀ i : Fin k, G.IsClique (c ⁻¹' {i}) ∨ G.IsIndepSet (c ⁻¹' {i})}

/-- `z n` is the largest cochromatic number of a graph on `n` vertices. -/
noncomputable def z (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ G : SimpleGraph (Fin n), cochromatic G = k}

/-- Erdős problem 758, the question asked: `z(12) = 4`. -/
theorem erdos_758 : z 12 = 4 := by
  sorry

end Erdos758

end Thesis.Erdos758
