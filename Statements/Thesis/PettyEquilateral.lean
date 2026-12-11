/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), PettyEquilateral.lean, under the MIT License. Vendored by Thesis as Thesis.PettyEquilateral. -/
import Mathlib

namespace Thesis.PettyEquilateral

/-!
# Petty's conjecture on equilateral sets in normed spaces

*References:*
- [Pe71] Petty, C. M., *Equilateral sets in Minkowski spaces*. Proceedings of the American Mathematical Society 29 (1971), 369–374.
- [Ma07] Makeev, V. V., *Equilateral simplices in a four-dimensional normed space*. Journal of Mathematical Sciences 140 (2007), 548–550.
- [SV08] Swanepoel, K. J. and Villa, R., *A lower estimate for the maximal size of an equilateral set in a normed space*. Proceedings of the American Mathematical Society 136 (2008), 127–131.
- [Sw18] Swanepoel, K. J., *Combinatorial distance geometry in normed spaces*. New Trends in Intuitive Geometry, Bolyai Society Mathematical Studies 27 (2018).
-/

namespace PettyEquilateral

/--
Every real normed space of finite dimension $d$ contains $d + 1$ points that are pairwise at the same positive distance. Petty conjectured this in 1971; he proved it for $d \le 3$.

Makeev proved the case $d = 4$, and Swanepoel and Villa proved that every $d$-dimensional normed space has an equilateral set of size at least $\exp(c\sqrt{\log d})$; a 2026 preprint (Yang) claims the case $d = 5$, and the conjecture is open for larger $d$. For $d = 0$ the statement asks for one point and holds trivially.
-/
theorem petty_equilateral (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] :
    ∃ (S : Finset E) (r : ℝ), S.card = Module.finrank ℝ E + 1 ∧ 0 < r ∧
      ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ‖x - y‖ = r := by
  sorry

end PettyEquilateral

end Thesis.PettyEquilateral
