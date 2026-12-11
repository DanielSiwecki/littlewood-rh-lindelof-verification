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
| `anc/lean/LindelofRH/Eta.lean` | the alternating zeta function `η(s) = (1 - 2^(1-s)) ζ(s)`, `‖η(s)‖ ≤ K‖s‖` for `Re s ≥ 1/10` |
| `anc/lean/LindelofRH/Crude.lean` | `‖ζ(s)‖ ≤ C (Im s + 5)` for `1/4 ≤ Re s ≤ 4`, `Im s ≥ 2`: `‖1 - 2^(1-w)‖ ≥ 1/50` at distance `≥ 1/8` from its zeros `1 + 2πij/log 2`, and the maximum modulus principle near them |
| `anc/lean/LindelofRH/ThreeCircles.lean` | Hadamard's three circles theorem (from Mathlib's three lines theorem via `z ↦ f(c + eᶻ)`); holomorphic logarithms of nonvanishing functions on discs |
| `anc/lean/LindelofRH/Bounds.lean` | under RH: `log ζ` on `|s - (2 + it)| < 3/2`; Borel–Carathéodory gives `‖log ζ‖ ≤ B₁` on radius `1/2` and `≪ log t` on radius `3/2 - δ/2`; three circles gives `‖ζ(s)‖ ≤ t^ε` for `1/2 + δ ≤ Re s ≤ 3/2`, `t` large |
| `anc/lean/LindelofRH/Main.lean` | three circles for `ζ` on `|s - (1 + it)| = 1/2 - δ` and `3/4` reaches `Re s = 1/2`; compactness for small `|t|`; `ζ(conj s) = conj ζ(s)` for `t < 0` |

## Build

The Lean project is in `anc/lean/`. The explicit `certxiv.json` manifest directs the independent replay runner to build that project.

```sh
cd anc/lean
lake exe cache get
lake build
```

Lean `v4.36.0`, Mathlib `v4.36.0`. `#print axioms Lindelof.lindeloef_hypothesis_of_riemannHypothesis`
gives `[propext, Classical.choice, Quot.sound]`.

## certXiv verification submission

This repository is a verification fork of the original Lean 4 development by Mark Vladimir Prizmic: https://github.com/markprizmic1-source/lindelof-rh-lean. The mathematical formalization and proof development remain attributed to the original author.

**Independent verification and challenge-wrapper contribution:** Daniel Adam Siwecki ([LinkedIn](https://www.linkedin.com/in/daniel-adam-siwecki/)). This contribution does not claim authorship of the underlying mathematical proof.

The challenge statement in `anc/lean/Challenge.lean` is completed here by importing `LindelofRH` and applying the already-proved theorem `LindelofRH.lindelof_of_RH`. The underlying mathematical proof modules are unchanged.

Independent checks performed for this submission:

- `lake build` succeeds with Lean 4.36.0 and Mathlib 4.36.0.
- No `sorry` or `admit` remains in the project's Lean source files.
- Lean's `#print axioms` for `Lindelof.lindeloef_hypothesis_of_riemannHypothesis` reports exactly `[propext, Classical.choice, Quot.sound]`.

## License

MIT. See `LICENSE`.
