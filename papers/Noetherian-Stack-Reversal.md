# A Noetherian obstruction to stack reversal under analytic dynamics

*Runs of consecutive base-b pushes cannot be reversed into consecutive pops above a bounded height.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.19 · Revised research draft

*Noetherian series, part 1 of 5: **Stack reversal** · [Block obstruction](https://axionic.org/papers/Noetherian-Block-Obstruction.html) · [Register drift](https://axionic.org/papers/Noetherian-Register-Drift.html) · [Quadratic cost](https://axionic.org/papers/Quadratic-Stack-Cost.html) · [Absolute bound](https://axionic.org/papers/Noetherian-Absolute-Reversal.html). Companion to the [GUC specification](https://axionic.org/papers/GUC-Specification.html).*

## Abstract

Consider an invertible real-analytic update on a compact real-analytic manifold. Read an integer stack register by rounding a fixed quotient of two globally analytic functions. We prove a bound on the height of a reversal from base-b pushes to base-b pops, provided the run contains a fixed number of consecutive operations on each side. The window length and height bound depend only on the system and the coding conventions. The denominator may approach zero arbitrarily closely. The proof uses finite generation twice, first for the defects of the push law and then for products of denominators. An explicit example with two selectable readouts realizes arbitrarily long reversals of a repeated digit. The obstruction applies to one architecture proposed for gravitational computation. The general gravitational universality conjecture remains open.

## 1. The question

An integer stack stores its top digit in the least significant position. Pushing digit d and popping it enact the two operations

$$
a\longmapsto ba+d,\qquad
a\longmapsto (a-d)/b .
$$

Here b is a fixed integer at least two, and a nonempty stack uses digits from 1 through b−1. A pop uses the actual top digit. Even the test consisting of N copies of one digit pushed onto an empty stack and then popped requires a change from geometric growth to geometric decay. At the reversal the integer is at least b to the power N−1.

The interface in [GUC-3P, Sections 3, 5 and 7](https://axionic.org/papers/GUC-Specification.html) allows a rational-function register with a fixed absolute error in register units. It permits the physical precision required to read the register to increase without bound. A compact set on which the denominator stays away from zero cannot store arbitrarily high integers. The question here concerns the remaining case, where that denominator can tend to zero and the numerator can vanish at the same limit point.

Our assumption of one update per operation concerns the observed return map. Physical time between successive updates can vary. The physical state may contain control, history, a second stack or any other finite-dimensional information.

## 2. Statement

Let X be a compact real-analytic manifold without boundary. Let F be a real-analytic diffeomorphism of X onto itself, with analytic inverse. Let P and Q be globally defined real-valued analytic functions on X. The readout is the single fixed quotient

$$
f=P/Q
$$

wherever Q is nonzero. At a valid observation the recorded integer a satisfies

$$
|f-a|\le\eta
$$

for a fixed finite nonnegative error allowance. GUC-3P uses strict error less than one quarter. We need only bounded error. No validity condition is imposed away from the particular finite segment under consideration.

**Theorem 1 (bounded reversal height).** Fix a real number b greater than one and a finite nonnegative digit bound D. There exist an integer m at least one and a finite constant K, depending only on X, F, P, Q, b, D and the error allowance, with the following property.

For a point x write

$$
x_j=F^j x,\qquad f_j=f(x_j).
$$

Assume Q is nonzero at every index from −m through m and real numbers a with those indices satisfy

$$
\begin{aligned}
|f_j-a_j|&\le\eta &&(-m\le j\le m),\\
|a_{j+1}-ba_j|&\le D &&(-m\le j<0),\\
|a_j-ba_{j+1}|&\le D &&(0\le j\lt m). \qquad (1)
\end{aligned}
$$

Then

$$
|a_0|\le K.
$$

In particular the theorem does not require exact digits, a rational launch, a positive-volume encoding set, uniform separation from poles, or a Hamiltonian update. Index zero denotes the reversal state. Negative indices refer to the already executed pushes. No physical computation backwards in time is required.

**Corollary 2.** No system satisfying these hypotheses can execute arbitrarily many consecutive base-b pushes immediately followed by equally many consecutive pops of the resulting stack, with the same register read at each operation. For an integer base and positive digits, take D equal to b−1. For N at least m, the central window satisfies (1), while the peak is at least

$$
1+b+\cdots+b^{N-1}=\frac{b^N-1}{b-1}.
$$

This contradicts the fixed bound for large N. The same conclusion holds if the physical launch varies with N. A stack implementation only needs to pass this particular test if its claimed operating domain includes such runs.

## 3. The algebraic input

Write

$$
\mathcal A=C^\omega(X),\qquad T h=h\circ F .
$$

The global ring is Noetherian by the compact real-analytic manifold result stated in Ruiz [1, Section 2, opening paragraph], attributed there to Frisch. The map T is a ring automorphism. We use global identities in this ring. Local Noetherianity at a single point would not justify the uniform estimates below.

**Lemma 3 (one-sided ideal invariance).** If an ideal I of a Noetherian ring satisfies

$$
T I\subseteq I
$$

for a ring automorphism T, then equality holds. The same assertion holds with T replaced by its inverse.

**Proof.** The ascending chain

$$
I\subseteq T^{-1}I\subseteq T^{-2}I\subseteq\cdots
$$

stabilizes. Apply a power of T to an equality of adjacent terms to get the claim. ∎

Two elementary consequences will be useful. An ideal generated by a family has a finite generating subfamily, since each member of a finite generating set uses only finitely many of the original generators. If a finite family of functions lies in an ideal generated by a finite list of analytic functions, then on X the maximum absolute value in the first family is at most a fixed constant times the maximum absolute value in the generating list. Indeed the finitely many analytic coefficients in the representations are bounded on X. We take maxima of values at the same point, rather than suprema of the generators over X.

## 4. Two fixed windows

Use function notation

$$
P_j=T^jP,\qquad Q_j=T^jQ .
$$

For integers i less than j define two global analytic functions

$$
H_{ij}=P_jQ_i-b^{j-i}P_iQ_j,\qquad
G_{ij}=Q_iQ_j .
$$

At a point where the two readings are defined,

$$
H_{ij}(x)=G_{ij}(x)(f_j-b^{j-i}f_i). \qquad (2)
$$

Both families shift their two indices together under T. Consider the ideals

$$
\mathcal I=\langle H_{ij}:i\lt j\le0\rangle,\qquad
\mathcal J=\langle G_{ij}:0\le i\lt j\rangle.
$$

The first is mapped into itself by the backward shift. The second is mapped into itself by the forward shift. Lemma 3 gives invariance under both shifts for each ideal. In particular every defect H with arbitrary ordered indices belongs to the first ideal, and every denominator product G with arbitrary ordered indices belongs to the second. For any given pair, shift both indices until they are on the defining side and then use invariance.

Choose nonempty finite generating subfamilies indexed by

$$
\mathcal P\subset\lbrace(i,j):i\lt j\le0\rbrace,\qquad
\mathcal S\subset\lbrace(i,j):0\le i\lt j\rbrace.
$$

If an ideal is zero, any one of its displayed zero generators suffices. If the denominator-product ideal is zero, no valid segment exists because the product at indices zero and one would have to vanish. Take m large enough to contain all these indices in the window from −m through m. All choices are made before choosing the orbit segment.

By finite generation and compactness there are finite constants at least one such that, pointwise on X,

$$
\begin{aligned}
\max_{(i,j)\in\mathcal S}|H_{ij}(x)|
&\le C_H\max_{(i,j)\in\mathcal P}|H_{ij}(x)|,\\
\max_{(i,j)\in\mathcal P}|G_{ij}(x)|
&\le C_G\max_{(i,j)\in\mathcal S}|G_{ij}(x)|. \qquad (3)
\end{aligned}
$$

The two estimates run in opposite directions. The first transports the push defect into the pop window. The second bounds the factors lost when clearing denominators.

## 5. Proof of Theorem 1

For a valid segment define

$$
D_{\ast}=D+(1+b)\eta,\qquad
C_m=D_{\ast}\frac{b^m-1}{b-1}.
$$

The triangle inequality turns (1) into the same one-step growth and decay bounds on f with D replaced by the enlarged constant. Iterating the push bound gives

$$
|f_j-b^{j-i}f_i|\le C_m
\qquad(-m\le i\lt j\le0).
$$

At the past pairs, (2) gives

$$
\max_{\mathcal P}|H_{ij}(x)|\le C_m\max_{\mathcal P}|G_{ij}(x)|.
$$

Apply the first line of (3) before this inequality and the second line afterwards to obtain

$$
\max_{\mathcal S}|H_{ij}(x)|
\le C_H C_m C_G\max_{\mathcal S}|G_{ij}(x)|. \qquad (4)
$$

Choose a pair (i,j) in the finite future list attaining the maximum **denominator product** on the right. At this pair the product is nonzero. Divide (4) using (2) to obtain

$$
|f_j-b^{j-i}f_i|\le C_H C_m C_G. \qquad (5)
$$

The pair can depend on x. There is no division by a product at a different time pair.

The pop bound, applied from index zero, also gives

$$
f_k=b^{-k}f_0+e_k,\qquad
|e_k|\le D_{\ast}\sum_{\ell=1}^k b^{-\ell}\le D_{\ast} /(b-1)
\qquad(0\le k\le m).
$$

Substitution into (5) gives

$$
\left|b^{-j}-b^{j-2i}\right||f_0|
\le C_H C_m C_G+(1+b^m)D_{\ast} /(b-1).
$$

For every allowed future pair,

$$
\left|b^{-j}-b^{j-2i}\right|
=b^{-j}\left(b^{2(j-i)}-1\right)
\ge b^{-m}(b^2-1)>0.
$$

We can therefore take

$$
K=\eta+
\frac{b^m}{b^2-1}
\left(C_H C_m C_G+\frac{(1+b^m)D_{\ast}}{b-1}\right).
$$

This bound is finite and independent of the orbit. The argument establishes existence of m and the coefficient bounds. It does not provide an algorithm for extracting them from arbitrary analytic input. ∎

## 6. Sharpness test with two readouts

The following example defeats the reversal conclusion when the decoder can switch between two quotients. It tests a single repeated digit. It provides no general stack operations.

Take the compact analytic manifold

$$
X=\mathbb{RP}^1\times\mathbb{RP}^1 .
$$

In finite affine coordinates use the diffeomorphism

$$
F(x,y)=(bx,y/b).
$$

Both factors extend to projective linear automorphisms. For a positive integer N take the rational launch

$$
(x_0,y_0)=(1,b^{2N}).
$$

In this section only, the index counts from launch. At step t the finite positive coordinates are

$$
x_t=b^t,\qquad y_t=b^{2N-t}.
$$

Use the following strict selection rule and readouts,

$$
x\lt by:\quad f^{(1)}(x,y)=\frac{x-1}{b-1},\qquad
x>by:\quad f^{(2)}(x,y)=\frac{y-1}{b-1}.
$$

The ratio of x to y is an even integer power of b, so neither strict test encounters equality. The first layout applies through the peak and the second afterwards. For all integer times from zero through twice N, the selected value is exactly

$$
\frac{b^{\min(t,2N-t)}-1}{b-1}.
$$

This is the code of a stack of digit ones of the appropriate depth.

To see that both formulas are quotients of global analytic functions, take homogeneous coordinates [u:v] with affine coordinate u/v. Define

$$
A=\frac{uv}{u^2+v^2},\qquad B=\frac{v^2}{u^2+v^2}.
$$

These are globally analytic, homogeneous of degree zero, and the corresponding readout is

$$
\frac{A-B}{(b-1)B}.
$$

On the finite chart both B factors are positive. The selection inequality can be written using their cross products, giving strict semialgebraic tests there. The phase space can equivalently be embedded as a product of circles using the coordinates (2A,2B−1) on each factor. In that embedding the selectors and readouts use rational coefficients for integer b. The example reserves a second coordinate for the future descending values. It shows why one cannot simply assert the same obstruction for all finite layout choices.

## 7. What this excludes in gravitational computation

The proof applies if all tested operation states are represented on one compact analytic manifold with a single global analytic diffeomorphism giving the observed update, and one fixed analytic quotient giving the stack register. A fixed number of physical events per operation is allowed if the resulting update has these properties. Other degrees of freedom may carry history and control.

Local analytic dependence of regular Newtonian trajectories does not establish that their event map meets these hypotheses. Extensions can fail at grazing crossings, collisions, escape boundaries or changes of return branch. Even a compact invariant subset need not be an analytic manifold. Conversely, an analytic extension to a suitable compact manifold would suffice even if only a thin set represents valid computations.

The specification also allows finite layouts and a counter program spending a variable number of internal steps on a single stack operation. Section 6 exhibits a precise limitation for layouts. The counter routine needs a separate analysis of its induced operation map. A program that never requests the tested push/pop pattern is outside the corollary unless a reduction to that pattern is proved.

Theorem 1 consequently excludes a particular implementation of direct unbounded stack arithmetic. It neither decides GUC-3P nor proves that gravitational computers must use a particular alternative. It leaves open the physical realization of the section-to-section transition law in GUC-3P.

## 8. Related work

Finite generation also appears in the theory of Bautin ideals. Batenkov and Yomdin [3] discuss control of Taylor coefficients through a finite initial list. Our generators are functions of a state at pairs of observation times. The invertible shift supplies control in opposite directions for two different ideals. The product of denominators allows a bound on the ratio at a common maximizing pair even when the decoder has poles.

Other uses of Noetherianity in dynamics include the study of visits to closed sets in the dynamical Mordell–Lang problem [4]. Here the observations obey inequalities with bounded errors. No exact zero of the growth defect is required.

Cardona, Miranda and Peralta-Salas [5] construct a Turing-complete analytic diffeomorphism of a compact sphere in their computational model. Our obstruction concerns the arithmetic of one observed register. It gives no general prohibition on computation by compact analytic dynamics.

## References and status

1. Jesús M. Ruiz, [On the Real Spectrum of a Ring of Global Analytic Functions](https://www.numdam.org/article/PSMIR_1986___4_84_0.pdf), Publications de l’Institut de recherche mathématiques de Rennes, 1986, fascicule 4, pp. 84–95. Section 2 states the global Noetherianity used here and cites J. Frisch, *Points de platitude d’un morphisme d’espaces analytiques complexes*, Inventiones Mathematicae 4 (1967), 118–138.
2. David McFadzean, [The Gravitational Universality Conjecture](https://axionic.org/papers/GUC-Specification.html), Axionic Agency Lab, 2026.12.19. See Sections 2, 3, 5 and 7.
3. D. Batenkov and Y. Yomdin, [Taylor Domination, Difference Equations, and Bautin Ideals](https://arxiv.org/abs/1411.7629), especially Section 4.
4. J. Bell, D. Ghioca and T. J. Tucker, [The Dynamical Mordell-Lang problem](https://arxiv.org/abs/1401.6659).
5. R. Cardona, E. Miranda and D. Peralta-Salas, [Turing universality of the incompressible Euler equations and a conjecture of Moore](https://arxiv.org/abs/2104.04356).

The companion archive [Noetherian-Series-Data.zip](https://axionic.org/papers/data/Noetherian-Series-Data.zip) contains the finite checkers and reference outputs for the series.

Developed with ChatGPT. Claude Fable reviewed the original proof and reported independent arithmetic checks. This revision clarifies the zero-ideal case and the intermediate maximum inequality and adds the literature comparison. The companion paper on disjoint instruction blocks extends the argument to mixed instruction sequences. No priority claim is made.
