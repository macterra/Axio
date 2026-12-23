# Phase control and a two-input torque response in the planar three-body problem

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.19

## Abstract

Can the sign of a transfer of angular momentum between Newtonian orbits encode the exclusive OR of two independently prepared bits? We give rational initial conditions for three positive masses in the plane. One bit sets the orientation of a circular binary and the other sets the speed of a distant third body. At the first full outer turn, the binary's specific angular momentum exceeds its common launch value exactly when the bits differ, for sufficiently large hierarchy parameter n. A comparison at outer apoapsis controls the absolute timing error despite the growing orbital period.

We derive a return formula through the integer part of the cube root of n outer turns. The original readout fails to repeat XOR on turn two. A joint encoding of phase and momentum gives a bit that persists or alternates under a fixed control. At fixed initial phase and outer state, distinct fixed scaled momentum offsets retain their order throughout this interval. This rules out using that scalar alone to implement a controlled reversal with the same threshold and sampling schedule in this family.

*Research draft. The proofs are analytical. The numerical examples illustrate the claims at finite parameter values.*

## 1. Claim and scope

Consider the exact planar Newtonian equations with gravitational constant one and masses 1, 1/4 and 1. The following construction uses rational initial data. Two bits set disjoint initial Jacobi variables. A fixed comparison of the inner specific angular momentum, sampled when the outer radius first completes a positive turn, returns the exclusive OR of the bits. Before the experiment the measured quantity has the same value for all four inputs.

The phase estimate also predicts the relative orbital phase to vanishing absolute error over a growing number of turns. The output signal decreases as the inverse sixth power of the hierarchy parameter. The observation protocol counts a crossing. No permanent latch, spontaneous halt event, cascade of gates, infinite-time collision avoidance or universality follows.

The estimates below are intended to be self-contained. All constants in order symbols can be chosen uniformly across the four inputs. No explicit lower threshold for n is claimed.

## 2. Rational encoding and observable

Write the inner position and velocity as ρ and v, and the outer position and velocity as R and V, with bold type distinguishing vectors in formulas. Specifically,

$$
\boldsymbol\rho=\mathbf x_2-\mathbf x_1,\qquad
\mathbf b=(4\mathbf x_1+\mathbf x_2)/5,\qquad
\mathbf R=\mathbf x_3-\mathbf b,\qquad
\mathbf v=\dot{\boldsymbol\rho},\quad\mathbf V=\dot{\mathbf R}.
$$

In the zero centre-of-mass frame the binary centre is −4/9 times the outer vector. Reconstruction of positions and velocities is rational and linear. Put

$$
r=|\boldsymbol\rho|,\quad R=|\mathbf R|,\quad
\ell=\boldsymbol\rho\times\mathbf v,\quad h=\mathbf R\times\mathbf V,
\quad \kappa=5/4,\quad \mu=9/4,\quad
\alpha=1/5,\quad\beta=5/9.
$$

A planar cross product here denotes its signed normal component. The quantities α and β are reduced masses. Let x and y be independently chosen bits and set

$$
s=(-1)^x,\qquad d=(-1)^y,\qquad
\boldsymbol\rho_0=(3,4s),\qquad \mathbf v_0=(-2s/5,3/10).
$$

Each inner state is circular for its isolated Kepler problem, with radius 5, specific angular momentum 5/2, specific energy −1/8 and angular speed ν = 1/10. The initial angle φ₀ satisfies

$$
\cos(2\phi_0)=-7/25,\qquad \sin(2\phi_0)=24s/25.
$$

For a large positive integer n define

$$
R_0=\tfrac92n^2,\qquad \mathbf R_0=(R_0,0),\qquad
\mathbf V_0=(0,v),\qquad v_b=(1-1/n)/n .
$$

Use the following predicted period, measured in inner revolutions,

$$
E_c(v)=v^2/2-\mu/R_0-\frac{9}{4R_0^3},\qquad
P_c(v)=\frac{2\pi\mu}{(-2E_c(v))^{3/2}},\qquad
q(v)=\frac{\nu P_c(v)}{2\pi}.
$$

Let M be the nearest integer to q at the base speed, resolving ties downward. Define

$$
v_{\ast}=\sqrt{\frac{2\mu}{R_0}+\frac{9}{2R_0^3}
-\left(\frac{\nu\mu}{M+d/8}\right)^{2/3}},\qquad
v=\frac{\mathrm{round}(n^8v_{\ast})}{n^8}. \qquad (1)
$$

The speed uses only y and n. Both roundings choose the lower integer at a tie. Put

$$
b=2\mu/R_0+9/(2R_0^3),\qquad c=\nu\mu=9/40.
$$

For a positive rational trial value u, the tests for the two roundings are

$$
q(v_b)\le u\iff c^2\le u^2(b-v_b^2)^3,\qquad
n^8v_{\ast}\le u\iff [b-(u/n^8)^2]^3\le[c/(M+d/8)]^2 .
$$

Testing half-integers by binary search implements both roundings using rational arithmetic. The resulting coordinates have bit length O(log n). No orbital integration enters the encoder.

The corrected energy at the base speed is asymptotic to −n⁻³. Differentiating gives

$$
q'(v)=3c\thinspace v(b-v^2)^{-5/2},\qquad
q'(v_b)\sim\frac{27}{40\thinspace2^{5/2}}\thinspace n^{13/2}.
$$

For arguments within one revolution of the base prediction, the positive inverse has the form

$$
v(u)=\sqrt{b-(c/u)^{2/3}},\qquad
v'(u)=\frac{c^{2/3}}{3v(u)u^{5/3}}.
$$

Here u has order n to the power 9/2 and v(u) is asymptotic to 1/n, uniformly in that window. Thus the inverse derivative has order n to the power −13/2. The target lies within 5/8 of the base prediction. The final rounding changes the speed by at most half a grid spacing, so the direct derivative remains asymptotic to its base value along the rounding segment. The mean value theorem gives

$$
v-v_b=O(n^{-13/2}),\qquad
q(v)=M+d/8+O(n^{-3/2}). \qquad (2)
$$

The limiting upper bound for the absolute residual multiplied by n to the power 3/2 is

$$
\limsup_{n\to\infty}n^{3/2}|q(v)-M-d/8|
\le \frac{27}{80\thinspace2^{5/2}} .
$$

Let θ and φ be the unwrapped outer and inner angles, with θ initially zero. Denote the first positive crossings of θ = 2πj by tⱼ for positive integers j.

**Theorem 1 (first return).** For sufficiently large n the solution is collision-free up to the turn count

$$
J=\lfloor n^{1/3}\rfloor .
$$

Uniformly for 1 ≤ j ≤ J,

$$
\phi(t_j)-\phi_0=2\pi j M+j d\pi/4+O(n^{-2/3}\log n+n^{-5/6}). \qquad (3)
$$

At the first crossing,

$$
n^6(h(t_1)-h_0)
=\frac{20}{27}\frac{24sd-7}{25}+O(n^{-1}\log n). \qquad (4)
$$

For indices equal to 1 modulo 4 through J, the right side of (4) applies to the scaled transfer from launch to that index with the error in (3). Conservation gives the readout

$$
\boxed{\quad \mathbf 1\lbrace\ell(t_1)>5/2\rbrace=x\mathbin{\mathrm{XOR}}y.\quad} \qquad (5)
$$

The detector uses the first positive crossing of the ray with outer vertical coordinate zero and horizontal coordinate positive. The bit comparison is a fixed polynomial inequality. This is a sampled statement. The inequality may change sign at other times.

## 3. Coarse control of the exact motion

Let z denote the inner position and velocity, X the inner Kepler vector field, and g the tidal perturbation of that field. Define the outer potential remainder per unit outer reduced mass by

$$
W=-\mu\left(\frac{4/5}{|\mathbf R+\boldsymbol\rho/5|}
+\frac{1/5}{|\mathbf R-4\boldsymbol\rho/5|}-\frac1R\right).
$$

The exact Jacobi equations and integrals are

$$
\dot z=X(z)+g,\qquad
\dot{\mathbf V}=-\mu\mathbf R/R^3+\mathbf F,\qquad
\mathbf F=-\nabla_{\mathbf R}W,
$$

$$
E_i=|\mathbf v|^2/2-\kappa/r,\qquad
\epsilon=|\mathbf V|^2/2-\mu/R,\qquad
E=\alpha E_i+\beta(\epsilon+W),\qquad L=\alpha\ell+\beta h .
$$

For bounded r and large R, Taylor expansion with exact dipole cancellation gives

$$
W=O(R^{-3}),\qquad \mathbf F=O(R^{-4}),\qquad g=O(R^{-3}).
$$

One inner derivative preserves these bounds, and one outer position derivative gains another inverse power of R. The inner perturbation has zero position component. Its velocity component is the difference of the third body's fields at the two inner positions.

Bootstrap until angle 2πJ on the open bounds

$$
2\lt r<10,\qquad R>2n^2,\qquad h>2n,\qquad |\mathbf V|<2/n.
$$

Using the angular time element and (2) gives

$$
dt=R^2 d\theta/h,\qquad
|dh/d\theta|\le C/(hR)\le Cn^{-3},\qquad
|d\epsilon/d\theta|\le C|\mathbf V|/(hR^2)\le Cn^{-6}.
$$

Thus h differs from its initial value by at most order Jn⁻³ and ε by order Jn⁻⁶. Initially h is asymptotic to 9n/2 and ε to −n⁻³. Consequently h exceeds 4n, and

$$
\frac{32}{9}n^2\lt R\le Cn^3,\qquad
|\mathbf V|<9/(8n)
$$

follow from negative energy and the radial energy identity. The two integrals give inner angular momentum and energy changes of order Jn⁻³ and Jn⁻⁶ respectively. The radial identity

$$
0\le 2E_i r^2+2\kappa r-\ell^2
=-\tfrac14(r-5)^2+O(Jn^{-3})
$$

then implies 4 < r < 6. These strict improvements persist at any finite endpoint by continuity. At fixed n the state stays in a compact collision-free domain, and the angular speed is bounded below by a positive constant times n⁻⁵. Continuation therefore reaches the terminal angle.

## 4. Energy correction on the shorter interval

For a smooth function b of z with the outer vector held fixed, define the inner Kepler time average and a primitive,

$$
\bar b=P^{-1}\int_0^P b(\Phi_s z,\mathbf R)\thinspace ds,\qquad
B_b=P^{-1}\int_0^P s b(\Phi_s z,\mathbf R)\thinspace ds .
$$

Here Φ is the inner Kepler flow with period P depending smoothly on the negative inner energy. The inner states and their Kepler orbits lie in a compact elliptic family away from collision. Integration by parts gives

$$
X B_b=b-\bar b,\qquad X\bar b=0 .
$$

The bounds for b and its first derivatives carry over to the primitive, by rescaling integration to a fixed unit interval. In particular the primitive of the outer force is of order R⁻⁴, and its outer derivative is of order R⁻⁵. For

$$
Q=\epsilon+\bar W-\mathbf V\cdot B_{\mathbf F}
$$

the force terms cancel and

$$
\dot Q=D_z\bar W\thinspace g-\dot{\mathbf V}\cdot B_{\mathbf F}
-\mathbf V\cdot(D_z B_{\mathbf F}\thinspace g+D_{\mathbf R}B_{\mathbf F}\thinspace\mathbf V)
=O(R^{-6}).
$$

We used squared speed bounded by a constant over R. Integration costs at most order Jn⁻⁹, because the integral of R⁻⁶ per radian is bounded by 1/(hR⁴). The primitive endpoint term is of order n⁻⁹. With the initial averaged energy denoted by E★,

$$
E_{\ast}=\epsilon_0+\bar W(z_0,\mathbf R_0),\qquad
\epsilon=E_{\ast}-\bar W+O(Jn^{-9}). \qquad (6)
$$

The initial circular average is rotationally invariant. The quadrupole term is −9/(4R₀³), since the mean squared projection of the inner vector is 25/2. The odd cubic term averages to zero by half-turn symmetry. The next term is of order R₀⁻⁵, giving

$$
E_{\ast}=E_c(v)+O(n^{-10}),\qquad
\epsilon-\epsilon_0=O(n^{-6}),\qquad E_i-E_{i0}=O(n^{-6}). \qquad (7)
$$

The last assertion uses total energy conservation. The vanishing cubic term improves the phase estimate over the bound obtained by truncation without averaging that term.

## 5. Absolute timing by comparison at apoapsis

The time integral puts its greatest weight on the part of the orbit where the torque is weakest. Freeze angular momentum there.

For the outer osculating eccentricity vector and its length use

$$
\mathbf A=\frac{\mathbf V\times(\mathbf R\times\mathbf V)}{\mu}
-\widehat{\mathbf R},\qquad A=|\mathbf A|.
$$

Let ω measure its direction from the initial outer radius, and put

$$
f=\theta-\omega,\qquad D=1+A\cos f=\frac{h^2}{\mu R},
\qquad A^2=1+2\epsilon h^2/\mu^2.
$$

By Section 3, the quantity 1−A is comparable to 1/n. Initially the velocity is perpendicular to the radius and the eccentricity vector points along the positive horizontal axis. Its exact magnitude at launch is

$$
A(0)=R_0v^2/\mu-1=1-4/n+2/n^2+O(n^{-11/2}),
$$

where the small correction comes from (2). The exact uncorrected polynomial applies to the base speed. Define the vector angular momentum by the three-dimensional cross product. Differentiating the eccentricity vector cancels the central force and gives

$$
\mathbf h=\mathbf R\times\mathbf V,\qquad
\dot{\mathbf A}=
\frac{\mathbf F\times\mathbf h+\mathbf V\times(\mathbf R\times\mathbf F)}{\mu}.
$$

Multiply the norm bound by the angular time element to obtain

$$
|\mathbf A'|\le \mu^{-1}R^2|\mathbf F|
(1+R|\mathbf V|/h).
$$

The exact velocity identity gives the upper bound needed here, even at apoapsis,

$$
|\mathbf V|^2=\frac{\mu^2}{h^2}(1+2A\cos f+A^2)
=\frac{\mu^2}{h^2}(2D+A^2-1)\le \frac{2\mu^2D}{h^2}.
$$

Use the force bound, the radius identity and the fact that A stays above 1/2 for large n to obtain

$$
|\mathbf A'|\le C\left(R^{-2}+\frac{|\mathbf V|}{hR}\right)
\le C n^{-4}D^{3/2},\qquad
|\omega'|\le C n^{-4}D^{3/2},\qquad
|h'|\le Cn^{-3}D . \qquad (8)
$$

Primes denote θ derivatives. Here we used the stronger local speed bound of order R⁻¹⁄² and boundedness of D. Thus ω is of order Jn⁻⁴ and f increases strictly.

On turn k let x be the signed offset of f from (2k+1)π, with k starting at zero. The endpoints are within order Jn⁻⁴ of −π and π. Throughout this interval D is comparable to

$$
d(x)=n^{-1}+x^2,
$$

by the identity D = 1−A + A(1−cos x). Take H equal to h where x is zero. Integrating (8) from there and using boundedness of the derivative of θ with respect to f yields

$$
|h-H|\le C n^{-3}(|x|/n+|x|^3)
\le Cn^{-3}D^{3/2}. \qquad (9)
$$

For the comparison ellipse define

$$
A_{\ast}=\sqrt{1+2E_{\ast}H^2/\mu^2},\qquad D_{\ast}=1+A_{\ast}\cos f .
$$

Both eccentricities are close to one. From (6) and (9),

$$
|A-A_{\ast}|\le C\left(n^{-4}D^3+Jn^{-7}+n^{-5}D^{3/2}\right).
$$

The first term comes from multiplying the local R⁻³ potential by squared angular momentum. The last comes from the change in squared angular momentum times the binding energy. Dividing by D, and using D ≥ c/n, gives

$$
\frac{|D-D_{\ast}|}{D}
\le C\left(n^{-4}D^{3/2}+Jn^{-6}\right).
$$

In particular the two denominators are comparable. Including the angular Jacobian and the cubed angular momentum in the time element gives

$$
dt=\frac{H^3}{\mu^2D_{\ast}^2}
\left[1+O(n^{-4}D^{3/2}+Jn^{-6})\right]df.
$$

The integrated absolute error over the turn is bounded by

$$
C n^{-1}\int_{-4}^{4}d(x)^{-1/2}\thinspace dx+
C Jn^{-3}\int_{-4}^{4}d(x)^{-2}\thinspace dx
=O(n^{-1}\log n+Jn^{-3/2}).
$$

The integration interval differs in length from 2π by order n⁻⁴, since ω changes by that amount per turn. Extending or trimming at the endpoint costs order n⁻¹ in absolute time because the endpoint is near periapsis. The full comparison integral equals the Kepler period at energy E★, independent of H. Its derivative in energy is of order n to the power 15/2, so replacing E★ with the corrected energy defined in Section 2 costs order n⁻⁵⁄² by (7). Therefore

$$
t_{k+1}-t_k=P_c(v)+O(n^{-1}\log n+Jn^{-3/2}). \qquad (10)
$$

In particular the absolute error tends to zero. Summing through J yields an error of order at most n⁻²⁄³ log n. The same argument through the first turn alone permits J = 1 in all bounds.

## 6. The binary's own phase and eccentricity

The inner eccentricity vector is

$$
\mathbf e_i=\frac{\mathbf v\times(\boldsymbol\rho\times\mathbf v)}{\kappa}
-\widehat{\boldsymbol\rho}.
$$

Its derivative under an extra acceleration a is

$$
\mathcal L_z(\mathbf a)=
\frac{\mathbf a\times(\boldsymbol\rho\times\mathbf v)
+\mathbf v\times(\boldsymbol\rho\times\mathbf a)}{\kappa}.
$$

The crude bound by a constant times R⁻³ would leave a squared eccentricity error of the same order as the desired signal on one turn. The cancellation needed here follows from parity.

The extra acceleration is

$$
\mathbf a=\mathsf T(\mathbf R)\boldsymbol\rho+O(R^{-4}),\qquad
\mathsf T=\frac{3\widehat{\mathbf R}\widehat{\mathbf R}^{\mathsf T}-I}{R^3}.
$$

Let b denote the eccentricity derivative from this linear tidal term alone. On any circular inner orbit the simultaneous sign reversal of position and velocity at half a period changes b to its negative at fixed outer position. Hence its inner time average vanishes on all such circles. Smoothness gives

$$
|\bar b|\le C R^{-3}|\mathbf e_i|.
$$

To prove this uniformly, keep the position fixed and write the inner velocity in the radial and positive transverse basis. Let z° have the same position, zero radial speed and circular transverse speed. Then

$$
v_c=\sqrt{\kappa/r},\quad v_t=\ell/r,\quad
e_r=v_t^2/v_c^2-1,\qquad e_t=-\ell v_r/\kappa .
$$

Since r is between 4 and 6 and ℓ is bounded away from zero on the prograde branch,

$$
|v_t-v_c|=\frac{v_c^2|e_r|}{v_t+v_c}\le C|\mathbf e_i|,
\qquad |v_r|\le C|\mathbf e_i|.
$$

The identity for squared eccentricity and the coarse bounds of Section 3 already give

$$
|\mathbf e_i|^2=1+2E_i\ell^2/\kappa^2=O(Jn^{-3}).
$$

Thus every segment from z° to z lies, for large n, in one fixed compact neighbourhood of the circular states with radii in [4,6]. Choose it inside the negative-energy, positive-angular-momentum domain. The Kepler trajectories through that neighbourhood stay uniformly separated from collision and have bounded periods. The flow and its state derivative are bounded over those periods by smooth dependence on this compact family. After rescaling the averaging integral to [0,1], the smooth period and its derivative are bounded as well. The tensor in b is independent of z and has norm at most a constant times R⁻³. Hence the state derivative of the mean has the same bound throughout each segment. Applying the mean value estimate from the zero circular mean proves the inequality. The same projection controls smooth primitives which vanish on circles.

Use the primitive of Section 4 on b. Its magnitude and inner derivative are of order R⁻³, and its outer derivative is of order R⁻⁴. In the integrated equation for eccentricity the endpoint primitive costs order n⁻⁶. The extra integrands are bounded by constants times

$$
R^{-6}+|\mathbf V|R^{-4}+R^{-4}+R^{-3}|\mathbf e_i|.
$$

For every fixed power p ≥ 3 the angular time element gives

$$
\int_0^{t_J}R^{-p}\thinspace dt\le C_p J n^{3-2p}.
$$

Thus the last term can be absorbed into the supremum bound, since Jn⁻³ tends to zero and the initial eccentricity vanishes. This gives

$$
\sup|\mathbf e_i|=O(n^{-6}+Jn^{-5}). \qquad (11)
$$

To control the unwrapped phase, apply the same primitive construction to the inner angular speed ℓ/r². Its inner average is the mean motion

$$
\nu(E_i)=(-2E_i)^{3/2}/\kappa .
$$

Use the primitive of the angular speed **minus its mean** so that it vanishes identically on circular states. Its magnitude is bounded by a constant times inner eccentricity and its inner derivative is bounded. It has no outer position dependence. The integrated angular error relative to the instantaneous mean is therefore of order at most the bound in (11) plus Jn⁻³. By (7), changing the instantaneous mean to ν costs at most order Jn⁻³⁄² in accumulated phase, since each period is of order n to the power 9/2.

The corrected rounding residual in (2) contributes at most

$$
2\pi j|q(v)-M-d/8|\le C Jn^{-3/2}\le C J^2n^{-3/2}.
$$

Combining the phase estimates with (10) therefore gives

$$
\phi(t_j)-\phi_0-2\pi j M-jd\pi/4
=O(Jn^{-1}\log n+J^2 n^{-3/2}).
$$

This implies (3). On the first turn the bound is of order n⁻¹ log n. These are absolute unwrapped errors.

## 7. Net transfer over a complete turn

Write Δ for a change from the initial time to a sampled return. From (8), (9) or the coarse angular drift, at these crossings

$$
R(t_j)/R_0=1+O(J n^{-4}).
$$

Indeed, both the eccentricity vector and relative angular momentum change by at most this order and the radial denominator is near two. The outer direction is exactly the starting direction. The inner radius is 5 up to order n⁻⁶ plus Jn⁻⁵ by (7), (11) and the Kepler element identities. Projecting to a circular state at radius 5 with the actual phase thus changes the inner state by this same order.

The circular mean potential is independent of inner phase. By its derivative bounds the difference of the endpoint mean potentials is at most order n⁻⁶ times the sum of these relative errors. Hence (6) gives

$$
\Delta\epsilon=O(Jn^{-9}).
$$

For the instantaneous interaction potential the quadrupole expansion at the endpoints is

$$
W=-\frac{9}{4R_0^3}(1+3\cos 2\phi)+O(n^{-8}).
$$

Here the scalar coefficient uses the actual masses, inner radius 5, and the potential per unit outer reduced mass. The cubic term need not vanish instantaneously.

Conservation gives

$$
\Delta E_i=-\frac\beta\alpha(\Delta\epsilon+\Delta W),\qquad
\Delta h=-\frac\alpha\beta\Delta\ell .
$$

The inner identity

$$
|\mathbf e_i|^2=1+2E_i\ell^2/\kappa^2
$$

can be solved smoothly for positive ℓ near the initial circle. Taylor expansion gives

$$
\Delta\ell=\frac{\Delta E_i}{\nu}
+O((\Delta E_i)^2+|\mathbf e_i|^2).
$$

By (7) and (11) this remainder is smaller than order n⁻⁸. Consequently

$$
\Delta h=\frac{\Delta W}{\nu}+O(n^{-8}),\qquad
n^6\Delta h=-\frac{20}{27}
\left(\cos 2\phi(t_j)-\cos 2\phi_0\right)+O(n^{-2}).
$$

For j equal to 1 modulo 4 the half-turn symmetry of the quadrupole gives

$$
\cos(2\phi_0+jd\pi/2)=-d\sin(2\phi_0)=-24sd/25.
$$

The instantaneous higher multipoles need not repeat after four turns. Their contribution already lies within the scaled error. Substitution proves (4) and its stated extension. The two limiting scaled outputs are

$$
sd=1:\quad 68/135,\qquad sd=-1:\quad -124/135 .
$$

Since the signs are separated from zero in the scaled variable, equation (5) follows for sufficiently large n. The signal is a finite-section oscillation of angular momentum. The argument does not establish irreversible secular transfer.

## 8. A common return formula

We now allow an offset in the initial angular momentum on the scale of the measured transfer. Write

$$
P_j=n^6(\ell(t_j)-5/2),\qquad K=\frac{500}{243},\qquad
B_j=\mathbf 1\lbrace P_j>0\rbrace,\qquad t_0=0 .
$$

In (1) replace the signed increment d/8 by a bounded rational number τ. Keep the base integer M, rounding grid and tie convention unchanged. The proof of (2) applies with the new increment because the inverse derivative bound holds throughout a bounded interval about the base prediction. Use the launch vectors

$$
\mathbf R_0=(R_0,0),\quad
\dot{\mathbf R}_0=(0,v),\qquad
\boldsymbol\rho_0=5\mathbf u,\quad
\dot{\boldsymbol\rho}_0=\frac{5/2+P_0 n^{-6}}5\thinspace\mathbf u^\perp,
$$

where the perpendicular is the positive quarter-turn. The initial rational unit vector u and bounded rational scalar P₀ depend only on the data bit x. The choice of τ depends only on the control bit y. Both bits take values zero or one. No adjustment is performed after launch.

**Theorem 2 (return formula).** For either preparation below, and for any of the finitely many counterfactual initial states in Section 11, the uniform formula is

$$
\begin{aligned}
\phi_j&=\phi_0+2\pi j(M+\tau)+O(\delta_n),\\
P_j&=P_0+K[\cos(2\phi_j)-\cos(2\phi_0)]+O(n^{-2}),\\
\delta_n&=J n^{-1}\log n+J^2n^{-3/2},\qquad
1\le j\le J=\lfloor n^{1/3}\rfloor . \qquad (12)
\end{aligned}
$$

Here and below the angle subscript denotes evaluation at the section. The estimates extend the circular launch of Section 2 by a tangential speed perturbation of order n⁻⁶. The following checks are needed because the perturbation itself is on the scale of the measured output.

**Encoder and bootstrap.** The direct derivative of q has order n to the power 13/2. For each fixed τ, the speed differs from the base by order n⁻¹³⁄² and the rounding residual in q is of order n⁻³⁄². Set the launch offset z equal to the scaled datum divided by n⁶. The radius is five, radial speed is zero and transverse speed is (5/2 + z)/5. The exact identities, using the inner Kepler parameter 5/4, are

$$
z=P_0 n^{-6},\qquad E_i(0)=-\frac18+\frac{z}{10}+\frac{z^2}{50},
\qquad \mathbf e_i(0)=\left(\frac45 z+\frac4{25}z^2\right)\mathbf u .
$$

The scalar eccentricity is the magnitude of the vector. The signed component can be negative when the launch is at inner apoapsis. Section 3 uses proximity to the reference circle and bounds on changes from launch. Its strict margins persist since the new initial errors are bounded by the existing bootstrap errors.

**Corrected energy and outer timing.** Write W for the interaction potential per unit outer reduced mass after subtracting the monopole and use a bar for the time average along the inner Kepler ellipse with the outer position fixed. The bounded primitive estimate in Section 4 gives

$$
\epsilon(t)=\epsilon_{\ast}-\bar W(t)+O(Jn^{-9}),\qquad
\epsilon_{\ast}=\epsilon_0+\bar W(0).
$$

The state derivative of the mean potential is of order R⁻³ on the compact inner family. Rotations of the original circle do not change its average. The additional speed perturbation thus changes its initial mean potential by order n⁻¹². The circular average already differs from the quadrupole approximation by order n⁻¹⁰. This preserves the corrected energy accuracy used in the apoapsis comparison. In particular, the absolute error in time per turn relative to the predicted period remains

$$
O(n^{-1}\log n+Jn^{-3/2}).
$$

**Inner phase.** The parity estimate of Section 6 has an additional initial eccentricity of order n⁻⁶. It still yields

$$
\sup|\mathbf e_i|=O(n^{-6}+Jn^{-5}).
$$

The reference mean motion has the initial expansion

$$
\nu(E_i(0))=\frac{(-2E_i(0))^{3/2}}{5/4}
=\frac1{10}-\frac3{25}P_0 n^{-6}+O(n^{-12}).
$$

This isolates one contribution of the launch offset. Multiplying its linear term by the reference duration gives an effect of order at most j times n to the power −3/2. The timing error in (12) is larger, so the displayed coefficient alone does not determine the actual difference in return phase between the two coupled trajectories.

The inner specific energy stays within order n⁻⁶ of −1/8. The mean motion thus differs from 1/10 by order n⁻⁶, costing at most order Jn⁻³⁄² in accumulated phase. The primitive of the angular speed minus its Kepler average now contributes an initial endpoint of order n⁻⁶. All of these errors lie within the first line of (12), including the accumulated encoder residual.

**Torque.** At each section the outer radius ratio to launch is one plus an error of order Jn⁻⁴. Projecting each inner endpoint onto the reference circle at its actual angle costs order n⁻⁶ plus Jn⁻⁵. Thus the change in the outer Kepler energy remains of order Jn⁻⁹ by the corrected energy estimate and rotation invariance of the circular mean. The instantaneous quadrupole at the section is

$$
W_j=-\frac{9}{4R_0^3}(1+3\cos 2\phi_j)+O(n^{-8}).
$$

Taylor expand the inner angular momentum as a function of inner energy and squared eccentricity about the same reference circle at **both** endpoints. Its energy derivative there is 10. Both squared eccentricities and quadratic energy errors are smaller than order n⁻⁸. Subtracting the two expansions and using total energy and angular momentum conservation gives

$$
h_j-h_0=10(W_j-W_0)+O(n^{-8}),\qquad
\ell_j-\ell_0=-\frac{25}{9}(h_j-h_0).
$$

This gives precisely K in (12). In particular the independent launch term P₀ survives with coefficient one. It cannot be dropped.

## 9. The original preparation fails on the second turn

The original data have

$$
\mathbf u=(3/5,4(-1)^x/5),\qquad P_0=0,\qquad \tau=(-1)^y/8 .
$$

At the first turn the threshold reads the XOR of x and y. At the second turn the doubled angle advances by ±π, apart from a vanishing error. Since the initial double-angle cosine is −7/25,

$$
P_2=\frac{14K}{25}+o(1)=\frac{280}{243}+o(1)>0 .
$$

Thus every input pair produces a one at the second turn, whereas applying XOR with y twice should restore x. For x = 0 the second turn fails for either control value.

There is a stronger obstruction to a fixed delay. The leading output sequence on all four residues of j modulo four is given by

| Residue | Leading scaled output |
|---|---|
| 0 | 0 |
| 1 | K times (7 − 24 times the product of the input signs) divided by 25 |
| 2 | 14K/25 |
| 3 | K times (7 + 24 times the product of the input signs) divided by 25 |

Every row depends at most on the parity of the original inputs. In particular, 00 and 11 require distinct restored data despite having identical leading responses at every turn. No common choice of second sample in the controlled window recovers x with a margin bounded below in the scaled variable. At residue zero the leading approximation alone does not determine the exact sign.

## 10. Iteration with a fixed control

For this preparation redefine the data sign s and set

$$
s=2x-1,\quad \mathbf u=(x,1-x),\quad P_0=Ks,\qquad \tau=y/4.
$$

All inputs remain rational. Each data value now specifies an axis and a matching angular momentum offset. Since the initial double-angle cosine equals s, (12) gives

$$
P_j=K\cos(2\phi_j)+O(n^{-2}).
$$

Let the phase residual be

$$
r_j=\phi_j-\phi_0-2\pi j(M+y/4)=O(\delta_n).
$$

The ideal phase lies at an extremum of the double-angle cosine. Thus

$$
P_j=Ks(-1)^{jy}\cos(2r_j)+O(n^{-2})
=Ks(-1)^{jy}+O(\delta_n^2+n^{-2}).
$$

The phase contribution to the loss of signed margin is at most twice K times the squared phase error, since

$$
1-\cos(2r_j)=2\sin^2 r_j\le 2r_j^2.
$$

For any fixed positive gap below π/4 in absolute phase error, the main term retains a strictly positive margin after multiplication by its expected sign. The asymptotic bound guarantees a vanishing residual on the prescribed window. Thus, uniformly for all sufficiently large n,

$$
\boxed{B_0=x,\qquad B_{j+1}=B_j\oplus y,\qquad 0\le j\lt J.}
$$

In particular the scaled readout stays at least K/2 from threshold. The actual angular momentum margin decreases as n⁻⁶. The sign of the difference of the squared inner Cartesian coordinates reads the same data value at each sampled turn. With y = 0 the bit persists. With y = 1 it alternates. The control is fixed at launch. No new independent input arrives between turns.

The proof applies to the particular initialized trajectories. It does not prove that arbitrary states passing the threshold test can be supplied as inputs. Even the conserved total angular momentum would differ between some fresh launches and the corresponding later logical states.

## 11. Testing whether the momentum itself feeds the next operation

To isolate the role of the data-bearing momentum, compare two separate launches. Keep the orientation, outer initial state and radius identical, and vary only the bounded scaled momentum offset. This comparison requires no intervention on either trajectory. Formula (12) now gives, uniformly over the controlled turns,

$$
P_j^{(+)}-P_j^{(-)}=P_0^{(+)}-P_0^{(-)}+O(\delta_n+n^{-2}).
$$

For distinct fixed offsets, the ordering persists. A control-one XOR acting on this scalar alone must reverse the order of two inputs straddling the threshold. Such a reversal is impossible here for fixed common phase and outer state, at any common return in the controlled window.

For example, start both binaries on the horizontal axis, set the control to one, and take P₀ equal to plus or minus K. After one turn their scaled outputs approach −K and −3K. Both read zero. The joint preparation of Section 10 avoids this obstruction by storing the data redundantly in phase and momentum.

Equivalently, in leading sampled variables there is an approximately conserved quantity,

$$
P_j-K\cos(2\phi_j)=P_0-K\cos(2\phi_0)+O(n^{-2}).
$$

The fixed-axis test gives an explicit consequence. Put the initial phase at zero and the control at one. The same extremum argument as in Section 10 yields

$$
P_j=P_0+K[(-1)^j-1]+O(\delta_n^2+n^{-2}).
$$

| Launch offset | Odd returns | Even returns | Momentum bits on turns 1–3 | Axis bits on turns 1–3 |
|---|---:|---:|---|---|
| +K | −K | +K | 010 | 010 |
| −K | −3K | −K | 000 | 010 |

Entries in the two return columns are limiting scaled values. In particular, at the second return the negative-offset state has the horizontal axis bit one and momentum bit zero. Both signs have finite limiting margins in their respective normalized variables. The two trajectories preserve a scaled momentum difference of 2K to leading order even as their leading axis information agrees.

The phase advances independently of P₀ to leading order. The measured momentum follows the phase. The phase classifier would still alternate in a suitable uncoupled reference model, while the actual angular momentum would stay constant without the interaction. This distinction limits the computational interpretation.

## 12. What remains unresolved

The fixed-control recurrence establishes iteration of a single Boolean action on a jointly encoded state. It does not establish a connection between independent torque operations. The critical missing result is a mechanism that converts a momentum difference at fixed phase into distinguishable future control states. The obstruction above applies to the specified preparation, time window, common sampling schedule and scalar comparison. It says nothing general about all Newtonian three-body dynamics.

The obstruction is an order-preservation result for a fixed scalar threshold and a common sample. It leaves open other phase encodings, nonlinear or multi-time observations, and longer intervals. The proof uses only the finite window of (12).

## 13. Numerical checks

### First return

The script `gravitational_xor_v2.py` integrates the full Jacobi equations and an additional scalar for the scaled torque integral to avoid subtracting two nearly equal angular momenta. It uses the first positive full-turn crossing and SciPy DOP853. The table uses relative and absolute tolerances 10⁻¹². Each column is the scaled outer angular momentum change.

| n | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 5 | 0.531269 | −0.998732 | −0.863933 | 0.424105 |
| 7 | 0.524059 | −0.960400 | −0.899081 | 0.471146 |
| 9 | 0.512166 | −0.941754 | −0.917417 | 0.488344 |
| Predicted limit | 0.503704 | −0.918519 | −0.918519 | 0.503704 |

The 10⁻¹⁰ runs give the same signs, with differences below 0.00006 in the scaled outputs. The script uses exact rational comparisons for the encoder and floating-point integration for the dynamics. It reads the inner angular momentum directly as well as integrating the scaled outer torque. The default run checks only the first turn and cannot certify the analytical estimates.

In the decoupled Kepler model the inner angular momentum remains exactly 5/2 for both orientations and both outer speeds. Thus the same detector gives a constant result without the interaction. The two bits produce a correlation response via their relative phase. The angular momentum partition oscillates, and the construction supplies no mechanism for applying a measured sign as the input to another operation.

### Three consecutive returns

The script `repeated_xor_v2.py` uses exact rational initialization followed by SciPy DOP853 integration of the exact Jacobi equations. Each run proceeds uninterrupted through three turns. Events on turns one and two record data without restarting or modifying the system. The script compares a direct angular momentum readout with an integrated torque readout and also records the axis comparison. The three digits in each entry denote turns 1, 2 and 3.

| Input | Original n = 5 | Original n = 7 | Original n = 9 | Joint n = 5 | Joint n = 7 | Joint n = 9 |
|---|---|---|---|---|---|---|
| 00 | 001 | 011 | 011 | 000 | 000 | 000 |
| 01 | 110 | 110 | 110 | 101 | 101 | 101 |
| 10 | 110 | 110 | 110 | 111 | 111 | 111 |
| 11 | 011 | 011 | 011 | 010 | 010 | 010 |

The companion CSV retains the original 96 samples at n = 5 and 7 with both tolerances 10⁻¹⁰ and 10⁻¹², and adds 30 samples at n = 9 with tolerance 10⁻¹². These include the two fixed-axis cases. The positive-offset fixed-axis launch duplicates the joint 11 launch by design. The direct momentum bit and torque-integral bit agree at all 126 samples. All 60 joint samples follow the recurrence and agree with their axis classifier.

The scaled second-turn values for the original n = 9 launches in input order 00, 01, 10, 11 were 0.91779, 0.95427, 1.40550 and 1.36191. The original 00 launch at n = 5 gave −0.05055. The positivity prediction in Section 9 applies for sufficiently large n.

### Fixed-axis comparison at n = 9

| Initial offset | Turn 1 | Turn 2 | Turn 3 | Momentum bits | Axis bits |
|---|---:|---:|---:|---|---|
| +K | −2.08987 | +2.00107 | −2.06402 | 010 | 010 |
| −K | −6.18224 | −2.19049 | −6.01610 | 000 | 010 |

The numerical values come from the torque integral. In the companion CSV the ‘fixed_axis’ mode holds the control at one and uses x only to select the offset sign. The second turn separates the two observables on the negative-offset trajectory. The scaled momentum difference is about 4.192, compared with the limit 2K ≈ 4.115.

The nominal turn cutoff is one at n = 5 and 7, and two at n = 9. The second n = 9 sample therefore satisfies the index restriction. There is no explicit bound on how large n must be for the asymptotic estimates to enforce a sign. The third return is exploratory at all three sizes. The reported independent barycentric check comes from Fable's review. The CSV contains Jacobi integrations only.

## 14. Reproduction and review

The accompanying archive [`Gravitational-XOR-Data.zip`](https://axionic.org/papers/data/Gravitational-XOR-Data.zip) contains the Jacobi integrators and their CSV outputs. In the reproduction directory, run the following commands with Python 3 and SciPy. The check reads the archived tables by default. Supplying a directory checks regenerated tables instead.

~~~sh
python verify.py
mkdir rerun
python gravitational_xor_v2.py > rerun/gravitational_xor_v2.csv
python repeated_xor_v2.py > rerun/repeated_xor_v2.csv
python verify.py rerun
~~~

The first table reports scaled changes in outer angular momentum. The repeated-return tables use the scaled inner offset, whose change has the opposite sign by conservation. Direct subtraction loses precision when the offset is small. The torque integral and the direct readout share a trajectory and therefore share its integration errors.

The author developed this work with ChatGPT. Claude Fable reviewed the underlying arguments and reported checks using a separate barycentric implementation. The independent implementation is absent from the archive. The combined exposition has yet to receive independent review. No claim of priority is made.
