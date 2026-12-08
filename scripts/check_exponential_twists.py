#!/usr/bin/env python3
"""Exhaust the short vertex-weight relations in Paper V's two-polygon example."""
from fractions import Fraction as F
from math import comb


def vertex_weights():
    # The two vertices of weight zero will not be included as variables.
    points = [(0, -1), (1, -1), (F(1, 2), 0)]
    points.extend((F(x, 100), F(y, 100)) for x in (-58, -55) for y in (71, 74))
    raw = [10**8 * (x**4 + y**3 + x*y - y) for x, y in points]
    if raw[:2] != [0, 0] or any(int(w) != w for w in raw):
        raise ValueError("Unexpected vertex data")
    return tuple(map(int, raw[2:]))


def degree(a):
    return max(sum(max(x, 0) for x in a), sum(max(-x, 0) for x in a))


def relations(limit):
    """Both signs of all nonzero differences of degree at most limit."""
    weights = vertex_weights()
    if weights != (6250000, -65072404, -65081104, -65108275, -65026975):
        raise ValueError("Weights differ from those used in the congruences")
    w0, w1, w2, w3, w4 = weights
    # a1+a2 is divisible by 25, a3+a4 by 4. Both sums lie in [-limit,limit].
    for i in range(-(limit // 25), limit // 25 + 1):
        for j in range(-(limit // 4), limit // 4 + 1):
            A, B = 25*i, 4*j
            base = -w1*A - w4*B
            slack = (abs(w1 - w2) + abs(w4 - w3))*limit
            lo = max(-limit, -((slack - base) // w0))
            hi = min(limit, (base + slack) // w0)
            for a0 in range(lo, hi + 1):
                for a2 in range(-limit, limit + 1):
                    a3, rem = divmod(w0*a0 - base - (w1 - w2)*a2, w4 - w3)
                    if rem:
                        continue
                    a = a0, A - a2, a2, a3, B - a3
                    if 0 < degree(a) <= limit:
                        if sum(w*x for w, x in zip(weights, a)):
                            raise ArithmeticError("Incorrectly reconstructed weight")
                        yield a


if __name__ == "__main__":
    witness = (10, -36, -39, 15, 61)
    found = sorted(relations(86))
    if found != [tuple(-x for x in witness), witness] or degree(witness) != 86:
        raise SystemExit("Unexpected short relation set")
    print("Weights:", vertex_weights())
    print("All nonzero differences through degree 86:", found)
    for k in (12, 17):
        print(k, "coordinates, exponents before epsilon:",
              [comb(k + d, d) - 1 for d in (1, 2, 3)])
