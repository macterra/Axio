# Rational initial conditions for finite excursions followed by permanent escape in the planar three-body problem

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.19

## Abstract

We give a sufficient condition under which a finite history of distant excursions can be realized by rational initial data with a collision-free future. The condition asks for one real orbit with an oscillatory past and hyperbolic escape in the future at sufficiently large angular momentum. Newtonian scaling fixes the return radius at one. The number of excursions and the distance reached on each can then be prescribed as lower bounds. A volume estimate removes the need to assume a nondegenerate limiting binary on the reference orbit. Strict inequalities give a finite certificate of permanent escape and a terminating search for rational witnesses under the stated hypothesis. We isolate the input needed from the symbolic dynamics of Guardia, Martín, Paradela and Seara and verify it from their construction, so the conclusion holds unconditionally for every positive rational mass triple whose binary components differ. The construction gives a different launch for each finite request.

*Research draft for review. Section 7 verifies the required input from the cited construction.*

## 1. Statement

Use gravitational constant one. Fix positive rational masses in the plane. Number the binary components 1 and 2. Work at zero centre of mass and zero total momentum. Define

$$
\begin{aligned}
m&=m_1+m_2,\qquad M=m+m_3,\qquad
S=\sum_{i\lt j}m_i m_j,\\
\alpha&=m_1m_2/m,\qquad \beta=mm_3/M,\\
\boldsymbol\rho&=x_2-x_1,\qquad
\mathbf R=x_3-(m_1x_1+m_2x_2)/m,\\
r&=|\boldsymbol\rho|,\qquad R=|\mathbf R|,\qquad
v=\dot{\boldsymbol\rho},\qquad V=\dot{\mathbf R}.
\end{aligned}
$$

The dot on a scalar radius denotes the radial derivative. Resolve a planar cross product into its signed normal component. The conserved energy and angular momentum are

$$
E=K-U,\quad K=\tfrac12\alpha|v|^2+\tfrac12\beta|V|^2,\quad
U=\sum_{i\lt j}\frac{m_im_j}{|x_i-x_j|},\qquad
L=\alpha\ell+\beta\mathbf R\times V,\quad
\ell=\boldsymbol\rho\times v .
$$

**Reference hypothesis H.** There is a complete collision-free real trajectory satisfying

$$
E=-\varepsilon<0,\qquad \varepsilon L^2>2S^3/M. \qquad (1)
$$

In the past the maximum mutual distance has finite lower limit and infinite upper limit. In the future the binary separation remains bounded, the outer radius tends to infinity and its radial speed has strictly positive lower limit.

**Theorem 1.** Under H, for every positive integer N and every rational B greater than one, there is a nonempty open set of launches in the eight-dimensional Jacobi state space for which all the following properties hold.

- The trajectory exists for all nonnegative time. The first two bodies remain the unique closest pair, and their separation is bounded above and bounded away from zero.
- There are times satisfying

$$
0=s_0\lt u_1\lt s_1<\cdots\lt u_N\lt s_N,\qquad
R(s_j)<1\ (0\le j\le N),\qquad R(u_j)>B\ (1\le j\le N). \qquad (2)
$$

- After the last prescribed return the third body eventually escapes with a nonzero limiting relative velocity. The binary has negative limiting internal energy and nonzero limiting angular momentum.

A search using exact rational data and certified finite-time enclosures finds a rational launch under H. The search has no stated complexity bound. It does not require coordinates of the reference orbit.

The neighbourhood is relative to the centre-of-mass constraints. Energy and angular momentum can vary within it. No density claim on a prescribed energy surface is needed.

## 2. Protecting the hierarchy

While a solution satisfying (1) is regular, the unique closest pair cannot change. Indeed, at a tie for minimum distance d, all distances belong to the interval from d to twice d. For the moment of inertia about the centre of mass, Cauchy–Schwarz gives

$$
I=M^{-1}\sum_{i\lt j}m_im_j|x_i-x_j|^2\le 4Sd^2/M,\qquad
L^2\le 2IK\le\frac{8S}{M}(Sd-\varepsilon d^2)
\le\frac{2S^3}{M\varepsilon}.
$$

This contradicts (1). On the reference orbit the escaping future identifies the closest pair as 1 and 2. Whenever that pair is initially closest and (1) holds, throughout the regular solution we have

$$
\varepsilon\le U\le S/r,\qquad
r\le a:=S/\varepsilon,\qquad
K\le S/r,\qquad
r\ge\alpha\ell^2/(2S). \qquad (3)
$$

The last inequality follows from the transverse kinetic energy. The first three bounds allow the binary to approach a collision. Section 3 supplies a separate lower bound.

## 3. A strict certificate at one finite time

Assume (1) and the indicated closest pair. At some regular time T require

$$
R_T>2a,\qquad \dot R_T>0,\qquad
c^2:=\dot R_T^2-8M/R_T>0,\qquad c>0. \qquad (4)
$$

Let F be the map sending a nonzero vector y to y divided by the cube of its norm. If b is the binary centre and the two binary displacements from b are denoted by d with subscripts, the exact outer equation is

$$
\ddot{\mathbf R}=-\frac M m\sum_{i=1}^2 m_i F(\mathbf R-d_i).
$$

Throughout the segment between the displacements, the distance to the third body is at least half the outer radius when R exceeds twice a. Hence

$$
|\ddot{\mathbf R}|\le4M/R^2,\qquad
\ddot R=\frac{|\mathbf R\times V|^2}{R^3}
+\widehat{\mathbf R}\cdot\ddot{\mathbf R}\ge-4M/R^2.
$$

Integrating on the initially increasing interval gives

$$
\dot R^2\ge\dot R_T^2-8M(1/R_T-1/R)\ge c^2.
$$

A first zero of the radial speed is impossible. Up to any endpoint of regular existence,

$$
R(t)\ge R_T+c(t-T). \qquad (5)
$$

The derivative of F has operator norm twice the inverse cube of the distance. The differential acceleration from body 3 in the inner equation thus has norm at most 16 times the third mass times r divided by the cube of R. The inner attraction produces zero torque. Consequently

$$
|\dot\ell|\le16m_3a^2/R^3,\qquad
|\ell(t)-\ell(T)|\le\frac{8m_3a^2}{cR_T^2}. \qquad (6)
$$

**Proposition 2.** The additional strict inequality

$$
|\ell(T)|>\frac{8m_3a^2}{cR_T^2} \qquad (7)
$$

guarantees global forward existence and the terminal conclusions of Theorem 1.

Indeed, (3) and (6) give a positive lower bound on all distances. Velocities remain bounded and positions stay bounded on finite intervals. Continuation now proves global existence. Equation (5) makes the outer acceleration integrable, so V converges to a vector of norm at least c. The inner angular momentum converges by (6) and its limit is nonzero. The mutual potential terms involving body 3 tend to zero, whence

$$
\lim_{t\to\infty}\left(\tfrac12\alpha|v|^2-m_1m_2/r\right)
=E-\tfrac12\beta|V_\infty|^2<0.
$$

The certificate is sufficient. Failure of one of its tests has no dynamical implication.

## 4. Finding a nondegenerate escape nearby

An escaping reference orbit might not be known to satisfy (7). We prove that every open patch satisfying the preceding strict escape conditions contains an open subpatch whose trajectories do satisfy (7) at some finite time.

Reset the clock at the escape test. Restrict to a nonempty bounded ball with compact closure inside the regular domain of (1), the designated closest-pair condition and (4). Choose uniform upper bounds for a and the initial velocities, and positive lower bounds for c, the initial binary separation and the outer radius. Constants below may depend on this ball. Use ordinary eight-dimensional volume in Jacobi positions and velocities. Passing to canonical Jacobi momenta only multiplies volume by a constant. For each time the flow is injective and volume preserving on the open set surviving to that time.

### 4.1. Finite-time singularities have zero volume in this patch

Here is a direct estimate for the planar patch. Fix a finite positive time D. By (5) and the outer acceleration bound, both outer position and velocity are uniformly bounded through D while the solution exists. If a maximal regular solution ends by D, the lower limit of r at that endpoint must be zero by (3) and continuation.

For small positive h consider the shell from h to twice h in binary radius. At fixed positions and fixed outer velocity, the conserved energy range confines the inner kinetic energy to an interval of uniformly bounded width. In two velocity dimensions the area of the corresponding annulus, possibly clipped at zero kinetic energy, is uniformly bounded. The binary position area is of order the square of h. Thus at any fixed time the surviving shell has volume at most a constant depending on D times the square of h.

Each solution ending by D must cross the entire shell, starting above it. The radial speed there is at most a constant times the inverse square root of h by (3). Each crossing therefore occupies at least a constant times h to the power 3/2 in time. Integrating the shell volume over time, using volume preservation for survivors and dividing by that minimum duration, bounds the volume of launches ending by D by

$$
C_Dh^2/h^{3/2}=C_D\sqrt h.
$$

Let h decrease to zero, then take the countable union over positive integer D. This proves the assertion without any hypothesis on the flow past collision.

### 4.2. Degenerate limiting binaries have zero volume

Every global survivor has a limiting angular momentum by (5)–(6). If the limit vanishes, the tail integral in (6) yields

$$
|\ell(t)|\le C(1+t)^{-2}.
$$

The outer velocity is uniformly bounded. The shear below has unit Jacobian at each fixed time, and

$$
\frac{d}{dt}(\mathbf R-tV)=-t\dot V,\qquad
|\mathbf R-tV|\le C\log(2+t).
$$

Thus the possible outer variables occupy volume at most a constant times the square of this logarithm. In inner radial and transverse velocity coordinates the bounds are

$$
|v_r|\le Cr^{-1/2},\qquad
|v_\theta|\le C(1+t)^{-2}/r .
$$

The velocity rotation at fixed position preserves area. Including polar position area, with a uniform upper radius bound A, the inner volume is at most

$$
C(1+t)^{-2}\int_0^A r\thinspace r^{-1/2}r^{-1}\thinspace dr
\le C'(1+t)^{-2}.
$$

Multiplying the enclosing volumes gives an upper bound tending to zero. By Liouville's theorem the initial set of global survivors with zero limiting inner angular momentum has volume zero.

### 4.3. From measure to openness

Choose a global survivor in the ball with nonzero limiting angular momentum. At all sufficiently late times the radial velocity remains bounded below by the original c, and the new value of the positive square root in (4) is therefore bounded below by half that c. The right side of (7) tends to zero. At one such finite time all tests hold strictly. Continuous dependence through that time gives the required open subpatch.

This last step is essential. A full-measure set alone need not contain a rational point.

## 5. Proof of Theorem 1

On the reference orbit the bounded inner separation makes the past oscillation equivalent to finite lower limit and infinite upper limit of the outer radius. Apply Newtonian similarity once,

$$
x_i^{(\lambda)}(t)=\lambda x_i(t/\lambda^{3/2}),\qquad
E^{(\lambda)}=E/\lambda,\qquad
L^{(\lambda)}=\sqrt\lambda L .
$$

Choose a positive scale small enough that the past lower limit of the scaled outer radius is strictly less than one. This preserves (1) and the escape hypothesis. Only the auxiliary real solution is scaled. The masses remain unchanged.

Given N and B, choose the times in (2) by selecting alternating visits backwards into the oscillatory past, then translate the first chosen inner visit to time zero. Choose a later time beyond the last prescribed return at which (4) holds. Such a time exists by H. All conditions are strict. The reference solution has positive minimum separation on this compact segment. A neighbourhood of the launch preserves the segment conditions, including all the visits and the escape test. Its image at the escape time is open because the regular finite-time flow is locally invertible.

Apply Section 4 inside that image. Pull the resulting open subpatch back to the launch time. Proposition 2 protects its entire future. Every open subpatch contains rational Jacobi data. Reconstruction in the zero-momentum frame uses

$$
b=-m_3\mathbf R/M,\qquad
x_1=b-m_2\boldsymbol\rho/m,\quad
x_2=b+m_1\boldsymbol\rho/m,\quad x_3=b+\mathbf R
$$

and the differentiated formulas. All coefficients are rational. This proves the existence assertion.

## 6. Search and verification

Enumerate rational Jacobi launches and ordered rational times for (2) and a final test time after the last return. At launch check (1) and the identity of the closest pair by real algebraic arithmetic. Dovetail finite-time enclosure attempts at increasing precision. Require a collision-free tube, strict visits, and the full tests (4) and (7) at the final time.

For specificity one may enumerate rational time subdivisions, rational boxes enclosing each step and rational upper bounds for the vector field and its first derivative on those boxes. Require distances bounded away from zero. A strict inclusion of the initial box plus the time interval times the field enclosure inside the step box certifies existence across that step. Enclose the endpoint using the step length times that field enclosure added to the initial box. Pass the endpoint enclosure to the next step. The inclusions and final inequalities can all be checked over real algebraic numbers, or certified with outward rational bounds.

On a compact regular segment these tests are complete for strict observations. Take a small tube on which the field is bounded and Lipschitz. Step boxes may be enlarged from their initial boxes by a constant times the step length greater than the field bound times that length. Using coordinate ranges of the field on each box, the propagated width with step length h satisfies

$$
w_{k+1}\le (1+Ch)w_k+Ch^2
$$

with rational rounding slack of order the square of h included. Thus widths tend uniformly to zero on this fixed interval. Rational times can witness the strict observations by continuity. Finite certificates therefore exist for some enumerated launch under H. No candidate must be followed indefinitely, and the search does not compute the reference orbit. This is a termination argument only.

## 7. Application to the three-body literature

The intended input for unequal binary masses is the mixed past-oscillatory, future-hyperbolic–elliptic orbit of Guardia, Martín, Paradela and Seara [1]. Theorem 1.3 lists that combination. Their discussion on page 8 fixes negative energy of order one and takes angular momentum large. The end of Section 6 describes exit on the hyperbolic side of the parabolic invariant manifold after a sequence of returns. In using their notation identify the escaping body geometrically by the bounded remaining pair.

**Source dependency to verify.** We need the mixed orbit in that large-angular-momentum construction with (1) and with positive limiting outward speed in the outer Jacobi coordinate. A sufficient asymptotic statement is

$$
\mathbf R(t)/t\longrightarrow w,\qquad w\ne0.
$$

Indeed the force bound then makes the acceleration integrable, hence V converges, and its limit must be w by time averaging. The radial derivative therefore tends to the norm of w. Even a positive lower limit for the ratio of scalar radius to time suffices by the same argument.

There is also a direct radial test for interpreting an exit in the coordinates of [1]. Along any escape in this hierarchy, (3) gives a uniform bound on the inner angular momentum and conservation gives one on the outer angular momentum. Expanding the outer field about the binary centre cancels the linear displacement by the centre-of-mass identity. Thus

$$
|\ell|^2\le 2Sr/\alpha,\qquad
h=\mathbf R\times V=(L-\alpha\ell)/\beta,\qquad
\ddot R=-M/R^2+h^2/R^3+O(a^2 M/R^4).
$$

Eventually the radial acceleration is negative. Escape forces the radial velocity to be positive there, decreasing to a nonnegative limit. If the limit is zero, the transverse speed also tends to zero because h is bounded. Hence it suffices to exclude a zero-speed Jacobi exit. In [1, equation (21)] the parabolic infinity manifold has zero outer radial momentum. The substantive issue is identifying the escaping branch on the far side of its stable manifold in the mixed-orbit construction.

The classification in [1, Theorem 1.1] uses mutual vectors. Their derivatives include binary motion. We do not infer a positive Jacobi speed by equating these derivatives with the outer velocity. The exit statement needed is instead available in the coordinates of the construction itself.

**Corollary 3.** Let the masses be positive rationals with the binary components unequal. Then hypothesis H holds, and the conclusions of Theorem 1 are unconditional for these masses.

*Verification.* Theorem 1.3 of [1] gives, for positive masses with unequal binary components, a complete solution whose past is oscillatory and whose future is hyperbolic–elliptic with that unequal pair bounded. Such motions have negative energy, and the construction fixes the energy at a negative value of order one while taking the total angular momentum arbitrarily large ([1], Section 2.1, page 8), so (1) holds once the angular momentum is large enough. The oscillatory class is the past condition of H verbatim, and the hyperbolic–elliptic future bounds the binary separation. For the outer radial speed, [1] builds the parabolic–elliptic futures as orbits whose strips hit the stable manifold of the parabolic infinity manifold, and the hyperbolic–elliptic futures as orbits hitting points on the far side of that manifold ([1], end of Section 6, page 32, and Figure 6). The infinity manifold is characterized by vanishing radial momentum, and that radial momentum belongs to the polar coordinates of the second Jacobi pair ([1], Section 2.1, page 8). The hyperbolic–elliptic exit therefore occurs on the positive side of the parabolic value in the outer Jacobi radial variable itself. The radial test above closes the remaining gap: along any escape in this hierarchy the outer radial speed converges, and a zero limit forces the whole outer velocity to vanish asymptotically, which places the exit on the stable manifold of infinity and the motion in the parabolic–elliptic class rather than the hyperbolic–elliptic one. The limiting radial speed is therefore positive, completing H. ∎

Theorem 1 remains stated under H so that any other reference solution can be substituted.

The hierarchy argument is an elementary sufficient condition in the tradition of Sundman and Hill stability [2]. The outward test is related to classical sufficient escape tests [3]. The proof uses only the inequalities derived here once H is supplied. No priority claim is made.

## 8. Scope

The certificate proves that the third body eventually leaves every bounded region. The visits in (2) need not be consecutive extrema or occur at specified times. The search does not bound the bit length of a launch or the time needed to find one. A different rational witness may be needed for every finite request. The theorem supplies neither an infinite rational oscillatory orbit nor a reduction from the halting problem.

The companion calculation, available with its reference output in [`Rational-Finite-Excursions-Data.zip`](https://axionic.org/papers/data/Rational-Finite-Excursions-Data.zip), checks the strict terminal certificate on an explicit outward launch. It supplies no numerical witness for the prescribed excursion history. The author developed this draft with ChatGPT. Anthropic Claude Fable 5 reviewed the estimates, checked the constants in exact arithmetic, reran the companion calculation, and verified the source identification of Section 7 against the cited pages of [1]. The combined exposition has not been independently refereed.

## References

1. M. Guardia, P. Martín, J. Paradela and T. M. Seara, [Hyperbolic dynamics and oscillatory motions in the 3 Body Problem](https://arxiv.org/pdf/2207.14351), 2022. See Theorems 1.1 and 1.3, page 8 and the end of Section 6 on page 32.
2. A. C. Petit, J. Laskar and G. Boué, [Hill stability in the AMD framework](https://arxiv.org/abs/1806.08869), 2018.
3. [Three-body problem — A test of escape valid even for very small mutual distances](https://www.sciencedirect.com/science/article/pii/0094576584900821), 1984.
