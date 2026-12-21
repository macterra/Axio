# A permanent gravitational write and a two-bit clock

*A single flyby writes an unbounded integer that one fixed rational function reads forever, to within a quarter.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) · [Marker obstruction](https://axionic.org/papers/Marker-Obstruction.html) · [Escape period bound](https://axionic.org/papers/Escape-Period-Bound.html).*

## 1. Two claims about the same flyby

Take planar point masses 1/2, 1/2 and 1 in Newtonian units. The proposed first result is a uniform write-once integer register. For each nonnegative integer m, a polynomial-time rational launch starts the binary in the same circular Kepler state. At every time from 1/10 onward a single rational function of the binary alone reads m to within 1/4. The encoding length is linear in the bit length of m. All trajectories are collision-free for all future time. A strict threshold detects zero.

The second result uses the two components of that write to initialize a finite clock. For the four two-bit exercises of WGUC-3P it gives one Dispatch, one Check and the fourteen-step cycle forever. The head and data after initialization can both be read from the binary. Every positive tick is used. In contrast to assigning the initial binary angle from the input, all four launches have identical binary initial conditions. Removing the tidal interaction destroys the transfer.

The limitations are structural. In the first result the integer is written once. In the second the permanent imprint selects a phase and the readout represents the fixed cycle. No repeated physical rewriting of the imprint or feedback from a head to a tape is proved. The two applications have different readers.

## 2. Dynamics and explicit pulse estimate

Write x and v for binary position difference and its derivative. Use R,V for body three relative to the binary centre. Write r and s for the lengths of x and R. Choose a rational unit vector n and an integer L at least 10⁸. Use

$$
x_0=(1,0),\qquad v_0=(0,1),\qquad R_0=L n,\qquad V_0=L^2 n.
$$

Take positions −R/2−x/2, −R/2+x/2, R/2 and analogous velocities. These are rational in the required frame. With B(z) = z/|z|³ the equations are

$$
\dot v=-B(x)+f,\quad f=B(R-x/2)-B(R+x/2),\qquad
\dot V=-B(R-x/2)-B(R+x/2).
$$

Put S = L+L²t and let J rotate by a positive right angle. For the binary use

$$
l=x\times v,\qquad \beta=-lJv-x/r,\qquad
\dot\beta=-lJf-(x\times f)Jv.
$$

On temporary bounds 0.8 < r < 1.2, |v| < 2 and V·n > L²/2, we have s ≥ L+L²t/2. The operator norm of DB is twice the inverse cube of distance. Hence

$$
|f|\le 3/s^3,\qquad |\dot V|\le 3/s^2,\qquad
|V-V_0|\le6/L^3,\quad |R-Sn|\le6t/L^3.
$$

Integrating yields |l−1| ≤ 4/L⁴ and |β| ≤ 15/L⁴. The exact identities

$$
r= l^2/(1+\beta\cdot x/r),\qquad
|v|^2=2/r+(|\beta|^2-1)/l^2
$$

give |r−1| ≤ 30/L⁴, |v| < 1.001 and angular speed between 0.999 and 1.001. These strict improvements ensure continuation forever. In particular, |x−x₀| ≤ 2t and |v−v₀| ≤ 3t.

Let A = 3nnᵀ−Id and write (a,b) = Ax₀. The first-order tidal term on the straight reference escape is Ax/S³. We record generous explicit error constants. The norm of the second derivative of B is at most 24 times inverse distance to the fourth power by direct differentiation. Each point of the binary comparison segment is within 0.6+6t/L³ of Sn and at distance at least 0.99 S from zero. Integration of DB along the segment therefore gives

$$
|f-Ax_0/S^3|\le (100/L+4t)S^{-3}.
$$

Indeed (0.6+6t/L³)/S ≤ 0.6/L+6/L⁵. In the β derivative the linear map from f has norm at most 4, and its change from launch is bounded by 4/L⁴+7t using the position and velocity estimates. Its launch action on (a,b) is (2b,−a). Consequently

$$
|\dot\beta-(2b,-a)S^{-3}|\le (500/L+40t)S^{-3}.
$$

The integrals of S⁻³ and t S⁻³ over nonnegative time are 1/(2L⁴) and 1/(2L⁵). The omitted reference tail from time t is 1/(2L²S(t)²) before the vector factor. Uniformly for t ≥ 1/10 this proves

$$
\left|\beta(t)-\frac{(2b,-a)}{2L^4}\right|\le 300/L^5.
$$

For a rational observer replace β by

$$
E=-lJv-\tfrac12(3-|x|^2)x .
$$

The first-order Taylor approximation for 1/r as a function of r² costs at most 10000/L⁸ in vector norm by the radius bound. In particular, for t ≥ 1/10,

$$
|-2L^4 E_y-a|,\quad |L^4 E_x-b|\le 10000/L. \qquad (1)
$$

These inequalities concern the pair of scalar errors separately. They include all future perturbations. The launch has E exactly zero.

## 3. One unbounded integer, stored permanently

Use the same fixed rational reader at all capacities,

$$
F(x,v)=-E_x/(2E_y).
$$

Take L = 10⁸(m+1)². For the rational unit direction use

$$
n(p)=\frac{(1-p^2,2p)}{1+p^2},\qquad
a=3n_x^2-1,\quad b=3n_xn_y .
$$

As p runs from zero toward the first zero of a, the ratio b/a rises from zero to infinity. This follows by writing it as 3z/(2−z²) for z the slope of n. Let p* give m. For m ≥ 1, z lies in [1/2,√2), so b ≥ 1 and a ≥ 1/m at the root. Indeed 3z/(1+z²) is at least 1 on that interval. For m = 0 the root is zero and a = 2.

Let d be the binary length of m (zero for zero) and K = 2^(2d+15). Take p = floor(Kp*)/K. Ordinary bisection on the integer grid uses the predicate b ≤ ma with positive common denominators cleared. Use the half-open range 0 ≤ p < 1, treating the endpoint 1 as an excluded sentinel. The predicate is false beyond the first pole for m positive. The functions a and b each have derivative bounded by 12 in absolute value. Thus the two scaled measurements of (1) each differ from the exact target components by at most

$$
\epsilon=12/K+10000/L<0.001/(m+1)^2.
$$

The denominator in the scaled ratio is at least 1/(m+1)−ε. Therefore

$$
|F-m|\le\frac{(1+m)\epsilon}{1/(m+1)-\epsilon}<1/4.
$$

This holds at every real time from 1/10 on. The test F < 1/2 detects zero. The integer is recoverable from the binary alone without supplying L. All rational input lengths are O(1+d) and arithmetic takes polynomial time. The price is a vanishing physical signal, an increasing escape speed and an unbounded energy budget across launches. There is no common physical noise tolerance.

## 4. A permanent two-bit initialization with no skipped ticks

For this separate application fix L = 10⁸. In cell order take words 00, 10, 01, 11 and use the direction n(p) above with p respectively 0, 2282/10000, 7975/10000, 12540/10000. The corresponding doubled directions approximate phase offsets 0, 2, 6, 8 ticks of a fourteen-tick circle. The last p exceeds one, which is allowed here.

Use complex notation for pairs. Put

$$
U_0=(n_x+i n_y)^2,\qquad
U=\frac{-4L^4E_y-1+2iL^4 E_x}{3}.
$$

The identity (2a−1+2ib)/3 = U₀ and (1) give |U−U₀| < 0.0001 after time 1/10. At launch U₀ is available from R/L. After the first tick only U is used. The binary alone therefore carries the initialization information. The binary phase clock is

$$
W=\frac{351-280i}{449}(x_1+i x_2),
$$

where the subscripts here indicate components of the relative position. Use all positive crossings of Im(W¹⁴) = 0. They are effective and isolated by the monotone angular speed bounds. At launch the clock angle is −2 arctan(7/20), between −0.674 and −0.673. Consequently the first positive crossing has angle −π/7 at time between 0.22 and 0.23. The second has angle zero at time between 0.67 and 0.68. All later positive crossings are spaced by a fixed positive lower time bound.

Use s/L² below 0.1 to identify Dispatch, between 0.1 and 0.4 to identify Check and above 0.4 for the repeating mode. These comparisons can be squared. The estimate on R−Sn verifies strict decisions and monotonic growth of s follows from the velocity and direction bounds. The event rule has no eligibility filter. The reader uses U₀ for Dispatch, U for Check, and

$$
Z=W U
$$

at all other observations. At the jth cyclic tick, starting at j = 0, Z differs from U₀ times the unit vector at angle jπ/7 by less than 0.001 in each coordinate, uniformly forever.

## 5. Fixed reading rules and finite verification

Use ordinary dot products for complex pairs. The following constants are integer pairs divided by 10000. The first tape bit is one if the reader vector has dot product above 0.9 with either (7818,6235) or (−9749,−2225). The second is one if its dot product with (−9749,2225) exceeds 0.2. Use the appropriate vector from Section 4. Dispatch has head zero, starts with prefix 0 and scans that prefix. Check has head one and the prefix is now the marker. The marker remains in place throughout the cycle. Position three is implicitly blank.

For the cyclic head multiply Z by (9950−998i)/10000. Find the unique largest dot product with these four marker directions, also divided by 10000,

$$
(9010,4339),\ (-6235,7818),\ (-10000,0),\ (9010,-4339).
$$

Let D be that dot product. Head position is the number of thresholds among 0.97, 0.78 and 0.43 exceeding D. Control is Carry if the cross product of the winning marker with the rotated vector is positive and Return otherwise. The small negative rotation resolves distance ties at the turnarounds. This is a finite semialgebraic partition. The head and bits may be given by constant rational registers in each cell. The scanned symbol is read at the decoded head.

The finite verification in check_memory.py uses interval trigonometry and adds the full coordinate error box at each cyclic tick. It checks the signs against the independent WGUC transition table for all 56 cyclic observations and both initialization states per word. Geometrically the four marker directions lie at tick indices 1, 5, 7 and 13. The head follows successive triangular sweeps between them. The tape and control return to their original Carry labels after fourteen steps. Since every later tick satisfies the same box estimate, induction repeats the labels indefinitely. A guard never chooses a different crossing in response to a tape value.

Ablating f leaves the reference binary exactly circular with E = 0 and therefore U = −1/3 for every input, destroying the input discrimination. The impulse is necessary for this fixed observer. The finite cyclic pattern remains encoded in the observer geometry. The calculation demonstrates permanent transfer and phase-coded replay. It does not show that a writable bit redirects the head on each carry. The interpretation of such a fixed finite decoder under the specification’s prohibition on itinerary lookup deserves explicit review.

## 6. What the two claims share

A single gravitational interaction writes a persistent analog quantity from rational initial data. Its ratio can store an arbitrarily large integer and its two components can select a cycle. These are separate uses of the same pulse estimate. Neither permits an independently selected second write. The existing escape-period obstruction still applies to the clock. A fixed fourteen-ray event rule cannot reproduce the three-bit thirty-step period.

The interval checker and its output are archived at [WGUC-Milestones-Data.zip](https://axionic.org/papers/data/WGUC-Milestones-Data.zip).

Developed with ChatGPT. The pulse estimate, the integer register and the clock decoder received AI proof review by Claude Fable, including reproduction of the certified interval checks and an independent numerical integration of the flyby confirming the scaled write at moderate hierarchy parameters. This is not formal verification or external peer review.
