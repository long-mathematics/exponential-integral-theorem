# EIT V, a proposed VI, and the simplex program

Research audit and manuscript recommendation — 9 October 2026

## Scope and status

This note compares the current EIT V source with the recovered October 5–9 discussions, the October 8 FC(3) handoffs, and the October 9 all-dimensional applications note. The current Paper V source has blob `8dc24031d025452d7410a9eb42f2d6fe20cdf094`; its indexed repository snapshot is commit `22d98c4f27e606b5b25fa673c33f9c56c53cc86b` in `long-mathematics/exponential-integral-theorem`.

The new arguments below are deductions from the retained Paper V results where those results are invoked. This is not an independent re-refereeing of all the underlying Picard–Lefschetz geometry. The accompanying script checks finite exact algebra; it does not certify analytic or differential-Galois proofs. No repository changes have been made.

A correction to the recent conversation is essential: the scalar argument uses the **linear span of the actual boundary coordinates**, not their generated field. The proposed boundary-field obstruction is therefore not an obstruction to that argument. The later October 9 discussion had also already repaired the zero-extremal-value case and the misleading inference from ordinary-fibre punctures to reducibility after Fourier transform.

## Executive recommendation

Revise V into a two-level comparison paper:

1. A linear comparison theorem, and scalar transcendence/nonvanishing consequences, requiring irreducibility and actual-chain detection but not (Q) or (F).
2. The stronger algebraic-independence theorem, replacing (Q) by finite separated-root weights and retaining a suitable boundary-disjointness certificate.

Add the positive-domain extremum detector, a genuine nonempty Zariski-open phase statement, a rank-based boundary certificate, and a fully worked noncoprime rank-three example. Keep the existing elliptic and rank-six examples.

Develop VI as **Exponential Periods and Factorial Moments**, centered on explicit nonvanishing families on simplices in every dimension. Its main content should be the radial and block-radial limits, the odd-degree all-parameter construction, and the fixed-quartic characteristic-five construction. The general scalar mechanism belongs in V; VI should use it rather than duplicate it.

Keep the multicolumn/multiblock geometric comparison program and unrestricted simplex nonvanishing as distinct research projects. Neither should be smuggled into V or VI through a genericity claim or an unverified formal-completeness assertion.

---

## 1. The linear comparison theorem

Write \(k=\overline{\mathbb Q}\), \(F=\mathbb C(z)\), and let \(H_q\) denote the polynomial twisted de Rham module. Let \(\mathcal N\) be the finite-dimensional \(F\)-linear differential span of the actual reduced fixed-face moments, endpoint exponentials, and the constant function 1. Let \(\mathscr M\) be an ambient field of actual meromorphic functions, considered here only as a differential vector space.

Literal Stokes gives a well-defined differential map

\[
\Phi:H_q\otimes_{k(z)}F\longrightarrow\mathscr M/\mathcal N,
\qquad [\omega]\longmapsto I_D(\omega)\bmod\mathcal N.
\]

If the source is irreducible and the map is nonzero, its kernel is zero. This is all that is required for functional **linear** comparison. No extension of the coefficient field to \(F(\mathcal N)\) takes place.

For the current coprime class (W), Paper V proves irreducibility under (M), independently of (Q) and (F). Its saddle/continuation lemma proves nonzero actual detection under (S) or (S*), also independently of (Q) and (F). Therefore the functional linear comparison is already a deduction from the current manuscript.

### Specialization at every nonzero algebraic parameter

The combined vector of actual boundary coordinates and bulk moments consists of E-functions and satisfies a rational homogeneous first-order system with no finite pole except zero. Beukers, Theorem 3.2, lifts every algebraic linear relation among its values at \(\xi\ne0\) to a rational functional relation. This theorem does not require the supplied coordinates themselves to be linearly independent.

Define the **linear** boundary-value space

\[
\mathcal V_{\partial,\xi}
=\operatorname{span}_k\{1,\text{fixed-face values and endpoint exponentials at }\xi\}.
\]

For the standard basis \(B=\{x^iy^j:0\le i\le a-2,\;0\le j\le b-2\}\), the conclusion is

\[
\sum_{m\in B}\lambda_m I_D(m\,dx\wedge dy)(\xi)
\in\mathcal V_{\partial,\xi},\quad \lambda_m\in k
\quad\Longrightarrow\quad \lambda_m=0\text{ for every }m.
\]

Indeed, a lifted relation with a nonzero bulk coefficient would contradict injectivity of \(\Phi\). The polynomial relation-row formulation preserves the prescribed coefficients at \(\xi\), so denominator clearing does not discard the relation being tested.

### Polynomial amplitudes

Use the unique Laurent Stokes reduction

\[
r=\sum_{m\in B}a_{r,m}(z)m+L_xP_r+L_yQ_r.
\]

All its parameter denominators are powers of \(z\). For every nonzero algebraic \(\xi\),

\[
I_D(r\,dx\wedge dy)(\xi)\in\mathcal V_{\partial,\xi}
\iff a_{r,m}(\xi)=0\quad\text{for all }m
\iff r\,dx\wedge dy\in(d+\xi\,dq\wedge)\Omega^1_{k[x,y]/k}.
\]

A nonzero specialized remainder implies transcendence over \(k\), hence nonvanishing. In particular every nonzero amplitude in \(\operatorname{span}_k B\) has a transcendental value at every nonzero algebraic parameter.

Do not strengthen this conclusion to transcendence over the generated boundary **field**. The linear theorem says neither that nor algebraic independence. Also, vanishing of the interior remainder only puts the integral in the boundary span: the resulting boundary term may still be nonzero.

---

## 2. The extremum detector, including extremal value zero

For this detector use an ordinary positively oriented compact polynomial domain, or another explicitly positive area chain. Signed and complex chains require a separate cancellation hypothesis.

Suppose

\[
c=\min_Dq<d=\min_{|\partial D|}q,
\]

where the boundary is the specified face support. The maximum version follows by replacing \(q\) by \(-q\).

First let \(\mathcal N_b\) be the span of genuine boundary moments and endpoint exponentials, **without artificially adjoining 1**. For sufficiently large real \(s\), any element of this span satisfies a bound

\[
|g(-s)|\le C s^N e^{-ds}.
\]

The rational coefficients contribute at most polynomial factors; the phase on each fixed face is at least \(d\).

Choose \(0<\varepsilon<d-c\). A positive-area neighborhood of the minimum gives

\[
I_D(1)(-s)\ge A_\varepsilon e^{-(c+\varepsilon)s},\qquad A_\varepsilon>0.
\]

Thus \(I_D(1)\notin\mathcal N_b\). If \(H_q\) is irreducible, the map into \(\mathscr M/\mathcal N_b\) is injective.

Now restore 1. The differential module

\[
(\mathcal N_b+F)/\mathcal N_b
\]

has rank at most one. Its intersection with the image of the irreducible module \(H_q\), of rank \(\mu\ge2\), must be zero. Consequently the map into \(\mathscr M/(\mathcal N_b+F)\) is still injective.

This proves the needed detection even when \(c=0\). A logarithmic-density argument at a local extremum is unnecessary.

The same detector can be used in the full algebraic-independence theorem: its only task there is the actual linear-span nonmembership condition. Therefore (E) belongs among the alternatives to (S)/(S*) in both theorem levels, with positivity and fixed-face scope stated explicitly.

---

## 3. Replacing (Q) by a finite condition

Use a new label (R), avoiding conflict with the chain \(D\):

\[
\tag{R}
c_i-c_j=c_k-c_\ell,
\quad i\ne j,\;k\ne\ell
\quad\Longrightarrow\quad(i,j)=(k,\ell).
\]

Thus all ordered nonzero critical-value differences are distinct. The existing rational independence condition (Q) implies (R), but is stronger.

### Why the existing group proof still works

The formal exponential torus acts with weights \(c_i\), and on off-diagonal matrix units with weights \(c_i-c_j\). The current Lie-algebra proof invokes (Q) to ensure these off-diagonal weights are distinct. Condition (R) gives exactly that property. The torus construction, reductivity argument, and finite-component/Kummer argument do not require rational independence. The polygonal difference-count proof also requires only distinct ordered differences.

Therefore the full independence theorem can replace (Q) by (R). Its scope remains one actual chain and its specified boundary field.

### An exact example separating the hypotheses

Let

\[
p(x)=x^5-\frac54x^4-\frac{35}{3}x^3+\frac52x^2+30x,
\qquad q(x,y)=p(x)+y^2.
\]

Then

\[
p'(x)=5(x+2)(x+1)(x-1)(x-3).
\]

The four critical values are

\[
-\frac{26}{3},\quad -\frac{217}{12},\quad\frac{247}{12},\quad-\frac{243}{4}.
\]

Their twelve ordered differences are distinct, as checked exactly. They are rational, so the three differences from any base critical value cannot be rationally independent. This is a real algebraic (W) phase with (M),(R) but not (Q).

### A nonempty Zariski-open locus in the full weighted family

Fix coprime \(a,b\ge2\) and nonzero leading coefficients \(\alpha,\beta\), and vary **all** lower-weight coefficients in

\[
q=\alpha x^a+\beta y^b+q_<.
\]

The Morse/distinct-value locus is nonempty: separated univariate Morse polynomials and a generic relative scaling give one example. Over that locus pass to the finite étale cover labeling the critical points. For a coefficient variation \(h\),

\[
\delta c_i=h(P_i),
\]

because \(dq(P_i)=0\).

If \(a,b\ge3\), every ordinary polynomial of degree at most two is an allowed variation. Were a forbidden collision \(c_i+c_\ell-c_j-c_k\) identically zero, then

\[
h(P_i)+h(P_\ell)=h(P_j)+h(P_k)
\]

would hold for every quadratic \(h\). The linear and quadratic moments determine an unordered pair of points: equality of sums and second-moment matrices implies equality of the outer products of the difference vectors, hence the difference vectors agree up to sign. The two unordered pairs would therefore coincide. Under the exclusions in (R), this is only the trivial identical ordered pair, a contradiction. In fact each forbidden collision has nonzero differential at its zero points.

If \(b=2\), then \(a\) is odd. Write

\[
q=\beta y^2+P(x)y+Q(x).
\]

Completing the square leaves a degree-\(a\) polynomial in \(x\). On the Morse locus, the \(a-1\) critical \(x\)-coordinates are distinct. The allowed variations \(1,x,\ldots,x^{a-2}\) have an invertible Vandermonde evaluation matrix. Thus no forbidden critical-value collision is an identity. The case \(a=2\) is symmetric.

There are finitely many forbidden collisions. Their complement descends from the label cover to a nonempty Zariski-open subset of the full coefficient family. This proves more than openness alone.

This conclusion does **not** apply to every restricted subfamily. For example, a separable subfamily with at least two critical points in each variable has additive rectangles among its critical values. Nor is the entire real-chain theorem Zariski open: the actual saddle and extremum conditions are real-geometric conditions.

---

## 4. Boundary disjointness: intrinsic statement and easy certificates

The intrinsic condition is

\[
\operatorname{End}^0(H_q)\notin\mathcal T_\partial.
\]

The existing spectral assumption (F) is a useful sufficient certificate. It should remain available rather than be discarded, but should not be confused with an intrinsic necessity.

There is a second easy certificate already implicit in the existing proof. If the homogeneous group contains \(\mathrm{SL}_\mu\) and the adjoint module occurred in the boundary category, the proof produces an embedding

\[
\operatorname{End}^0(H_q)
\hookrightarrow\operatorname{End}(H_{p_e}^{\mathrm{ss}})
\]

for at least one **single face** \(e\). Therefore

\[
\deg p_e-1<\mu\quad\text{for every nonconstant face of degree at least two}
\]

excludes such an embedding, since \(\mu^2-1>(\deg p_e-1)^2\).

The single-face reduction is essential. A mere comparison with the dimension of a generating boundary vector would not control its whole tensor category.

For straight faces and \(\min(a,b)\ge3\), this rank inequality is automatic. It also provides a convenient test for low-degree polynomially parametrized faces, including repeated face critical values.

---

## 5. A full noncoprime rank-three example

The phase

\[
q=x^4+y^2+x
\]

has a rank-three twisted module with basis \(1,x,x^2\). The literal Stokes reduction gives

\[
U'=A(z)U+b,
\qquad
A(z)=
\begin{pmatrix}
-3/(4z)&3/4&0\\
0&-1/z&3/4\\
-3/16&0&-5/(4z)
\end{pmatrix}.
\]

The script checks the polynomial certificates for each row. The leading eigenvalues satisfy

\[
c^3+\frac{27}{256}=0,
\]

and each diagonal formal exponent at infinity is \(-1\).

### Direct irreducibility

If the solution system had a rational rank-one subsystem, choose a primitive polynomial vector \(v(z)\) spanning it. Because \(v\) has no common zero among its entries and \(A\) has no finite pole except a simple pole at zero, its scalar connection has the form \(c+\lambda/z\). A corresponding solution is

\[
e^{cz}z^\lambda v(z).
\]

At zero, \(v(0)\ne0\), so \(\lambda\) must be one of \(-3/4,-1,-5/4\). If \(d=\deg v\), the formal exponent at infinity gives \(\lambda+d=-1\). The only possibility is \(\lambda=-1,d=0\). Such a constant vector would lie in the middle eigenspace of the residue, but that line is not invariant under the leading matrix.

For the dual system, the corresponding exponents are \(3/4,1,5/4\) at zero and \(1\) at infinity. The same argument rules out a rank-one subsystem of the dual. A proper submodule of a rank-three differential module has rank one or gives a rank-one quotient. Both possibilities are excluded, so the module is irreducible.

Its three leading eigenvalues have six distinct ordered differences. The same exponential-torus and finite-component argument therefore gives \(\mathrm{SL}_3\). In fact its determinant solution is \(z^{-3}\), so the homogeneous group is exactly \(\mathrm{SL}_3\).

### An explicit triangle with boundary separation

Take

\[
T=\operatorname{conv}\{(-1,-1),(0,-1/2),(-1/2,1)\}.
\]

The unique global real minimum is at \((-4^{-1/3},0)\), strictly inside \(T\), so the extremum detector applies.

Its edge lines are

\[
y=\tfrac12x-\tfrac12,\qquad y=-3x-\tfrac12,\qquad y=4x+3.
\]

For a quartic \(x^4+A x^2+B x+C\), if \(u_1,u_2,u_3\) are its critical values counted with multiplicity, the exact identity is

\[
\sum_{i\ne j}(u_i-u_j)^2=\frac{A(A^3-27B^2)}4.
\]

For the three edges these sums are respectively

\[
-\frac{431}{1024},\qquad\frac{2673}{4},\qquad-51116.
\]

For the interior critical values the corresponding sum is zero. Each edge has at most six ordered critical differences. Containing the six distinct interior differences would force equality of those sets and equality of their square sums, which is impossible. Thus (F) holds for every edge.

The existing actual one-column criterion, the extremum detector, and nonsingular E-function specialization now give algebraic independence of the three moments with amplitudes \(1,x,x^2\) over the field of the three fixed faces, functionally and at every nonzero algebraic parameter. The polynomial-amplitude exactness criterion follows from the same reduction.

This is a concrete extension beyond coprime weights, not a theorem for all noncoprime phases. It also shows why ordinary-fibre punctures alone do not decide irreducibility of the localized Fourier-transformed module.

---

## 6. Recommended content of VI

### 6.1 The radial limit

For \(S=x_1+\cdots+x_n\), let

\[
f=S^D+f_{D-1}+\cdots+f_0.
\]

With the factorial functional \(\mathcal L_n(x^\alpha)=\prod_i\alpha_i!\), the recovered note proves

\[
\frac{\mathcal L_n(f^m)}{\Gamma(Dm+n)}
\longrightarrow
\int_{\Delta_{n-1}}\exp(f_{D-1}(t)/D)\,dt.
\]

The simplex measure has volume \(1/(n-1)!\). Arbitrary complex coefficients are allowed in the lower layers. The proof is an exact multinomial expansion followed by dominated summation, not a positivity argument for the polynomial \(f\).

A nonzero limit gives eventual nonvanishing, which is stronger than the FC assertion.

### 6.2 All algebraic parameters, degree increasing with dimension

Choose an odd integer

\[
a\ge\max(3,n-1),\qquad D\ge a+1,
\]

and set

\[
q_a(X,Y)=X^a-aX+Y^2,
\qquad T=\{0\le X\le2,\ |Y|\le1-X/2\}.
\]

The unique minimum on \(T\) is at \((1,0)\), strictly below all boundary values. The phase satisfies (W),(M). The amplitude \(X^{n-3}\) belongs to the standard remainder basis, so the scalar theorem gives

\[
\int_T X^{n-3}e^{\xi q_a}\,dX\,dY\ne0
\quad\text{for every }\xi\in\overline{\mathbb Q}^{\times}.
\]

For \(\sigma=x_3+\cdots+x_n\), the resulting family is

\[
f=S^D+D\xi\left(
2^a\sigma^aS^{D-1-a}
-2a\sigma S^{D-2}
+(x_2-x_1)^2S^{D-3}
\right)+R_{\le D-2}.
\]

The exact angular normalization is

\[
\int_{\Delta_{n-1}}e^{\xi q_a(2\sum_{j\ge3}t_j,t_2-t_1)}dt
=\frac{1}{2^{n-1}(n-3)!}
\int_T X^{n-3}e^{\xi q_a}\,dX\,dY.
\]

Thus every member has eventually nonzero factorial moments for every nonzero algebraic \(\xi\), with arbitrary complex coefficients in \(R\). For \(a\ge5\), the critical values have nontrivial opposite pairs and (R) fails. This family genuinely uses the linear/scalar theorem rather than merely repackaging the full independence theorem.

### 6.3 Fixed degree four in every dimension

For the original elliptic phase and triangle, put

\[
\ell=(1-2X-2Y)/4,\qquad
N_h(\ell^k)=a_k(h)+b_k(h)X.
\]

The characteristic-five proof in the recovered note is sound as an all-exponent argument. Although the twisted quotient is only an additive quotient, multiplication by \(\ell^5\) descends modulo five. Its matrix is

\[
\begin{pmatrix}h-1&2h^2+2\\2&-h-1\end{pmatrix},
\qquad\det=2\pmod5.
\]

The five initial residue-exponent vectors are nowhere simultaneously zero. Hence all exponents follow by invertibility, not by extrapolation from computations.

For every algebraic \(\xi\) with \(v(\xi)\le0\) at some place above five, the specialized remainder is nonzero for every \(k\). Define

\[
H_n=S(x_1+2x_2-S)^2-(x_1-S/2)^3+3S^2(x_1-S/2).
\]

Then

\[
f=S^D+D\xi S^{D-4}H_n+R_{\le D-2},\qquad D\ge4,
\]

has eventually nonzero factorial moments in every dimension \(n\ge3\). The same \(\xi=101i\) works in every dimension. The integral normalization is \(J_{n-3}(\xi)/(2(n-3)!)\).

The supplied verification script independently derives the mod-five matrix and initial vectors. It also reproduces all 101 coprimality tests for \(0\le k\le100\), comparing the recurrence against direct normal forms through \(k=12\). Consequently the recorded exception-free algebraic-parameter range \(3\le n\le103\) is reproduced for this structured family.

Uniform coprimality for every exponent is still unproved. A common zero of the remainder coordinates would only defeat this certificate; it would not establish a zero integral.

### 6.4 Nonflat block-radial families

For blocks of variables with sums \(S_j\), sizes \(n_j\), and exponents \(d_j\ge1\), put

\[
F_0=\prod_jS_j^{d_j},\quad D=\sum_jd_j,\quad
f=F_0+G_{D-1}+R_{\le D-2}.
\]

The recovered block limit is

\[
\frac{\mathcal L_n(f^m)}{\prod_j\Gamma(d_jm+n_j)}
\longrightarrow
\int_{\prod_j\Delta_{n_j-1}}
\exp\left(
\frac{G_{D-1}(d_1t^{(1)},\ldots,d_rt^{(r)})}
{\prod_jd_j^{d_j}}
\right)\prod_jdt^{(j)}.
\]

Its proof uses gamma concentration near the positive block saddle and unnormalized exponential bounds outside it. The latter avoids unsafe division by the leading form near coordinate boundaries.

For a block-separable leading angular correction the limit factors into already nonzero simplex periods. Arbitrary lower-degree cross-block couplings are allowed. No theorem on simultaneous independence of several Paper V phases is required. Arbitrary coupled angular corrections of degree \(D-1\) are not covered.

### 6.5 State the complex-parameter conclusions accurately

For admissible algebraic scale parameters, the actual limit is nonzero and moments are eventually nonzero. A Nullstellensatz argument applied to the polynomial moment equations extends the **FC conclusion** to the corresponding complex-parameter family outside the algebraic exceptional set. Power closure then gives infinitely many nonzero moments. It does not show that the radial limit is nonzero at every transcendental parameter.

This distinction should be explicit in the main statements, not left to a concluding remark.

---

## 7. How to organize the remaining simplex program

### 7.1 Three distinct meanings of a simplex extension

1. A planar phase pulled back to a higher-dimensional simplex, with the inactive coordinates integrated out. This gives polynomial weights and is already addressed by VI's controlled families.
2. A theorem for every phase of a specified degree on a triangle. The old FC(3) handoffs record quadratic and cubic claims, including a later cubic relation-row manuscript. These are not the same as the explicit elliptic example.
3. A genuinely unrestricted theorem

\[
\int_{\Delta_d}e^{Q(t)}dt\ne0\qquad(Q\in\overline{\mathbb Q}[t]).
\]

The third statement concerns complex algebraic phases in arbitrary dimension. It does not follow from slicing, genericity, or the scalar theorem for the controlled weighted modules.

The historical handoffs explicitly demand an adversarial audit of the stronger cubic triangle manuscript's formal lattices and relation-row exclusion. The original proof file was not recovered in this examination. Its recorded claim should therefore not be promoted to a settled input. The homogeneous-ternary-cubic FC result is a different theorem and cannot replace that audit.

### 7.2 What already follows for a fixed phase

A fixed algebraic polynomial phase on a rational simplex produces an E-function

\[
F_Q(z)=\int_{\Delta_d}e^{zQ(t)}dt,
\qquad F_Q(0)=1/d!\ne0.
\]

The polynomial parametrization of the simplex gives the arithmetic coefficient bounds, and the finite holonomic integration system gives differential finiteness. If the E-function is polynomial, its zeros are finite. If it is transcendental, Adamczewski–Rivoal's algorithm gives the finite list of its algebraic exceptional values, and hence of algebraic zeros. This is an effective **fixed-phase** statement. It does not prove that the list is empty or that the specified value at 1 is nonzero.

A useful partial family is conjugate-real phases on the rational standard simplex. Beukers' algebraic-zero argument propagates a zero at 1 to the coefficientwise conjugate E-functions. If one coefficient-field embedding makes the entire phase real, positivity contradicts that zero. This must be justified through E-functions; arbitrary field automorphisms cannot simply be moved through analytic integrals.

### 7.3 A rigorous warning against positive-weight induction

Let

\[
g(t)=t^2(1-t)^2,\qquad p(t)=g''(t)+25g(t).
\]

Then

\[
p(t)=25\left((t-\tfrac12)^2-\tfrac1{100}\right)^2+\frac{14}{25}>0,
\]

but

\[
\int_0^1p(t)e^{5it}dt=0.
\]

An exact primitive is \((g'-5ig)e^{5it}\), which vanishes at both endpoints. The script checks these identities. Thus positivity of an algebraic polynomial amplitude does not prevent oscillatory cancellation at an algebraic scale. This is not a counterexample to the unweighted standard-simplex conjecture; it rules out a proposed overly broad intermediate theorem.

### 7.4 A weaker target can suffice for FC

The first radial limit is only the leading term of an asymptotic expansion. Its vanishing is not a counterexample to FC. A finite or controlled hierarchy of higher asymptotic coefficient integrals may suffice to rule out simultaneous vanishing. This is worth developing in parallel with first-period nonvanishing.

Paper I supplies the one-dimensional constant-amplitude theorem; Papers II–III control the fixed compact-line boundary relations; Paper IV supplies functional relative fixed-part machinery with its stated constant-field qualifications. None of these automatically supplies numerical completeness or actual scalar visibility for arbitrary simplex phases.

---

## 8. The original multicolumn VI proposal

The earlier proposal, **Polynomial Flags II: Multicolumn and Multiblock Exponential Periods**, is mathematically distinct from a scalar/nonvanishing applications paper. The archived manuscript already contains a substantial abstract affine-orbit calculation: translation-active columns, reductive splitting, submaximal-column orbits, full-rank determinant coordinates, joint determinant-character lattices, and local flat descent.

What is not automatic is the actual geometric/formal realization for a collection of chains: the correct linear relations, the compatible determinant lines and their normalizations, isotypic couplings, and the unit conditions required at numerical specialization. The repository audit expressly warns against assigning geometric meaning to an abstract invariant without proving that realization.

Keep this as a separately named candidate workstream until a nontrivial actual multichain theorem and a fully checked example are in hand. Do not assign it a publication number simply to accommodate an older outline, and do not confuse the product of individually nonzero scalar periods in VI with multicolumn algebraic independence.

## 9. Integration sequence

1. Freeze and preserve the current source/PDF and append a dated decision/proof ledger.
2. Add the linear criterion and its all-nonzero-algebraic specialization; state boundary span and boundary field separately.
3. Add the positive-domain extremum proof, including the rank-one constant restoration.
4. Replace (Q) by (R), prove the nonempty Zariski-open phase statement for the full coefficient family, and retain (Q) as a sufficient condition.
5. Add the intrinsic boundary criterion and its spectral/rank certificates.
6. Integrate the rank-three noncoprime application with literal certificates, irreducibility proof, and exact boundary-spectrum test. Preserve the original elliptic and rank-six examples.
7. Reconcile abstract, theorem summaries, examples, README, labels, and computational tests. Build and review the final V independently of any VI work.
8. Prepare VI from the controlled simplex and factorial-moment material, distinguishing all-exponent proofs, finite scans, eventual nonvanishing, and FC-only specializations.
9. Maintain the unrestricted simplex and actual multicolumn projects as explicitly separate notes/issues, with their missing theorem statements written precisely.

## Sources examined

- EIT V current source, especially labels `thm:boundary-system`, `lem:normal`, `prop:geometry`, `prop:irred`, `prop:SL`, `prop:faces`, `lem:saddle`, `thm:criterion`, and `thm:main`.
- Repository record `notes/provenance/paper-v-audit-followup-2026-10-05.md` and the October 6 archival/integration descriptions.
- Recovered October 9 discussions, particularly the later scalar/extremum correction and noncoprime example.
- `fcn_paper_v_all_dimensions.md`, 9 October 2026, 613 lines.
- `fc3_context_1.md` and `fc3_context_2.md`, October 8 handoffs; their low-degree triangle claims remain subject to their explicit audit warnings.
- F. Beukers, *A refined version of the Siegel–Shidlovskii theorem*, Annals of Mathematics 163 (2006), 369–379, especially Theorem 3.2 and Proposition 4.1.
- B. Adamczewski and T. Rivoal, *Exceptional values of E-functions at algebraic points*, Bulletin of the London Mathematical Society 50 (2018), 697–708, especially Theorem 2.

## Reproducing the finite algebra

```sh
python verify_extensions.py --max-k 100 --output exact_checks.json
```

The report records the strict (R)-versus-(Q) example, rank-three Stokes and spectral identities, the three boundary-spectrum tests, the elliptic characteristic-five normal forms, all 101 finite coprimality checks, the determinant of the recorded rank-six matrix, the positive-amplitude counterexample, and the two simplex Jacobians. The rank-six matrix's full normal-form construction is not rechecked by this script; only its determinant is.
