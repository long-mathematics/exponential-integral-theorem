# Paper VI research update, December 1, 2026

## Coupled angular phases

Van Rijn's working note gives the product of any number of uniform angular coordinates, its transcendental period at every nonzero algebraic scale, and an explicit family of factorial examples. Its block theorem also treats polynomial markers and positive real Gamma shapes. The note credits Paper VI for the underlying block limit. The manuscript revision treats integer powers in each angular coordinate, including repeated powers, using partial fractions of the Taylor coefficients and Beukers' linear lifting theorem. The proof also determines every algebraic linear relation at a common nonzero algebraic scale from a rational-function identity. For example the tuples $(n,n)$ for $n\ge2$ give linearly independent values there, since their rational functions have distinct double poles. Applied to that factorial family, Paper VI's specialization lemma upgrades infinitely many nonzero moments at complex scales to finitely many zero moments for each fixed member. The proof uses unmarked factorial moments in pairs of variables. [Van Rijn's working note](https://github.com/royvanrijn/jacobian-research/blob/7a7cac7f729f8b9fab4c98101a037ace62bd0c66/research/factorial/image-rigidity/COUPLED_BLOCK_PERIODS.tex) · [Beukers](https://arxiv.org/abs/math/0405549) · [Matched manuscript](../../papers/06-exponential-factorial-moments/exponential-factorial-moments.tex)

## A second application of the series

For a Dirichlet vector with positive integer shapes of total weight $N$, van Rijn treats a nonconstant algebraic affine coordinate $L$. If $p$ has algebraic coefficients and degree at least $N$, his application of Paper II proves that the expectation of $e^{p(L)}$ is transcendental. The divided-difference formula writes it as a sum of line integrals with polynomial amplitudes of degree at most $N-2$. They are in the reduced range of Paper II. Its linear transfer and the unit mass at scale zero give the conclusion, also for repeated nodes. Van Rijn separately proves nonvanishing for arbitrary algebraic affine phases by residues and Lindemann–Weierstrass. A nonconstant affine phase can have an algebraic value, as shown by the nodes $(0,1,1)$ with coordinate simplex measure. Both results give precise cases of the simplex candidate and explicit nonzero radial limits in Paper VI. [Degree bound and Paper II application](https://github.com/royvanrijn/jacobian-research/blob/7a7cac7f729f8b9fab4c98101a037ace62bd0c66/research/factorial/image-rigidity/EIT_KONTSEVICH_ZAGIER_AUDIT.md#high-degree-phases-in-one-affine-angular-coordinate) · [Pencils and the affine residue argument](https://github.com/royvanrijn/jacobian-research/blob/7a7cac7f729f8b9fab4c98101a037ace62bd0c66/research/factorial/image-rigidity/SIMPLEX_PENCILS_AND_AFFINE_LIMITS.tex) · [Paper II](https://hexagonmath.org/2611.00737v1)

## What Furter rigidity gives for a radial period

Let $F(x)=(\prod_{i=1}^d x_i)\sum_{i=1}^d\mu_i x_i$, with $s>0$ nonzero $\mu_i$, and let $`P(z)=\int_{\Delta_{d-1}}e^{zF(t)}\,dt`$. This is precisely the leading radial period in Paper VI for $S^{d+2}+(d+2)zF(x)$. By homogeneity and radial integration,
```math
  P^{(k)}(0)=\frac{\mathcal L_d(F^k)}{\Gamma((d+1)k+d)} .
```
The Furter theorem in Barez's preprint, through Edo and van den Essen's equivalence, implies a nonzero Taylor coefficient in every $s$ consecutive positive degrees of $P$. For $d=2$ and $(\mu_1,\mu_2)=(1,-1)$, swapping the two coordinates kills all odd coefficients, while the positive even powers have positive integrals. Thus the two-coefficient bound is attained. This conclusion concerns derivatives at zero. Deciding whether $P(\xi)$ vanishes at a prescribed nonzero algebraic scale in general dimension requires an additional value theorem. For example the elementary $E$-function $(1-z)e^z$ has only one zero Taylor coefficient and still vanishes at $1$. Barez already proves the contact bound sharp for every pair of degrees. [Barez, Theorem 1.2 and Corollary 8.2](https://hexagonmath.org/pdf/2611.01318v1) · [Edo and van den Essen, Theorem 2.25](https://arxiv.org/abs/1304.3956v2)

## Values for the symmetric member of the rigidity family

When all $\mu_i=1$, the preceding phase on the simplex is $t_1\cdots t_d$. For every $d\ge2$ put
```math
 B_d(z)=\int_{\Delta_{d-1}} e^{z t_1\cdots t_d}\,dt .
```
For each nonzero algebraic $\xi$, the $d$ numbers
```math
 1,\ B_d(\xi),\ B_d'(\xi),\ldots,B_d^{(d-2)}(\xi)
```
are linearly independent over $\overline{\mathbb Q}$. In particular this phase gives a transcendental simplex period in every positive dimension, including purely imaginary algebraic scales. It uses all $d-1$ affine coordinates. Indeed a tangent translation vector $v$ preserving the phase would have $\sum_i v_i\prod_{j\ne i}t_j=0$ on the simplex. Restriction to the relative interior of each facet forces its corresponding $v_i=0$.

Here the value statement comes from the coefficient recurrence and linear lifting. Write $g_k=[z^k]B_d=(k!)^{d-1}/(dk+d-1)!$ by the Dirichlet integral. With $r=d-1$, $P(x)=\prod_{j=1}^{r}(x+j/d)$, and $`\theta=z\,d/dz`$, the exact coefficient ratio gives
```math
 P(k)g_k=d^{-d}k^{d-2}g_{k-1}\quad(k\ge1),\qquad
 \big[P(\theta)-d^{-d}z(\theta+1)^{d-2}\big]B_d=P(0)g_0 .
```
Thus $1,B_d,\theta B_d,\ldots,\theta^{r-1}B_d$ form a first-order linear system over $\mathbb Q(z)$ with only possible finite pole zero. These are $E$-functions. For example the simplex substitution $`t_i=u_i\prod_{j\lt i}(1-u_j)`$, $`1\le i\lt d`$, writes $k!g_k$ as an integral of an integer polynomial on the unit cube with each variable of degree less than $d(k+1)$. A common denominator through order $N$ divides $`\mathrm{lcm}(1,\ldots,d(N+1))^{d-1}`$, and the normalized Taylor coefficients $k!g_k$ are bounded by the volume of the simplex. Euler differentiation preserves the $E$-function estimates.

To check independence over $\mathbb C(z)$, a dependence after clearing denominators would give $\sum_{\ell=0}^L z^\ell A_\ell(\theta)B_d=C(z)$ with $A_\ell,C$ polynomials, $`\deg A_\ell\lt r`$, and some $A_\ell\ne0$. Divide by the smallest occurring power of $z$. This still leaves a polynomial on the right since the left Taylor series was divisible by that power, and now $A_0\ne0$. Equating coefficients at large integer $k$ and dividing by $g_k$ gives the rational identity
```math
 A_0(k)+\sum_{\ell=1}^L A_\ell(k-\ell)\,d^{d\ell}
 \prod_{i=0}^{\ell-1}\frac{P(k-i)}{(k-i)^{d-2}}=0 .
```
At each of the $r$ distinct noninteger roots $-j/d$ of $P$, every summand with $\ell>0$ vanishes and its denominator is nonzero. Hence $P$ divides $A_0$, contradicting its degree. Beukers' Theorem 3.2 now gives independence at $\xi$. The triangular change from Euler to ordinary derivatives is invertible there. This is a value theorem for the symmetric member; Furter rigidity supplies the coefficient-window theorem for arbitrary $\mu$. [Beukers](https://arxiv.org/abs/math/0405549) · [Simplex candidate and its phase-dimension question](../candidates/2026-10-10-simplex-program/simplex-exponential-periods.tex)

The revised manuscript gives a stronger conclusion from Salikhov’s Theorem 1. For the phase $(t_1\cdots t_d)^q$ with integer $q\ge1$, the derivatives of orders $0$ through $q(d-1)-1$ are algebraically independent at each nonzero algebraic scale. The elementary recurrence above supplies the linear statement for $q=1$. [Salikhov, pp. 203–204](https://doi.org/10.1070/SM1991v069n01ABEH002113) · [Paper VI](../../papers/06-exponential-factorial-moments/exponential-factorial-moments.tex)
