# The Lindelöf hypothesis from the Riemann hypothesis (Lean 4)

```lean
theorem Lindelof.lindeloef_hypothesis_of_riemannHypothesis (hRH : RiemannHypothesis) :
    ∀ ε : ℝ, ε > 0 → ∃ C : ℝ, ∀ t : ℝ,
      ‖riemannZeta (1 / 2 + t * Complex.I)‖ ≤ C * (1 + |t|) ^ ε
```

`RiemannHypothesis` and `riemannZeta` are Mathlib's. The conclusion is Problem 7
(`lindeloef_hypothesis`) of the AIM problem list *AI and Number Theory* (May 2026), with `ε` typed
as a real number. (In the AIM file, `∀ ε > 0` has no type ascription and Lean elaborates `ε` as a
natural number, which only asks for the exponents 1, 2, 3, ….)

## The proof (Littlewood 1912; Titchmarsh §14.2)

| File | Content |
|---|---|
| `LindelofRH/Eta.lean` | the alternating zeta function `η(s) = (1 - 2^(1-s)) ζ(s)`, `‖η(s)‖ ≤ K‖s‖` for `Re s ≥ 1/10` |
| `LindelofRH/Crude.lean` | `‖ζ(s)‖ ≤ C (Im s + 5)` for `1/4 ≤ Re s ≤ 4`, `Im s ≥ 2`: `‖1 - 2^(1-w)‖ ≥ 1/50` at distance `≥ 1/8` from its zeros `1 + 2πij/log 2`, and the maximum modulus principle near them |
| `LindelofRH/ThreeCircles.lean` | Hadamard's three circles theorem (from Mathlib's three lines theorem via `z ↦ f(c + eᶻ)`); holomorphic logarithms of nonvanishing functions on discs |
| `LindelofRH/Bounds.lean` | under RH: `log ζ` on `|s - (2 + it)| < 3/2`; Borel–Carathéodory gives `‖log ζ‖ ≤ B₁` on radius `1/2` and `≪ log t` on radius `3/2 - δ/2`; three circles gives `‖ζ(s)‖ ≤ t^ε` for `1/2 + δ ≤ Re s ≤ 3/2`, `t` large |
| `LindelofRH/Main.lean` | three circles for `ζ` on `|s - (1 + it)| = 1/2 - δ` and `3/4` reaches `Re s = 1/2`; compactness for small `|t|`; `ζ(conj s) = conj ζ(s)` for `t < 0` |

## Build

```
lake exe cache get
lake build
```

Lean `v4.36.0`, Mathlib `v4.36.0`. `#print axioms Lindelof.lindeloef_hypothesis_of_riemannHypothesis`
gives `[propext, Classical.choice, Quot.sound]`.

## License

MIT. See `LICENSE`.
