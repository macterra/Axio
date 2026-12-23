# Two consecutive gravitational register instructions

*One fast outer passage delivers any ordered pair of signed unit instructions on two consecutive returns.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Builds on [Two-Register-Rewrite](https://axionic.org/papers/Two-Register-Rewrite.html). Companions: [Zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) · [Permanent restoration](https://axionic.org/papers/Permanent-Restoration.html) · [Escape reversals](https://axionic.org/papers/Escape-Reversals.html).*

## 1. Result

Use the masses, section, polynomial register pair and binary launch of [Two-Register-Rewrite](https://axionic.org/papers/Two-Register-Rewrite.html), Sections 1–2. The notation is recalled below. The new claim covers every ordered pair of instructions from the list

$$
d_0=(1,0),\quad d_1=(-1,0),\quad d_2=(0,1),\quad d_3=(0,-1).
$$

For each pair there is one rational outer launch independent of the two input integers. At the first and second successive positive binary ray returns the readings are within 1/4 of the initial pair plus the respective partial sums. The same launch of the relative binary works for all sixteen choices. No crossing is discarded, and the third body is never replaced. Require all logical values to lie between zero and the chosen capacity C. The approximation also holds for signed intermediate values if no logical configuration is required there.

This is a finite, open-loop result. Two instructions are specified in the outer initial state. The proof supplies neither a third instruction nor a choice of the second instruction by the first result.

## 2. Launch

In auxiliary units the masses are 1/2, 1/2, 1. Let x,v be the binary relative position and velocity, R,V the third body relative to the binary centre. Use positive quarter turn J, l = x × v and eccentricity vector e = −lJv−x/|x|. Set η = 1/S, δ = η³, where S is a large positive integer. Uniformly allow 0 ≤ a,b ≤ C ≤ √S. Write

$$
x=(2/5,0),\quad v=(-5b\delta/4,2+5a\delta/8),\quad R=S A,\quad V=S W.
$$

For an instruction pair i,j read its row in pairs.txt. The last four integers divided by 10⁷ give the two components of A followed by those of W. This fixed finite table specifies launch constants only. The observer has no table. The original slow radial launches are replaced, including for the four equal-command pairs.

Use positions −R/2−x/2, −R/2+x/2, R/2 and corresponding velocities. Multiply positions by S², velocities by 1/S to obtain the physical variables denoted by tildes. The physical section is the ascending positive horizontal binary ray. At launch and on this section read

$$
F=(5\tilde l/4)^3(\tilde l\tilde v_2-8/5,-\tilde l\tilde v_1)
=(5l/4)^3\delta^{-1}(e-(3/5,0)).
$$

The scale need not be supplied to the reader. The theorem holds for all sufficiently large S uniformly under the displayed capacity bound. Taking a sufficiently large fixed integer times (1+C)² suffices. There is no claimed explicit onset. The data take polynomial time and bit length in the bit length of C for this choice.

## 3. Escape and regular dependence

Put Y = R/S, B(z) = z/|z|³. In auxiliary time the exact equations are

$$
\ddot Y=-\delta[B(Y-\eta x/2)+B(Y+\eta x/2)],\qquad
\dot v=-B(x)+\eta^2[B(Y-\eta x/2)-B(Y+\eta x/2)] .
$$

Write L(t) = A+tW. The checker verifies |A| < 9, 10⁻⁶ ≤ |W| < 1.3 and |L| > 1.1 on the forward half-line by the closest-point formula. Thus |L| ≥ c(1+t) for a fixed c > 0 by finiteness, continuity and eventual linear growth. This also holds uniformly for all sufficiently small perturbations of the rows. The additional limiting line in the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) has the same bounds.

Temporarily assume |Y−L| < c(1+t)/2, |l−4/5| < 0.01 and |e−(3/5,0)| < 0.01. As in the parent proof the binary radius is bounded above by 2 and away from zero, and speed is below 3. For small η both shifted Y arguments have length ≥ c(1+t)/4. The equations bound the outer acceleration by a constant times δ/(1+t)² and the binary tide by a constant times δ/(1+t)³, using the derivative of B. Integrating gives |Y−L| ≤ Kδt and changes of l,e bounded by Kδ via the exact identities in the parent. Initial element offsets are O((1+C)δ). All three provisional bounds improve strictly. Continuation is global. The angle has positive upper and lower speed bounds, ensuring effective successive crossings without collisions or stalls.

On a fixed interval containing two reference periods and the nearby transverse returns, the vector field and its derivatives are smooth on a common compact neighborhood. With f denoting the binary tide, Taylor expansion gives

$$
f=\delta H(Y)x+O(\delta\eta^2),\qquad
H(Y)=3YY^T/|Y|^5-I/|Y|^3 .
$$

The symmetric difference cancels the even term. The actual binary state differs from the reference ellipse by O((1+C)δ) on this interval by the integral equation and Gronwall's inequality. The crossing times differ from 2π and 4π by the same order by transversality. The outer line error is O(δ). All constants are independent of the register values.

## 4. Integrals over successive turns

Use eccentric anomaly q on each unperturbed turn m = 0,1. Set

$$
x_{\ast}=(\cos q-3/5,(4/5)\sin q),\quad r_{\ast}=1-(3/5)\cos q,\quad
t=2\pi m+q-(3/5)\sin q,\quad g=H(L(t))x_{\ast} .
$$

A prime here means d/dq. Since dt = r* dq and the exact derivative is −lJf−(x × f)Jv, the limiting scaled change is

$$
I_m=\int_0^{2\pi}\left[-(4/5)r_{\ast}Jg-(x_{\ast}\times g)Jx_{\ast}'\right]dq .
$$

In particular the line is advanced by the first turn when computing the second. Substitution of Section 3 into the derivative and trimming the shifted endpoints costs O(η²+(1+C)δ) in the scaled integral. From the parent launch identity the initial scaled discrepancy is O((1+C)²δ). The multiplier (5l/4)³ differs from one by O((1+C)δ). Thus at turn j ≤ 2,

$$
F_j=(a,b)+\sum_{0\le m\lt j} I_m+O(\eta^2+(1+C)^2\delta).
$$

The remainder tends uniformly to zero. This argument requires approximation of changes to orbital elements. Direct comparison of nearby positions followed by multiplication by S³ would not suffice.

## 5. Finite certificate for the launch table

The executable certificate certify.py uses outward-rounded interval arithmetic to evaluate the composite Simpson sums with 2048 equal panels in q. Each sum is within 0.001 of the selected component. The last duplicate pair is the limiting line used for the conditional operation. The numerical search that suggested the rational rows plays no role in the certificate.

Here is a bound on the omitted quadrature error. Extend q to the complex disk of radius 1/20 about any real integration point, with Euclidean norms and bilinear dot products. Sine and cosine have modulus below 1.01. Hence |r*| < 1.61, the time displacement is below 0.081, and the line displacement is below 0.106. If the real line value has norm M ≥ 1.1, the complex line has norm ≤ 1.1M and the change in its bilinear square is at most 0.21 M². This keeps the square in the right half-plane, giving a holomorphic branch of each inverse power. Also |x*| < 2 and |x*′| < 1.4. It follows that

$$
|g|\le 2 M^{-3}\left[3(1.1)^2/(0.79)^{5/2}+1/(0.79)^{3/2}\right]<20 .
$$

The vector integrand has norm below 200. Cauchy's derivative bound gives a fourth derivative at most 24 · 200 · 20⁴ in each component. The composite Simpson bound is therefore

$$
\frac{2\pi}{180}\left(\frac{2\pi}{2048}\right)^4 24\cdot200\cdot20^4<0.003 .
$$

Each integral component is within 0.004 of the corresponding instruction, leaving at most 0.008 accumulated discrepancy before the vanishing error. This proves the two-return claim. Turning off the tide fixes both orbital elements and erases both updates.

The finite checks in cartesian_test.py instead integrate the exact Cartesian Jacobi equations numerically. They test examples and do not set the onset in Section 2.

The certificate, drivers, launch table and reference outputs are archived at [WGUC-Register-Data.zip](https://axionic.org/papers/data/WGUC-Register-Data.zip); run `python3 certify.py` and `python3 cartesian_test.py` in the New directory and compare with certified.txt and numerics.txt.

Developed with ChatGPT. The regular-dependence argument, the Simpson–Cauchy remainder budget and the launch table received AI proof review by Claude Fable, including independent quadrature of all sixteen rows agreeing within 0.00003. This is not formal verification or external peer review.
