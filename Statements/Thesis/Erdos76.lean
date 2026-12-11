/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos76.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos76. -/
import Mathlib

namespace Thesis.Erdos76

/-!
# Erdős problem 76

*Source:* https://www.erdosproblems.com/76

Stated on the Thesis board for state unit 2498 and accepted after review.
-/

namespace Erdos76

/-- A two-colouring of the edges of $K_n$ on `Fin n` is given by its red graph `G`; the blue edges are those of the complement `Gᶜ`. A family `F` of $3$-element vertex sets is an edge-disjoint family of monochromatic triangles when each member is a triangle of `G` or of `Gᶜ`, and two distinct members share at most one vertex (so no edge lies in two members). -/
def IsMonoTrianglePacking {n : ℕ} (G : SimpleGraph (Fin n)) (F : Finset (Finset (Fin n))) : Prop :=
  (∀ t ∈ F, G.IsNClique 3 t ∨ Gᶜ.IsNClique 3 t) ∧
    (F : Set (Finset (Fin n))).Pairwise (fun s t => (s ∩ t).card ≤ 1)

/-- Let $h(n)$ be the minimum, over all red/blue colourings of the edges of $K_n$, of the largest number of pairwise edge-disjoint monochromatic triangles. Then $\liminf_{n\to\infty} h(n)/n^2 \ge 1/12$; equivalently, for every $\varepsilon > 0$ and all sufficiently large $n$, every two-colouring of $K_n$ contains at least $(1/12 - \varepsilon)n^2$ pairwise edge-disjoint monochromatic triangles. -/
theorem erdos_76 :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ G : SimpleGraph (Fin n),
      ∃ F : Finset (Finset (Fin n)), IsMonoTrianglePacking G F ∧
        (1 / 12 - ε) * (n : ℝ) ^ 2 ≤ (F.card : ℝ) := by
  sorry

end Erdos76

end Thesis.Erdos76
