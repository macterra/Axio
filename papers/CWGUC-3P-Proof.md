# Computable launches and phase selection in the planar three-body problem

*Two certified Kepler flights and Bolotin's encounter theorem give the computable-launch variant for masses 1, μ/2, μ/2.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Proposed proof, revision 2, with an interval certificate

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) and the [gravitational computation series](https://axionic.org/papers/index.html).*

**Theorem.** For every permitted reference machine, the computable-real variant below holds for masses 1, μ/2, μ/2 for every sufficiently small positive rational μ. The threshold is existential. The proof constructs the name of a launch, with no efficiency bound on the time between physical events. This is a research draft awaiting independent review.

Use WGUC-3P v1.1 with exactly one replacement. For the positions and velocities replace rational data by one uniform algorithm that on input (1ᴮ,w,1ᵖ) gives dyadic approximations with absolute error at most 2⁻ᵖ in time polynomial in B+|w|+p. This is a name for one exact launch per pair (B,w). The physical system receives no further digits. Masses remain fixed positive rationals, the gravitational constant one, all tests and readers rational. Nothing here changes the budget, observation, collision or infinite-time obligations.

Take **any** V permitted by Section 2 of the specification. Use its exact augmented machine U, including the one-time Check state. No change to tape growth is needed. Part I reduces the conjecture to one local dynamical property. Part II proves that property by combining two explicitly certified Kepler flights with Bolotin's local encounter theorem [1]. The previous parabolic scattering argument is superseded. This proof uses none of its asymptotics.

# Part I. From a rotating hyperbolic orbit to the full interface

## 1. Sufficient hypothesis H

Fix a rational mass triple and a negative polynomial-time computable regular energy. Centre the positions and momenta. Reduce by rotations at total angular momentum h > 0. Suppose a collision-free hyperbolic reduced periodic orbit varies analytically with h. At one parameter assume a transverse homoclinic and a nonzero derivative of reconstructed rotation along the periodic family. Hyperbolicity and transversality refer to a section at fixed energy and momentum. Rotation is the physical angle accumulated over a reduced period, using a local lift. Require the periodic orbit and homoclinic with its limiting orbit to lie in a compact regular part of the collision-free reduced space.

**Conditional theorem.** H implies CWGUC-3P.

A multiple traversal suffices. By continuation of hyperbolicity and of the transverse intersection, restrict to a smaller parameter interval and choose h where the reconstructed angle in turns is a quadratic irrational α. The angle range contains an open interval and rational translates of nonzero rational multiples of √2 are dense. All choices are fixed independently of the input.

## 2. Sparse excursions

Take a small local section at the reduced periodic orbit, with fixed point o and map P for the selected traversal. Use a finite transition along the homoclinic from the local unstable disk back to the local stable disk. Both endpoints can be as close to o as desired. Allow local turns at either end. Mark an interior nonperiodic point on the excursion. A sufficiently small reduced box there meets the homoclinic only in one short arc. Indeed the tails approach the periodic orbit and the remaining compact arc is injective. Separate the point from the complement of a short subarc. This separation has slack on nearby finite transitions.

Use two blocks. Block 0 consists of r local turns. Block 1 consists of a long local prefix, one finite transition and a long local suffix. Fix all these lengths once. Each 1 visits the marker exactly once, each 0 misses it. No synchronized physical durations are required.

Here are details of the estimates. In stable and unstable coordinates (s,u), initially straightening the two smooth local disks, write the mixed maps

$$
(s_{i+1},u_i)=K_{b_i}(s_i,u_{i+1}).
$$

Both can be made strict contractions in the maximum product norm mapping a closed box strictly into itself. For a single local turn the derivative at o is block diagonal with the stable matrix and inverse unstable matrix. Choose adapted norms and shrink the box to get constant q < 1. For m turns prescribe s at the start and u at the end. Simultaneous update of all unknowns contracts with q. The two mixed outputs tend to zero in C¹ with m. Indeed |sᵢ₊₁| ≤ q|sᵢ| since that output is zero at sᵢ = 0 for all uᵢ₊₁. Its derivative in uᵢ₊₁ is O(|sᵢ|) by smoothness. Differentiating the contraction equations gives uniformly bounded interior derivatives. Summation now gives O(m qᵐ⁻¹) for the endpoint derivative. Reverse for u.

Across the finite transition the outgoing unstable coordinate has nonsingular derivative in the incoming unstable variable by transversality. Thus it has a smooth mixed map with bounded derivative near the selected endpoints. The stable input and unstable output there are the small C¹ outputs of the local runs on either side. Substitution in the transition mixed map contracts on neighborhoods of the remaining two central variables, solving them with bounded derivatives. The outer mixed outputs tend to zero in C¹. These strict estimates survive use of analytic coordinates tangent to the same axes. Indeed the endpoint coordinate changes are C¹ close to identity on a small box. Solve the new mixed input equations by near-identity inversion, first taking a smaller box with room at the boundary. Rational approximations of the axes suffice.

For any two-sided word b, updating all mixed outputs contracts on bounded sequences. The fixed point joins true finite arcs into an orbit. Block states differing only outside m symbols on each side differ by at most Cρᵐ for fixed 0 < ρ < 1, by m iterations with identical initial guesses and finite propagation. All arcs stay in one compact collision-free set before final similarity. Durations have positive lower and finite upper bounds, ensuring completeness and divergent future event times.

## 3. Rational physical marker

Normalize positions by dividing by the square of actual angular momentum L > 0 and multiply velocities by L. This is invariant under Newtonian similarity. Scalar products and signed planar determinants of this list separate rotation classes. They recover local quotient coordinates smoothly by aligning a nonzero vector with the horizontal axis. Thus a rational linear combination has nonzero derivative along the reduced marker arc. Choose its sign, a nearby rational level and a rational box in the invariants isolating that crossing. Keep the closed box away from all other portions of the homoclinic outside the small arc and away from the periodic orbit. Choose local run lengths sufficiently long for strict separation and positive derivative on the crossing tube. Clearing powers of L gives a polynomial section with open rational semialgebraic guard. The marker does not depend on the absolute rotation.

Given a computable valid state, interval integration on finite horizons can bracket the next event. Refine until the complement of a monotone crossing bracket has strict exclusions, using closed-box separation, and the crossing is strictly interior to the guard. Exclude an initial crossing by its positive derivative. Dovetail horizons and refinements. There is a finite certificate ending shortly after the next crossing. The word is not needed for this procedure.

Take absolute orientation to be the angle in turns of one labelled pair difference. It is nonzero as a vector everywhere. Use the real integral of angular velocity over a block to define A(b), and up to its marker to define D(b) when b₀ = 1. Both have the exponential agreement estimate by smooth dependence on the selected finite arcs. The real all-zero increment β equals rα modulo one and is irrational.

## 4. Selecting an infinite sequence of orientations

For the word e with a single 1 at zero put

$$
d=\sum_{j\in\mathbb Z}(A(\sigma^j e)-\beta).
$$

Here σ shifts left. The sum converges exponentially. For markers m blocks apart the angle difference modulo one equals mβ+d with error at most

$$
C_1(\lambda^{m_-}+\lambda^m+\lambda^{m_+}),\qquad 0<\lambda<1,
$$

where the other exponents are the preceding and following gaps. An absent neighbor contributes zero. Split the sum of block increments halfway. Compare each half with the corresponding isolated marker. At offset j in the left half the nearest omitted markers are at distances at least m₋+j and m−j. The sum of both geometric errors is exponentially small in the claimed gaps. Apply the reversed estimate to the right half. Missing tails of d are exponentially small, and D at the two endpoints cancels up to the same bound.

Mark block zero, with no markers before it. For target tolerance ε, choose gaps mⱼ ≥ G+j where G = O(1+log(1/ε)) is large enough that the sum of all these errors is below ε/4. For successive desired angles θⱼ choose the gaps so that

$$
\Vert m_j\beta+d-(\theta_{j+1}-\theta_j)\Vert_{\mathbb R/\mathbb Z}
<\epsilon 2^{-j-4}.
$$

Irrationality guarantees such integers. Rotate the launch to θ₀ exactly. The summed errors give tolerance ε at every event forever.

A gap can be huge. To obtain the first n blocks only determine which markers fall within that prefix. Test candidate gaps in increasing order starting at G+j. Compute the modular distance by a deterministic dyadic approximation within one eighth of the displayed tolerance. Accept if the approximation is less than half the tolerance. This terminates in the untruncated procedure without an equality oracle. Stop when a candidate passes the remaining index budget. Use the same approximation algorithm and precision for each candidate regardless of the prefix requested. This makes the prefixes consistent. No physical time bound is needed.

## 5. The complete tape

Use a fixed base b with one nonzero digit per combination of tape symbol, origin flag and left/scanned/right designation. Pack the allocated interval in increasing cell order including visited blanks. The flags are attributes of represented cells. They consume no extra cells. The scanned and origin marks can coincide. Their signed index difference supplies head position. Equivalently the digits directly unpack into the two oriented tape halves and the scanned cell. Unpacking needs no transition, itinerary lookup or search over candidate configurations. This uses the Section 4 permission to unpack words, assemble the configuration and recover position from a marked origin. Finite control and scanned symbol are read separately by strict semialgebraic tests.

For each pair (control, scanned symbol) choose a rational slope tᵢ in a small sector about the positive horizontal axis. Give them disjoint rational open intervals about these centres. Write X,Y for the components of the designated relative position. Require X > 0. On cell i read one rational register

$$
F_i=L(Y/X-t_i).
$$

Set L = K bᴮ by multiplying the positions by (L/h)² and velocities by h/L. Masses and normalized invariants are unchanged. For packed integer m < bᴮ target slope tᵢ + m/L. Choose fixed integer K sufficiently large to leave a positive margin inside each cell. Angles in turns to slopes have bounded derivative there. Take ε = 1/(K' L) for a sufficiently large fixed integer K'. Thus all reads have error below 1/4. L is a polynomial of the physical state, with rational mass coefficients. B is never supplied to the decoder.

Generate configurations of U up to halt or overflow and repeat the last required configuration thereafter if necessary. For storage inputs with at least one data bit, at the minimum budget stop extending the required list immediately before the move onto the boundary blank. With room for that blank continue every Carry and Return transition for infinitely many cycles. A prefix through step j takes time polynomial in B+|w|+j. No future test is needed. At launch start exactly at marker zero. The first subsequent event is marker one. This includes the one-time Dispatch and Check states on the compulsory run. A marker with no previous markers permits a nonrecurrent launch even for periodic future labels.

## 6. Uniform bit cost

The construction must use no arbitrary real advice.

* Take a transverse analytic section in a rotation slice at fixed energy and variable momentum. Locally algebraic coordinates exist using nonsingular constraint minors and rational affine tests in a rotation slice. The periodic point equations with the angle equation for the chosen quadratic turn have invertible derivative. Hyperbolicity gives invertibility in the point variables and the derivative along the branch gives the nonzero Schur complement. Fixed rational isolating boxes and approximate inverse matrices can be included in one program. One local sine or cosine component suffices for the angle equation.
* Fixed finite flight maps and derivatives on those neighborhoods cost polynomial time in requested precision. The Newtonian field on each compact arc has analytic complex neighborhoods away from collisions. Taylor coefficients through order O(p) follow by truncated arithmetic, adjoining inverse distances via their differential equations. Fixed subdivisions give geometric truncation bounds. The same procedure works for variational equations and accumulated angle. Cauchy bounds give at most exponential coefficient sizes. Polynomial guard bits suffice by propagating errors through polynomially many arithmetic operations with at most polynomial bit lengths of magnitudes and inverse divisors. Finite transverse times and implicit roots use local contracting iterations with fixed rational approximate inverses. Nested depths of these constructions are fixed.
* Compute the mixed maps by implicit solution of the actual flight equations. The mixed boundary derivatives are invertible by Section 2. A finite cover by rational implicit-function boxes with overlapping interiors suffices. The starting homoclinic coordinates only serve to prove existence of such finite boxes. They are not input or advice. Rationally approximated adapted norms and axes suffice by the strict inequalities. Select a patch by a fixed sufficiently accurate approximation using a Lebesgue number of the finite cover. Overlap solutions agree by uniqueness on the chosen branch.
* For precision p, O(p+1) symbols on each side and O(p+1) contraction iterations with O(p+log(p+2)) working bits plus fixed guards suffice. Thus d is polynomial-time computable by geometric truncation. For n prefix symbols the gap algorithm uses polynomially many calls at precision O(B+n+log(n+2)), since j ≤ n. Angles use arctangents on fixed small sectors. To output p absolute bits of the scaled launch, compute the unscaled marker data to p+O(B+1) bits because the similarity is at most singly exponential. The rotation to the first target slope is algebraic given the marker vector. All prefix choices determine one exact state and require no intervention in its motion.

This proves the conditional theorem. The program producing the name has fixed code plus the pair (B,w) as literal data, of length O(B+|w|+1), and can be emitted in that time. The computation used to give more accurate names is essential. No finite rational truncation has been shown to carry the same infinite word. The permission to compute additional bits of the initial data is distinct from allowing a decoder to simulate U.


# Part II. Establishing H by encounters of two equal light bodies

## 7. Physical normalization and local input

Use masses 1, μ/2, μ/2 and heliocentric positions X+Y and X−Y. At zero centre of mass the heavy body is at −μX/(1+μ). Substitution and division of the Lagrangian by μ give

$$
K_\mu=\frac{|\dot X|^2}{2(1+\mu)}+\frac{|\dot Y|^2}{2},\qquad
W_\mu=-\frac1{2|X+Y|}-\frac1{2|X-Y|}-\frac{\mu}{8|Y|}.
$$

Physical energy and angular momentum are μ times their normalized values. Time is unchanged. Use E and h for normalized energy and momentum in Part II. At μ=0 we have independent unit-parameter Kepler motions. At a limiting collision Y=0 allow the velocity of Y to change direction keeping its speed, with X and its velocity continuous. These idealized joins will be replaced by ordinary Newtonian arcs.

Use Bolotin [1], Theorem 3.1, equation (3.12) and Remark 3.1, **locally before rotation reduction**. Hypotheses (1.11)–(1.12) hold away from X±Y=0. The metric comes from the displayed kinetic energy, the distance to the collision plane is locally |Y|, its codimension is two and the singular coefficient is 1/8. Work on compact patches in the allowed region with positive normal speed. On |Y|=ρ use incoming and outgoing endpoints whose X displacement is bounded by Cρ and whose Y sum and difference both have norm at least δρ. Choose C and δ before taking ρ small. The theorem supplies a local trajectory whose endpoint action tends in C², with error O(μ|log μ|) for fixed ρ, to the action of the broken reflection. Its minimum distance to the collision plane lies between positive multiples of μ. The difference condition is essential for the attractive case.

Endpoint differentiation gives the two tangential momenta with opposite endpoint signs. Energy and the specified crossing signs recover normal momenta smoothly by transversality. Thus the pairs of incoming and outgoing states parametrized by endpoint positions converge in C¹. Their expression as a forward map can have unbounded derivatives.

## 8. Two Kepler flights

First take common endpoint radius one. Each flight starts at longitude zero in its own frame and ends at twice the arctangent of t modulo one turn. For signed transverse speed v put

$$
u=-(v-1/v)t,\qquad F=2-u^2-v^2 .
$$

Here u is initial radial speed. The inverse radius is

$$
r(\theta)^{-1}=\frac{1+(v^2-1)\cos\theta-uv\sin\theta}{v^2}.
$$

The second endpoint has radial speed −u and transverse speed v. On our boxes 0<F<1 and u is nonzero. The launch eccentric anomaly has eccentricity times cosine and sine equal to 1−F and b=u√F respectively. At arrival the sine changes sign. Thus the positive time with j extra revolutions is

$$
T(v,t,j)=\frac{2}{F^{3/2}}
\left[\pi(j+\mathbf1_{u>0})-\arctan\frac{b}{1-F}+b\right].
$$

Anomaly increases in the direction of motion, including on a retrograde orbit. Use speeds h+d and h−d for the two particles. Write their radial speeds as u₁,u₂ and set

$$
p=(u_1+u_2)/2,\qquad E=(u_1^2+u_2^2+2h^2+2d^2)/4-1.
$$

Use A with parameters (d,t) and extra revolutions (2,0), and B with parameters (e,s) and extra revolutions (1,2). Solve the two equal-time equations together with

$$
p_A+p_B=0,\qquad E_A-E_B=0.
$$

These match the plane-tangential velocities at both joins since p changes sign along each flight. Energy then matches the normal speeds. At h=1/4 the accompanying interval calculation certifies a solution near

$$
(d,t,e,s)=(0.90445901150833,-1.31519926470708,
0.94985460226612,1.39484725602612).
$$

The conics in each flight are distinct since their squared angular momenta differ. Their inverse radius difference is a nonzero constant plus a first harmonic, hence has at most two zeros per turn, already accounted for by the endpoints. At the first endpoint an intermediate simultaneous visit requires equal positive integer multiples of the periods, with indices at most the extra revolution counts. The same holds counting backwards from the second endpoint. The checker excludes these equalities. Nonzero angular momenta exclude central collisions.

Let a,b be the initial half-differences of radial speeds on A,B. The incoming normal velocity after A is (−a,d) in the final polar frame, and the outgoing one on B is (b,e). At the other join interchange the roles. The checker excludes zero for ae+bd and ae−bd. Thus the directions are neither equal nor opposite, even if the particle labels are interchanged on one flight. At the faces Y/ρ approaches the negative incoming and positive outgoing directions respectively. Both endpoint inequalities of Section 7 therefore hold with slack. The X displacement is O(ρ) by nonzero normal speed. All strict checks persist on nearby branches.

## 9. Rotation and the reduced collision map

The four equations have invertible derivative in (d,t,e,s), giving a local analytic family in h. Scale each member to normalized energy −1/2 by Newtonian similarity with length multiplier −2E. The new angular momentum and rotation in radians are

$$
J=h\sqrt{-2E},\qquad \Theta=2(\arctan t+\arctan s)\pmod{2\pi}.
$$

The derivatives with respect to h at 1/4 are approximately −0.709500 and −1.360346 respectively, both certified strictly negative. Thus rotation varies with J at fixed energy. Orientation at the collision is the direction of X.

For the transfer derivative **hold E and h fixed** at the common unscaled values. At a collision use radius r and mean radial speed P. Write D for half the difference of transverse speeds. The outgoing speeds are

$$
U_\pm=P\pm a,\quad V_\pm=h/r\pm D,\qquad
a=\pm\sqrt{2(E+1/r)-P^2-(h/r)^2-D^2}
$$

with square-root sign fixed by the reference flight. Let x be the tangent of half the new longitude difference. Compute terminal radii R, radial speeds W and times T for each particle using

$$
\begin{aligned}
l&=rV,\quad A_0=l^2/r-1,\quad B_0=-Ul,\quad F=2/r-U^2-V^2,\\
c&=(1-x^2)/(1+x^2),\quad s_0=2x/(1+x^2),\\
R&=l^2/(1+A_0 c+B_0s_0),\qquad W=(A_0s_0-B_0c)/l,\\
S_0&=rU\sqrt F,\qquad S_1=RW\sqrt F,\\
T&=F^{-3/2}\left[
\arctan\frac{S_1}{1-RF}-\arctan\frac{S_0}{1-rF}
-S_1+S_0+2\pi(j+\mathbf1_{S_0>0})\right].
\end{aligned}
$$

Both cosine denominators are positive here. Set f=(difference of radii, difference of times) and g=(mean terminal radius, mean terminal radial speed). The Jacobian of f in (D,x) is invertible on each certified box. Hence the next collision determines the outgoing normal direction and terminal longitude smoothly given (r,P). The transfer derivative is

$$
M=g_{(r,P)}-g_{(D,x)} f_{(D,x)}^{-1} f_{(r,P)} .
$$

Exchanging the labels leaves the reduced transfer identical. The certificate gives

$$
2.0001<\mathrm{tr}(M_B M_A),\qquad
|\det(M_B M_A)-1|<10^{-8}.
$$

Write Q for the two-step matrix. Its characteristic polynomial satisfies

$$
\chi(0)=\det Q>0,\qquad
\chi(1)=1-\mathrm{tr} Q+\det Q<10^{-8}-10^{-4}<0.
$$

The polynomial is also positive for sufficiently large arguments. Both the determinant bound and the trace bound enter this test. One eigenvalue lies in (0,1) and the other exceeds one. Scaling to fixed energy conjugates the two-step map. This calculation concerns two dimensions. Section 10 handles the full four-dimensional reduced return section.

### Certificate details

Run check_cwguc.py with Python 3.10 or later. It uses the standard library. Endpoints are integers in units of 10⁻⁶⁰. Products and reciprocals round outwards. Square roots use integer square roots. Four half-angle reductions bring arctangent arguments below 1/8 in magnitude. The alternating series through degree 67 has tail at most 8⁻⁶⁹, covered by one unit before rescaling. Dual arithmetic encloses derivatives. Printed decimals are for orientation only. A final integer test encloses the trace within 10⁻¹² of 2.000131086112. As a separate numerical check, direct Cartesian integration of the two Kepler flights and their first variations gave 2.000131086117. The proof uses only the interval result.

The first three Newton steps merely choose a centre c. For the resulting radius 10⁻³⁰ box the script verifies a sup norm bound below 1/2 for I−C Df on the whole box and below half the radius for C f(c), now with f the four orbit equations and C a point preconditioner. This proves a root by contraction and implies invertibility of C and Df. The remaining interval eliminations use pivots separated from zero. They enclose the implicit h derivative, the two independent transfer derivatives and their product. The checker certifies the limiting flights and inequalities explicitly tested. The positive-mass passage is analytic.

## 10. Lifting the hyperbolicity calculation to positive masses

Work at normalized energy −1/2 and J in a small compact interval about the scaled reference value. Use the scaled orbits in Sections 8–9. The two flight types alternate. On each flight independently allow either the given labelling or its interchange. In the limit, every such sequence satisfies the collision matching rules, and Section 8 verifies all joins. Take ρ fixed and sufficiently small throughout. On the compact interiors away from the ends of the limiting flights, |Y| has a positive lower bound. Near each end the nonzero normal velocity gives strict monotonicity of |Y|. Thus the intervening outer flight between the two specified faces is regular with transverse ends. It continues analytically for small μ by ordinary flow on a compact regular set. This applies without needing any continuation through Y=0.

### Coordinates for the local relation

At μ=0 the local relation in Section 7 is parametrized by X at collision, its velocity V there, and the two normal directions, with positive common speed fixed by energy. These are six coordinates. To see the nonsingularity relative to endpoint data, write w for that speed. The face positions satisfy

$$
X_\pm=X\pm\rho V/w+O(\rho^2),\qquad
Y_\pm/\rho=\pm n_\pm+O(\rho).
$$

The expansions hold in C¹ by regular Kepler flow and implicit transverse hitting after rescaling time by ρ. Taking the mean of the X endpoints and their difference divided by 2ρ, the limiting position map recovers X and V/w. At fixed X the map from V to V/w is nonsingular since w² is a positive constant minus |V|². The remaining two angles recover the normal directions. This proves the asserted chart for small fixed ρ. In this chart the limit action selects precisely the chosen reflection by the local reflection construction of [1], Proposition 3.1.

Use these same endpoint parameters for μ>0 through the endpoint action. They describe a C¹-small deformation of the incoming and outgoing state pair. The construction can be chosen equivariantly by rotating the local chart. For positive μ the exact relation is locally a graph of flow in the incoming state. In fact its endpoint parametrization has full rank into the state pair because projection to the two face positions is the identity. Its incoming-state derivative alone has full rank since the outgoing state is locally a smooth function of the incoming state by transverse finite flight. The local branch is followed here even if the orbit visits the same section again much later.

Write V in the polar frame of X. At μ=0 the conserved normalized angular momentum is |X| times the transverse component of V. Hence imposing J uniquely eliminates this component also for small positive μ, by C¹ convergence. Quotient the common rotation by putting X of the reference chart on the horizontal axis. This leaves four parameters

$$
(z,\alpha,\beta),\qquad z=(|X|,V_{\rm radial}),
$$

with α the incoming and β the outgoing normal direction angle relative to that axis. At μ>0 they are chart labels. The actual incoming and outgoing reduced section states I and O depend in C¹ on these four parameters and are C¹ close to their limiting parametrizations. At zero, I depends only on (z,α) and O only on (z,β). At positive μ the incoming parametrization is locally invertible by the rank observation and reduction. The full rotation aligning any matched pair can be recovered smoothly, since X on the faces is nonzero.

### Identifying the sections at fixed momentum

Here are explicit identifications for the two uses of section coordinates. The first compares physical faces for different μ. The second, below, measures the miss of a continued Kepler flight.

Write the normalized momenta as

$$
P_X=\dot X/(1+\mu),\qquad P_Y=\dot Y.
$$

On either physical face the energy constraint leaves six coordinates before fixing J. Use the two components of X, the argument of Y, the two components of the first momentum and the signed tangential component of the second. The radial component of the second momentum is recovered with the prescribed sign from energy. Its magnitude stays away from zero near the selected face points for fixed ρ and small μ, by convergence of the endpoint states.

Rotate the actual face vector X to the positive horizontal axis. Put R=|X|, let φ be the angle from X to Y, let P be the radial component of the first momentum and let k be the component of the second momentum along Y rotated counterclockwise by a quarter turn and normalized. The normalized conserved momentum is

$$
J=X\times P_X+Y\times P_Y=R(P_X)_{\rm tan}+\rho k .
$$

Hence (R,φ,P,k) are common four-dimensional face coordinates for fixed J. The transverse component of the first momentum is (J−ρk)/R. The remaining radial momentum is given by

$$
(P_Y)_{\rm rad}=\pm\sqrt{2(E-W_\mu)-(1+\mu)|P_X|^2-k^2}.
$$

The sign is negative on entry and positive on exit. This identification depends smoothly on μ at fixed positive ρ. Its rotation gauge can differ from the encounter gauge, which used the collision X of the reference chart. The change of gauge uses the smooth difference of the two local arguments. In particular matching the reduced states leaves exactly one rotation to align the physical endpoints.

For fixed positive μ the unreduced incoming parametrization is an equivariant local diffeomorphism between six-dimensional spaces. It carries the pullback momentum level to the physical momentum level, and its derivative takes the rotation generator to the rotation generator. Restricting to the regular level and quotienting this one-dimensional direction gives the claimed four-dimensional local diffeomorphism. No inverse bound uniform as μ tends to zero is used here.

### Matching and its derivative

At node j use four variables as above. The equations are equality of the reduced incoming state at node j+1 and the image under the outer flight of the reduced outgoing state at j. There are four equations in local section coordinates per link. At μ=0 choose the following coordinates on the receiving face. Continue by the independent Kepler equations to the nearby instant at which Y dotted with its velocity vanishes. This instant is transverse since at Y=0 the time derivative is the squared normal speed. Record the signed miss distance along the oriented perpendicular to the normal velocity, and the three data z,α at that instant. These are local coordinates. Indeed given these data one reconstructs Y from the signed distance and the normal direction in the polar frame. Energy and angular momentum determine normal speed and transverse mean velocity by an invertible two-by-two system at zero miss, with diagonal factors w and |X|. Flow back to the face. Extend the coordinate choice smoothly to small μ by identifying the section charts, for example using the same face positions and tangential momenta, eliminating rotation and fixing momentum. This extension never requires physical flow through a singularity.

For the second chart at μ=0 write m for signed miss and let n be the unit vector in the direction of the normal velocity at closest approach. Write n⊥ for its counterclockwise quarter turn. In the polar frame of X set

$$
X=(r,0),\quad \dot X=(P,V_t),\quad Y=m n^\perp,\quad \dot Y=w n.
$$

With n determined by α, the remaining constraints become

$$
\tfrac12(P^2+V_t^2+w^2)+W_0(X,m n^\perp)=E,\qquad r V_t-mw=J.
$$

Their derivative in (w,Vₜ) has determinant rw+mVₜ, nonzero at zero miss. These equations and backward free flight give the inverse of the receiving chart. For positive μ apply this zero-parameter chart to the point with the same (R,φ,P,k) on the zero-parameter face. Both sides of each matching equation use this identical coordinate change.

The limiting incoming state has zero miss. The derivative of the incoming miss from the outer flight with respect to β is nonzero. Here is the link to the certificate. At fixed z, D is a valid local direction parameter since the radial half-difference is nonzero. The two arrival constraints in Section 9 set the Cartesian difference of particle positions to zero at a common time. More explicitly use two individual times and require each longitude to be the common longitude, along with equality of radii and equality of times. Eliminating the individual times by nonzero angular speeds gives f. Eliminating instead the common longitude and the redundant time gives equality of both positions at one time, using the nonsingular polar chart. Both eliminations have invertible pivots and the tangent half-angle chart is regular. Thus the derivative of the relative position in (β, time) is nonsingular. Eliminating time by the perpendicularity condition leaves a nonzero derivative of signed miss. Scaling and cutting the flight at the two faces preserve this conclusion by regular flow.

More explicitly, let τ be the common terminal time in the continued Kepler flight. At a zero of Y, differentiating the signed miss along the selected closest-approach time gives

$$
\frac{dm}{d\beta}
=n^\perp\cdot\big(\partial_\beta Y+\dot Y\thinspace\partial_\beta\tau\big)
=n^\perp\cdot\partial_\beta Y .
$$

The term differentiating the normal itself vanishes because Y=0. The last scalar is nonzero exactly when the columns ∂βY and the normal velocity are independent. This is the nonsingularity established by the two eliminations above.

Consequently, in the linearized link equations with arbitrary bounded right hand sides, solve the miss equation first for the variation of β at j in terms of the variation of z there and the forcing. The two z equations then reduce to

$$
\delta z_{j+1}=M_j\delta z_j+b_j .
$$

Here the matrices are the scaled transfer derivatives from Section 9, since this elimination differentiates exactly the zero-miss branch. Finally the incoming angle equation determines the variation of α at j+1. There is no recurrence in that angle. Interchanging labels has no effect on the z map.

To display the elimination, denote the outer arrival data by (m,H,A) as functions of (z,β), where H returns two coordinates and A the incoming angle. At zero parameter the residual at a link can be written

$$
\big(m(z_j,\beta_j),\ z_{j+1}-H(z_j,\beta_j),\ \alpha_{j+1}-A(z_j,\beta_j)\big).
$$

In these coordinates the transfer derivative is

$$
M_j=H_z-H_\beta\thinspace m_\beta^{-1}m_z.
$$

This differentiates the same implicit collision branch as the two-constraint formula of Section 9, with the event time already eliminated. It also shows directly why no incoming-angle variation feeds back into the limiting recurrence.

The linear matching operator on bounded two-sided sequences therefore has a bounded inverse. Grouping the z recurrence in pairs gives a constant hyperbolic matrix. Sum the stable forcing from the past and the unstable forcing from the future with geometric decay. All other eliminations have bounded coefficients. These bounds are uniform in labellings and, after shrinking the compact interval, in J.

### Persistence, transversality and rotation

For a given sequence centre the variables on its limiting solution. All equations come from finitely many local patches involving only adjacent nodes. Thus the C¹ convergence is uniform in the sup norm on a sufficiently small closed ball. If L denotes the limiting derivative at the centre and F the perturbed residual, the map

$$
v\longmapsto v-L^{-1}F(v)
$$

has derivative norm below 1/2 on that ball for sufficiently small radius followed by sufficiently small positive μ. Its displacement of the centre tends uniformly to zero. This gives a unique nearby solution with invertible derivative, converging uniformly to the limiting one. It depends continuously on J by uniform contraction. The matched reduced arcs lift to a physical orbit by successive rotations, with no compatibility condition on the total rotation.

For the standard labelling the solution has period two in the encounter index by uniqueness. Its physical reduced return over the two encounters is hyperbolic. An eigenvalue of modulus one would propagate an eigenvector in both time directions giving bounded nonzero complex variations on the incoming faces. At this fixed positive μ the invertible incoming chart at each of the two nodes converts them into a bounded nonzero solution of the homogeneous matching equations, a contradiction. This proves hyperbolicity for the entire reduced section.

Interchange the labels on just one A flight. The matched solution approaches the periodic one at both ends. Indeed translation by pairs of nodes out either tail has coordinatewise convergent subsequences by compactness and diagonal extraction. Every limit solves the ordinary periodic-code equations in the same uniqueness ball. It must be the periodic solution. Convergence on the intervening finite arcs follows by continuity at fixed μ. The exceptional orbit is distinct. Its outward crossing at the changed A flight lies in a different reduced patch from ordinary A because its normal direction is reversed, and from B because the mean radial speed has opposite sign. These patches can be separated before perturbation. To exclude further outward visits of the periodic orbit, the outer arcs are outside the face except at their transverse ends. The local arcs stay inside between their two crossings by convergence to the broken arcs on the central portion and smooth transverse flow near the two ends. Thus the exceptional orbit is homoclinic in the rotation quotient. Its closure is compact and collision-free, since each finite arc is regular and the tails converge to the regular periodic itinerary.

If the stable and unstable manifolds failed to be transverse on the reduced section, their complementary dimensions would give a nonzero common tangent. Its forward and backward variations decay on the tails by hyperbolicity. At fixed μ conversion to the incoming charts is bounded along the orbit by convergence to the periodic charts and the finitely many intervening nodes. This again contradicts invertibility on bounded sequences. The intersection is transverse.

Finally the reconstructed rotation of the two-encounter periodic branch tends to Θ modulo a full turn. The rotations aligning the physical endpoint charts converge by their state convergence and by continuous dependence on the outer arcs. At zero their sum telescopes to the two longitude changes between collision points. Choose two J values in the interval with distinct limiting rotations, possible by Section 9. For every sufficiently small positive μ their rotations remain distinct. At fixed μ the periodic branch is locally analytic in J by using analytic physical sections and the nonsingular periodic equations from hyperbolicity. The continuous branch selects these same local solutions. An angle lift must have nonzero derivative somewhere between the chosen values. Transversality holds there as well.

Choose any fixed positive rational μ small enough. Physical energy is −μ/2 and physical angular momentum is μJ. The derivative remains nonzero in physical units. Regularity of the reduced energy and momentum constraints along the orbits follows also from transverse section flow, since dependence of their differentials would give a relative equilibrium. This proves H. Sections 1–6 now give the proposed CWGUC-3P result.

## 11. Scope and verification

The construction permits an arbitrarily slow physical clock. Its single initial real state is specified by a polynomial-time precision algorithm. Increasing the precision request can cause that algorithm to simulate additional machine transitions. No call to that algorithm occurs in the subsequent Newtonian evolution. This use of the computable launch is essential. The argument establishes no rational-launch result and no stronger claim of a gravitational implementation of internal tape-update circuitry.

The interval certificate is reproducible, and the analytical argument is open to independent review. In particular check the reduction of the encounter relation at fixed momentum, the signed-miss elimination, and the transfer from the sparse schedule to a polynomial-time name. Claude Fable 5 reviewed the preceding manuscript, independently reproduced its numerical values, and reported no invalid implication. That review did not include the checker source or the present expansions of Section 10. In a second review of this revision, Claude Fable 5 audited the interval arithmetic of the checker, reproduced both certificates, and reviewed the expanded Section 10, again reporting no invalid implication. This is AI proof review; the proof awaits independent mathematical refereeing and has not been formally verified.

The checker and its reference output are archived at [CWGUC-3P-Data.zip](https://axionic.org/papers/data/CWGUC-3P-Data.zip); run `python3 -I check_cwguc.py` and compare with results.txt.

## References

[1] Sergey Bolotin, [Degenerate billiards in celestial mechanics](https://arxiv.org/pdf/1612.08907), especially equations (1.11)–(1.12), Proposition 3.1, Theorem 3.1 and Remark 3.1. Regular and Chaotic Dynamics 22 (2017), DOI [10.1134/S1560354717010038](https://doi.org/10.1134/S1560354717010038).

[2] David McFadzean, The Weak Gravitational Universality Conjecture, WGUC-3P specification v1.1, Axionic Agency Lab, Sections 2–5.

Developed with ChatGPT. The companion checker is check_cwguc.py, archived with its reference output at [CWGUC-3P-Data.zip](https://axionic.org/papers/data/CWGUC-3P-Data.zip).
