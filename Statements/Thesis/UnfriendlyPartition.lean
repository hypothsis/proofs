/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), UnfriendlyPartition.lean, under the MIT License. Vendored by Thesis as Thesis.UnfriendlyPartition. -/
import Mathlib

namespace Thesis.UnfriendlyPartition

/-!
# The unfriendly partition conjecture

*References:*
- [AMP90] Aharoni, R., Milner, E. C. and Prikry, K., *Unfriendly partitions of a graph*. Journal of Combinatorial Theory, Series B 50 (1990), 1–10.
- [SM90] Shelah, S. and Milner, E. C., *Graphs with no unfriendly partitions*. In *A Tribute to Paul Erdős*, Cambridge University Press (1990), 373–384.
- [BDGS10] Bruhn, H., Diestel, R., Georgakopoulos, A. and Sprüssel, P., *Every rayless graph has an unfriendly partition*. Combinatorica 30 (2010), 521–532. [arXiv:0901.4858](https://arxiv.org/abs/0901.4858)
- [Wikipedia](https://en.wikipedia.org/wiki/Unfriendly_partition)
- [Open Problem Garden](https://www.openproblemgarden.org/op/unfriendly_partitions)
-/

namespace UnfriendlyPartition

/--
Every countable graph has an unfriendly partition: a split of the vertices into two classes such that every vertex has at least as many neighbors in the other class as in its own. Neighbors are counted by cardinality, so a vertex of infinite degree is compared through cardinals.

The conjecture is attributed to Cowan and Emerson. Finite graphs always have such a partition (take a split maximizing the number of crossing edges). Shelah and Milner found uncountable graphs with none. For countable graphs it is known in special cases, such as graphs with finitely many vertices of infinite degree (Aharoni, Milner and Prikry) and rayless graphs (Bruhn, Diestel, Georgakopoulos and Sprüssel), and open in general.
-/
theorem unfriendly_partition (V : Type) [Countable V] (G : SimpleGraph V) :
    ∃ c : V → Bool, ∀ v,
      Cardinal.mk {w // G.Adj v w ∧ c w = c v} ≤ Cardinal.mk {w // G.Adj v w ∧ c w ≠ c v} := by
  sorry

end UnfriendlyPartition

end Thesis.UnfriendlyPartition
