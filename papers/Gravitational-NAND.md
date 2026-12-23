# Gravitational NAND

*Three robust Boolean updates and a finite-volume obstruction in the planar Newtonian three-body problem*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.22 · Research draft

*Proposed computer-assisted proof, pending independent review. Companion to [Gravitational XOR](https://axionic.org/papers/Gravitational-XOR.html).*

## Abstract

Three equal point masses can realize three consecutive applications of a nonlinear Boolean rule using the same two physical measurements at every observation. We give four rational launch centres, additive in the two input bits. Our interval verifier checks the entire closed ball of radius 1/20,000 about each centre in the eight-dimensional barycentric subspace. It checks the order of all eligible closest approaches and the result of reflecting one radial momentum at the second event. That reflection preserves energy, angular momentum and total momentum, flips the first bit and leaves the second unchanged. The following observation obeys the same Boolean rule on both continuations. On the smaller balls of radius 1/50,000, the unmodified fourth update fails for every input. Separately, injectivity and conservation of section flux rule out indefinitely closed positive-measure regions for all four states of this rule in finite volume. The construction has finite depth. It supplies neither a reusable arbitrary circuit nor a universal machine.

## 1. The result

Let a bit be one for a strict positive test and zero for a strict negative test. Equality is invalid. The update is

$$
T(A,B)=(B,1-AB).
$$

The first component copies the previous second bit. The second computes NAND. The table gives the full claim. The fourth column after launch describes an actual failure, and the last two columns describe a separate continuation from observation two.

| Launch | First | Second | Third | Fourth, smaller balls | Reflected second | Next after reflection |
|---|---|---|---|---|---|---|
| 00 | 01 | 11 | 10 | 00 | 01 | 11 |
| 01 | 11 | 10 | 01 | 01 | 00 | 01 |
| 10 | 01 | 11 | 10 | 00 | 01 | 11 |
| 11 | 10 | 01 | 11 | 11 | 11 | 10 |

**Theorem 1 (computer-assisted).** Use the launch centres of §2 and the fixed observation rule of §3. In the stated dimensionless units, for every point of each closed barycentric Euclidean ball of radius 1/20,000, the initial energy is negative, the solution is regular through three successive eligible events and the launch and first three observations agree with the table. Apply the reflection of §4 instead at event two. The reflected state and its next eligible event agree with the last two columns. For each closed concentric ball of radius 1/50,000 the original flow is regular through event four and gives the displayed fourth observation. In each row that observation differs from the successor of the third.

The proof combines §§2–6 with the accompanying executable interval computation. Its trusted arithmetic and remaining review obligations are explicit in §7. Rational points are included because the enclosures cover every real point of the indicated balls. The radii describe a choice of coordinates and units. They do not give a dimensionless relative error guarantee under arbitrary rescaling.

## 2. Dynamics and rational encoder

Set all three masses and the gravitational constant to one. Use planar barycentric coordinates with the positions and velocities each summing to zero. With indices 0, 1 and 2,

$$
\dot q_i=v_i,\qquad
\dot v_i=\sum_{j\ne i}\frac{q_j-q_i}{|q_j-q_i|^3},\qquad
H=\frac12\sum_i |v_i|^2-\sum_{i\lt j}\frac1{|q_i-q_j|}.
$$

In each vector below, the first six entries are the two Cartesian components of each position in order. The last six are velocities in the same order. The three integer rows of `inputs.txt` are

```text
-1084583 -6945 531923 -350427 552660 357372 4658 -466652 -1085151 230691 1080493 235961
3119 14887 -4780 -6350 1661 -8537 11938 -13763 -4637 5272 -7301 8491
-8207 5153 6264 -2993 1943 -2160 12887 200 -1938 12791 -10949 -12991
```

Denote these rows by Z, U and V. On input bits a and b the centre is

$$
z_{ab}=10^{-6}\big[Z+(2a-1)U+(2b-1)V\big].
$$

Thus changing either input adds the same displacement for either value of the other input. The encoder uses no product of the two input bits. Both displacements affect several physical coordinates. We make no claim of spatially isolated input wires.

The perturbation norm is the ordinary Euclidean norm of the concatenated 12-vector restricted to the barycentric subspace. For each position or velocity component the orthogonal projection onto the zero-sum subspace is the three-by-three identity minus the all-ones matrix divided by three. Let P be the combined projection. The launch ball of radius r is exactly

$$
z_{ab}+rP\lbrace u\in\mathbb R^{12}:\lVert u\rVert_2\le1\rbrace.
$$

This identity supplies the initial enclosure without constructing an approximate basis of the subspace.

## 3. A single event rule and two readers

Index pair i by bodies i and i−1 modulo three. Its spectator is i+1 modulo three. Define

$$
r_i=q_i-q_{i-1},\quad w_i=v_i-v_{i-1},\quad
g_i=r_i\cdot w_i.
$$

Accept a zero of any one of the three functions only when

$$
\dot g_i=|w_i|^2+r_i\cdot(\dot v_i-\dot v_{i-1})>0,
\qquad |r_i|^2<36/25,
\qquad |r_i|^2<|r_j|^2\quad(j\ne i).
$$

This selects a local minimum of pair distance at which that pair is uniquely closest and sufficiently close. The strict guards are disjoint. Count every eligible positive crossing. At launch take the uniquely closest pair without requiring a zero. Throughout the launch balls that pair is 2, with positive radial dot product.

For the spectator's barycentric position q and velocity v read the signs of

$$
f_A=-q\cdot v,\qquad f_B=q\cdot q-1168598/1000000.
$$

The same test applies to every pair and at launch. There is no clock, event index, input lookup or time window in the physical decoder. In the certificate the successive pairs are 1, 0 and 2. The fourth pair is 1, and the first pair after reflection is 2. The verifier checks this sequence against all candidate crossings.

## 4. The intervention

At event two write the spectator state as (q,v) and let the other velocities be u and w. Define

$$
d=\frac{q\cdot v}{q\cdot q}q,\qquad
v'=v-2d,\quad u'=u+d,\quad w'=w+d.
$$

All positions remain fixed. The denominator is strictly positive on the certified states. The pair's relative velocity is unchanged, as are its distance, radial dot product, radial-dot derivative and guard. The reflection therefore leaves the system on the same oriented section. Its next observation is at strictly positive elapsed time.

The total velocity change is zero. The change in angular momentum is the cross product of −3q with d, hence zero. The change in twice the kinetic energy is

$$
2d\cdot(u+w-2v)+6|d|^2=-6d\cdot v+6|d|^2=0.
$$

The positions fix the potential energy. The spectator's radial velocity reverses while its distance stays fixed. Thus this intervention flips exactly A among the two decoded bits. It also changes continuous state variables. It need not preserve every hidden degree of freedom.

For the two rows with second state 11, the reflection gives 01 and the next state changes from 10 to 11. For second state 10 the reflection gives 00 and the next state remains 01. For second state 01 the reflection gives 11 and the next state changes from 11 to 10. This tests both dependence and insensitivity of NAND to its first input. It tests a specific physical operation on the prepared states. It does not establish a Boolean quotient for arbitrary states sharing those signs. The actual three-step computation receives no intervention.

## 5. Validated propagation

The verifier `verify.cpp` recomputes the enclosures from the three integer rows. The proof does not use the accuracy of the numerical optimizer, a stability theorem for the figure eight or a numerical estimate of the nearest failure boundary.

### 5.1 Local intervals and Taylor coefficients

Let X enclose the incoming states and let J be a time interval containing zero. The routine `tube` searches for an interval box Y satisfying

$$
X+J F(Y)\subset\mathrm{int}\thinspace Y
$$

for the Newtonian vector field F. Each force evaluation requires strictly positive lower bounds on squared separations. The first-exit argument gives existence and inclusion throughout J, in either time direction when needed. Indeed, before an exit the integral equation places the orbit strictly inside Y. Compactness away from collision gives continuation. The search may overestimate or fail. Only a final strict inclusion is accepted.

For a relative position series let R be its squared length and G its inverse cubed length. The coefficients are ordinary Taylor coefficients, divided by factorials. Since twice R times the derivative of G plus three times the derivative of R times G vanishes,

$$
G_0=R_0^{-3/2},\qquad
G_n=-\frac{\sum_{j=1}^n(2n+j)R_jG_{n-j}}{2nR_0}.
$$

Convolution with the relative position gives acceleration, and integration divides each coefficient by its new index. In `expand`, indices 0 through 11 at the starting set are evaluated with first-order dependence on the incoming deviations. Coefficient 12 is evaluated by interval arithmetic on the entire box Y. Taylor's theorem applied componentwise bounds the remainder by this coefficient interval times the twelfth power of elapsed time. The same calculation is valid at a time depending on the incoming state provided it lies in J.

### 5.2 Retaining dependence on the launch

The global enclosure is a centre plus the image of a Euclidean unit ball under the first twelve generator columns, plus independent symmetric interval multiples of subsequent columns. For a linear functional its deviation radius is the Euclidean norm of the first twelve column evaluations plus the sum of the remaining absolute evaluations. This is the support bound in `Set::bound`. The independent columns absorb rounding, nonlinear terms and truncation errors at each update.

Locally each scalar is enclosed by a constant interval c, a row of interval coefficients d acting on the present deviation ξ, and an interval error e. Component bounds on ξ come from the global generators. Put Δ equal to an enclosure of the linear part plus e. Addition is componentwise. For a product the constant and linear terms are the usual first-order product, and the error enclosure is

$$
c_x e_y+c_y e_x+\Delta_x\Delta_y.
$$

For a smooth scalar function the error is enclosed by

$$
f'(c)e+\tfrac12 f''(c+\Delta)\Delta^2.
$$

Here Δ contains zero in uses of this expression, or the enclosing box must also contain the centre. The only nonlinear unary functions used in this calculation are reciprocal and inverse three-halves power on positive arguments. The second derivative bounds divided by two are respectively the inverse cube and 15/8 times the inverse seven-halves power. Interval multiplication may overestimate a square, which is safe.

On reset, multiply every generator by the interval linear part. Use the midpoints of these interval columns as new generators. Every scalar generator coefficient is bounded by one, including those belonging to the Euclidean ball. Consequently the sum of interval deviations from the chosen midpoints, plus the residual uncertainty in constant and error, is covered by one new independent axis generator per component. This proves enclosure by induction. It does not reset a physical state.

### 5.3 Enclosing the first eligible event

Every nominal leg time in the table below is relative to the previous event or to launch. The code rounds these hints to multiples of 1/65536. It advances with steps of at most 1/128, shortening the final step exactly on the dyadic grid.

| Input | First | Second | Third | Third after reflection | Fourth |
|---|---:|---:|---:|---:|---:|
| 00 | 1.086964 | 1.145863 | 1.053516 | 1.193748 | 1.007157 |
| 01 | 1.083682 | 1.051452 | 1.037006 | 1.079452 | 1.075348 |
| 10 | 1.029719 | 1.186652 | 1.078789 | 1.111388 | 0.964655 |
| 11 | 1.027272 | 1.047743 | 1.070083 | 1.009508 | 1.092141 |

At nominal time T, use a symmetric tube of half-width 1/256. Throughout it the target pair satisfies its guard and its radial dot product has derivative in a strictly positive interval D. The verifier checks

$$
-g_i(T)/D\subset(-1/256,1/256).
$$

The derivative lower bound and the intermediate value theorem give a unique root in the tube for every state. To retain event-time dependence, choose an affine predictor for the elapsed correction by dividing the negative radial dot product by a fixed representative of D and dropping the residual error term. Check its range is inside the tube. Evaluate the Taylor enclosure there. The negative predicted residual divided by D encloses the correction from predicted to actual root by the mean value theorem. Add it as an interval error to the affine time, then evaluate the flow at this enclosed time. The true time is known to lie in the tube even if some artificial combinations of error terms extend beyond it.

The routine `segment` tests every pair on every integration tube, including the final symmetric tube. If zero cannot be excluded, it requires either a failed guard, a negative derivative, or a strictly positive derivative in a designated initial or terminal collar for the corresponding pair. In the initial collar all possible zeros of the preceding pair must be increasing. Its radial dot product starts positive at launch or exactly zero on a preceding section, so no new zero is possible there. In the terminal collar all possible zeros of the target pair must be increasing, hence the bracketed root is the only one there. Each collar is the contiguous union of steps meeting the corresponding 0.1-time endpoint test in the code. The two collars are disjoint on every listed leg. Elsewhere even one unresolved eligible crossing causes failure. This proves the order claim without choosing a subsequence.

## 6. Reproduction and scope

The verifier, integer data and reference outputs are archived at [Gravitational-NAND-Data.zip](https://axionic.org/papers/data/Gravitational-NAND-Data.zip). Run `sh reproduce.sh` in the directory containing the source and integer data. The two mandatory runs check the complete table on the appropriate balls. Case numbers 0 through 3 denote 00, 01, 10 and 11. The program exits unsuccessfully on an unresolved condition. The following figures are conservative summaries of the successful primary run, rounded down. Each entry is a common lower bound for the absolute values of both tested reader expressions over all readings in that case, including the intervention.

| Input | Radius 1/20,000 through third event | Radius 1/50,000 including fourth event |
|---|---:|---:|
| 00 | 0.00247 | 0.00252 |
| 01 | 0.00135 | 0.00138 |
| 10 | 0.00527 | 0.00530 |
| 11 | 0.00625 | 0.00638 |

The enclosures establish a finite tolerance at launch. They do not bound noise applied during the flight. The larger radius 0.001 was suggested by sampling and first-order sensitivity estimates. Our present interval computation did not certify that radius. Failure of an enclosure to close gives no counterexample. The fourth observation on the smaller balls is a genuine counterexample to continued iteration by this particular encoder and reader.

## 7. Arithmetic and audit status

The primary computation uses C++17 and IEEE binary64 arithmetic with gradual underflow, round-to-nearest, correctly rounded basic operations and square root. It disables fast math and fused contraction. Every elementary interval endpoint is expanded outward by one representable value. The primary implementation steps the binary64 representation using its integer bits on the specified host. The alternate build uses the standard nextafter function and halves the maximum step. Both builds share the mathematical algorithm. Agreement tests implementation and step sensitivity, and cannot replace an independent audit. The code uses hardware arithmetic and a compiler as trusted components. This is a proposed computer-assisted proof, pending review of both the mathematics and the implementation.

## 8. Why the same rule cannot close indefinitely in finite section volume

**Theorem 2.** Let P be an injective first-return map preserving section flux on its domain. Suppose an initial measurable section set U of finite measure decodes to 00, and every point realizes the next n updates under T. Suppose all these iterates, including U, lie in a measurable region of finite flux V. Then

$$
(n+1)\mu(U)\le V.
$$

**Proof.** The logical trajectory from 00 enters the cycle 01, 11, 10 and never visits 00 again. If two images at distinct indices overlap, cancel the earlier number of iterates by injectivity. This puts a point of U in a positive iterate of U, contradicting the disjoint decoder labels. Each image has measure equal to that of U. Summing proves the inequality.

For the Newtonian flow the divergence in canonical barycentric coordinates is zero. Contract the invariant volume form with the vector field and restrict it to the transverse sections. Pulling this flux back by a return preserves it because differentiating the variable return time adds a vector parallel to the flow, annihilated by the contraction. Use local transverse flight charts on the return domain and countably partition their measurable branches. Two different immediately preceding eligible events cannot have the same successor by uniqueness of the backward orbit and the first-return rule. This gives the hypotheses for the usual measurable first-return domains.

In particular, four disjoint positive-flux regions closed indefinitely under the rule cannot fit in a finite-flux section region. More generally a deterministic finite-state map with a positive-flux invariant implementation of every label in finite flux must be a permutation. Any transient label gives the same argument.

The obstruction concerns initial sets **on the section**. Launch in Theorem 1 is a separate observation. An off-section 00 that enters an already established cycle is outside the direct scope of this counting argument. Nor does the theorem exclude null sets or individual rational launches. It neither predicts failure specifically at step four nor invokes a thermodynamic heat cost.

## 9. Context and limitations

Fredkin and Toffoli [1] developed conservative logic through reversible mechanics. Svozil [7] sketched schematically how attractive 1/r interactions might replace the collisions and mirrors of their billiard-ball model. Chenciner and Montgomery [2] established the equal-mass figure-eight choreography. Our numerical search started from the data attributed to Simó by Montgomery [3], then varied the launch offsets using event derivatives and signed margins. The theorem checks the final rational numbers directly and does not require the centres to lie on the exact choreography. Kapela and Zgliczyński [4] used rigorous computation to study choreographies. Kapela, Wilczak and Zgliczyński [5] discuss validated Poincaré maps and the importance of sections and coordinates.

Doron-Arad and Mossel [6] use gravitational deflection to implement logic in a complexity reduction for three-body prediction. Their discussion of the mass ratio explains its dependence on input size. Here the masses are equal and fixed. We test a particular finite register recurrence, with all four input neighborhoods, strict observations and a prescribed intervention. No hardness conclusion follows. The literature search identified no earlier instance of this specific combination. Priority is unestablished.

A Boolean truth table by itself cannot establish that a decoded variable is the sole causal state. The reflection test demonstrates one controlled dependence and one controlled insensitivity. It leaves many other variations untested. The readout uses quadratic measurements, and no theorem here separates the computational contribution of the measurement from that of the flow. NAND is functionally complete with appropriate composition and wiring. This two-bit recurrence supplies neither. No all-future collision guarantee, weak universality or gravitational universality is claimed.

## Acknowledgments

Gemini Neon identified the finite-flux obstruction for the irreversible merge and checked the conservation identities in the intervention. The finite-depth bound in §8 is a quantitative extension. The encoder search, derivation, verifier and draft were developed with OpenAI ChatGPT. Anthropic's Claude read the proof and verifier source, reproduced the reference outputs of both builds, and checked the launch centres and sampled boundary points of the certified balls with a separate floating-point integration. This was AI review, neither independent refereeing nor formal verification. The interval implementation has not been independently refereed.

## References

1. Edward Fredkin and Tommaso Toffoli, [Conservative Logic](https://doi.org/10.1007/BF01857727), International Journal of Theoretical Physics 21 (1982), 219–253.
2. Alain Chenciner and Richard Montgomery, [A remarkable periodic solution of the three-body problem in the case of equal masses](https://annals.math.princeton.edu/articles/12364), Annals of Mathematics 152 (2000), 881–901.
3. Richard Montgomery, [N-body web page](https://people.ucsc.edu/~rmont/Nbdy.html), section on the figure eight solution, with initial conditions attributed to Carles Simó.
4. Tomasz Kapela and Piotr Zgliczyński, [An existence of simple choreographies for N-body problem — a computer assisted proof](https://arxiv.org/abs/math/0304404), 2003.
5. Tomasz Kapela, Daniel Wilczak and Piotr Zgliczyński, [Recent advances in rigorous computation of Poincaré maps](https://arxiv.org/abs/2104.08046), 2021.
6. Ilan Doron-Arad and Elchanan Mossel, [The Three-Body Problem is Computationally Hard](https://arxiv.org/abs/2612.22767), preprint, 2026.
7. Karl Svozil, [Omega and the time evolution of the N-body problem](https://arxiv.org/abs/physics/0703031), 2007.
