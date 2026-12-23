# High-water marks in the continued fractions of Champernowne constants

*Research draft for mathematical review*<br>
2026.12.14

## Abstract

We determine the successive record partial quotients of the Champernowne constant in every integer base. We prove the first seven predictions of Sikora, with the stated small-base exceptions, the initial digit-count convention and explicit precision bounds for the finite error mantissas. In base ten we identify the largest partial quotient strictly between consecutive records starting with record six. Its preceding convergent is an explicit rational function of three consecutive record convergents. The error agrees with Sikora's Conjecture 9. A common divisor changes both the coefficient length in Conjecture 8 and the denominator pattern in Conjecture 10. The first failure occurs between records 7473 and 7474, where the coefficient has nine more digits and the reduced denominator four fewer digits than predicted.

## 1. The questions and the indexing

Let $C_b$ be the real number obtained by concatenating the positive integers in base $b\ge 2$ after the radix point, without padding. It is irrational, since arbitrarily long runs of zeros occur and the expansion is not eventually zero. Write $C_b=[a_0;a_1,a_2,\ldots]$. A **high-water mark** is a partial quotient strictly larger than all its predecessors. Following Sikora, we count $a_0=0$ as record number one. A record *convergent* ends immediately **before** a record coefficient.

Sikora [1, 2] found patterns in the convergents, their errors and the lengths of the records. The difficult issue is completeness. Constructing one large coefficient at each block boundary leaves open the possibility of a larger one in between. We bound every intervening coefficient using a rational comparison from [3]. Applying the comparison a second time isolates the largest intervening coefficient in base ten.

Let $n$ denote the number of digits in a block, so Sikora's power in [2] is $X=n-1$. Put

$$
S_j=\sum_{i=1}^j i(b-1)b^{i-1},\quad S_0=0,\quad
m=S_{n-1},\quad s=S_n,\quad L=b^{n-1},\quad B=b^n.
$$

The first digit of $B$ occupies position $s+1$ when the integer part has position zero. Let $A_n$ denote the integer encoded by the first $m$ fractional digits, with $A_1=0$. Define

$$
r_n=b^{-m}\left(A_n+\frac{L}{B-1}+\frac{1}{(B-1)^2}\right),
\qquad G_n=s-2m,\qquad E_n=G_n-2n-2.
$$

We call $n$ admissible starting at $3$ for $b=2$, at $2$ for $b=3,4$, and at $1$ for $b\ge5$.

**Theorem 1 (first generation).** For every admissible $n$, $r_n$ is an upper convergent of $C_b$. Let $H_n$ be its following partial quotient. Its coefficient index is even, and its base $b$ digit length is

$$
\boxed{\ell_b(H_n)= E_n+1+3\thinspace\mathbf 1_{b=2}+\mathbf 1_{b=4}.} \qquad (1)
$$

From the first record in the table onward, the $H_n$ are precisely the successive records, with no omissions.

| Base | First record of this form | Coefficient index | Earlier admissible exception |
|---|---|---|---|
| 2 | $H_4$ | 14 | $H_3=a_6=5$ |
| 3 | $H_2$ | 6 | None |
| 4 | $H_2$ | 12 | None |
| 5 | $H_2$ | 10 | $H_1=a_4=1$, followed by records at 7 and 9 |
| $b\ge6$ | $H_1$ | 4 | None |

In decimal, $H_n$ is record $N=n+3$ of [1]. The lengths begin $6,166,2504,33102$. Sections 2–4 prove Theorem 1 and the digit, error, numerator and denominator assertions of Conjectures 1–7. Sections 5–7 treat the decimal Conjectures 8–10.

## 2. Arithmetic at a block boundary

### The error and the first incorrect digit

In base $B$ the block consists of the digits $L,L+1,\ldots,B-1$. Extending $\sum_{j=0}^{B-L-1}(L+j)B^{-j-1}$ to infinity gives the expression in $r_n$. The first omitted numerator is $B$. Thus, writing $T_n$ for the fractional tail after position $s$,

$$
b^s(r_n-C_b)=1+\frac{B}{(B-1)^2}-T_n.
$$

In particular $r_n>C_b$. Replacing $T_n$ by the infinite sum for the next block gives the exact identity

$$
\delta_n=r_n-r_{n+1}=b^{-s}c_n,\qquad
c_n=1+\frac{B}{(B-1)^2}-\frac{B}{bB-1}-\frac{1}{(bB-1)^2}. \qquad (2)
$$

Equivalently, $b^sr_n$ is the integer for the first $s$ digits plus $1+B/(B-1)^2$. As $B\ge5$ in the admissible range, the integer increment is exactly one. The final block digit $B-1$ rolls over to zero and $B-2$ becomes $B-1$. The first incorrect base $b$ digit is at position $s-n$. Counting the integer part, the number of correct digits is

$$
J_n=S_n-n.
$$

After the changed digit the expansion starts with $2n-1$ zeros, a one, $n-1$ zeros and a two in decimal. Indeed the fractional part of $b^sr_n$ is $\sum_{j\ge1}jB^{-j}$, whose first two base $B$ digits are 1 and 2 (the remaining tail scaled by $B^2$ is less than one for $B\ge5$). This gives Conjectures 1 and 2, including the extra decimal digits. We use $J_0=0$ as an indexing convention, as in [1]. Literally the convergent before decimal record three is $[0;8]=0.125$, which agrees through $0.12$. The zero in that formula is a placeholder for computing the length of record four.

### Reduction and recovery of the numerator

Write $r_n=p_n/q_n$ in lowest terms. For $n=1$, $r_1=b/(b-1)^2$. For admissible $n\ge2$ put $d=\gcd(2,b)$. Then

$$
\boxed{q_n=b^{m-n+1}(B-1)^2/d.} \qquad (3)
$$

The unreduced numerator $P=A_n(B-1)^2+L(B-1)+1$ is coprime to $B-1$. The last two base $L$ digits of $A_n$ are $L-2,L-1$, so $A_n\equiv-1-L\bmod L^2$. Substitution gives

$$
P/L\equiv 2(b-1)\pmod L.
$$

At each odd prime dividing $b$ this is a unit. For even $b$ with $4\mid L$ it has exactly one factor of two. When $L\equiv2\bmod4$ (necessarily $n=2$), the congruence alone does not determine the valuation. In that case the previous base $L$ digit is $L-3$, giving $A_n\equiv-1-L-2L^2\bmod L^3$. Hence

$$
P/L\equiv 2(b-1)+(-2+3b-b^2)L\pmod{L^2}.
$$

The second term vanishes modulo four. Thus exactly $dL$ cancels in every case. This extra check matters, for example, in base six.

Let $T=b^{-m}(A_n+1/b)$ be the truncation through the first digit of $L$. Direct subtraction gives

$$
p_n-q_n T=\frac{1+(b-1)/B}{d},\qquad
p_n=\lceil q_nT\rceil+\mathbf 1_{b\ {\rm odd}}.
$$

These are Conjectures 6 and 7. For the digit form in [2, (4.5)], divide (3) by $b^{m+n}$ to obtain $b(1-B^{-1})^2/d$. Expanding the square yields the two printed mantissas, with $m+n=J_{n-1}+2X+1$.

### Precision of the error formulas

Since $C_b$ is irrational, an exact error cannot be a finite mantissa times a power of $b$. We give the precision explicitly. Write $u=1/B$, $a=1-1/b$, $\alpha=1-b^{-2}$ and $K_n=b^s(r_n-C_b)$. From (2),

$$
c_n=a+\sum_{j\ge1}\left(j-b^{-j-1}-(j-1)b^{-j}\right)u^j,
\qquad 0\lt K_n-c_n<2b^{s-S_{n+1}}.
$$

In the admissible range $u\le1/5$, the second coefficient exceeds one, $\sum_{j\ge2}ju^j\le(45/16)u^2$, and $2b^{s-S_{n+1}}<u^2/10$. Therefore

$$
a+\alpha u+u^2\lt K_n\lt a+\alpha u+3u^2. \qquad (4)
$$

For $n=1$, $1<K_n<1+1/b$. For $n=2$ the mantissa $bK_n$ lies between $b-1+1/b$ and $b-1+1/b+1/b^2$. For $n\ge3$,

$$
0\lt bK_n-\left(b-1+(b^2-1)b^{-n-1}\right)<3b^{1-2n}.
$$

The upper bound is at most $b^{-n-1}$ for $b^{n-2}\ge3$. This proves the $n-1$ zeros and two trailing digits $b-1$ of [2, (4.2)] by truncation. At $(b,n)=(2,3)$ direct substitution in (2) gives $1.25<2K_3<1.251$ in decimal, hence the binary prefix $1.01$. For [1, Conjecture 4], rounding $10K_n$ to $n-1$ places for $n\ge2$ gives $9+10^{1-n}$ by (4). The exponent is $-(s+1)$, or $-s$ for the unshifted $K_1$.

## 3. From errors to partial quotients

For a reduced fraction $p/q\ne x$ write $R_x(p/q)=1/(q^2|x-p/q|)$. We use two classical continued-fraction facts [4]. By Legendre's criterion $R_x(p/q)>2$ implies that $p/q$ is a convergent. For a convergent of an irrational number with following coefficient $h$,

$$
h\lt R_x(p/q)\lt h+2. \qquad (5)
$$

Indeed the reciprocal approximation coefficient equals the next complete quotient plus the preceding denominator divided by $q$. The upper bound also holds for a nonterminal convergent of a rational in its canonical finite expansion. To apply Legendre's criterion to a rational target, one can approach it by irrationals sharing that expansion as a prefix with the next coefficient tending to infinity. A fixed strict inequality persists, and the denominators beyond the prefix eventually exceed any fixed $q$.

Take $d=1$ for $n=1$. By (3),

$$
R_{C_b}(r_n)=b^{E_n}W_n,\qquad W_n=\frac{d^2}{(1-u)^4K_n}.
$$

For all admissible $n$, (4) gives

$$
\frac{d^2}{a}(1+u/4)\lt W_n<\frac{d^2}{a}(1-u)^{-4}.
$$

For the lower bound use $(1+u/4)(1+2u+6u^2)<1+4u$ for $0<u\le1/5$. In base two, $8<W_n<16$ and in base four, $4<W_n<16$. In the other bases $1<W_n<b$ (use $u\le1/9$ for odd bases and $u\le1/36$ for even $b\ge6$). The lower margins still hold after subtracting two from $b^{E_n}W_n$ for $n\ge2$, except possibly $(2,3)$. Indeed in base two $E_n=2^n-2n-3$, so $2u\thinspace2^{E_n}\ge4$ from $n=4$ on. For $b\ge3$, $E_n\ge E_2=(2b-1)(b-1)-6$ and $b^{E_2}/(b-1)>2$.

For $n=1$, $E_1=b-5$. The bounds for $W_n$ with $d=1$ give (1) directly for $b\ge7$. In the remaining cases $(2,3),(5,1),(6,1)$ the reciprocal approximation coefficients lie respectively in $(5,6),(2,3),(11,12)$ by (2) and the tail bound. The exact following coefficients are $5,1,10$ by the finite calculation below. Thus all admissible $r_n$ are convergents. Since $r_n>C_b$, each has odd index and the following coefficient has even index, proving Conjecture 3. The length formula (1) agrees with [2, (4.3)] because

$$
J_n-2J_{n-1}-3(n-1)-2=E_n+1.
$$

The factors $d^2/a$ explain the extra digits in bases two and four. To finish Conjecture 5 we must exclude intervening records.

## 4. Excluding intervening records

For rational $x=u/v$ in lowest terms set $M(x)=\sup_{p/q\ne x} R_x(p/q)$. Then $M(x)\le v$, by separation of fractions. Also, if the largest coefficient of a finite expansion of $x\in(0,1)$ is $H$, then $M(x)\le H+3$ by Legendre's criterion and (5), allowing one unit to absorb a terminal 1.

**Comparison lemma [3].** Suppose $y=x-\delta$, with $1/(v^2\delta)=A/D>0$ for integers $A,D$ which need not be coprime. For $p/q\ne x,y$, set

$$
k=uq-vp,\qquad h=Dq-Avk,\qquad j=Dp-Auk.
$$

Then $h=-Av^2(qy-p)\ne0$ and $hx-j=D(qx-p)\ne0$. Consequently

$$
\frac{1}{q(qy-p)}=\frac{1}{q(qx-p)}-\frac{D^2}{h(hx-j)}. \qquad (6)
$$

Thus $R_y(p/q)\le (1+D^2)M(x)$, since reducing $j/h$ can only increase its reciprocal approximation coefficient. If $q>v$, the first term on the right has magnitude at most $v/q<1$. The map $p/q\mapsto j/h$ is invertible as a fractional linear map, with determinant $D^2$.

Apply this to $x=r_n,y=r_{n+1}$. Clearing (2) gives the positive integer

$$
C=(B-1)^2(bB-1)^2 c_n,\qquad
\frac1{q_n^2\delta_n}=
\frac{d^2 b^{G_n+2n-2}(bB-1)^2}{(B-1)^2 C}.
$$

We may take $D=(B-1)^2C<b^{6n+3}$. The difference

$$
E_n-E_{n-1}=(b-1)b^{n-2}\bigl((b-2)n+2\bigr)-2 \quad(n\ge2) \qquad (7)
$$

is positive for the steps used below. Use induction in the following ranges.

| Base | First induction step $n$ | Earlier steps checked directly |
|---|---:|---|
| 2 | 8 | 3–7 |
| 3 | 4 | 2–3 |
| 4 | 3 | 2 |
| 5 | 3 | 1–2 |
| 6–27 | 2 | 1 |
| $\ge28$ | 1 | None |

For $n\ge2$ in these ranges (7) is at least $12n+15$, as follows by substitution at the left endpoints and geometric growth thereafter. Assume the records have been identified through $H_{n-1}$ and no intervening term before $H_n$ exceeds it. The induction hypothesis and (1) give $M(r_n)\le H_{n-1}+3<b^{E_{n-1}+5}$, using the odd-index expansion of $r_n$. Therefore

$$
(1+D^2)M(r_n)< b^{E_n-2}.
$$

For the initial step $n=1,\ b\ge28$, use $M(r_1)\le(b-1)^2$, $D<b^9$ and $E_1=b-5$ to obtain the same bound. Here $[0;b-2,b-1,1]=r_1$ so $H_1$ exceeds all earlier coefficients. For $n\ge2$ the jump in lengths already gives $H_n>H_{n-1}$.

For every reduced competing fraction with $q_n<q<q_{n+1}$, replacing $y$ by $C_b$ changes the scaled error by at most

$$
q_{n+1}^2(r_{n+1}-C_b)=1/R_{C_b}(r_{n+1})\lt b^{-E_{n+1}}.
$$

Consequently $R_{C_b}(p/q)<2b^{E_n-2}<H_n$. By (5) no intervening coefficient is a record.

**Finite initialization.** For each earlier step in the table, use (2) starting at $r_1=b/(b-1)^2$. Expand $r_n,r_{n+1}$ by Euclidean division. If the final index is even, replace the last term $d$ by $d-1,1$. These odd-index expansions must be prefixes of $C_b$ since both fractions are upper convergents. Delete the shorter prefix from the longer one. Its next term is $H_n$, and the remaining terms are exactly the intervening coefficients. The following small certificate gives the first coefficient index and the maximum of those remaining terms, in increasing order of $n$.

| Base | Indices of $H_n$ | Intervening maxima |
|---|---|---|
| 2 | 6, 14, 30, 64, 152 | 6, 285, 38, 132, 919 |
| 3 | 6, 18 | 9, 577 |
| 4 | 12 | 157 |
| 5 | 4, 10 | 20, 22 |
| 6 | 4 | 9 |
| 7–27 | 4 in each base | All less than $H_1$ |

In binary the prefix before $H_3$ is $[0;1,6,3,1,6]$ and $H_4=298$. For bases three and four the initial maxima are 37 and 7, respectively. For $b\ge5$ the initial prefix is $[0;b-2,b-1,1]$. In base five the extension up to $H_2$ is $1,2,2,18,1,20$. In base six $H_1=10$ narrowly exceeds $a_8=9$. These computations, reproduced by the accompanying verifier, finish the induction and Theorem 1.

## 5. The largest coefficient between decimal records

Now take $b=10$, $n\ge3$. Write $\ell=S_{n-2}$ and keep $m=S_{n-1},s=S_n$. Following [1], we call the largest coefficient strictly between $H_n$ and $H_{n+1}$ the **child**. The parent interval starts at record $N=n+3$ in [1, Conjectures 9 and 10]. In [1, Conjecture 8] the reference record is instead $N-1=n+2$.

**Theorem 2 (decimal second generation).** Put

$$
w=r_{n-1},\quad x=r_n,\quad y=r_{n+1},\quad
\Delta=w-x,\quad\delta=x-y,\quad
z=x-\frac{\delta\Delta}{\Delta-\delta}.
$$

The child is unique and follows the lower convergent $z$. Its index is odd. With $p=11393$, define $e=0$ unless $n\equiv7470\pmod{11392}$. In that residue class $e$ is 1 or 2 by the explicit test (11) below. Put $J=m-2\ell-12n+5$. The exact length of the child is

$$
\boxed{\ell_{10}(\mathrm{child})=
\begin{cases}
J & e=0,\\
J+9 & e=1,\\
J+17 & e=2 .
\end{cases}} \qquad (8)
$$

The formula in [1, Conjecture 8] is $\ell_{10}(H_{n-1})-10(n-3)-26=J$ by (1). The first four nominal lengths are 140, 2468, 33056, 411044. At $n=7470$ we have $e=1$. In particular the original formula fails. We will also show that every other coefficient in that interval is shorter than $J$ digits.

### Why this rational occurs

In (6) the fractional linear map takes a number $t$ to

$$
x+\frac{t-x}{1+(t-x)/\delta}.
$$

The unique preimage of $w$ is $z$. Every other intervening fraction maps to a fraction different from the preceding record convergent. This allows the uniform bound (6) to be applied twice. The size of $R_y(z)$ depends on how much the numerator and denominator of this preimage cancel. We compute that cancellation before comparing it to the other fractions.

### The error (Conjecture 9)

Put $u=10^{-n}$. We have $z=y-\delta^2/(\Delta-\delta)$, with $\delta=10^{-s}c_n$ and $\Delta=10^{-m}c_{n-1}$. Define $Z_\ast = 10^{2s-m}(C_{10}-z)$. Then

$$
Z_\ast=\frac{c_n^2}{c_{n-1}-10^{m-s}c_n}
      -10^{2s-m}(y-C_{10}).
$$

The difference from $c_n^2/c_{n-1}$ is less than $u^3$ in absolute value, by (2), $0.9<c_j<2$, $s-m=9n10^{n-1}$ and $S_{n+1}>10s$. By (4) applied also to $c_j$,

$$
|10Z_\ast-(9-79.2u)|<3100u^2. \qquad (9)
$$

Indeed $c_n=0.9+0.99u+\epsilon$ and $c_{n-1}=0.9+9.9u+\eta$, where $0<\epsilon<3u^2$ and $0<\eta<300u^2$. Subtracting $(0.9-7.92u)c_{n-1}$ from $c_n^2$ leaves a quantity between $-270u^2$ and $86u^2$.

Thus $0.89<Z_\ast<0.91$ and $z<C_{10}$. Since $0.8u+3100u^2<5u$, rounding $10Z_\ast$ to $n-1$ decimal places gives $9-80u$. The signed error $z-C_{10}$ therefore has mantissa $-8.92,-8.992,-8.9992,\ldots$ and exponent $-(2s-m+1)$, precisely the precision of [1, Conjecture 9]. The first value is approximately $-8.92\cdot10^{-5590}$.

## 6. The exceptional common divisor

Put $U=B-1$, $V=10B-1$, $W=L-1$ and

$$
F(t)=10t^3-11t^2+12t-2.
$$

Then (2) gives $c_n=9BF(B)/(U^2V^2)$. Write $x=u_0/v$ and $w=P/Q$ in lowest terms. In (6) use the following unreduced pair for $1/(v^2\delta)=A/D$:

$$
A=4\cdot10^{G_n+n-2}V^2,\qquad D=9U^2F(B).
$$

By (2) and (3),

$$
k=vP-u_0Q=vQ\Delta=9\cdot10^{\ell-n+2}F(L)/4.
$$

Inverting the map in Section 5 gives $z=j/h$ with

$$
j=DP-Au_0 k,\qquad h=DQ-Avk=DQ(1-\Delta/\delta).
$$

The matrix taking $(P,Q)$ to $(j,h)$ has determinant $D^2$. Applying its adjugate shows that $g=\gcd(j,h)$ divides $D^2$. Also $vj-u_0h=Dk$. We claim

$$
\boxed{g=2\cdot3^8\cdot p^e=13122\thinspace p^e,\qquad p=11393.} \qquad (10)
$$

**Small primes.** We have $\nu_2(D)=1$, $4\mid A$ and $5\nmid D$. Since $(P,Q)$ is primitive, $\nu_2(g)=1$. For the prime three, $10^i\equiv1+9i\bmod27$ gives

$$
F(10^i)\equiv 9(1+20i)\pmod{27}.
$$

Both $\nu_3(D)$ and $\nu_3(Ak)$ are at least eight. The first equals eight exactly for $n\equiv2\bmod3$, the second exactly for $n\not\equiv2\bmod3$. Indeed $D=9U^2F(B)$ and $Ak$ is $9V^2F(L)$ times a power of ten. Since $(P,Q)$ and $(u_0,v)$ are primitive, the smaller of the two distinct valuations is $\nu_3(g)$.

**Other primes.** Let $r\notin\lbrace2,3,5\rbrace$ be prime. If $r\mid D$, then $r\nmid A$, since a common divisor of $U,V$ divides 9 and $F(1/10)=-9/10$. Thus $r\mid g$ is equivalent to $r\mid D$ and $r\mid k$. A common factor of $U$ and $F(L)$ is again excluded by $F(1/10)$. Consequently

$$
r\mid g\quad\Longleftrightarrow\quad r\mid F(L)\ \text{and}\ r\mid F(10L).
$$

The six-by-six Sylvester determinant gives

$$
|\mathrm{Res}_t(F(t),F(10t))|=2^5\thinspace3^6\thinspace5^3\thinspace157\thinspace11393.
$$

For each remaining prime start at $t=1$, replace $t$ by $10t\bmod r$ until the first return to one, and test both cubic values at every step.

| $r$ | Order of 10 | Exponents $i$ in one period with $F(10^i)=F(10^{i+1})=0\bmod r$ | Residue $10^i$ |
|---:|---:|---:|---:|
| 157 | 78 | None | — |
| 11393 | 11392 | 7469 | 6434 |

Here $i=n-1$ modulo the order of 10. In the exceptional class $p\nmid v$ and $\min(\nu_p(D),\nu_p(k))=1$, since the resultant is an integer polynomial combination of the two cubics and contains only one factor $p$. If $\nu_p(D)>1$ then $\nu_p(Ak)=1$ and $\nu_p(g)=1$. Otherwise $g\mid D^2$ bounds the valuation by two. Since $p^2\mid Dk$ and $p\nmid v$, it suffices to test $h$ modulo $p^2$. Within the exceptional class the test is

$$
\begin{aligned}
T&=s-m-1=9n10^{n-1}-1,\\
e&=\begin{cases}
2 & F(B)W^2-10^T F(L)V^2\equiv0\pmod{p^2},\\
1 & \text{otherwise}.
\end{cases}
\end{aligned} \qquad (11)
$$

At $n=7470$ the expression divided by $p$ is $4668\bmod p$. At $n=21287726$ it is zero modulo $p$. Only modular powers are needed, since $T$ can be reduced modulo $p(p-1)$. This proves (10).

**Remark.** The second cancellation recurs periodically. Write $n=7470+11392k$. Each step $k\to k+11$ inside a fixed class $k\bmod{11}$ multiplies $L$ by $10^{11\cdot11392}\equiv1+11qp\pmod{p^2}$, where $q$ is the Fermat quotient of ten, and shifts $T$ by a multiple of $p-1$; the expression in (11) divided by $p$ is therefore an affine function of $k$ modulo $p$ on each class. The class $k\bmod{11}$ enters through $T$ modulo $p-1=2^7\cdot89$: ten has order 44 modulo 89, and 11392 has additive order 11 in $\mathbb Z/44\mathbb Z$. Each of the eleven classes carries exactly one root, so the blocks with $e=2$ form eleven arithmetic progressions in $n$ with common difference $11\cdot11392\cdot11393$, and one exceptional block in $p$ has the squared cancellation. The first four are $n=21287726$, $129773742$, $223586862$ and $403022254$. The verifier scans one full period, counting the eleven roots and their classes directly and proving the period by the return of the modular state, with no appeal to the affine structure.

### The digits of the denominator (Conjecture 10)

Let $Z=\ell-n+1$ and define two integers

$$
P_\ast=\frac{45U^2 F(L)V^2}{13122},\qquad
Q_\ast=\frac{45U^2 F(B)W^2}{13122}.
$$

Integrality follows from the factors of 2 and 3 above. Substituting (10) into $|h|/g$ gives

$$
\boxed{\mathrm{den}(z)=
10^Z\thinspace\frac{10^T P_\ast-Q_\ast}{p^e}.} \qquad (12)
$$

For $B\ge1000$,

$$
3.38< P_\ast / 10^{7n-3}<3.44,\qquad
3.3< Q_\ast / 10^{7n-4}<3.44 .
$$

Indeed the first ratio is $(45000/13122)(1-1/B)^2(1-1/(10B))^2(1-11/B+120/B^2-200/B^3)$. The second has the same leading factor multiplied by $(1-1/B)^2(1-10/B)^2(1-1.1/B+1.2/B^2-0.2/B^3)$. Bounding the factors at $1/B\le0.001$ gives the displayed bounds.

For $e=0$, set $d_0=7n-3$. Borrowing once in (12) gives the exact digit string

| Initial digits | Nines | Following digits | Zeros |
|---|---|---|---|
| $P_\ast-1$ | $T-d_0$ copies | $10^{d_0}-Q_\ast$ | $Z$ copies |

The first and third fields have lengths $7n-2$ and $7n-3$, since $P_\ast-1$ has the same length as $P_\ast$ and $10^{d_0}-Q_\ast$ starts with a six. Also $T=J_n-J_{n-1}$ and $Z=J_{n-2}-1$. These are the four lengths in [1, Conjecture 10]. For $n=3$ the two nonconstant fields are $3384585496849525154$ and $664929355687517845$. Formula (12) determines their contents in every ordinary case. When $e>0$, division by $p^e$ shortens the total length by $4e$ digits, contradicting the universal pattern.

## 7. Proof of the child assertion

Write $d_z=\mathrm{den}(z)$ and $I=s-m+\ell+6n-3$. By (12), the bounds just obtained and $T>100$,

$$
3.37< p^e d_z/10^I <3.44.
$$

By (3), $q_n<d_z<q_{n+1}$, since $s>10m$, $m>10\ell$ and $\ell\ge9(n-2)$. From (9),

$$
0.092\thinspace p^{2e}10^{J+1}
\lt R_{C_{10}}(z)
<0.099\thinspace p^{2e}10^{J+1}. \qquad (13)
$$

Indeed $2s-m-2I=J+1$ and the remaining factor is the reciprocal of $Z_\ast(p^ed_z/10^I)^2$. Since $J\ge140$, Legendre's criterion and (5) give a convergent with a following coefficient of length (8). For each of $e=0,1,2$ the interval in (13) lies strictly between the corresponding consecutive powers of ten even after subtracting two at its lower endpoint. The error sign gives odd coefficient index.

It remains to exclude any competing coefficient of comparable size. Let $t=p'/q$ be a convergent with $q_n<q<q_{n+1}$ and $t\ne z$. Its image $j/h$ under (6) differs from $w$ by injectivity, and from $x$ because $t\ne x$. Applying (6) first at $(x,y)$ and then at $(w,x)$ gives

$$
R_y(t)\le 1+D_n^2(1+D_{n-1}^2) M(w),
$$

where we may use the bounds $D_i<10^{6i+3}$ of Section 4. Since $M(w)\le Q<10^{\ell+n}$, this is less than $10^{\ell+25n+1}$. Passing from $y$ to $C_{10}$ changes the scaled error by less than $10^{-E_{n+1}}$ as in Section 4. Hence

$$
R_{C_{10}}(t)< 10^{\ell+25n+2}<10^{J-1}.
$$

Here $m-3\ell>37n$ for $n\ge3$ (check $n=3$ directly, then use $m>10\ell$ and $\ell\ge 9(n-2)10^{n-3}$ for $n\ge4$), and $E_{n+1}>\ell+25n+2$. By (5) every such coefficient has fewer than $J$ digits. This proves uniqueness and completes Theorem 2. In particular, at the exceptional indices there is no other coefficient of the originally predicted length.

The reason the first discrepancy is so late is arithmetic. Reducing the reflected fraction by an extra factor of $11393$ preserves the error but multiplies the reciprocal approximation coefficient by $11393^2$. This prime first divides both cubic values when $n=7470$. The first decimal interval affected is therefore the one after record $7473$, whereas the reference record in the length formula of [1, Conjecture 8] is $7472$.

## 8. Scope and verification

The finite parts of the proof use small continued fractions, one resultant and two multiplicative orbits. The accompanying script **papers/verification/sikora-check.py** computes these using integer arithmetic. It also checks the first decimal children directly and verifies the large-index residues without constructing the corresponding Champernowne prefixes.

Theorems 1 and 2 concern strict records in every base and the largest intervening terms in decimal, respectively. The irregular nondecimal child data in [2, Table 4] and more distant generations in [1] are separate questions.

## References

1. J. K. Sikora. [On the High Water Mark Convergents of Champernowne's Constant in Base Ten](https://arxiv.org/abs/1210.1263). arXiv:1210.1263 (2012).
2. J. K. Sikora. [Analysis of the High Water Mark Convergents of Champernowne's Constant in Various Bases](https://arxiv.org/abs/1408.0261). arXiv:1408.0261 (2014).
3. D. McFadzean. [On the Transcendence and Normality of the Vulcan Constant](Vulcan-Constant.md), version 1.2, Lemma 2 (2026).
4. A. Ya. Khinchin. *Continued Fractions*. University of Chicago Press (1964).

**Status.** Research draft 1.1. Version 1.0 (2026-12-14) was developed with OpenAI Codex. Version 1.1 (2026-12-15) adds the Remark in Section 6 on the periodicity of the second cancellation, proposed in external review by OpenAI GPT and verified independently by Anthropic Claude Fable 5. The proofs and the proposed corrections have not been independently refereed.
