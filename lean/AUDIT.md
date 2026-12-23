# EIT Ia formalization audit

Source under review: [`papers/01a-short-proof/eit-ia.tex`](../papers/01a-short-proof/eit-ia.tex), repository main at `0aff216159929801a972cae72286f806b50eec92`, especially the transfer theorem and the subsequent EIT I consequence. The source proves a finite-family transfer statement and deduces transcendence for nonconstant algebraic polynomial phases and distinct algebraic endpoints.

## Trust boundary

This project is an initial **conditional** formalization. The transfer assertion used as a hypothesis is a specialization of the paper's main theorem, not an independent formal derivation of that theorem. No proof in this project establishes Beukers' division theorem, the G-function regular-singularity theorem, the common-tree representation, the Cauchy jump formula, the algebraic-curve pole argument, or the residue argument. The interval is the explicit straight segment; the separate degree-one case, general compact chains and finite families of phases are outside the current checked conclusion. Consult the Lean declaration signatures for exact hypotheses and conclusions.

The source cites [Beukers, Proposition 4.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n1-p08.pdf) for division of an E-function by `z - ξ` when `ξ` is a nonzero algebraic zero. It cites [Fischler and Rivoal, Theorem 6](https://ems.press/content/serial-article-files/43350), reporting André–Chudnovsky–Katz, for regular singularity of a minimal G-function equation; the source also discusses infinity. Those citations were checked against the displayed statements, not formalized or independently reproved. The manuscript's common-tree representation is in [Paper II, Lemmas 7.1–7.2](../papers/02-compact-polynomial-line-kz/linear-kz-affine-line.tex).

## Manual review of the pole and residue step

Conditional on the construction of the jump and its algebraic function field, the valuation calculation in the source (lines 115–125) checks as follows. At a finite point, a pole of `h` would make `dh` strictly more singular than both `h dt` and `dA`. At a pole of `t` of order `m`, the degree bound gives `ord(dA) ≥ -m`, while `ord(dt) = -m-1`. If `k = ord(h) ≤ 0`, the term `ξ h dt` has order `k-m-1`, strictly less than both `-m` and the bound `ord(dh) ≥ k-1`, an impossibility. Thus `h` is holomorphic and vanishes above infinity; compactness forces it to be zero. The residue step at lines 126–130 then gives zero coefficients from the residue of an exact meromorphic differential. This is a manual conditional check, not a Lean verification of the algebraic curve, jump construction, or valuation framework. The common-tree and jump inputs were not independently reproved.

## Checked steps and limitations

- `expInterval` parametrizes the segment from `A` to `B` by `A + t(B-A)` for real `t ∈ [0,1]`; `expInterval_zero` proves the value at zero is `B-A`. This establishes the nonvanishing witness used for distinct endpoints.
- `expInterval_transcendental_of_paperIa` applies the explicitly assumed segment transfer theorem to the integral and a single constant exponential term. It proves transcendence for algebraic coefficients and endpoints with `A ≠ B` and polynomial degree at least two, at every nonzero algebraic parameter, assuming `PaperIaSegmentLinearTransfer`. `expInterval_one_transcendental_of_paperIa` gives the parameter-one case.
- `pole_order_inequalities` checks the two integer inequalities at infinity; it does not establish the valuation bounds on the differentials.
- `operator_remainder_identity` checks the algebraic identity `R H = Q B` from the operator decomposition `L = Q ∘ δ + R`, `L H = 0`, and `δ H = -B`. It models the identity after `δ = D + ξ` and `R` is multiplication by the rational remainder; existence of the division and the analytic domain are assumptions, not verified here.
- `remainder_operator_ne_zero` checks that `R` is nonzero if an element is killed by `δ` but not by `L`. The analytic regular-singularity argument for `exp(-ξ t)`, the identification of `R` with multiplication by a rational function, and faithfulness of that action are not formalized.

On 2026-12-23, `lake build` succeeded with Lean 4.36.0 and Mathlib revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. `lake env lean Audit.lean` reported only the standard axioms `propext`, `Classical.choice`, and `Quot.sound` for the checked declarations. The transfer assumption is an explicit theorem argument, not a global axiom, and therefore is not listed by `#print axioms`.

A successful Lean build checks only the formal declarations and their explicit hypotheses. In particular it is not an independent proof audit of the remaining paper, nor a certificate of an unconditional transcendence theorem.
