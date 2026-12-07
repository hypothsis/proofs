/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), KneserPoulsen.lean, under the MIT License. Vendored by Thesis as Thesis.KneserPoulsen. -/
import Mathlib

namespace Thesis.KneserPoulsen

/-!
# The Kneser–Poulsen conjecture

*References:*
- [Po54] Poulsen, E. T., *Problem 10*. Mathematica Scandinavica 2 (1954), 346.
- [Kn55] Kneser, M., *Einige Bemerkungen über das Minkowskische Flächenmass*. Archiv der Mathematik 6 (1955), 382–390.
- [BC02] Bezdek, K. and Connelly, R., *Pushing disks apart — the Kneser–Poulsen conjecture in the plane*. Journal für die reine und angewandte Mathematik 553 (2002), 221–236.
- [Connelly's page](https://pi.math.cornell.edu/~connelly/kneser.html)
- [Open Problem Garden](https://www.openproblemgarden.org/op/kneser_poulsen_conjecture)
-/

namespace KneserPoulsen

open MeasureTheory

/--
Take $N$ closed balls in $\mathbb{R}^n$ with centers $p_1, \ldots, p_N$ and radii $r_1, \ldots, r_N$, and move the centers to $q_1, \ldots, q_N$ so that no distance between two centers grows: $|q_i - q_j| \leq |p_i - p_j|$ for all $i, j$. The Kneser–Poulsen conjecture (Poulsen 1954, Kneser 1955) says that the volume of the union of the balls does not grow.

Bezdek and Connelly proved it in the plane (2002), and it is known for at most $n + 3$ balls in $\mathbb{R}^n$. For $n \geq 3$ it is open. A negative radius gives an empty ball on both sides.
-/
theorem kneser_poulsen (n N : ℕ) (p q : Fin N → EuclideanSpace ℝ (Fin n)) (r : Fin N → ℝ)
    (h : ∀ i j, dist (q i) (q j) ≤ dist (p i) (p j)) :
    volume (⋃ i, Metric.closedBall (q i) (r i)) ≤ volume (⋃ i, Metric.closedBall (p i) (r i)) := by
  sorry

end KneserPoulsen

end Thesis.KneserPoulsen
