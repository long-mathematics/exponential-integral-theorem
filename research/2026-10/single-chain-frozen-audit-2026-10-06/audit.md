# Independent audit of the frozen single-chain candidate

Date: 6 October 2026.

## Frozen object and scope

The audit target is the last of the three uploaded revisions of `generic-single-chain-theorem.tex`: the 750-line, 42,187-byte revision containing the direct formal-diagonalization lemma, the diagonal local Picard–Vessiot subgroup/Kummer argument, and the intrinsic definition of exponents. It is not the older file that happened to occupy the automatically mounted basename.

Original attachment SHA-256:

`3e0f4f801cee6aec7dce897f44efb76ce08a8a10bc5eebcc6a9235a08314b150`

The original source and the previously strengthened exact example certificate are preserved unchanged in the local frozen archive. The GitHub branch is `audit/paper-v-single-chain-freeze-2026-10-06`, based on canonical commit `d5ae8f9081c7bc34d1622316bd8463482f244395`. No canonical paper is modified. The first GitHub serialization of the candidate differs from the attachment only by one additional indentation space before the displayed critical-value polynomial; its Git blob is `a7e998233ab4f096cb9bd5f40d641e07ca0dfddf`, compared with original blob `2ada1c0e48c01a925ad5f1795feff144753ba700`. This one-byte difference was identified by an exact hash check, not assumed from visual similarity.

This is a mathematical/source audit, not a novelty certification, external refereeing report, or claim to have read every page of every cited book.

## Verdict

The three requested geometric source checks pass. The latest direct formal-diagonalization proof, the construction of the required torus, and the Kummer component-group argument are sound. The intrinsic exponent argument is sound with the coefficient-module/contravariant-solution convention already used in Paper V; the new note should state that convention explicitly.

No false main theorem or unrepairable proof step was found. Several passages should be clarified before promotion: the local/global pair argument uses tameness as well as sphere transversality; stabilization preserves off-diagonal intersection numbers up to signs, not all intersection numbers; and complete bibliographic entries for the named external results should be added. The theorem remains under hypotheses (M), (Q), (F), and (S) or its continuation variant (S*); no genericity or general formal-completeness claim has been established.

A separate audit supplement supplies the geometric details and a simpler stable-lattice proof of precisely the obstruction needed for face disjointness. That replacement removes even the remaining use of the general formal normal form. It does not silently change the frozen candidate.

## 1. Broughton: source and applicability

Source: S. A. Broughton, *Milnor numbers and the topology of polynomial hypersurfaces*, Inventiones Mathematicae 92 (1988), 217–241. The uploaded file is the entire volume. Printed page p corresponds to PDF page p+7 (one-based).

The relevant scanned pages were inspected directly; the indexed text of this volume contains almost only image/page placeholders.

- Definition 3.1, printed p.225: tameness means that the gradient norm is bounded away from zero outside a compact neighborhood of the critical points.
- Theorem 1.2, printed p.219: for a tame polynomial on C^(n+1), a fibre at c has the homotopy type of a bouquet of mu−mu^c n-spheres, where mu is the sum of finite local Milnor numbers and mu^c the sum on that fibre.
- The proof on printed p.231 explicitly gives H_1(F_c;Z)=Z^(mu−mu^c) for n=1. In particular, a regular plane fibre has first Betti number mu.
- Printed pp.229–230 construct bounded horizontal vector fields, with a tangent-to-sphere modification when needed, and use their flows to establish the required fibrations. The statement away from critical values is unnumbered, but it is supported by the adjacent construction. It should not be described as merely an assertion without an argument.
- Proposition 3.4 is on printed p.228. It states that a convenient polynomial nondegenerate with respect to its Newton boundary is tame. The definition on p.227 is the Newton boundary **at infinity**. This gives an alternative applicable route, but it is unnecessary after the explicit gradient estimate.

For the candidate's phase, put R=max(|x|^(1/b),|y|^(1/a)), X=x/R^b, Y=y/R^a. The weighted leading terms give uniform estimates

q_x/R^(ab−b)=a alpha X^(a−1)+o(1),
q_y/R^(ab−a)=b beta Y^(b−1)+o(1).

On max(|X|,|Y|)=1, at least one leading component is bounded away from zero. Consequently the norm of the gradient grows at least like a positive multiple of R^min(ab−b,ab−a) for large R. It tends to infinity, stronger than Definition 3.1. The Jacobian-algebra normal form supplies the total finite Milnor number (a−1)(b−1). The source's hypotheses therefore match the application.

## 2. Gabrielov and connectedness

Source: A. M. Gabrielov, *Intersection matrices for certain singularities*, Funktsional. Anal. i Prilozhen. 7 (1973), no.3, 18–32, Russian original.

Corollary 4, printed p.27 / PDF page10, was checked against the page image, not inferred from garbled OCR. It concerns a morsification of a sum of powers and gives a distinguished basis indexed by 1<=m_i<=a_i−1. Its displayed intersection formula is nonzero (indeed +/-1) for distinct indices whose coordinate increments are all 0 or1. In two variables the horizontal and vertical neighboring pairs therefore connect the rectangular grid. Claude's account of this statement is correct.

The stronger convenient input is AGV II, Theorem3.3, printed p.75: connectedness for any distinguished basis of any isolated hypersurface singularity, also stated for a weakly distinguished basis. The supplied OCR includes its derivation from Theorem3.4, printed pp.76–77. Lazzeri, *A theorem on the monodromy of isolated singularities*, Theorem2, printed p.274 / PDF page7, gives the equivalent nonzero-cross-intersection assertion for every nontrivial partition of the basis. Ebeling's 2019 survey, Corollary18, printed p.23, states the same general result.

Thus the proof can use the basis obtained from its own morsification. Gabrielov's explicit grid is no longer logically necessary, although it remains a valid original reference and independent check.

One wording correction: stabilization changes **off-diagonal** intersection numbers by signs. Self-intersections can change from0 to+/-2 when the parity changes. Only off-diagonal nonvanishing is needed for connectedness. Ebeling, Theorem13, p.19, states the off-diagonal stabilization formula explicitly.

Do not confuse this with irreducibility of the single classical monodromy operator. AGV Theorem3.5 / Ebeling Corollary21 only discuss invariant spans of subsets of a distinguished basis. The candidate proves irreducibility of the full group using connectedness plus nondegeneracy and Picard–Lefschetz transvections; that argument is valid.

## 3. AGV: stability, basis, nondegeneracy, and transport

Source: V. I. Arnold, S. M. Gusein-Zade, A. N. Varchenko, *Singularities of Differentiable Maps*, Volume II, Monographs in Mathematics83, Birkhauser, 1988.

The user supplied a raw OCR excerpt, not page scans. Its clearly readable assertions were checked; garbled formulas were not silently reconstructed and treated as source text. Relevant statements were corroborated with the uploaded Ebeling survey and, where relevant, Lazzeri/Gabrielov page images.

The excerpt supports the following pinpoints:

- Section1.3, printed p.26: Picard–Lefschetz formula. Its transvection form in this dimension is also Ebeling Theorem2, p.7.
- Section2.1, printed pp.29–31, especially p.30: sufficiently small perturbations with the stated sphere transversality have regular local fibres diffeomorphic to the original Milnor fibre.
- Theorem2.1, printed p.31: a distinguished set of vanishing cycles is a basis. The OCR misreads the displayed heading as '1.1', but subsequent references in the excerpt and Ebeling's Theorem3 explicitly identify AGV Theorem2.1.
- Section3.6, printed p.100: for a function of two variables, the kernel of the intersection form has dimension r−1, where r is the number of branches. Although it occurs in a section discussing simple singularities, this sentence is explicitly general.
- Printed p.411, Example2: a sum of powers has nondegenerate intersection form when its exponents are pairwise coprime.

The 'easy to show' perturbation statement is adequate as a standard textbook input, but the candidate can give its short argument. Write epsilon=1/lambda. Then

f_epsilon=alpha X^a+beta Y^b+sum q_ij epsilon^(ab−bi−aj) X^iY^j

is a holomorphic deformation since every exponent of epsilon is a positive integer. Choose a fixed Milnor ball and a target disk with a transversality margin. Compactness and C^1 convergence preserve the boundary submersion. All critical points and values enter the smaller ball/disk explicitly by scaling. A fixed outer regular target value then gives a proper submersion, including at the boundary, over the parameter interval. Ehresmann's theorem identifies its fibres. At the chosen perturbation, local triviality transports this identification to every regular target level in the disk.

For local-to-global monodromy compatibility, sphere transversality alone is not enough to control a nonproper global map. Tameness, already proved, supplies bounded global horizontal lifts. Patch these near the compact sphere to lifts tangent to it. Their flows give compatible local/global pair trivializations. Broughton's own argument on pp.229–230 supplies exactly this mechanism.

The remaining comparison is correct: inclusion preserves intersection numbers; local nondegeneracy makes H_1(local)->H_1(global) injective; both dimensions equal mu; hence it is an isomorphism. The punctured disk contains all critical values and has the same fundamental group as their complement in the plane. Connectedness and transvections then give the asserted irreducibility.

## 4. Formal diagonalization, torus, and components

### Direct diagonalization

With w=1/z and A0=C diagonal with distinct eigenvalues, the proposed recursion is

−(k−1)H_(k−1)=[C,H_k]+sum_(j=1)^k A_j H_(k−j)−H_(k−1)Lambda.

At k=1, the diagonal equation sets Lambda=diag(A1), and the off-diagonal equation determines the off-diagonal part of H1. At k>=2, the diagonal terms involving diag(A1)=Lambda cancel. The resulting diagonal equation determines diag(H_(k−1)) by division by −(k−1); the off-diagonal equation then determines H_k off the diagonal by division by c_i−c_j. This is a valid triangular induction. It needs no convergence claim and no general formal-normal-form theorem. The sum written j>=2 should simply be bounded by k, or negative-index H's declared zero.

### Required torus

The revised diagonal local Picard–Vessiot construction is correct. Every character trivial on its diagonal group corresponds to a product u^n in C((w)). Its logarithmic derivative has zero constant term, forcing sum n_i c_i=0. Therefore the local diagonal group contains the torus with character lattice sum Z c_i. Only this inclusion is proved and needed: the full diagonal local group can have additional power-related constraints/components. It need not equal that torus.

The relation lattice for the c_i is saturated, so this torus is connected and lies in G^0. Hypothesis(Q) makes its off-diagonal weights distinct and nonzero. Reductivity gives opposite root spaces; brackets give complete blocks.

### Component group

The algebraic subextension fixed by G^0 is unramified at ordinary points of C^*, hence is a finite cyclic Kummer cover C(z^(1/d)). Its intersection with C((w)) is C(z): any nontrivial intermediate Kummer generator would have nonintegral w-order. The local diagonal subgroup therefore maps onto G/G^0. It preserves each coordinate block, so irreducibility of G rules out more than one block. The conclusion SL_mu subset G is valid, without using a formal-monodromy generator or Stokes computation.

## 5. Intrinsic exponents and a simpler replacement

The newest intrinsic definition detects a polynomial exponential q by a nonzero Laurent-series solution of h'=(E−q'−rho w)h after finite ramification. Given the standard commuting formal normal form, the lowest-order comparison identifies exactly its q-blocks, duality negates q, and endomorphism blocks give differences. For E(w) regular at w=0, the same order comparison bounds deg_z(q)<=1 and identifies the coefficient of z with an eigenvalue of E0. This remains valid when E0 has repeated eigenvalues. Lower-degree fractional exponential terms are not excluded or needed to be excluded.

The sentence 'solutions of a quotient are solutions of the original module' is correct for the **coefficient-module** convention used in Paper V: solutions are differential homomorphisms out of the module, and precomposition is injective. It would have the opposite variance for the usual horizontal-section convention. State the convention explicitly rather than leaving readers to infer it.

The sole general formal input is indeed supported by Singer's *Introduction to the Galois Theory of Linear Differential Equations*, arXiv:0712.4124, printed p.27: a ramified formal fundamental matrix phi(t) x^L exp Q(1/t), with L and Q commuting. Definition1.4.5 on p.29 describes the corresponding gauge normal form. Use the commuting ramified presentation on p.27; the subsequent optional unramified presentation need not retain commutation. After x=w=1/z the regular part changes sign, absorbed by renaming the arbitrary constant matrix L. Singer states the existence result there without proof and refers to van der Put–Singer, Chapter3.

However, the full normal-form theorem is unnecessary for the face argument. The accompanying `proof-clarifications.tex` proves an alternative:

1. A differential module with a C[[w]] lattice stable under d/dz induces a linear residue operator modulo w.
2. Submodules and quotients acquire stable lattices by intersection and image. Saturation over this discrete valuation ring preserves exactness modulo w, so residue characteristic polynomials behave multiplicatively. Semisimplification therefore has a stable lattice with the same residue characteristic polynomial.
3. The endomorphism lattice has residue eigenvalues equal to differences of the original residue eigenvalues.
4. A rank-one differential submodule with coefficient d+rho w forces d to occur in this residue spectrum, because changing its generator by f in C((w)) changes its coefficient by f'/f in w C[[w]].

The interior diagonalization already supplies rank-one adjoint lines with coefficients c_i−c_j+(lambda_i−lambda_j)w. The face module has a stable lattice with residue multiplication by p on C[s]/(p'). The Lie-algebra part of face disjointness supplies the embedding into the endomorphism module of one semisimplified face. The four elementary observations give the required critical-value difference obstruction immediately.

This is a targeted alternative proof, not a stronger theorem. It removes the remaining general formal-normal-form citation altogether. Ordinary Picard–Vessiot theory and the algebraic-group input remain, as they already do elsewhere in Paper V.

## 6. Remaining proof chain

The polynomial normal form, period injectivity, Fourier order-versus-leading-coefficient argument, Lie-algebra single-face reduction, saddle logarithm and monodromy argument, actual one-column criterion, and specialization were read again in the frozen revision. No defect was found in them with the stated conventions and geometric clarifications.

Bonnet's definitions1.3–1.4 and Theorem1.5 were checked in the original article, printed p.375. Finite critical locus and connected nonempty fibres give the primitive/quasi-fibered assumptions for the map to the affine line. The relative exactness invoked in period injectivity is therefore justified. The cited theorem has its proof in Section5.3, printed pp.389–390.

Beukers's Theorem1.1, printed p.370, gives equality of functional and numerical transcendence degrees for E-function vectors when xi T(xi) is nonzero, where T is a common system denominator. Both the boundary vector and combined vector have only the possible finite pole0. Applying the theorem separately to those vectors and subtracting transcendence degrees gives the relative numerical independence claimed. The stronger relation-lifting theorem is not required for this deduction.

The original elliptic triangle requires(S*), not(S); the saddle is outside it. This is correctly retained in the frozen note's remark, but the eventual main theorem should state the alternative prominently. No field of all line periods, several-chain result, or formal-completeness theorem follows from the present argument.

## 7. Wasow: honest bibliographic outcome

The accessible table of contents of Wasow's *Asymptotic Expansions for Ordinary Differential Equations* locates the relevant topic in Section11, 'Formal Simplification'. The available preview did not expose the needed theorem statement. No exact Wasow theorem number was verified in this audit, and none should be added from recollection. Theorem12.1 must not be substituted merely because later sources cite it for an asymptotic-existence result.

This is no longer a mathematical blocker. The candidate directly proves the simple-spectrum diagonalization, and the stable-lattice alternative removes the additional general formal-normal-form dependency from face disjointness.

## 8. Computations and build

The strengthened exact example certificate was executed again successfully. It checks the six Stokes identities, A=A0+A1/z, characteristic polynomial/resultant, squarefreeness of the critical-point polynomial, irreducibility modulo5, Frobenius types modulo7 and31, exactly two real critical points, whole-interval Hessian signs, strict triangle inequalities, and the edge degrees.

A new independent supplemental computation verifies tr(A0^k(A1+I))=0 for k=0,...,5 and simple spectrum of A0. The invertibility of the Vandermonde matrix in its six eigenvalues proves that all six diagonal entries of A1 in an eigenbasis of A0 are exactly −1. Thus all six formal powers lambda_i are exactly −1, not merely approximately so. Another rational 3x3 test verifies the recursion coefficients through order8. These finite computations supplement the general induction; they do not prove it.

The frozen source was compiled three times with pdflatex to an 11-page PDF. The final log has no undefined references, unresolved citations, or overfull boxes. The pages were visually inspected. The independent proof supplement also compiles. These are standalone candidate checks; no claim is made that the entire repository's make test / make pdf / make check suite was rerun locally. Canonical sources and managed canonical PDFs are unchanged.

## 9. Finite changes before promotion

- State the coefficient-module convention in the note.
- Expand parameter choice/Ehresmann stability and use tameness in the pair-triviality sentence, as in the supplement.
- Qualify stabilization by 'off-diagonal'.
- Retain the correct torus inclusion, not equality with the whole local diagonal group.
- Either retain Singer's precisely stated general normal form, or use the simpler stable-lattice replacement with its proof.
- Add complete bibliographic entries for Singer, Bonnet, Beukers, and the exact canonical Paper V version used for its criterion.
- Keep genericity of(Q) and general formal completeness outside the conclusions.

These changes do not alter the principal theorem's hypotheses or conclusions. The frozen record should remain unchanged; a corrected successor should be identified separately. The current audit supports preparing that successor and integrating it into a restructured Paper V after an integration check. It does not substitute repeated audit verdicts for a final readable proof.

## Final record

A supplementary scope qualification is in `scope-addendum.md`: failure of (Q) is not a necessary obstruction to a full special-linear group. The theorem remains unchanged.

The audit branch is saved at commit `2a465261c4c149db3d88181023f4b3d48d4ef53e`. Main remains at `d5ae8f9081c7bc34d1622316bd8463482f244395`. Draft-PR creation was blocked by the tool; no PR was created or merged.
