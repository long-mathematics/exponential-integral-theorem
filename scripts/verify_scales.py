"""Bracket exceptional scales of two Paper VI families using exact integers."""

from fractions import Fraction
from math import comb, factorial, lcm
from decimal import Decimal, localcontext


def limiting_slope(b, endpoint):
    """Numerically evaluate the explicit minimum (the finite root tests are exact)."""
    with localcontext() as ctx:
        ctx.prec = 45
        lo, hi = Decimal(0), Decimal(b - 1)
        for _ in range(120):
            v = (lo + hi) / 2
            derivative_numerator = v**b + b**b * (v - b).exp() * (v - b + 1)
            if derivative_numerator < 0:
                lo = v
            else:
                hi = v
        v = (lo + hi) / 2
        w = v + b**b * (v - b).exp() / v**(b - 1)
        return w * endpoint.denominator / (b * endpoint.numerator)


def root_interval(order, b, radial_dimension, angular_moment, shift=0, scale=10**6):
    """Return consecutive grid endpoints enclosing r_m/m (odd m only)."""
    assert order % 2
    shape = (b - 1) * order + radial_dimension
    # Coefficients of exp(-shift*z)*(1-z)**(-shape) give the
    # moments of X-shift. Its first-order differential equation
    # gives this exact two-term recurrence for the raw moments.
    shifted = [1, shape - shift]
    for j in range(1, order):
        shifted.append((shape - shift + j) * shifted[j] + shift * j * shifted[j-1])
    coeffs = [comb(order, k) * (-b * order)**k * angular_moment(k) * shifted[order-k]
              for k in range(order + 1)]
    denominator = lcm(*(v.denominator for v in coeffs))
    weights = [int(v * denominator) * scale**(order - k) for k, v in enumerate(coeffs)]

    def sign_at(index):
        value = 0
        for coeff in reversed(weights):
            value = value * index + coeff
        return (value > 0) - (value < 0)

    lo, hi = -scale, scale
    while sign_at(lo) <= 0:
        lo *= 2
    while sign_at(hi) > 0:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if sign_at(mid) > 0:
            lo = mid
        else:
            hi = mid
    assert sign_at(lo) > 0 and sign_at(hi) <= 0
    return Fraction(lo, scale), Fraction(hi, scale)


if __name__ == "__main__":
    # One paired block with a_1=1 gives U uniform on [0,1].
    # The two-coordinate simplex with q=1 gives U=T(1-T), T uniform.
    examples = [
        ("cube", 2, 2, lambda k: Fraction(1, k + 1), 0, Fraction(1)),
        ("simplex", 3, 2, lambda k: Fraction(factorial(k)**2, factorial(2*k + 1)), 0, Fraction(1, 4)),
        ("perturbed simplex", 3, 2, lambda k: Fraction(factorial(k)**2, factorial(2*k + 1)), 6, Fraction(1, 4)),
    ]
    for name, b, dimension, moment, shift, endpoint in examples:
        print(f"{name} limiting slope: {limiting_slope(b, endpoint):.12f}")
        for m in (1, 11, 31, 101, 301):
            lower, upper = root_interval(m, b, dimension, moment, shift)
            print(f"{name:7}  m={m:3}  {float(lower):.6f} < r_m/m <= {float(upper):.6f}")
