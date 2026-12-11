/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), PentagonProblem.lean, under the MIT License. Vendored by Thesis as Thesis.PentagonProblem. -/
import Mathlib

namespace Thesis.PentagonProblem

/-!
# Nešetřil's pentagon problem

*References:*
- [Ne99] Nešetřil, J., *Aspects of structural combinatorics (graph homomorphisms and their use)*. Taiwanese Journal of Mathematics 3 (1999), 381–423.
- [Ha05] Hatami, H., *Random cubic graphs are not homomorphic to the cycle of size 7*. Journal of Combinatorial Theory, Series B 93 (2005), 319–325.
- [DS11] DeVos, M. and Šámal, R., *High-girth cubic graphs map to the Clebsch graph*. [arXiv:math/0602580](https://arxiv.org/abs/math/0602580)
- [Open Problem Garden](https://www.openproblemgarden.org/op/pentagon_problem)
-/

namespace PentagonProblem

open SimpleGraph

/--
There is a girth $g$ such that every finite cubic graph of girth at least $g$ has a homomorphism to the 5-cycle $C_5$. Nešetřil asked this; the expected answer is yes, which is what is stated here. The analogous statements for $C_7$, $C_9$, and $C_{11}$ are false, and DeVos and Šámal showed that cubic graphs of girth at least 17 map to the Clebsch graph. The $C_5$ case is open.

Girth is Mathlib's extended girth `egirth`, which is `⊤` for a graph without cycles.
-/
theorem pentagon_problem :
    ∃ g : ℕ, ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.IsRegularOfDegree 3 → (g : ℕ∞) ≤ G.egirth → Nonempty (G →g cycleGraph 5) := by
  sorry

end PentagonProblem

end Thesis.PentagonProblem
