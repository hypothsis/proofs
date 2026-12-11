/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos529.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos529. -/
import Mathlib

namespace Thesis.Erdos529

/-!
# Erdős problem 529

*Source:* https://www.erdosproblems.com/529

Stated on the Thesis board for state unit 2455 and accepted after review.
-/

namespace Erdos529

open Filter

/-- Points `x` and `y` of $\mathbb Z^k$ are nearest neighbours: their $\ell^1$ distance is $1$, so they differ by $\pm 1$ in exactly one coordinate. -/
def IsNeighbor {k : ℕ} (x y : Fin k → ℤ) : Prop :=
  ∑ j, |x j - y j| = 1

/-- $\mathrm{SAW}_k(n)$: the maps $\omega : \{0,1,\ldots,n\} \to \mathbb Z^k$ with $\omega(0) = 0$, successive vertices nearest neighbours, and $\omega$ injective. -/
def SAW (k n : ℕ) : Set (Fin (n + 1) → Fin k → ℤ) :=
  {ω | ω 0 = 0 ∧ (∀ i : Fin n, IsNeighbor (ω i.castSucc) (ω i.succ)) ∧ Function.Injective ω}

/-- The Euclidean norm $\|x\|_2$ of a point $x \in \mathbb Z^k$. -/
noncomputable def eucl {k : ℕ} (x : Fin k → ℤ) : ℝ :=
  Real.sqrt (∑ j, ((x j : ℝ)) ^ 2)

/-- $d_k(n) = \mathbb E_{k,n}[\|\omega(n)\|_2]$, the mean of $\|\omega(n)\|_2$ over the uniform measure on $\mathrm{SAW}_k(n)$. The set is finite (every $\omega(i)$ lies in $[-n,n]^k$) and, for $k \ge 1$, nonempty, so the `finsum` and `Nat.card` below are the genuine sum and count. -/
noncomputable def d (k n : ℕ) : ℝ :=
  (∑ᶠ ω ∈ SAW k n, eucl (ω (Fin.last n))) / (Nat.card (SAW k n) : ℝ)

/-- Let $d_2(n)$ be the expected Euclidean distance from the origin of the endpoint of a uniformly random $n$-step self-avoiding walk in $\mathbb Z^2$ started at $0$. Then $\lim_{n\to\infty} d_2(n)/n^{1/2} = \infty$. -/
theorem erdos_529 :
    Tendsto (fun n : ℕ => d 2 n / Real.sqrt n) atTop atTop := by
  sorry

end Erdos529

end Thesis.Erdos529
