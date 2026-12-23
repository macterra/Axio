# A gravitational zero branch with a guarded decrement

*A race between the binary period and an outer crossing implements a guarded zero test and decrement.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Builds on [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html); extended to a whole trace in [permanent restoration](https://axionic.org/papers/Permanent-Restoration.html). Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. One logical operation

Use the same binary encoding and two polynomial readers as in [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html). With a common outer launch for every pair of input integers, one fixed guarded successor implements

$$
(a,b)\longmapsto
\begin{cases}
(0,b),\quad Z & a=0,\\
(a-1,b),\quad P & a>0 .
\end{cases}
$$

Z and P are distinct control labels. The observer uses only an outer position inequality to decide eligibility at a binary crossing. It reads the control label from the outer position alone. The first eligible return occurs after one revolution for a positive input and after two for zero. The integer b may range independently over the full capacity. All comparisons are strict, uniformly for 0 ≤ a,b ≤ C ≤ √S and all sufficiently large integers S.

The mechanism is a race between the binary return and an outer crossing. The initial a changes the binary period. On either input the actual tide first decrements, then increments the first register. When a = 0 the intermediate signed value near −1 is never a logical observation. The guard makes the two continuations logically different. No claim is made that the zero test reverses the physical force, that a general controller can use the label, or that a second invocation follows.

## 2. Outer launch and fixed observer

Retain η = 1/S, δ = η³, Y = R/S. Let

$$
T=2\pi,\qquad c=6156618/10^7,\qquad p=-17740982/10^7 .
$$

Choose a rational approximation u to −cT within S⁻⁵ using rational bounds on π. Set

$$
Y(0)=(u-12\delta,p),\qquad \dot Y(0)=(c,0).
$$

The limiting line is L(t) = (c(t−T),p). It is the additional line in the certificate for [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html). The change of line by O(δ) has a vanishing effect on the scaled eccentricity integrals. Thus the two raw readings after launch are within 1/4 of (a−1,b) and (a,b), respectively, including when a = 0. Global collision freedom follows from that paper's escape argument.

At the ascending positive horizontal binary ray require the extra open guard

$$
\tilde R_1>0 .
$$

The launch is a separately read initial state with negative first outer coordinate. At the accepted successor output Z when the first outer coordinate exceeds the negative of the second, and P when it is smaller. All the tests use rational polynomials in the physical state. The only candidate crossings requiring inspection are the first two. The angle speed bounds and the certified strict signs suffice to isolate the first eligible one.

## 3. The race margin

Write t₁ for the first raw return in auxiliary units. We need accuracy o(δ) in time, since the physical first outer coordinate is Y₁/δ. There are separate contributions from the initial binary energy, the tide and the acceleration of the third body.

In the absence of the tide, the semimajor axis of the initial orbit is

$$
(2/|x(0)|-|v(0)|^2)^{-1}=1+(5/2)a\delta+O((1+C)^2\delta^2).
$$

Kepler's period on an ellipse gives the time between successive positive ray crossings even away from periapsis. The period shift is (15π/2)aδ to first order. The initial radial velocity encoding b has no linear energy term.

Let τ denote the first variation of the return time due solely to the forcing H(L)x* at zero initial element variation. Then

$$
t_1=T+\delta[(15\pi/2)a+\tau]+O(\delta\eta^2+(1+C)^2\delta^2).
$$

For justification, replace the exact tide along the solution by δ H(L(t))x. Section 3 of [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) bounds the difference by O(δη²+δ²) on the fixed time interval, including the O(δ) outer line perturbation. The trajectory and transverse time errors have this same order. The remaining smooth nonautonomous equation has a twice continuously differentiable return time near the reference initial condition and zero forcing parameter by smooth dependence and transversality. Taylor expansion in both the initial velocity displacement and this parameter gives the stated uniform remainder. This also rules out a surviving first-order mixed term.

Integrating the scaled outer equation twice gives

$$
Y_1(t_1)=u-12\delta+ct_1+\delta D_x+O(\delta\eta^2+(1+C)\delta^2),\qquad
D_x=-2\int_0^T (T-t)L_1(t)|L(t)|^{-3}dt .
$$

Here the symmetric sum in the acceleration removes the term linear in η. The time change in the integral and the outer trajectory perturbation contribute only to the remainder. Combining and rescaling,

$$
\tilde R_1(t_1)=-12+(15\pi c/2)a+K+o(1),\qquad K=c\tau+D_x .
$$

The remainder tends to zero uniformly since (1+C)²δ tends to zero. In particular the approximation to π costs at most S⁻² after amplification.

## 4. Verifying the bias

On the reference turn use the anomaly, x\*, r\*, g, t of [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) with m = 0 and k = 4/5. Write h and z for the first variations of l and e at fixed polar angle due only to the forcing, both initially zero. With anomaly as the reference parametrization,

$$
h'=r_{\ast}(x_{\ast}\times g),\qquad
z'=-kr_{\ast}Jg-(x_{\ast}\times g)Jx_{\ast}' .
$$

They are obtained directly from the exact element derivatives since the unforced elements are constant. The polar time weight at unit direction n is l³/(1+e·n)². Its logarithmic variation at fixed angle is 3h/k−2z·x*/k² since 1+e·n = k²/r* on the reference ellipse. Therefore

$$
\tau=\int_0^{2\pi} r_{\ast}\left(3h/k-2z\cdot x_{\ast}/k^2\right)dq .
$$

The companion certify_race.py subdivides the anomaly into 4096 closed intervals. Each interval box encloses the derivative ranges for h and z by direct substitution. The previous endpoint box plus the derivative box times [0,step] encloses each running integral throughout the subinterval. Using those boxes in the time integral includes the within-panel variation. The outer integral is enclosed directly with dt = r* dq. With outward rounding the reported bounds imply

$$
4.69\lt K<4.80,\qquad 14.50<15\pi c/2<14.51 .
$$

The script asserts the weaker sufficient inequalities 3 < K < 7 and gain above 14. At zero the first sign is negative. At every positive integer it is positive. The second raw return has Y₁ tending to cT > 3.8, and Y₂ tending to p. Thus it always passes and yields Z if selected. At a selected first return Y₁ is positive and uniformly o(1) in scaled Y units, hence smaller than −Y₂. This gives P and proves the claim.

## 5. Interpretation and limitations

The branch uses the orbital energy already present in the first input encoding. Replacing the binary by the same reference ellipse at every launch would remove the input-dependent timing. Suppressing the interaction alone leaves a period difference, so the timing discrimination alone is not evidence of a tidal computation. Suppressing the tide destroys the required positive-input register decrement. The guard is part of the operation. Sampling every raw return would fail at zero.

The proof is a single-instruction test under the observation rules of WGUC-3P. A successor with the correct integer labels need not have the physical phase or outer trajectory required for another instruction. Section 6 of the original [Two-Register-Rewrite](https://axionic.org/papers/Two-Register-Rewrite.html) allows some recodings in separate initial-value problems. It gives no license to replace a body here.

The interval certificate for the bias and gain is archived at [WGUC-Register-Data.zip](https://axionic.org/papers/data/WGUC-Register-Data.zip); run `python3 certify_race.py` in the New directory and compare with race.txt.

Developed with ChatGPT. The energy derivative, the time-weight variation, the outer acceleration term and the race margins received AI proof review by Claude Fable, including an independent computation of the constants (K = 4.7448, gain 14.5062) and an independent barycentric integration reproducing every accept, reject and control decision. This is not formal verification or external peer review.
