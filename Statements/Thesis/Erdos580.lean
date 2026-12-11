/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos580.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos580. -/
import Mathlib

namespace Thesis.Erdos580

/-!
# Erdős problem 580

*Source:* https://www.erdosproblems.com/580

Stated on the Thesis board for state unit 2466 and accepted after review.
-/

namespace Erdos580

/-- Let $n \ge 1$ and let $G$ be a graph on $n$ vertices. If at least $\lceil n/2\rceil$ vertices of $G$ have degree at least $\lceil n/2\rceil$, then every tree $T$ with at most $\lfloor n/2\rfloor$ vertices occurs as a (not necessarily induced) subgraph of $G$. Here $\lceil n/2\rceil$ is written $(n+1)/2$ and $\lfloor n/2\rfloor$ is written $n/2$ in natural-number division. -/
theorem erdos_580 :
    ∀ (n : ℕ), 0 < n →
      ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
        (n + 1) / 2 ≤ (Finset.univ.filter (fun v => (n + 1) / 2 ≤ G.degree v)).card →
          ∀ (m : ℕ) (T : SimpleGraph (Fin m)), T.IsTree → m ≤ n / 2 → T.IsContained G := by
  sorry

end Erdos580

end Thesis.Erdos580
