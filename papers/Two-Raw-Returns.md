# Both carry decisions on consecutive raw gravitational returns

*Both high-bit branches are decided by a measured change of outer angular momentum at the second consecutive raw return.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Companion to [Torque-Carry](https://axionic.org/papers/Torque-Carry.html) and the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html).*

## 1. Claim

Start the two-bit WGUC exercise in Carry at position one with any of the four words. The following proposed construction gives the correct next **two** configurations at the first and second positive outer returns. There is no tape-dependent eligibility condition. Both head position and control are functions solely of the instantaneous outer Jacobi state. The initial outer state is identical for all four words. The binary alone supplies the updated tape.

This changes the phase encoding in [Torque-Carry](https://axionic.org/papers/Torque-Carry.html). The earlier fourteen-transition trace used a high-bit test in its guard. Here the second movement is determined by a measured change in the outer angular momentum. The construction is limited to two transitions. Appending its output to the earlier trace is unjustified because the encodings differ.

## 2. Launch

Use Sections 2–4 of [Torque-Carry](https://axionic.org/papers/Torque-Carry.html) with exactly the same masses, binary radius, circular speed, outer radius, physical similarity and outer readout Z. Change the target period in binary cycles to M + 1/16. Keep the same rational speed rounding. The changed target is bounded distance from the baseline. The estimates used there do not require the particular fraction 1/64.

Write the incoming low and high bits as L and H, respectively, in cell order. Write ψ for twice the binary polar angle. The ideal launch target is

$$
\psi_0=3\pi/8+\pi L+(2H-1)\pi/20 .
$$

Use the rational circle parametrization of Torque-Carry with t rounded to the nearest multiple of the inverse tenth power of n. Its target is tan(13π/160) for H = 0 and tan(17π/160) for H = 1. Rotate by a positive quarter turn if L = 1. The half-angle formula then gives the required ψ up to O(n⁻¹⁰). These two fixed tangent values can be isolated by the sign change of the real part of (1+it)⁸⁰ on [0.25,0.27] and [0.34,0.36] respectively. The targets are the only zeros on their intervals, with a positive-to-negative sign change. Bisection with rational comparisons gives polynomial bit cost.

This avoids equal-mass exchange symmetry by changing the code. Changing H now rotates the binary through π/20 at fixed L, rather than exchanging the two labels. Nothing in the outer launch changes.

## 3. Signal

Let θ be the outer polar angle. Use every ascending crossing of the positive horizontal outer ray, excluding the launch from subsequent crossings. For j = 1, 2 the same uniform estimates as in the companion give

$$
\psi_j=\psi_0+j\pi/4+o(1) \pmod {2\pi},
\qquad Z_j=\cos\psi_0-\cos\psi_j+o(1).
$$

It is essential to retain the launch cosine in equation (1) of the companion. The simplification following its equation (2) used a different launch and no longer applies. The circular averaged potential is independent of launch orientation.

Put σ = 2H−1. Elementary subtraction gives

$$
Z_1=(-1)^L 2\sin(\pi/8)\cos(\pi/20)+o(1),
$$

$$
Z_2=(-1)^L\sqrt2\sin(5\pi/8+\sigma\pi/20)+o(1).
$$

Thus the leading first signal is independent of H. Its magnitude is approximately 0.756. The second magnitudes are approximately 1.375 and 1.206 for high bits zero and one. In particular 1.29 strictly separates them. This is equality of limiting first signals only. The finite outer states can already differ at the first return.

Use the fixed thresholds below. They apply at launch as well, where Z = 0.

| Z | State | Head |
|---|---|---|
| below −1.29 | Return | 1 |
| (−1.29, −1) | Carry | 3 |
| (−1, −0.4) | Carry | 2 |
| (−0.4, 0.4) | Carry | 1 |
| (0.4, 1) | Return | 0 |
| above 1 | Carry | 1 |

## 4. Tape and joint verification

For binary relative position (X,Y) use

$$
c=X^2-Y^2,\qquad s=2XY,\qquad
L'=\mathbf1\lbrace c<0\rbrace,
$$

$$
H'=\mathbf1\lbrace\mathrm{Im}(c+is)^8<0\rbrace
\ \mathsf{XOR}\ \mathbf1\lbrace5c>3(X^2+Y^2),\ s<0\rbrace.
$$

XOR here denotes a Boolean combination defining a fixed semialgebraic partition. The first high-bit sign reads H throughout the three observations, since eight times the ideal angle advances by an integer multiple of 2π each step and starts at 3π plus 8πL plus or minus 2π/5. The second test is true precisely at j = 2 with L = 1. Indeed for L = 0 the three angle ranges in degrees have centres 67.5, 112.5 and 157.5 with offsets ±9. For L = 1 add 180. The positive cosine in the fourth quadrant is below 0.6 at the middle observation and above 0.6 at the last. The low-bit sign flips once and keeps the new value. All needed comparisons are strict in the limit. Round-off of launch parameters and the return errors therefore preserve them for sufficiently large n.

| Launch | First return | Second return |
|---|---|---|
| 00 | Return 0, 10 | Carry 1, 10 |
| 10 | Carry 2, 00 | Return 1, 01 |
| 01 | Return 0, 11 | Carry 1, 11 |
| 11 | Carry 2, 01 | Carry 3, 00 |

The marker remains at cell zero and the scanned symbol follows from the head. Cell three is the implicit blank. In particular, the two odd inputs agree in control and head at the first return, and their second transitions go in opposite directions. A monopole replacement holds the angular momentum constant and forces the normalized signal to zero wherever defined, so this head cannot move in that ablation.

## 5. Scope and numerical audit

The inputs separately control two rotations of one binary phase. A common outer launch and consecutive raw observations exclude several initialization and scheduling artifacts. The binary phase also predetermines both writes in this model. Neither independent actuation of the high bit at the intermediate state nor feedback from the measured head to the binary has been established.

There is a direct obstruction to extending this particular encoding by merely waiting. On input 00 the third required transition is Carry at head two with word 00. The leading third signal is positive, since the cosine at 58.5 degrees is positive while the cosine at 193.5 degrees is negative. No positive row selects Carry 2. The raw extension already fails at step three.

Run check_two.py with Python, SciPy and a C++17 g++ compiler. The two.cpp solver uses the equations of the original package, step sizes 0.8 and 0.6 in unscaled time, and no input-specific speed adjustments. It locates the ascending ray by a short fractional step and reads Z directly. The torque integral is a separate diagnostic on the same numerical orbit. The high-bit sector threshold was refined during development, so the data are exploratory.

Both resolutions passed all eight required successors at n = 14 and 16. At n = 12 the second transition on 10 failed at both resolutions. The logs include the smaller failures. These finite experiments are not enclosures. The asymptotic proof depends on the source estimates and claims no explicit onset.

The solver, driver, branch table and logs are archived at [WGUC-Milestones-Data.zip](https://axionic.org/papers/data/WGUC-Milestones-Data.zip).

Developed with ChatGPT. The identities, decoder decisions and step-three obstruction received AI proof review by Claude Fable, including an independent barycentric reintegration at n = 14 that reproduced all sixteen decisions. This is not formal verification or external peer review.
