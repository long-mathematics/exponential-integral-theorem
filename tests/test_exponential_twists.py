"""Independent elimination for the two-polygon vertex calculation."""
from itertools import product
from math import comb, gcd
import unittest

from scripts.check_exponential_twists import degree, relations, vertex_weights


class ExponentialTwists(unittest.TestCase):
    def test_first_relation(self):
        w = vertex_weights()
        a = (10, -36, -39, 15, 61)
        self.assertEqual(degree(a), 86)
        self.assertEqual(sum(u*max(b, 0) for u, b in zip(w, a)), -4880769600)
        self.assertEqual(sum(u*max(-b, 0) for u, b in zip(w, a)), -4880769600)
        self.assertEqual(list(relations(85)), [])
        self.assertCountEqual(relations(86), (a, tuple(-v for v in a)))

    def test_independent_elimination(self):
        # Do not use the pair sums, congruences or interval pruning in the script.
        # Loop over the full cube of three coefficients. Solve for a4 modulo
        # w0/gcd(w0,w4), then recover a0 from the exact weight equation.
        cap = 86
        w0, w1, w2, w3, w4 = vertex_weights()
        g = gcd(w4, w0)
        m = w0 // g
        self.assertGreater(m, 2*cap)
        inv = pow(w4 // g, -1, m)
        hits = set()
        for b, c, d in product(range(-cap, cap+1), repeat=3):
            rhs = -w1*b - w2*c - w3*d
            if rhs % g:
                continue
            e = (rhs // g * inv + cap) % m - cap
            if e > cap:
                continue
            a, rem = divmod(rhs - w4*e, w0)
            self.assertEqual(rem, 0)
            values = a, b, c, d, e
            # Twice the larger of the two monomial degrees.
            cost = sum(map(abs, values)) + abs(sum(values))
            if 0 < cost <= 2*cap:
                hits.add(values)
        self.assertEqual(hits, set(relations(cap)))

    def test_monomial_counts(self):
        for n, expected in ((12, [12, 90, 454]), (17, [17, 170, 1139])):
            self.assertEqual([comb(n+d, d)-1 for d in (1, 2, 3)], expected)


if __name__ == "__main__":
    unittest.main()
