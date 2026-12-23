# An exact two-bit trace with a one-time initialization in the planar three-body problem

*Four rational launches with common masses and readouts run the complete fourteen-transition cycle forever.*

David McFadzean · Axionic Agency Lab · 2026.12.20 · Revised research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) and the [escape period bound](https://axionic.org/papers/Escape-Period-Bound.html).*

## 1. Claim and interpretation

For each of the four inputs 0x of the two-bit mode in WGUC-3P, one rational launch reproduces Dispatch, Check and the complete fourteen-transition cycle indefinitely. The three positive masses, polynomial section, guard and observation formulas are common to all four launches. The solutions are collision-free forever. In particular these traces cover every admissible capacity for the two-bit exercise, even though the three-cell budget only requires an initial segment.

The construction is a phase encoding of a finite cycle. The two bit values are direct signs of low-degree polynomials. The event rule selects angular phases and thereby fixes the succession of observable states. No table indexed by time is consulted at observation. A physical interaction in which changing an independent tape bit redirects the head has not been demonstrated. If the ban on itinerary lookup is read to exclude any hardwired phase realization, treat this as a negative control for the test. It is emphatically not a solution for arbitrary widths.

## 2. Rational launches

Take G = 1 and masses 1/2, 1/2, 1. The relative binary position and velocity are x = (X,Y) and v. Write R,V for the position and velocity of body 3 relative to the binary barycentre and J for rotation through a positive right angle. Let k be the little-endian integer represented by the two input bits. Set

$$
x_0=J^k(391,-120)/409,\quad v_0=Jx_0,\quad
R_0=(1000,0),\quad V_0=(1,0).
$$

Barycentric positions are −R/2−x/2, −R/2+x/2 and R/2, with identical linear velocity reconstruction. The squared length of x at launch is one. Put r = |x|, s = |R| and B(z) = z/|z|³. Direct subtraction gives

$$
\dot v=-x/r^3+f,\quad f=B(R-x/2)-B(R+x/2),
\qquad \dot V=-B(R-x/2)-B(R+x/2).
$$

For clarity, k in this section is an input value, never an observation index.

## 3. A binary that keeps turning forever

Use temporary bounds 0.8 < r < 1.2, |v| < 2 and horizontal outer speed above 1/2. Then s ≥ 1000+t/2. Since the derivative norm of B at z is 2/|z|³, the segment estimate gives

$$
|f|\le 3/s^3,\quad |\dot V|\le 3/s^2,
\qquad |V-V_0|\le 0.006.
$$

For binary specific angular momentum l and eccentricity vector b, differentiation gives

$$
|\dot l|\le r|f|,\qquad |\dot b|\le 2r|v||f|.
$$

The integral of the inverse cube bound without its factor three is at most 10⁻⁶. Hence |l−1| < 4·10⁻⁶ and |b| < 15·10⁻⁶. The identities

$$
r=l^2/(1+b\cdot x/r),\quad
|v|^2=2/r+(|b|^2-1)/l^2
$$

give 0.9999 < r < 1.0001 and |v| < 1.001. These estimates strictly improve the temporary bounds, exclude every collision and give continuation on every finite time interval. In particular the binary angle θ satisfies 0.999 < θ̇ < 1.001. The displacement d of the outer horizontal coordinate from 1000 increases with speed between 0.994 and 1.006.

## 4. Fixed section and guard

Take positive crossings of

$$
\mathrm{Im}(X+iY)^{32}=0.
$$

They occur precisely at angles jπ/16 with integer j. At odd multiples of π/32 the derivative is negative because cos(32θ) = −1 and the angular velocity is positive. Write

$$
U+iW=(X+iY)^4/(X^2+Y^2)^2 .
$$

Define phase classes p = 0 through 7 by the signs of the comparisons of U and W with ±1/2. More explicitly, use the eight cells around the compass in counterclockwise order starting at east. East means U > 1/2 and |W| < 1/2, northeast means both exceed 1/2, and the other six cells are their quarter rotations. At a positive crossing p equals j modulo 8. The following union of open conditions is the guard.

| Phase | Additional requirement |
|---|---|
| 0 or 5 | Always |
| 1 or 4 | XY < 0 |
| 2 or 3 | X > 0 and Y < 0 |
| 7 | d < 1/5 |
| 6 | Never |

The launch angle is kπ/2 minus twice arctan(3/20), since the half-angle parametrization gives the stated unit vector. The subtracted angle lies between 0.297 and 0.299 radians, by the alternating arctangent series. The first positive crossing has j = 8k−1, p = 7. It occurs between 0.10 and 0.104 time units and its d lies strictly between 1/20 and 1/5. The second has j = 8k and d > 1/5. Therefore phase 7 is admitted exactly once. The angular speed bounds give isolated effective crossings with divergent times. One can unwrap θ from the oriented initial ray, bracket each next grid angle by advancing less than half a grid spacing at a time and refine by monotonicity, using overlapping brackets to avoid equality decisions. The guard tests at positive crossings have strict decisions in their applicable cells.

## 5. Direct observation formulas

The low and high bit signs, read at launch and all accepted events, are

$$
L=\mathbf 1\lbrace10XY-X^2+Y^2>0\rbrace,\qquad
H=\mathbf 1\lbrace-10X-3Y>0\rbrace.
$$

When d < 1/20 report Dispatch, head zero and the word 0LH. When 1/20 < d < 1/5 report Check, head one and the word #LH. Here # is the left marker. For d > 1/5 the tape is #LH, and the remaining fields are

$$
\text{Carry if }U+W>1/2,\quad\text{Return otherwise},
\qquad h=\mathbf1\lbrace W>-2/5\rbrace+\mathbf1\lbrace W>2/5\rbrace+\mathbf1\lbrace W>17/20\rbrace.
$$

The head reads the symbol at position h, with a blank at position three. These Boolean comparisons on the current state are a fixed finite rational semialgebraic partition. Within each cell the head and bits can be read by constant rational registers with zero rounding error. No extra blank need be represented. Only position three when scanned requires its implicit blank. All comparisons have strict margins at the prescribed observations.

## 6. Verification of the cycle

For raw indices modulo 32, L is one at 1 through 8 and 17 through 24. H is one at 10 through 25. This follows by locating the sign changes using the first polynomial divided by r², namely 5 sin(2θ)−cos(2θ), and the second divided by r. At launch the rational coordinates give the input bits directly. At j = 8k−1 the signs still give the same input.

Split a revolution into quarters with raw indices 8q+p. The accepted phases after Check are

| q | Incoming value | Phases |
|---|---|---|
| 0 | 0 | 0, 5 |
| 1 | 1 | 0, 1, 4, 5 |
| 2 | 2 | 0, 5 |
| 3 | 3 | 0, 1, 2, 3, 4, 5 |

The decoder reads Carry at phases 0, 1, 2 and Return at 3, 4, 5. Head positions on these six phases are 1, 2, 3, 2, 1, 0 respectively. In an even quarter the low zero becomes one before the return to the marker. In an odd quarter the low one is cleared on reaching head two. The high bit changes on the next accepted step. Only quarter three reaches the blank, with both bits zero. Hence every accepted edge implements the required **observable** transition. At the next quarter the word is incremented modulo four. After fourteen transitions the same angular labels recur, with the escaping body permanently excluding Check. The proof uses angular order, so no long-time phase precision relative to a wall clock is required.

## 7. What the test establishes

Input 000 has identical unscanned cells, head and control at observations 2 and 4. Its two scanned bits and subsequent head movements differ as required. The trajectories supply this distinction through binary phase. The third body supplies an irreversible initialization flag via its outgoing displacement. Removing the interaction while preserving the free outer drift and Kepler binary would leave the logical trace unchanged.

Thus an exact match on this finite-width test does not establish a scalable mechanism for carry propagation. The companion note examines the limitation of a fixed angular section as width grows. Developed with ChatGPT. Claude Fable reported an independent exact sign check and a Jacobi-coordinate integration. These checks do not establish a scalable carry mechanism. The symbolic and numerical checker check_angular.py and its results are archived at [WGUC-3P-Data.zip](https://axionic.org/papers/data/WGUC-3P-Data.zip).
