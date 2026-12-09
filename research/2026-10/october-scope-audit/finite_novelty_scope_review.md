# EIT: finite novelty-and-scope comparison

**Date:** 5 October 2026  
**Reviewed repository:** long-mathematics/exponential-integral-theorem  
**Frozen source commit:** d83904db95a9c68834c0949d5e52fe97c28a1613

## Purpose and outcome

This pass compares the current theorem statements and their key proof bridges with a bounded set of nearest primary predecessors. It is not a new line-by-line proof audit, an exhaustive priority search, or an independent certification of correctness. It changes no repository files.

The principal finding is that the current introductions of Papers I–III already make much of the necessary comparison. Their claims should be consolidated, not inflated or surrounded by repeated novelty discussion. Paper IV needs the clearest separation of inherited exponential/realization infrastructure from its claimed arithmetic and Tannakian comparison. Paper V should locate its main new arithmetic content in the actual-solution comparison and fixed example rather than in differential-system existence or specialization machinery.

Within the comparators inspected, no matching statement was identified that already supplies the complete strengthened conclusion of II–III, IV, or the fixed-face theorem of V. This bounded finding is not proof of absence from the literature. No new release-blocking mathematical objection was identified by this comparison; this is not clearance of every proof or citation in the series.

## Paper I — uniform algebraic-value rigidity

**Already established.** Beukers supplies refined E-function lifting at admissible algebraic points [B]. Adamczewski–Rivoal and Bostan–Rivoal–Salvy treat exceptional algebraic values and effective differential-equation computations for specified inputs [AR, BRS]. Pakovich–Muzychuk solve the polynomial moment problem [PM]. Delaygue's Theorem 1.2 gives a linear-independence criterion with pairwise disjoint associated finite singularity sets and transcendental values [D].

**Claimed additional conclusion.** For nonconstant q in Qbar[x] and an algebraic degree-zero boundary cycle Delta, I(q,Delta)(1) is algebraic if and only if the entire function I(q,Delta) vanishes identically. The paper also identifies the complete common-phase constant-coefficient relation space through inverse-branch densities, without a separation hypothesis on the singularity sets.

**Where the extra step occurs.** The explicit moment system and its homogeneous rigidity convert the polynomial-coefficient relations supplied by lifting into constant-coordinate relations. Polynomial-moment vanishing is then converted into vanishing of densities on a finite tree. The arithmetic conclusion is not supplied merely by the classical moment classification or by an algorithm for one E-function.

**Scope guard.** The fixed amplitude dx is essential. The manuscript already gives q=x(x−1), r=2x²−x+1, with integral from 0 to 1 of r exp(q) dx equal to 1 although the corresponding z-family is not identically zero. Keep that example. Do not present classical monomial/hypergeometric special cases or inverse-branch methods themselves as newly invented.

**Source location:** introduction and `thm:rigidity`; the moment-system/rigidity and Cauchy-tree portions of the proof. The existing introduction already states the algorithmic comparison and the amplitude limitation.

## Paper II — uniform linear geometric presentation

**Already established.** The arithmetic lifting framework is inherited from Beukers [B]. Fischler–Rivoal give algorithms for functional and value relation ideals of a specified finite tuple of E-functions [FR]. Such an algorithm is not itself a presentation of those relations by geometric period operations.

**Claimed additional conclusion.** Injectivity of the period map on the specified affine-line-generated subspace of compact curve-level formal exponential periods, including zero-dimensional exponentials. Every linear numerical relation is explained by bilinearity, functoriality through smooth affine curves, and twisted Stokes.

**Where the extra step occurs.** First reduce amplitudes modulo twisted exact forms and retain the endpoint exponentials (`sec:reduction`). For reduced amplitudes, direct-sum rigidity and the common-tree Cauchy argument give `thm:transfer` (`sec:direct-sums`, `sec:transfer-proof`). The simultaneous algebraic-cover argument (`sec:formal-relations`) then realizes the density identities by the formal operations. This last conversion is what makes the result a geometric/formal completeness theorem rather than an E-function lifting corollary alone.

**Scope guard.** In `thm:transfer`, deg(s_j) <= deg(q_j)−2 and deg(q_j) >= 2. The raw integral with an arbitrary amplitude can have nonzero endpoint contributions. Functoriality through other curves does not make the theorem a completeness theorem for all periods of arbitrary curves.

## Paper III — the affine-linear functional relation ideal

**Already established.** Fixed-tuple relation-ideal algorithms [FR], arithmetic lifting [B], and ordinary Picard–Vessiot representation theory [PV]. A reductive homogeneous group and a vector translation kernel do not, by themselves, make every relation ideal affine-linear.

**Claimed additional conclusion.** After adjoining the required finitely generated exponential coefficient ring, the functional polynomial relation ideal of the moment coordinates is generated by affine-linear relations. Together with Paper II and the elementary exponential identities, this yields injectivity on the tensor-generated affine-line formal algebra.

**Where the extra step occurs.** `thm:functional-linearity` combines the Laurent-polynomial horizontal-projector theorem, `lem:spectral-gauge`, `lem:base-change-semisimple`, and `lem:meromorphic-exclusion`. The affine cocycle splitting initially leaves a possible homogeneous term. The actual integral column is entire at zero; the complementary term is meromorphic there; the nonintegral residue spectrum excludes a nonzero such homogeneous solution. The constrained coordinates therefore lie in the exponential base ring, while the full translation action makes the remaining coordinates algebraically independent. Only after this structural step are Beukers lifting and Paper II applied.

**Scope guard.** 'Affine-linear' refers to moment variables over the exponential coefficient ring, not all original variables over Qbar. Products of affine-line generators are covered; arbitrary higher-dimensional integrals are not. The main introduction should mention the residue/actual-solution step, not imply reductivity alone is enough.

## Paper IV — relative exponential comparison, not first exponential motives

### Nearest framework results

**Gallauer–Pepin Lehalleur [GP].** Exponentiation of coefficient systems, including the inherited six operations and convolution structure; Theorem 5.22 in the checked version is a principal framework result. This is infrastructure, not the claimed relative period-injectivity theorem.

**Tubach [T].** Enhanced Nori and Hodge realizations with operation compatibilities and the relative Nori module presentation; see Theorems 4.1 and 4.5, Proposition 4.9, and Proposition 4.16 in version 4. Paper IV must not imply that no relative realization framework previously existed.

**Virk [V].** The quotient-heart structure and t-exact faithful nonzero exponential realizations are already established (Proposition 7.2, Theorems 7.5–7.6). Theorem 9.6 goes further: it gives a full faithful, t-exact embedding in the non-mixed differential-module setting while retaining the Fourier-scale variable. This is not a fixed-scale motivic comparison over the arithmetic constant-period field.

**Ayoub [A].** The ordinary relative functional-period theorem is the direct theorem-level analogue. It is a functional theorem, not a numerical specialization theorem.

### Claimed addition and exact proof bridges

**Algebraic interface.** `thm:algebraic-interface` constructs the algebraic realization over Qbar using the absolute de Rham augmentation and derived extension of scalars in the relative Nori module presentation. `lem:absolute-dR-comparison` and `lem:module-extension` are used to retain the actual comparison and operation maps, not merely isomorphic individual realized objects.

**Rank-one lifting.** `prop:regular-cycle-bridge` separates moderate algebraic nearby cycles from merely topological nearby local systems. `thm:finite-betti` provides finite Betti monodromy, not finite order of the original algebraic connection. The arithmetic kernel and `thm:global-RS` then supply actual invertible exponential-motivic lifts. These are distinct obligations; neither faithful realization nor finite topological monodromy alone supplies them.

**Exactness and periods.** Fixed parts plus those lifts produce motivic semi-invariant subspaces (`prop:semi`), then normality and the exact sequence (`thm:exact`). The subsequent Picard–Vessiot/torsor comparison establishes the correct smaller constant field instead of assuming it to prove comparison. The final conclusion is `thm:intro-functional` for the generic KZ Tannakian envelope at nonzero algebraic scale, after imposing the actual relations among constant exponential periods.

**What is not proved by this conclusion.** It neither determines the constant-period relations nor supplies arithmetic specialization at general algebraic points. It does not identify all categorical relations with an elementary list of integral manipulations, and it is not an exponential Ax–Schanuel theorem.

**Attribution recommendation.** Foreground the relative comparison theorem. Present the quotient heart, six-functor formalism, and faithful complex exponential realization as applications/adaptations of the cited frameworks. Add an explicit comparison to Virk Theorem 9.6 if discussing full faithfulness. The new contribution is the stated arithmetic/Tannakian comparison beyond those inputs, not a claim that every component of its proof is independently new.

## Paper V — three distinct levels

**General construction.** Holonomic direct-image finiteness and Fourier–Gauss–Manin methods are established tools; Sabbah supplies a relevant polynomial-complex model [S]. `thm:boundary-system` combines generic finite-dimensionality, polynomial representatives, literal Stokes, and one-dimensional face reduction into a finite system of actual E-functions. This is useful arithmetic packaging. Do not attribute finiteness for arbitrary q solely to a tame-polynomial rank theorem, or silently identify the rank with a Milnor number.

**Conditional criterion.** `thm:criterion` requires the specified special-linear Galois and projective-disjointness hypotheses and a nonzero actual quotient by the linear boundary space. Standard Galois/orbit machinery [PV, Si] does not verify these geometric and actual-solution hypotheses automatically.

**Verified fixed example.** For q=y²−x³+3x on the triangle with vertices (−1/2,−1), (1/2,0), (−1/2,1), the manuscript supplies polynomial Stokes reductions, the actual boundary system, and its normalization at zero. `lem:nonzero-quotient` uses the actual density's nonzero elliptic monodromy variation to rule out generation by the linear face space. `lem:projective-exclusion` compares the adjoint formal exponential factors to prove disjointness over the boundary system. Together these prove `thm:elliptic-main`.

The field is explicitly K_partial,0 = Qbar(z)(P0,P1,Q0,Ea,Eb), from the three fixed faces. `thm:values` applies the existing Siegel–Shidlovskii transcendence-degree equality, as recalled in Beukers Theorem 1.1, first to that boundary vector and then to the vector augmented by M0,M1. The degrees are d and d+2 both functionally and at every nonzero algebraic parameter; hence the two values are independent over the fixed-face value field. No new numerical specialization theorem is needed for this step.

**Scope guard.** The phase is additively separable; the domain is non-product and the fiber geometry is elliptic. The base field is the fixed-face field, not the field of all compact line periods. Only the two-coordinate remainder is unique; a polynomial Stokes certificate need not be unique. General multiblock completeness remains conditional. Actual functional/numerical independence does not use Paper IV; Papers II–III enter the stated formal interpretations.

## Bounded editorial actions

| Paper | Recommended action | Status from this pass |
|---|---|---|
| I | Consolidate existing comparison; preserve dx limitation and classical overlap | No new mathematical repair identified |
| II | Preserve reduced-amplitude transfer and highlight simultaneous-cover formalization | No new mathematical repair identified |
| III | State the residue/actual-entire-solution step in the proof summary | Explanatory strengthening |
| IV | Separate inherited frameworks from algebraic descent, saturation, exactness and constant-field comparison; mention Virk 9.6 accurately | Main novelty-positioning revision |
| V | Add focused prior-work comparison; distinguish general construction, conditional criterion and fixed example; attribute numerical step precisely | Attribution/scope clarification |

These are bounded changes to claim presentation. They do not call for broadening any theorem, restoring a withdrawn general claim, or restarting an unrestricted literature search. This pass does not independently clear every proof dependency for release.

## Proposed introduction paragraphs

The accompanying `proposed_novelty_paragraphs.tex` contains five separate insertions using current citation keys and theorem labels. For I–III, consolidate or replace the existing discussion rather than append redundant text. For IV and V, insert the comparison adjacent to the statement of contribution. These snippets have balanced braces and checked source labels/keys; they have not been integrated or compiled as full manuscripts.

## Source ledger

### Frozen manuscript sources

- Paper I: https://github.com/long-mathematics/exponential-integral-theorem/blob/d83904db95a9c68834c0949d5e52fe97c28a1613/papers/01-exponential-integral-theorem/exponential-integral-theorem.tex
- Paper II: https://github.com/long-mathematics/exponential-integral-theorem/blob/d83904db95a9c68834c0949d5e52fe97c28a1613/papers/02-compact-polynomial-line-kz/linear-kz-affine-line.tex
- Paper III: https://github.com/long-mathematics/exponential-integral-theorem/blob/d83904db95a9c68834c0949d5e52fe97c28a1613/papers/03-complete-polynomial-kz/polynomial-kz-affine-line.tex
- Paper IV: https://github.com/long-mathematics/exponential-integral-theorem/blob/d83904db95a9c68834c0949d5e52fe97c28a1613/papers/04-relative-exponential-nori-ayoub/relative-exponential-nori-ayoub.tex
- Paper V: https://github.com/long-mathematics/exponential-integral-theorem/blob/d83904db95a9c68834c0949d5e52fe97c28a1613/papers/05-polynomial-flags/polynomial-flag-exponential-periods.tex

### Primary external comparators

[B] F. Beukers, *A refined version of the Siegel–Shidlovskii theorem*, Annals of Mathematics 163 (2006), 369–379. Theorem 1.1 is the transcendence-degree statement recalled for V; Theorems 1.3 and 3.2 supply the refined lifting used by III. https://annals.math.princeton.edu/2006/163-1/p08

[AR] B. Adamczewski and T. Rivoal, *Exceptional values of E-functions at algebraic points*, Bulletin of the London Mathematical Society 50 (2018), 697–708. https://doi.org/10.1112/blms.12168

[BRS] A. Bostan, T. Rivoal and B. Salvy, *Minimization of differential equations and algebraic values of E-functions*, Mathematics of Computation 93 (2024), 1427–1472. https://arxiv.org/abs/2209.01827

[PM] F. Pakovich and M. Muzychuk, *Solution of the polynomial moment problem*. https://arxiv.org/abs/0710.4085

[D] E. Delaygue, *A Lindemann–Weierstrass theorem for E-functions*, version 2, Theorem 1.2. https://arxiv.org/html/2210.12046v2

[FR] S. Fischler and T. Rivoal, *Effective algebraic independence of values of E-functions*. https://arxiv.org/abs/1906.05589

[GP] M. Gallauer and S. Pepin Lehalleur, *Exponentiation of coefficient systems and exponential motives*, checked HTML version 1, especially Theorem 5.22. https://arxiv.org/html/2211.17247v1

[T] S. Tubach, *On the Nori and Hodge realisations of Voevodsky motives*, checked version 4. https://arxiv.org/html/2309.11999v4

[V] R. Virk, *Realizations of exponential sheaves and Fourier transform*, version 4, especially Theorems 7.5–7.6 and 9.6. https://arxiv.org/html/2605.14904v4

[A] J. Ayoub, *Une version relative de la conjecture des périodes de Kontsevich–Zagier*, Annals of Mathematics 181 (2015), 905–992. https://annals.math.princeton.edu/2015/181-3/p02

[S] C. Sabbah, *Hypergeometric periods for a tame polynomial*. https://arxiv.org/abs/math/9805077

[Si] M. F. Singer, *Introduction to the Galois theory of linear differential equations*, version 2; the current V cites Example 1.3.32 for the Bessel classification. https://arxiv.org/abs/0712.4124

[PV] M. van der Put and M. F. Singer, *Galois Theory of Linear Differential Equations*, Springer (2003). https://doi.org/10.1007/978-3-642-55750-7

The ledger identifies the sources and versions used for this comparison. It is not a statement that every theorem of each listed work was re-proved or that every possible earlier equivalent result was excluded.
