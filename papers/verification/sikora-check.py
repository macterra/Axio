#!/usr/bin/env python3
"""Finite parts of Sikora-Champernowne.md. Run with python3, without -O."""
from fractions import Fraction as F
from itertools import permutations
from math import gcd, isqrt, prod

if not __debug__:
    raise RuntimeError("Assertions are required")


def S(b, n):
    return sum(i*(b-1)*b**(i-1) for i in range(1, n+1))


def step(b, n):
    B = b**n
    c = 1 + F(B, (B-1)**2) - F(B, b*B-1) - F(1, (b*B-1)**2)
    return c / b**S(b, n)


def convergent(b, n):
    """Build the prefix directly, independently of the step formula."""
    prefix = 0
    for i in range(1, n):
        B = b**i
        for j in range(B//b, B):
            prefix = prefix*B + j
    m = S(b, n-1)
    B = b**n
    L = B//b
    r = (prefix + F(L, B-1) + F(1, (B-1)**2)) / b**m
    if n == 1:
        assert r == F(b, (b-1)**2)
    else:
        d = gcd(b, 2)
        assert r.denominator*d == b**(m-n+1)*(B-1)**2
        trunc = (prefix + F(1, b)) / b**m
        assert r.numerator - r.denominator*trunc == F(B+b-1, B*d)
    return r


def odd_expansion(r):
    a, b = r.as_integer_ratio()
    terms = []
    while b:
        digit, rem = divmod(a, b)
        terms.append(digit)
        a, b = b, rem
    if len(terms) % 2:
        terms[-1:] = [terms[-1]-1, 1]
    return terms


def check_records():
    # Base, first n, last n and certificate (index, intervening maximum).
    cases = {
        2: (3, 7, [(6, 6), (14, 285), (30, 38), (64, 132), (152, 919)]),
        3: (2, 3, [(6, 9), (18, 577)]),
        4: (2, 2, [(12, 157)]),
        5: (1, 2, [(4, 20), (10, 22)]),
        6: (1, 1, [(4, 9)]),
    }
    for b in range(2, 28):
        first, last, expected = cases.get(b, (1, 1, None))
        certificate = []
        x = convergent(b, first)
        for n in range(first, last+1):
            y = convergent(b, n+1)
            assert x-y == step(b, n)
            a, c = odd_expansion(x), odd_expansion(y)
            j = len(a)
            assert c[:j] == a
            H = c[j]
            intervening = max(c[j+1:])
            certificate.append((j, intervening))
            length = S(b, n)-2*S(b, n-1)-2*n-1+3*(b == 2)+(b == 4)
            assert b**(length-1) <= H < b**length, (b, n)
            if n == first:
                if b >= 5:
                    assert a == [0, b-2, b-1, 1]
                else:
                    assert max(a) == {2: 6, 3: 37, 4: 7}[b]
            if (b, n) == (2, 3):
                assert H == 5 and intervening == max(a) == 6
            elif (b, n) == (5, 1):
                assert c[j:] == [1, 2, 2, 18, 1, 20]
            else:
                assert H > max(max(a), intervening), (b, n)
            if (b, n) == (6, 1):
                assert H == 10 and c[8] == 9
            if (b, n) == (2, 4):
                assert H == 298
            x = y
        if expected:
            assert certificate == expected
        else:
            assert j == 4
        print(f"base {b:2}: {certificate}")


def cubic(t):
    return ((10*t-11)*t+12)*t-2


def resultant():
    # Leibniz determinant of the Sylvester matrix of F(t), F(10t).
    rows = []
    for k in (1, 10):
        coeff = [10*k**3, -11*k**2, 12*k, -2]
        for i in range(3):
            rows.append([0]*i + coeff + [0]*(2-i))
    value = 0
    for perm in permutations(range(6)):
        inv = sum(a > b for i, a in enumerate(perm) for b in perm[i+1:])
        value += (-1)**inv * prod(row[j] for row, j in zip(rows, perm))
    return abs(value)


def check_primes():
    assert resultant() == 2**5 * 3**6 * 5**3 * 157 * 11393
    for p, order, roots in [(157, 78, []), (11393, 11392, [(7469, 6434)])]:
        assert all(p % i for i in range(2, isqrt(p)+1))
        hits = []
        x = 1
        for i in range(p-1):
            if cubic(x) % p == cubic(10*x) % p == 0:
                hits.append((i, x))
            x = 10*x % p
            if x == 1:
                break
        assert i+1 == order and hits == roots
        print(f"prime {p}: order {order}, simultaneous roots {hits}")

    p = 11393
    m = p*p
    phi = p*(p-1)

    def residue(n):
        L = pow(10, n-1, m)
        T = (9*n*pow(10, n-1, phi)-1) % phi
        return (cubic(10*L)*(L-1)**2 - pow(10, T, m)*cubic(L)*(100*L-1)**2) % m

    for n, expected in [(7470, 4668), (21287726, 0)]:
        assert n % (p-1) == 7470
        test = residue(n)
        assert test == p*expected
        print(f"block {n}: residue modulo p^2 = {test}, e = {1 if test else 2}")

    # The Remark in Section 6, certified without the affine argument:
    # scan every eligible block in one period, counting the roots of (11)
    # outright. The expression depends on n only through L = 10^(n-1) mod
    # p^2, u = 10^(n-1) mod phi and 9n mod phi; all three return to their
    # starting values after 11*p steps of k (asserted below), which proves
    # the period, so the scan is exhaustive.
    step_m = pow(10, 11392, m)
    step_phi = pow(10, 11392, phi)
    L0, u0 = pow(10, 7469, m), pow(10, 7469, phi)
    L, u, n = L0, u0, 7470
    roots = []
    for k in range(11*p):
        T = (9*n*u - 1) % phi
        value = (cubic(10*L)*(L-1)**2 - pow(10, T, m)*cubic(L)*(100*L-1)**2) % m
        assert value % p == 0, k
        if value == 0:
            roots.append((k % 11, n))
        L, u, n = L*step_m % m, u*step_phi % phi, n+11392
    assert (L, u, 9*n % phi) == (L0, u0, 9*7470 % phi)
    assert sorted(j for j, n in roots) == list(range(11))
    assert sorted(n for j, n in roots)[:4] == [21287726, 129773742, 223586862, 403022254]
    print("e=2 blocks: 11 roots in one full period, one per class k mod 11")

    # Independent direct test at the first exception using full 7470-digit B.
    L = 10**7469
    assert gcd(9*(10*L-1)**2*cubic(10*L), 9*(100*L-1)**2*cubic(L)) == 13122*p
    for e, jump in enumerate([0, 9, 17]):
        assert 92*p**(2*e)*10**138 - 2 > 10**(139+jump)
        assert 99*p**(2*e)*10**138 < 10**(140+jump)


def check_child(n, index, length):
    w, x, y = (convergent(10, j) for j in (n-1, n, n+1))
    delta, gap = x-y, w-x
    assert delta == step(10, n) and gap == step(10, n-1)
    z = x - delta*gap/(gap-delta)
    terms = odd_expansion(y)
    i = len(odd_expansion(x))
    assert terms[i] > max(terms[:i])
    assert terms[i+1:].count(terms[index]) == 1
    assert max(terms[i+1:]) == terms[index]
    assert 10**(length-1) <= terms[index] < 10**length
    assert max(terms[i+1:index]+terms[index+1:]) < 10**(length-1)
    a, b = 1, 0
    for t in reversed(terms[:index]):
        a, b = t*a + b, a
    assert z == F(a, b)

    B, L = 10**n, 10**(n-1)
    U, V, W = B-1, 10*B-1, L-1
    # Test the inverse transformation on the original reduced fractions.
    m, s = S(10, n-1), S(10, n)
    u, v = x.as_integer_ratio()
    a, b = w.as_integer_ratio()
    A = 4*10**(s-2*m+n-2)*V**2
    D = 9*U**2*cubic(B)
    assert A*v**2*delta == D
    k = v*a-u*b
    assert 4*k == 9*10**(S(10, n-2)-n+2)*cubic(L)
    j, h = D*a-A*u*k, D*b-A*v*k
    assert gcd(j, h) == 13122 and F(j, h) == z
    # Bracket the signed error using the full omitted-tail bound.
    scaled = (y-z)*10**(2*s-m+1)
    assert abs(scaled-(9-F(80, B))) + F(1, B**3) < F(5, B)
    assert S(10, n+1)-(2*s-m+1) > 3*n+1

    P, rem = divmod(45*U**2*cubic(L)*V**2, 13122)
    assert rem == 0
    Q, rem = divmod(45*U**2*cubic(B)*W**2, 13122)
    assert rem == 0
    T, Z = 9*n*L-1, S(10, n-2)-n+1
    assert z.denominator == 10**Z*(10**T*P-Q)
    if n == 3:
        assert P-1 == 3384585496849525154 and 10**18-Q == 664929355687517845
    print(f"decimal child at coefficient {index}: {length} digits, exact fraction checked")


if __name__ == '__main__':
    check_records()
    check_primes()
    check_child(3, 101, 140)
    check_child(4, 357, 2468)
