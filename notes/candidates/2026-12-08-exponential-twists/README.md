# Exponential twists of compact periods

*Research note, December 8, 2026.* These are consequences of the stated results in [Paper I](https://hexagonmath.org/2611.00736v1), [Paper II](https://hexagonmath.org/2611.00737v1) and [Paper V v3](https://hexagonmath.org/2612.00057v3). The six deposited manuscripts are unchanged.

A constant shift of the phase settles a logarithm question on the line. In the two-polygon example, commutators preserve the full translation group after adjoining arbitrary exponential functions. We also determine how far the vertex exponentials can be included in a polynomial measure without losing any monomials.

## 1. Logarithms on the line

Write $`k=\overline{\mathbb Q}`$. Let $`q\in k[x]`$ be nonconstant and $`A,B\in k`$ distinct. Put

```math
F(z)=\frac{1}{B-A}\int_A^B e^{zq(x)}\,dx.
```

**Claim.** For every $`\alpha\in k^\times`$, the number $`F(\alpha)`$ is nonzero and every complex logarithm of it is transcendental. For real data the real logarithm has no exceptional nonzero real algebraic argument. The real logarithm at zero vanishes since $F(0)=1$.

**Proof.** For every $`\beta\in k`$, the phase $`\alpha q-\beta`$ is nonconstant. Its integral function takes the value $`B-A\ne0`$ at zero. By Paper I's algebraic-value rigidity theorem, its value $`(B-A)e^{-\beta}F(\alpha)`$ at one is transcendental. Thus $`F(\alpha)`$ cannot be zero or even a nonzero algebraic multiple of $`e^\beta`$. Any algebraic logarithm would give precisely such an equality. This covers linear phases and complex endpoints.

**Polynomial amplitudes.** For $`p=\alpha q`$ of degree at least two, write $`r=R'+p'R+s`$ with $`r,R,s\in k[x]`$ and $`\deg s\le\deg p-2`$. For an algebraic degree-zero boundary $`\Delta=\sum_a d_a[a]`$ define $`c_\lambda=\sum_{p(a)=\lambda}d_aR(a)`$. Then for $`\beta\in k`$ and $`u\in k^\times`$,

```math
\int_\Gamma r(x)e^{p(x)}\,dx=u e^\beta
\quad\Longleftrightarrow\quad
\int_\Gamma s(x)e^{z p(x)}\,dx\equiv0
\quad\text{and}\quad
c_\lambda=u\,\mathbf{1}_{\lambda=\beta}\quad(\lambda\in k),
```

where $`\partial\Gamma=\Delta`$. Integrate the twisted derivative, collect equal exponents including $`\beta`$, and apply Paper II's transfer and separation theorem to the reduced integral and the distinct exponential terms. Conversely, substitution gives the equality. For a linear phase the same criterion holds with $`s=0`$ by triangular polynomial reduction and Lindemann–Weierstrass. The amplitude restriction in the first claim matters. On $`[0,1]`$ we have $`\int_0^1 (1+2x^2)e^{x^2}\,dx=e`$ by differentiating $`x e^{x^2}`$.

## 2. The twelve moments over an enlarged field

Take the rank-six phase and two polygons from [Paper V, Theorem 13.1](../../../papers/05-polynomial-flags/polynomial-flag-exponential-periods.tex).

```math
\begin{aligned}
q&=x^4+y^3+xy-y,\\[2pt]
D&=\mathrm{conv}\{(0,-1),(1,-1),(1/2,0)\},\\[2pt]
R&=[-29/50,-11/20]\times[71/100,37/50].
\end{aligned}
```

Let $`U`$ have two columns, each consisting of the six integrals of $`m e^{zq}\,dx\,dy`$ over the corresponding polygon for $`m=1,x,x^2,y,xy,x^2y`$. Write $`B`$ for the seven-edge boundary vector specified in that theorem, including vertex exponentials, and $`K=\mathbb C(z)(B)`$.

**Claim.** The twelve entries of $`U`$ remain algebraically independent over $`K(e^{az}:a\in\mathbb C)`$. For every $`\xi\in k^\times`$, the twelve values remain algebraically independent over

```math
k(B(\xi),e^\beta:\beta\in k).
```

**Functional proof.** Use the group calculation in Theorem 13.1 and Lemma 13.2, including the proof of the latter. The rank bound on *each* of the seven edge blocks preserves $`\mathrm{SL}_6`$ over $`K`$. A nonzero rectangle coefficient is detected by the strict separated minimum. The remaining triangle combinations are detected by the saddle, whose value of degree six cannot be critical on a rational edge of degree at most four. The residue eigenvalues $`-(7,10,13,11,14,17)/12`$ exclude meromorphic homogeneous vectors. Together these give a Picard–Vessiot field $`L=K(Y,U)`$, with $`Y`$ a homogeneous fundamental matrix, whose group acts by

```math
Y\mapsto Yg,\qquad U\mapsto U+YC.
```

It contains every translation $`\tau_C=(I,C)`$ for a complex six-by-two matrix $`C`$, and the projection onto the homogeneous group contains $`-I\in\mathrm{SL}_6`$. Independence alone would not supply these group facts.

Adjoin finitely many $`e^{a_i z}`$ to $`L`$ in a common field of meromorphic germs at an ordinary point, using analytic branches of $`Y`$ there. The constants remain $`\mathbb C`$. The resulting extension over $`K`$ is Picard–Vessiot for the direct sum with the scalar equations $`y'=a_i y`$. Restriction to $`L`$ is onto by [Singer, Theorem 1.3.9(2)](https://arxiv.org/pdf/0712.4124#page=13). The action on the added exponentials is diagonal, so every commutator fixes them.

Choose $`\sigma`$ restricting to an element with $`g=-I`$, and lift any $`\tau_C`$. On $`L`$ the commutator of these lifts restricts to

```math
\sigma\tau_C\sigma^{-1}\tau_C^{-1}
=\tau_{-C}\tau_{-C}=\tau_{-2C}.
```

All translations therefore remain available while fixing every added exponential. A polynomial relation over the enlarged base would vanish at $`U+YC`$ for all constant $`C`$. Invertibility of $`Y`$ and the Zariski density of constant matrices force the polynomial to vanish identically. Any relation uses only finitely many exponentials.

**Specialization.** Given finitely many algebraic $`\beta_i`$, take $`a_i=\beta_i/\xi`$. Append these scalar equations both to the boundary system and to the combined system. Both are closed systems of E-functions over $`k(z)`$ with no finite pole outside zero. Their functional transcendence degrees over $`k(z)`$ differ by twelve, by the independence just proved over the larger complex base. Apply [Siegel–Shidlovskii as stated in Beukers, Theorem 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n1-p08.pdf#page=2) at the same ordinary point $`\xi`$ to both systems and subtract. This gives the claimed increment over the enlarged value field. Again pass to arbitrary sets by finite support. This does not adjoin arbitrary line periods or classify relations internal to the boundary field.

## 3. The first relation with the vertex exponentials

Fix $`\xi\in k^\times`$. The first two triangle vertices have phase zero, so omit their two constant coordinates. Take the remaining triangle vertex, followed by the rectangle vertices in order of increasing $`x`$, then increasing $`y`$. The five coordinates $`E_i=e^{\xi w_i/10^8}`$, indexed from zero, have integer weights

```math
w=(6250000,-65072404,-65081104,-65108275,-65026975).
```

**Claim.** Among the twelve moments and these five exponentials, there is no nonzero polynomial relation over $`k`$ of total degree at most 85. The space of relations through degree 86 is one-dimensional, generated by

```math
E_0^{10}E_3^{15}E_4^{61}-E_1^{36}E_2^{39}=0.
```

**Proof.** Collect monomials by their twelve interior exponents. Each resulting coefficient must vanish by Paper V's independence over the boundary field. For each such coefficient, collect vertex monomials by integer weight $`w\cdot m`$. Distinct weights give distinct algebraic exponents after multiplication by $`\xi/10^8`$, hence linearly independent exponentials over $`k`$ by Lindemann–Weierstrass. Thus the only relations are weight collisions within a fixed interior monomial.

After canceling common factors a collision is described by a nonzero integer vector $`a`$ with $`w\cdot a=0`$. Its degree is $`\max(\sum_i a_i^+,\sum_i a_i^-)`$, with $`a_i^\pm=\max(\pm a_i,0)`$. For degree at most 86 set $`A=a_1+a_2`$, $`B=a_3+a_4`$. All coordinates and both sums have absolute value at most 86. The equation becomes

```math
6250000 a_0=65072404 A+65026975 B+8700 a_2+81300 a_3.
```

Reduction modulo 25 forces $`25\mid A`$ and reduction modulo 4 forces $`4\mid B`$. Enumerate these two sums and $`a_2`$. The last two terms have absolute sum at most $`90000\cdot86`$, bounding the possible $`a_0`$. Exact division then determines $`a_3`$, and the two sums recover $`a_1,a_4`$. The [integer verifier](../../../scripts/check_exponential_twists.py) finds only $`\pm(10,-36,-39,15,61)`$ after testing the positive and negative parts separately and dropping zero. A second check loops over the full cube of three coefficients and solves the remaining congruence without the pair-sum restrictions. Both sides have weight $`-4880769600`$. No common factor or interior variable can be added in degree 86. This proves both assertions.

## 4. Polynomial lower bounds at rational scales

Now fix $`\xi\in\mathbb Q^\times`$ and $`\varepsilon>0`$. Let $`V`$ be either the twelve moments alone or the seventeen coordinates above. For every nonzero integer polynomial $`P`$ of total degree at most $`d`$, where $`d\ge1`$ in the first case and $`1\le d\le85`$ in the second,

```math
|P(V)|\ge c_{\xi,d,\varepsilon,V}\,H(P)^{-(N-1+\varepsilon)},
\qquad N=\binom{\#V+d}{d}.
```

Here $`H`$ is maximum absolute coefficient and $`c`$ is positive and independent of $`P`$. The constant monomial is included. The entries in the table are $`N-1`$.

| Degree bound | Twelve moments | With five vertex exponentials |
| ---: | ---: | ---: |
| 1 | 12 | 17 |
| 2 | 90 | 170 |
| 3 | 454 | 1139 |

Indeed the monomials are independent by Theorem 13.1 or Section 3. Rescale by $`z\mapsto \xi z`$ and use rational polygon parametrizations. The moment functions have rational Taylor coefficients by integration of rational polynomials over rational triangles. They are E-functions by Paper V. Products with each other and the rational-rate exponentials are again rational E-functions. Apply [Chudnovsky–Fischler–Rivoal, Theorem 2](https://hexagonmath.org/2612.00136v1) to the selected nonconstant monomials at one. The twelve-coordinate bound already appears after Theorem 13.1. No numerical constant for either tuple is asserted here. The single-triangle elliptic constants do not apply.

For any finite set of distinct rational rates $`\beta_1,\ldots,\beta_s`$ including zero, Section 2 likewise gives the exponent $`s\binom{12+d}{d}-1+\varepsilon`$ for nontrivial integer forms in the products $`e^{\beta_i}U(\xi)^m`$ with $`|m|\le d`$. Indeed, collect each interior monomial and apply Lindemann–Weierstrass to its coefficient. Use $`e^{\beta_i z}`$ in the selected E-functions. No rational-coefficient estimate for general algebraic scales is inferred.

The [tests](../../../tests/test_exponential_twists.py) check the finite arithmetic independently of the geometric and transcendence inputs. This research note is an AI-assisted proof audit and extension. It has not undergone independent peer review or formal verification.
