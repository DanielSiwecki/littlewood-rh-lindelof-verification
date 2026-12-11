# Lean verification project

Lean `v4.36.0`, Mathlib `v4.36.0`.

```sh
lake exe cache get
lake build
```

The main formal proof is in `LindelofRH/`. `Challenge.lean` states the Littlewood implication in the challenge format, and `Solution.lean` supplies the wrapper proof. The wrapper applies the original theorem `LindelofRH.lindelof_of_RH`; it does not replace or claim authorship of the original mathematical development.

The declaration `Lindelof.lindeloef_hypothesis_of_riemannHypothesis` depends only on `propext`, `Classical.choice`, and `Quot.sound`.