"""Compare independent orthant integration with the real-scale root brackets."""
from fractions import Fraction
from math import factorial
from pathlib import Path
import sys
import unittest

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/"scripts"))
from verify_scales import root_interval


class ExceptionalScales(unittest.TestCase):
    def test_orthant_roots(self):
        x, y, r = sp.symbols("x y r")
        simplex = lambda k: Fraction(factorial(k)**2, factorial(2*k+1))
        for b, angular, shift, f in [
            (2, lambda k: Fraction(1,k+1), 0, (x+y)**2-2*r*x),
            (3, simplex, 0, (x+y)**3-3*r*x*y),
            (3, simplex, 6, (x+y)**3-3*r*x*y-6*(x+y)**2),
        ]:
            for m in (1,3,5):
                with self.subTest(b=b,shift=shift,m=m):
                    val = sum(c*factorial(i)*factorial(j)
                              for (i,j),c in sp.Poly(f**m,x,y).terms())
                    lo,hi = root_interval(m,b,2,angular,shift)
                    self.assertGreater(val.subs(r,m*lo),0)
                    self.assertLessEqual(val.subs(r,m*hi),0)

    def test_published_order_301_endpoints(self):
        simplex = lambda k: Fraction(factorial(k)**2, factorial(2*k+1))
        for b,angular,shift,upper in [
            (2,lambda k: Fraction(1,k+1),0,1127682),
            (3,simplex,0,5540613),
            (3,simplex,6,5490268),
        ]:
            self.assertEqual(root_interval(301,b,2,angular,shift),
                             (Fraction(upper-1,10**6),Fraction(upper,10**6)))
