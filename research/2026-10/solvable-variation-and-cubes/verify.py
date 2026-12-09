"""Exact coefficient checks for product-phase integrals and upper triangular systems."""
from fractions import Fraction
from itertools import product
from math import factorial, prod


def coefficient(exponents, n):
    if n < 0:
        return Fraction(0)
    return Fraction(1, factorial(n) * prod(n + m + 1 for m in exponents))


def check_cubes():
    counts = [0, 0, 0]
    for dimension in range(2, 6):
        for m in product(range(3), repeat=dimension):
            for n in range(7):
                faces = [coefficient(m[:i] + m[i+1:], n) for i in range(dimension)]
                value = coefficient(m, n)
                shifted = coefficient(tuple(x + 1 for x in m), n - 1)
                for i, face in enumerate(faces):
                    assert (m[i] + 1) * value + shifted == face
                    counts[0] += 1
                    for j in range(i):
                        assert (m[i] - m[j]) * value == face - faces[j]
                        counts[1] += 1
                if len(set(m)) == 1:
                    assert value == Fraction(1, factorial(n) * (n + m[0] + 1)**dimension)
                    counts[2] += 1
    return counts


def check_triangular_products():
    for size in range(2, 8):
        value = [[int(i == j) for j in range(size)] for i in range(size)]
        for step in range(1, size + 1):
            factor = [[(step + i + j) if j > i else 0 for j in range(size)]
                      for i in range(size)]
            value = [[sum(value[i][k]*factor[k][j] for k in range(size))
                      for j in range(size)] for i in range(size)]
            assert all(value[i][j] == 0 for i in range(size)
                       for j in range(size) if j-i < step)
        assert all(x == 0 for row in value for x in row)


if __name__ == "__main__":
    stokes, differences, diagonal = check_cubes()
    check_triangular_products()
    print(f"{stokes} Stokes, {differences} face-difference and {diagonal} diagonal coefficients")
    print("Upper triangular products checked in dimensions 2 through 7")
