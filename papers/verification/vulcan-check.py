#!/usr/bin/env python3
"""Exact-arithmetic verification for the Vulcan constant papers.

Covers the v1.0 structural claims (error identity, exact gcd, reduced
denominator, exponent asymptotics), the v1.1 main route (telescoping
identity, series representation, and the hypotheses of the
Duverney-Kurosawa-Shiokawa criterion, Section 6 of the paper), and the
folding-CF proposal's checkable claims (consecutive-approximation
identity, x_n closed form, continued-fraction table, prefix
preservation). Version 1.2 adds the rational comparison identity and
finite certificates for the record theorem. See issue #212.

Run: python3 vulcan-check.py        (takes under a minute)
"""
from fractions import Fraction
from math import gcd
from random import Random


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
        # exact gcd and reduced denominator (2) in v1.2
        A = 0
        for d in big[:m]:
            A = A * b + d
        P = A * (B - 1)**2 + 1
        Q = b**m * (B - 1)**2
        assert gcd(P, Q) == b**(n - 1), (b, n)
        assert Q // gcd(P, Q) == b**(S(b, n - 1) - n + 1) * (B - 1)**2
    print(f"v1.0 claims hold for b={b}, n=2..{nmax}")


def check_dks(b, nmax):
    """Section 6 of the paper: telescoping lemma and DKS hypotheses."""
    big = digits(b, nmax + 2)

    def c_n(n):
        B = b**n
        return (Fraction(B*B - B + 1, (B - 1)**2)
                - Fraction(1, (b*B - 1)**2))

    # the two forms of c_n agree
    for n in range(1, nmax + 1):
        B = Fraction(b**n)
        assert c_n(n) == B/(B-1) + 1/(B-1)**2 - 1/(b*B-1)**2, (b, n)
        assert 1 < c_n(n) < 3, (b, n)

        # Equation (7) in v1.2: r_n - r_{n+1} = c_n / b^S_n, exactly
    # (approximation() at n=1 gives r_1 = 1/(b-1)^2, the empty prefix)
    assert approximation(big, b, 1) == Fraction(1, (b - 1)**2)
    for n in range(1, nmax + 1):
        r_n = approximation(big, b, n)
        r_next = approximation(big, b, n + 1)
        assert r_n - r_next == c_n(n) / b**S(b, n), (b, n)

    # telescoping: r_1 - r_N = sum of the series terms
    total = sum((c_n(n) / b**S(b, n) for n in range(1, nmax + 1)), Fraction(0))
    assert total == Fraction(1, (b - 1)**2) - approximation(big, b, nmax + 1)

    # growth bookkeeping: S_{n+1} - b S_n and S_{n+1} - 2 S_n
    for n in range(1, nmax + 1):
        assert S(b, n+1) - b*S(b, n) == sum(b**k for k in range(1, n+2)), (b, n)
        E = sum(b**k for k in range(1, n+2)) + (b - 2) * S(b, n)
        assert S(b, n+1) - 2*S(b, n) == E and E > 0, (b, n)

    # denominator hypothesis: den(c_n^2 / c_{n+1}) stays O(n) digits,
    # so log delta_n = O(2^n) = o(S_n log b)
    worst = max((c_n(n)**2 / c_n(n+1)).denominator.bit_length()
                for n in range(1, nmax + 1))
    assert worst < 16 * (nmax + 1) * b.bit_length() + 64
    print(f"v1.1 Section 6 claims hold for b={b}, n=1..{nmax} "
          f"(telescoping exact, max step-denominator {worst} bits)")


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


def check_comparison():
    """Exercise (6) for both signs of y-x, including unreduced competitors."""
    rng = Random(7)
    count = 0
    for _ in range(10000):
        x, y = (Fraction(rng.randint(-80, 80), rng.randint(1, 50)) for _ in range(2))
        p, q = rng.randint(-60, 60), rng.randint(1, 30)
        if x == y or Fraction(p, q) in (x, y):
            continue
        u, v = x.as_integer_ratio()
        A, D = (1 / (v**2 * (y - x))).as_integer_ratio()
        k = u*q - v*p
        h, j = D*q + A*v*k, D*p + A*u*k
        assert h == A*v**2*(q*y - p) and h*x - j == D*(q*x - p)
        assert 1/(q*(q*y - p)) == 1/(q*(q*x - p)) - D**2/(h*(h*x - j))
        count += 1
    print(f"v1.2 comparison identity holds for {count} rational triples")


def check_record(b, n):
    """Certify the unique minimizer of q^2 |V_b-p/q| below q_{n+1}."""
    # Construct an interval [P/R, (P+1)/R] directly from the digits.
    seq = digits(b, n + 1)
    P = 0
    for d in seq:
        P = b*P + d
    R = b**len(seq)
    r = approximation(seq, b, n)
    y = approximation(seq, b, n + 1)
    qn, limit = r.denominator, y.denominator

    # Check the step size, its denominator bound and the growth identity.
    B = b**n
    G = S(b, n) - 2*S(b, n - 1)
    assert S(b, n + 1) - 2*S(b, n) - G == ((b - 2)*n + b)*B
    c = (r - y) * b**S(b, n)
    t = 1 / (qn**2 * (r - y))
    assert t == b**(G + 2*n - 2) / ((B - 1)**4 * c)
    assert ((B - 1)**4 * c.numerator) % t.denominator == 0

    # Work in units of 1/R. The omitted digits change each scaled error
    # by at most q^2 units. Thus any rival must have scaled error < 1/2
    # at P/R itself, and by Legendre must be a convergent of P/R.
    upper = qn * abs(qn*P - r.numerator*R) + qn**2
    assert 2*(upper + limit**2) < R, (b, n)
    a, d = P, R
    p0, q0, p, q = 0, 1, 1, 0
    seen = False
    while d:
        digit, rem = divmod(a, d)
        a, d = d, rem
        p0, p = p, p0 + digit*p
        q0, q = q, q0 + digit*q
        if q >= limit:
            break
        if (p, q) == (r.numerator, qn):
            seen = True
        else:
            assert q * abs(q*P - p*R) - q**2 > upper, (b, n, q)
    assert seen, (b, n)


if __name__ == '__main__':
    for b in (2, 3, 4):
        check_v10(b, 6)
    for b in (2, 3, 4):
        check_dks(b, 6)
    check_v11(10)
    check_comparison()
    for b, start, end in [(2, 4, 9), (3, 2, 6), (4, 2, 5), (6, 2, 4), (10, 2, 3)]:
        for n in range(start, end + 1):
            check_record(b, n)
        print(f"v1.2 records certified for b={b}, n={start}..{end}")
