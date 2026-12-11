/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos216.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos216. -/
import Mathlib

namespace Thesis.Erdos216

/-!
# Erdős problem 216

*Source:* https://www.erdosproblems.com/216

Stated on the Thesis board for state unit 2404 and accepted after review.
-/

namespace Erdos216

/-- The Euclidean plane $\mathbb{R}^2$. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- A finite set $P \subset \mathbb{R}^2$ is in general position when no three distinct points of $P$ are collinear. -/
def InGeneralPosition (P : Finset Plane) : Prop :=
  ∀ a ∈ P, ∀ b ∈ P, ∀ c ∈ P, a ≠ b → a ≠ c → b ≠ c → ¬ Collinear ℝ ({a, b, c} : Set Plane)

/-- A $k$-hole in $P$: a subset $Q \subseteq P$ of exactly $k$ points in convex position (no point of $Q$ lies in the convex hull of the others) such that no point of $P$ lies in the interior of $\operatorname{conv} Q$. -/
def HasHole (k : ℕ) (P : Finset Plane) : Prop :=
  ∃ Q ⊆ P, Q.card = k ∧
    ConvexIndependent ℝ (fun x : (Q : Set Plane) => (x : Plane)) ∧
    ∀ p ∈ P, p ∉ interior (convexHull ℝ (Q : Set Plane))

/-- For an integer $k \ge 3$, let $g(k)$ be the least $n$, if one exists, such that every set of $n$ points in general position in the plane contains a $k$-hole (the vertices of an empty convex $k$-gon). For which $k$ does $g(k)$ exist? The answer stated here: $g(k)$ exists exactly when $3 \le k \le 6$. -/
theorem erdos_216 :
    ∀ k : ℕ, 3 ≤ k →
      ((∃ n : ℕ, ∀ P : Finset Plane, P.card = n → InGeneralPosition P → HasHole k P) ↔
        k ≤ 6) := by
  sorry

end Erdos216

end Thesis.Erdos216
