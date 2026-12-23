# Addressing two gravitational registers with a receding third body

*A receding third body repeatedly adds one chosen signed unit to a pair of integers stored in a binary's orbit.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html). Extended by [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html), the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html), [permanent restoration](https://axionic.org/papers/Permanent-Restoration.html) and the [escape reversal bound](https://axionic.org/papers/Escape-Reversals.html).*

## 1. Finite repetition with a common binary encoding

Fix masses 1/2, 1/2, 1 in the planar Newtonian problem, with gravitational constant one. For any positive integers C and N, choose two integer registers between zero and C and one command from the four signed coordinate vectors. Assume the requested N repetitions stay in range. There are rational launches with the following properties.

* At fixed C,N the initial relative binary state depends only on the two integers. The outer Jacobi state depends only on the command.
* At launch and at every one of the first N positive horizontal ray returns of the binary, two fixed polynomial readers of the binary alone give the requested integers to within 1/4. Each return adds the command to the previous pair of rounded readings. Zero is detected by a strict comparison with 1/2.
* All futures are collision-free. Launch bit cost and construction time are polynomial in the bit lengths of C,N and the data. The same section and readers work for every choice.

The command is held for a finite run. No external correction occurs. The advancing register is an orbital element, constant in the isolated Kepler problem. With the tide removed neither register changes on this section. The inactive integer is preserved at the readings. Its physical coordinate can drift within the error allowance.

## 2. Coordinates, launch and reader

Work first in auxiliary units. Let x,v be the binary relative position and velocity, R,V the third body relative to the binary centre, r and s their radii, J a positive quarter turn, and B(z) = z/|z|³. Set

$$
\dot v=-B(x)+f,\quad f=B(R-x/2)-B(R+x/2),\quad
\dot V=-B(R-x/2)-B(R+x/2).
$$

Use the angular momentum and eccentricity vector

$$
l=x\times v,\qquad e=-lJv-x/r,\qquad
\dot l=x\times f,\quad \dot e=-lJf-(x\times f)Jv .
$$

The reference ellipse has semimajor axis one, eccentricity vector (3/5,0) and momentum 4/5. Put D = 1+C+N and S = 10¹⁶ D². With registers a,b choose

$$
x=(2/5,0),\qquad v=\left(-\frac{5b}{4S^3},\ 2+\frac{5a}{8S^3}\right).
$$

For a unit direction n = (u,w) define the vector

$$
P(n)=\pi\left(-\frac{36}{5}uw,\ \frac{12}{25}(15u^2-6)\right).
$$

For the commands +first, −first, +second, −second respectively take

$$
n=(\sqrt{2/5},-\sqrt{3/5}),\quad (\sqrt{2/5},\sqrt{3/5}),\quad (1,0),\quad (0,1).
$$

Thus P is a positive multiple of the chosen command d. Set λ = |P|^(1/3), so 2 < λ < 3. Choose integer R within Euclidean distance 2 of Sλn and take V = R/S. To avoid any rounding oracle approximate each target coordinate to within 1/4 and round that rational to nearest. The fixed constants need O(log S) bits of precision. For example use Machin's identity for π with the alternating arctangent series at 1/5 and 1/239, and rational bisection for roots. These arguments involve only fixed positive radicands separated from zero.

To obtain physical data, multiply every position by S² and divide every velocity by S. Time is multiplied by S³. Reconstruct the positions before scaling as −R/2−x/2, −R/2+x/2, R/2 and likewise for the velocities. This gives zero centre of mass and momentum. Write physical variables with tildes. Read at x̃₂ = 0, x̃₁ > 0 with positive crossing, including the launch separately. Define

$$
F=\left(\frac54\tilde l\right)^3
\left(\tilde l\tilde v_2-\frac85,\ -\tilde l\tilde v_1\right).
$$

Indeed on this ray the parenthesis is exactly e−(3/5,0) and the prefactor is S³(5l/4)³. No scale, time, outer variable or command is supplied to F. The two components can be rounded independently.

## 3. A bound valid for the whole escape

Let ρ = S+t. Temporarily assume |l−4/5| < 0.01, |e−(3/5,0)| < 0.01 and V projected on the launch direction R(0)/s(0) exceeds one. These hold initially. Then s ≥ ρ and, writing p = x/r,

$$
r=\frac{l^2}{1+e\cdot p}<2,\qquad v=J(e+p)/l,\qquad |v|<3.
$$

The derivative of B has norm 2/|z|³, so |f| ≤ 10/ρ³ and |V̇| ≤ 4/ρ² by integration along the binary segment and the triangle inequality. Hence |l̇| ≤ 20/ρ³, |ė| ≤ 70/ρ³ and |V−V(0)| ≤ 4/S. The launch has l = 4/5+a/(4S³), and

$$
S^3(e(0)-(3/5,0))=(a,b)+S^{-3}(5a^2/32,5ab/16).
$$

Integration to infinity as an upper bound gives, on the provisional interval,

$$
|l-4/5|,\quad |e-(3/5,0)|\le 40/S^2 .
$$

The projection bound improves since |V(0)| ≥ 2−2/S. All inequalities improve strictly. The radius has a positive lower bound, both other separations exceed ρ−1, and velocities are bounded. Continuation gives the estimates for all future times. Angular speed l/r² is positive and bounded above and below, so every return is isolated, effectively locatable by angle bracketing, and takes less than 40 auxiliary time units. No raw return is discarded.

## 4. One revolution of the frozen tide

Use the fixed matrix A = 3nnᵀ−I. On the reference ellipse write coordinates X,Y, eccentricity h = 3/5 and angular momentum k = 4/5. The eccentric anomaly q gives

$$
X=\cos q-h,\quad Y=k\sin q,\quad dt=(1-h\cos q)dq .
$$

Compute the integral of the eccentricity derivative with f replaced by Ax over this reference period. The first term integrates to 3πkh JA(1,0) since the time integral of x is (−3πh,0). For the second term put

$$
T=x\times Ax=3uw(X^2-Y^2)+(3-6u^2)XY .
$$

Its two integrated components are the loop integrals of T dY and −T dX. Direct substitution gives

$$
\oint (X^2-Y^2)dY=-2\pi hk,\qquad
\oint XY\thinspace dX=\pi hk,
$$

with the other two pairings zero by parity. Adding both contributions gives πhk times (−15uw,15u²−6), precisely P(n). Since the frozen physical forcing in auxiliary units has the additional factor (Sλ)⁻³, the scaled change is d. This is an integral of a reference vector field. The next estimate justifies using it separately at each actual return.

## 5. Uniform error through N returns

For 0 ≤ t ≤ 40N we have |R−Sλn| ≤ 2+160N from |V| < 4. Each point on the binary comparison segment is within 163D of Sλn. The entire straight comparison to Sλn stays at distance at least S from zero. The bound on the second derivative of B is 24/|z|⁴ by differentiation. Integrating the first derivative along the segment gives

$$
|S^3 f-Ax/\lambda^3|\le 8000 D/S .
$$

Compare at equal polar angle θ, using a star for the reference ellipse. Write ε = 40/S². The formulas of Section 3, with 1+e·p ≥ 0.39 and l ≥ 0.79, give by subtraction

$$
|x-x_{\ast}|\le 10\epsilon,\quad |v-v_{\ast}|\le 5\epsilon,\quad
|r^2/l-r_{\ast}^2/k|\le 60\epsilon .
$$

For the first bound one may use 1.61/0.39 + 0.64/(0.39·0.4) < 10. The linear map from f to ė has norm below 7 and differs from the reference map by at most 41ε, using the products of the position and velocity bounds. The weight dt/dθ is below 6. Also |Ax*/λ³| ≤ 1. Thus the difference of the two angular integrands for S³e is bounded by

$$
6\thinspace[7(8000D/S+3\epsilon)+41\epsilon]+60\epsilon\cdot7
< 10^6 D/S .
$$

Each complete turn covers exactly 2π. Integrating and adding the launch discrepancy yields for every j ≤ N

$$
\left| S^3(e_j-(3/5,0))-(a,b)-jd\right|
\le D^2/S^3+10^7 D^2/S .
$$

Finally |(5l/4)³−1| ≤ 200/S² by Section 3. The vector it multiplies has norm below 3D. The resulting error in F is less than 1/4 by the choice of S. This proves the claim, including preservation of the inactive integer and the zero test.

## 6. Reusing a previously written binary

There is a useful robustness property beyond the launch family. The same N-turn result holds starting on the ray with positive l whenever

$$
|l-4/5|\le S^{-2},\qquad
|S^3(e-(3/5,0))-(a,b)|\le 1/10 .
$$

Indeed the initial eccentricity displacement is below S⁻². The integrated estimates in Section 3 are at most 10/S² for l and 35/S² for e, so the bounds by 40/S² still hold. In Section 5 replace the initial D²/S³ error by 1/10. The final bound remains strictly below 1/4.

Every return in the original N-turn theorem satisfies this stronger input requirement for the updated integer pair. The eccentricity estimate follows directly from Section 5. For l, use the finite time 40N and |l̇| ≤ 20/S³ to obtain

$$
|l-4/5|\le (C/4+800N)/S^3\lt S^{-2}.
$$

Thus one can take the *same already modified relative binary state* and in four separate initial-value problems combine it with any of the four fresh outer commands, subject to the range condition. In each problem the corresponding operation works without recoding that binary. The continuation statement for these counterfactual starts allows real input states. Rational binary launches were proved separately in Section 2. Replacing the outer body mid-flight would be an external intervention. The actual three-body trajectory keeps its original command throughout the proved window.

## 7. What cannot be obtained by waiting

On each single launch the bounds of Section 3 make the total variation of l and e finite. They have limits. The sampled polynomial reader therefore converges for fixed S, and two different integer values with strict 1/4 margins cannot both recur indefinitely. This mechanism cannot realize an infinite bounded cycle with these readers. It also gives no internal controller that changes the direction of the tide on demand. Enlarging S buys a longer finite horizon.

An exact ablation makes the source of the update explicit. Replacing f by zero keeps both l and e constant, so the same binary input has identical readings at every return. The integer increments above require the perturbation. Neither an externally chosen subsequence nor an input-dependent phase table is involved.

The first test program uses the exact launch algebra followed by a floating-point integration in polar angle of the evolving osculating elements and outer Cartesian motion. Its scales are deliberately much smaller than the sufficient bound. It tests finite examples only and shares the eccentricity equations with this proof.

A second numerical program integrates Cartesian Jacobi positions and velocities directly with high-precision arithmetic. It uses the polynomial reader at the first positive return and does not integrate the eccentricity equations. Neither numerical comparison is a rigorous enclosure.

Both test programs, their reference outputs and the data tables are archived at [WGUC-Register-Data.zip](https://axionic.org/papers/data/WGUC-Register-Data.zip); run `python3 check_rewrite.py` and `python3 cartesian.py` in the Two-Register-Rewrite directory and compare with results.txt and cartesian.txt.

Developed with ChatGPT. The launch algebra, the revolution integral, the uniform error budget and the reuse estimate received AI proof review by Claude Fable, including symbolic re-derivation of the orbital integrals and reproduction of both checkers. This is not formal verification or external peer review.
