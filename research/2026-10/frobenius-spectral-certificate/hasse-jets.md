# Hasse derivatives of Frobenius factors

## 1. A Frobenius–Hasse jet lemma

Green uses the fact that ordinary derivatives of $z^p-w$ preserve divisibility by $p$. But we can quantify exactly what happens for Hasse derivatives, which initially seemed unsuitable.

Let $A$ be a commutative ring containing $\mathbb Z$, and suppose

$$
a^p-b\in pA.
$$

Write $D_z^{[j]}$ for the $j$\-th Hasse derivative, characterized by

$$
f(a+t)=\sum_{j\geq0}D_z^{[j]}f(a)t^j.
$$

**Proposition.** For every $h,j\geq0$,

$$
\boxed{
D_z^{[j]}(z^p-w)^h\big|_{(a,b)}
\in p^{\max\{0,h-\lfloor j/p\rfloor\}}A.
}
$$

Indeed,

$$
(a+t)^p-b=(a^p-b)
+p\sum_{k=1}^{p-1}\frac1p\binom pk a^{p-k}t^k+t^p.
$$

In the $h$\-th power, every factor not contributing $t^p$ contributes a multiple of $p$. A coefficient of $t^j$ can involve at most $\lfloor j/p\rfloor$ factors contributing $t^p$. This proves the assertion.

Multiplication by $j!$ recovers Green's ordinary-derivative statement, because

$$
v_p(j!)\geq\left\lfloor\frac jp\right\rfloor.
$$

But the Hasse version is more informative:

$$
j<p
\quad\Longrightarrow\quad
D_z^{[j]}(z^p-w)^h\in p^hA.
$$

In particular, **all Hasse jets of order below $p$ retain the full divisibility**, and we have a quantitative estimate for higher orders.

The proposition also extends to products with arbitrary integral polynomials by the Hasse–Leibniz rule, with the same lower bound.

### Why this might matter

Our FC(2) and FC(3) investigations already involve characteristic-$p$ reductions, divided powers, and valuation-one phenomena.

This lemma gives a precise way of controlling the interaction between a Frobenius factor and a divided-power filtration. It could allow an argument formulated in ordinary derivatives to be transferred into that setting with an explicit valuation loss.

It does not yet resolve a factorial-conjecture case, but it supplies a rigorous bridge between two techniques that initially appeared incompatible.


## 5. Two simultaneous Frobenius directions

Finally, the determinant method itself admits a useful multidimensional extension.

Suppose our algebraic points satisfy

$$
z_1^p\equiv w_1\pmod p,
\qquad
z_2^p\equiv w_2\pmod p.
$$

Instead of Green's single factor, use

$$
\Psi_p=
(z_1^p-w_1)^{h_1}
(z_2^p-w_2)^{h_2}.
$$

Every mixed ordinary derivative

$$
\partial_{z_1}^{j_1}\partial_{z_2}^{j_2}\Psi_p
$$

remains divisible by $p^{h_1+h_2}$ at these points, regardless of the derivative orders.

For rectangular monomial spaces, the same triangular basis-change argument then gives a determinant valuation bound involving the **sum of both Frobenius contributions**.

This is especially natural over biquadratic extensions, where a nontrivial Frobenius automorphism can interchange two disjoint pairs of embeddings.

It is a plausible tool for our two-variable exponential-integral period investigations. The next mathematical obstacle is constructing a suitable independent family of jet vectors with sufficiently small archimedean heights; without that, the additional divisibility need not improve any final bound.

---
