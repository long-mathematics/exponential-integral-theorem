# EIT Ia in Lean

[Transfer.lean](EitIa/Transfer.lean) proves the conditional transfer equivalence
`EitIa.paperIa_transfer` for finite chains of continuously differentiable pieces
and the interval consequence `EitIa.paperIa_transcendental` for every nonconstant
algebraic polynomial phase. [Criterion.lean](EitIa/Criterion.lean) proves the general algebraic-value
criterion `EitIa.paperIa_criterion`. Both corollaries include the affine case.

The five hypotheses are grouped in `IaInputs`. They cover the E-function moment
and division results, Borel regular singularity, the common-tree and jump
representation, and standard projective curve facts. Neither the transfer
theorem of Paper II nor Lindemann–Weierstrass is a hypothesis of the final results.
See [the audit](TRANSFER-AUDIT.md) for the precise scope of these formulations.

The project pins Lean 4.36.0 and Mathlib v4.36.0. With Elan on PATH, run from
this directory

```bash
lake exe cache get
lake build
lake env lean Audit.lean
```

The audit prints the assumptions, theorem signatures and logical axioms.
Explicit mathematical hypotheses do not appear in the logical axiom list.
[EXTERNAL-INPUTS.md](EXTERNAL-INPUTS.md) records an earlier library search.
