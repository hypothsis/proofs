/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), Krzyz.lean, under the MIT License. Vendored by Thesis as Thesis.Krzyz. -/
import Mathlib

namespace Thesis.Krzyz

/-!
# The Krzyż conjecture

*References:*
- [Kr68] Krzyż, J. G., *Problem 1*, posed in: Fourth Conference on Analytic Functions (Łódź, 1966). Annales Polonici Mathematici 20 (1968), 314.
- [Sa03] Samaris, N., *A proof of Krzyż's conjecture for the fifth coefficient*. Complex Variables, Theory and Application 48 (2003).
- [HSZ77] Hummel, J. A., Scheinberg, S. and Zalcman, L., *A coefficient problem for bounded nonvanishing functions*. Journal d'Analyse Mathématique 31 (1977).
- [MathWorld](https://mathworld.wolfram.com/KrzyzConjecture.html)
-/

namespace Krzyz

/--
Let $f(z) = a_0 + a_1 z + a_2 z^2 + \cdots$ be holomorphic on the open unit disk, with $0 < |f(z)| < 1$ for every $z$ in the disk. Then $|a_n| \le 2/e$ for every $n \ge 1$. Krzyż posed this in 1968. Equality holds for $f(z) = \exp\bigl(-(1 + z^n)/(1 - z^n)\bigr)$.

The conjecture is proved for $n \le 5$ (the case $n = 3$ by Hummel, Scheinberg and Zalcman, the case $n = 5$ by Samaris), and 2026 preprints treat $n = 6$ and $n = 7$; proofs for all $n$ have been claimed (Krushkal, Stupin) but are not accepted, and the conjecture is open in general. The coefficient $a_n$ is `iteratedDeriv n f 0 / n!`; since `f` is holomorphic on the open disk, this depends only on `f` near `0`.
-/
theorem krzyz (f : ℂ → ℂ) (hf : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hmaps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hne : ∀ z ∈ Metric.ball (0 : ℂ) 1, f z ≠ 0) (n : ℕ) (hn : 1 ≤ n) :
    ‖iteratedDeriv n f 0 / (n.factorial : ℂ)‖ ≤ 2 / Real.exp 1 := by
  sorry

end Krzyz

end Thesis.Krzyz
