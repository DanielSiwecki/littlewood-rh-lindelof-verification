module

public import Mathlib
public import LindelofRH

/-!
# The Lindelöf hypothesis from the Riemann hypothesis

The Lindelöf hypothesis says that `|ζ(1/2 + t i)| ≪_ε (1 + |t|)^ε` for every `ε > 0`. Littlewood
(1912) showed that it follows from the Riemann hypothesis.

This file states that implication. The hypothesis is Mathlib's `RiemannHypothesis`. The conclusion
is the statement of `lindeloef_hypothesis`, Problem 7 of the AIM problem list "AI and Number Theory"
(May 2026, https://www.aimath.org/pastworkshops/aint26problemlist.lean), with the type of `ε` written
out as `ℝ`. (In the AIM file the binder `∀ ε > 0` has no type ascription, and Lean elaborates `ε` as
a natural number there, so that statement only asks for the exponents `ε = 1, 2, 3, …`.)
-/

@[expose] public section

namespace Lindelof

/-- **The Lindelöf hypothesis from the Riemann hypothesis.** If the Riemann hypothesis holds, then
for all `ε > 0` there is a constant `C` such that `‖ζ(1/2 + t i)‖ ≤ C (1 + |t|)^ε` for all real
`t`. -/
theorem lindeloef_hypothesis_of_riemannHypothesis (hRH : RiemannHypothesis) :
    ∀ ε : ℝ, ε > 0 → ∃ C : ℝ, ∀ t : ℝ,
      ‖riemannZeta (1 / 2 + t * Complex.I)‖ ≤ C * (1 + |t|) ^ ε := by
  intro ε hε
  exact LindelofRH.lindelof_of_RH hRH ε hε

end Lindelof
