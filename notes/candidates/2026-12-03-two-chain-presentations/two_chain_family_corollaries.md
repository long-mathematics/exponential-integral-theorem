# A family of actual two-chain EIT comparisons and its corollaries

**Status, 3 December 2026.** Research extension of the companion fixed-size example [Fixed]. The propositions below are derived using the explicitly identified homogeneous-group, boundary-exclusion, and actual-period lemmas of EIT Paper V [V]. They do not independently reprove those inputs or classify every algebraic relation inside the boundary field. The supplied symbolic checker verifies the parameter formulas and elementary interval certificates; it does not prove the analytic or differential-Galois arguments.

The fixed-size case is $`h = 1/2`$. The main result here is valid for every **real algebraic** $`h`$ with $`0 \lt h \le 1/2`$, and its functional version also holds for each fixed real $`h`$ in that interval. All joint numerical statements use the **same** nonzero algebraic scale for the two chains.

## 1. Actual chains, columns, and common boundary

Keep the established phase

```math
q(x,y)=y^2-x^3+3x.
```

For $`a = -1, +1`$ and $`0 \lt h \le 1/2`$, set

```math
D_{a,h}=\mathrm{conv}\{(a-h,-h),(a+h,0),(a-h,h)\},
\qquad
M_{a,j,h}(z)=\int_{D_{a,h}}x^j e^{zq(x,y)}\,dx\,dy,
\quad j=0,1.
```

Give the triangles counterclockwise orientation and positive area measure, and write $`U_{a,h} = (M_{a,0,h},M_{a,1,h})^T`$. Put $`\ell_a=a-h`$, $`r_a=a+h`$. The actual sloping and vertical face periods are

```math
\begin{aligned}
p_{a,h}(x)&=-x^3+3x+\frac{(a+h-x)^2}{4},\\[0pt]
c_{a,h}&=-(a-h)^3+3(a-h),\\[0pt]
P_{a,j,h}(z)&=\int_{a-h}^{a+h}x^j e^{zp_{a,h}(x)}\,dx,
\quad j=0,1,\\[0pt]
Q_{a,h}(z)&=\int_{-h}^{h}e^{z(y^2+c_{a,h})}\,dy.
\end{aligned}
```

The four endpoint exponents, ordered as the left and right endpoints of the negative triangle followed by those of the positive triangle, are

```math
\begin{aligned}
\lambda_a&=-2+4h^2+h^3,&\lambda_b&=-2+3h^2-h^3,\\[0pt]
\lambda_c&=2-2h^2+h^3,&\lambda_d&=2-3h^2-h^3.
\end{aligned}
```

Write $`E_\nu=\exp(\lambda_\nu z)`$ for $`\nu=a,b,c,d`$. The common **actual** boundary field is

```math
K_{\partial,h}=\mathbb C(z)
\bigl(P_{-,0,h},P_{-,1,h},P_{+,0,h},P_{+,1,h},
Q_{-,h},Q_{+,h},E_a,E_b,E_c,E_d\bigr).
\tag{1}
```

Every generator is entire, so this field embeds in meromorphic germs at zero. This assertion concerns the actual field (1); its full Picard–Vessiot closure can contain additional homogeneous functions with fractional local powers.

For algebraic $`h`$ and nonzero algebraic $`\xi`$, define $`K_{\partial,h,\xi}`$ by replacing $`C(z)`$ in (1) with $`\overline{\mathbb Q}`$ and evaluating all ten generators at $`z=\xi`$.

### Proposition 1: two-chain independence throughout the interval

For every fixed real $`0 \lt h \le 1/2`$, the four functions $`M_{-,0,h}, M_{-,1,h}, M_{+,0,h}, M_{+,1,h}`$ are algebraically independent over $`K_{\partial,h}`$. If $`h`$ is algebraic, their values at every $`\xi \in \overline{\mathbb Q}^*`$ are algebraically independent over $`K_{\partial,h,\xi}`$.

The claim is pointwise for every parameter in the interval. No estimates uniform as $`h`$ tends to zero are asserted.

## 2. Literal systems and initial values

The phase and polynomial differential forms are unchanged from [Fixed]:

```math
\beta_0=\frac{x}{3z}\,dy-\frac{y}{2z}\,dx,
\qquad
\beta_1=\frac{x^2-2}{3z}\,dy-\frac{xy}{2z}\,dx.
```

Literal Stokes therefore gives both actual columns the same interior matrix

```math
U_{a,h}'=A(z)U_{a,h}+f_{a,h},
\qquad
A(z)=\begin{pmatrix}-5/(6z)&2\\2&-7/(6z)\end{pmatrix}.
\tag{2}
```

The face identities remain

```math
B_{x,j}^{(a,h)}=P_{a,j,h}-(a-h)^jQ_{a,h},
\qquad
B_{y,j}^{(a,h)}=(a+h)P_{a,j,h}-P_{a,j+1,h}.
```

The forcing is the same displayed linear combination of $`B_x,B_y`$ as in [Fixed]. Polynomial Stokes reduction on each cubic face reduces all its moments to $`P_0,P_1`$ and endpoint exponentials. The vertical equation is

```math
Q_{a,h}'=
\left(c_{a,h}-\frac1{2z}\right)Q_{a,h}
+\frac{h}{z}\exp\bigl(z(c_{a,h}+h^2)\bigr).
\tag{3}
```

Consequently the ten boundary coordinates and four interior coordinates form a closed rational differential system. Its only finite pole is zero; eliminating $`P_2`$ can give a pole of order two in this fourteen-coordinate basis. The interior homogeneous block (2) has its stated simple pole.

Direct integration gives

```math
U_{a,h}(0)=2h^2\binom{1}{a-h/3},
\qquad
\det\bigl(U_{-,h}(0),U_{+,h}(0)\bigr)=8h^4.
\tag{4}
```

## 3. Exact boundary certificates for the entire interval

Writing $`x=s+1/12`$ depresses each cubic to $`-s^3+B_{a,h}s+C_{a,h}`$, where

```math
B_{-,h}=\frac{169-24h}{48},
\qquad
B_{+,h}=\frac{121-24h}{48}.
\tag{5}
```

Its squared critical-value gap is $`16 B_{a,h}^3/27`$. On $`0 \lt h \le 1/2`$,

```math
B_{-,h}>3,
\qquad
0\lt B_{+,h}\lt 3.
```

Neither face gap is therefore the interior gap $`4`$ between the critical values $`-2`$ and $`2`$. Each vertical quadratic has rank one and a single critical value. Paper V's single-face spectral exclusion, applied to **every face in the combined boundary**, excludes the interior adjoint from that boundary tensor category. Paper V's homogeneous-group result then shows that the interior $`\mathrm{SL}_2`$ survives over (1). The determinant character is already trivial because $`\mathrm{tr} A=-2/z`$.

The resultants at the saddle value $`2`$ are

```math
\begin{aligned}
\mathrm{Res}_x(p_{-,h}-2,p_{-,h}')
&=\frac{(h-2)^2(469+h-27h^2)}{16},\\[0pt]
\mathrm{Res}_x(p_{+,h}-2,p_{+,h}')
&=\frac{h^2(363-107h-27h^2)}{16}.
\end{aligned}
\tag{6}
```

Both are strictly positive on the required interval. For example,

```math
469+h-27h^2\ge\frac{1849}{4}>0,
\qquad
363-107h-27h^2\ge\frac{1211}{4}>0.
```

For completeness, the corresponding resultants at the other interior critical value are

```math
\begin{aligned}
\mathrm{Res}_x(p_{-,h}+2,p_{-,h}')
&=-\frac{h^2(27h^2-109h+507)}{16},\\[0pt]
\mathrm{Res}_x(p_{+,h}+2,p_{+,h}')
&=-\frac{(h+2)^2(27h^2-h+397)}{16}.
\end{aligned}
\tag{7}
```

The quadratic face critical values are

```math
c_{-,h}=-2+3h^2+h^3,
\qquad
c_{+,h}=2-3h^2+h^3.
```

Their resultants at $`2`$ are $`4(c_{a,h}-2)`$, both nonzero. At $`-2`$ the resultants are $`4(c_{a,h}+2)`$, also nonzero for $`0\lt h\le 1/2`$. The negative triangle has every phase value at most $`-7/8`$; the positive triangle's endpoint phases satisfy

```math
\lambda_c=2-h^2(2-h)\lt 2,
\qquad
\lambda_d=2-h^2(3+h)\lt 2.
```

Thus the saddle value $`2`$ is neither a critical value of any face nor a vertex value of either triangle.

## 4. Proof of Proposition 1

Let $`N_h`$ be the $`C(z)`$-linear differential span of $`1`$ and the ten actual boundary generators. Consider a nonzero constant combination

```math
W=\eta_-U_{-,h}+\eta_+U_{+,h},
\qquad (\eta_-,\eta_+)\in\mathbb C^2\setminus\{0\}.
```

On the negative triangle, put $`s=x+1`$. Then

```math
q=-2+s^2(3-s)+y^2,
\qquad |s|,|y|\le h.
```

The unique minimum $`-2`$ occurs at the interior point $`(-1,0)`$, and every point of its compact boundary has strictly larger phase. Moreover,

```math
q\le-2+4h^2+h^3\le-7/8.
```

On the positive triangle, putting $`s=x-1`$ gives

```math
q=2-s^2(3+s)+y^2
\ge 2-3h^2-h^3\ge9/8.
```

If $`\eta_- \ne 0`$, the local minimum asymptotic is

```math
M_{-,0,h}(-T)\sim\frac{\pi}{\sqrt3\,T}e^{2T}
\quad(T\longrightarrow+\infty).
```

Every period in the common boundary span has exponentially smaller growth, even after multiplication by a rational function of $`T`$. The positive triangle's contribution is exponentially smaller as well. A nonzero complex multiple of the uniquely dominant term cannot cancel. The zeroth coordinate of $`W`$ is therefore outside $`N_h`$.

If $`\eta_-=0`$, use the positive triangle's interior saddle $`(1,0)`$, of value $`2`$ and Hessian $`\mathrm{diag}(-6,2)`$. Equations (6) and the endpoint checks show that the whole union boundary is regular at that value. Paper V's actual saddle-density lemma gives $`M_{+,0,h} \notin N_h`$. As in [Fixed], the lemma's Fourier–Laplace and irreducible-monodromy argument is needed for the rational-span assertion: the mere presence of a logarithm alone would not suffice.

Paper V's differentially-finite criterion, combined with the adjoint exclusion from Section 3, now gives

```math
W\notin K_{\partial,h}^2
\quad\text{for every nonzero }(\eta_-,\eta_+).
\tag{8}
```

The residue eigenvalues in (2) are $`-5/6,-7/6`$. Apply [Fixed, No meromorphic homogeneous remainder] over the actual field (1). A translation-free constant column combination would split as $`a+Yc`$, with $`a`$ boundary-valued. Both the actual column and $`a`$ are meromorphic at zero. A nonzero meromorphic homogeneous solution would have an integral leading Laurent order, contradicting the two residue eigenvalues. Hence $`c=0`$, contrary to (8). The joint translation kernel is therefore $`G_a^4`$, which proves functional independence.

For algebraic $`h`$, polynomial integration over the algebraic triangles gives E-functions: after an algebraic affine parametrization, common coefficient denominators and all conjugate coefficient sizes grow at most exponentially. The closed system has no nonzero finite singular point. Apply Beukers' form of Siegel–Shidlovskii [B] separately to the boundary vector and the combined vector. Their transcendence degrees differ by four functionally, and thus by four at every nonzero algebraic $`\xi`$. This proves the numerical assertion.

**Independent sizes.** The proof also works for $`D_{-1,h_-}`$ and $`D_{1,h_+}`$, with any real algebraic $`0\lt h_-,h_+\le 1/2`$. Apply the separate interval certificates to the union boundary. Use its corresponding actual boundary field. The equal-size vertical identity below is not asserted when the integration intervals differ.

## 5. Which boundary relations persist as the size varies?

For equal sizes, direct exponent subtraction gives

```math
E_aE_d=E_bE_c,
\qquad Q_{+,h}E_a=Q_{-,h}E_c.
\tag{9}
```

The second identity follows by factoring the same actual integral $`\int_{-h}^h \exp(zy^2)\,dy`$; the vertical phase difference is $`4-6h^2=\lambda_c-\lambda_a`$.

The complete endpoint lattice is

```math
\Lambda_h=\{m\in\mathbb Z^4:\textstyle\sum_\nu m_\nu\lambda_\nu(h)=0\}.
\tag{10}
```

Its rank can change arithmetically with $`h`$. The endpoint exponent span equals

```math
\mathrm{span}_{\mathbb Q}\{\lambda_a,\lambda_b,\lambda_c,\lambda_d\}
=\mathrm{span}_{\mathbb Q}\{1,h^2,h^3\}.
\tag{11}
```

For example, $`\lambda_a+\lambda_d=h^2`$, $`\lambda_a-\lambda_c=6h^2-4`$, and $`\lambda_a-\lambda_b=2h^3+h^2`$ establish the nontrivial inclusion. Therefore the endpoint torus has dimension $`\dim_{\mathbb Q}\mathrm{span}_{\mathbb Q}\{1,h^2,h^3\}`$. It is one-dimensional for rational $`h`$, and can have dimension two or three for other algebraic parameters.

At $`h=1/2`$, the weights are $`(-7,-11,13,9)/8`$, and [Fixed] supplies the saturated rank-three lattice and its exact eight-equation quadratic presentation. Its two additional basis relations are special to this size: in general,

```math
2\lambda_b+\lambda_c+\lambda_d=h^2(1-2h),
\qquad
3\lambda_a+3\lambda_c-2\lambda_d=4(h+1)^2(2h-1).
```

The fixed-size quadratic equations must therefore not be reused unchanged for arbitrary $`h`$. The relative interior independence in Proposition 1 does not depend on these extra endpoint relations.

## 6. Exact amplitude-rank and nonvanishing corollaries

Fix algebraic $`h`$ in the interval and $`\xi \in \overline{\mathbb Q}^*`$, and put $`K=K_{\partial,h,\xi}`$. All statements below also have functional versions over (1).

For a polynomial amplitude $`r \in \overline{\mathbb Q}[x,y]`$, twisted polynomial division gives

```math
N_z(r)=\alpha_r(z)+\beta_r(z)x,
\qquad \alpha_r,\beta_r\in\overline{\mathbb Q}[z,z^{-1}].
```

Literal Stokes gives, for each chain,

```math
J_{a,r,h}(\xi)=\int_{D_{a,h}}r e^{\xi q}
=\alpha_r(\xi)M_{a,0,h}(\xi)
+\beta_r(\xi)M_{a,1,h}(\xi)+B_{a,r,h}(\xi),
\quad B_{a,r,h}(\xi)\in K.
\tag{12}
```

### Corollary 2: exact rank for selected amplitudes

Choose finitely many amplitudes on each chain, and form $`A_-`$ and $`A_+`$ with rows $`(\alpha_r(\xi),\beta_r(\xi))`$ for the amplitudes assigned to that chain. Then

```math
\mathrm{trdeg}_{K}K(\text{all selected amplitude periods})
=\mathrm{rank}A_-+\mathrm{rank}A_+.
\tag{13}
```

Indeed boundary-affine shifts do not affect transcendence degree. Independent row operations on each block reduce (12) to independent linear coordinates in that block, and the four interior coordinates are free over $`K`$. The relative polynomial ideal is generated by the resulting boundary-affine linear relations among the chosen amplitudes. This is a statement over the **actual** boundary field; it does not provide an algorithm deciding every relation internal to that field.

In particular, one amplitude of nonzero specialized normal form on each chain gives a jointly algebraically independent pair. If both coefficients of an amplitude's specialized normal form vanish, its integral is boundary-valued; no nonvanishing conclusion is imposed on that boundary value.

### Corollary 3: signed chains

Let $`\eta_-,\eta_+ \in \overline{\mathbb Q}`$ and choose amplitudes $`r_-,r_+`$. The signed period

```math
\eta_-J_{-,r_-,h}(\xi)+\eta_+J_{+,r_+,h}(\xi)
```

is transcendental over $`K`$ whenever

```math
(\eta_-\alpha_{r_-}(\xi),\eta_-\beta_{r_-}(\xi),
\eta_+\alpha_{r_+}(\xi),\eta_+\beta_{r_+}(\xi))\ne0.
```

For a common amplitude of nonzero specialized normal form, every nontrivial signed algebraic combination of the two chains therefore has a transcendental period. Cancellation in a signed chain does not invalidate this conclusion.

### Corollary 4: mixed polynomials, determinants, and ratios

A nonzero polynomial over $`K`$ in the four interior moments has nonzero evaluation. If that polynomial is nonconstant, its value is transcendental over $`K`$. In particular,

```math
\xi^2\bigl(M_{-,0,h}(\xi)M_{+,1,h}(\xi)
-M_{-,1,h}(\xi)M_{+,0,h}(\xi)\bigr)
```

is transcendental over $`K`$. The homogeneous determinant identity does not turn this actual inhomogeneous determinant into a boundary quantity.

The two normalized first moments

```math
\frac{M_{-,1,h}(\xi)}{M_{-,0,h}(\xi)},
\qquad
\frac{M_{+,1,h}(\xi)}{M_{+,0,h}(\xi)}
```

are algebraically independent over $`K`$. Their denominators are nonzero by Proposition 1, and the claim follows by a birational change of coordinates in each independent block.

### Corollary 5: product-chain integrals

For products of copies of these two triangles, use the sum of their phases at the same scale $`\xi`$. A polynomial amplitude is a finite sum of tensor-product amplitudes. Fubini and the actual one-factor Stokes reductions therefore express its integral as a polynomial in the four moments with coefficients in $`K`$.

The integral vanishes exactly when this resulting commuting polynomial is zero. If the polynomial is nonconstant, the integral is transcendental over $`K`$. A nonzero tensor class by itself is not sufficient: an antisymmetric amplitude such as $`x_1-x_2`$ integrates to zero over two identical factors. One must collect the commuting products after reduction.

The monomials of total degree at most $`d`$ in the four interior coordinates are linearly independent over $`K`$, with exact count

```math
\binom{d+4}{4}.
```

For exact bidegrees $`r,s`$ in the negative and positive blocks, the count is $`(r+1)(s+1)`$. This supplies the actual algebraic ranks for subsequent effective E-function computations. It does not by itself improve or specify an effective independence constant; arithmetic height and denominator estimates remain separate inputs.

## 7. Scope and concrete next work

These conclusions concern the two explicit chain families and their common actual boundary. They do not assert independence for arbitrary collections of chains. Linear geometric dependencies, such as subdivision or repeated chains, must still be identified. Enlarging the boundary field requires checking the adjoint exclusion for the enlarged system.

The numerical assertions compare the two chains at one common scale $`\xi`$. Comparing values at two unrelated algebraic scales requires new homogeneous product-group or isotypic analysis and a fresh combined-boundary check. Proposition 1 does not supply that argument.

The useful next tasks are to integrate the fixed and parametric examples into the multicolumn candidate, state the actual multicolumn affine-orbit criterion with its local hypotheses, and compute further chain configurations that pass its joint nonboundary test. The complete boundary relation ideal and general numerical descent for partial-translation cases remain distinct problems.

## References and reproduction

- **[Fixed]** [*A Concrete Rank-Two, Two-Chain EIT Comparison*](eit_two_chain_presentation.tex), prepared 3 December 2026: Sections 2–5 give the actual systems, union-boundary check, nonboundary test, and joint-translation lemma; Sections 7–8 give the endpoint presentation and numerical specialization. Its companion [exact verifier](check_eit_two_chain.py) checks the fixed-size algebraic formulas and finite Taylor jets.
- **[V]** C. D. Long and A.-A. Le Blanc, *Relative Exponential Periods on Polynomial Chains: Algebraic Independence over Fixed Boundary Fields*, EIT Paper V, [canonical source at the checked snapshot](https://github.com/long-mathematics/exponential-integral-theorem/blob/ba5d54550a98a86608dbab59e312dbf864620abd/papers/05-polynomial-flags/polynomial-flag-exponential-periods.tex). The precise inputs are the polynomial-representative boundary system (`thm:boundary-system`), homogeneous special-linear group (`prop:SL`), single-face adjoint exclusion (`prop:faces`), actual saddle-density lemma (`lem:saddle`), and actual one-column/differentially-finite criterion (`thm:criterion`, `lem:dfinite`).
- **[B]** F. Beukers, *A refined version of the Siegel–Shidlovskii theorem*, Annals of Mathematics **163** (2006), 369–379, [authoritative PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n1-p08.pdf), Theorem 1.1 for the transcendence-degree specialization used here.

Run `python check_two_chain_family.py` with SymPy installed. It prints an exact symbolic certificate for (4)–(11), the interval inequalities, and the specialization at $`h=1/2`$. The checker does not replace the proofs in Section 4 or the cited inputs.
