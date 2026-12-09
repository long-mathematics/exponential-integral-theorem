# Solvable variation and a filtration by constant blocks

See the [scope and verification notes](README.md) for the hypotheses and audit status.

### The rank-one starting point

The canonical arithmetic kernel theorem gives, on a dense affine open,
$$
L\simeq \mathcal E^f\otimes A,
\qquad
\mathcal E^f=(\mathcal O,d-df),
$$
for a rank-one algebraic connection with finite Betti monodromy, where $A$ has finite order.

The repair note strengthens this to the whole smooth quasi-projective base:
$$
\boxed{
L\simeq \mathcal E^f\otimes A_\chi,
\qquad f\in\mathcal O(S),
}
$$
where $A_\chi$ is the Artin connection with the prescribed finite Betti character, and $f$ is unique modulo constants. The extension across divisors uses the distinction between the at-most-simple poles of logarithmic derivatives and the higher-order poles produced by differentiating a rational function with a pole.

There is a useful motivic consequence. If $\mathcal L$ is an invertible relative exponential motive, divide it by the graph motive realizing $\mathcal E^f$ and by the Artin motive realizing $A_\chi$. The quotient has trivial connection realization. The fixed-part theorem therefore makes it constant. At scale one, using the paper’s normalized tensor operations,
$$
\boxed{
\mathcal L
\simeq
a^*C\otimes \mathsf G_S(f)\otimes\mathcal A_\chi,
}
$$
with $C$ an absolute invertible exponential motive. At another algebraic nonzero scale, the graph potential is $f/\lambda$. This follows from the graph realization and fixed-part statements, rather than requiring another transcendence argument.

Thus rank-one variation splits into a constant motivic factor, an algebraic exponential phase, and a finite character.

### A higher-rank theorem

The important next step is **not** to assert that a higher-rank motive splits into rank-one motives. That would discard extension classes and could incorrectly split constant motives.

Instead, the following is a structural corollary of the paper’s fixed-part and semi-invariant arguments.

**Solvable-variation structure theorem.**
Let $\mathcal N$ belong to a finite tensor-generated subcategory of Paper IV’s generic exponential envelope, and let
$$
H=G_{\mathrm{diff}}(\mathcal N).
$$
Then the following are equivalent:

$$
H^\circ\ \text{is solvable};
$$
and, after passage to a finite étale cover $S'$ of a dense open of $S$, the pullback of $\mathcal N$ admits a finite filtration by exponential submotives whose graded pieces have the form
$$
\boxed{
\operatorname{gr}_j\mathcal N
\simeq
\bigoplus_\nu
a'^*C_{j,\nu}\otimes
\mathsf G_{S'}(f_{j,\nu}),
\qquad
f_{j,\nu}\in\mathcal O(S').
}
\tag{1}
$$
Here the $C_{j,\nu}$ are **constant exponential motives, not necessarily rank one**.

I would regard this as a theorem to write up and audit, with the following proof, rather than merely as a speculative research direction.

### Why the proof works

First pass to a finite algebraic extension of the function field that removes the component group of $H$, and spread it out as a finite étale cover after shrinking. We may then assume $H$ connected and solvable.

Lie–Kolchin gives a nonzero character subspace in every nonzero finite-dimensional representation of $H$. This is the same group-theoretic input underlying the classical characterization of Liouvillian differential equations by solvability of the identity component.

The extra ingredient supplied by Paper IV is that **the entire semi-invariant subspace is motivic**. For a character $\chi$, choose the ambient invertible lift $\mathcal L_\chi$. Then
$$
\left(\mathcal N\otimes\mathcal L_\chi^{-1}\right)^{\mathrm{fix}}
\otimes\mathcal L_\chi
\longrightarrow \mathcal N
\tag{2}
$$
realizes precisely the $\chi$-semi-invariant subconnection. Its fixed factor is constant. This is exactly the construction used in the paper’s normality proof.

Take the sum of these semi-invariant subobjects, pass to the quotient, and repeat. Each nonzero quotient again has a nonzero semi-invariant part, so the process terminates. This produces a filtration with graded pieces
$$
a'^*C\otimes\mathcal L_\chi.
$$

Now use the rank-one classification on each of the finitely many $\mathcal L_\chi$. Their finite Artin factors can all be killed by one further finite étale cover. Absorb their constant factors into $C$. This gives (1).

Conversely, the realized graded pieces in (1) are sums of copies of exponential lines. In a basis adapted to the filtration, the differential Galois group is triangular, and hence has solvable identity component. Finite base change does not alter that conclusion for the original identity component.

**The important strengthening over ordinary triangularization is that the filtration exists motivically, with constant motives retained as blocks.** We do not incorrectly claim that every chosen differential eigenline is itself a submotive.

### What this means for the functions

After choosing an algebraic frame on a suitable affine open, the realized system takes the form
$$
dY=
\left(
\operatorname{diag}(df_1,\ldots,df_n)+B
\right)Y,
$$
where $B$ is strictly upper triangular with algebraic differential-form entries.

Put
$$
D=\operatorname{diag}(e^{f_1},\ldots,e^{f_n}),
\qquad Y=DZ.
$$
Then
$$
dZ=\widetilde BZ,
\qquad
\widetilde B_{ij}=e^{f_j-f_i}B_{ij}.
\tag{3}
$$
The normalized solution is a finite path-ordered iterated-integral expansion: all terms of length at least $n$ vanish because the matrices are strictly upper triangular.

Therefore:

> **After a finite algebraic cover, solvable exponential-period variation is built from algebraic exponential phases and iterated integrations of algebraic forms weighted by those exponentials.**

This is sharper than saying “the solutions are Liouvillian.” General Liouvillian theory permits arbitrary exponentials of integrals; here the exponential factors have **algebraic primitives**. The remaining variable complexity sits in extension classes and iterated integrals.

The constant comparison matrix must still be retained when passing from normalized solutions to actual periods. This normal form does not eliminate the arithmetic of the constants, nor does it show that the entries of that matrix lie in the constant-subcategory period field used in the paper’s descent argument. The distinction $P=Yc$ remains essential.
