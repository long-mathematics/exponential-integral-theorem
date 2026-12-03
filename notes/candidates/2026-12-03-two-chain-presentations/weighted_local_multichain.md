# Weighted local monodromy and actual multichain EIT relations

**Research draft — December 3, 2026.**

This note develops structural consequences of the [actual two-triangle calculation](eit_two_chain_presentation.tex) for the exponential phase $`q = y^2 - x^3 + 3x`$. It gives a weighted local calculation and an affine orbit argument. The proposed EIT applications still require the homogeneous-group, boundary-exclusion, actual-chain detection, and arithmetic-realization hypotheses stated below. This is not a published unrestricted multichain EIT theorem, and it does not reinstate the earlier withdrawn endpoint-complete claim.

The established inputs are EIT Paper V's polynomial normal-form construction, its treatment of actual boundary fields and affine differential Galois groups, and its applicable homogeneous-group and boundary-exclusion results. The local calculation below is proved explicitly. The multicolumn orbit argument is also proved explicitly, using the regular affine-cocycle splitting already recorded in the manuscript.

## 1. Source snapshot and dependency map

All repository references in this note are pinned to commit `ba5d54550a98a86608dbab59e312dbf864620abd`.

- [Paper V: polynomial-chain exponential periods](https://github.com/long-mathematics/exponential-integral-theorem/blob/ba5d54550a98a86608dbab59e312dbf864620abd/papers/05-polynomial-flags/polynomial-flag-exponential-periods.tex). Relevant source labels are `thm:boundary-system`, `lem:normal`, `lem:affine-cocycle`, `thm:criterion`, `prop:SL`, `prop:faces`, and `cor:boundary-tests`.
- [Multicolumn candidate](https://github.com/long-mathematics/exponential-integral-theorem/blob/ba5d54550a98a86608dbab59e312dbf864620abd/notes/candidates/2026-10-10-multicolumn-program/multicolumn-exponential-periods.tex). Relevant labels are `prop:rectangular`, `prop:square`, and `prop:local`. This candidate distinguishes proved orbit calculations from missing actual-chain realizations.
- [Archived pre-single-chain Paper V](https://github.com/long-mathematics/exponential-integral-theorem/blob/ba5d54550a98a86608dbab59e312dbf864620abd/notes/archives/2026-10-06-paper-v-before-single-chain/polynomial-flag-exponential-periods.tex). The single-column Laurent argument appears at `cor:full-translation`; the affine matrix reduction appears at `prop:affine-reduction`. Its historical proof status is not changed by this note.
- [Beukers, *A refined version of the Siegel–Shidlovskii theorem*](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n1-p08.pdf), Annals of Mathematics 163 (2006), 369–379. Its ordinary-point transcendence-degree statement is used only under the closed E-function hypotheses in Section 7.

The results below separate into three parts:

1. An abstract actual-column theorem over a meromorphic boundary field.
2. A direct local calculation for weighted polynomial phases, including lower weighted terms.
3. Conditional application of those results to actual compact EIT chains and their algebraic specializations.

## 2. Actual fields, columns, and translation kernels

Let $`K`$ be a differential subfield of the field of complex meromorphic germs at a point $`z_0`$, with derivation $`d/dz`$ and constant field $C=\mathbb C$. In particular, the actual field

```math
K_\partial=\mathbb C(z)(\text{the prescribed finite collection of actual boundary periods})
```

has this property at zero when its generators are entire. A quotient of entire germs is meromorphic, even when its displayed denominator vanishes at zero.

Let $`n \ge 2`$, and consider a homogeneous system

```math
Y'=A Y,\qquad A\in M_n(K).
```

Assume its differential Galois group over **this actual field $`K`$**, in its action on the solution space $`V = C^n`$, contains the standard $`\mathrm{SL}_n`$. The standard action on each column matters: the columns below are copies of one specified homogeneous system, not unrelated representations assigned the same rank.

Let

```math
U=(U_1,\ldots,U_r),\qquad U_j'=A U_j+b_j,\quad b_j\in K^n,
```

be prescribed actual columns, meromorphic at $`z_0`$. In compact-chain applications they are entire. No unspecified homogeneous solution may be added to a column during its normalization.

Choose a joint Picard–Vessiot field for $`Y`$ and the inhomogeneous columns. Its group acts by

```math
\sigma(Y)=Yg_\sigma,\qquad
\sigma(U)=U+Yc_\sigma,
```

where $`g_\sigma`$ is in the homogeneous group $`G`$ and $`c_\sigma`$ is a constant $`n`$ by $`r`$ matrix. The restriction to the homogeneous Picard–Vessiot field is surjective. Its kernel $`T`$ is a closed subgroup of the additive matrix group. In characteristic zero it is a vector subspace, stable under the standard left action of $`G`$.

Since $`\mathrm{SL}_n`$ is reductive and its standard representation is irreducible, there is a subspace $`W`$ of $`(C^r)^*`$ such that

```math
T=V\otimes W\subseteq\mathrm{Hom}(C^r,V).
```

Put $`w = \dim W`$ and

```math
L_T=\{\lambda\in C^r:c\lambda=0\text{ for every }c\in T\}=W^\perp.
```

These are the constant column combinations invisible to the translation kernel. Separately define the actual boundary-relation space

```math
L=\{\lambda\in C^r:U\lambda\in K^n\},
\qquad s=r-\dim_C L.
```

Thus $`s`$ is the dimension of the constant span of the actual column classes modulo $`K^n`$. It is not automatically the homogeneous rank $`n`$, nor is it automatically the number $`r`$ of prescribed chains.

### Reductive splitting used below

A group $`G`$ between $`\mathrm{SL}_n`$ and $`\mathrm{GL}_n`$ has reductive identity component. Its regular algebraic affine cocycles with values in a finite-dimensional representation are coboundaries. One can first split over the identity component and then average over the finite component group in characteristic zero. This is the regular affine-cocycle result recorded in Paper V at `lem:affine-cocycle`.

Consequently, after choosing a basis of $`L_T`$, the translation-free projected columns admit a simultaneous expression

```math
U_{\mathrm{pass}}=a+YC,
\qquad a\in M_{n,r-w}(K),\quad C\in M_{n,r-w}(C).
\tag{2.1}
```

The entries of $`a`$ belong to the actual $`K`$. This is essential for the local argument. It is insufficient that they belong to a larger boundary Picard–Vessiot field, whose additional homogeneous solutions may have fractional powers or logarithms at $`z_0`$.

## 3. No meromorphic homogeneous remainder: exact full translations

**Theorem 3.1.** In the setup of Section 2, suppose the homogeneous system has no nonzero solution vector meromorphic at $`z_0`$. Then

```math
L=L_T,\qquad T=V\otimes L^\perp,\qquad \dim T=ns.
\tag{3.1}
```

If $`\lambda^{(1)},\ldots ,\lambda^{(r-s)}`$ is a basis of $`L`$ and $`a_j=U \lambda^{(j)}`$, the full relative polynomial relation ideal is

```math
I(U/K)=
\bigl(\text{the entries of }X\lambda^{(j)}-a_j:
1\le j\le r-s\bigr)
\subseteq K[X_{ij}].
\tag{3.2}
```

In particular,

```math
K[X_{ij}]/I(U/K)\cong K[Z_1,\ldots,Z_{ns}],
\qquad \mathrm{trdeg}_K K(U)=ns.
\tag{3.3}
```

**Proof.** A boundary-valued combination is fixed by every differential automorphism, and in particular by translations. Therefore $`L`$ is contained in $`L_T`$.

Conversely, for $`\lambda`$ in $`L_T`$, regular affine-cocycle splitting gives

```math
U\lambda=a+Yc,\qquad a\in K^n,\quad c\in C^n.
```

Both $`U \lambda`$ and $`a`$ are meromorphic at $`z_0`$. Thus $`Yc`$ is a meromorphic homogeneous solution, which must be zero. Hence $`U \lambda`$ belongs to $`K^n`$, proving $`L_T=L`$.

Choose constant column coordinates for which a basis of $`L`$ occupies the last $`r-s`$ columns. Those columns are fixed boundary vectors. On the other $`s`$ columns the translation kernel is the full additive group of $`n`$ by $`s`$ matrices. A polynomial relation over $`K`$ therefore vanishes on the whole affine space of these $`ns`$ coordinates and is zero. More explicitly, if $`P(U)=0`$, applying translations gives $`P(U+YZ)=0`$ for every constant matrix $`Z`$ in the appropriate translation space. Since $`Y`$ is invertible and the constant field is infinite and algebraically closed, this forces the polynomial on the remaining coordinates to vanish identically. The only relations are the displayed boundary-affine linear relations. This proves (3.2) and (3.3). □

### A sufficient residue test

Suppose a chosen local frame has

```math
A(z)=\frac{R}{z-z_0}+C(z),
```

where $`C(z)`$ is holomorphic at $`z_0`$ and $`R`$ has no integral eigenvalue. Then there is no nonzero meromorphic homogeneous solution. Indeed, its first Laurent term would have the form

```math
H(z)=(z-z_0)^m(v_0+O(z-z_0)),\quad m\in\mathbb Z,\quad v_0\ne0,
```

and substitution would give $`(mI-R)v_0=0`$, a contradiction.

This residue test is sufficient, not the definition of the hypothesis. The weighted calculation in Section 5 establishes the no-meromorphic-solution property even when the initially displayed connection has higher poles and has not been put into a Fuchsian frame.

## 4. A weaker local condition still rules out nonlinear column relations

Let $`h`$ be the dimension over $`C`$ of the space of homogeneous solution vectors meromorphic at $`z_0`$. This is at most $`n`$.

**Theorem 4.1.** In the setup of Section 2, assume $`h\lt n`$. Then the ideal and transcendence-degree conclusions (3.2) and (3.3) still hold. Full translations on all independent column classes need not hold.

More precisely, in (2.1), set $`k = \mathrm{rank} C`$. Then

```math
k\le h\lt n,\qquad s=w+k,
\qquad \dim T=nw,
\qquad \mathrm{trdeg}_K K(U)=n(w+k)=ns.
\tag{4.1}
```

**Proof.** The columns of $`YC=U_{\mathrm{pass}}-a`$ are meromorphic homogeneous solutions, so $`\mathrm{rank} C \le h`$. Constant column operations on the passive block reduce its constant dependencies, leaving $`k`$ independent homogeneous columns and boundary-valued columns.

There are no additional boundary-valued constant combinations among those $`k`$ homogeneous columns. If $`Yc`$ belonged to $`K^n`$, it would be fixed by $`G`$, so $`gc=c`$ for every $`g`$ in $`G`$. The standard representation of $`\mathrm{SL}_n`$, with $`n\ge 2`$, has no nonzero invariant vector. Thus $`c=0`$. Also, no combination involving a nonzero active translation coordinate can be boundary-valued, because some translation moves it. Consequently $`s=w+k`$.

The $`\mathrm{SL}_n`$ orbit of an independent $`n`$ by $`k`$ constant matrix, with $`k\lt n`$, is the set of all rank-$`k`$ matrices and is Zariski dense in affine $`nk`$-space. To see this, extend each independent $`k`$-tuple to a basis and rescale an unused basis vector to make the change-of-basis determinant equal to one. This is the rectangular orbit calculation in the multicolumn candidate, `prop:rectangular`.

For every homogeneous group action on the passive columns, the translation kernel independently fills all $`nw`$ active coordinates. Therefore the joint orbit is dense in affine $`n(w+k)`$-space after the boundary-valued constant combinations have been imposed. The same polynomial argument as in Theorem 3.1 proves that the remaining relative ideal is zero. □

### What this does and does not say about determinants

The distinction is precise:

- If $`h=0`$, every independent actual chain class contributes a full $`n`$-dimensional translation direction.
- If $`0\lt h\lt n`$, some freedom can instead come from a rectangular homogeneous orbit, but there are still no additional nonlinear relative relations.
- A residual full-rank square homogeneous block requires at least $`n`$ meromorphic homogeneous solutions at the chosen local point. Only then can the special-linear determinant obstruction become relevant. Even in that case the actual homogeneous group and determinant character must be computed; the existence of a square block alone is not a determinant-normalization theorem.

These are statements about one common homogeneous block. Several nonisomorphic blocks require their joint group, translation structure, and characters to be analyzed rather than replaced by an independent product without proof.

## 5. Weighted scaling: an ordinary system after a ramified gauge

The following local calculation does not assume coprimality, Morse critical points, or a special-linear Galois group.

Fix integers $`a,b\ge 2`$ and nonzero complex numbers $`\alpha,\beta`$. Put $`D=ab`$ and consider

```math
q(x,y)=\alpha x^a+\beta y^b+
\sum_{bu+av\lt D}c_{uv}x^u y^v.
\tag{5.1}
```

The lower weighted part is a finite polynomial. Let

```math
\mu=(a-1)(b-1),\qquad
\mathcal B=\{x^iy^j:0\le i\lt a-1,\ 0\le j\lt b-1\}.
```

Use the homogeneous twisted cohomology at exponential parameter $`z`$, with operators

```math
\partial_x+zq_x,\qquad\partial_y+zq_y.
```

The usual weighted reduction gives its basis $`\mathcal B`$ over $`C(z)`$. Let $`A(z)`$ be the coefficient matrix defined by reducing multiplication by $`q`$ in this basis, so homogeneous period columns satisfy $`U'=A(z)U`$.

Set

```math
z=t^D,\qquad X=t^b x,\qquad Y=t^a y,
```

and define

```math
Q_t(X,Y)=t^D q(t^{-b}X,t^{-a}Y)
=\alpha X^a+\beta Y^b+
\sum_{bu+av\lt D}c_{uv}t^{D-bu-av}X^uY^v.
\tag{5.2}
```

Every lower-term power of $`t`$ is positive. The top weighted coefficients remain the fixed units $`\alpha,\beta`$.

### Lemma 5.1: the integral local basis

Over $`R=C[[t]]`$, the quotient

```math
H_t=
R[X,Y]/\bigl((\partial_X+Q_{t,X})R[X,Y]+(\partial_Y+Q_{t,Y})R[X,Y]\bigr)
```

is free on

```math
\widehat m_{ij}=X^iY^j,
\qquad0\le i\lt a-1,\quad0\le j\lt b-1.
\tag{5.3}
```

Here the denominator is a sum of images of linear operators, not an ideal of the polynomial ring.

**Proof.** Assign $`X,Y`$ weights $`b,a`$. Reduction of a monomial divisible by $`X^{a-1}`$ or $`Y^{b-1}`$ uses the leading terms $`a \alpha X^{a-1}`$ or $`b \beta Y^{b-1}`$. Every other term, including the derivative term, has strictly lower weight. The reduction terminates and divides only by $`a \alpha`$ and $`b \beta`$, both units of $`R`$. This proves spanning.

For independence, suppose a combination of basis monomials is $`L_XP+L_YQ`$, where $`L_X=\partial_X+Q_{t,X}`$ and $`L_Y=\partial_Y+Q_{t,Y}`$. Choose such a representation minimizing

```math
\max\{\mathrm{wt}P+D-b,\mathrm{wt}Q+D-a\}.
```

The leading terms from the operators lie in the monomial span of $`(X^{a-1},Y^{b-1})`$, disjoint from the normal basis. They therefore cancel. Since these two monomials form a regular sequence, their leading syzygy is

```math
(P_{\mathrm{top}},Q_{\mathrm{top}})
=(b\beta Y^{b-1}H,-a\alpha X^{a-1}H).
```

Replace $`(P,Q)`$ by $`(P-L_YH,Q+L_XH)`$. The operators commute, so their combined image is unchanged, while the maximal weight decreases. This contradicts minimality unless the normal combination is zero. Thus the displayed basis is free. □

The operator $`\partial_t+\partial_t Q_t`$ commutes with the spatial twisted operators and induces a connection on $`H_t`$. Reducing $`(\partial_t Q_t)\widehat m_{ij}`$ in (5.3) gives a matrix

```math
B(t)\in M_\mu(\mathbb C[t]).
\tag{5.4}
```

Polynomial, rather than only formal power-series, coefficients follow because the input is polynomial and each finite reduction divides only by the fixed leading units. In particular this new system is ordinary at $`t=0`$.

### Lemma 5.2: compatibility by Euler–Stokes

Put

```math
d_{ij}=b(i+1)+a(j+1),\qquad
T(t)=\mathrm{diag}(t^{d_{ij}}).
\tag{5.5}
```

If $`U(z)`$ solves the original homogeneous system, then

```math
H(t)=T(t)U(t^D)
```

solves the ordinary system $`H'=B(t)H`$.

**Proof.** Differentiating (5.2) gives the exact weighted Euler identity

```math
t\partial_tQ_t=DQ_t-bXQ_{t,X}-aYQ_{t,Y}.
```

For the basis monomial $`m=X^iY^j`$, the exact twisted derivatives $`L_X(Xm)`$ and $`L_Y(Ym)`$ give

```math
[XQ_{t,X}m]=-(i+1)[m],\qquad
[YQ_{t,Y}m]=-(j+1)[m].
```

Hence

```math
t[(\partial_tQ_t)m]=D[Q_tm]+d_{ij}[m].
\tag{5.6}
```

The spatial change of coordinates sends the old basis two-form to

```math
x^iy^j\,dx\wedge dy
=t^{-d_{ij}}X^iY^j\,dX\wedge dY.
```

It follows, using multiplication by $`q=t^{-D}Q_t`$, that the multiplication matrix for $`Q_t`$ is $`t^D T(t) A(t^D) T(t)^{-1}`$. Equation (5.6) is therefore the matrix identity

```math
B(t)=\frac{\mathrm{diag}(d_{ij})}{t}
+D t^{D-1}T(t)A(t^D)T(t)^{-1}.
\tag{5.7}
```

Differentiating $`H=T U(t^D)`$ now gives $`H'=B H`$. Thus no unproved normalization of a homogeneous solution is needed. □

### Corollary 5.3: coprime weights exclude every Laurent solution

If $`\gcd(a,b)=1`$, the original homogeneous system has no nonzero formal Laurent solution in $`C((z))^{\mu}`$. In particular, it has no nonzero meromorphic solution at zero.

**Proof.** A Laurent solution $`U`$ would give a Laurent solution $`H`$ of an ordinary system. Such an $`H`$ is holomorphic: a negative lowest order is incompatible with $`H'=BH`$ and $`B`$ holomorphic. A nonzero ordinary solution has a nonzero initial vector.

Each component $`H_{ij}=t^{d_{ij}} U_{ij}(t^D)`$ has powers congruent to $`d_{ij}`$ modulo $`D`$. None of these congruence classes is zero when $`a,b`$ are coprime. Indeed, $`0\lt d_{ij}\lt 2D`$, so divisibility by $`D`$ would require

```math
\frac{i+1}{a}+\frac{j+1}{b}=1.
```

Reduction of $`b(i+1)+a(j+1)=ab`$ modulo $`a`$ would then force $`a`$ to divide $`i+1`$, although $`1\le i+1\lt a`$. Therefore each holomorphic component of $`H`$ has zero constant term. Ordinary uniqueness gives $`H=0`$, a contradiction. □

This result applies to every lower weighted deformation (5.1). It does not require the initially displayed $`A(z)`$ to have only a simple pole at zero.

## 6. Exact local spectrum and the noncoprime count

The same calculation determines the local meromorphic homogeneous space without assuming coprimality.

**Theorem 6.1.** For (5.1), local monodromy at zero is diagonalizable, with eigenvalues

```math
\exp\left(-2\pi i\left(\frac{i+1}{a}+\frac{j+1}{b}\right)\right),
\qquad0\le i\lt a-1,\quad0\le j\lt b-1.
\tag{6.1}
```

The dimension of the meromorphic homogeneous solution space is

```math
h=\gcd(a,b)-1.
\tag{6.2}
```

**Proof.** Choose a primitive $`D`$-th root of unity $`\zeta`$ and set $`S=\mathrm{diag}(\zeta^{d_{ij}})`$. Equation (5.7) gives

```math
B(\zeta t)=\zeta^{-1}S B(t)S^{-1}.
```

Thus the operator

```math
\mathcal D H(t)=S^{-1}H(\zeta t)
```

preserves the solution space of the ordinary system. Evaluation at zero identifies that space with $`C^{\mu}`$, and under this identification $`\mathcal D`$ acts by the diagonal matrix $`S^{-1}`$. It is precisely the one-turn local continuation of $`U=T^{-1}H`$ expressed on the ramified cover. This proves (6.1), including diagonalizability.

A solution descends to a meromorphic vector in $`z`$ exactly when $`\mathcal D H=H`$. In that case $`H_{ij}`$ has powers congruent to $`d_{ij}`$ modulo $`D`$, so dividing by $`t^{d_{ij}}`$ gives a convergent Laurent series in $`t^D=z`$. Conversely any meromorphic solution gives this invariance. The dimension is therefore the number of indices for which $`D`$ divides $`d_{ij}`$.

Writing $`g=\gcd(a,b)`$, the equation

```math
b(i+1)+a(j+1)=ab
```

has exactly the solutions

```math
i+1=\frac{a}{g}k,\qquad
j+1=\frac{b}{g}(g-k),\qquad 1\le k\le g-1.
```

This gives (6.2). □

The residue classes modulo integers are consequently

```math
-\frac{i+1}{a}-\frac{j+1}{b}\pmod{\mathbb Z}.
```

A rational meromorphic change of frame can shift residue representatives by integers. This note does not assert that every displayed monomial-basis matrix has these literal diagonal entries or only a simple pole. The ramified ordinary model above proves the invariant local statement directly.

If $`\mu=(a-1)(b-1)\ge 2`$, then

```math
\gcd(a,b)-1\lt \mu.
\tag{6.3}
```

Indeed $`\gcd(a,b)-1\le \min(a,b)-1`$, and the product $`(a-1)(b-1)`$ is strictly larger except for $`a=b=2`$, where $`\mu=1`$. Therefore Theorem 4.1 applies to any rank-at-least-two weighted example for which the actual homogeneous group contains $`\mathrm{SL}_\mu`$ over the chosen boundary field. For coprime weights, Theorem 3.1 gives the stronger full-translation conclusion.

For noncoprime weights this is an implication with a genuine separate group hypothesis. The weighted local calculation by itself does not establish irreducibility, the special-linear group, or its survival under boundary extension.

## 7. Arithmetic specialization: degree first, generators with descent

The functional theorems above are over the actual complex boundary field. Arithmetic conclusions need an actual algebraic-coefficient E-function realization.

Let $`k=\overline{\mathbb Q}`$, let $`B=(B_1,\ldots ,B_m)`$ be a finite actual boundary vector, and suppose the combined vector $`(B,U)`$ consists of E-functions with algebraic Taylor coefficients. Assume that:

1. $`B`$ is a closed homogeneous differential system over $`k(z)`$;
2. $`(B,U)`$ is also a closed homogeneous differential system over $`k(z)`$, after adjoining $`1`$ if needed;
3. $`\xi`$ is a nonzero algebraic point ordinary for both displayed systems.

Put

```math
K_0=k(z)(B),\qquad K_{\partial,\xi}=k(B(\xi)).
```

### Relative transcendence degree

Suppose Sections 3 or 4 give relative functional degree $`ns`$ after extending the constants to $`C`$. The same relative degree holds over $`K_0`$.

For completeness, the required constant-field descent of transcendence degree can be seen directly from the algebraic Taylor coefficients. For a fixed finite collection of monomials in $`z,B,U`$, a polynomial relation is an infinite homogeneous linear system on finitely many coefficients; its matrix has entries in $`k`$. A finite subset of rows spans its row space. Its complex kernel is therefore obtained from its $`k`$-kernel by extension of scalars. Clearing rational-function denominators in $`z`$ gives the same statement for relations over $`C(z)`$ versus $`k(z)`$. Apply this to the boundary vector and the combined vector. Their generic transcendence degrees are unchanged by extension of constants.

Write $`d=\mathrm{trdeg}_{k(z)} K_0`$. The combined generic degree is $`d+ns`$. The ordinary-point Siegel–Shidlovskii theorem, in Beukers' formulation, applied separately to the boundary vector and to the combined vector gives value degrees $`d`$ and $`d+ns`$. Hence

```math
\mathrm{trdeg}_{K_{\partial,\xi}}
K_{\partial,\xi}(U(\xi))=ns.
\tag{7.1}
```

This argument does not require knowing $`d`$, or knowing all algebraic relations among boundary periods.

### Exact specialization of the linear generators

To specialize the explicit complex linear presentation coefficient by coefficient, provide a descent certificate: a basis of $`L`$ in $`k^r`$ and actual expressions

```math
a_j=U\lambda^{(j)}\in K_0^n.
\tag{7.2}
```

An arbitrary complex change of column coordinates should not silently be treated as an algebraic one. Equation (7.1) follows from the E-function hypotheses above; the coefficientwise presentation additionally uses (7.2), or a separately proved equivalent arithmetic descent theorem.

For compact entire columns, the actual functions $`a_j`$ in (7.2) are entire. Their expressions in boundary coordinates may have removable $`0/0`$ forms at $`\xi`$. Let

```math
R_\xi=\{g\in K_0:g\text{ is regular at }\xi\}.
```

This is the order-of-vanishing valuation ring, a discrete valuation ring with uniformizer $`z-\xi`$. Its residue field is exactly $`K_{\partial,\xi}`$. To check the nontrivial inclusion, write $`g=P(z,B)/Q(z,B)`$ after clearing coefficient denominators and let $`m=\mathrm{ord}_\xi Q`$. Regularity gives $`\mathrm{ord}_\xi P\ge m`$, and

```math
g(\xi)=\frac{P^{(m)}(\xi)}{Q^{(m)}(\xi)}.
```

Because the boundary system is ordinary at $`\xi`$, its derivatives there have values in $`K_{\partial,\xi}`$, so the quotient belongs to that field. Conversely every rational expression in $`B(\xi)`$ with nonzero denominator lifts to a regular boundary expression.

With (7.2), the boundary-affine linear presentation over $`R_\xi`$ has a polynomial quotient in $`ns`$ variables: a constant matrix in $`\mathrm{GL}_r(k)`$ puts the relations into solved column form, and all its nonzero constant determinants are units. This quotient is flat. The specialized relations are actual relations, and (7.1) rules out any additional polynomial relation among the remaining $`ns`$ coordinates. Thus the numerical relative ideal is generated by the specialized linear relations as well.

For the worked two-triangle example, $`L=0`$; no nontrivial column-coordinate descent is needed. The functional and numerical relative ideals are both zero.

## 8. How these results apply to the EIT program

For a finite family of compact polynomial chains with a phase of the coprime weighted class, the local obstruction is now supplied by Corollary 5.3. To apply Theorem 3.1, one still has to establish the following actual facts:

1. Derive the common system from polynomial Stokes certificates and use the prescribed chain normalizations.
2. Specify the actual field of all fixed faces used by the whole family.
3. Prove that the homogeneous group contains $`\mathrm{SL}_\mu`$ and still does so over that entire boundary field. Paper V's applicable Morse/root-separation and single-face exclusion criteria can supply this, but their hypotheses must be checked for the union.
4. Determine the constant relation space $`L`$. It is sufficient to detect every nonzero candidate combination modulo the finite boundary span and then use Paper V's actual one-column criterion to exclude membership in the boundary field.
5. For numerical conclusions, verify the finite closed E-function system and the ordinary-point conditions.

Once these points hold, every actual independent chain class contributes exactly $`\mu`$ algebraically independent coordinates over the boundary. There are no further relative polynomial relations to discover. This reduces the multichain problem to a concrete constant-column detection problem.

For noncoprime weighted phases, the local calculation gives $`h=\gcd(a,b)-1\lt \mu`$ when $`\mu\ge 2`$. Theorem 4.1 then supplies the same linear-generation conclusion if the homogeneous special-linear group and boundary survival have been established separately. The claim of full translations must not be carried over to this case without further work.

The two-triangle example has $`\mu=2`$, $`r=2`$, and $`s=2`$. Its minimum and saddle detectors rule out every nonzero constant combination, so it realizes degree four over the combined boundary field. The endpoint quadratic presentation is a separate exact presentation of actual boundary characters; it does not manufacture a determinant relation between these freely varying interior columns.

## 9. Limits, next questions, and proof status

### More columns than the homogeneous rank

There is no abstract cap $`r\le n`$ in Theorem 3.1. If $`r`$ actual column classes are independent modulo the chosen boundary field, the relative degree is $`nr`$. The additional freedom can come from independent affine extensions of the same homogeneous module.

This is not a construction of arbitrary-size compact EIT families. A fixed finite boundary geometry can bound the number of independent relative chain classes. Adding chains also enlarges the boundary field; one-column independence over each smaller field does not prove independence over the union.

In particular, literal equality of oriented boundaries is not the intended meaning of a common boundary system. If two compact chains in affine space have the same boundary, their difference is a compact closed chain, and the entire holomorphic top forms being integrated are exact on affine space. Their period columns coincide. A common boundary system means the specified union of face data for possibly different boundaries.

### Useful next targets

- Give a family with three or more compact chains and a finite full-rank matrix of actual asymptotic or monodromy detectors.
- Integrate the weighted local proof with the current Paper V hypotheses, keeping group survival and chain detection explicit.
- Apply the $`h\lt n`$ result to the separately established rank-three noncoprime example, distinguishing affine translation directions from residual rectangular homogeneous directions.
- Provide an arithmetic descent certificate for constant boundary relations when $`L`$ is nonzero; retain (7.1) as the unconditional conclusion under the stated closed E-function hypotheses.
- Use exact low-degree boundary presentations only through verified ring isomorphisms and actual units. Such a presentation can simplify computation and local verification, but does not by itself improve height bounds, denominator growth, or effective transcendence constants.

### Remaining verification boundary

The weighted normal-form, scaling, local spectrum, and affine orbit arguments are written out above; their independent review remains pending. Their general EIT applications are conditional on the actual homogeneous-group and boundary-exclusion results and on detection of the chosen chain combinations. This note does not independently re-audit all of Paper V, prove arithmetic column descent in full generality, or construct arbitrarily large independent compact-chain families.

For release, the new generalizations should receive a separate mathematical review, with particular attention to the coefficient-module convention, the passage to the actual boundary field, and the scope of any chosen arithmetic descent certificate. They should remain research material until that review is complete.
