# Research impact review: EIT, zeta values, and Rohrlich–Lang

**Assessment date: December 7, 2026 (America/New_York).**

## Executive assessment

The recent results substantially improve the tools available to these programs. Their strongest immediate contributions come from sharp E-function measures, determinant arithmetic and nonvanishing, quantitative arithmetic holonomy, and explicit CM-period presentations. The announced abc/Vojta/effective-Roth package may make arithmetic subproblems effective, but a reduction from the target periods to those subproblems is still required.

This report compares the released statements with the current research files. It does not substitute for an independent full proof audit of the cited preprints or our manuscripts. In particular, the retrieved announcement archive contains 41 Lean files and all 41 finish with a theorem whose proof is replaced by **sorry**. Deductions using that package are conditional on proofs of those statements and verification of their intended meaning. The [resolution announcement](https://www.math.ias.edu/~bhatt/resolutions/) likewise reports compilation, while expressly withholding a mathematical endorsement of the generated expositions.

The analysis yields three immediate mathematical outputs:

1. **Selected EIT moments have sharp quantitative corollaries.** Applied to the twelve independent rational E-values in the current two-polygon example, CFR gives affine exponent \(12+\varepsilon\), and degree-\(d\) polynomial exponent \(\binom{12+d}{d}-1+\varepsilon\). This uses the current EIT comparison theorem and the stated rational-coefficient hypotheses. Our effective-measures draft proposes algorithms for the constants given certified strict E-data.
2. **A subsidiary gamma–zeta obstruction can be removed.** The cumulant-normalized functions \(1,\mathcal Z_3,\mathcal Z_5\) are linearly independent over \(\mathbb C(z)\). Beukers lifting and an effective basis construction give independence at all algebraic arguments outside an effectively computable finite set. Thus the limiting-zeta route does not need a new generic independence theorem for this normalized tuple.
3. **The remaining gamma–zeta objective has an exact rate threshold.** A bound \(c_{\rm norm}(T,\varepsilon)\ge C T^{-b}e^{-aT}\), with \(0\le a<1\), would transfer the finite E-value measure to \(1,\zeta(3),\zeta(5)\). Pointwise effectivity does not establish this rate.

### Impact map

| Input | Most direct use | Additional theorem still needed |
|---|---|---|
| Adamczewski–Faverjon and Chudnovsky–Fischler–Rivoal | Quantitative measures for our established EIT periods | Uniform parameter estimates for limits |
| Recent zeta and Catalan determinant constructions | Primitive determinant arithmetic, local rank savings, nonzero-minor selection | All estimates on the same actual determinant/source |
| Quantitative Calegari–Dimitrov–Tang holonomy | Irrationality measures for the individual \(p\)-adic values | Control uniform in rational-approximant height |
| Gao–Ullmo quadratic CM presentations | Short geometric relations after adjoining companion periods | Completeness of numerical relations |
| Rational de Rham–Betti comparison for abelian CM products | Orbitwise CM-period relations and higher-conductor organization | Single-relation propagation or algebraic-coefficient comparison |
| Complete function-field Gamma theories | A worked model of presentation plus arithmetic specialization | A characteristic-zero specialization theorem |
| Effective Roth/Ridout/subspace, if proved as announced | Effective exclusions of algebraic approximation and algebraic subspace exceptions | An applicable approximation construction |
| Vojta/Zilber–Pink, if proved as announced | Height and exceptional-set control after an arithmetic-geometric reduction | Exact target-preserving realization and treatment of exceptional loci |
| All-field ERH, if proved as announced | Explicit prime-search and prime-sum cutoffs | Leading arithmetic margin and nonvanishing |
| Positive/mixed-characteristic resolution, if established | Better models, boundary divisors, and bad-prime bookkeeping | Period injectivity, actual-chain detection, and local integral control |

## The announcement package: exact scope relevant here

The supplied archive was read directly. Its primary release is [Alpöge's statement archive](https://alpo.ge/statements_only.tar.gz). The [announcement summary](https://www.alphaxiv.org/abs/2612.abc-vojta-announced-results) correctly describes the files as statements without released proofs.

- **EffectiveRoth.lean** concerns a real root \(\alpha\) of an irreducible integer polynomial of degree at least two. Above an explicit threshold depending on the degree, the polynomial's coefficient size, and an exponent parameter, it excludes rational approximations of exponent \(2+\varepsilon\). It does not assert a lower bound for an arbitrary transcendental E-value.
- **EffectiveRidout.lean** also has a real algebraic target. The inequality includes products of finite-place norms of the numerator and denominator. This gives the familiar stronger restriction for denominators supported on a fixed set of primes. It is not itself a theorem about approximation to an arbitrary element of \(\mathbb Q_p\).
- **EffectiveSubspace.lean** uses algebraic linear forms over a number field and both infinite and finite places. A \(p\)-adic-target Roth corollary should be derived from this statement with the field-degree normalization checked. The zeta assessment below describes the necessary Galois-closure construction.
- **VojtaConjecture.lean** describes inequalities for algebraic points on smooth proper varieties, with canonical/normal-crossings/big divisors, discriminant terms, and explicit exceptional sets. A period relation must first produce such points and an appropriate height contradiction. A transcendental period coordinate is not automatically an algebraic point in this theorem.
- **ZilberPinkConjecture.lean** asserts finiteness and effective bounds in pure and mixed Shimura settings. None of the inspected statements supplies a general period-comparison injectivity theorem or the Hyperbolic Analytic Subspace Conjecture discussed below.
- **SkolemProblem.lean** concerns fixed-order, constant-coefficient integer recurrences. Apéry, factorial-moment, and general holonomic sequences normally satisfy recurrences with polynomial coefficients. Membership in the latter class does not make the announced Skolem theorem applicable.
- **ExtendedRiemannHypothesis.lean** concerns zeros of completed Dedekind zeta functions for all number fields. Zero locations do not themselves classify arithmetic values of \(\zeta(s)\) or \(\zeta_p(s)\).

There is also a quantifier issue in attempted uses of abc or Vojta. If the construction changes the field, the set of bad primes, the ambient variety, or its height as the approximation index grows, all the resulting constants must be tracked. Applying a theorem separately for every index is not a uniform estimate.

## Additional direct EIT corollary: logarithms of normalized periods

This deduction uses Fischler–Rivoal's 2026 theorem on logarithms of E-functions, rather than the announced arithmetic conjectures.

Let \(q\in\overline{\mathbb Q}[x]\cap\mathbb R[x]\) be nonconstant and let \(A<B\) be real algebraic numbers. Set

\[
F(z)=\frac{1}{B-A}\int_A^B e^{zq(x)}\,dx.
\]

This is an E-function and \(F(0)=1\). With normalized Lebesgue measure on \([A,B]\),

\[
F''(0)-F'(0)^2
=\int q(x)^2\,d\mu-\left(\int q(x)\,d\mu\right)^2
=\operatorname{Var}_{\mu}(q)>0.
\]

Every function \(e^{\beta z}\) has the displayed difference equal to zero. Hence \(F\) is not a pure exponential. Fischler–Rivoal's Corollary 1 applies: for any fixed determination of the logarithm, \(\log F(\alpha)\) is transcendental for every algebraic \(\alpha\) outside an effectively computable finite exceptional set (including any zeros where the logarithm is undefined). On the real axis, \(F(\alpha)>0\), so the real logarithm is available.

This gives a useful enlargement of the arithmetic conclusions for compact EIT periods. It does not assert that the exception set is empty. The proof works for positive algebraic-domain polynomial-phase averages whenever the E-function condition and positive variance are available; it should not be extended by the same positivity argument to arbitrary signed or complex chains.

**Primary source:** Fischler–Rivoal, *Transcendence of values of logarithms of E-functions*, Math. Ann. 394 (2026), article 12, [author PDF](https://www.imo.universite-paris-saclay.fr/~stephane.fischler/logE.pdf), Corollary 1. The E-function construction is part of the [current EIT program](https://github.com/long-mathematics/exponential-integral-theorem).

## Recommended sequence of research

1. **Record the normalized-cumulant independence lemma and the exact transfer-rate target.** The proof is short and removes a documented subsidiary obstacle. It should not be described as a proof of independence of the limiting zeta values.
2. **Apply the selected-value measures to the current twelve-moment EIT example.** Track rational versus algebraic coefficients, supply strict E-data, and keep selected dimension distinct from the differential-system rank.
3. **Prove a height-uniform version of the individual \(p\)-adic holonomy argument.** The immediate goal is explicit irrationality measures for validated individual values. Carry the primes dividing the denominator of a varying rational approximant through every lattice and analytic estimate.
4. **Improve actual determinant lattices using local ranks and elementary-divisor profiles.** Recent Hankel and mixed-determinant work is especially relevant here. Coefficientwise clearing can erase the exact savings that make a proof possible.
5. **For denominator five, target the quadratic period relation problem.** The next numerical goal is the independence of \(\pi,A^2,AB,B^2\), with the exact arithmetic lifting or tangent-space hypothesis stated. The all-degree target \(\operatorname{trdeg}_{\overline{\mathbb Q}}\overline{\mathbb Q}(\pi,A,B)=3\) remains substantially harder.
6. **Use the new global conjecture package only after an explicit reduction exists.** A valid reduction must preserve the target value, supply a fixed arithmetic setting or uniform complexity accounting, identify exceptional loci, and prove nonvanishing.

The following technical assessments contain the precise formulas, arguments, source links, and limits behind these recommendations.

## Part I. EIT and the gamma–zeta transfer

### 1. Most important conclusions

1. The strongest direct recent input for EIT is the E-function work of Adamczewski–Faverjon and Chudnovsky–Fischler–Rivoal, together with our effective-measures development. Effective Roth, abc, and Vojta do not directly replace a transcendental-value lower bound.
2. The current EIT repository is ahead of the memory summary: Paper V already contains a two-polygon, twelve-moment algebraic-independence theorem for the rank-six phase `x^4+y^3+xy-y`. The rank-two, two-chain four-moment example is also worked out. General multichain comparison and arbitrary simplex nonvanishing remain open.
3. We can remove one obstruction left in the gamma–zeta transfer audit: the normalized functions `1,Z_3(-T),Z_5(-T)` are independent for every sufficiently large positive integer `T`, with an effectively computable exceptional set. A full proof is in §4 below. The output constant's rate as `T` grows remains the essential unsolved issue.
4. A more precisely targeted recent resource is Fischler–Rivoal's 2026 paper on logarithms of E-functions. It explicitly controls dependence on the differential-system data and evaluation height, rather than merely asserting computability. Its generic estimates still do not establish the exponential rate required by our zeta limit.

### 2. Current EIT scope, checked from the repository

The EIT tree inspected was main commit `4506a3d624e04e12b2f06d1f7108eef201830ce9`. The README and linked source distinguish the following results.

- Paper I: for a nonconstant algebraic polynomial `q` and compact algebraic-boundary chain, the constant-amplitude period satisfies algebraic-value rigidity `I_{q,Δ}(1)∈Qbar iff I_{q,Δ}≡0`. Distinct algebraic endpoints give a transcendental integral. The statement is specific to amplitude `dx`.
- Papers II–III: linear and polynomial Kontsevich–Zagier completeness for the algebra generated by compact polynomial exponential periods on the affine line. They do not claim a general theorem for noncompact rapid-decay periods, arbitrary curves, or independence from Gamma values and `sqrt(pi)`.
- Paper IV: a functional relative exponential-period theorem over the actual field of constant periods, with the stated motivic/differential/constant group exact sequence. Numerical fiber relations and a presentation of all constant-period relations remain separate.
- Paper V: specified actual polynomial chains and specified boundary fields, with interior detection, surviving group action, and arithmetic specialization. The rank-six two-polygon theorem gives twelve jointly independent moments over the common boundary field; the rank-two two-triangle note gives four.
- Paper VI: radial factorial-moment limits, first corrections, and explicit all-dimensional families. It explicitly does not assert unrestricted FC(n), all algebraic simplex phases, or arbitrary multicolumn independence.

The general multicolumn candidate lists five genuine interfaces: actual columns/common base; homogeneous and affine groups; realized determinant relations; the full joint character lattice and local units; numerical lifting in a closed nonsingular E-system. The lattice formula is

`Λ={a∈Z^b: χ_1^{a_1}⋯χ_b^{a_b}=1}`,

with Laurent orbit ideal `(X^a−δ^a:a∈Λ)`. A lattice basis in a polynomial ring requires the appropriate localization or saturation. No general endpoint-completeness assertion is restored by this formula.

The simplex note contains an instructive exact obstruction to naive positivity induction. With `g(t)=t²(1−t)²`,

`p(t)=g''(t)+25g(t)=25((t−1/2)²−1/100)²+14/25>0`,

yet `∫_0^1 p(t)e^{5it}dt=0`, by twisted Stokes. Consequently an arbitrary positive-amplitude version is false; only the special constant-amplitude simplex structure remains conjectural.

Sources:

- [EIT README](https://github.com/long-mathematics/exponential-integral-theorem/blob/main/README.md)
- [Two-chain implications review](https://github.com/long-mathematics/exponential-integral-theorem/blob/main/notes/candidates/2026-12-03-two-chain-presentations/research_implications_review.md)
- [Multicolumn candidate](https://github.com/long-mathematics/exponential-integral-theorem/blob/main/notes/candidates/2026-10-10-multicolumn-program/multicolumn-exponential-periods.tex)
- [Simplex candidate](https://github.com/long-mathematics/exponential-integral-theorem/blob/main/notes/candidates/2026-10-10-simplex-program/simplex-exponential-periods.tex)

### 3. Direct quantitative consequences worth extracting

Chudnovsky–Fischler–Rivoal (Hexagon 2612.00136v1, 1 December) prove, for rational E-functions and independent selected values,

`|h_0+Σ_{i=1}^n h_i g_i(1)| ≥ c H^(−n−ε)`.

The selected functions need not themselves form a differential system. This matters for EIT because the full boundary-plus-moment system can be much larger than the selected tuple. Our effective-measures v2 claims a terminating algorithm for `c>0` from certified strict coefficient and denominator bounds, using the maximal-rank maximal-slope module, rational descent, and explicit multiplicity/endgame calculations. The published v2 and later working-tree implementation should be kept distinct.

At a fixed nonzero rational scale, the rational polygon examples have rational E-function realizations. Thus, subject to the input certification and the cited effective-measure theorem, the twelve-moment example yields an affine-form exponent `12+ε`. If `U_1,…,U_m` are the independent moments, the monomials of total degree at most `d` have rank

`N_d=binom(d+m,m)`.

The resulting bound for nonzero integer polynomials is

`|P(U)| ≥ c_{d,ε} H(P)^(−(N_d−1)−ε)`.

For `m=4`, the exponents before epsilon are `4,14,34` in degrees `1,2,3`. For `m=12`, they are `12,90,454`. This is a concrete extension of the already documented four-value application. It is not a claim that a useful numerical constant has been computed for twelve values.

If boundary values `B` are included and `D_B(l)` denotes their rational monomial rank through degree `l`, relative independence gives the precise rank identity

`D_{B,U}(d)=Σ_{j=0}^d binom(j+m−1,m−1) D_B(d−j)`.

This can substantially reduce the exponent compared with counting an unreduced ambient system. Computing the full boundary rank remains necessary.

An effective factorial threshold needs both kinds of quantitative input. If a proved asymptotic gives `|A_m−L|≤C/m` and a period estimate gives `|L|≥cH^(−N−ε)`, then all `m>2C H^(N+ε)/c` satisfy `A_m≠0`. The period measure alone does not compute the remainder constant `C`. For a positive real single period, a direct positivity bound can be better; the arithmetic measure is particularly useful for cancellation among several periods.

Adamczewski–Faverjon's November paper provides algebraic-independence measures for arbitrary algebraically independent E-values and handles functional relations explicitly. It is already cited in Paper V. This is a natural source for algebraic coefficient fields and non-rational specializations; do not silently apply the rational CFR exponent to them.

Sources:

- [CFR, sharp selected-value measures](https://hexagonmath.org/2612.00136v1)
- [Our effective-measures v2](https://hexagonmath.org/2612.00250v2)
- [Effective-measures current README](https://github.com/long-mathematics/effective-e-function-measures/blob/main/README.md)
- [Adamczewski–Faverjon, arXiv:2611.02907](https://arxiv.org/abs/2611.02907), especially Theorem 1.1 and Corollary 1.2
- [Fischler–Rivoal, logarithms of E-functions, author PDF](https://www.imo.universite-paris-saclay.fr/~stephane.fischler/logE.pdf), DOI 10.1007/s00208-026-03374-z

### 4. New deduction: eventual independence of the normalized zeta approximants

#### Proposition

Define, for positive integers `j,r`,

`E_j(z)=Σ_{n≥1} z^n/(n!n^j)`,

`Z_r(z)=r[u^r] log(1−Σ_{j=1}^r E_j(z)u^j)`.

The logarithm is formal coefficient extraction, so each `Z_r` is a polynomial in finitely many rational E-functions. For any finite set `R` of distinct positive integers:

1. `1` and the functions `Z_r`, `r∈R`, are linearly independent over `C(z)`.
2. An effectively computable finite set of algebraic parameters contains every parameter at which their values are linearly dependent over `Qbar`.
3. In particular there is a computable integer `T_0` such that `1,Z_3(−T),Z_5(−T)` are linearly independent for every positive integer `T≥T_0`.

No numerical value of `T_0` has been computed in this investigation.

#### Proof of functional independence

Put `E_0(z)=e^z−1`. Termwise differentiation gives

`E'_j(z)=E_{j−1}(z)/z`.

Starting with `E_0(x)∼e^x`, induction and integration from `1` to `x` give

`E_j(x)=e^x x^(−j)(1+O(1/x))` as `x→+∞`.

Indeed, the integrand at the inductive step is `e^t t^(−j)(1+O(1/t))`; its integral has the displayed leading term. The bounded initial segment contributes only a constant.

Expand the formal logarithm as

`log(1−A)=−Σ_{k≥1} A^k/k`.

A monomial contributing to `[u^r]` has indices `j_1+⋯+j_k=r`, hence is asymptotic to `e^(kx)x^(−r)`. The largest possible number of factors is `k=r`; it occurs uniquely with every index equal to one. After multiplication by `r`, its coefficient is exactly `−1`. Consequently

`Z_r(x)=−e^(rx)x^(−r)(1+O(1/x))`.

Suppose a rational-function relation among `1` and these functions exists. Clear denominators. Among its nonzero polynomial coefficients multiplying a `Z_r`, choose the largest `r`. Its term grows as a nonzero constant times `e^(rx)` times a power of `x`, and dominates every term with a smaller exponential slope and the polynomial constant term. This is impossible. All coefficients therefore vanish.

#### Effective specialization argument

Let `m=max R`. All monomials of total degree at most `m` in

`e^z,E_1(z),…,E_m(z)`

form an explicit derivative-stable packet of at most `binom(2m+1,m)` rational E-functions. Its rational connection has the form `A_0+A_1/z`, because the derivative identities above preserve the indicated finite span. For `m=5` the packet has at most `462` entries, agreeing with the containing-system bound in the existing audit.

Insert `1,Z_r` as actual constant linear combinations of this packet. Use the algorithm for rational-function relations in Fischler–Rivoal, *Effective algebraic independence of values of E-functions*, §4 Lemma 1, to complete them to a basis of actual E-functions for the packet's rational-function span. The selected functions can be retained because their independence was proved above. The resulting basis satisfies `F'=B(z)F` with a computable rational matrix `B`.

Let `Q(z)` clear the denominators of `B`. At every algebraic `α` with `αQ(α)≠0`, Beukers' homogeneous lifting theorem lifts a hypothetical algebraic linear relation among the basis values to a degree-one functional relation among the basis functions. This contradicts basis independence. Hence all exceptional parameters lie in the finite computable set `{0}∪{α:Q(α)=0}`.

A rational root-modulus bound for `Q` gives a computable integer `T_0` larger than the modulus of every root. Then `−T` is an ordinary nonzero point for all positive integers `T≥T_0`.

The basis reduction can introduce apparent singularities. It would be incorrect to infer that the selected values are independent at every nonzero algebraic parameter simply because the unreduced monomial packet has poles only at zero. This proof asserts only an effectively controlled finite exceptional set.

#### Strict arithmetic input

The exact expressions begin

`Z_3=−E_1^3−3E_1E_2−3E_3`,

`Z_5=−E_1^5−5E_1^3E_2−5E_1^2E_3−5E_1E_2^2−5E_1E_4−5E_2E_3−5E_5`.

The absolute coefficient sums are `7` and `31`. All monomials have weighted degree at most five and ordinary degree at most five. For positive integer `T`, the divided-power coefficients of the normalized pair evaluated at `−Tz` obey

`|a_n|≤31(5T)^n`,

and their simultaneous denominators divide `lcm(1,…,n)^5≤1024^n`. Safe strict input is therefore

`C=max(31,5T), D=1024`.

The effective CFR theorem supplies a constant `c_norm(T,ε)>0` for all these sufficiently large integer parameters. No rate for this constant is proved.

As an exact low-order check, symbolic expansion gives

`Z_3(z)=−3z−51z²/16+O(z³)`,

`Z_5(z)=−5z−645z²/64+O(z³)`.

The derivative matrix of `(1,Z_3,Z_5)` through order two at zero has determinant `915/32`. This checks independence over constants; it is not a substitute for the exponential-growth argument proving independence over `C(z)`.

Primary algorithm source: [Fischler–Rivoal, author PDF](https://rivoal.perso.math.cnrs.fr/articles/iaeff.pdf), §4 Lemma 1 and the statement of Beukers' theorem as Theorem 3. The lemma explicitly uses a cyclic vector, effective minimal-operator bounds and multiplicity estimates, then rational Gaussian elimination.

### 5. The remaining zeta transfer obstruction, precisely

The current repository already proves the gamma identity

`E_r(−T)=−[u^r](T^u Γ(1−u))+R_r(T)`,

with `|R_r(T)|≤e^(−T)T^(−r)` and the cumulant-normalized estimate

`|Z_3(−T)−ζ(3)|+|Z_5(−T)−ζ(5)|≤Δ(T)`,

`Δ(T)=[36(log T+5)^2+400(log T+5)^4]e^(−T)/T`.

Thus the new proposition makes the normalized selected-value measure available outside a controlled finite parameter set. For transfer to arbitrary-height integer linear forms one still needs

`2H^(3+ε)Δ(T)≤c_norm(T,ε)`.

An adequate, quantitatively meaningful target is

`c_norm(T,ε)≥C T^(−b)e^(−aT)` with `0≤a<1`.

Then choose `T` just above `((3+ε)/(1−a))log H`, with an additional margin absorbing polynomial and logarithmic factors. This would prove a lower bound for forms in `1,ζ(3),ζ(5)` with every exponent strictly larger than

`(2+ε+a)/(1−a)`.

In particular it would prove their rational linear independence. If the reciprocal constants grow subexponentially in `T`, essentially the sharp exponent `2+ε` would transfer.

Neither pointwise computability nor an upper bound of the form `log(1/c(T))≤T^k` for unspecified `k>1` suffices. Indeed, if a limiting integer relation of height `H_*` existed, the triangle inequality forces

`c_norm(T,ε)≤H_*^(3+ε)Δ(T)`.

This demonstrates why the rate theorem is substantive arithmetic information, rather than a technical consequence of having an algorithm.

The normalization isolates the zeta coefficients of `log Γ(1−u)` through formal cumulants. It does not manufacture a theorem on arbitrary Gamma values or Rohrlich–Lang relations.

Source: [Parameter-transfer audit](https://github.com/long-mathematics/effective-e-function-measures/blob/main/notes/parameter-transfer-audit.md).

### 6. Other recent inputs and their exact relevance

#### Fischler–Rivoal, logarithms of E-functions (2026)

Theorem 3 tracks a linear-form exponent polynomially in the rational evaluation height and arithmetic/differential-system parameters. The paper explicitly explains why mere effective computability is insufficient when the E-functions themselves vary with the approximation parameter. This is exactly the methodological issue in our gamma–zeta passage. The general estimates do not imply the needed rate `a<1`.

Theorem 1 also gives finite effectively computable intersections of the algebraic-argument value sets of two transcendental E-functions unless they differ by algebraic dilation. Its logarithm corollary says that `log f(α)` is transcendental outside an effective finite set if `f` is not a pure exponential.

For a normalized EIT integral over a positive real domain with a nonconstant real algebraic polynomial phase, the variance identity

`f''(0)−f'(0)^2=Var(q)>0`

certifies that `f` is not a pure exponential. This supplies an immediate logarithmic arithmetic extension to such period families, though it should not be advertised as globally novel without checking whether the stronger affine-line relation theorem already gives it in individual examples.

#### Resolution and semistable reduction

The announced positive/mixed-characteristic geometric results may improve integral models and boundary geometry. They do not by themselves identify the actual compact-chain class, prove period nonvanishing, control a Stokes matrix, or establish numerical specialization. The exponential connection remains irregular at infinity; resolving the underlying variety does not remove this transcendence obstruction. Most of the present EIT program already lives over characteristic zero, where resolution was available.

#### Effective abc/Roth/subspace/Vojta

Their direct subjects are algebraic points, heights, divisors and algebraic linear forms. Our missing lower bound involves transcendental E-values varying with `T`. Applying those theorems requires a proved arithmetic encoding with controlled degree/height and the correct nondegeneracy; writing down an exponential-period identity is not such an encoding. The general Vojta statement is not restricted to Shimura varieties; the separate Zilber–Pink route would require a suitable unlikely-intersection setting, which our irregular exponential motives do not automatically provide.

#### Yu's smooth-denominator result for pi

The December preprint's determinant method extracts divisibility from separated row labels when denominators are powers of one base. This suggests a design principle for arithmetic interpolation matrices, but its theorem is about pi and its particular interpolation kernel. To transfer it, our EIT or zeta construction would need its own separated labels, nonzero determinant, analytic collision bound and controlled denominator factors. No direct EIT or p-adic zeta theorem follows from the pi statement.

Sources: [Yu, Hexagon 2612.00356v3](https://hexagonmath.org/2612.00356v3); [Bhatt–Kollár announcement](https://www.math.ias.edu/~bhatt/resolutions/).

## Part II. Classical and p-adic zeta irrationality

### Main conclusion

The autumn 2026 determinant, arithmetic-holonomy, and simultaneous-approximation results are more immediately useful to our zeta programs than the announced abc/Vojta/effective-Roth package. They offer exact tools for determinant arithmetic, nonvanishing, and quantitative irrationality. The announcement may improve effectivity of algebraic-point subproblems and prime-search cutoffs; it supplies neither the missing zeta approximants nor a general transcendence theorem for periods.

### 1. What our current repositories actually contain

#### Twenty-two individual values

Repository: https://github.com/octonion/p-adic-zeta-irrationality
Source: https://github.com/octonion/p-adic-zeta-irrationality/blob/main/hybrid_arithmetic_holonomy.tex
README SHA 744f1dadabd2b9766b8a6533d7d4b48a83cfbeca; source SHA 46aff4b3ebee39df56dea3b2a82da737667e4575.

The current manuscript, dated August 24, is a research draft asserting irrationality of:
- zeta_2(s), odd 3 through 29;
- zeta_3(s), odd 3 through 11;
- zeta_5(3), zeta_5(5), zeta_7(3).

It explicitly asks for independent specialist review before publication. This is materially newer/broader than the old six-candidate memory. It is not a kernel formalization of those claims. The exact rational interval certificate verifies its numerical margins, not its geometric/arithmetic bridges.

For m=s+1 the claimed hybrid holonomy inequality under rationality is
m(Lambda - tau) <= H,
tau = 2(S_{p,s}(xi)+s I^m_xi(xi))/m^2.
The chosen templates have
Lambda = 12 log(p)/(p-1)-2 pi Y,
H = Lambda+C_p(Y),
and therefore the contradiction margin is
M=s Lambda-(s+1)tau-C_p(Y).
Smallest certified margin: M_{5,5}(29/27,1/16)>0.131799356827.

Delicate internal bridges are:
(1) canonical BGG normalization;
(2) actual global-source Hasse kernel, not a convenient formal coefficient space;
(3) frame-torsor Cartier strictness and full-product pole-grade control;
(4) uniform source saturation/descent and fixed-bundle norm comparison;
(5) scalar finite-order analytic estimates after contraction.
The paper expressly rejects globally scalarizing the distinct modular-weight rows.

#### All-prime density-one program

Repository: https://github.com/octonion/p-adic-zeta-density
Source: https://github.com/octonion/p-adic-zeta-density/blob/main/multiweight_arithmetic_holonomy_all_primes.tex
README SHA 94b8c28fb3cfa8049bd4382da212c902564542a3; source SHA 44abb40542cd71fdd522c6e20f41d6ad27ba2f84.

This is another research draft, explicitly awaiting independent specialist review. It asserts for every fixed prime p:
R_p(X) := #{odd 3<=s<=X : zeta_p(s) in Q}
 <= (e d_p(p-1)/(12 log p)+o_p(1))(log X)^2.
Here d_p is the degree of a finite map used for the zero estimate; d_p=1 for genus zero, d_p<=2g_p otherwise. Thus its proposed conclusion is density one at every fixed prime, far beyond merely infinitely many irrational values.

Its distinct additions include common homogenization of multiweight packets, Fitting/denominator polygons, an intrinsic curve q-jet Cartier theorem, finite-map zero estimates, mixed capacitary metrics, and an exact all-prime capacity calculation. It distinguishes a normalization-robust qualitative proof from the stronger exact-normalization route needed for the explicit leading coefficient.

Do not compare the classical new sqrt(X loglog X/log X) count to this claimed p-adic density-one theorem as if they were the same result or as if the former improves the latter.

### 2. Most consequential external primary sources

#### A. zeta(5) determinant breakthrough and available formal proofs

https://isa-afp.org/entries/Zeta_5_Irrational.html
https://github.com/domino14/zeta5
https://arxiv.org/abs/2612.06858
https://arxiv.org/html/2612.06858v1

The AFP entry (October 26, Alex Raymond Hyman) identifies its target with the standard AFP Zeta_Function zeta and documents its port of the Fauzan/Lean proof. It reports the approximation oracle used for numerical inequalities. Davidson's December 4 paper gives a different Gram/factorial-window proof and states its formal target has only propext, Classical.choice, Quot.sound as transitive axioms. We have read those declarations, not replayed either development.

The essential mechanism is integer polynomials of degree O(n) that are nonzero and exp(-c n^2) small at zeta(5). Davidson additionally proves finite windows, including {7,9,11,13} and {15,17,...,41}; disjointness yields two irrational values among odd arguments 7 through 41. His Pearson argument selects nonzero minors and proves arithmetic and analytic estimates uniformly for the SAME selected minor.

#### B. Signed-moment nonvanishing, beyond positivity

Fischler–Lai–Sprang–Zudilin, November 12:
https://arxiv.org/abs/2611.16156
https://arxiv.org/html/2611.16156v1

Their theorem gives at least
( sqrt(4 zeta(2)zeta(3)/zeta(6)) - epsilon )
sqrt(s loglog s/log s)
irrational odd zeta values up to sufficiently large odd s; the leading constant is approximately 2.788258.

Proposition 5.4 is especially reusable: a signed discrete measure with enough moments, a polynomial shift relation for its weights, and no rational solution of the induced Cauchy-transform difference equation has a nonzero Hankel determinant in a bounded window M<=m<=M+d-1. This removes the need for positivity in the stated setting. It does not automatically apply to a Volkenborn functional or to an arbitrary modular packet: their hypotheses must be reconstructed.

#### C. Small fixed linear independence and local rank gains

Li Lai:
https://arxiv.org/abs/2610.06838
https://arxiv.org/html/2610.06838v2

The October paper proves Q-linear independence of 1,zeta(3),zeta(4), hence irrationality of zeta(3)/pi^4. Its proof assumes a rational relation, builds rational Hankel determinants, proves auxiliary-prime nonvanishing, and compares local arithmetic with contour decay. The displayed budgets are arithmetic lower rate -(30.83+o(1))n^2 and analytic upper rate -31.61n^2. Local matrix rank and divisibility improve substantially over entrywise denominator estimates.

This is a template for testing a relation among a packet; it is not algebraic independence, and does not yield irrationality of zeta(3)/pi^3.

#### D. Quantitative arithmetic holonomy: the nearest concrete upgrade

Calegari–Dimitrov–Tang:
https://arxiv.org/abs/2510.04156
https://arxiv.org/html/2510.04156v1
Published ICM 2026: https://doi.org/10.1137/25M1806776

Theorem 2.6 quantifies arithmetic holonomy for several places and polynomial dependence on the approximated parameter. Proposition 2.4 illustrates how a strict qualitative margin yields a finite irrationality measure after supplying separate continuation radii for A_i and B_i in B_i-eta A_i. Remark 2.7 lists data needed for explicit constants. Section 5.2 gives a measure bounded by 20 for zeta_2(5).

This is already cited in our draft for qualitative leading terms. Extending our HYBRID finite-prime theorem uniformly in rational approximants is an actual next theorem, not a new application of effective Roth.

#### E. Conservative matrix fields

https://arxiv.org/abs/2610.27799
https://arxiv.org/html/2610.27799v1

The October 20 paper by Leibtag, Barkan, Kalisch, Weinbaum, Shalyt, Kaminer constructs compatible rational matrix shifts whose trajectories provide different approximation schemes for fixed initial constants. It independently proves the 1,zeta(3),zeta(4) independence result and constructs higher-rank systems, while explicitly identifying outstanding arithmetic conditions for stronger independence. For us it suggests optimizing trajectories within a fixed certified recurrence/period representation, rather than guessing unrelated approximants. It does not make finite-dimensional representation alone sufficient.

#### F. External p-adic checks and their precise limitations

https://github.com/Ijtihed/zeta3-5-lean
https://zenodo.org/records/23203596
https://hexagonmath.org/2610.00408v2

Kilani's README explicitly says its no-hypothesis, standard-axiom theorem concerns zeta3 5 defined as I_4/972 from two Volkenborn integrals. The classical identity with Kubota–Leopoldt L_3(5,omega^-4) is NOT formalized. Thus this is substantial independent work but the normalization bridge must still be checked.

The independent Hexagon zeta_3(5) paper has proposed Hankel and modular proofs, openly states no human specialist has checked them, and cites both our 22-value and density-one papers. Its local Volkenborn/Wilson-block arguments can provide a different audit route for one of our targets. Its existence alone does not validate our 22-value or density theorem.

Established baseline comparison:
https://link.springer.com/article/10.1007/s40687-025-00559-x
(Lai–Lupu–Sprang, 2025: for each p>=5 some odd i<=p+p/log p+5 is irrational.)
https://arxiv.org/abs/2306.10393
(Lai–Sprang: at least (c_p-epsilon)sqrt(s/log s) irrational p-adic values for sufficiently large s.)
https://doi.org/10.1093/imrn/rnag180
(Lai–Sprang–Zudilin 2026: independent Apery proof for zeta_2(5), measure at most 16log2/(8log2-5).)

### 3. Exact reusable mathematical deductions

#### 3.1 Determinantal arithmetic is the shared mechanism

For A in M_r(Z_l), if rank(A mod l)<=t then
v_l(det A)>=r-t.
Proof: the Smith exponents have at least r-t positive entries. Deeper mod-l^k information records higher elementary-divisor thicknesses. After clearing an entrywise l^e denominator, the same assertion gives
v_l(det B)>=-er+(r-t).

This is precisely the linear algebra behind our genuine-source Hasse savings and Fitting denominator polygon. It is also the mechanism behind the recent strengthened Hankel estimates. The productive transfer is to compute actual restriction-map ranks/Smith profiles on our paired global source, while ensuring nonvanishing and the upper bounds refer to the same determinant.

#### 3.2 Why exp(-c n^2) plus degree O(n) proves irrationality, not transcendence

Let P_n in Z[X], deg P_n<=Cn, and 0<|P_n(theta)|<=exp(-c n^2).
If theta=a/b rational, b^{deg P_n}P_n(theta) is a nonzero integer. Its absolute value is at least 1, whereas its logarithm is bounded above by O(n)-cn^2. Contradiction.

No coefficient-height bound is needed for that rationality argument. For algebraic degree d>=2, other conjugates may be huge. If additionally log H(P_n)<=A n^2+o(n^2), a norm estimate gives
-log|P_n(theta)| <= (d-1)A n^2+o(n^2)
(for fixed theta; degree-dependent constants only contribute O(n)).
Hence c>(d-1)A excludes degree d, but a fixed ratio c/A does not exclude all degrees. Effective Roth does not directly apply to polynomial approximations of growing degree as if they were rational approximations.

#### 3.3 The p-adic determinant criterion needs global size

For theta in Q_p and P_n in Z[X], deg P_n=o(n^2),
log H(P_n)<=A n^2+o(n^2),
0<|P_n(theta)|_p<=exp(-B n^2+o(n^2)),
B>A implies theta irrational.

Proof under theta=a/b: N_n=b^{deg P_n}P_n(a/b) is a nonzero integer. Its real size is at most exp(A n^2+o(n^2)), while its p-adic norm is at most exp(-B n^2+o(n^2)). This violates |N_n|_infty |N_n|_p>=1. There is no p-adic substitute for the preceding archimedean height-free argument: P_n=p^{n^2} is a counterexample to such a proposal.

For a fixed algebraic theta of degree d embedded in Q_p, the corresponding elementary norm estimate involves dA rather than A, up to lower-order terms. Again a positive irrationality margin alone is not transcendence.

#### 3.4 Exact linear-approximation thresholds

Set H_n=max(|a_n|,|b_n|), log H_n<=An+o(n), and
L_n=b_n theta-a_n.

At a p-adic place:
- If 0<|L_n|_p<=exp(-Bn+o(n)) and B>A, elementary product formula proves irrationality.
- To contradict p-adic Roth for algebraic irrational theta using ordinary reduced rational approximants, one needs
|theta-a_n/b_n|_p < H_n^{-2-epsilon}
infinitely often.
Since |theta-a_n/b_n|_p=|L_n|_p/|b_n|_p, denominator valuations must be tracked. If -log|b_n|_p=o(n), B>2A suffices.
- Irrationality measures such as mu<=20 are upper bounds and do not contradict the algebraic-irrational value mu=2.

At the real place the familiar linear-form criterion is different: nonzero integer linear forms tending to zero already exclude rationality. If |b_n| is comparable to H_n, the approximation exponent is 1+B/A, so exceeding Roth's 2 needs B>A.

The announced EffectiveRidout file has a REAL algebraic target and p-adic factors of numerator and denominator. It is not itself an effective p-adic-target Roth theorem.

#### 3.5 A route from the announced Subspace theorem to p-adic Roth

The supplied EffectiveSubspace uses forms in a number field, all its infinite places, and a selected finite-place set. One can plausibly derive effective p-adic Roth, but not by ignoring field-degree normalization.

Take a Galois closure K containing the algebraic p-adic target. At each w|p use the conjugate coefficient transported from the chosen embedding. Rational vectors (a,b) are Galois-fixed, so the product of local approximation factors has total exponent [K:Q], matching the theorem's normalized height exponent. In dimension 2, a nonzero y perpendicular to x=(a,b) is proportional to (b,-a) and has the same projective height. The theorem's bounded-height y then contradicts large height of x. This reduction still requires checking the exact FinitePlace conventions; label it a conditional corollary construction, not a theorem already contained verbatim in the archive.

### 4. What the announcements actually improve

#### Effective Roth, subspace, Vojta, abc

They address algebraic targets or algebraic points. We would still need a fixed arithmetic reduction from a hypothetical relation among our periods to their setting. Increasing determinant size and taking limits do not furnish that reduction automatically. Roth effectivity makes a qualifying contradiction finite once all input data and bounds are known; it does not improve the exponent beyond 2 or produce qualifying approximants.

For multivalue problems, a subspace theorem concludes containment in finitely many proper subspaces. We still need rank/nondegeneracy to exclude persistent subspace concentration; our actual-source difficulty cannot be renamed and thereby removed.

#### All-field ERH

For a fixed packet and piecewise smooth compactly supported w, the prime sums have form
sum_l D w(l/D) log l.
The leading term is D^2 integral w. Ordinary PNT already supplies the qualitative limit. An effective RH-level Chebyshev error O(sqrt(x)log^2 x) gives an error of size O(D^{3/2}log^2 D) for fixed w. This improves finite cutoffs and auxiliary-prime searches, not the leading margin or the existence of the determinant. Uniform packet dependence and all other remainders would still have to be made explicit.

#### Positive/mixed-characteristic resolution

Our current one-dimensional modular-curve models and semistable reduction theory already supply their geometric settings. A very general resolution theorem does not erase modular weights, turn a torsor into a rational scalar frame, identify an actual period with a formal solution, or strengthen the local denominator inequality. Potential use is broader higher-dimensional parameter/period systems once those are concretely constructed; that is a research extension, not a present closure.

### 5. Recommended priorities

1. **Quantitative hybrid holonomy.** Start with one well-audited target such as zeta_3(5) or zeta_5(3), retain a certified positive margin, and carry rational-approximant heights through every finite prime. The current treatment of primes dividing a fixed hypothetical rational eta as o(D^2) is not uniform in varying beta. Supply separate radii for A_i,B_i and uniform metric/lattice costs, then apply the CDT quantitative architecture. Deliverable: an explicit irrationality measure for a new individual p-adic value, conditional only on the now-audited bridges.

2. **An independent determinant route for selected targets.** Use a Volkenborn functional with exactly Q+Q theta values, an integer-valued/P-ordering basis, Smith-profile denominator estimates, and auxiliary-prime invertibility or a proved recurrence nonvanishing theorem. Reproducing a target by a second genuinely different architecture is especially useful before extending the 22-value list.

3. **Transfer nonvanishing selectors to packets.** Davidson's rank-selected minors and FLSZ's bounded nonzero Hankel windows avoid needing every leading principal determinant to survive. Ensure the SAME minor receives both arithmetic and analytic estimates. Do not import real positivity into Q_p.

4. **Audit and sharpen density-one's intrinsic zero estimate.** Current d_p increases the pivot range without increasing actual source rank. A sharper intrinsic curve zero estimate, if proved, could improve the density coefficient by reducing this loss. The new recurrence-rank ideas suggest a direction, but no theorem we located applies automatically.

5. **Use ERH effectivity only after the proof architecture is secure.** Explicit prime bounds and cutoff optimization are downstream tasks. They cannot compensate for an incorrect determinant rank, an unidentified period, or a nonuniform change of frame.

The strongest unifying viewpoint is a rigorously tracked comparison between actual source rank, local determinant divisibility, and global analytic size. Recent results materially strengthen that toolkit. They do not by themselves turn irrationality into transcendence, individual irrationality into linear independence, or density one into irrationality at every specified odd argument.

### 6. OpenAI Catalan construction: source-checked methods for a cross-program application

Primary source inspected directly:
https://github.com/openai/math/blob/main/preprints/Catalans-constant-is-irrational-September-24-2026/build/sections/introduction.tex
SHA 4492b3dd22f8c6bb57909c05a220aa8ee646b9cd.

The introduction states irrationality of G=beta(2)=L(2,chi_{-4}). It constructs size-48N mixed signed determinants from two kernels. Initial moments involve 1,G,zeta(2); high Taylor contact between integral Chebyshev rows cancels zeta(2) entry by entry. Arithmetic tracks BOTH p^-2 and p^-1 denominator layers. At prime scales N=p, Frobenius reduces nonvanishing to three fixed rational matrices with finite exact certificates. Analytic interpolation handles colliding nodes without an inverse-Vandermonde loss. For the same normalized logarithm log|Delta_N|/(48N)^2-(1/2)log2, the lower rate is >-2.29084 and upper rate <=-2.290939875. Its prime-distribution input is ordinary PNT. The conclusion is qualitative irrationality, not an irrationality measure.

#### Concrete transfer proposal to the Rohrlich–Lang barrier (our inference)

The important reusable achievement is the separation of cancellation, nonvanishing, and decay; positivity is unnecessary. A plausible Rohrlich–Lang construction should therefore start with exact moment identities of the form
M_j=A_j+B_j Theta+sum_k C_{j,k} U_k,
where Theta is the targeted Gamma-period monomial or relation and U_k are unwanted periods. Construct an INTEGRAL SATURATED source of row pairs satisfying exact Taylor-contact equations that annihilate the U_k coefficients. Then prove three separate statements:
1. the remaining moments lie in the field predicted by the hypothetical forbidden relation;
2. a determinant from the constrained source remains nonzero, preferably by Frobenius reduction to fixed invertible blocks at infinitely many suitable primes;
3. its global analytic saving exceeds the full layered denominator cost.

This fits our existing insistence on actual-source rank. Solving the contact equations on a formal coefficient space is insufficient if the corresponding rows are not realizable or the constraint kernel loses the required rank. It also explains why an attempt that controls only first-order denominators can fail despite exact cancellation of nuisance periods.

For full Rohrlich–Lang, the assumed Gamma-product relation is typically ALGEBRAIC rather than rational. Thus the Catalan rationality step must be rebuilt over a number field, with all conjugate Archimedean bounds in the norm/product-formula argument. One cannot merely replace G by a Gamma value. Exact moment identities, a surviving constrained determinant, and conjugate control remain the missing bridge.

The same architecture can help EIT comparison problems: two representations or kernels may share a finite nuisance-period jet, and Taylor contact can kill that jet while retaining the target. But exact equality of the full unwanted period coefficients is needed; small error or agreement in a finite numerical expansion does not eliminate a global period. Announced ERH would help make appropriate auxiliary-prime searches effective after a Frobenius block has been established; it does not produce that block.

## Part III. Rohrlich–Lang and CM-period comparison

### Main assessment

The most useful recent results for Rohrlich–Lang are advances in CM-period relations and complete positive-characteristic Gamma relation theories. The abc/Vojta/Roth announcements could improve auxiliary height and prime estimates, but do not supply the missing passage from a numerical Gamma relation to a geometric or motivic relation.

For our denominator-five target, the new rational de Rham–Betti theorem does not add the comparison theorem we need: the applicable rational comparison was already known. The missing result concerns algebraic coefficients and ultimately the actual comparison point.

### Our precise target and obstruction

Sources inspected:

- November 21 notebook: rohrlich_lang_level5.ipynb, continuation through section 24.
- October 14 checkpoint: rohrlich_lang_checkpoint_2026-10-14.md.
- EIT Paper IV v9 revision and verification notes:
  https://github.com/long-mathematics/exponential-integral-theorem/blob/main/notes/provenance/paper-iv-v9-revision-notes.md
  https://github.com/long-mathematics/exponential-integral-theorem/blob/main/notes/provenance/paper-iv-v9-verification.md

Write \(k=\overline{\mathbb Q}\), \(g_1=\Gamma(1/5)\), \(g_2=\Gamma(2/5)\), \(s=\sin(2\pi/5)\), and
\[
A=g_1^2/g_2,\qquad B=s g_1g_2^2/\pi,\qquad C=\pi/A,\qquad D=\pi/B.
\]
Then \(g_1^5=\pi A^2B/s\) and \(g_2=g_1^2/A\). Thus the Lang target is
\[
\operatorname{trdeg}_k k(\pi,A,B)=3.
\]
The multiplicative Rohrlich fragment only asks for multiplicative independence of \(\pi,A,B\) modulo \(k^\times\). Multiplicative independence does not imply algebraic independence.

The notebook contains partial linear independence statements, exact formal algebra and local estimates. Its decisive unresolved calculation is the strict inequality \(H<G-E_{\rm bad}\) for the same nonzero algebraic determinant. Its last proposed replacement uses evaluation at an algebraic division point \(\tau_q=\exp_E(w/q)\) on the universal vector extension. Quantitative nonvanishing, division-point complexity, basis heights and comparison of algebraic and analytic frames remain necessary.

The failed cone-jet argument is diagnosed explicitly: its leading coefficient \(c_M=s_0^M P_M(r)\) is period-valued; no established algebraicity statement licenses applying the algebraic product formula to it. Better estimates for primes do not repair that mismatch.

EIT Paper IV v9 computes the complete functional Gamma-packet kernel over the actual field of Gamma constants. The arithmetic relations among those constants have already been imposed by choosing that coefficient field. This is an exact functional theorem, not a proof of classical numerical Rohrlich–Lang.

### 1. November 29 abelian-CM preprint

Primary: Shawn Krisman, De Rham–Betti groups of abelian varieties with abelian complex multiplication, Hexagon 2611.01273v1:

- https://hexagonmath.org/2611.01273v1
- https://hexagonmath.org/pdf/2611.01273v1

The claimed theorem identifies the rational-coefficient de Rham–Betti group with the Mumford–Tate group for products whose CM fields are abelian over \(\mathbb Q\). Its proof enlarges to all CM types and uses a multiplicity-free rational Galois module and a small-coefficient weight-difference lemma.

Proposition 5.2 requires
\[
P_{sn}\in\overline{\mathbb Q}^{\times}(2\pi i)^k
\quad\text{for every }s\in\operatorname{Gal}(E/\mathbb Q)
\]
with the same \(k\), to conclude that \((n,k)\) is a Hodge relation. A single monomial relation is insufficient. Remark 5.3 proposes a Gamma-value translation, but expressly says the distribution and normalization checks have not been carried out and does not claim that statement.

This is a recent preprint declaring no human checking, so its proof needs auditing before use as a new black box.

#### Already-known level-five comparison

Kreutz–Shen–Vial, De Rham–Betti classes with coefficients, arXiv:2206.08618v3, Theorem 5.16:

- https://arxiv.org/abs/2206.08618
- https://arxiv.org/pdf/2206.08618

Part (i) already proves the rational de Rham–Betti conjecture for any abelian surface with nontrivial endomorphism algebra, including powers. Our simple CM surface with field \(\mathbb Q(\zeta_5)\) qualifies. The stronger coefficient conclusion in part (ii) assumes the simple surface is without CM, excluding our case.

The November theorem potentially expands conductors/products; it supplies no new comparison input at denominator five.

#### Exact level-five orbit calculation

Modulo nonzero algebraic factors, the CM label permutation \(u=2\) acts by
\[
(\pi,A,B)\mapsto(\pi,B,\pi/A).
\]
Thus \(A\mapsto B\mapsto C\mapsto D\mapsto A\).

A relation \(\pi^cA^aB^b\in k^\times\) does not establish
\[
\pi^{c+b}A^{-b}B^a\in k^\times.
\]
The label permutation acts on geometric eigenspaces; it is not automatically an automorphism of the numerical period field.

If all four permuted relations held, the opposite pair would imply \(2c+a+b=0\), by transcendence of \(\pi\). Setting \(x=A/\sqrt\pi\), \(y=B/\sqrt\pi\), the first two relations make \(x^ay^b\) and \(x^{-b}y^a\) algebraic. Unless \(a=b=0\), this forces \(x^{a^2+b^2}\) algebraic, hence \(A^2/\pi=A/C\) algebraic, contradicting known linear independence of distinct CM periods. The orbitwise conclusion at level five is already accessible; propagating one numerical relation around the orbit is the missing arithmetic assertion.

### 2. Gao–Ullmo quadratic presentations

Primary: Gao–Ullmo, Hodge cycles and quadratic relations between holomorphic periods on CM abelian varieties, J. Inst. Math. Jussieu 25 (2026), 215–249, Theorem 1.1:

https://arxiv.org/html/2411.12249v2

For any simple CM abelian variety they construct an explicit CM companion so that all Hodge relations in the enlarged holomorphic-period packet are generated by explicit quadratic monomial relations. This is a strong match to our auxiliary-character and short-relation EIT agenda.

It computes the Hodge relation ideal, not all numerical relations. Their discussion distinguishes
\[
I_{\rm Hodge}\subseteq I_{\rm dRB}\subseteq I_{\rm monomial}
\subseteq I_{\rm numerical}.
\]

Concrete use: realize a chosen Gamma/beta packet in Fermat factors; adjoin the companion; compute integral character maps, saturation and elimination; then state the separate arithmetic completeness claim. Low-degree presentation can simplify an eventual lifting theorem without proving it.

### 3. The relevant Shimura statement is HASC

Primary: Gao–Ullmo–Yafaev, Bi-\(\overline{\mathbb Q}\)-structures on Hermitian symmetric spaces and quadratic relations between CM periods, arXiv:2401.10488v3, Conjecture 1.8, Proposition 1.9:

https://arxiv.org/html/2401.10488v3

The tangent-space periods at a CM point of \(\mathcal A_g\) are \(\theta_i\theta_j/\pi\). Their Hyperbolic Analytic Subspace Conjecture would imply that quadratic algebraic relations among holomorphic CM periods come from elementary ones. It concerns compatibility of arithmetic and geometric \(\overline{\mathbb Q}\)-structures on a tangent space.

Ordinary effective Zilber–Pink about algebraic subvarieties and special loci does not automatically imply this tangent-space assertion. One must produce a reduction preserving both structures. A numerical relation at one period point does not automatically generate a positive-dimensional family of special intersections.

### 4. Positive-characteristic complete relation theories

Fu-Tsun Wei, Algebraic relations among special gamma values and the Chowla–Selberg phenomenon over function fields, Invent. Math. 244 (2026), 815–897:

- https://doi.org/10.1007/s00222-026-01406-8
- https://arxiv.org/abs/2207.01165

Wei determines all algebraic relations among arithmetic, geometric and two-variable Gamma special values. Standard monomial relations exhaust the ideal. The proof realizes Gamma distributions as CM dual-t-motive period distributions and applies arithmetic transcendence machinery. The essential comparison theorem cannot be replaced merely by resolution of singularities.

Chang–Wei–Yu, v-adic periods of Carlitz motives and Chowla–Selberg formula revisited:

https://arxiv.org/html/2407.15024v3

This paper classifies all algebraic relations among v-adic arithmetic Gamma values using functional equations and Thakur Gross–Koblitz relations. It realizes constants as crystalline–de Rham periods and switches v and infinity to access a motivic Galois-dimension theorem. This is a concrete model for a valid cross-place argument: exact realization plus an arithmetic independence theorem.

Wei's September 2026 geometric-Gamma period formula is https://arxiv.org/abs/2609.23287. Its primary indexed abstract was checked; full text was inaccessible. Do not conflate its period interpretation with the complete arithmetic-Gamma relation theorem.

Classical Morita Gamma has additional Gross–Koblitz relations; for odd p, values at a/(p−1) are algebraic. Consequently a p-adic Rohrlich–Lang theory needs a different relation list from the complex one. Chang–Wei–Yu's introduction explicitly explains this distinction.

### 5. Functional Gamma transcendence and approximation

Di Vizio–Pellarin, revised June 2026:

https://arxiv.org/abs/2508.21237

Their differential Ax–Lindemann–Weierstrass theorem gives differential independence of the specified shifted Gamma functions over periodic-coefficient rational functions. It does not establish arithmetic independence at rational arguments. Gamma is not an E-function, and Beukers specialization does not follow from this theorem.

Arshay Sheth, May 2026:

https://arxiv.org/html/2605.15117v1

The real bialgebraic-curve theorem is geometric. Its Gamma Manin–Mumford arithmetic application still assumes the relevant conjecture on algebraic Gamma values.

Cohen–Zudilin, current v5 September 26, 2026:

https://arxiv.org/abs/2510.00215

They give 39 rapidly convergent continued fractions and irrationality measures for 20 Chowla–Selberg Gamma quotients. This is useful for normalization-aware approximation. Our October mixed Hankel family satisfies
\[
\log\Delta_n(D_5)=-(\log4)n^2+O(n),\qquad
\liminf n^{-2}\log Q_n\ge\log4.
\]
Effective Roth does not remove this denominator cost. New constructions need cancellation before coefficient clearing or additional endpoint normalization.

### 6. Howe–Klevdal follow-up: useful local geometry, not global irrationality

Primary Part I:

https://arxiv.org/html/2308.11065v2

Published in Algebra & Number Theory 20 (2026), 971ff, DOI 10.2140/ant.2026.20.971.

Theorem B: a basic admissible pair defined over \(\overline{C}_0\), whose full de Rham lattice on its étale realization is \(\overline{C}_0\)-analytic, has CM. Conversely CM gives the specified local fields of analyticity. Here \(C_0=W(\kappa)[1/p]\). The statement concerns an entire Fontaine \(B_{\rm dR}^+\)-lattice, not arbitrary scalar entries. Basicness is substantive; ordinary noncanonical elliptic lifts illustrate failure of a naive generalization.

Primary Part II:

- https://arxiv.org/html/2308.11064v2
- https://doi.org/10.1007/s00222-025-01400-6

Published Inventiones 244 (2026), 455–530. Theorem 9.1.3: for a connected group and a cocharacter admitting a basic class, the Hodge–Tate analytic closure of an irreducible Hodge analytic set, and conversely, is special in the associated moduli of admissible pairs (subject to the stated empty-intersection case). In particular closed bi-analytic sets are special.

Research impact: this can identify which geometric degeneracies arise from extra tensors once one has placed our objects in the applicable local Shimura/basic admissible-pair setting. It is not a theorem that numerical p-adic Gamma or zeta relations specialize from functional relations.

The immediate obstruction for zeta irrationality is particularly clear: \(\zeta_p(s)\) already lies in \(\mathbb Q_p\). A geometry whose scalar field is \(\mathbb Q_p\) does not distinguish membership in \(\mathbb Q\) from membership in \(\mathbb Q_p\setminus\mathbb Q\). Additional global \(\mathbb Q\)-structure and an exact period interpretation are indispensable. One rational scalar value also does not imply descent of the full de Rham lattice.

A directly relevant limitation from their sequel:

https://arxiv.org/abs/2603.22610

Part III (March 2026) gives a robust counterexample to the local André–Oort analogue and formulates, rather than proves, an Ax–Schanuel conjecture. Thus one should not assume a wholesale transfer of global Zilber–Pink to local p-adic period geometry.

### Recommended priorities

1. Certified finite-conductor Gamma-to-beta/CM presentations, including Tate weights, saturation and exact orbitwise hypothesis.
2. At level five, target independence of \(\{\pi,A^2,AB,B^2\}\), with the precise HASC or arithmetic lifting input stated.
3. For determinants, first prove useful nonvanishing of torsion evaluation and height bounds at every embedding, then apply improved prime estimates.
4. Across EIT, Gamma and zeta, keep presentation, realization, arithmetic specialization and quantitative transfer separate. The complete function-field theories prove all four; our present obstacles are in the last two.

## Source snapshot and scope

The archive inspected for this review has SHA-256 8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796. It contains 41 Lean statement files, all with their final statement proofs replaced by sorry. Current repository statements were read on December 7, 2026, New York time. Historical level-five sources inspected were the October 14 checkpoint and the November 21 notebook. The mathematical applications in this report preserve each source's stated hypotheses and proof status.
