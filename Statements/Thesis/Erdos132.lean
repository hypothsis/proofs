/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos132.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos132. -/
import Mathlib

namespace Thesis.Erdos132

/-!
# Erdős problem 132

*Source:* https://www.erdosproblems.com/132

Stated on the Thesis board for state unit 2391 and accepted after review.
-/

namespace Erdos132

/-- The set $D(A)$ of distinct Euclidean distances $|x-y|$ with $x \ne y$ in $A$. The plane is `EuclideanSpace ℝ (Fin 2)`, so `dist` is the Euclidean distance (on `ℝ × ℝ` it would be the sup distance). -/
noncomputable def distances (A : Finset (EuclideanSpace ℝ (Fin 2))) : Finset ℝ :=
  A.offDiag.image (fun p => dist p.1 p.2)

open Classical in
/-- The multiplicity $\mu_A(d)$: the number of two-element subsets $\{x,y\} \subseteq A$, $x \ne y$, with $|x-y| = d$. -/
noncomputable def mult (A : Finset (EuclideanSpace ℝ (Fin 2))) (d : ℝ) : ℕ :=
  ((A.powersetCard 2).filter (fun s => ∃ x ∈ s, ∃ y ∈ s, x ≠ y ∧ dist x y = d)).card

open Classical in
/-- $q(A) = |\{d \in D(A) : \mu_A(d) \le n\}|$ with $n = |A|$: the number of distances that occur at least once but between at most $n$ pairs of points. -/
noncomputable def q (A : Finset (EuclideanSpace ℝ (Fin 2))) : ℕ :=
  ((distances A).filter (fun d => mult A d ≤ A.card)).card

/-- Erdős Problem 132 (Erdős and Pach), the headline question and Erdős's conjecture. For a set $A \subset \mathbb{R}^2$ of $n$ points, call a distance infrequent if it occurs at least once but between at most $n$ pairs of points, and let $q(A)$ be the number of infrequent distances. Conjecture: every set of $n \ge 5$ points in the plane has $q(A) \ge 2$, that is, besides the diameter (which has multiplicity at most $n$ by Hopf and Pannwitz) some other distance has multiplicity at most $n$. The bound $n \ge 5$ is needed: the rhombus of two equilateral triangles has $q = 1$. The source's second question, whether $F(n) = \min_{|A| = n} q(A) \to \infty$, is independent of this one and is a separate unit. -/
theorem erdos_132 :
    ∀ A : Finset (EuclideanSpace ℝ (Fin 2)), 5 ≤ A.card → 2 ≤ q A := by
  sorry

end Erdos132

end Thesis.Erdos132
