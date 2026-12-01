# Papers IV V and VI submission audit

Audit date: 30 November 2026. Baseline: `92db79eedeb064694ff20e9201d73fc2bc0857f4`.

**Verdict:** the revised IV, V and VI are suitable for submission as research preprints within their stated scope. This scoped AI-assisted mathematical and source review identified no unresolved essential defect. It is not independent specialist refereeing or formal verification. The broad realization construction in IV remains the part most deserving of specialist scrutiny.

The revisions below are applied to the canonical sources. Author lists are preserved. The displayed manuscript dates are intentionally advanced to November 2026, with the original dates recorded in the revision paragraphs. Earlier provenance notes remain unchanged.

## Paper IV proof audit and improvement

The audit followed the realization, Fourier comparison, arithmetic rank-one lifting, Tannakian exactness and Picard–Vessiot comparison chain. In particular:

- Saito's arithmetic mixed-sheaf category is the filtered algebraic model in Section 1.8(ii) of [math/0611597](https://arxiv.org/abs/math/0611597), with the following remark on the algebraic V-filtration. It is not merely objectwise descent of a complex realization.
- The hypotheses and effacement construction in Section 2 of [Tubach v4](https://arxiv.org/abs/2309.11999v4), including the point-category condition and dualizability of lisse objects, match the transfer argument. The bounded-amplitude descent argument is the one in Theorem 3.24. The separate six-operation comparison is needed in addition to initiality, as in Theorem 4.5. The paper correctly uses v4 numbering, not the different published numbering.
- Tensor compatibility is checked separately on concentrated generators; faithfulness of a derived realization is not assumed. Absolute integration and Tate normalization are separately identified.
- Nonzero-scale realization uses [Virk v4](https://arxiv.org/abs/2605.14904v4). The proof retains the algebraic kernel, scale sign, shifts and actual comparison, and uses faithful scalar extension to reflect the complex comparison statements.
- The finite-scale regularity and nearby-cycle argument retains ordinary geometric constituents. The exceptional unipotent case uses the sequences (5.21) and (5.22), not only Corollary 5.20, in Sabbah's Fourier comparison. Rank-one finite monodromy and the subsequent algebraic connection lift are distinct steps.
- [Huber–Wüstholz, Theorem 9.14](https://arxiv.org/abs/1805.10104) explicitly gives fullness and closure under subquotients for the de Rham–Betti realization of 1-motives. This supports the Tate-line lifting step; it is not a conjectural general period theorem.
- The actual comparison matrix is related to a normalized fundamental matrix by its constant comparison matrix. The constant period field is retained. No numerical specialization theorem for arbitrary exponential periods or Gamma constants follows from functional injectivity.

The revision adds `cor:finite-gamma-packet`. For an arbitrary packet with weights m_1,...,m_s and denominator N, its functional extension has degree N/gcd(N,m_1,...,m_s), with the corresponding cyclic Kummer differential Galois group. A basis of the congruence lattice gives a finite presentation after adjoining power relations. Those power relations are essential in the polynomial ring: a lattice basis alone can leave components on coordinate hyperplanes. The proof explicitly makes each coordinate invertible. Relations among the constant Gamma values are still imposed in the coefficient field, not solved.

Version pinning is updated for Commelin–Habegger–Huber v4 and Snodgrass v2. The merged former Part II of the former reference is not treated as an independent current paper.

## Paper V proof audit and improvement

The review checked the separation between linear comparison and full field independence. The former uses irreducibility and actual-chain detection; ordered critical-difference separation and boundary disjointness belong to the latter. The audit followed weighted normal forms, tameness and Picard–Lefschetz irreducibility, the separated-root group argument, the stable-lattice boundary obstruction, the affine actual-solution criterion, and the two uses of Beukers' theorem.

The elliptic example uses its continued density germ: its saddle is outside the displayed triangle. The rank-six example retains exact resultant, Frobenius and Sturm certificates. The noncoprime rank-three example has its own irreducibility argument; it is not promoted to a general noncoprime theorem. Boundary fields still use the specified faces. None of these statements requires IV.

The revision adds `cor:measure`, applying [Adamczewski–Faverjon, Theorem 1.1](https://arxiv.org/abs/2502.09999v1) to the closed actual boundary-and-moment E-function vector. If its functional transcendence degree is tau, nonzero integer-polynomial values have a bound C_1(d) H^(-C_2 d^tau). C_1 may depend on the degree; C_2 does not. No numerical values for these constants are claimed. The estimate is attributed to its source; its application here uses the established boundary-relative independence.

The reference comparison now includes [Adamczewski–Faverjon's 2024 relation theorem](https://doi.org/10.5802/crmath.634), rather than implying that algorithmic relation detection starts with the new Ritt result. The published Hexagon versions of I–III are cited explicitly: [I](https://hexagonmath.org/2611.00736v1), [II](https://hexagonmath.org/2611.00737v1), [III](https://hexagonmath.org/2611.00738v1).

## Paper VI proof audit and improvements

The radial multinomial coefficient bound and dominated summation, the block-radial concentration and tail estimates, the slicing factors, the specialized twisted remainder, and the characteristic-five argument were checked. The finite gcd calculation remains confined to exponents 0 through 100, hence dimensions 3 through 103. It is not an all-exponent proof that every exceptional set is empty.

Three mathematical improvements are integrated:

1. `prop:first-correction` gives I_0+I_1/m+O(m^-2). With A=f_(D-1) and B=f_(D-2) restricted to the simplex, I_1 is the integral of exp(A/D) times B/D^2 − (D−1)A^2/(2D^3) − (n−1)A/D^2. The proof controls the summation tails uniformly for bounded coefficients. For f=(x+y)^2+4 pi i x, I_0=0 and I_1=−pi i/2, giving eventual nonvanishing despite a zero leading limit.
2. `cor:integer-gamma` extends both formulas to positive integer Gamma weights by replication of variables and Dirichlet slicing. It does not assert arbitrary complex or positive real weights.
3. `lem:specialization` and `thm:complex` now prove **eventual nonvanishing at complex parameters**, rather than only infinitely many nonzero moments. If one complex parameter had infinitely many zero moments, impose the equations indexed by that particular infinite set and the required open conditions. The resulting proper ideal has an algebraic point by the weak Nullstellensatz. That algebraic point would have infinitely many zero moments, contradicting its nonzero radial limit. Finite generation of the ideal does not require a uniform bound on the indices. This argument gives neither a uniform effective threshold nor nonvanishing of every limiting period.

Thus the odd-degree family works at every complex scale. The quartic family works outside its specified finite algebraic exceptional set, and at every complex scale in dimensions 3 through 103. The analogous block families inherit the same strengthening. No unrestricted FC(n), general Strong Factorial Conjecture, or arbitrary-simplex nonvanishing theorem is asserted.

The bibliography now cites the original Factorial Conjecture source, van den Essen–Wright–Zhao, *On the Image Conjecture*, J. Algebra 340 (2011), 211–224, and the published Edo–van den Essen paper. Recent Hexagon overlap is distinguished from dependencies: [Long's bivariate paper](https://hexagonmath.org/2611.00813v1), [van Rijn's univariate binomial preprint](https://hexagonmath.org/2611.01063v1), and [Barez's composition-rigidity preprint](https://hexagonmath.org/2611.01318v1). Their claimed scopes are recorded without relying on their new proofs.

## Recovered discussions and very recent results

The recent chats titled *Ritt Problem Decidability Summary*, *Factorial Conjecture Paper*, *Prove Strong Factorial Conjecture*, *Evaluate Ramanujan Petersson Formalization*, and the RH/GRH discussions were consulted. Their suggestions were treated as research leads, not as established dependencies. The complex-parameter eventual-nonvanishing argument above is the concrete strengthening recovered from the factorial discussion.

| Recent source | Relevance and decision |
| --- | --- |
| [Fang–Freitag–Harrison-Trainor, 2611.27008v1](https://arxiv.org/abs/2611.27008v1) | Decidability of ordinary differential prime decomposition and containment over a computable characteristic-zero differential field with a splitting algorithm. Useful for component questions, but no integration-chain identification or numerical transcendence follows automatically. Cited in V; not a proof input. |
| [Fischler–Rivoal, 2610.16603v1](https://arxiv.org/abs/2610.16603v1) | A genuinely recent E-value nonunit theorem. Its asymptotic exponential-component criterion is a promising separate direction for V, but a nonzero period or an SL group alone does not supply the required specialized component values. No nonunit claim is added without that check. |
| [Fraccaro–Lapierre, 2611.01208v1](https://hexagonmath.org/2611.01208v1) | Claims the full unit classification for broad E-values. The claimed theorem was not independently cleared in this audit and is not used to strengthen V. In particular a general torsor comparison must preserve the needed differential and analytic structures. |
| [Alpöge's RH announcement](https://alpo.ge/remark.pdf), [Sutherland's verification record](https://math.mit.edu/~drew/grh/), and [Rubinstein's shortened outline v2](https://hexagonmath.org/2611.01258v2) | The arithmetic theta, divisibility and determinant constructions suggest methods, but no such construction for the actual EIT chain periods was identified. A prime-counting zero-free theorem does not itself remove the chain-detection, boundary-disjointness or constant-period hypotheses. No RH-dependent improvement is asserted. |
| [Axiom's Ramanujan–Petersson account](https://axiommath.ai/research/ramanujan-tau-function/) | Covers holomorphic eigenforms of integer weight at least two, with arbitrary level and character. Its trace comparison is interesting, but no matching Hecke/Frobenius trace system for these exponential periods has been constructed. It supplies no automatic general Ramanujan or numerical-period theorem for IV–VI. |

These searches are a targeted current-literature check, not a claim to have excluded every unpublished overlap or audited the large RH formalizations.

## Reproducibility and submission record

The exact suite passes 25 tests, including the existing 101 gcd checks, normal forms and boundary certificates, plus independent finite checks of the first radial correction, its zero-leading-period example, and integer Gamma replication. These checks do not replace the proofs of asymptotic summation, geometric irreducibility, or specialization.

All 12 managed documents compile locally. The local Ubuntu 26.04 TeX distribution produces layout differences from the repository's established Ubuntu 24.04 snapshots, already present before this revision. Unrelated PDF snapshots are preserved. The CI diagnostic build produces fresh artifacts after a failed comparison without changing that failure to a success; revised snapshots are then verified by the original check.

### Completion of the manuscript audit

The revised snapshots were taken from the established Ubuntu 24.04 build, with all unrelated snapshots preserved. [CI run 46577016464](https://github.com/long-mathematics/exponential-integral-theorem/actions/runs/46577016464) passed the original `make test` and `make check` on commit `e403bee26946aad15d3113571e61582048e53697`. All 83 pages of the three revised PDFs were rendered and visually inspected, including separate inspection of the new formulas and specialization proof. No clipping, missing formulas, or broken references were found. Paper VI retains one nonfatal underfull bibliography box.

The source packages contain the canonical TeX and, for V and VI, the relevant exact-check scripts under `anc/`. Private Hexagon drafts have been prepared; preparation and successful compilation are not submission or acceptance. Public deposit identifiers, if assigned, belong in a later submission record. The audit verdict remains that IV, V and VI are suitable for submission as research preprints with their stated hypotheses and limits; specialist refereeing and formal verification remain distinct from this audit.
