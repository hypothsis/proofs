/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), HadwigerCovering.lean, under the MIT License. Vendored by Thesis as Thesis.HadwigerCovering. -/
import Mathlib

namespace Thesis.HadwigerCovering

/-!
# The Hadwiger covering conjecture (Levi–Hadwiger–Gohberg–Markus–Boltyanski)

*References:*
- [Le55] Levi, F. W., *Überdeckung eines Eibereiches durch Parallelverschiebung seines offenen Kerns*. Archiv der Mathematik 6 (1955), 369–370.
- [Ha57] Hadwiger, H., *Ungelöste Probleme Nr. 20*. Elemente der Mathematik 12 (1957), 121.
- [GM60] Gohberg, I. Ts. and Markus, A. S., *A certain problem about the covering of a convex body by similar ones* (in Russian). Izvestiya Moldavskogo Filiala Akademii Nauk SSSR 10 (1960), 87–90.
- [Wikipedia](https://en.wikipedia.org/wiki/Hadwiger_conjecture_(combinatorial_geometry))

Equivalent forms ask for $2^n$ translates of the interior of $K$, or for $2^n$ directions that illuminate the boundary of $K$ (Boltyanski's illumination conjecture).
-/

namespace HadwigerCovering

/--
Every convex body $K$ in $\mathbb{R}^n$ (compact, convex, with nonempty interior) can be covered by $2^n$ smaller positive homothetic copies of itself: there are a ratio $0 < c < 1$ and translations $t_1, \ldots, t_{2^n}$ with $K \subseteq \bigcup_i (t_i + cK)$. Taking one common ratio loses nothing, since finitely many ratios below 1 can be replaced by their maximum.

The cube shows that $2^n$ cannot be lowered. Levi proved the planar case (1955). The conjecture is open in general; it is unresolved in all dimensions $n \geq 4$ and was long open for $n = 3$.
-/
theorem hadwiger_covering (n : ℕ) (K : Set (EuclideanSpace ℝ (Fin n))) (hconv : Convex ℝ K)
    (hcpt : IsCompact K) (hint : (interior K).Nonempty) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ ∃ t : Fin (2 ^ n) → EuclideanSpace ℝ (Fin n),
      K ⊆ ⋃ i, (fun x => t i + c • x) '' K := by
  sorry

end HadwigerCovering

end Thesis.HadwigerCovering
