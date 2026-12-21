# Eventual repetition of observations on an escaping binary

*When the third body escapes with positive radial speed, the observed word per binary revolution is eventually constant.*

David McFadzean · Axionic Agency Lab · 2026.12.20 · Revised research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) and the [two-bit construction](https://axionic.org/papers/Angular-Two-Bit.html). Extended to parabolic escape in the [parabolic extension](https://axionic.org/papers/Parabolic-Escape-Extension.html).*

## 1. Proposed obstruction

Consider planar three-body motion in Jacobi coordinates. Suppose a binary tends in elements to a nondegenerate elliptic Kepler orbit with nonzero angular momentum, the third body recedes to infinity with limiting positive radial speed, and the outer direction and angular momentum converge. The hypotheses hold for the explicit launches in the companion construction. For the angular momentum assertion use the outer monopole remainder of order s⁻⁴ at distance s, whose torque is integrable when s grows linearly.

Fix the finite polynomial sections, semialgebraic guards and observation interface of WGUC-3P. The claim concerns an infinite run with a fixed finite tape budget. Its finite control and scanned symbol at accepted events are eventually periodic with period at most the eventual number of raw crossing opportunities per binary revolution. More precisely, the ordered word of accepted control and symbol pairs per revolution is eventually constant, with a nonempty word if infinitely many events are required. Physical times need not repeat. The claim permits poles of the register readout.

For a fixed mesh of M oriented binary rays, the period is at most M, uniformly over all such escape orbits. For general fixed polynomial sections there is also a common bound when the limiting data stay in a compact family of the nondegenerate parameters below. This latter qualification matters if the limiting binary becomes arbitrarily eccentric or its scale degenerates. No conclusion is drawn for infinitely returning outer bodies, parabolic escape, general bounded motion or WGUC-3P as a whole.

## 2. Analytic return near infinity

Use u equal to inverse outer radius, direction angle α in a local chart, radial speed w and outer specific angular momentum h. In these coordinates the physical outer position and velocity are

$$
R=n(\alpha)/u,\qquad V=w n(\alpha)+hu n_\perp(\alpha).
$$

For u positive near zero the Newtonian vector field admits analytic extension through zero on a neighborhood of the limiting binary orbit. Indeed a term B(R+c x) with B(z) = z/|z|³ becomes

$$
u^2(n+cu x)(1+2cu n\cdot x+c^2u^2|x|^2)^{-3/2}.
$$

The weighted outer dipole cancels in Jacobi coordinates. The outer acceleration is the central term plus O(u⁴), and the binary perturbation is O(u³). Hence

$$
\dot u=-wu^2,\quad \dot\alpha=hu^2,\quad
\dot w=-\mu u^2+h^2u^3+O(u^4),\quad
\dot h=O(u^3).
$$

Take a reference binary ray, at large times transverse with strictly monotone binary angle. Use the sign of the limiting angular momentum to orient it. Denote by y the other coordinates there, including the binary radius and velocities. At u = 0 the unperturbed binary makes a full Kepler turn, giving the identity map on the ray. Analytic dependence of the finite-time flow and transversality give the analytic one-turn map near the limiting point,

$$
F(u,y)=(u-u^2 a(u,y),\ y+u^2 b(u,y)),\qquad a(0,y_{\ast})>0. \qquad (1)
$$

Indeed the first coefficient at zero is w times the binary period. Changes of outer variables start at second order, and the binary state at its next ray differs from its unperturbed return by O(u³). Local invertibility follows from the identity derivative. In what follows zₖ denotes the states at that ray, tending to (0,y*).

## 3. An analytic sign lemma

**Lemma.** Along a converging orbit of (1) with positive u, every real analytic germ at the limiting point has eventually constant sign, allowing eventual exact zero.

**Expansion.** Reciprocals of u have successive differences tending to a positive constant, so uₖ is comparable to 1/k. For every m there is a polynomial P of degree at most m such that

$$
y_k=P(u_k)+O(u_k^{m+1}).
$$

For m = 0 sum the O(u²) increments to infinity. Suppose P works through degree m. For the error y−P(u) its increment is

$$
u^2 b(u,y)-[P(u-u^2 a(u,y))-P(u)].
$$

This is u² times an analytic function. Substituting P(u) for y changes the increment by O(u^{m+3}). Expand through degree m+2. No nonzero term of degree r below m+2 can lead, since summing that term to infinity gives a nonzero leading error of order u^{r−1}, contradicting the assumed O(u^{m+1}). This tail comparison follows from uₖ asymptotic to 1/(a(0,y*) k), component by component. Subtracting an appropriate vector multiple of u^{m+1} from the error cancels the degree m+2 increment, since the difference of successive powers has leading coefficient −(m+1)a(0,y*). Summing the remaining increments gives the next order. Thus every analytic germ on the sequence has an expansion to all finite orders. Only a germ flat on the sequence could still change sign indefinitely.

**Flat implies eventual zero.** Work in the Noetherian local ring of real analytic germs, with maximal ideal m. Let I consist of germs whose evaluations on zₖ are O(uₖ^j) for every j. This ideal is preserved by pullback T by F since successive scales are comparable. For a nonzero analytic germ write ord for its first nonzero Taylor degree at the limit. If I is zero we are done. Choose finitely many nonzero germs gᵢ in I whose initial homogeneous forms generate the ideal of all such initial forms in the polynomial ring. Write dᵢ for their degrees. These choices are possible by the Hilbert basis theorem.

We need a filtered representation. If g in I has order at least r, then

$$
g=\sum_i c_i g_i,\qquad \mathrm{ord}c_i\ge\max(0,r-d_i). \qquad (2)
$$

To see this, cancel its lowest homogeneous term with homogeneous polynomial multiples of the selected forms. Iterate to any finite order. The remainder is then in an arbitrarily high power of m. The ideal generated by the products of gᵢ with the indicated powers of m is closed in the m-adic topology by Krull intersection on its quotient [1]. This gives (2) without assuming convergence of the formal cancellation series.

Because F is tangent to the identity, Tgᵢ−gᵢ has order at least dᵢ+1 and belongs to I. Apply (2) to each difference. In the scaled vector

$$
q_{i,k}=g_i(z_k)/u_k^{d_i}
$$

the resulting recurrence is

$$
q_{k+1}=(\mathrm{Id}+O(u_k))q_k .
$$

Indeed distance to the limiting point is O(uₖ), so the coefficient multiplying the jth component of a difference row is of order at most a constant times

$$
u_k^{\max(0,d_i+1-d_j)+d_j-d_i}=O(u_k).
$$

The exponent in this bound is max(1, dⱼ − dᵢ). The ratios of consecutive scales contribute diagonal factors 1+O(uₖ). A nonzero sufficiently late vector would have norm bounded below by a positive constant times a negative power of k, by multiplying the lower factors 1−C/k. Flatness contradicts this. Thus qₖ is eventually zero. Formula (2) gives eventual zero for each fixed germ in I. This proves the lemma.

For a fixed mesh the rest is immediate. The state at each ray is analytic in the initial ray coordinates after compactification. Multiply each polynomial test by a sufficient positive power of u to remove poles. The sign lemma fixes every guard and finite label at every ray eventually. Rational register tests with denominators can likewise be reduced to polynomial signs. One may stop here for the mesh result.

## 4. Moving sections, including degenerate limiting zeros

Parametrize one turn by angular displacement t from the reference ray, taking the interval half open at its right endpoint. Solutions in these coordinates are jointly analytic near the compact parameter interval and limiting initial data. Every polynomial section becomes an analytic function G(t,z) after clearing a positive power of the instantaneous inverse radius. Positive orientation is the sign of the derivative in the increasing parameter at a zero. Similarly clear all guard and control tests. The following argument also handles sections that vanish identically on the limiting Kepler revolution.

Use the formal expansion of y in Section 3, first substituting into G. Coefficients in the resulting series in u are analytic functions of t. If all vanish identically, every t-derivative of G at t = 0 is a flat germ along the sequence, hence eventually zero separately. The ideal of these derivatives has a finite generating sublist. In the joint local ring at (0,z*) the series G belongs to the extension of that finite ideal, since every truncation in t does and Krull intersection applies modulo the ideal. Thus G vanishes identically near t = 0 for every sufficiently late turn. Analytic continuation gives the whole turn. There are then no transverse crossings of this component.

Otherwise let r be the first nonzero coefficient degree. Write

$$
y=P_r(u)+u^{r+1}v
$$

using the expansion through r. Along the sequence v tends to the next coefficient v*. The lifted orbit in (u,v) also has the sign property for analytic germs.

Indeed the increment of y−Pᵣ(u), evaluated at y = Pᵣ(u), starts in order r+2 by the expansion proof. Its change on adding the v term is divisible by u^{r+3}. Division by the next u to power r+1 therefore gives an analytic lifted map with

$$
v'=v+u(c+(r+1)a(0,y_{\ast})v)+O(u^2).
$$

The coefficient at v* vanishes by the choice of the next expansion coefficient, or by convergence and divergence of the harmonic series. Thus the derivative of the lifted map at (0,v*) is the identity. The lifted sequence has expansions of all orders by division and is O(u) from its limit. The flat-ideal proof in Section 3 applies verbatim with those properties.

After substitution divide G by u to power r. The quotient is analytic, with nonidentically zero limiting function on the compact angular interval. Cover its finitely many limiting zeros by disjoint small intervals, treating endpoints on extended charts. Away from these intervals there are eventually no roots. At a zero, Weierstrass preparation gives a monic polynomial in the local angle variable with analytic parameter coefficients and a unit of fixed sign. Divide each other analytic test by this polynomial using Weierstrass division. On its roots the remainders suffice. Orientation is decided by the unit sign and polynomial derivative. Whether precisely a given ordered list of accepted labels occurs is a real polynomial condition with quantifiers over the roots, including interval membership and absence of intervening accepted roots. Real closed field quantifier elimination makes it a finite Boolean combination of signs of analytic parameter germs. The lifted lemma fixes these signs eventually.

For several components take a single lift at the maximum finite leading degree, dividing each component by its own power. The same divisibility and limiting-function argument applies. Use intervals around the union of limiting zeros, and compare all component root positions in the same quantified formula. Components with identically flat restriction were discarded first. Disjoint eligibility avoids ambiguous simultaneous observations. Thus each sufficiently late turn has the same ordered list, even if the guard was designed to select very sparse events. An infinite sequence of required observations forces the list to be nonempty.

## 5. A uniform bound on compact limiting families

Here is a local argument avoiding any uniformity in the lifted orders r. For an analytic family G(t,z), the ideal of all its successive t-derivatives, including G, is finitely generated at each point. Consequently locally for some m ≥ 1,

$$
\partial_t^m G=\sum_{j=0}^{m-1} a_j(t,z)\partial_t^j G
$$

with bounded analytic coefficients on a smaller box. On a closed subinterval of length δ inside the box, m distinct zeros force every derivative below order m to have a zero, by Rolle. Its supremum norm is then at most δ to the power m−j times the order-m norm. Take δ so small that the sum of those factors times the respective coefficient bounds is below one. The function must vanish identically on the interval. Thus at most m−1 distinct zeros occur there unless the section is identically zero, which contributes no transverse events.

Use a finite cover of each limiting turn and its neighboring data by such small boxes, then compactness of the limiting parameter family. Summing the resulting finite bounds over boxes and components gives a common upper bound M for the eventual number of accepted events per revolution. No uniform bound on the onset time is needed.

## 6. Consequence for the compulsory exercise

The label consisting only of control and scanned symbol already includes exactly one occurrence of Carry scanning the right blank per complete n-bit cycle. Consecutive occurrences are separated by

$$
L_n=4\cdot 2^n-2
$$

observations. Consequently every eventual period of this label word is a positive multiple of Lₙ. Sections 3–5 require Lₙ ≤ M. This argument never needs to bound hidden registers or distinguish rounded tape values.

For the 32-ray grid a four-bit period of 62 is impossible on any orbit satisfying the escape hypotheses. A three-bit period of 30 is within that crude bound. The particular two-bit guard only admits fourteen rays per late turn and so cannot supply even the three-bit trace. The compact-family result allows general fixed polynomial event rules. It leaves open families with degenerating limiting data, other types of escape and recurrent outer encounters.

## Sources and status

1. [Stacks Project, Krull intersection](https://stacks.math.columbia.edu/tag/00IP). The ring inputs also use the standard Noetherianity of convergent power series, via Weierstrass division.
2. [Encyclopedia of Mathematics, Weierstrass theorem](https://encyclopediaofmath.org/wiki/Weierstrass_theorem). Preparation and division are used locally with real analytic coefficients.
3. The real closed field step uses the standard Tarski–Seidenberg theorem. Only finite polynomial sign conditions are eliminated after preparation.

Developed with ChatGPT. Claude Fable reviewed the fixed mesh argument and the moving-section extension. This was an AI proof review, without formal verification. The finite checker for the companion construction does not verify this argument. No claim of priority is made. The companion checkers are archived at [WGUC-3P-Data.zip](https://axionic.org/papers/data/WGUC-3P-Data.zip).
