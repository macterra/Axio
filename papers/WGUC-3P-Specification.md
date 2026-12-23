# The Weak Gravitational Universality Conjecture

*Can three bodies run the same programmable machine at every finite tape capacity, if the launch may depend on the storage installed?*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.20 · Proposed specification v1.1

*Weak variant of the [GUC specification](https://axionic.org/papers/GUC-Specification.html). Companions: [Two-bit construction](https://axionic.org/papers/Angular-Two-Bit.html) · [Escape period bound](https://axionic.org/papers/Escape-Period-Bound.html) · [Parabolic extension](https://axionic.org/papers/Parabolic-Escape-Extension.html) · [Absolute reversal bound](https://axionic.org/papers/Noetherian-Absolute-Reversal.html).*

## 1. A machine of any finite capacity

Can three positive Newtonian point masses implement the same programmable computer at every finite tape capacity? We allow the launch to depend on the amount of storage installed. We require it to last for the entire computation for as long as that storage suffices, including forever.

**WGUC-3P is the immediate research target.** The [Gravitational Universality Conjecture, GUC-3P](https://axionic.org/papers/GUC-Specification.html) remains the stronger long-term target for the same reference machine. The word *weak* refers to the capacity parameter in this specification. It carries no convention about periodic backgrounds or other uses of weak universality.

This is an idealized model. It retains exact Newtonian evolution, a collision-free infinite future and indefinitely reliable observations for bounded infinite runs. Real hardware motivates the storage distinction. No claim of physical noise tolerance or infinite hardware lifetime follows.

## 2. Reference machine and capacity

Fix an ordinary, independently established deterministic universal single-tape machine V with a two-way infinite tape, finite alphabet, explicit halt state, output on tape and polynomial-time compilation of programs and inputs. A proof must identify V and its compilation or work for every such V. Fix it before choosing the gravitational implementation. The same V serves all capacities.

Use one machine U with two entry modes. On a leading 1, erase the prefix, move right and begin V on the remaining word with blank surroundings. The origin for reporting head positions stays at the launch cell. On a leading 0 followed by a nonempty binary word run the storage exercise in Section 5. The dispatch state halts on a blank without moving, and on 0 writes the marker and moves right to a check state. On blank that state halts without moving. On a bit it enters Carry without writing or moving. Stationary moves are allowed. The prefix makes U universal via the first mode. Both modes use the same physical law, event rule and decoder.

The initial word w occupies consecutive cells starting at position zero. The head starts at zero. At step k let the allocated interval be the smallest integer interval containing the origin, the initial input and all head positions through k. Its length is Sₖ. Thus

$$
S_0=\max(1,|w|),\qquad S_{k+1}\in\lbrace S_k,S_k+1\rbrace.
$$

Visited blanks count. Erasing a cell never refunds capacity. Neither elapsed time nor distance travelled back and forth consumes additional cells. A capacity B is admissible if it is an integer at least S₀. It bounds the simulated tape. U has no capacity sensor.

A configuration includes the state, signed head position from the launch origin, scanned symbol and complete finite nonblank tape content. The allocated interval is used to define the obligation and limit padding. The decoder need not report historical endpoints.

## 3. Formal statement

**WGUC-3P.** For the fixed U there exist three fixed positive rational masses, one deterministic polynomial-time encoder E, one event rule and one decoder D satisfying Section 4. For every binary word w and every admissible capacity B, put

$$
z_{B,w}=E(1^B,w),\qquad C_k=U^k(C_0(w)).
$$

For every k for which the configuration exists and Sₖ ≤ B, the kth observation must exist and satisfy

$$
\boxed{D(\Phi_{t_k}(z_{B,w}))=C_k.} \qquad (1)
$$

Here Φ denotes the unforced planar Newtonian flow. The launch is observation zero. The sequence of required indices is an initial segment because allocation is monotone. There is one launch per pair, with no requested time horizon.

The capacity is written in unary. Launch time in the encoder and the bit length of its output are bounded by a single polynomial in B plus the input length. This permits resources polynomial in installed cells. Requiring polynomial cost in the bit length of the capacity would define a stronger preparation condition. Unary capacity does not license choosing a larger budget to avoid a difficult input. Equation (1) must hold at every admissible B, including the minimum.

**Boundary cases**

- **In-budget halt.** The first halting configuration must be observed, including the final write and head position. No later logical observation is required.
- **First over-budget move.** If a transition would visit cell number B+1 in allocation order, its source is required and its destination is outside the obligation, even if the destination halts. There is no required overflow signal. The machine may continue. An implementation that stops earlier fails.
- **Infinite bounded run.** If U never halts and never exceeds B, the same launch must satisfy (1) for every k and the event times must diverge. A trace through the first repeated configuration is insufficient.
- **Physical future.** In all cases the Newtonian solution must exist without collision for every future physical time, even after the logical obligation ends.

The overflow convention allows a simulator that ignores B and keeps computing. A mandatory physical alarm would require a second behavior that the original strong specification does not demand.

## 4. Fixed physical interface

Use gravitational constant one, rational planar positions and velocities in ordinary binary representation, zero centre of mass and zero total momentum. There are no further bodies, external forces, resets, feedback or later inputs. The initial positions and velocities may depend on B and w. Precision may grow within the launch bit budget.

After launch take every successive eligible positive crossing of one fixed oriented section with a fixed guard. Allow a fixed finite disjoint union. A component has the form

$$
g(z)=0,\qquad \nabla g(z)\cdot X(z)>0,\qquad z\in A,
$$

with rational polynomial g, Newtonian vector field X and open rational semialgebraic guard A. Required events are isolated and each required successor occurs in finite physical time. No observer chooses a subsequence. If launch lies on the section, the first subsequent event is strictly later. The proof must account for all earlier candidate crossings. A guard may recognize an internally stored instruction boundary. An effective implementation must give a terminating way to isolate each required next event from a computable name of the present valid state, without a tangency or equality oracle. Physical time per step has no uniform upper bound.

D sees only the present physical state. It receives no B, w, step number, elapsed time, trajectory history, future data or advice. A fixed rational semialgebraic partition reads finite control, scanned symbol and layout by strict membership. A fixed finite list of rational functions with rational coefficients supplies the registers. Each denominator must be nonzero throughout every partition cell on which that function is selected. The partition may exclude poles from its domain. For each selected register require

$$
|f_i(z)-a_i|<1/4,\qquad a_i\in\mathbb N_0 .
$$

A signed head position may use the same margin. Round to nearest integer. Allow only unpacking words in a fixed base, orienting the two tape halves, removing redundant exterior blanks and assembling the configuration. A marked origin may recover head position. Represented tape cells must lie within the allocated interval. The decoder may not execute U, look up an itinerary or run a search. Hidden physical history is allowed. Only the logical tape has a B-cell budget. No assumption bounds the number of distinguishable real physical states.

## 5. A compulsory infinite storage exercise

Universality alone permits a machine that visits fresh cells on every infinite run. Then every finite budget would expire. The second entry mode rules out this loophole. It is a test of the chosen machine, not a general requirement on the definition of a universal Turing machine.

On input 0x with n ≥ 1 bits in x, the origin becomes a left marker. The n bits at positions 1 through n are a little-endian integer. The first blank at n+1 is the right boundary. After the two dispatch transitions the head is at position 1 in Carry.

| State | Symbol | Write | Move | Next |
|---|---|---|---|---|
| Carry | 1 | 0 | Right | Carry |
| Carry | 0 | 1 | Left | Return |
| Carry | blank | blank | Left | Return |
| Return | 0 or 1 | unchanged | Left | Return |
| Return | marker | marker | Right | Carry |

Every row application is one required machine transition. At successive entries to Carry at position 1 the integer increases by one modulo 2ⁿ. If the old word has r trailing ones, including r = n, the update takes 2r+2 transitions. Carry clears r consecutive ones. It writes 1 on the next zero or leaves the boundary blank unchanged, then turns left. Return crosses r bits and the marker. Over a cycle the sum of r is

$$
\sum_{j=1}^n 2^{n-j}=2^n-1 .
$$

Hence the first return to the same Carry configuration at position 1 occurs after exactly

$$
4\cdot 2^n-2
$$

transitions. At B = n+2, and every larger capacity, infinitely many full cycles are required. At B = n+1 the first move onto the boundary blank exceeds capacity. The step immediately before that move still has to decode correctly. This pair of budgets tests the quantifier over capacity.

A polynomial launch budget excludes a literal list of all exponentially many configurations. A compact rule can still generate them. The exercise has a short description. A specialized mechanism could generate its trace, so passing it alone cannot prove universality. A successful construction must run the universal mode under the same fixed interface. The exercise forces observable infinite reuse with data-dependent carries. It does not certify a particular internal causal architecture.

## 6. Logical consequences

**Proposition 1.** Strong GUC-3P for this same U and interface implies WGUC-3P. Use the strong encoder ignoring B and restrict the required observations. This implication does not transfer a proof about some other universal machine to the augmented U without a simulation argument.

**Proposition 2.** Every finite computation prefix is covered by some capacity. Choose B equal to the allocated length at its last step. In particular every halting run is reproduced in full at some finite capacity. Different capacities may use incompatible physical starts. There is no inference to one start correct at every capacity.

**Proposition 3.** For each fixed input and capacity the reference computation eventually halts, exceeds capacity or repeats a configuration while in budget. There are at most B possible allocated intervals of length B containing zero and at most B² intervals of lengths up to B. For an upper bound on records including both endpoints, head, tape and control one may use

$$
|Q| B^3 |\Gamma|^B ,
$$

where Q is the finite control set and Γ the alphabet. A repeated complete record has identical future behavior. The finite bound classifies the logical run. The physical state need not repeat, and the gravitational proof must still cover every required event. The bounded problem is decidable. Searching over capacities for an observed halt supplies no general terminating negative answer.

**Proposition 4.** Two tape stacks and a scratch counter suffice logically with all three counters below bᴮ at every internal instruction, for one fixed base b. Decorate symbols with an origin flag and use digits 1 through b−1. Store the scanned decorated symbol in control, and the cells strictly to either side in stacks with nearest digit least significant. A length-m stack has code at most bᵐ−1. At an in-budget configuration each stack has at most B−1 digits.

On a move push the written decorated symbol onto the departing side and pop the arriving side, taking an unmarked blank on an empty pop. A push transfers each unit to b scratch units, adds the digit and transfers back. A pop drains the stack while counting modulo b, transferring one scratch unit per full group, then restores the quotient. Scratch starts and ends at zero. Every intermediate value is bounded by the larger endpoint code for the active stack. The temporary push has at most B digits. On stationary moves only the scanned symbol and control change. This proves the bound. The required register width is linear in B bits, even though the value range is exponential. Physical implementation of the counter operations remains open.

## 7. Construction standard and first experiment

A sufficient proof supplies independently described valid sets for each reachable in-budget record, including any internal control and the allocated endpoints. With P the fixed next-event map, require

$$
E(1^B,w)\in V_{B,c_0},\qquad
V_{B,c}\subseteq D^{-1}(\mathrm{config}(c)),\qquad
P(V_{B,c})\subseteq V_{B,c'}
$$

for every required edge from c to c′. Prove collision freedom, first-event correctness and divergence of infinite event times separately. Defining validity by all future observations would assume the result. The decoder and event rule remain independent of B even if proof sets depend on B.

**Immediate physical target.** First realize the Section 5 mode for every n and initial word with B = n+2. A useful early test is n = 2. Its four successive words in increasing cell order are 00, 10, 01, 11, followed by 00. Each cycle takes fourteen transitions. Require all head positions, writes, branches and control states at the intermediate ticks, followed by indefinite reuse. A finite numerical replay is a diagnostic. A solution for two bits would still leave arbitrary width, rational launch for the family and the universal mode to prove.

The companion trace starts from input 000. At observations 2 and 4 the control, head and every unscanned cell agree. Only the scanned bit differs. At observation 3 the head must have moved left into Return. At observation 5 it must have moved right in Carry. Both branches occur on the same launch. This pair is an immediate discrimination test, though a short periodic playback could also pass it. At capacity three the last required observation is 11. Capacity four requires observation 12 and all later observations.

The near-parabolic count is a possible timing mechanism. Its outbound and inbound signs predetermine direction. It has yet to provide a rational recurrent launch or the stored-bit-dependent choice between extending a carry and returning to the marker. The next construction should make that choice visible on the same trajectory without intervention.

## 8. Questions for review

Does the budget definition cover every valid source at first overflow? Can a time budget be smuggled into any quantifier? Does the added mode guarantee genuinely infinite obligations under a uniform machine? Can the guard or reader perform any unintended computation? Is the fixed-machine implication stated with the correct scope? Which additional assumptions would be needed to infer the strong conjecture?

This proposal was developed with ChatGPT. Claude Fable reviewed v1.0 and reported independent checks of the cycle, overflow and register bounds. The revision clarifies the boundary blank and the register domain. It sets a research target and supplies logical reductions. No gravitational implementation is claimed.

A reference checker for the Section 5 exercise, the two-bit observation trace, and the checkers for the companion manuscripts are archived at [WGUC-3P-Data.zip](https://axionic.org/papers/data/WGUC-3P-Data.zip).
