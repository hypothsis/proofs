/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos576.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos576. -/
import Mathlib

namespace Thesis.Erdos576

/-!
# Erdős problem 576

*Source:* https://www.erdosproblems.com/576

Stated on the Thesis board for state unit 2465 and accepted after review.
-/

namespace Erdos576

/-- The $k$-dimensional hypercube $Q_k$: vertex set $\{0,1\}^k$, two vertices adjacent when they differ in exactly one coordinate (Hamming distance $1$). -/
def hypercube (k : ℕ) : SimpleGraph (Fin k → Bool) where
  Adj x y := hammingDist x y = 1
  symm := ⟨fun x y h => by rwa [hammingDist_comm]⟩
  loopless := ⟨fun x h => by simp at h⟩

/-- Erdős asked whether the exponent $8/5$ of the Erdős–Simonovits upper bound gives the correct order of the Turán number of the cube $Q_3$, that is, whether $\mathrm{ex}(n;Q_3) \asymp n^{8/5}$ as $n \to \infty$, where $\mathrm{ex}(n;Q_3)$ is the maximum number of edges of a simple graph on $n$ vertices containing no (not necessarily induced) copy of $Q_3$. -/
theorem erdos_576 :
    (fun n : ℕ => (SimpleGraph.extremalNumber n (hypercube 3) : ℝ)) =Θ[Filter.atTop]
      (fun n : ℕ => (n : ℝ) ^ ((8 : ℝ) / 5)) := by
  sorry

end Erdos576

end Thesis.Erdos576
