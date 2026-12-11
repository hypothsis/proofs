/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), CayleyHamiltonicity.lean, under the MIT License. Vendored by Thesis as Thesis.CayleyHamiltonicity. -/
import Mathlib

namespace Thesis.CayleyHamiltonicity

/-!
# Hamiltonicity of Cayley graphs

*References:*
- [RS59] Rapaport-Strasser, E., *Cayley color groups and Hamilton lines*. Scripta Mathematica 24 (1959), 51–58.
- [WG84] Witte, D. and Gallian, J. A., *A survey: Hamiltonian cycles in Cayley graphs*. Discrete Mathematics 51 (1984), 293–304.
- [Wi86] Witte, D., *Cayley digraphs of prime-power order are Hamiltonian*. Journal of Combinatorial Theory, Series B 40 (1986), 107–112.
- [Open Problem Garden](https://www.openproblemgarden.org/op/hamiltonicity_of_cayley_graphs)
-/

namespace CayleyHamiltonicity

/-- The undirected Cayley graph of a group `G` with connection set `S`: distinct `a` and `b` are adjacent when `a⁻¹ * b` or `b⁻¹ * a` lies in `S`. It is connected exactly when `S` generates `G`. -/
def cayleyGraph {G : Type*} [Group G] (S : Set G) : SimpleGraph G :=
  SimpleGraph.fromRel (fun a b => a⁻¹ * b ∈ S)

/-- Every connected Cayley graph of a finite group with at least three elements has a Hamiltonian cycle. This folklore conjecture goes back to Rapaport-Strasser (1959) and is closely related to Lovász's question on vertex-transitive graphs. It is known for abelian groups, for groups of prime-power order (Witte), and for several other families, and is open in general. -/
theorem cayley_hamiltonian (G : Type) [Group G] [Fintype G] [DecidableEq G] (S : Set G)
    (hS : Subgroup.closure S = ⊤) (hG : 3 ≤ Fintype.card G) :
    (cayleyGraph S).IsHamiltonian := by
  sorry

end CayleyHamiltonicity

end Thesis.CayleyHamiltonicity
