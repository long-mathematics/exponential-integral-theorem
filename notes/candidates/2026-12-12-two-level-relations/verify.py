#!/usr/bin/env python3
"""Exact finite checks for both December 12 research notes.

Run with Python 3 and SymPy, without -O. No network, repository or input
files are needed. These calculations are regression tests of formulas.
They do not certify the infinite arguments or the period comparisons.
"""
from math import comb, factorial
import sympy as sp

if not __debug__:
    raise RuntimeError("Run without -O so that assertions are checked.")
z, x, y, t, u, v = sp.symbols("z x y t u v")
R = sp.Rational


def v2(n):
    return (n & -n).bit_length() - 1


def binary_bound():
    for sign in (-1, 1):
        value = 0
        for m in range(1, 100001):
            value += v2(m) + v2(3*m+sign)
            assert value <= 2*m
    print("Binary estimate for both signs through m = 100000")


def dyadic_polynomials():
    # g''=4(A+B*s)g. Check every monomial of the two formal solutions.
    a, b = sp.symbols("a b")
    zero = sp.Poly(0, a, b, domain=sp.QQ)
    one = zero + 1
    for g0, g1 in [(one, zero), (zero, one)]:
        g = [g0, g1]
        for j in range(2, 151):
            diff = g[j-2].mul_ground(4)*a
            if j >= 3:
                diff += g[j-3].mul_ground(4)*b
            g.append(diff.mul_ground(R(1, j*(j-1))))
            assert all(c.q % 2 == 1 for c in g[j].coeffs())
            if j <= 3:
                assert all(c.p % 2 == 0 for c in g[j].coeffs())
    for k in range(2, 1001):
        for x0, x1 in [(1, 0), (0, 1)]:
            # Linear forms in two free inputs modulo 2, u = 1.
            for j in range(2, k+1):
                x0, x1 = x1, (x1-(k-j+2)*x0) % 2
                assert j < 4 or x1 == 0
    print("Universal Airy coefficients through j = 150, backward forms through k = 1000")


def elliptic():
    # Paper VI integer recurrence with h=3t, in the basis (1,X).
    zero = sp.Poly(0, t, domain=sp.ZZ)
    T = zero + t
    w = [(zero+1, zero), (zero+1, zero-2)]
    for j in range(255):
        w.append(tuple(2*w[j+1][i] + (3-6*(2*j+1)*T)*w[j][i]
                       + (4*j*T*w[j-1][i] if j else zero)
                       - (36*j*(j-1)*T**2*w[j-2][i] if j >= 2 else zero)
                       for i in (0, 1)))
    for j, (a, b) in enumerate(w):
        assert a.gcd(b).degree() == 0
        assert a.degree() == j//2

    # Direct monomial Stokes reduction and the independent Hermite matrix.
    # Here u=2h, 4*ell=1-2X-2Y, and the basis is (1,-2X).
    e0, e1 = sp.Matrix([1, 0]), sp.Matrix([0, 1])
    for alpha, beta, rho, b, c in [(1, 1, 1, -2, -2), (3, 5, 7, 4, 2)]:
        h = 2*beta*u/c**2
        A = R(b*b*rho, 4)
        B = R(b**3*beta, 6*alpha*c*c)
        X = [e0, e1/b]
        Y = [sp.Integer(1), sp.Integer(0)]
        W = [e0, e0+e1]
        H = [sp.Integer(1), sp.Integer(1)]
        for k in range(2, 23):
            j = k-2
            X.append((rho*X[j] + j*h/(3*alpha)*X[j-1]).expand())
            Y.append(-(k-1)*h/(2*beta)*Y[k-2])
            W.append((2*W[j+1]+(4*A-1-(2*j+1)*u)*W[j]
                      +(4*B+2)*j*u*W[j-1]-j*(j-1)*u**2*W[j-2]).expand())
            H.append(sp.expand(H[-1]-(k-1)*u*H[-2]))
            direct = sp.zeros(2, 1)
            for l in range(k+1):
                for r in range(k-l+1):
                    direct += (comb(k, l)*comb(k-l, r)*b**l*c**r*Y[r])*X[l]
            assert (W[k]-direct).expand() == sp.zeros(2, 1)
            if b == -2:
                assert (W[k].subs(u, 6*t)-sp.Matrix(
                    [w[k][0].as_expr(), -w[k][1].as_expr()/2])).expand() == sp.zeros(2, 1)
            # At exact u=1, the 2x2 matrix should reduce to the identity.
            forms = [e0.T, e1.T]
            for j in range(2, k+1):
                forms.append(forms[-1]-(k-j+2)*forms[-2])
            M = sum((b**j*X[j].subs(u, 1)*forms[j]/factorial(j)
                     for j in range(k+1)), sp.zeros(2))
            assert all(q.q % 2 == 1 and q.p % 2 == 0 for q in M-sp.eye(2))
            assert M*sp.Matrix([H[k].subs(u, 1), k*H[k-1].subs(u, 1)]) == W[k].subs(u, 1)
    print("Elliptic gcds k = 0..256, two direct Stokes and matrix tests k = 2..22")


def blocks():
    for a in range(3, 10):
        d = a-1
        rows = [sp.eye(d).row(i) for i in range(d)]
        for j in range(25):
            rows.append((rows[j]-j*t*rows[j-1]).expand())
        P = []
        for k in range(26):
            P.append(sp.Poly(sum(factorial(k)//(factorial(i)*factorial(k-a*i))*u**i
                                 for i in range(k//a+1)), u))
            for prev in P[max(0, k-a+1):k]:
                assert P[-1].gcd(prev).degree() == 0
            f = P[-1].as_expr().subs(u, -t**d/a)
            block = sp.Matrix.vstack(*rows[k:k+d])
            assert sp.expand(block.det(method="domain-ge")-(-1)**(k*(d-1))*f) == 0
            g = sp.Poly(0, t)
            for i in range(d):
                minor = block.minor_submatrix(d-1, i)
                g = g.gcd(sp.Poly(minor.det(method="domain-ge"), t))
                if g.degree() == 0:
                    break
            assert g.degree() == 0
    print("Exact determinants, maximal minors and gap gcds for a = 3..9, k = 0..25")


def spectra_and_stokes():
    for a in range(3, 32, 2):
        d = a-1
        q = x**a-a*x+y*y
        for j in range(d):
            b = (x**(j+1)-d*int(j == d-1))/a
            c = x**j*y/2
            exact = ((sp.diff(b, x)+sp.diff(c, y))/z
                     + sp.diff(q, x)*b+sp.diff(q, y)*c)
            target = q*x**j+d*x**((j+1) % d)+(R(1, 2)+R(j+1, a))*x**j/z
            assert sp.expand(exact-target) == 0
        if a == 3:
            cubic = x**3+u*x*x-v*x
            depressed = sp.Poly(cubic.subs(x, x-u/3), x)
            assert depressed.nth(1) == -v-u**2/3
            assert sp.expand(3+2*u*(-u/6)+u**2/3) == 3
            assert ((3+2*R(1, 4)*2+R(1, 16)/3)/3)**3 == R(193, 144)**3
            assert ((3+2*(-R(1, 2))+R(1, 3))/3)**3 == R(343, 729)
            for omega in (-1, 1):
                assert sp.gcd(x**3-3*x+2*omega, x**2-2-2*omega*x) == 1
            continue
        # Trace on the critical algebra by the companion matrix.
        p = x**a+u*x*x-v*x
        A, B = R(a-2, a)*u, -R(a-1, a)*v
        assert sp.expand(p-(A*x*x+B*x)-x*sp.diff(p, x)/a) == 0
        for U, V in [(1, 0), (R(1, 4), a+1), (2, -3)]:
            X = sp.zeros(d)
            for i in range(d-1):
                X[i+1, i] = 1
            X[0, d-1], X[1, d-1] = R(V, a), -R(2, a)*U
            Y = X**a+U*(X**2)-V*X
            m = d//2
            assert Y.trace() == 0
            expected = A**m*d*v/a-m*A**(m-1)*B*(d-1)*2*u/a
            assert (Y**m).trace() == expected.subs({u: U, v: V})
    print("Stokes rows, eigenvalue obstructions and critical traces for odd a = 3..31")


if __name__ == "__main__":
    binary_bound()
    dyadic_polynomials()
    elliptic()
    blocks()
    spectra_and_stokes()
    print("All exact regression tests passed.")
