# Does the period obstruction survive parabolic escape?

*Yes: eventual repetition persists when the third body escapes with vanishing radial speed.*

David McFadzean · Axionic Agency Lab · 2026.12.20 · Revised research draft

*Extends the [escape period bound](https://axionic.org/papers/Escape-Period-Bound.html) to parabolic escape. Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. Statement

Keep the polynomial sections and finite observation labels of the companion. Suppose the inner elements converge to a nondegenerate ellipse, the outer radius s tends to infinity, the outer specific angular momentum h is bounded and the radial speed tends to zero. Then the ordered word of accepted finite labels per oriented binary revolution is eventually constant.

As before, a fixed mesh of M rays gives an eventual period at most M when observations continue forever. General fixed polynomial sections give a uniform bound over a compact family of nondegenerate limiting data. Thus such a family cannot supply the compulsory exercise for all widths. An arbitrarily eccentric outer body that repeatedly returns to finite radius is outside this statement. The proof requires eventual escape.

The positive-speed argument used a recurrence with errors of order 1/k. At zero asymptotic speed the natural small variable decays like the inverse cube root of k. Merely replacing the old variable would lose the polynomial lower bound. We instead use the fourth-order contact of the new map with the identity.

## 2. Compactification and return map

Let μ be the outer gravitational parameter. Dipole cancellation and bounded binary separation give radial acceleration

$$
\ddot s=-\mu/s^2+h^2/s^3+O(s^{-4}).
$$

The radial acceleration is eventually negative, so the radial speed is eventually decreasing; since the radial speed tends to zero, it is eventually positive and s can serve as an independent variable. Integrating the derivative of its squared speed from infinity gives

$$
\dot s^2=2\mu/s+O(s^{-2}).
$$

The outer angle α and h converge since their rates are respectively O(s⁻²) and O(s⁻³), integrable with this radial speed. Set

$$
u=s^{-1/2},\quad w=\dot s/u,\quad w_{\ast}=\sqrt{2\mu}.
$$

Then w differs from its limit by O(u²). In a local angle chart the physical outer variables are

$$
R=n(\alpha)/u^2,\qquad V=uw n(\alpha)+hu^2 n_\perp(\alpha).
$$

The vector field extends analytically as in the companion. In particular

$$
\dot u=-wu^4/2,\qquad
\dot w=u^3(w^2/2-\mu)+h^2u^5+O(u^7),\qquad
\dot\alpha=hu^4,\quad \dot h=O(u^6).
$$

The binary perturbation is O(u⁶). Use a binary reference ray transverse to the limiting ellipse and let y denote all other coordinates on the ray, starting with w. Write P for the unperturbed binary period at those binary coordinates. The one-turn map has analytic form

$$
u'=u-u^4 a(u,y),\qquad y'=y+u^3 B(u,y).
$$

Here primes denote the next revolution. Analytic dependence over a bounded turn at each fixed limit gives

$$
a(0,y)=Pw/2,\qquad B(0,y)=(P(w^2/2-\mu),0,\ldots,0).
$$

Indeed the angular change starts at order four and the inner return differs from the Kepler identity by order six. At the limiting point (0,y*) write a₀ for half the product of the limiting period and the positive limiting scaled radial speed. Then

$$
B(0,y_{\ast})=0,\qquad L=\partial_y B(0,y_{\ast})=\mathrm{diag}(2a_0,0,\ldots,0).
$$

The derivative of P contributes zero because the radial factor vanishes. The full displacement has Taylor order at least four in the centred variables. Successive differences of the inverse cube of u tend to 3a₀. Thus

$$
u_k\sim (3a_0 k)^{-1/3},\qquad y_k-y_{\ast}=O(u_k).
$$

For the last estimate sum the angular and remaining O(u⁴) increments to infinity and use the radial estimate for w.

## 3. Expansion with an expanding radial direction

Construct vector polynomials Pₘ in u, unrelated to the binary period, starting with P₀ = y*. Write the invariance residual as

$$
\mathcal R\lbrack P\rbrack(u)=P(u)+u^3B(u,P(u))-P(u-u^4 a(u,P(u))).
$$

The constant polynomial has residual O(u⁴). If the residual of Pₘ starts with c times the power m+4, adding a term d times the power m+1 changes that coefficient to

$$
c+(L+(m+1)a_0\mathrm{Id})d.
$$

The matrix is invertible at every order. This gives a consistent formal series and residual O(u^{m+4}) at each degree m. No convergence of the series is asserted.

To relate these jets to the actual orbit, set Eₖ = yₖ−Pₘ(uₖ) for fixed m. Taylor expansion, using the established O(u) proximity of both arguments to the limit, gives

$$
E_{k+1}=A_k E_k+O(u_k^{m+4}),\qquad
A_k=\mathrm{Id}+u_k^3 L+O(u_k^4).
$$

The dependence of the next u on y contributes only order four. Since L is diagonal positive semidefinite in these coordinates, the smallest singular value of Aₖ is at least 1−C uₖ⁴ for all late k. The norms of all backward products are uniformly bounded because the fourth powers are summable. Iterate backward from a remote index, using E tending to zero. The terminal term disappears and

$$
|E_k|\le C_m\sum_{j\ge k}u_j^{m+4}=O(u_k^{m+1}).
$$

This supplies the required all-orders expansion. A forward Grönwall bound would have introduced a spurious power loss.

## 4. Signs and moving sections

Use the companion's ideal I of flat analytic germs and the filtered representation in its equation (2). Since the displacement has order four, the difference of a degree-d germ and its pullback has order at least d+3. For the scaled generating vector the new exponent in each difference entry is

$$
\max(0,d_i+3-d_j)+d_j-d_i=\max(3,d_j-d_i).
$$

Consecutive ratios of u also differ from one by O(u³). Thus the scaled recurrence is identity plus O(u³), hence identity plus O(1/k). A nonzero late vector would have a polynomial lower bound, contradicting flatness to every order. Every analytic germ therefore has eventual constant sign, including possible eventual exact zero.

For the moving-section argument the same statement must survive each finite lift. Write y = Pᵣ(u)+u^{r+1}v. The residual calculation gives an analytic lifted map

$$
v'=v+u^3\big[c+(L+(r+1)a_0\mathrm{Id})v\big]+O(u^4).
$$

Here c is the order r+4 residual coefficient. The bracket vanishes at the limiting v by the next coefficient equation. Consequently the lifted displacement has order at least four in the variables centred at the lifted limit. The lifted orbit has a full expansion and O(u) distance to that limit by Section 3. The flat-ideal argument applies again.

After multiplying polynomial tests by positive powers of u, their dependence on the turn angle and initial ray state is analytic. The remaining steps are the companion’s Sections 4–6. Flat restrictions vanish identically on late turns by finite generation and Krull intersection. For the other restrictions take the common finite lift, divide out each leading power and apply Weierstrass preparation, division and real quantifier elimination near the finitely many limiting zeros. The lifted signs fix all ordered root and guard decisions. The local differential-equation zero bound on compact limiting families uses only analyticity and therefore carries over.

## 5. Scope and status

The delicate points are the scaled radial equation and the order of the return displacement at the boundary: the absence of an order-three off-diagonal derivative, the sign of the backward product estimate, and the order-four contact after an arbitrary finite lift. No argument assumes a uniform time to enter the asymptotic regime. The main distinction for the research program is between a body that escapes once at zero limiting speed and one that returns infinitely often. Only the former is addressed here.

Developed with ChatGPT. Claude Fable reviewed the compactified radial equation, the order-four return displacement, the backward product estimate and the lifted contact, and reported independent symbolic and numerical probes of the expansion and of the parabolic Kepler asymptotics. This was an AI proof review, without formal verification or external peer review. This note depends on the companion proof and has no separate numerical certification; the companion checkers are archived at [WGUC-3P-Data.zip](https://axionic.org/papers/data/WGUC-3P-Data.zip).
