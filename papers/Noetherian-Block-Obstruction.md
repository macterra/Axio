# A Noetherian obstruction to switching between disjoint sets of instruction blocks

*Grouping pushes and pops into instruction blocks does not evade the reversal bound.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.19 · Revised research draft

*Noetherian series, part 2 of 5: [Stack reversal](https://axionic.org/papers/Noetherian-Stack-Reversal.html) · **Block obstruction** · [Register drift](https://axionic.org/papers/Noetherian-Register-Drift.html) · [Quadratic cost](https://axionic.org/papers/Quadratic-Stack-Cost.html) · [Absolute bound](https://axionic.org/papers/Noetherian-Absolute-Reversal.html). Companion to the [GUC specification](https://axionic.org/papers/GUC-Specification.html).*

## 1. Why group instructions?

A machine can avoid long uninterrupted pushes by inserting occasional pops. Consider one stack on which R multiplies the approximate register by b and L multiplies it by the reciprocal, in each case up to bounded additive error. The repeated pattern RRL gains a factor of b every three steps. The repeated pattern LLR loses the same factor. Observing every third step gives the original reversal obstruction when the blocks line up at the switch.

The following result allows the blocks themselves to vary. Even when their net factors agree, their ordered intermediate factors may differ. Those intermediate observations supply an analytic test.

## 2. Statement

Use a compact real-analytic manifold without boundary, a global analytic diffeomorphism F, and a single quotient f of two global analytic functions P and Q. Let the finite alphabet consist of distinct positive real multipliers. A step carrying multiplier a satisfies

$$
|f(Fx)-a f(x)|\le D.
$$

A fixed error allowance in reading the logical register is absorbed into D. If the logical step has error at most δ and the observation error is at most η, one may take

$$
D=\delta+(1+\max a)\eta .
$$

Choose a positive block length L and two disjoint nonempty sets of words of length L over this alphabet, denoted by U and V. An observation at time zero is the boundary between blocks. Block j runs from time jL through time (j+1)L and includes all L steps. The words are words of multipliers. Distinct logical instructions with identical multipliers do not count as distinct letters.

**Theorem.** There are an integer m at least one and a finite K depending only on the fixed system and conventions above with the following property. If blocks −m through −1 belong to U and blocks 0 through m−1 belong to V, all readings exist, and all step errors satisfy the bound, then

$$
|f(x_0)|\le K .
$$

The words on each side can occur in any order, with repetitions. The initial physical point may depend on the run. The theorem assumes no limit on the number of hidden variables beyond finite dimension.

## 3. A test for one block

For a multiplier word v write its prefix products as

$$
c_0(v)=1,\qquad c_r(v)=\prod_{i=1}^r v_i .
$$

The list of prefix products determines v by consecutive division. Write P and Q with subscript r for their compositions with the rth iterate of F. Define

$$
G=\prod_{r=0}^L Q_r,\qquad
Y_r=P_r\prod_{0\le s\le L,\ s\ne r}Q_s .
$$

For a word u define the analytic function

$$
B_u=\sum_{r=1}^L (Y_r-c_r(u)Y_0)^2 .
$$

Finally put

$$
h=\prod_{u\in U}B_u,\qquad g=G^{2d},\qquad d=|U|.
$$

All these are global analytic functions. At any valid block starting at y,

$$
\frac{h(y)}{g(y)}
=\prod_{u\in U}\sum_{r=1}^L
\left(f(F^r y)-c_r(u) f(y)\right)^2. \qquad (1)
$$

If the actual word is v then each reading differs from its predicted prefix product times the initial reading by at most

$$
E=D\sum_{j=0}^{L-1}\max(1,\max a)^j .
$$

Let M be the absolute reading at the block start. For a U block one factor of (1) is bounded by L times the square of E. Each other factor is at most a constant times the square of 1+M. Thus

$$
0\le h(y)\le C(1+M)^{2d-2}g(y). \qquad (2)
$$

For a V block the positive number

$$
\Delta=\min_{u\in U,v\in V}\max_{1\le r\le L}|c_r(v)-c_r(u)|
$$

exists by finiteness, disjointness and injectivity of the prefix list. For each u there is at least one r giving a residual of magnitude at least ΔM−E. The index may depend on u. Whenever M is at least twice E divided by Δ,

$$
h(y)\ge(\Delta M/2)^{2d}g(y). \qquad (3)
$$

No assumption that the net block multipliers differ has been used.

## 4. Propagation and cancellation

Let T be pullback by the block update, the Lth iterate of F. Use the Noetherian ring of global analytic functions on the compact manifold [1]. Form the ideals

$$
I=\langle T^j h:j<0\rangle,\qquad
J=\langle T^j g:j\ge0\rangle .
$$

The backward shift maps I into itself. The forward shift maps J into itself. For any automorphism S of a Noetherian ring, inclusion of SI in I implies equality by stabilization of the ascending chain of inverse images. Both displayed ideals are therefore invariant in both directions.

Take finite nonempty generating sublists indexed by negative indices A and nonnegative indices B respectively. Zero ideals can use one zero generator. If J is zero, no segment in the theorem exists. Fix m large enough to include both lists among the stipulated blocks. Evaluation of finite analytic representations on the compact manifold gives

$$
\max_{j\in B}|T^j h|\le C_1\max_{j\in A}|T^j h|,
\qquad
\max_{j\in A}|T^j g|\le C_2\max_{j\in B}|T^j g|. \qquad (4)
$$

This m is fixed before any run. Now set W equal to the absolute reading at the switch. Since there are only finitely many steps in the window and the multipliers are bounded above and away from zero, iteration of the step bounds forward and backward gives constants independent of the segment such that every block-start magnitude satisfies

$$
cW-C_3\le M_j\le C_4(1+W),\qquad c>0.
$$

For W sufficiently large, (2) bounds every past ratio by a constant times W to the power 2d−2, while (3) bounds every future ratio below by a positive constant times W to the power 2d. Apply (4) to obtain

$$
c_5 W^{2d}\max_{j\in B}T^j g
\le\max_{j\in B}T^j h
\le C_6 W^{2d-2}\max_{j\in B}T^j g.
$$

All functions are evaluated at the switch. The maximum on the right is strictly positive because every denominator in the selected blocks is nonzero. Cancellation bounds the square of W. This proves the theorem. ∎

## 5. Consequences and boundaries

**Variable zigzags.** Take U to contain all three permutations of RRL and V all three permutations of LLR. Every past block gains one stack digit and every future block loses one, even if the order changes from block to block. A fixed-length implementation of this sort cannot reverse at arbitrarily high register values. The special case of two periodic words also follows directly by taking an iterate when the net factors differ.

**Equal net factors.** Take U to contain RL and V to contain LR. Every block has net multiplier one. The two-step intermediate readings distinguish the orders, so the same result applies.

**Bounded transition interval.** A fixed number of intervening unconstrained blocks is allowed if all steps still have multipliers in the finite positive alphabet and bounded errors. Begin the future ideal after that gap. Its one-sided invariance and finite generation are unchanged. The comparison constants can depend on the gap. This argument assumes the same block alignment on both sides. A change of alignment requires a separate argument.

**Limitations.** Two phases may use the same block vocabulary at different frequencies. The proof here alone does not handle this case. The theorem does not exclude schedules with no fixed separating block length, an unbounded turnaround interval, or qualitative changes of decoder or event map. For ordinary counters with bounded increments and decrements the multiplier is always one. The words cannot be distinguished by these prefix products. The two-layout example of the companion manuscript remains outside the hypotheses. The argument gives no impossibility theorem for GUC-3P as a whole.

1. Jesús M. Ruiz, [On the Real Spectrum of a Ring of Global Analytic Functions](https://www.numdam.org/article/PSMIR_1986___4_84_0.pdf), Section 2, citing Frisch.

The companion archive [Noetherian-Series-Data.zip](https://axionic.org/papers/data/Noetherian-Series-Data.zip) contains the finite checkers and reference outputs for the series.

Developed with ChatGPT. Claude Fable reviewed the proof and reported independent checks of the finite estimates. No priority claim is made.
