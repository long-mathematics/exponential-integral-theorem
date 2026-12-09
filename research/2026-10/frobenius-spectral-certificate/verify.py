"""Symbolic check in F_5[h], using the Paper VI monomial recurrence."""
from math import comb
from sympy import Poly, symbols

h = symbols('h')
def p(x):
    return Poly(x, h, modulus=5)


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def scale(c,a):
    return tuple(x*c for x in a)


if __name__=='__main__':
    basis=[(p(1),p(0)),(p(0),p(1))]
    for k in range(2,38):
        v=basis[k-2]
        if k>2:
            v=add(v,scale(p(2*(k-2)*h),basis[k-3]))
        basis.append(v)

    def reduce_power(k, extra=0):
        out=(p(0),p(0))
        for i in range(k+1):
            out=add(out,scale(comb(k,i)*pow(3,k-i,5),basis[i+extra]))
        return out

    first=[(1,0),(-2,1),(0,1),(1+2*h,-2),(1-h,-h)]
    for i,(a,b) in enumerate(first):
        actual=reduce_power(i)
        assert actual==(p(a),p(b)) and actual[0].gcd(actual[1]).degree()==0
    (a,c),(b,d)=reduce_power(5),reduce_power(5,1)
    assert (a,b,c,d)==tuple(map(p,(3-2*h,1+h**2,1,3+2*h)))
    assert a*d-b*c==p(3)
    for k in range(32):
        u,v=reduce_power(k)
        assert reduce_power(k+5)==(a*u+b*v,c*u+d*v)
    print('Five primitive residue vectors, the polynomial transfer matrix, determinant 3, and 32 block recurrences verified.')
