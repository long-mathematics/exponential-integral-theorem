# Conditional transfer in Paper Ia

[Paper Ia](../papers/01a-short-proof/eit-ia.tex) gives a short reproof of
Paper II, Theorem 1.2. The entry points are in [Transfer.lean](EitIa/Transfer.lean)
and [Criterion.lean](EitIa/Criterion.lean). All three take the same explicit
argument `inputs : IaInputs`.

* `paperIa_transfer` proves both implications for finite families of chains.
* `paperIa_criterion` proves that a unit-amplitude integral has algebraic value
  at the specified parameter exactly when it vanishes identically.
* `paperIa_transcendental` proves transcendence between distinct algebraic
  endpoints for every nonconstant phase, including affine phases.

## What is assumed

These are mathematical hypotheses. Their formulations include the indicated
changes of coordinates and consequences of the cited results. No derivation
from the original publications is claimed.

| Field of `IaInputs` | Exact scope of the input |
| --- | --- |
| `moments` | [MomentInput](EitIa/SeriesInputs.lean) gives the E-function property and Taylor identification for the entire finite sum, including exponentials. This packages Paper I, Proposition 2.2 with finite-sum closure and evaluation. |
| `division` | [DivisionInput](EitIa/SeriesInputs.lean) gives Beukers, Proposition 4.1 in factorial-scaled coefficients at a nonzero algebraic zero. The quotient can use a different number field. |
| `regular` | [RegularSingularityInput](EitIa/Transfer.lean) gives the consequence of André–Chudnovsky–Katz used through Fischler–Rivoal, Theorem 6. It includes passage to the G-series, inversion and multiplication by the reciprocal variable. After clearing denominators the highest derivative has strictly higher coefficient degree than all lower derivatives. |
| `tree` | [CommonTreeInput](EitIa/Transfer.lean) packages Paper II, Lemmas 7.1–7.2 and §7 with the analytic identification of the Borel germ, continuation to the edges and the normalized Cauchy jump. [EdgeRepresentation](EitIa/TreeInput.lean) states the resulting algebraic branch and linearity properties. |
| `projective` | [ProjectiveInput](EitIa/TreeInput.lean) supplies the standard smooth projective curve facts used implicitly in Ia, separately from the named citations. [CurveOrders](EitIa/CurveOrders.lean) lists the places, local differentiation laws, an infinity place and rigidity for a finite extension of ℂ(t). |

The common-tree assumption concerns the integral term alone. It gives a
finite sum of edge periods. On each edge the normalized jump of the Borel
transform of that integral is a sum of branch densities. The jump is modeled
as a partially defined operation, single-valued on its domain, killing 1 and
compatible with addition, differentiation and rational multiplication.
The edge integral is represented by a linear functional on the branch field
evaluated at the density. Only its value on the density is prescribed.
No assertion that arbitrary meromorphic functions are integrable is needed.
Constructing these data from analytic continuation remains part of the input.

## What Lean derives

1. [CompactChains.lean](EitIa/CompactChains.lean) uses entire primitives to
   replace each chain by radial segments. A piece is a C¹ parametrization on
   the real line restricted to [0,1]. The weights and internal endpoints can be
   arbitrary complex numbers. Equality of boundary cycles is expressed by
   equality on every test function. The supplied boundary has algebraic
   weights and points and total weight zero.
2. [Infinity.lean](EitIa/Infinity.lean) works in formal Laurent series in
   w = 1/t with derivative −w² d/dw. Factorization at ξ yields the first-order
   equation. The exponential terms give the actual fractions b/(t−β).
3. [DifferentialTransport.lean](EitIa/DifferentialTransport.lean) computes
   right division on H by induction. The remainder is the polynomial sum of
   pᵢ(t)(−ξ)ⁱ. [FuchsianSymbol.lean](EitIa/FuchsianSymbol.lean) proves it
   nonzero by degree dominance. Thus the existence of the jump of H follows
   from that of the right-hand side. This uses Ia's equation (2) directly,
   bypassing a separate monodromy proof.
4. [EdgeElimination.lean](EitIa/EdgeElimination.lean) obtains the jump equation
   in the branch field. [BranchOrders.lean](EitIa/BranchOrders.lean) proves
   the branch order formulas from q(x) = t. The degree bound gives the strict
   pole bound for the primitive. Local order comparison and projective
   rigidity force the density to vanish. Summing gives F identically zero.
5. [RationalTransport.lean](EitIa/RationalTransport.lean) constructs the
   re-expansion of rational functions by common numerators and denominators.
   The same division argument gives a rational representation of H and its
   local equation. [PoleExpansion.lean](EitIa/PoleExpansion.lean) isolates
   the chosen coefficient with regular remainder. The Laurent equation
   kills that coefficient at every frequency, including points on the tree.
6. The affine deductions use the empty integral family, grouping any
   zero frequency with the constant term. In the criterion the degree-zero
   condition then removes the last possible boundary weight.

Neither transfer nor Lindemann–Weierstrass is an input to the final theorems.
Earlier auxiliary declarations accepting those hypotheses remain available
as intermediate implications. The earlier fixed-field Beukers proposal and
the separate partial formalization of the moment machinery are not required
by this proof.

## Verification

Run `lake build` and `lake env lean Audit.lean` in this directory. Inspect
the printed propositions as well as the axiom report. The latter cannot
detect mathematical assumptions supplied as arguments. This audit certifies
the conditional deductions only.

On 2026-12-26 both commands passed with Lean 4.36.0 and Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The three final declarations
reported only `propext`, `Classical.choice` and `Quot.sound`. The source check
found no proof placeholders or new axiom declarations.
