# A gravitational torque signal for the first carry branch

*Opposite tape orientations send one common outer launch into opposite first head movements.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html), transferring the estimates of [Gravitational XOR](https://axionic.org/papers/Gravitational-XOR.html). Extended by [Two raw returns](https://axionic.org/papers/Two-Raw-Returns.html).*

## 1. The experiment

Can two launches with exactly the same outer position and velocity yield opposite next head movements as a function of a binary tape orientation? The proposed construction gives a positive answer on the first common return. A fixed guarded section also reproduces arbitrarily many finite repetitions of the two-bit exercise from WGUC-3P, starting in Carry at cell one. The proof uses the estimates of the earlier gravitational XOR paper, with changes detailed below.

The physical separation is the main claim. Both tape bits are functions of the binary position. The head and its Carry or Return state are functions solely of the outer Jacobi position and velocity. At the first raw return every input is accepted. A monopole outer equation cannot produce either head movement. In that precise sense the interaction is necessary for this observer.

There are important limits. The guard later uses the inner phase and high bit. The binary advances along a programmed phase cycle. There is no proof that the outer response redirects a subsequent binary write. The construction omits Dispatch and Check and proves no infinite-time assertion. Its hierarchy parameter controls the available time horizon. It is a subexperiment, not a WGUC-3P witness.

## 2. Rational launches

Use masses 5/8, 5/8 and 1 with G = 1. Write x = (X,Y) for body two minus body one and R for body three minus the binary centre. Velocities are v and V. In the zero centre-of-mass frame the binary centre is −4R/9 and the third position is 5R/9. Write r and s for the inner and outer radii. The signed specific angular momenta are l and h, and the angles are φ and θ.

First use unscaled units. For integer n tending to infinity set

$$
s_0=9n^2/2,\quad v_b=(n-1)/n^2,\quad
b=1/n^2+\frac{225}{32s_0^3},\qquad
Q(v)=\frac{9}{40}(b-v^2)^{-3/2}.
$$

Choose M nearest Q at the base speed. Invert Q at M + 1/64 on its positive branch and round the speed up to a multiple of the inverse fourteenth power of n, taking the first grid value whose period ratio reaches the target, obtaining vₒ. Launch R along the positive horizontal ray at s₀ with V vertical upward at speed vₒ. Denote initial outer angular momentum by H = s₀vₒ.

Let q = L+2Hᵦ be the unsigned tape value, with L the first cell and Hᵦ the second. Let J denote a positive quarter turn in this paragraph. Round √2−1 to a multiple of the inverse tenth power of n to obtain t. Put

$$
e_q=J^q\frac{(1-t^2,2t)}{1+t^2},\qquad x_0=5e_q,\qquad v_0=Je_q/2.
$$

The inner orbit starts circular in its Kepler elements with mean motion 1/10. Its launch angle is π/4+qπ/2 up to O(n⁻¹⁰). Rounding comparisons reduce to rational inequalities by squaring and cubing nonnegative quantities, with the speed comparisons restricted to the bound branch. Binary search costs polynomial time in the bit length of n. No numerical root of the coupled dynamics is required for this asymptotic family.

**Physical normalization.** Divide all positions by H² and multiply velocities by H. This is exact Newtonian similarity, dividing elapsed time by H³. It preserves crossing order, has rational cost and makes the physical initial outer angular momentum exactly one for all n and all q. Use tildes for these physical quantities. This step removes any need for the decoder to be given the launch radius or n.

## 3. Return estimates and changed mass factors

In unscaled variables put B(z) = z/|z|³. The exact Jacobi equations are

$$
\dot v=-\frac54 B(x)+ B(R-x/2)-B(R+x/2),\qquad
\dot V=-\frac98[B(R+x/2)+B(R-x/2)] .
$$

The inner and outer Kepler parameters are 5/4 and 9/4. The reduced masses are now 5/16 and 5/9. With W measured per unit outer reduced mass,

$$
W=-\frac94\left[\frac1{2|R+x/2|}+\frac1{2|R-x/2|}-\frac1s\right].
$$

The quadrupole coefficient changes by the factor (1/4)/(4/25) = 25/16 relative to the [gravitational XOR paper](https://axionic.org/papers/Gravitational-XOR.html). On the reference circle

$$
W=-\frac{225}{64s^3}(1+3\cos(2\phi-2\theta))+O(s^{-5}).
$$

In particular the circular mean gives the correction in b. Odd multipoles vanish by symmetry.

For clarity the estimates used from Sections 2–7 of that manuscript are recorded here, with the dependencies needed for the change of masses. Let j count positive outer revolutions, up to J = floor(n^{1/3}). All estimates refer to that window.

1. Q has derivative of order n^{13/2} at the base speed. The required change of speed is O(n^{-13/2}) and the remaining error in Q is O(n^{-15/2}). The initial binding energy is asymptotic to −n⁻³. The bootstrap of Section 3 uses the same outer Kepler parameter, the same bounded inner elements, and the same inverse-power bounds. The changed positive reduced masses enter only as constant ratios. It gives a collision-free segment, strictly increasing θ, s bounded below by a constant times n² and above by a constant times n³.

2. The inner Kepler averaging primitive of Section 4 applies unchanged. The new W has the same derivative bounds. The averaged potential at launch has error O(n⁻¹⁰) relative to the stated quadrupole mean, independently of orientation. The outer Kepler energy ε obeys

$$
\epsilon=\epsilon_{\ast} -\bar W+O(Jn^{-9}),\qquad
\epsilon_{\ast}=\epsilon_0-225/(64s_0^3)+O(n^{-10}).
$$

3. The estimates in true anomaly of Section 5 use only these bounds and the outer Kepler parameter. In particular the absolute period error is O(n⁻¹ log n + Jn⁻³ᐟ²) relative to the corrected Kepler prediction in time units, meaning an additive time error. The leading inner tidal matrix is still (3nnᵀ−Id)/s³ with n here the outer unit direction. The odd circular average used in Section 6 therefore still vanishes. The next acceleration remainder is at most O(s⁻⁴). The bound on inner eccentricity remains O(n⁻⁶ + Jn⁻⁵). Hence on the section,

$$
\phi_j=\pi/4+q\pi/2+2\pi j(M+1/64)+O(Jn^{-1}\log n+J^2 n^{-3/2}+n^{-10}).
$$

4. At the section sⱼ/s₀ = 1+O(Jn⁻⁴) and the circular mean changes by O(Jn⁻¹⁰) or less using the element and radius bounds. Thus the endpoint change of ε is O(Jn⁻⁹). Taylor expansion of inner angular momentum in energy and eccentricity about the initial circle gives the linear energy coefficient 10. The energy and angular momentum conservation laws cancel the reduced-mass ratio as in Section 7. Consequently

$$
h_j-H=10(W_j-W_0)+O(n^{-8}),\qquad
n^6(h_j-H)=-\frac{125}{108}(\cos2\phi_j-\cos2\phi_0)+O(n^{-2}). \qquad (1)
$$

Indeed 10 times the absolute oscillatory coefficient 675/64 divided by (9/2)³ equals 125/108. This is a conditional transfer of the earlier analytic estimates. Independent review should check the source argument as well as the changed constants.

## 4. A head read solely from the outer state

Take positive crossings of the physical outer vertical coordinate through zero with positive horizontal coordinate S. At a crossing compute

$$
p=\frac12-\frac{1}{9S},\quad
d=p+\frac{p^2}{2}+\frac{p^3}{2}+\frac{5p^4}{8},\qquad
Z=\frac{486}{125}\frac{1-d}{d^7}(\widetilde h-1). \qquad (2)
$$

Require positive d. Since S = sⱼ/H², we have

$$
p=n^{-1}-\tfrac12 n^{-2}+O(Jn^{-4}+n^{-11/2}).
$$

The polynomial d approximates one minus the square root of 1−2p, so nd tends uniformly to one. Substituting (1) in (2) gives

$$
Z_j=-\cos(2\phi_j)+o(1).
$$

Here the initial cosine tends to zero. In particular the first raw return has

$$
Z_1=(-1)^q\sin(\pi/16)+o(1).
$$

The initial value is exactly zero. In the outer monopole model angular momentum is constant and Z stays zero wherever defined. This ablation concerns the raw return, independently of which subsequent events a guard accepts.

The narrow signal in unscaled angular momentum is of order n⁻⁶, or n⁻⁷ after similarity. A fixed rational function amplifies the difference. No uniform physical noise tolerance is claimed.

## 5. Fixed decoder and guard

The following head and control cells use only Z. Endpoints are excluded. Rows designated as candidates can be skipped by the guard.

| Z interval | State | Head |
|---|---|---|
| (0.10, 0.29) | Return | 0 |
| (−0.10, 0.10) | Carry | 1 |
| (−0.29, −0.10) | Carry | 2 |
| (−0.47, −0.29) | Carry | 3 |
| (−0.63, −0.47) | Return | 2 |
| (−0.77, −0.63) | Return | 1 |
| below −0.77 | Return | 0 |

Use these inner-position tests for the tape in both scaled and unscaled units,

$$
L=\mathbf1\{X^2-Y^2+XY/5<0\},\qquad
H_b=\mathbf1\{3X+4Y<0\}.
$$

The tape is #LHᵦ with a blank to its right. The scanned symbol is selected by head position. The integer head and digits can use constant rational registers in each strict cell.

The section guard requires a listed row, nonzero tape test polynomials, d positive, and the angular window

$$
\frac{-5(X^4-6X^2Y^2+Y^4)-32XY(X^2-Y^2)}{(X^2+Y^2)^2}>7/2.
$$

For the Carry 3 and Return 2 rows also require Hᵦ = 0. These are fixed open rational semialgebraic conditions in physical variables. Use the launch as the first Carry observation. At positive crossings all these tests can be decided from converging enclosures once the values lie strictly inside or outside their required cells. Monotonicity of the outer angle isolates successive raw returns. The guard is not needed to select between the two first successors, since both are accepted on the very next raw crossing.

## 6. Checking all edges

Write the intended phase at raw index j as π/4 + aπ/2 + bπ/32 modulo a full turn, with a from zero to three and b from zero to fifteen. The starting a is q and b starts at zero. This notation is for verification only. The section never receives either index.

The window expression becomes 5 cos(bπ/8)+8 sin(bπ/8), exceeding 7/2 precisely for b from zero to five. On these six samples the limiting Z values are

$$
(-1)^a\sin(b\pi/16).
$$

For b from zero to five their absolute values are approximately 0, 0.19509, 0.38268, 0.55557, 0.70711 and 0.83147. The low bit equals the parity of a at zero and its complement at the other five samples. The high bit equals the upper bit of a through b = 1. At b from two to five that bit flips in odd quarters and remains unchanged in even ones. These finite sign checks follow directly from the two quadratic and linear tests. All thresholds are strict on the finite limiting grid. The uniform o(1) estimates therefore preserve the decisions for sufficiently large n. In particular a rejected point fails some inequality strictly.

| a | Admitted b | Control and head in order | Incoming and outgoing words in cell order |
|---|---|---|---|
| 0 | 0, 1 | Carry 1, Return 0 | 00 → 10 |
| 1 | 0, 1, 4, 5 | Carry 1, Carry 2, Return 1, Return 0 | 10 → 01 |
| 2 | 0, 1 | Carry 1, Return 0 | 01 → 11 |
| 3 | 0, 1, 2, 3, 4, 5 | Carry 1, Carry 2, Carry 3, Return 2, Return 1, Return 0 | 11 → 00 |

For odd quarters both low and high are zero after the low clear if the incoming high bit was zero. If the incoming high bit was one, it stays one on reaching head two and clears on reaching the blank. These intermediate words and the table verify each transition, including the step back to Carry 1 at the next quarter. One cycle takes 64 raw revolutions and fourteen accepted transitions. Any prescribed finite number of cycles fits by taking n sufficiently large.

The table also shows the gap. The two odd quarters have identical limiting outer signals at matching offsets. For equal binary masses, exchanging the labels of the two binary bodies leaves the entire outer trajectory exactly unchanged. This exchange relates q and q+2. Thus the outer state alone cannot sense the high bit in this family. The guard uses the high bit directly to distinguish the two routes at the second digit. A complete independently actuated carry has yet to be constructed.

## 7. Numerical scope

Run check_carry.py using Python, SciPy and g++ with C++17 support. The driver writes the DOP853 stage coefficients from SciPy, builds returns.cpp and tests the decoder against the independent logical transitions in reference.py. It integrates unscaled Newtonian motion with fixed steps 0.7 and 0.45. It locates the ascending ray by short fractional steps and reads Z from the outer state. It separately integrates the torque for a cancellation check. These diagnostics share a trajectory.

The asymptotic speed prescription at n = 5 gives 0.15997097459712 and fails the first move. As a separate finite experiment we adjusted a common rational speed using only the first return phase for input 00. Three rounded Newton corrections give 0.15997554458624, frozen across all four inputs. The calibration and the finite-size correction in d should be regarded as exploratory choices. In the bundled runs both step sizes gave all fourteen correct transitions for every input. The largest inter-resolution discrepancy in direct Z was below 0.000001. The direct and integrated readings differed by less than 0.00000005 within runs. The maximum phase error was under 0.0046 radians. These data certify neither an infinite orbit nor the large-n bound. The driver uses rational comparisons for launch rounding and floating point for the optional calibration and numerical propagation. An uncalibrated n = 10 test at the first return alone gave positive Z near 0.13667 on inputs 00 and 01 in cell order and negative Z near −0.13667 on 10 and 11. Both branches pass there. No full n = 10 cycle is claimed.

The driver, integrator, data tables and results are archived at [WGUC-Milestones-Data.zip](https://axionic.org/papers/data/WGUC-Milestones-Data.zip).

Developed with ChatGPT. The manuscript, the adapted analytic estimates and the bundled checks received AI proof review by Claude Fable, including reproduction of all checkers and an independent barycentric reintegration. This is not formal verification or external peer review.
