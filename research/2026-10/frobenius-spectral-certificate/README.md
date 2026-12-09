# Frobenius spectral rigidity and a second elliptic-triangle certificate

This October working note treats the finite-free twisted quotient in positive characteristic and the second barycentric coordinate on the triangle of [Paper VI](../../../papers/06-exponential-factorial-moments/exponential-factorial-moments.tex). The triangle has vertices $(-1/2,-1),(1/2,0),(-1/2,1)$. The finite-field determinant is a polynomial identity. Passage to a nonzero numerical integral uses Paper V's scalar comparison in its stated setting. The factorial-moment corollary also uses Paper VI's radial theorem. General FC(n) remains open.

The operator proof uses the characteristic-$p$ identity for a derivation plus multiplication. Since all eigenvalues are algebraic over the constant field, the characteristic coefficients belong to the intersection of its algebraic closure with $k[h]$, which is $k$. Evaluation at $h=0$ therefore determines the whole polynomial.

Install SymPy and run `python3 verify.py` here. The checker works symbolically over the polynomial ring in the step parameter over the field of five elements. It independently reduces binomial powers of the barycentric coordinate.

## 1. A general Frobenius theorem for twisted quotients

Let $k$ be a field of characteristic $p>0$, and let

$$
q\in k[x_1,\ldots,x_d].
$$

Introduce the twisted differential operators

$$
D_i=h\partial_{x_i}+\partial_{x_i}q
$$

and the additive quotient

$$
M_h=
\frac{k[h,x_1,\ldots,x_d]}
{\sum_{i=1}^d D_i(k[h,x_1,\ldots,x_d])}.
$$

Assume $M_h$ is free of finite rank $\mu$ over $k[h]$, with its specialization at $h=0$ identified with the Jacobian algebra

$$
J_q=
\frac{k[x_1,\ldots,x_d]}
{(\partial_{x_1}q,\ldots,\partial_{x_d}q)}.
$$

For any polynomial $u$, multiplication by $u^p$ preserves the subspace of twisted derivatives, because

$$
D_i(u^pf)=u^pD_i(f).
$$

Hence it induces a linear endomorphism $T_{u^p}$ of $M_h$.

### Theorem: Frobenius spectral rigidity

Under these hypotheses,

$$
\boxed{
\det(TI-T_{u^p})
=
\det(TI-m_u\mid J_q)^{(p)},
}
$$

where the superscript $(p)$ means raising the coefficients of the characteristic polynomial to their $p$\-th powers.

In particular,

$$
\boxed{
\det T_{u^p}
=
\operatorname{Norm}_{J_q/k}(u)^p,
}
$$

which is **independent of $h$**.

### Proof

In characteristic $p$, the Jacobson identity gives

$$
D_i^p=(\partial_{x_i}q)^p
$$

as operators on the polynomial ring. Indeed, the terms involving $\partial_{x_i}^p$ and $\partial_{x_i}^pq$ vanish.

Since $D_i^p$ maps into the image of $D_i$, multiplication by $(\partial_{x_i}q)^p$ acts as zero on $M_h$.

Let $C(T)$ be the characteristic polynomial of multiplication by $u$ on $J_q$. Cayley–Hamilton gives

$$
C(u)\in(\partial_{x_1}q,\ldots,\partial_{x_d}q).
$$

Taking $p$\-th powers,

$$
C(u)^p\in
((\partial_{x_1}q)^p,\ldots,(\partial_{x_d}q)^p).
$$

In the representation of $C(u)^p$ by the gradient powers, all polynomial multipliers can be chosen as $p$th powers by Frobenius. These multipliers commute with every twisted derivative, so they descend to the additive quotient. Consequently,

$$
C^{(p)}(T_{u^p})=0.
$$

The characteristic polynomial of $T_{u^p}$ has coefficients in $k[h]$. Every eigenvalue, over an algebraic closure, must be among the finitely many roots of the fixed polynomial $C^{(p)}$. Its characteristic polynomial therefore cannot vary with $h$.

Specializing at $h=0$ identifies $T_{u^p}$ with multiplication by $u^p$ on $J_q$, whose characteristic polynomial is precisely $C^{(p)}$. This proves the theorem.

**This provides a structural explanation for the constant determinant in our characteristic-five elliptic certificate.** It applies in any number of variables whenever the requisite free twisted quotient exists.

## 2. A second characteristic-five certificate for our elliptic family

New explicit calculation, using the hypotheses of EIT Paper V

Recall the elliptic phase and triangle from :

$$
q(X,Y)=Y^2-X^3+3X,
$$

with vertices

$$
(-\tfrac12,-1),\quad
(\tfrac12,0),\quad
(-\tfrac12,1).
$$

Our existing certificate uses the barycentric coordinate

$$
\ell=\frac{1-2X-2Y}{4}.
$$

Consider instead the barycentric coordinate corresponding to the second vertex:

$$
\boxed{u=X+\frac12.}
$$

The twisted quotient has basis $1,X$, with reduction rules

$$
[X^r]=[X^{r-2}]
+\frac{h(r-2)}3[X^{r-3}],
\qquad [Y]=0.
$$

Work modulo $5$.

### Exact calculation

Writing $[u^r]=a_r(h)+b_r(h)X$, the first five remainder vectors are

$$
\begin{aligned}
v_0&=(1,0),\\
v_1&=(-2,1),\\
v_2&=(0,1),\\
v_3&=(1+2h,-2),\\
v_4&=(1-h,-h).
\end{aligned}
$$

Every vector is nonzero for every $h\in\overline{\mathbb F}_5$.

Multiplication by $u^5$ induces

$$
A(h)=
\begin{pmatrix}
3-2h&1+h^2\\
1&3+2h
\end{pmatrix}
$$

and

$$
\boxed{\det A(h)=3\pmod5.}
$$

Our general theorem explains this immediately. The Jacobian algebra is

$$
J_q=\mathbb F_5[X]/(X^2-1),
$$

so

$$
\operatorname{Norm}_{J_q}(u)
=
\left(\frac32\right)\left(-\frac12\right)
=-\frac34\equiv3\pmod5.
$$

Thus $A(h)$ is invertible for every $h$.

Writing $k=5b+r$, $0\le r<5$,

$$
v_k(h)=A(h)^b v_r(h)\ne0.
$$

We have proved a second **uniform all-exponent nonexactness certificate**, distinct from the one already in Paper VI.

### Consequence for exponential integrals

The scalar comparison theorem of Paper V now gives

$$
\boxed{
\int_T
\left(X+\frac12\right)^k
e^{\xi(Y^2-X^3+3X)}
\,dX\,dY\ne0
}
$$

for every $k\ge0$, provided $\xi\ne0$ is algebraic and there is a place above $5$ with $v(\xi)\le0$.

The same theorem was used in Paper VI to turn its original nonzero twisted remainder into a nonzero numerical period. Thus this consequence depends on that existing, still-unrefereed comparison theorem, but not on a new comparison conjecture.

## 3. A new flat-top FC(n) family

We can now turn the second barycentric certificate into a family of factorial-conjecture results.

For $n\ge3$, put

$$
S=x_1+\cdots+x_n,\qquad
B=x_2+\cdots+x_{n-1}
$$

and define the homogeneous cubic

$$
\boxed{
H'_n=
S(x_n-x_1)^2
-\left(B-\frac S2\right)^3
+3S^2\left(B-\frac S2\right).
}
$$

Consider, for $D\ge4$,

$$
\boxed{
f=S^D+D\xi S^{D-4}H'_n+R_{\le D-2},
}
$$

where $R_{\le D-2}$ is an arbitrary polynomial of degree at most $D-2$.

On the simplex $S=1$, the next-to-leading homogeneous component divided by $D$ becomes

$$
\xi q(X,Y),
$$

under the substitution

$$
X=B-\frac12,\qquad Y=x_n-x_1.
$$

The simplex coordinates are grouped at the second vertex, rather than the first vertex used in our existing family. Integrating out the other $n-3$ coordinates gives

$$
\int_{\Delta_{n-1}} e^{\xi q(X,Y)}\,dt
=
\frac1{2(n-3)!}
\int_T\left(X+\frac12\right)^{n-3}e^{\xi q(X,Y)}\,dX\,dY.
$$

By the certificate just proved, the right side is nonzero under the stated arithmetic condition on $\xi$.

Paper VI's radial theorem consequently yields

$$
\boxed{
\lim_{m\to\infty}
\frac{\mathcal L_n(f^m)}{\Gamma(Dm+n)}
\ne0.
}
$$

In fact, the limit is exactly the weighted elliptic integral above.

**Corollary.** Assuming the scalar comparison theorem of Paper V, every polynomial in this family has nonzero factorial moments for all sufficiently large $m$, whenever $\xi\in\overline{\mathbb Q}^{\times}$ is integral or a unit at some place above $5$ in the sense $v(\xi)\le0$.

In particular, $\xi=101i$ works.

For $n=3$, this construction is equivalent to our original elliptic phase under a permutation of the simplex coordinates. For $n\ge4$, the grouping of the simplex vertices is different, producing a distinct explicit family not obtained by merely permuting the original $x_i$.

The numerical period and factorial-moment conclusions have the same scalar comparison and radial-limit dependencies as the existing Paper VI family.

## 4. A reusable criterion for generating further FC(n) families

The preceding construction suggests a systematic process.

**Find a phase with a free twisted quotient.** Compute the Jacobian algebra $J_q$, ideally with small rank.

**Choose an arithmetic prime $p$.** For a proposed weight $u$, compute the Jacobian norm $\operatorname{Norm}_{J_q}(u)\bmod p$, using a resultant if convenient. A nonzero norm certifies the invertibility of the Frobenius action.

**Check only the first $p$ twisted remainders.** Their coordinate polynomials must have no common zero over the algebraic closure of the residue field.

**Establish actual-chain detection.** Use a scalar comparison theorem to convert nonzero twisted classes into nonzero numerical integrals, then apply the simplex radial limit.

The particularly useful simplification is that **the large Frobenius matrix determinant is replaced by a small Jacobian norm**.

There is an essential limitation: invertibility alone does not prove the required initial vectors nonzero. For example, with $q=x^2/2$ and $u=x+1$, the class of $u^2$ is $1-h$, which vanishes at $h=1$, despite $u$ being a unit in the Jacobian algebra.

That is why the finite initial-remainder test cannot be discarded.

The companion [Hasse-jet argument](hasse-jets.md) proves a divisibility bound for divided powers and records the multivariable suggestion. Run `python3 check_hasse_jets.py` to check coefficients by direct integer expansion.
