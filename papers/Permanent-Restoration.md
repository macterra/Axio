# Permanent restoration after a conditional gravitational decrement

*After a conditional decrement, the restored pair is read correctly at every later crossing, forever.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Uses the launch of the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) unchanged. Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. The whole logical trace

Use the launch, fixed guard, and polynomial readers of the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html) without a change of any parameter. The following three-state program describes every accepted event forever, for all sufficiently large S and every 0 ≤ a,b ≤ √S. Write I for the launch label, P for the positive branch and Z for the zero branch and subsequent resting state.

| Current control | Condition | Update | Successor control |
|---|---|---|---|
| I | first register positive | decrement first | P |
| I | first register zero | hold both | Z |
| P | always | increment first | Z |
| Z | always | hold both | Z |

For the launch use the strict inequality that the first outer position coordinate is negative. For eligible events use the two control cells from the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html). At positive input the transient state P really has the decreased integer. Its next logical successor restores the original pair. At zero the first logical observation after launch is already the restored state. Both paths have the original integers at every raw return starting at the second.

This upgrades the one-operation analysis by controlling an infinite tail. The program has a single conditional instruction followed by at most one increment and permanent rest. There is no second visit to I.

## 2. Control for all later crossings

In the scaled coordinates of the preceding papers, the first and second components of the limiting outer velocity are c = 0.6156618 and zero. Section 3 of [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) gives an integrable O(δ/(1+t)²) acceleration bound. Consequently the velocity stays within O(δ) of (c,0) for all time. At the second return Y₁ > 0 and Y₁+Y₂ > 0 with strict limiting margins. Both quantities increase thereafter. Every later positive binary ray crossing qualifies and receives Z. Angular speed stays between strictly positive constants in auxiliary time, and the physical time scale is fixed on each run. The accepted times diverge.

## 3. Bounding every later reading

The first two raw increments have opposite integer targets. The proof of [ordered pairs](https://axionic.org/papers/Register-Ordered-Pairs.html) bounds the accumulated discrepancy through turn two by 0.008 plus a uniform o(1), componentwise, in

$$
G=S^3(e-(3/5,0)).
$$

Extend the same fixed-interval expansion through the third revolution. Its limiting increment is the Section 4 integral of that paper with m = 2 and the limiting line from the [zero branch](https://axionic.org/papers/Gravitational-Zero-Branch.html). The last two values on the final data row of certified.txt are the Simpson estimates. The interval certificate tests that both magnitudes are less than 0.066 before adding the 0.003 remainder. The disk argument does not depend on the turn number since the line stays clear and the anomaly derivative is unchanged. Thus at the third return both components of G differ from the original integers by at most 0.077 plus o(1).

Let t₃ be that return time. Then Y₁(t₃) tends to 4πc > 7.7. For all sufficiently large S,

$$
Y_1(t)\ge 7.5+0.6(t-t_3),\qquad t\ge t_3.
$$

On this entire tail the binary satisfies |x| ≤ 1.61, |v| ≤ 2.01 and |l| ≤ 0.81 by the uniform small element perturbation about the reference ellipse. The speed bound follows directly from v = J(e+x/r)/l. The points between Y−ηx/2 and Y+ηx/2 have length at least 0.99 Y₁. Integrating the derivative of B along the segment yields

$$
S^3 |f|\le\frac{2(1.61)}{0.99^3Y_1^3}.
$$

Since the norm of the map from f to the eccentricity derivative is at most |l|+|x||v|, this gives

$$
|\dot G|\le 14/Y_1^3,\qquad
\int_{t_3}^\infty |\dot G|dt\le\frac{14}{2(0.6)(7.5)^2}<0.208 .
$$

This preliminary bound alone is insufficient for the 1/4 margin. Retain the correlation between speed and radius. The exact identity

$$
r^2|v|^2=2r-r^2(1-|e|^2)/l^2
\le l^2/(1-|e|^2)
$$

shows that r|v| ≤ 1.01 uniformly for sufficiently large S. Hence the same calculation gives the sharper bound

$$
|\dot G|\le 7/Y_1^3,\qquad
\int_{t_3}^\infty |\dot G|dt<0.104 .
$$

The summed discrepancy from the original integer pair is now at most 0.181 plus o(1) per component for all subsequent times. The reader uses G multiplied by (5l/4)³ at the crossings. This factor differs from one by O((1+C)δ) uniformly on the whole flight. Multiplying by G of size O(1+C) costs o(1). Together with the second-turn estimate this proves permanent restoration with strict margins.

## 4. Scope

The proof controls the register observations after a genuine transient change. It cannot supply a renewable clock for issuing commands. The outer flight escapes and spends only a finite time near the binary. A finite test of ten returns is included as a cross-check. The tail statement uses the analytic estimate above and does not extrapolate the test.

The ten-return cross-check is part of cartesian_test.py, archived at [WGUC-Register-Data.zip](https://axionic.org/papers/data/WGUC-Register-Data.zip) with its reference output numerics.txt.

Developed with ChatGPT. The third-turn remainder, the correlated radius–speed estimate and the 0.181 tail bound received AI proof review by Claude Fable, including an independent ten-return barycentric integration confirming restoration with the predicted margins. This is not formal verification or external peer review.
