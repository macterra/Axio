# On the Transcendence and Normality of the Vulcan Constant

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.12

## Abstract

The Vulcan constant, catalogued as OEIS A308705, is obtained by concatenating all finite nonempty binary words in order of increasing length and lexicographic order within each length. We generalize this construction to arbitrary integer bases and prove that every resulting constant is transcendental by constructing rational approximations satisfying Ridout's extension of Roth's theorem. We also provide an elementary proof of the previously established normality of these constants in their respective bases and determine their irrationality exponents exactly: $\mu(V_b) = b$ for every base $b \geq 2$. In particular the binary Vulcan constant has irrationality exponent two, the value taken by almost all real numbers. The exponent is obtained by expressing the approximation error as a telescoping series of rational terms and applying a criterion of Duverney, Kurosawa, and Shiokawa for fast converging series.

## 1. Introduction

Champernowne's constant, introduced in 1933, was the first explicitly constructed normal number. Its transcendence was subsequently established by Mahler in 1937.

A related construction concatenates all finite digit strings, including those containing leading zeros, ordered first by length and then lexicographically. The decimal expansion of the resulting binary constant was submitted by the author to the On-Line Encyclopedia of Integer Sequences in 2019 as [A308705](https://oeis.org/A308705).

We refer to this number as the Vulcan constant:

$$
V = 0.01000110110000010100111001\ldots_2
$$

Its decimal expansion begins

$$
V = 0.2763871172794865237341986762\ldots
$$

The underlying binary sequence is catalogued as OEIS [A076478](https://oeis.org/A076478), the binary Champernowne sequence; the ordering it embodies — by length, then lexicographically within each length — is the shortlex order.

Although the normality of this construction follows from classical results, its transcendence admits a particularly direct proof using rational approximations with denominators containing large powers of the base.

## 2. Definition and preliminary results

Let $b \geq 2$ be an integer and define the alphabet

$$
\mathcal A_b = \lbrace 0, 1, \ldots, b-1 \rbrace.
$$

Let $W_n$ denote the concatenation, in lexicographic order, of all words of length $n$ over this alphabet.

Define the generalized Vulcan constant by

$$
V_b = 0.W_1 W_2 W_3 \cdots_b.
$$

In particular, the original Vulcan constant is $V_2$.

The length of $W_n$ is

$$
L_n = n b^n.
$$

Define the cumulative length

$$
S_n = \sum_{k=1}^{n} k b^k, \qquad S_0 = 0.
$$

Elementary summation gives

$$
S_n = \frac{b - (n+1)b^{n+1} + n b^{n+2}}{(b-1)^2}.
$$

Consequently,

$$
\lim_{n\to\infty} \frac{S_n}{S_{n-1}} = b.
$$

**Lemma 1.** Every $V_b$ is irrational.

*Proof.* The expansion contains arbitrarily long runs of zeros and arbitrarily long runs of the digit $b-1$. An eventually periodic expansion containing two distinct digits cannot have arbitrarily long runs of either digit. The expansion is therefore not eventually periodic. Since every rational number has an eventually periodic expansion in an integer base, $V_b$ is irrational. ∎

## 3. Transcendence

**Theorem 1.** For every integer $b \geq 2$, the generalized Vulcan constant $V_b$ is transcendental.

### Proof

Fix $b$ and write

$$
B = b^n, \qquad m = S_{n-1}.
$$

Let $A_n$ be the integer represented in base $b$ by the prefix consisting of the first $m$ digits of $V_b$.

The next $nB$ digits consist of the successive integers

$$
0, 1, 2, \ldots, B-1
$$

each represented by exactly $n$ digits, including leading zeros.

There consequently exists a real number $T_n$, with $0 \leq T_n < 1$, such that

$$
V_b = b^{-m} \left( A_n + \sum_{j=0}^{B-1} \frac{j}{B^{j+1}} + B^{-B} T_n \right).
$$

The geometric series identity

$$
\sum_{j=0}^{\infty} \frac{j}{B^{j+1}} = \frac{1}{(B-1)^2}
$$

suggests the rational approximation

$$
r_n = b^{-m} \left( A_n + \frac{1}{(B-1)^2} \right).
$$

Write this approximation as

$$
r_n = \frac{P_n}{Q_n},
$$

where

$$
P_n = A_n (B-1)^2 + 1
$$

and

$$
Q_n = b^m (B-1)^2.
$$

The discarded tail of the infinite series is

$$
\sum_{j=B}^{\infty} \frac{j}{B^{j+1}} = B^{-B} \left( \frac{B}{B-1} + \frac{1}{(B-1)^2} \right).
$$

It follows that

$$
r_n - V_b = b^{-S_n} \left( \frac{B}{B-1} + \frac{1}{(B-1)^2} - T_n \right).
$$

For $n \geq 2$, the expression in parentheses is strictly positive and less than two. Hence

$$
0 < r_n - V_b < 2 b^{-S_n}. \tag{1}
$$

We now apply Ridout's theorem.

Let $\mathcal P$ be the finite set of prime divisors of $b$. Ridout's extension of Roth's theorem states that for any irrational algebraic real number $\alpha$ and any $\varepsilon > 0$, the inequality

$$
\left( \prod_{p \in \mathcal P} |q|_p \right) \left| \alpha - \frac{a}{q} \right| < q^{-2-\varepsilon} \tag{2}
$$

has only finitely many solutions in reduced rational numbers $a/q$, with $q > 0$.

Here the $p$-adic absolute value is defined by

$$
|q|_p = p^{-v_p(q)}.
$$

Since $B - 1$ is coprime to $b$,

$$
\prod_{p \in \mathcal P} |Q_n|_p = b^{-m}.
$$

Also,

$$
Q_n < b^{m+2n}.
$$

Combining these observations with (1) gives

$$
Q_n^{2+\varepsilon} \left( \prod_{p \in \mathcal P} |Q_n|_p \right) |V_b - r_n| < 2 b^{(1+\varepsilon)m + (4+2\varepsilon)n - S_n}.
$$

Choose any positive $\varepsilon$ satisfying

$$
0 < \varepsilon < b - 1.
$$

Because

$$
\frac{S_n}{m} \longrightarrow b
\qquad\text{and}\qquad
\frac{n}{m} \longrightarrow 0,
$$

we obtain

$$
\lim_{n\to\infty} Q_n^{2+\varepsilon} \left( \prod_{p \in \mathcal P} |Q_n|_p \right) |V_b - r_n| = 0. \tag{3}
$$

It remains to account for reduction to lowest terms. Let

$$
d_n = \gcd(P_n, Q_n), \qquad q_n = \frac{Q_n}{d_n}.
$$

Then, using $\prod_{p \in \mathcal P} p^{v_p(d_n)} \leq d_n \leq d_n^{2+\varepsilon}$,

$$
q_n^{2+\varepsilon} \prod_{p \in \mathcal P} |q_n|_p
= Q_n^{2+\varepsilon} \prod_{p \in \mathcal P} |Q_n|_p
\cdot d_n^{-2-\varepsilon} \prod_{p \in \mathcal P} p^{v_p(d_n)}
\leq Q_n^{2+\varepsilon} \prod_{p \in \mathcal P} |Q_n|_p.
$$

Thus reduction cannot invalidate (3).

By Lemma 1, $V_b$ is irrational. Since the rational approximations converge to $V_b$ and none equals it, they contain infinitely many distinct reduced fractions. Equation (3) therefore supplies infinitely many solutions to Ridout's inequality.

This contradicts the assumption that $V_b$ is algebraic.

$$
\boxed{V_b \text{ is transcendental for every } b \geq 2.}
$$

∎

**Corollary 1.** The Vulcan constant, OEIS A308705, is transcendental.

## 4. Normality

**Theorem 2 (classical).** For every integer $b \geq 2$, the generalized Vulcan constant $V_b$ is normal in base $b$.

### Proof

Fix a word $u$ of length $k$ over $\mathcal A_b$. Let $C_u(N)$ denote the number of occurrences of $u$ wholly contained within the first $N$ digits of $V_b$.

We must establish

$$
\lim_{N\to\infty} \frac{C_u(N)}{N} = b^{-k}.
$$

Consider first a complete block $W_n$, where $n \geq k$.

At any fixed position within its constituent words, exactly $b^{n-k}$ of the $b^n$ words contain $u$ at that position.

Summing over all possible internal positions gives

$$
(n-k+1) b^{n-k}
$$

occurrences of $u$ contained wholly within individual words.

There are at most

$$
(k-1)(b^n - 1)
$$

additional occurrences crossing boundaries between words. Thus, writing $C_u(W_n)$ for the occurrence count within $W_n$,

$$
C_u(W_n) = n b^{n-k} + O_k(b^n).
$$

Since $W_n$ has length $n b^n$, its relative frequency is

$$
\frac{C_u(W_n)}{|W_n|} = b^{-k} + O_k\!\left(\frac{1}{n}\right).
$$

To establish normality, however, we must also consider prefixes ending partway through a block.

Suppose a prefix of $W_n$ contains its first $M$ complete words. At internal position $i$, indexed from zero, the occurrence indicator for $u$ is periodic as a function of the integer represented by the word, with period

$$
b^{n-i}.
$$

Within each complete period, the frequency is exactly $b^{-k}$. Consequently, the discrepancy over the first $M$ words is bounded by one period.

Summing these discrepancies over all internal positions gives

$$
\sum_{i=0}^{n-k} b^{n-i} = O(b^n).
$$

Accounting for occurrences crossing word boundaries and for the final incomplete word, the discrepancy in any prefix of $W_n$ is therefore $O_k(b^n)$.

Now choose $n$ so that

$$
S_{n-1} \leq N < S_n.
$$

Summing the discrepancies of the completed blocks and the final partial block yields

$$
C_u(N) = N b^{-k} + O_k(b^n).
$$

Since

$$
N \geq S_{n-1} \geq (n-1) b^{n-1},
$$

we conclude that

$$
\frac{C_u(N)}{N} = b^{-k} + O_{b,k}\!\left(\frac{1}{n}\right).
$$

Taking the limit establishes normality.

$$
\boxed{V_b \text{ is normal in base } b.}
$$

∎

**Corollary 2.** The Vulcan constant is normal in base 2.

## 5. Irrationality exponents

The rational approximations constructed in Section 3 also provide quantitative information about the Diophantine properties of the generalized Vulcan constants.

Recall that the irrationality exponent of an irrational real number $\alpha$ is

$$
\mu(\alpha) = \sup\left\lbrace \tau : 0 < \left| \alpha - \frac{a}{q} \right| < q^{-\tau} \text{ infinitely often} \right\rbrace,
$$

where the fractions are reduced.

**Theorem 3.** The generalized Vulcan constants satisfy

$$
\boxed{
2 \leq \mu(V_2) \leq 3,
\qquad
\mu(V_b) = b \quad\text{for } b \geq 3.
}
$$

For $b = 2$ the lower bound is the trivial one valid for every irrational number; the elementary method of this section yields no improvement over it. Section 6 closes the gap by a different method, which determines the exponent exactly in every base; the present proof is retained because it exhibits the explicit convergents and their reduced denominators.

### Proof

We first determine the reduced denominator of $r_n$. Assume $n \geq 2$.

Put

$$
D_n = (b^n - 1)^2.
$$

The numerator is $A_n D_n + 1$, which is coprime to $D_n$.

Moreover, the prefix represented by $A_n$ ends with the final two words of $W_{n-1}$, which in lexicographic order are $(b-1)^{n-2}(b-2)$ and $(b-1)^{n-1}$. The prefix therefore ends with exactly $n-1$ consecutive digits equal to $b-1$, preceded by the digit $b-2$. Hence

$$
A_n + 1 = b^{n-1} U_n, \qquad \gcd(U_n, b) = 1.
$$

Since

$$
D_n \equiv 1 \pmod{b^n},
$$

the exact common divisor of the numerator and denominator is

$$
\gcd(P_n, Q_n) = b^{n-1}.
$$

The reduced denominator is consequently

$$
q_n = b^{S_{n-1} - n + 1} (b^n - 1)^2. \tag{4}
$$

Writing

$$
E_n = |V_b - r_n|,
$$

the exact error expression from Section 3 gives

$$
E_n = b^{-S_n} (1 + o(1)),
$$

because the expansion of $T_n$ begins with $n+1$ zeros, so that $T_n \to 0$, while $B/(B-1) + 1/(B-1)^2 \to 1$.

By (4),

$$
\log_b q_n = S_{n-1} + n + 1 + o(1).
$$

We obtain

$$
\lim_{n\to\infty} \frac{-\log E_n}{\log q_n} = b. \tag{5}
$$

This immediately establishes

$$
\mu(V_b) \geq b.
$$

For the upper bound, define

$$
H_n = \frac{1}{2 q_n E_n}.
$$

By (5) and the asymptotics of $S_n$,

$$
\frac{\log H_n}{\log q_n} \longrightarrow b - 1,
\qquad
\frac{\log q_n}{\log q_{n-1}} \longrightarrow b.
$$

The sequence $H_n$ is therefore eventually strictly increasing and unbounded.

For an arbitrary reduced fraction $a/q$ with sufficiently large denominator, choose $n$ so that

$$
H_{n-1} < q \leq H_n.
$$

If $a/q \neq r_n$, separation of distinct rational numbers gives

$$
\left| \frac{a}{q} - r_n \right| \geq \frac{1}{q q_n}.
$$

By the definition of $H_n$,

$$
E_n \leq \frac{1}{2 q q_n}.
$$

The triangle inequality now gives

$$
\left| V_b - \frac{a}{q} \right| \geq \frac{1}{2 q q_n}.
$$

The asymptotic relations above imply

$$
q_n \leq q^{b/(b-1) + o(1)}.
$$

Thus, for these fractions,

$$
\left| V_b - \frac{a}{q} \right| \geq q^{-1 - b/(b-1) - o(1)}.
$$

For fractions equal to $r_n$, equation (5) applies directly.

Combining the two cases gives

$$
b \leq \mu(V_b) \leq \max\left\lbrace b,\ 1 + \frac{b}{b-1} \right\rbrace.
$$

For $b \geq 3$, the maximum equals $b$. For $b = 2$, it equals three. This proves the theorem. ∎

**Corollary 3.** No generalized Vulcan constant is a Liouville number.

## 6. The exact irrationality exponent in every base

The obstruction at $b = 2$ in Theorem 3 is structural: the quality of the approximations $r_n$ is governed by the ratio $S_n / S_{n-1} \to b$, and at $b = 2$ this ratio tends to exactly $2$, the boundary below which the convergent-based argument says nothing beyond the trivial bounds. The difficulty disappears when the error $r_1 - V_b$ is written as a series whose consecutive terms are compared by their *difference* of exponents rather than their ratio.

**Lemma 2.** For every $n \geq 1$, with $B = b^n$,

$$
r_n - r_{n+1} = \frac{c_n}{b^{S_n}},
\qquad
c_n = \frac{B^2 - B + 1}{(B-1)^2} - \frac{1}{(bB-1)^2},
$$

and $1 < c_n < 3$.

*Proof.* Write $m = S_{n-1}$, so that $S_n = m + nB$. The block $W_n$ represents the integer

$$
C_n = \sum_{j=0}^{B-1} j \, B^{B-1-j},
$$

and therefore $A_{n+1} = A_n b^{nB} + C_n$, where $b^{nB} = B^B$. Since $r_n = b^{-m} ( A_n + (B-1)^{-2} )$ and $r_{n+1} = b^{-S_n} ( A_{n+1} + (bB-1)^{-2} )$, the prefix terms cancel and

$$
r_n - r_{n+1}
= b^{-S_n} \left( \frac{B^B}{(B-1)^2} - C_n - \frac{1}{(bB-1)^2} \right).
$$

From $\sum_{j=0}^{\infty} j B^{-j} = B/(B-1)^2$ we get $B^B/(B-1)^2 = B^{B-1} \sum_{j=0}^{\infty} j B^{-j}$, hence

$$
\frac{B^B}{(B-1)^2} - C_n = B^{B-1} \sum_{j=B}^{\infty} j B^{-j}
= \frac{B^2 - B + 1}{(B-1)^2},
$$

using $\sum_{j \geq N} j x^j = x^N ( N(1-x) + x ) / (1-x)^2$ with $x = 1/B$ and $N = B$. This proves the identity. For the bounds, write $c_n = 1 + B/(B-1)^2 - (bB-1)^{-2}$. Since $(bB-1)^2 > (B-1)^2$ and $B \geq 2$, the last term satisfies $(bB-1)^{-2} < (B-1)^{-2} \leq B/(B-1)^2$, so $c_n > 1$. The middle term $B/(B-1)^2$ is decreasing in $B$ and attains its maximum value $2$ at $B = 2$, where $c_1 = 3 - \tfrac{1}{9} = \tfrac{26}{9}$; hence $c_n \leq \tfrac{26}{9} < 3$ for all $b$ and $n$. ∎

Since $0 < r_n - V_b < 2 b^{-S_n} \to 0$ by inequality (1), the differences telescope and, writing $X_n = b^{S_n} / c_n$,

$$
r_1 - V_b = \sum_{n=1}^{\infty} \frac{c_n}{b^{S_n}} = \sum_{n=1}^{\infty} \frac{1}{X_n},
$$

with $r_1 = (b-1)^{-2}$. Equivalently,

$$
V_b = \frac{1}{(b-1)^2} - \sum_{n=1}^{\infty} \frac{c_n}{b^{S_n}}.
$$

**Theorem 4.** For every integer $b \geq 2$,

$$
\boxed{\mu(V_b) = b.}
$$

In particular $\mu(V_2) = 2$.

### Proof

We apply the criterion of Duverney, Kurosawa, and Shiokawa (Theorem 1 of their paper): if $\lbrace x_n \rbrace$ is a sequence of rational numbers greater than one with $x_{n+1} \geq x_n^2$ for all sufficiently large $n$, if $\varepsilon_n \in \lbrace -1, 1 \rbrace$, and if the denominators $\delta_1 = \mathrm{den} x_1$, $\delta_{n+1} = \delta_n^2 \mathrm{den} ( x_{n+1} / x_n^2 )$ satisfy $\log \delta_{n+1} = o( \log x_n )$, then

$$
\mu\!\left( \sum_{n=1}^{\infty} \frac{\varepsilon_n}{x_n} \right)
= \limsup_{n\to\infty} \frac{\log x_{n+1}}{\log x_n}.
$$

We verify the hypotheses for $x_n = X_n$ with $\varepsilon_n = 1$.

*The terms are rational and exceed one.* Immediate from $X_n = b^{S_n} / c_n$ with $1 < c_n < 3 < b^{S_n}$.

*Growth.* Using $S_{n+1} - b S_n = \sum_{k=1}^{n+1} b^k$, which follows by comparing coefficients in the defining sums,

$$
\frac{X_{n+1}}{X_n^2}
= b^{\,S_{n+1} - 2 S_n} \cdot \frac{c_n^2}{c_{n+1}}
> \frac{1}{3} \, b^{\,E_n},
\qquad
E_n = \sum_{k=1}^{n+1} b^k + (b-2) S_n.
$$

For every $b \geq 2$ the exponent $E_n$ is positive and tends to infinity; at $b = 2$ it equals $2^{n+2} - 2$. Hence $X_{n+1} \geq X_n^2$ for all sufficiently large $n$, in every base — including the boundary base $b = 2$, where the *ratio* $S_{n+1}/S_n$ tends to exactly $2$ but the *difference* $S_{n+1} - 2S_n$ still diverges.

*Denominators.* Since $E_n > 0$, the power of $b$ in $X_{n+1}/X_n^2$ is a positive integer, so $\mathrm{den}( X_{n+1} / X_n^2 )$ divides $\mathrm{den}( c_n^2 / c_{n+1} )$. Writing $c_n$ over the denominator $(B-1)^2 (bB-1)^2$, both numerator and denominator of $c_n$ are positive integers smaller than $b^{8(n+1)}$, so $\log \mathrm{den}( c_n^2 / c_{n+1} ) = O(n)$. The recurrence then gives $\log \delta_n = O(2^n)$, while

$$
\log x_n = S_n \log b - \log c_n \geq ( n b^n - 2 ) \log b.
$$

Therefore $\log \delta_{n+1} / \log x_n = O( 2^n / ( n b^n ) ) \to 0$ for every $b \geq 2$, which is the required condition. At $b = 2$ the quotient decays only like $1/n$: binary is exactly the base at which this hypothesis is tight, though still satisfied.

*The exponent.* Since $c_n$ is bounded,

$$
\limsup_{n\to\infty} \frac{\log X_{n+1}}{\log X_n}
= \lim_{n\to\infty} \frac{S_{n+1}}{S_n}
= b.
$$

The criterion yields $\mu( r_1 - V_b ) = b$. The irrationality exponent is invariant under the map $x \mapsto r_1 - x$ with $r_1$ rational, so $\mu(V_b) = b$. ∎

**Corollary 4.** The Vulcan constant, OEIS A308705, has irrationality exponent $2$: it is approximable by rationals no better than almost every real number, despite its explicit digit structure.

**Remark 1.** Theorem 4 recovers Theorem 3 for $b \geq 3$ in one stroke, but Theorem 3 is not thereby made redundant: its convergents and reduced denominators (4) are explicit, which the series criterion does not provide.

**Remark 2.** Theorem 4 does not supersede Theorem 1 either. For $b \geq 3$ the value $\mu(V_b) = b > 2$ already implies transcendence by Roth's theorem, but $\mu(V_2) = 2$ is compatible with algebraicity; the transcendence of the binary Vulcan constant genuinely requires the $p$-adic information in Ridout's theorem.

**Remark 3.** For the classical Champernowne constants $C_b$, obtained by concatenating the positive integers without padding, the exact value $\mu(C_b) = b$ for every $b \geq 2$ — including the boundary case $\mu(C_2) = 2$ — was established by Amou in 1991 by a different method. Theorem 4 shows that the padded shortlex family exhibits the same phenomenon. The two families share the block-exponent asymptotics $S_n / S_{n-1} \to b$ but differ in their block contents and denominators, and the authors have not located an exponent computation for any padded all-words concatenation constant in the literature.

## 7. Conclusion

The generalized Vulcan constants constitute an explicitly computable family of transcendental normal numbers whose irrationality exponents are known exactly in every base. Their construction admits rational approximations whose denominators contain sufficiently large powers of the underlying base to invoke Ridout's theorem, and whose errors form a telescoping series fast-converging enough for the exponent criterion of Duverney, Kurosawa, and Shiokawa.

For bases greater than two, the ordinary irrationality exponent alone suffices to establish transcendence through Roth's theorem. The binary case illustrates the additional power of $p$-adic Diophantine approximation: with $\mu(V_2) = 2$, the binary Vulcan constant is approximable no better than a generic real number, and its transcendence rests entirely on the $p$-adic refinement.

The explicit continued fraction expansion of $V_2$, approachable through folding-lemma constructions on the convergents of Section 5, is a natural subject for further work, as are normality in multiplicatively independent bases and algebraic independence from other mathematical constants.

On priority: the analogous result for the classical unpadded Champernowne constants is due to Amou (1991), so the phenomenon $\mu = b$ at every base is not new in itself; what the present paper contributes is the result for the padded shortlex family, together with a short self-contained route through the telescoping series and the Duverney–Kurosawa–Shiokawa criterion. Neither source paper applies the criterion to a concatenation constant, and a search of the surrounding literature has not located an exponent computation for the padded variant.

## References

1. Champernowne, D. G. (1933). The Construction of Decimals Normal in the Scale of Ten. *Journal of the London Mathematical Society*, 8, 254–260. [DOI](https://doi.org/10.1112/jlms/s1-8.4.254).
2. Mahler, K. (1937). Über die Dezimalbruchentwicklung gewisser Irrationalzahlen. *Mathematica B*, 6, 22–36. [Reprint](https://ems.press/books/dms/252/4981).
3. Roth, K. F. (1955). Rational Approximations to Algebraic Numbers. *Mathematika*, 2, 1–20. [DOI](https://doi.org/10.1112/S0025579300000644).
4. Ridout, D. (1958). The p-adic Generalization of the Thue–Siegel–Roth Theorem. *Mathematika*, 5, 40–48. [DOI](https://doi.org/10.1112/S0025579300001339).
5. Rivoal, T. (2009). On the Binary Expansion of Irrational Algebraic Numbers. *Actes des rencontres du CIRM*, 1(1), 55–60. [DOI](https://doi.org/10.5802/acirm.10).
6. Becher, V., and Carton, O. (2018). [Normal Numbers and Computer Science](https://www.irif.fr/~carton/Enseignement/MPRI/Dynam-symbol/Documents/chapter.pdf). In *Sequences, Groups, and Number Theory*, Trends in Mathematics, Birkhäuser.
7. McFadzean, D. (2019). [OEIS A308705](https://oeis.org/A308705). The On-Line Encyclopedia of Integer Sequences.
8. Duverney, D., Kurosawa, T., and Shiokawa, I. (2020). Irrationality Exponents of Certain Fast Converging Series of Rational Numbers. *Tsukuba Journal of Mathematics*, 44(2), 235–250. [Project Euclid](https://projecteuclid.org/journals/tsukuba-journal-of-mathematics/volume-44/issue-2/Irrationality-exponents-of-certain-fast-converging-series-of/10.21099/tkbjm/20204402235.full).
9. Amou, M., and Bugeaud, Y. (2010). Exponents of Diophantine Approximation and Expansions in Integer Bases. *Journal of the London Mathematical Society*, 81(2), 297–316. [Preprint](https://irma.math.unistra.fr/~bugeaud/travaux/ExpBase1.pdf).
10. Amou, M. (1991). Approximation to Certain Transcendental Decimal Fractions by Algebraic Numbers. *Journal of Number Theory*, 37(2), 231–241.

**Acknowledgment.** The transcendence proof and its extensions were developed in collaboration with OpenAI GPT-6.2. An adversarial review of the arguments, including independent numerical verification of the digit expansions, the error identity, the exact common-divisor computation, and the exponent asymptotics, was performed by Anthropic Claude Fable 5. The route to the exact exponent in every base (Section 6) was proposed by OpenAI GPT-6.2 by way of the Duverney–Kurosawa–Shiokawa criterion; the telescoping identity, the hypotheses of the criterion, and the statements of the cited theorems were verified against the sources, in exact arithmetic where applicable, by Anthropic Claude Fable 5.

## Status

**Research draft, version 1.1.** Version 1.0 (2026-12-12) established transcendence, normality, and the exponent for $b \geq 3$. Version 1.1 (2026-12-13) adds Section 6, determining $\mu(V_b) = b$ for every base and in particular $\mu(V_2) = 2$. The derivations have not been independently refereed. A literature search found no prior exponent computation for padded all-words concatenation constants; the attribution of $\mu(C_b) = b$ for the unpadded Champernowne constants to Amou (1991) rests on consistent secondary sources, and verification against the primary text remains outstanding.
