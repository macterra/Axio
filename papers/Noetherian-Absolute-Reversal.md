# An absolute obstruction to stack round trips under compact analytic dynamics

*For digit-coded stacks the peak depth of any zero-to-zero excursion is absolutely bounded.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.20 · Revised research draft

*Noetherian series, part 5 of 5: [Stack reversal](https://axionic.org/papers/Noetherian-Stack-Reversal.html) · [Block obstruction](https://axionic.org/papers/Noetherian-Block-Obstruction.html) · [Register drift](https://axionic.org/papers/Noetherian-Register-Drift.html) · [Quadratic cost](https://axionic.org/papers/Quadratic-Stack-Cost.html) · **Absolute bound**. Companion to the [GUC specification](https://axionic.org/papers/GUC-Specification.html) and the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. Statement

Fix a compact real analytic manifold X without boundary, a global analytic diffeomorphism F with analytic inverse, global real analytic functions P and Q, an integer base b ≥ 2 and a finite constant D ≥ 0. At every integer time of a finite orbit segment require

$$
f_j=P(F^jx)/Q(F^jx),\qquad Q(F^jx)\ne0,
\qquad |f_{j+1}-b^{a_j}f_j|\le D,\quad a_j\in\lbrace-1,0,1\rbrace. \qquad (1)
$$

The last inequality applies where both readings exist. There is no uniform lower bound on the denominator.

**Theorem.** Suppose nonnegative integer depths satisfy

$$
d_{j+1}-d_j=a_j,\qquad |f_j|\ge g(d_j)
$$

for a fixed function g tending to infinity. Among all such finite segments starting and ending at depth zero, the peak depth is bounded by a constant depending only on the fixed data, including g. The lengths are unrestricted.

For a base-b stack with digits 1 through b−1, nearest digit least significant, and fixed additive reading error η, take

$$
g(d)=(b^d-1)/(b-1)-\eta,\qquad D=b-1+(b+1)\eta.
$$

A hold can preserve the code or make a uniformly bounded edit if D is increased accordingly. An empty pop that leaves the stack empty counts as a hold. Thus the theorem would exclude arbitrarily deep round trips with any number of holds or changes of direction. The proof gives no effective height threshold. Section 8 derives a decision procedure for halting under the two-stack hypotheses without computing this threshold.

The main difficulty is that a limiting normalized denominator can vanish at precisely the observations where the apparent depth changes. We retain separate scales for every arithmetic progression. The proof first obtains bounded depth fluctuations at a suitable centre, then proves equality and rationality of the two limiting time averages there. An irrational cut makes that equality impossible.

## 2. Limits at high readings

Write R for the Noetherian ring of global analytic functions on X [1], T for pullback by F, and use subscripts for integer translates. Fix, for each positive p, the ideal

$$
I_p=(Q_{kp}:k\in\mathbb Z)\subset R.
$$

Choose a finite generating sublist with index set Bₚ of integers k including zero. Put

$$
D_p(x)=\max_{k\in B_p}|Q_{kp}(x)|.
$$

This scale is unrelated to the step error D. For each fixed integer l the scales at x and at its lp translate are comparable by constants depending on p and l. Indeed the translated list generates the same ideal, and all representation coefficients are bounded on X. In particular a positive scale stays positive along that progression.

Consider centred segments with both buffers tending to infinity and absolute central reading tending to infinity. Pass to a subsequence with convergent central points and stabilized letters on every fixed finite interval. Write s for the limiting integer depth differences from the centre, with s₀ = 0. Forward and backward iteration of (1) for fixed j gives

$$
f_j/f_0\longrightarrow b^{s_j}.
$$

For each integer j and positive p also retain the limits

$$
w_{p,j}=\lim Q_j(x_n)/D_p(F^jx_n). \qquad (2)
$$

These bounded coordinates exist simultaneously after diagonal extraction. Every fixed j is eventually observed. The state at time j in the limit is the corresponding translate of the limiting central point. For any H in the ideal Iₚ its normalized evaluation at j is well defined,

$$
L_{p,j}(H)=\lim H(F^jx_n)/D_p(F^jx_n).
$$

For this last assertion we must keep slightly more data than (2). Retain also the entire finite generator vector at each site,

$$
v_{p,j}=\lim (Q_{j+kp}(x_n)/D_p(F^jx_n))_{k\in B_p}.
$$

Its maximum norm is one, and its zero component is (2). Express H in the fixed list and evaluate its coefficients at the limiting state. This defines L independently of representation and continuously in these coordinates. It is additive, with multiplication by a coefficient in R acting through its value at the site. For any fixed l, the ratio of the scale at j+lp to the one at j has a positive finite limit, obtained by taking the maximum of the normalized translated generators. Consequently

$$
L_{p,j}(T^{lp}H)=0\quad\Longleftrightarrow\quad L_{p,j+lp}(H)=0. \qquad (3)
$$

Call site j visible for p if its coordinate (2) is nonzero. The assertions about normalized evaluations and (3) persist on the closure of translates of the data by continuity and the fixed two-sided scale comparisons.

## 3. Exact relations at visible sites

For every p there is a positive integer hₚ depending only on the fixed system and p with the following property. On any one limiting profile, along each residue class modulo p hₚ, the visible sites for p lie on a single affine depth line. Its slope belongs to a fixed finite set. A class without visible sites imposes no condition.

Here are the algebraic details. Treat a progression starting at index i using the automorphism T to the power p, working at the translated centre. In R[u,w] form the subalgebra

$$
\mathcal B=R[U_k,W_k:k\in\mathbb Z],\qquad
U_k=uP_{kp},\quad W_k=wQ_{kp}.
$$

It is finitely generated over R by finite generation of the two shift ideals, hence Noetherian. The progression shift fixes the formal variables. Evaluate at the translated points using

$$
w=1/D_p(F^ix_n),\qquad u=w/f_i.
$$

All generators have finite limits by Section 2. This defines a homomorphism χ to the reals. Its kernel contains the shift-invariant ideal generated over all integers k and positive l by

$$
\prod_{t=-pl}^{pl}(U_{k+l}W_k-b^tU_kW_{k+l}).
$$

Indeed a factor vanishes in the limit by the depth difference, even when a normalized denominator vanishes. The ideal is fixed independently of the profile. Choose hₚ to fix every minimal prime over it under the progression shift. There are finitely many [2]. Choose one such prime J inside the kernel.

Start at any visible site by taking that i as the centre. Both generators at zero are outside J. All their shifts by multiples of hₚ are outside J by inverse invariance. In the fraction field modulo J the ratio at hₚ equals the ratio at zero times a fixed power of b with exponent t between −p hₚ and p hₚ. The hₚ-fold progression shift propagates the same factor forward and backward. Clear denominators before applying χ. At every other visible site in that class the depth difference is therefore

$$
s_{i+kp h_p}-s_i=kt. \qquad (4)
$$

In particular on a bounded profile the depths agree at all visible sites in each such class. If the class has only finitely many visible sites, the boundedness argument needs care. In fact a class with one visible site has infinitely many in both directions. Apply the scale comparison argument of Section 2 to the list of shifts by p hₚ, normalized by the original p-scale at i. The list maximum is bounded below at the centre by the visible coordinate. Every fixed translate of that list still has a strictly positive limiting maximum. Thus within a fixed distance of every integer along this progression there is another visible index. The distance is uniform for fixed p, regardless of the possibly nonuniform size of the positive maximum.

Taking p = 1, the normalized vector at zero supplies at least one visible site. Equation (4), the bounded gaps just proved and unit depth increments give a fixed K and a finite set V such that every limiting profile satisfies

$$
|s_j-s_i-v(j-i)|\le K\quad(i,j\in\mathbb Z) \qquad (5)
$$

for one v in V. For example, with m the largest absolute index on the generating list for the h₁ progression, take K = 4h₁(m+1). The slopes have absolute value at most one. This recovers the limiting part of the earlier register-drift argument.

## 4. A local algebra lemma on periods

**Lemma.** Let A be a Noetherian local ring containing the reals, with maximal ideal m and residue field K of characteristic zero. Let σ be an automorphism fixing the reals. Assume the elements of K periodic under σ are exactly the reals. There is one positive integer e such that every ideal periodic under σ is fixed by its power of exponent e.

**A common field for all graded pieces.** The finite-dimensional space m/m² carries an invertible semilinear map with coordinate rule

$$
x\longmapsto B\sigma(x).
$$

Adjoin to K a square matrix Y of independent indeterminates of this dimension, extending σ to the rational function field L by

$$
\sigma(Y)=B^{-1}Y.
$$

This is invertible and the columns of Y give a fixed frame after extension. In dimension zero simply take L = K. Periodic elements of L form a field C algebraic over the fixed field of L, since each finite orbit yields a polynomial with fixed coefficients. To bound their periods we need a little more than this observation.

Any finite real-linearly independent family in C is independent over K. Otherwise take a shortest relation over K, normalize one coefficient to one, and apply a common power fixing the family. Subtraction forces every coefficient to be periodic in K, a contradiction. Choose a transcendence basis Z of C over the reals. Its monomials remain independent over K, so Z is finite. A family in C independent over the real rational function field in Z is independent over K(Z), by clearing denominators and applying the same independence to the family times monomials. The compositum K(Z)C lies in the relative algebraic closure of K(Z) inside L, finite over K(Z) by finite generation [3]. Hence C is finite over the real rational function field in Z. A common period e of Z and a finite field generating list fixes all of C.

Every graded piece

$$
G_j=\mathfrak m^j/\mathfrak m^{j+1}
$$

is an equivariant quotient of a symmetric power of the first piece, including the scalar piece in degree zero. After scalar extension, images of fixed monomials span. Choose a basis from them. In a fixed frame, any periodic subspace is fixed by the power of exponent e since its unique reduced row echelon coordinates are periodic. A subspace fixed by that power has a basis fixed by that power, so its subspaces and quotients admit the same argument for periodic subspaces. Likewise any periodic linear map between such subquotients is fixed under conjugation by the power of exponent e, by its matrix entries. Here the subspaces defining the subquotients must be fixed by the power of exponent e. Equalities descend by faithful scalar extension.

**Lifting through all orders.** Put τ equal to the power of exponent e. Take a periodic ideal and write Jᵢ for its finite cycle under τ. The images of their intersections with each power of m in the corresponding graded piece are identical by the preceding paragraph. Denote the common subspace by Hₛ in degree s. We prove simultaneously for all s ≥ 0 that the intersections agree modulo the power s+r for every r ≥ 1. The case r = 1 is established.

Suppose agreement holds for r. Given a leading term in Hₛ, choose a lift x in Jᵢ intersected with the sth power and y in the next ideal intersected with that power, matching x modulo the power s+r. The class of x−y defines a map

$$
\Delta_i:H_s\longrightarrow G_{s+r}/H_{s+r}.
$$

Changing y changes the difference by a term with class in the quotient kernel. Changing x without changing the leading term adds an element of the current ideal in order s+1, which can be matched in the next ideal through order s+r inclusive by the hypothesis at s+1. Thus the map is well defined. It is K-linear by lifting scalars to A and multiplying both choices by the same lift. No coefficient field inside A is required.

The maps are cyclic translates by τ, hence periodic and therefore identical by the fixed-frame argument. Their sum is zero by choosing successive matching lifts around the cycle. The last and first lifts differ by an element in the starting ideal of order at least s+r. Characteristic zero forces each map to vanish. Adjusting y by an element of the next ideal of order at least s+r now achieves agreement modulo the power s+r+1. Cycling the inclusions gives equality. Induction and Krull intersection on the quotient by each ideal [4] give equality of the ideals themselves. ∎

## 5. Visibility for an invariant measure

Take one bounded limiting depth profile from Section 2. Let Y now denote its compact metrizable two-sided shift orbit closure, keeping the **absolute integer levels of that profile** without recentering, the base states and all normalized vectors. Write S for the left shift. Fix an ergodic invariant probability μ on Y. We claim there is a positive p₀ depending on μ such that for every multiple p of p₀, almost every point has site zero visible for p.

First work on the base. Choose an ideal 𝔭 of R maximal among ideals whose common zero set at the central base state has positive μ-measure. Noetherianity supplies it and finite generation makes the event measurable. It is prime, since a vanishing product gives one factor vanishing on a positive subset. Write E for its zero event. Every coefficient outside 𝔭 vanishes on a null subset of E by maximality.

By recurrence E overlaps some positive translate in positive measure. The sum of the two ideals then has a positive zero event. Maximality of both forces equality. Thus 𝔭 has a finite orbit of some length d. Its distinct translates have pairwise essentially disjoint zero events, and their union has full measure by ergodicity. On E the dth power of S is ergodic with respect to the normalized restriction, because the union of the d translates of an invariant subset is invariant modulo null sets.

Localize R at 𝔭 and use the automorphism induced by the dth power of T. Its residue field is the fraction field of R modulo 𝔭. This embeds into measurable real functions modulo almost everywhere equality on E, using the null-set assertion above separately for each denominator. An element periodic under this automorphism has a finite list of orbit values as measurable functions. The elementary symmetric functions of that list are invariant and therefore constant almost everywhere. The original element satisfies a real polynomial split into real linear factors, since the list takes real values at an ordinary point of simultaneous validity. In a field this forces the element to be real. The local lemma applies. Use the same e at all d conjugate primes and set

$$
p_0=de.
$$

For p divisible by p₀ and any positive l, the localized ideal generated by the shifts at multiples of lp is periodic under the shift of length d, since the shift of length lp preserves it. The lemma makes it invariant under the pth shift. Since it contains Q we obtain

$$
I_{lp}R_{\mathfrak p}=I_pR_{\mathfrak p}. \qquad (6)
$$

The same holds at every translated prime. This is a localized equality. No global stabilization of the descending sequence is used.

Suppose now that the normalized Q at zero for p vanishes with positive probability. Inside the finite R-module Iₚ choose a maximal submodule M containing Q such that all its elements have normalized evaluation zero simultaneously on a positive-measure event. This is possible by the assumption and the coefficient rule of Section 2. Again finite generation gives measurability. Under the pth shift the zero events transform equivariantly by (3), and maximality is preserved (M is maximal even among all submodules with a positive zero event, since every enlargement still contains Q). For some positive l, recurrence gives positive overlap between the zero events of M and its translate by lp. Their sum therefore has a positive zero event. It contains both submodules, so maximality of each forces the sum to equal each of them. Thus

$$
T^{lp}M=M
$$

for this l. In particular M contains the entire ideal generated by shifts of Q at multiples of lp. On a positive subset of one base event all its members therefore have normalized evaluation zero. By (6), for each member of the finite generating list of Iₚ some coefficient outside that base prime multiplies it into M. These finitely many coefficients are simultaneously nonzero almost everywhere on that base event. Hence the whole normalized vector is zero there on a positive subset, contradicting its maximum norm one. This proves the claim.

## 6. Equality of the past and future means

Take any two ergodic invariant probabilities on the orbit closure Y of the same bounded profile. Choose p a common multiple of their two visibility thresholds. For this p the original profile has a single depth value at all visible sites of each residue class modulo

$$
H=p h_p
$$

by Section 3. Every class has a visible site. Indeed the first measure gives full probability to points visible simultaneously on any given H consecutive sites. That open condition must occur on an actual translate of the original profile. Write the resulting H values as a periodic template.

Almost every point for either measure is visible at every site for p, by countable intersection. Approximate each such point by translates of the original profile, passing to a subsequence of constant translating residue modulo H. At any fixed site nonzero visibility persists on the approximants eventually. Thus its depth is the corresponding template value with that phase shift. The entire depth sequence is a shift of the template. Invariance makes the expected central depth the arithmetic mean of the H integers, the same rational number for both measures.

Ergodic invariant probabilities exist on this compact shift space. The maximum and minimum of the continuous central-depth integral over invariant probabilities are attained by ergodic measures, by the extreme point characterization. They therefore coincide. Every subsequential weak limit of empirical measures along either time direction is invariant by telescoping. We have proved

$$
\lim_{n\to\infty}\frac1n\sum_{j=0}^{n-1}s_j
=\lim_{n\to\infty}\frac1n\sum_{j=-n}^{-1}s_j
\in\mathbb Q. \qquad (7)
$$

The comparison used only two measures at a time. Neither a common period over all measures nor uniform convergence over different orbit closures was required.

## 7. An irrational cut

Suppose peak depths N tend to infinity on empty-to-empty runs. Choose a peak and cut at the last visit to floor(N/2) before it and the first such visit after it. On the cut interval all readings tend uniformly to infinity in absolute value. Each half has at least N/2 steps.

We first show that every limiting profile centred arbitrarily far from both cut endpoints has slope zero in (5), after discarding finitely many runs. The precise assertion is that every subsequential limit of such centres has zero slope. Enlarge V to contain zero. Choose a fixed n so large that distinct candidate slopes differ by more than

$$
(2K+2)/n
$$

and every nonzero slope has absolute value greater than K/n. Singleton cases need no separation. There is a fixed buffer B such that on all sufficiently late runs every n-step interval with B spare steps on each side inside the cut has its mean depth increment within K/n of a candidate. Otherwise take counterexamples with both buffers tending to infinity and pass to Section 2. Equation (5) and eventual agreement of the finite word contradict the violation.

Adjacent means differ by at most 2/n. Hence one candidate applies throughout the buffered cut. A positive candidate forces strictly positive increments on every full n-step piece of the descending half after trimming B steps at the outer end. The remainder and trim can lose at most n+B, contradicting a drop of at least N/2. A negative candidate likewise contradicts the ascending half. Thus zero applies everywhere in the buffered interior. In any limiting profile there, the mean on every n-step piece is within K/n of zero. Concatenation and (5) force its slope to be zero by the choice of n. In particular the entire centred profile is bounded.

On the ascending half from the left cut endpoint a to the peak c, put

$$
q_N=\lfloor 3N/4\rfloor+\sqrt{2}/2,
\qquad A(t)=\sum_{j=a}^{t-1}(d_j-q_N),\quad a\le t\le c.
$$

Choose a minimizer t. It is interior for large N since the first summand is negative and the last positive. The adjacent summands give

$$
d_{t-1}\lt q_N\lt d_t .
$$

Unit increments force the depth at t to equal the ceiling of the cut level. Consequently t is at least N/4−2 steps from either endpoint of the ascending half. Take a limiting profile centred there. It is bounded as just proved. Minimality, passed to each fixed finite length, gives for every positive n

$$
\frac1n\sum_{j=-n}^{-1}s_j\le \sqrt{2}/2-1
\le \frac1n\sum_{j=0}^{n-1}s_j .
$$

Equation (7) forces a rational number to equal this irrational number. This contradiction proves the theorem. ∎

## 8. Consequence for a universal machine

**Corollary.** No deterministic single-tape Turing machine with undecidable halting on its finite inputs admits the following simulation for all inputs. Use the fixed compact analytic update of Section 1 once per machine transition. Store the two tape halves by two fixed quotients, one per half, with bounded additive errors and positive base digits. Each half includes all cells between the head and that endpoint of the visited interval extended to include the initial input, excluding the scanned cell. Blanks inside the interval are retained. Tape symbols may carry an origin mark.

**Proof.** Both depths obey (1) with their own constants. At an outward move past an endpoint, the empty half stays empty. A stationary write changes neither half. The theorem applies to every segment between two visits to the same moving endpoint, since the corresponding half is empty at both observations.

We describe a semidecision procedure for nonhalting using only the ordinary machine on its input. Simulate it, checking for exact repetition of a nonterminal configuration. Also check all pairs of times u < v at which the head is at the right endpoint at both times, the latter endpoint strictly farther right. Let m be the minimum head position during that segment and let Δ be the positive head displacement. Check that the control states agree and the finite tape word from m through the head at u equals the word from m+Δ through the head at v. Test the reflected condition on the left as well. Use the actual tape alphabet of the machine. An auxiliary origin mark in a simulator need not be tested unless the machine itself reads it.

Every such certificate is sound. To the right of both heads the tapes are blank. Thus the half-lines beginning at the two indicated cuts agree under translation. The segment reads no cell left of its cut. Determinism and translation invariance repeat the segment shifted by Δ, and induction repeats it forever. The reflected case is identical. A terminal state is never used in the test.

Every infinite run supplies a certificate. If the visited interval stays bounded, finite control and the finite tape alphabet force exact repetition. Otherwise some endpoint advances infinitely often. Suppose it is the right one. At successive new right records the right depth is zero, so the theorem bounds that depth by one constant B between every two such records. Between consecutive records the right endpoint stays fixed until the final move. From any record u onward the head therefore never moves left of its position at u minus B. Infinitely many records and only finitely many control states and length B+1 trailing words give two records with matching state and trailing word. The tested word is a suffix of that word. The left case follows by reflection.

The procedure enumerates finite pairs and needs no knowledge of B. Combined with ordinary detection of halt it decides halting, contradicting the hypothesis. ∎

This argument concerns an ordinary translation-invariant two-way tape, as in GUC-3P. It requires neither a prescribed instruction pattern in the universal machine nor a computable bound from the analytic proof. It also uses no information about how the launch is prepared.

## 9. Scope and status

The theorem would supersede the quadratic lower bound for empty-to-empty direct stacks under the same fixed analytic interface. It also applies to excursions between any two bounded depths if the intermediate depths rise without bound, by using the same cuts. It says nothing against a register that only grows, against ordinary counters whose unit increments remain bounded additive errors, or against a decoder that switches quotients. It does not establish that a Newtonian event map has a global analytic compact extension. Those distinctions leave [GUC-3P](https://axionic.org/papers/GUC-Specification.html) open.

The proposed proof was developed with ChatGPT. Claude Fable reviewed Sections 2–8 and reported independent finite checks of the cut and the machine certificates. The revision spells out maximality in Section 5. No claim of priority or formal verification is made. The finite checks are reproducible with check_absolute.py in the shared archive [WGUC-3P-Data.zip](https://axionic.org/papers/data/WGUC-3P-Data.zip).

## References

1. Jesús M. Ruiz, [On the Real Spectrum of a Ring of Global Analytic Functions](https://www.numdam.org/article/PSMIR_1986___4_84_0.pdf), Section 2, on Noetherianity of the global analytic ring, citing Frisch.
2. The Stacks Project, [Noetherian rings](https://stacks.math.columbia.edu/tag/00FM), on finite generation and minimal primes.
3. The Stacks Project, [Lemma 9.26.11](https://stacks.math.columbia.edu/tag/037J), relative algebraic closure in a finitely generated extension.
4. The Stacks Project, [Lemma 10.51.4](https://stacks.math.columbia.edu/tag/00IP), Krull intersection.
