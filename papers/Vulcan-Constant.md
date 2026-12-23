# On the Transcendence and Normality of the Vulcan Constant

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.12

## Abstract

The Vulcan constant, catalogued as OEIS A308705, is obtained by concatenating all nonempty binary words in order of increasing length and lexicographic order within each length. We generalize this construction to integer bases $b\geq 2$, prove transcendence by Ridout's theorem and give an elementary proof of normality in base $b$. We show that the rational approximations $r_n$ arising from the blocks eventually set every successive record for minimizing $q^2|V_b-p/q|$ as the denominator bound increases. An elementary comparison of two rational numbers then gives the exact irrationality exponent $\mu(V_b)=b$ and a second-order asymptotic for the best approximation exponents. In particular, the binary Vulcan constant has irrationality exponent two.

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
0 < r_n - V_b < 2 b^{-S_n}. \qquad (1)
$$

We will use the **reduced denominator** $q_n$ both here and in Section 5. The numerator $P_n$ is coprime to $(B-1)^2$. For $n\geq 2$, the prefix represented by $A_n$ ends with the last two words of $W_{n-1}$. Its final $n-1$ digits are all $b-1$ and the preceding digit is $b-2$. Consequently

$$
A_n+1=b^{n-1}U_n,\qquad U_n\equiv -1\pmod b.
$$

Since $(B-1)^2\equiv 1\pmod{b^n}$, we also have $P_n\equiv -b^{n-1}\pmod{b^n}$. Thus $\gcd(P_n,Q_n)=b^{n-1}$, even for composite $b$, and

$$
q_n=b^{m-n+1}(B-1)^2,\qquad
\log_b q_n=m+n+1+o(1). \qquad (2)
$$

Let $\mathcal P$ be the finite set of prime divisors of $b$. Ridout's extension of Roth's theorem states that for any irrational algebraic real number $\alpha$ and any $\varepsilon > 0$, the inequality

$$
\left( \prod_{p \in \mathcal P} |q|_p \right) \left| \alpha - \frac{a}{q} \right| < q^{-2-\varepsilon} \qquad (3)
$$

has only finitely many solutions in reduced rational numbers $a/q$, with $q > 0$.

Here the $p$-adic absolute value is defined by

$$
|q|_p = p^{-v_p(q)}.
$$

Since $B-1$ is coprime to $b$, (2) gives $\prod_{p\in\mathcal P}|q_n|_p=b^{-m+n-1}$. Fix $0<\varepsilon<b-1$. By (1) and (2),

$$
q_n^{2+\varepsilon}\left(\prod_{p\in\mathcal P}|q_n|_p\right)|V_b-r_n|
\leq b^{(1+\varepsilon)m-S_n+O_b(n)}
\longrightarrow 0,
$$

because $S_n/m\to b$ and $n/m\to0$. The reduced denominators tend to infinity, so these fractions give infinitely many solutions to (3) with $\alpha=V_b$. By Lemma 1, $V_b$ is irrational.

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
\frac{C_u(W_n)}{|W_n|} = b^{-k} + O_k\negthinspace\left(\frac{1}{n}\right).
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
\frac{C_u(N)}{N} = b^{-k} + O_{b,k}\negthinspace\left(\frac{1}{n}\right).
$$

Taking the limit establishes normality.

$$
\boxed{V_b \text{ is normal in base } b.}
$$

∎

**Corollary 2.** The Vulcan constant is normal in base 2.

## 5. Record approximations

How well can a rational with denominator below $q_{n+1}$ approximate $V_b$? To compare fractions with different denominators, write

$$
R_x(p/q)=\frac{1}{q^2|x-p/q|},\qquad p/q\ne x.
$$

We take fractions in lowest terms with $q>0$. A larger value of $R_x$ means a smaller error after scaling by $q^2$.

**Theorem 3.** For all sufficiently large $n$, the unique maximizer of $R_{V_b}(p/q)$ over $1\leq q<q_{n+1}$ is $r_n$. In fact,

$$
\sup_{\substack{1\leq q\lt q_{n+1}\cr p/q\ne r_n}} R_{V_b}(p/q)
=o\bigl(R_{V_b}(r_n)\bigr). \qquad (4)
$$

Thus the $r_n$ eventually set every successive record. To see why, we first compare the rational targets $r_n$ and $r_{n+1}$. The following identity bounds the improvement possible for every competing fraction at once.

### Comparing two rationals

For rational $x=u/v$ in lowest terms let $M(x)=\sup_{p/q\ne x}R_x(p/q)$. This is finite since $|uq-vp|\geq 1$ gives $R_x(p/q)\leq v/q$. For any integers $h,j$ with $h(hx-j)\ne0$ we also have

$$
\frac{1}{|h(hx-j)|}\leq M(x),
$$

since reducing $j/h$ can only increase the reciprocal on the left.

**Lemma 2.** For distinct rationals $x=u/v$ and $y$, write

$$
\frac{1}{v^2(y-x)}=\frac{A}{D}
$$

in lowest terms with $D>0$. Then $R_y(x)=|A|/D$, and for $p/q\ne x,y$,

$$
R_y(p/q)\leq (1+D^2)M(x). \qquad (5)
$$

*Proof.* The equality follows from the definition. For a competitor $p/q$, set

$$
k=uq-vp,\qquad h=Dq+Avk,\qquad j=Dp+Auk.
$$

Direct substitution gives $h=Av^2(qy-p)\ne0$ and $hx-j=D(qx-p)\ne0$. Hence

$$
\boxed{
\frac{1}{q(qy-p)}
=\frac{1}{q(qx-p)}-\frac{D^2}{h(hx-j)}.
} \qquad (6)
$$

Taking absolute values and applying the two bounds defining $M(x)$ proves (5). ∎

### Proof of Theorem 3

**Size of the step.** Write $E_n=r_n-V_b$. The exact error formula in Section 3 gives $E_n\sim b^{-S_n}$, since $T_n$ begins with $n+1$ zeros. In that formula, replacing the tail $T_n$ by $(bB-1)^{-2}$ replaces $V_b$ by $r_{n+1}$. Thus, with $B=b^n$,

$$
r_n-r_{n+1}=b^{-S_n}c_n,\qquad
c_n=1+\frac{B}{(B-1)^2}-\frac{1}{(bB-1)^2}. \qquad (7)
$$

Here $1<c_n<3$ and $c_n\to1$. Both numerator and denominator of $c_n$ are $b^{O(n)}$, as is seen by clearing $(B-1)^2(bB-1)^2$.

Set $G_n=S_n-2S_{n-1}$. By (2) and (7),

$$
t_n=R_{r_{n+1}}(r_n)
=\frac{1}{q_n^2(r_n-r_{n+1})}
=\frac{b^{G_n+2n-2}}{(B-1)^4c_n}.
$$

Let $D_n$ be the reduced denominator of $t_n$. The key growth estimate is

$$
G_{n+1}-G_n=((b-2)n+b)b^n.
$$

Even in base two the increment is $2^{n+1}$. In particular $G_n\to\infty$, so the power of $b$ in the numerator of $t_n$ is eventually integral. It follows that $D_n=b^{O(n)}$ and $\log_b t_n=G_n-2n-2+o(1)$. Hence $t_n\to\infty$ and

$$
\rho_n=(1+D_n^2)\frac{t_{n-1}}{t_n}\longrightarrow 0. \qquad (8)
$$

**Records for the rational targets.** Apply Lemma 2 with $x=r_n$ and $y=r_{n+1}$, so that $A/D=-t_n$. The fraction $r_n$ itself gives $t_n$. Every other competitor gives at most $(1+D_n^2)M(r_n)$. Dividing by $t_n$ and writing $F_n=M(r_{n+1})/t_n$, we obtain

$$
1\leq F_n\leq \max\lbrace1,\rho_n F_{n-1}\rbrace.
$$

Eventually $\rho_n\leq 1/2$. Iterating from any such point forces $F_n=1$ after finitely many steps, and it stays equal to one. Applying (5) once more, we find that for all large $n$ and all $p/q\ne r_n,r_{n+1}$,

$$
R_{r_{n+1}}(p/q)\leq (1+D_n^2)t_{n-1}=\rho_n t_n.
$$

**Passage to the limit.** When $q<q_{n+1}$ the fraction $r_{n+1}$ is excluded. Replacing the target $r_{n+1}$ by $V_b$ changes each scaled error $q^2|r_{n+1}-p/q|$ by at most

$$
q_{n+1}^2 E_{n+1}\sim \frac{1}{t_{n+1}}=o(1/t_n),
$$

by (7) and (8). At $r_n$ the scaled error is therefore asymptotic to $1/t_n$. For every other fraction in the range it is at least $1/(\rho_n t_n)-o(1/t_n)$. Since $\rho_n\to0$, this proves (4). ∎

## 6. The exact irrationality exponent and its next term

For $q>1$ put

$$
\lambda(p/q)=\frac{-\log|V_b-p/q|}{\log q}
=2+\frac{\log R_{V_b}(p/q)}{\log q},
$$

where $\log$ denotes the natural logarithm. The irrationality exponent $\mu(V_b)$ is the limsup of $\lambda(p/q)$ as the reduced denominator tends to infinity.

**Theorem 4.** For every integer $b\geq2$,

$$
\boxed{\mu(V_b)=b.}
$$

More precisely,

$$
\boxed{
\limsup_{\substack{q\to\infty\cr(p,q)=1}}
(\lambda(p/q)-b)\log\log q=b\log b.
} \qquad (9)
$$

*Proof.* For $q_n\leq q<q_{n+1}$ and $n$ sufficiently large, Theorem 3 and $R_{V_b}(r_n)\sim t_n\to\infty$ give

$$
\lambda(p/q)\leq 2+\frac{\log R_{V_b}(r_n)}{\log q_n}
=\lambda(r_n)=\frac{S_n+o(1)}{S_{n-1}+n+1+o(1)}.
$$

Since

$$
S_n-bS_{n-1}=\sum_{k=1}^n b^k,\qquad
S_{n-1}\sim \frac{n b^n}{b-1},
$$

we have $\lambda(r_n)=b+b/n+o(1/n)$. The bound is attained at $r_n$ in each interval, proving $\mu(V_b)=b$. Moreover, $\log\log q\sim n\log b$ uniformly throughout the interval by (2) at both endpoints. Multiplying the bound on $\lambda(p/q)-b$ by $\log\log q$ and again taking $p/q=r_n$ for the lower bound proves (9). ∎

**Corollary 3.** No generalized Vulcan constant is a Liouville number. In particular $\mu(V_2)=2$. Nevertheless $q_n^2|V_2-r_n|\to0$, so $V_2$ is not badly approximable.

### Relation to series criteria

The exponent alone also follows from the series argument of version 1.1. Telescoping (7) gives

$$
\frac{1}{(b-1)^2}-V_b=\sum_{n=1}^{\infty}\frac{1}{X_n},
\qquad X_n=b^{S_n}/c_n>1.
$$

Indeed, $X_{n+1}/X_n^2=b^{G_{n+1}}c_n^2/c_{n+1}\to\infty$, and the logarithm of its reduced denominator is $O(n)$. Thus the auxiliary denominators of Duverney, Kurosawa and Shiokawa (Theorem 1), defined by

$$
\delta_1=\mathrm{den}(X_1),\qquad
\delta_{n+1}=\delta_n^2\mathrm{den}(X_{n+1}/X_n^2),
$$

satisfy $\log\delta_{n+1}=O(2^n)=o(\log X_n)$, since $\log X_n\geq nb^n\log b-O(1)$. Their criterion gives $\limsup \log X_{n+1}/\log X_n=b$ as the irrationality exponent of the sum. A rational translation and a change of sign preserve this exponent.

Zhang's Theorem 1 on lacunary series also applies directly to (7), since the exponents have successive ratios tending to $b\geq2$ and the logarithmic heights of the rational coefficients are $O(n)=o(S_n)$. Zhang's Lemma 4.1 studies how a rational perturbation changes continued fractions. Here (6) bounds the reciprocal approximation coefficients directly and leads to the record statement (4).

## 7. Conclusion

The same block approximations give transcendence and determine the best scaled errors. For $b>2$, the exponent $b$ already implies transcendence by Roth's theorem. For $b=2$, the exponent two is compatible with algebraicity. Section 3 uses the large powers of two in the reduced denominators to establish transcendence by Ridout's theorem.

The classical Champernowne constants $C_b$, formed without padding, also satisfy $\mu(C_b)=b$, a result attributed to Amou (1991). For the padded family, Theorem 3 identifies the eventual record holders and Theorem 4 quantifies the approach to the limiting exponent. In particular, the binary approximation exponents at these records are $2+2/n+o(1/n)$.

It remains to describe the full continued fraction expansion of $V_2$, including the convergents between records. Other questions concern normality in multiplicatively independent bases and algebraic independence from other constants.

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
11. Zhang, R. (2026). [The Irrationality Exponent of Small-Height Lacunary Series](https://rz.edu.pl/html/small-height-lacunary-irrationality-exponent/). Preprint. [DOI](https://doi.org/10.5281/zenodo.24056144).

**Acknowledgment.** The transcendence proof and its extensions were developed in collaboration with OpenAI GPT-6.2. An adversarial review of the arguments, including independent numerical verification of the digit expansions, the error identity, the exact common-divisor computation, and the exponent asymptotics, was performed by Anthropic Claude Fable 5. The series argument in version 1.1 was proposed by OpenAI GPT-6.2 by way of the Duverney–Kurosawa–Shiokawa criterion. The telescoping identity, the hypotheses of the criterion, and the statements of the cited theorems were verified against the sources, in exact arithmetic where applicable, by Anthropic Claude Fable 5. The elementary comparison in Section 5, the record theorem and the refinement (9) were developed with OpenAI Codex for version 1.2.

## Status

**Research draft, version 1.2.** Version 1.0 (2026-12-12) established transcendence, normality, and the exponent for $b \geq 3$. Version 1.1 (2026-12-13) determined $\mu(V_b) = b$ for every base and in particular $\mu(V_2) = 2$. Version 1.2 (2026-12-14) gives an elementary proof of the exponent in every base and adds (4) and (9). The derivations have not been independently refereed. A literature search found no prior exponent computation for padded all-words concatenation constants. The attribution of $\mu(C_b) = b$ for the unpadded Champernowne constants to Amou (1991) rests on consistent secondary sources, and verification against the primary text remains outstanding.
