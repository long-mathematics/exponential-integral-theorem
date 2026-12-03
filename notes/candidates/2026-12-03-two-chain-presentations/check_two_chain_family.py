#!/usr/bin/env python3
"""Exact parameter certificates for the actual two-triangle EIT family.

Requires SymPy. No files are written. This checks symbolic formulas and
elementary interval inequalities, not analytic or differential-Galois claims.
"""
import json
import sympy as S

x, y, h, a, u, v = S.symbols("x y h a u v")
R = S.Rational
checks = []


def zero(expression, label):
    assert S.expand(expression) == 0, (label, S.factor(expression))
    checks.append(label)


def bernstein_nonnegative(polynomial, label, strict=False):
    """Exact Bernstein certificate on 0 <= h <= 1/2."""
    p = S.Poly(S.expand(polynomial.subs(h, u/2)), u)
    n = p.degree()
    coefficients = [S.simplify(sum(p.nth(k)*S.binomial(i, k)/S.binomial(n, k)
                                    for k in range(i+1))) for i in range(n+1)]
    assert all(c > 0 if strict else c >= 0 for c in coefficients), (label, coefficients)
    checks.append(label)
    return [str(c) for c in coefficients]


def main():
    face_data = {}
    exponents = [-2+4*h*h+h**3, -2+3*h*h-h**3,
                 2-2*h*h+h**3, 2-3*h*h-h**3]
    for center, sign, B, res2, resminus2 in [
        (-1, "minus", (169-24*h)/48,
         (h-2)**2*(469+h-27*h*h)/16, -h*h*(27*h*h-109*h+507)/16),
        (1, "plus", (121-24*h)/48,
         h*h*(363-107*h-27*h*h)/16, -(h+2)**2*(27*h*h-h+397)/16)]:
        right, left = center+h, center-h
        p = S.expand(-x**3+3*x+(right-x)**2/4)
        c = S.expand(-left**3+3*left)
        depressed = S.expand(p.subs(x, u+R(1, 12)))
        zero(depressed.coeff(u, 1)-B, sign+" depressed coefficient")
        zero(depressed.coeff(u, 2), sign+" depressed quadratic term")
        zero(S.resultant(p-2, S.diff(p, x), x)-res2, sign+" resultant at 2")
        zero(S.resultant(p+2, S.diff(p, x), x)-resminus2, sign+" resultant at -2")
        for level in [-2, 2]:
            zero(S.resultant(y*y+c-level, 2*y, y)-4*(c-level), sign+" quadratic resultant "+str(level))
        start = 0 if center == -1 else 2
        zero(p.subs(x, left)-exponents[start], sign+" left endpoint")
        zero(p.subs(x, right)-exponents[start+1], sign+" right endpoint")
        zero(c+h*h-exponents[start], sign+" vertical endpoint")
        expected_gap, expected_res = ((R(3869893, 186624), R(16659, 256)) if center == -1
                                      else (R(1295029, 186624), R(1211, 256)))
        zero((16*B**3/27).subs(h, R(1, 2))-expected_gap, sign+" fixed-size gap")
        zero(res2.subs(h, R(1, 2))-expected_res, sign+" fixed-size resultant")
        face_data[sign] = {"slant_phase": str(p), "vertical_critical_value": str(c),
                           "B": str(B), "critical_gap_squared": str(S.factor(16*B**3/27)),
                           "resultant_at_2": str(S.factor(res2)),
                           "resultant_at_minus_2": str(S.factor(resminus2)),
                           "vertical_resultant_at_2": str(S.factor(4*(c-2))),
                           "vertical_resultant_at_minus_2": str(S.factor(4*(c+2)))}

    positivity = {
        "Bminus_greater_than_3": bernstein_nonnegative((169-24*h)/48-3, "Bminus > 3", True),
        "Bplus_positive": bernstein_nonnegative((121-24*h)/48, "Bplus > 0", True),
        "Bplus_less_than_3": bernstein_nonnegative(3-(121-24*h)/48, "Bplus < 3", True),
        "minus_saddle_resultant_factor": bernstein_nonnegative(469+h-27*h*h, "minus resultant positive", True),
        "plus_saddle_resultant_factor": bernstein_nonnegative(363-107*h-27*h*h, "plus resultant positive", True),
        "minus_other_resultant_factor": bernstein_nonnegative(27*h*h-109*h+507, "minus -2 factor positive", True),
        "plus_other_resultant_factor": bernstein_nonnegative(27*h*h-h+397, "plus -2 factor positive", True),
        "negative_triangle_upper_bound": bernstein_nonnegative(R(9, 8)-4*h*h-h**3, "negative phase <= -7/8"),
        "positive_triangle_lower_bound": bernstein_nonnegative(R(7, 8)-3*h*h-h**3, "positive phase >= 9/8")}

    la, lb, lc, ld = exponents
    zero(la+ld-lb-lc, "persistent endpoint relation")
    zero(lc-la-(4-6*h*h), "persistent vertical relation")
    zero(la+ld-h*h, "exponent span h^2")
    zero(la-lc-(6*h*h-4), "exponent span constant")
    zero(la-lb-(2*h**3+h*h), "exponent span h^3")
    zero(2*lb+lc+ld-h*h*(1-2*h), "first special lattice relation")
    zero(3*la+3*lc-2*ld-4*(h+1)**2*(2*h-1), "second special lattice relation")
    assert [e.subs(h, R(1, 2)) for e in exponents] == [R(-7, 8), R(-11, 8), R(13, 8), R(9, 8)]
    area = S.integrate(S.integrate(4*h*h, (v, 0, 1-u)), (u, 0, 1))
    moment = S.integrate(S.integrate(4*h*h*(a-h+2*h*u), (v, 0, 1-u)), (u, 0, 1))
    zero(area-2*h*h, "exact area")
    zero(moment-2*h*h*(a-h/3), "exact first moment")
    zero(area*(moment.subs(a, 1)-moment.subs(a, -1))-8*h**4, "initial determinant")
    print(json.dumps({"status": "PASS", "checks": len(checks), "sympy_version": S.__version__,
                      "parameter_range": "0 < h <= 1/2", "faces": face_data,
                      "Bernstein_coefficients_on_closed_interval": positivity,
                      "endpoint_exponents": [str(e) for e in exponents],
                      "initial_area": str(area), "initial_first_moment": str(S.factor(moment)),
                      "scope": "Exact parameter formulas and elementary inequalities only; no analytic or Galois proof is inferred from tests."}, indent=2))


if __name__ == "__main__":
    main()
