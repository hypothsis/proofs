/- From Thesis (https://git.thsis.org/thsis/checker, commit a7f9ec2d840b0b34212af47bb3dfb85622086de9), PlaneFixedPoint.lean, under the MIT License. Vendored by Thesis as Thesis.PlaneFixedPoint. -/
import Mathlib

namespace Thesis.PlaneFixedPoint

/-!
# The plane fixed point problem

*References:*
- [Be67] Bell, H., *On fixed point properties of plane continua*. Transactions of the American Mathematical Society 128 (1967), 539–548.
- [Ha07] Hagopian, C. L., *An update on the elusive fixed-point property*. Open Problems in Topology II, Elsevier (2007).
- [BFMOT13] Blokh, A., Fokkink, R., Mayer, J., Oversteegen, L. and Tymchatyn, E., *Fixed point theorems for plane continua with applications*. Memoirs of the American Mathematical Society 224 (2013), no. 1053.
- [Wikipedia](https://en.wikipedia.org/wiki/Fixed-point_property)
-/

namespace PlaneFixedPoint

/--
Every continuous map from a nonseparating plane continuum to itself has a fixed point. Here a nonseparating plane continuum is a compact connected nonempty set $K$ in the plane whose complement is connected. The question is Problem 107 of the Scottish Book (1930s) and is known as the plane fixed point problem; the expected answer is yes, and that direction is stated.

Borsuk proved it when $K$ is also locally connected, Cartwright and Littlewood for maps that extend to orientation-preserving homeomorphisms of the plane, Bell for maps that extend to the plane, and Hagopian for arcwise connected $K$; it is open in general. The plane is `ℂ`, and `IsConnected` includes nonemptiness.
-/
theorem plane_fixed_point (K : Set ℂ) (hK : IsCompact K) (hconn : IsConnected K)
    (hsep : IsConnected Kᶜ) (f : K → K) (hf : Continuous f) : ∃ x, f x = x := by
  sorry

end PlaneFixedPoint

end Thesis.PlaneFixedPoint
