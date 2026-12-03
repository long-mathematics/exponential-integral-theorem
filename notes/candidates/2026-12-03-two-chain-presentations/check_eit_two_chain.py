#!/usr/bin/env python3
"""Exact algebraic certificate for two compact elliptic EIT triangles.

Requires SymPy.  Run: python check_eit_two_chain.py
This checks identities and finite Taylor jets; it does not prove the analytic,
differential-Galois, or E-function specialization arguments in the research note.
"""
import argparse
import itertools
import json
import math
from functools import lru_cache
from pathlib import Path

import sympy as S

x, y, z = S.symbols("x y z")
q = y**2 - x**3 + 3*x
R = S.Rational
checks = []


def zero(expr, label):
    value = S.cancel(S.expand(expr))
    assert value == 0, (label, value)
    checks.append(label)


def interval(poly, variable, left, right):
    p = S.Poly(S.expand(poly), variable)
    return S.factor(sum(c*(right**(k[0]+1)-left**(k[0]+1))/(k[0]+1)
                        for k, c in p.terms()))


def triangle(poly, center):
    u, v = S.symbols("u v")
    left = center-R(1, 2)
    # Vertices (left,-1/2), (left+1,0), (left,1/2); affine Jacobian = 1.
    p = S.Poly(S.expand(poly.subs({x: left+u, y: -R(1, 2)+u/2+v})), u, v)
    return S.factor(sum(c*S.factorial(i)*S.factorial(j)/S.factorial(i+j+2)
                        for (i, j), c in p.terms()))


@lru_cache(None)
def reduce_x(n):
    if n < 2:
        return x**n
    return S.expand(reduce_x(n-2) + (n-2)*reduce_x(n-3)/(3*z)) if n > 2 else S.Integer(1)


def normal(poly):
    answer = 0
    for (i, j), coefficient in S.Poly(S.expand(poly), x, y).terms():
        if j % 2 == 0:
            k = j//2
            ry = (-1)**k*S.factorial(2*k)/(S.factorial(k)*(4*z)**k)
            answer += coefficient*reduce_x(i)*ry
    return S.expand(answer)


def sparse_matrix(matrix, names):
    return {names[i]: {names[j]: str(S.factor(matrix[i, j]))
                       for j in range(matrix.cols) if matrix[i, j] != 0}
            for i in range(matrix.rows)}


def main(order, destination):
    assert order >= 3
    # Literal polynomial Stokes certificates.
    divergence = lambda p, r: S.diff(p, x)+S.diff(r, y)+z*(S.diff(q, x)*p+S.diff(q, y)*r)
    zero(q+R(5, 6)/z-2*x-divergence(x/(3*z), y/(2*z)), "Stokes beta0")
    zero(q*x-2+R(7, 6)*x/z-divergence((x*x-2)/(3*z), x*y/(2*z)), "Stokes beta1")
    for i in range(7):
        for j in range(5):
            monomial = x**i*y**j
            zero(normal(S.diff(monomial, x)+z*S.diff(q, x)*monomial), f"normal Dx {i},{j}")
            zero(normal(S.diff(monomial, y)+z*S.diff(q, y)*monomial), f"normal Dy {i},{j}")
    zero(normal(q)-(2*x-R(5, 6)/z), "normal q")
    zero(normal(x*q)-(2-R(7, 6)*x/z), "normal xq")
    interior_A = S.Matrix([[-R(5, 6)/z, 2], [2, -R(7, 6)/z]])
    zero(S.trace(interior_A)+2/z, "homogeneous determinant normalization z^2")

    names = ["Pm0", "Pm1", "Qm", "Pp0", "Pp1", "Qp", "Ea", "Eb", "Ec", "Ed",
             "Mm0", "Mm1", "Mp0", "Mp1"]
    coordinates = S.symbols(" ".join(names))
    index = {name: i for i, name in enumerate(names)}
    coord = dict(zip(names, coordinates))
    derivative = [S.Integer(0)]*14
    jets = [[] for _ in names]
    faces = {}
    phases = [-R(7, 8), -R(11, 8), R(13, 8), R(9, 8)]
    for name, phase in zip(["Ea", "Eb", "Ec", "Ed"], phases):
        derivative[index[name]] = phase*coord[name]
        jets[index[name]] = [phase**n/S.factorial(n) for n in range(order+1)]

    for center, tag, elname, ername, expected_gap, expected_res in [
            (-1, "m", "Ea", "Eb", R(3869893, 186624), R(16659, 256)),
            (1, "p", "Ec", "Ed", R(1295029, 186624), R(1211, 256))]:
        center = S.Integer(center)
        left, right = center-R(1, 2), center+R(1, 2)
        p = S.expand(-x**3+3*x+(right-x)**2/4)
        vertical_constant = -left**3+3*left
        vertical = y*y+vertical_constant
        el, er = coord[elname], coord[ername]
        alpha, beta, gamma = R(1, 4), 3-right/2, right**2/4
        depressed_B = beta+alpha**2/3
        gap2 = S.factor(16*depressed_B**3/27)
        res2 = S.resultant(p-2, S.diff(p, x), x)
        vertical_res2 = S.resultant(vertical-2, S.diff(vertical, y), y)
        zero(gap2-expected_gap, f"face {tag} critical gap square")
        zero(res2-expected_res, f"face {tag} saddle resultant")
        zero(vertical_res2-4*(vertical_constant-2), f"face {tag} vertical saddle resultant")
        assert gap2 != 16 and res2 != 0 and vertical_res2 != 0
        zero(p.subs(x, left)-phases[0 if tag == "m" else 2], f"face {tag} left phase")
        zero(p.subs(x, right)-phases[1 if tag == "m" else 3], f"face {tag} right phase")
        zero(vertical.subs(y, R(1, 2))-p.subs(x, left), f"face {tag} vertical endpoint")

        # Integrating d(x^k exp(z p)) supplies P2,P3,P4 in the fixed P0,P1 basis.
        moments = [coord["P"+tag+"0"], coord["P"+tag+"1"]]
        for k in range(3):
            lower = k*moments[k-1]/z if k else 0
            moments.append(S.expand((2*alpha*moments[k+1]+beta*moments[k]+lower
                                     -(right**k*er-left**k*el)/z)/3))
        for j in range(2):
            name = "P"+tag+str(j)
            derivative[index[name]] = S.expand(-moments[j+3]+alpha*moments[j+2]
                                               +beta*moments[j+1]+gamma*moments[j])
            jets[index[name]] = [interval(x**j*p**n, x, left, right)/S.factorial(n)
                                 for n in range(order+1)]
        Q = coord["Q"+tag]
        derivative[index["Q"+tag]] = (vertical_constant-R(1, 2)/z)*Q+el/(2*z)
        jets[index["Q"+tag]] = [interval(vertical**n, y, -R(1, 2), R(1, 2))/S.factorial(n)
                                for n in range(order+1)]
        bx = [moments[j]-left**j*Q for j in range(3)]
        by = [right*moments[j]-moments[j+1] for j in range(2)]
        forcing = S.Matrix([(by[0]/2+bx[1]/3)/z,
                            (by[1]/2+bx[2]/3-2*bx[0]/3)/z])
        interior = S.Matrix([coord["M"+tag+"0"], coord["M"+tag+"1"]])
        rhs = interior_A*interior+forcing
        for j in range(2):
            name = "M"+tag+str(j)
            derivative[index[name]] = S.expand(rhs[j])
            jets[index[name]] = [triangle(x**j*q**n, center)/S.factorial(n)
                                 for n in range(order+1)]
        faces[tag] = {"vertices": [[str(left), "-1/2"], [str(right), "0"], [str(left), "1/2"]],
                      "slant_phase": str(p), "vertical_phase": str(vertical),
                      "depressed_B": str(depressed_B), "critical_gap_squared": str(gap2),
                      "resultant_p_minus_2_pprime": str(res2),
                      "vertical_critical_value": str(vertical_constant),
                      "vertical_resultant_at_2": str(vertical_res2),
                      "initial_interior": [str(jets[index["M"+tag+str(j)]][0]) for j in range(2)]}

    zero(jets[index["Mm0"]][0]-R(1, 2), "minus initial area")
    zero(jets[index["Mm1"]][0]+R(7, 12), "minus initial first moment")
    zero(jets[index["Mp0"]][0]-R(1, 2), "plus initial area")
    zero(jets[index["Mp1"]][0]-R(5, 12), "plus initial first moment")
    # The two vertical integrands become identical after multiplying by endpoints.
    zero(R(11, 8)-R(7, 8)-(-R(9, 8)+R(13, 8)), "Qplus Ea = Qminus Ec integrands")
    for n in range(order+1):
        lhs = sum(jets[index["Qp"]][k]*jets[index["Ea"]][n-k] for k in range(n+1))
        rhs = sum(jets[index["Qm"]][k]*jets[index["Ec"]][n-k] for k in range(n+1))
        zero(lhs-rhs, f"vertical product Taylor {n}")

    matrix = S.Matrix(derivative).jacobian(coordinates).applyfunc(S.factor)
    for i, expr in enumerate(S.Matrix(derivative)-matrix*S.Matrix(coordinates)):
        zero(expr, f"homogeneous closure row {i}")
    laurent = {power: matrix.applyfunc(lambda e: S.expand(e).coeff(z, power))
               for power in [-2, -1, 0]}
    for expr in matrix-sum((laurent[p]*z**p for p in laurent), S.zeros(14)):
        zero(expr, "matrix Laurent support")
    assert any(laurent[-2])
    coefficient_vectors = [S.Matrix([jets[i][n] for i in range(14)]) for n in range(order+1)]
    for n in range(-2, order-1):
        lhs = (n+1)*coefficient_vectors[n+1] if n >= 0 else S.zeros(14, 1)
        rhs = sum((laurent[p]*coefficient_vectors[n-p] for p in laurent
                   if 0 <= n-p <= order), S.zeros(14, 1))
        for i, expr in enumerate(lhs-rhs):
            zero(expr, f"direct-integral ODE coefficient z^{n}, row {i}")

    # Endpoint torus and its primitive lattice, including the unit equations.
    exponent = S.Matrix([-7, -11, 13, 9])
    lattice = S.Matrix([[1, -1, -1, 1], [0, 2, 1, 1], [3, 0, 3, -2]])
    assert lattice*exponent == S.zeros(3, 1)
    minors = [int(lattice[:, cols].det()) for cols in itertools.combinations(range(4), 3)]
    assert math.gcd(*minors) == 1 and lattice.rank() == 3
    a, b, c, d, t, s, u, v, w = S.symbols("a b c d t s u v w")
    toric = [a*d-b*c, b*b*c*d-1, a**3*c**3-d*d]
    groebner = S.groebner(toric, a, b, c, d)
    t_actual, s_actual = a**3*c*d, a*a*c
    for expr, label in [(t_actual*s_actual-1, "toric inverse"),
                        (a*t_actual**7-1, "toric a"), (b*t_actual**11-1, "toric b"),
                        (c-t_actual**13, "toric c"), (d-t_actual**9, "toric d")]:
        zero(groebner.reduce(S.expand(expr))[1], label)
    quadrics = [t*s-1, u-t*t, v-u*u, w-v*v, a*w-t, d-t*w, c-d*v, b*c-u]
    substitution = {s: t**-1, u: t**2, v: t**4, w: t**8,
                    a: t**-7, d: t**9, c: t**13, b: t**-11}
    for i, equation in enumerate(quadrics):
        zero(equation.subs(substitution, simultaneous=True), f"quadratic presentation {i}")
    jacobian = S.Matrix(quadrics).jacobian([s, u, v, w, a, d, c, b]).det()
    zero(jacobian-t*w*c, "quadratic Jacobian before parametrization")
    zero(jacobian.subs(substitution, simultaneous=True)-t**22, "quadratic Jacobian t^22")

    certificate = {"status": "PASS", "scope": "Exact algebraic identities and finite Taylor jets only; analytic and Galois lemmas are not computationally proved.",
                   "sympy_version": S.__version__, "checks": len(checks), "phase": str(q),
                   "faces": faces, "interior_residue_eigenvalues": ["-5/6", "-7/6"],
                   "homogeneous_determinant_normalization": "z^2 det(Y)",
                   "closed_system": {"coordinate_order": names, "dimension": 14,
                                     "finite_poles": ["0"], "pole_order_at_zero": 2,
                                     "matrix": sparse_matrix(matrix, names)},
                   "direct_integral_taylor_order": order,
                   "ode_coefficients_verified": [-2, order-2],
                   "taylor_coefficients": {name: [str(c) for c in jets[i]] for i, name in enumerate(names)},
                   "endpoint_exponents": list(exponent), "lattice_basis": lattice.tolist(),
                   "lattice_maximal_minors": minors, "lattice_index": 1,
                   "ordinary_toric_equations": [str(p) for p in toric],
                   "quadratic_equations": [str(p) for p in quadrics],
                   "quadratic_jacobian": "t^22", "vertical_relation": "Qp*Ea-Qm*Ec=0"}
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(certificate, indent=2, default=str)+"\n")
    print(json.dumps({"status": "PASS", "checks": len(checks), "system_dimension": 14,
                      "taylor_order": order, "pole_order_at_zero": 2,
                      "jacobian": "t^22", "certificate": str(destination)}))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--order", type=int, default=5)
    parser.add_argument("--output", type=Path,
                        default=Path(__file__).with_name("eit_two_chain_certificate.json"))
    arguments = parser.parse_args()
    main(arguments.order, arguments.output)
