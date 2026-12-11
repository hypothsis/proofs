/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos380.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos380. -/
import Mathlib

namespace Thesis.Erdos380

/-!
# Erdős problem 380

*Source:* https://www.erdosproblems.com/380

Stated on the Thesis board for state unit 2429 and accepted after review.
-/

namespace Erdos380

open Finset Filter Asymptotics

/-- The greatest prime factor $P(N)$ of $N$ exists and occurs in $N$ with exponent greater than $1$, that is $P(N)^2 \mid N$. False for $N = 0$ (no greatest prime factor) and $N = 1$ (no prime factor). -/
def GreatestPrimeRepeated (N : ℕ) : Prop :=
  ∃ p : ℕ, p.Prime ∧ p ^ 2 ∣ N ∧ ∀ q : ℕ, q.Prime → q ∣ N → q ≤ p

/-- An interval $[u, v]$ of positive integers ($1 \le u \le v$) is bad when the greatest prime factor of $\prod_{u \le m \le v} m$ occurs with an exponent greater than $1$. -/
def IsBad (u v : ℕ) : Prop :=
  1 ≤ u ∧ u ≤ v ∧ GreatestPrimeRepeated (∏ m ∈ Icc u v, m)

open scoped Classical in
/-- $B(x)$: the number of $n \le x$ contained in at least one bad interval. -/
noncomputable def B (x : ℕ) : ℕ :=
  ((Icc 1 x).filter fun n => ∃ u v : ℕ, IsBad u v ∧ u ≤ n ∧ n ≤ v).card

open scoped Classical in
/-- $\#\{n \le x : P(n)^2 \mid n\}$, where $P(n)$ is the largest prime factor of $n$. -/
noncomputable def A (x : ℕ) : ℕ :=
  ((Icc 1 x).filter fun n => GreatestPrimeRepeated n).card

/-- Call an interval $[u,v]$ bad if the greatest prime factor of $\prod_{u \le m \le v} m$ occurs with an exponent greater than $1$, and let $B(x)$ count the $n \le x$ contained in at least one bad interval. Then $B(x) \sim \#\{n \le x : P(n)^2 \mid n\}$, where $P(n)$ is the largest prime factor of $n$. -/
theorem erdos_380 :
    (fun x : ℕ => (B x : ℝ)) ~[atTop] (fun x : ℕ => (A x : ℝ)) := by
  sorry

end Erdos380

end Thesis.Erdos380
