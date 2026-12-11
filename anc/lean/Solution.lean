module

public import LindelofRH

/-!
# Proof of the statement in `Challenge.lean`

The proof is in `LindelofRH/`: `Eta.lean` (the alternating zeta function), `Crude.lean` (a
polynomial bound for `ζ` in `1/4 ≤ Re s ≤ 4`), `ThreeCircles.lean` (Hadamard's three circles
theorem and holomorphic logarithms on discs), `Bounds.lean` (bounds for `log ζ` under RH) and
`Main.lean` (the Lindelöf bound).
-/

@[expose] public section

namespace Lindelof

theorem lindeloef_hypothesis_of_riemannHypothesis (hRH : RiemannHypothesis) :
    ∀ ε : ℝ, ε > 0 → ∃ C : ℝ, ∀ t : ℝ,
      ‖riemannZeta (1 / 2 + t * Complex.I)‖ ≤ C * (1 + |t|) ^ ε := by
  intro ε hε
  exact LindelofRH.lindelof_of_RH hRH ε hε

end Lindelof
