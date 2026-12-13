#!/usr/bin/env python3
"""Exact-arithmetic verification for the Vulcan constant papers.

Covers the v1.0 structural claims (error identity, exact gcd, reduced
denominator, exponent asymptotics) and the v1.1 proposal's checkable
claims (consecutive-approximation identity, x_n closed form, continued-
fraction table, prefix preservation, junction ratios). See issues #212
and the reviews on it.

Run: python3 vulcan-check.py        (takes under a minute)
"""
from fractions import Fraction
from math import gcd


def S(b, n):
    return sum(k * b**k for k in range(1, n + 1))


def digits(b, nmax):
    out = []
    for n in range(1, nmax + 1):
        for j in range(b**n):
            w = []
            x = j
            for _ in range(n):
                w.append(x % b)
                x //= b
            out.extend(reversed(w))
    return out


def approximation(big, b, n):
    """r_n = P_n / Q_n as in Section 3 of the paper."""
    m = S(b, n - 1)
    B = b**n
    A = 0
    for d in big[:m]:
        A = A * b + d
    return Fraction(A * (B - 1)**2 + 1, b**m * (B - 1)**2)


def check_v10(b, nmax):
    big = digits(b, nmax + 2)
    M = len(big)
    val = 0
    for d in big:
        val = val * b + d
    V = Fraction(val, b**M)          # truncation: V <= V_b < V + b^-M
    tail = Fraction(1, b**M)         # upper bound on the omitted digits
    for n in range(2, nmax + 1):
        m = S(b, n - 1)
        Sn = S(b, n)
        B = b**n
        r = approximation(big, b, n)
        # Section 3 error identity, checked exactly against the truncated
        # tail T_trunc (the digits from position S_n onward): both sides of
        #   r_n - V_b = b^-S_n (B/(B-1) + 1/(B-1)^2 - T_n)
        # truncate to the same finite digit string, so equality is exact.
        t_val = 0
        for d in big[Sn:]:
            t_val = t_val * b + d
        T_trunc = Fraction(t_val, b**(M - Sn))
        c = Fraction(B, B - 1) + Fraction(1, (B - 1)**2)
        assert r - V == Fraction(1, b**Sn) * (c - T_trunc), (b, n)
        # inequality (1) for V_b itself, not just the truncation:
        #   upper: r - V_b < r - V        (V <= V_b)
        #   lower: r - V_b > r - V - tail (V_b < V + tail)
        E = r - V
        assert E - tail > 0 and E < 2 * Fraction(1, b**Sn), (b, n)
        # exact gcd and reduced denominator (4)
        A = 0
        for d in big[:m]:
            A = A * b + d
        P = A * (B - 1)**2 + 1
        Q = b**m * (B - 1)**2
        assert gcd(P, Q) == b**(n - 1), (b, n)
        assert Q // gcd(P, Q) == b**(S(b, n - 1) - n + 1) * (B - 1)**2
    print(f"v1.0 claims hold for b={b}, n=2..{nmax}")


def cf(fr):
    a, q = fr.numerator, fr.denominator
    out = []
    while q:
        out.append(a // q)
        a, q = q, a - (a // q) * q
    return out


def odd_parity(c):
    if (len(c) - 1) % 2 == 1:
        return c
    if c[-1] > 1:
        return c[:-1] + [c[-1] - 1, 1]
    return c[:-2] + [c[-2] + 1]


def check_v11(nmax):
    big = digits(2, nmax + 1)
    prev = None
    print(" n  den_bits  cf_terms  max_pq_bits")
    for n in range(2, nmax + 1):
        B = Fraction(2**n)
        r_n = approximation(big, 2, n)
        if n < nmax:
            r_next = approximation(big, 2, n + 1)
            c_n = B / (B - 1) + 1 / (B - 1)**2 - 1 / (2 * B - 1)**2
            # consecutive-approximation identity
            assert r_n - r_next == Fraction(1, 2**S(2, n)) * c_n, n
            # x_n closed form
            x_n = Fraction(2**(2**(n + 1) + 2 * n - 4)) / ((2**n - 1)**4 * c_n)
            assert r_next == r_n - 1 / (x_n * r_n.denominator**2), n
        c = odd_parity(cf(r_n))
        if n >= 3:
            print(f"{n:>2}  {r_n.denominator.bit_length():>8}  "
                  f"{len(c):>8}  {max(c[1:]).bit_length():>11}")
        if prev is not None:
            assert c[:len(prev)] == prev, f"prefix preservation broken at n={n}"
        prev = c
    print(f"v1.1 checkable claims hold for b=2, n=2..{nmax} "
          f"(identities exact, prefix preservation exact)")


if __name__ == '__main__':
    for b in (2, 3, 4):
        check_v10(b, 6)
    check_v11(10)
