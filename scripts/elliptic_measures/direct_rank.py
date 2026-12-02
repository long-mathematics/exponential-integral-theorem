"""Independently derive the rank minor by exact modular integration.

Uses the defining integrals and two different primes. The differential
equation and its recurrence are never inputs to this calculation.
"""
from collections import defaultdict
from math import comb


def columns(prime, orders=152):
    inv = [0] + [pow(i, -1, prime) for i in range(1, 3*orders+6)]
    # 8q at x=1/2-u, y=uv; the second index is the degree in v^2.
    terms = {(0, 0): 11, (1, 0): -18, (2, 0): -12, (3, 0): 8, (2, 1): 8}
    power = {(0, 0): 1}
    result = []
    inv_scale = inv_factorial = 1
    for n in range(orders):
        m0 = mx = p0 = px = 0
        for (i, j), a in power.items():
            even = 2*a*inv[2*j+1] % prime
            m0 += even*inv[i+2]
            mx += even*inv[i+3]
            p0 += a*inv[i+1]
            px += a*inv[i+2]
        q0 = sum(2*comb(n,j)*pow(-11,n-j,prime)*pow(8,j,prime)*inv[2*j+1]
                 for j in range(n+1))
        eb = pow(11,n,prime)
        u = (pow(11,n+1,prime)-pow(-3,n+1,prime))*inv[8]*inv[n+1]
        nums = [int(n==0),m0,inv[2]*m0-mx,p0,inv[2]*p0-px,q0,eb,u]
        result.append([a*inv_scale*inv_factorial % prime for a in nums])
        if n+1 < orders:
            new = defaultdict(int)
            for (i,j),a in power.items():
                for (u_deg,v_deg),b in terms.items():
                    new[i+u_deg,j+v_deg] += a*b
            power = {k:a%prime for k,a in new.items()}
            inv_scale = inv_scale*inv[8] % prime
            inv_factorial = inv_factorial*inv[n+1] % prime
    return result


def determinant(prime):
    f = columns(prime)
    n = len(f)
    mat = [[f[k-j][i] if k>=j else 0 for i in range(8) for j in range(19)]
           for k in range(n)]
    det = 1
    for i in range(n):
        pivot = next((k for k in range(i,n) if mat[k][i]), None)
        if pivot is None:
            return 0
        if pivot != i:
            mat[i],mat[pivot] = mat[pivot],mat[i]
            det = -det
        row = mat[i]
        det = det*row[i] % prime
        recip = pow(row[i],-1,prime)
        for k in range(i+1,n):
            coeff = mat[k][i]*recip % prime
            if coeff:
                for j in range(i+1,n):
                    mat[k][j] = (mat[k][j]-coeff*row[j]) % prime
    return det % prime


if __name__ == "__main__":
    for p, expected in ((1009, 230), (1013, 509)):
        value = determinant(p)
        if value != expected:
            raise ArithmeticError(f"Unexpected determinant {value} modulo {p}, expected {expected}")
        print(f"direct-integral determinant modulo {p}: {value}")
