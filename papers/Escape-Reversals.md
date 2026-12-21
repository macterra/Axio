# A uniform reversal bound for two eccentricity registers during escape

*During escape, the number of sign reversals in either register's increments is absolutely bounded.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Limits the [two-register](https://axionic.org/papers/Two-Register-Rewrite.html) family, including the [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) and [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) launches. Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. Statement

The convergence of the two readers on a single escaping trajectory does not by itself bound how many changes of direction can be obtained by increasing the launch scale. The following argument gives a uniform bound for the encoding of this series. It includes a slow outward flight and the fast transverse passages used to switch commands.

Use the original masses, relative binary launch, similarity and positive binary ray. Use the same two component readers F at every observation without changing layout. Write S for the scale, 0 ≤ a,b ≤ √S, and L(t) = R(0)+tV(0) in auxiliary units. In this note L is an unscaled position. Fix κ > 0 and assume

$$
v_o=|V(0)|\ge1,\qquad |L(t)|\ge\kappa(S+v_ot)\quad (t\ge0).
$$

For all sufficiently large S, take **any** increasing subsequence of ray observations on which one selected component reads an integer with error less than 1/4. Delete holds from the sequence of differences of those integers. The number of changes of sign in the remaining sequence is bounded by a constant depending only on κ and the fixed binary family. The two components can be considered separately. No bound is required on the number of skipped events or the flight duration.

The launch rows of [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) and the perturbed line of the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) satisfy the hypothesis for a common positive κ at large S by their fixed forward clearance, nonzero scaled speed and eventual linear growth. The parent radial launches also satisfy it. The threshold can be large for the nearly stationary scaled rows. The conclusion is qualitative.

## 2. Straight flight estimates

Use ρ(t) = S+vₒt. All constants below may depend on κ. As in the escape proof, impose temporarily the near-ellipse bounds of the parent and |R−L| < κρ/2. Then

$$
|\ddot R|\le K\rho^{-2},\quad |f|+|\dot l|+|\dot e|\le K\rho^{-3},\quad
|R-L|\le Kt/(v_o S).
$$

Integration bounds total variations of l,e by K/(vₒS²). The relative line error is O(1/(vₒ² S)), strictly improving the bootstrap for large S. Initial offsets are O(S⁻⁵ᐟ²), so the element bounds improve as well. The solution continues globally. In particular |l−4/5| and |e−(3/5,0)| are O(S⁻²) throughout. Consecutive ray returns t_j obey fixed upper and positive lower bounds on their spacing. The same holds for the polar time weight. All these estimates are independent of the accepted subsequence.

## 3. The total error in the increment sequence

Put H(z) = 3zzᵀ/|z|⁵−I/|z|³. On turn j freeze this matrix at L(t_j). Let P be the vector from Section 2 of [Two-Register-Rewrite](https://axionic.org/papers/Two-Register-Rewrite.html), the orbital integral for a unit direction. Define

$$
M_j=S^3 |L(t_j)|^{-3}P(L(t_j)/|L(t_j)|).
$$

We claim an absolute bound

$$
\sum_{j\ge0}|F_{j+1}-F_j-M_j|\le K .
$$

First compare the tide with H(L(t))x. Differentiating B twice and integrating along the binary segment bounds the instantaneous error by Kρ⁻⁴(1+t/(vₒS)). The segment and the straight comparison are separated from zero by a fixed multiple of ρ. In the eccentricity equation the linear map on force has bounded norm. After scaling, the integrated cost is at most

$$
K S^3\int_0^\infty\rho^{-4}(1+t/(v_o S))dt
=K\left(1/(3v_o)+1/(6v_o^3)\right).
$$

Freezing the time-dependent matrix within each turn costs at most the maximum turn length times its total variation, multiplied by a constant and S³. Indeed each within-turn difference is bounded by that turn's integral of the derivative norm. This cost is bounded uniformly because

$$
S^3\int_0^\infty \left|\frac{d}{dt}H(L(t))\right|dt
\le K S^3\int_0^\infty v_o\rho^{-4}dt\le K .
$$

This argument also covers very fast flights where ρ changes substantially within the first turn.

For the frozen integral use equal polar angles as in the parent. The position, velocity, angular time weight and linear eccentricity map differ from the reference ones by O(S⁻²). The cost summed over turns is bounded by

$$
K S^3 S^{-2}\sum_{j\ge0}(S+v_o t_j)^{-3}
\le K S(S^{-3}+1/(v_o S^2)).
$$

Here we used the lower bound on turn length and the decreasing integral test. The resulting reference integrals are precisely M_j. This proves the claim for the unmultiplied register G = S³(e−(3/5,0)) on the ray.

Finally write F = mG, with m = (5l/4)³. Use total variation on the whole flight. The supremum of |m−1| is O(S⁻²), the variation of m is O(1/(vₒS²)), the variation of G is O(S/vₒ), and its supremum is O(√S+S/vₒ). The product rule for differences bounds the total variation of (m−1)G by a uniform constant. This proves the claim for F. In particular no error per accepted return has been multiplied by a potentially unbounded count.

## 4. Counting reversals

In each component the sign of M_j is controlled by a polynomial of degree at most two in t_j. Up to positive factors the polynomials are

$$
-L_1 L_2,\qquad 15L_1^2-6|L|^2 .
$$

Each sequence can be split into at most three consecutive blocks of one weak sign. Zeros may be assigned to an adjacent block. If a polynomial vanishes identically take a single block.

For the chosen accepted subsequence, each difference uses a disjoint interval of raw increments. At most two such intervals straddle a block boundary. Within a block an integer move opposite the weak sign forces more than 1/2 absolute accumulated error on its interval, by the strict register margin. There are at most 2K such intervals by Section 3. Removing these and the straddlers leaves at most two reversals. Reinserting each discarded nonzero move adds at most two reversals. A bound of 6+4K follows, including arbitrary holds. Apply the argument to finite prefixes for an infinite sequence.

The checker audit_reversals.py exhausts short ideal sign patterns and accepted subsequences with unit integer moves. It tests the counting argument using the minimal charge of one half per wrong-direction interval. It does not verify the analytic sum bound.

## 5. Scope

This obstructs even a family of arbitrarily long alternating unit commands on one directly read register in this escape regime. It leaves the two-instruction construction intact. A recurrent outer motion violates the forward line condition. Other phases, different observables, layout changes or a guard using sections away from the given ray may also escape the theorem. The argument draws no conclusion about the full conjecture.



## 6. Consequence for changing the addressed register

The same summability estimate works for a fixed linear combination of components. Its leading numerator is still a quadratic polynomial. For the difference F₁−F₂ the integer error is below 1/2, so a single unit change no longer gives a uniform charge. Subsample at changes of size two instead. Any integer change of magnitude two opposite the ideal sign costs more than one unit of error. The same disjoint-interval argument then bounds the number of alternations of such changes.

In particular, arbitrarily many repetitions of “increment first twice, increment second twice” are impossible in this regime under these readers, even though neither register decreases. At the ends of successive two-instruction blocks the difference alternates by +2 and −2. This obstruction concerns the register interpretation itself, independently of the command labels.

The counting audit is archived at [WGUC-Register-Data.zip](https://axionic.org/papers/data/WGUC-Register-Data.zip); run `python3 audit_reversals.py` in the New directory and compare with reversals.txt.

Developed with ChatGPT. The summability estimate, the freezing argument and the block-counting lemma received AI proof review by Claude Fable, including re-derivation of the three cost integrals and reproduction of the 1,170,684-case audit. This is not formal verification or external peer review.
