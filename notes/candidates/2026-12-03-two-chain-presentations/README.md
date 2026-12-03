# Rank-two, two-chain EIT: presentations and research notes

Research package dated **3 December 2026**, based on main commit
`ba5d54550a98a86608dbab59e312dbf864620abd`.

**Status:** candidate proofs and exact certificates for mathematical review.
The fixed example combines explicitly cited Paper V lemmas with a joint
translation argument. The broader statements below have their own proofs and
hypotheses. Computational checks and AI-assisted review do not constitute
independent refereeing or formal verification. The package was merged as an unnumbered note. The [December publication decision](../../provenance/hexagon-publications-2026-12-03.md) records its relationship to Paper V.

## What to read

| Material | Purpose and scope |
| --- | --- |
| [Worked example PDF](../../../output/pdf/eit_two_chain_presentation.pdf) · [LaTeX](eit_two_chain_presentation.tex) | Actual phase, chains, union boundary field, full joint translations, determinant conclusion, exact endpoint presentation, and every nonzero algebraic specialization. |
| [Weighted local theorem and multichain relation criterion](weighted_local_multichain.md) | Weighted rescaling makes the ramified connection ordinary; local meromorphic dimension is $`\gcd(a,b)-1`$; conditional functional relation ideals reduce to constant column relations modulo the boundary. |
| [Triangle family and amplitude corollaries](two_chain_family_corollaries.md) | Algebraic triangle sizes, exact face exclusions, simultaneous amplitude ranks, signed-chain cancellation, product expressions, and the same-scale restriction. |
| [Research implications and review plan](research_implications_review.md) | Connections to Papers IV–VI, quantitative opportunities, attribution, next geometric targets, and the existing PR dependency snapshot. |
| [Exact fixed-example verifier](check_eit_two_chain.py) · [certificate](eit_two_chain_certificate.json) | Literal Stokes identities, full sparse 14-dimensional system, direct-integral Taylor jets, critical values, primitive character lattice, units, and quadratic Jacobian. |
| [Parametric family verifier](check_two_chain_family.py) | Symbolic certificates for the triangle-size formulas and interval exclusions. |
| [Geometry](two_chain_geometry.png) · [vector PDF](two_chain_geometry.pdf) · [generator](create_two_chain_geometry.py) | The two prescribed triangles, interior minimum and saddle, and exact endpoint phases. |
| [Preparation and verification record](../../provenance/two-chain-presentations-2026-12-03.md) | Source dependencies, checks actually run, scope, and integration boundaries. |

## The fixed result

Let

```math
q(x,y)=y^2-x^3+3x,\qquad
D_a=\mathrm{conv}\{(a-\tfrac12,-\tfrac12),
(a+\tfrac12,0),(a-\tfrac12,\tfrac12)\},\quad a=\pm1.
```

The four moments of the amplitudes $`1,x`$ on these two triangles are
algebraically independent over the field of their specified **combined actual
boundary data**. Their four values are likewise independent over the
corresponding boundary-value field at every nonzero algebraic scale.

The actual translation kernel has dimension four. Consequently the determinant
of the two compact columns is transcendental over that boundary field; the
homogeneous normalization $`z^2\det(Y)`$ does not make the actual compact
determinant a boundary quantity.

The four endpoint exponentials have character weights $`(-7,-11,13,9)`$ with
respect to $`t=\exp(z/8)`$. Their polynomial presentation is already saturated:

```math
ad=bc,\qquad b^2cd=1,\qquad a^3c^3=d^2.
```

Eight quadratic equations with five auxiliary variables give an exactly
isomorphic ring over every coefficient ring, with elimination Jacobian
$`t^{22}`$. The explicit units rule out extra zero-coordinate components. This
computes the endpoint character subtorus, not the full face-period relation
ideal.

![The two actual compact chains](two_chain_geometry.png)

## Reproduce the certificates

From the repository root, with Python 3 and SymPy:

```sh
python3 notes/candidates/2026-12-03-two-chain-presentations/check_eit_two_chain.py
python3 notes/candidates/2026-12-03-two-chain-presentations/check_two_chain_family.py
make test
make pdf
make check
```

At its default Taylor order five, the fixed-example verifier performs 407
exact checks and writes `eit_two_chain_certificate.json`. Its scope is
algebraic identities and finite jets; it does not computationally prove the
analytic, differential-Galois, or specialization lemmas. `make test` runs the
fixed and family certificates as well as the existing repository tests.

The figure can be regenerated with Python 3, NumPy, and Matplotlib:

```sh
python3 notes/candidates/2026-12-03-two-chain-presentations/create_two_chain_geometry.py
```

The main worked note is the thirteenth explicitly managed PDF. Its source and
PDF hashes are in the repository's [manifest](../../../output/pdf/manifest.json).
The longer generalizations remain readable Markdown research notes for review
before choosing a canonical integration destination.

## Remaining research decisions

The weighted local theorem does not prove that the homogeneous group contains
the required special linear group, that it survives enlargement to a chosen
union boundary field, or that several actual chains are independent modulo
that field. Those geometric and representation-theoretic hypotheses must be
checked for each new family. The noncoprime refinement does not assert full
translations, and its numerical relation generators need arithmetic descent
and regularity checks.

Paper V has since resolved the proposed rank-six example. A triangle and a rectangle give twelve independent moments over the combined boundary field. Detection for three or more chains in a common system remains a research target. [Rank-six proof and checks](../../provenance/paper-v-two-polygons-2026-12-03.md)

The recent Cohen–Lenstra discussion motivated the choice of presentation;
no class-group theorem is a mathematical input to these EIT arguments.
