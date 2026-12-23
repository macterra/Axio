# The Gravitational Universality Conjecture

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.19 · Proposed specification for adversarial review

## 1. The claim

Can three positive point masses interacting solely through Newtonian gravity faithfully execute an arbitrary Turing computation from finite rational initial conditions?

We propose an explicit version, GUC-3P, for planar motion. The choices below define a falsifiable target. A proof for this version would establish a form of gravitational universality. An impossibility proof would apply only to the stated simulation model. The spatial problem and alternative decoding conventions need separate treatment.

Fix one ordinary deterministic universal single-tape Turing machine U with a finite alphabet, a blank symbol and a two-way infinite tape. Choose a conventional finite encoding of program and input with polynomial-time compilation, an explicit halt state and the output on the tape. The machine is fixed before choosing the gravitational implementation. Its universality must be established independently. Any positive proof must identify that machine or give a construction that works for each fixed machine of this kind.

A configuration contains the control state, head position relative to the input origin, scanned symbol and entire finite nonblank tape content. Blank cells outside that content are implicit. Write the initial configuration as C(w) and the partial successor as U. The last configuration of a halting computation is included. No logical successor is required after halt.

## 2. Quantifiers and physical interface

**GUC-3P.** There exist three fixed positive rational masses, a polynomial-time encoder E, a fixed event rule and a fixed decoder D with the properties below. For every finite binary input w, the encoder outputs rational positions and velocities in the plane, in the zero-centre-of-mass and zero-total-momentum frame. Use gravitational constant one and ordinary binary representations of the rationals. The Newtonian solution exists collision-free for all future physical time, including after simulated halt.

Let the launch be observation zero. Subsequent observations are all successive positive crossings of a fixed oriented section with a fixed guard. For example, write the section and guard as

$$
g(z)=0,\qquad \nabla g(z)\cdot X(z)>0,\qquad z\in V ,
$$

where g is a rational polynomial, X is the Newtonian vector field and V is an open rational semialgebraic set. A fixed finite disjoint union is allowed. Crossings must be isolated and admit a next event whenever a step is required. Neither an observer nor a machine-specific schedule selects a subsequence. For an infinite computation the event times must diverge. No return may require a reset, feedback from an observer, or new data.

For every defined machine configuration, including launch and the first halt if present, require

$$
D\negthinspace\left(\Phi_{t_k}(E(w))\right)=U^k(C(w)). \qquad (1)
$$

In particular, a nonhalting computation requires the same launch to satisfy (1) for all k. A family indexed by a requested simulation length cannot be substituted. There is no uniform bound on physical time per logical step and no efficiency claim for the physical run.

The return section is a modelling choice. A guard may recognize an internally stored instruction boundary. A proof must show that every earlier crossing either fails the guard or is the next required event. For an effective observation protocol also require a terminating procedure to isolate each next event from a computable name of a valid nonterminal state. A sufficient implementation uses a section with transverse raw crossings, no finite accumulation, and guard boundaries avoided at all raw crossings. Deal separately with any launch on the section. Tangency and an undecidable equality test cannot serve as a hidden oracle.

## 3. A restricted decoder

The decoder has no index k, original input w, clock time, trajectory history, oracle, or access to future states. It reads the present state through a fixed finite list of rational functions with rational coefficients and nonzero denominators at valid observations. A finite rational semialgebraic partition reads the control state and scanned symbol. Require strict membership in the intended cells.

To make the computational budget concrete, use a fixed number of nonnegative integer registers. Each is read by rounding one rational function to its nearest integer with the following promise at valid observations,

$$
|f_i(z)-a_i|<1/4,\qquad a_i\in\mathbb N .
$$

Finite control may select one of a fixed list of layouts. A signed head position may be read directly with the same margin. The only further operations are unpacking finite words from base digits, orienting the two tape halves, removing redundant exterior blanks, and assembling the configuration. No interpreter, iteration of U or search for the predecessor computation is permitted. Section 5 uses a marked origin on the tape and recovers the head position by its offset.

The bound is in register units. Physical margins may shrink and the runtime needed to approximate the registers may grow. Rational functions on open domains can diverge near poles. The decoder is partial off the valid observations. The specification does not require a common physical noise tolerance, bounded precision or positive-volume sets following identical infinite computations.

To prevent arbitrary extra digits from being discarded as padding, the stack representation in Section 5 permits only cells of the visited interval extended to contain the initial input. Its size is at most the initial tape length plus the number of moves. The proof may carry extra physical information, such as reversible history, in unused coordinates.

**Review question.** This integer-register interface is deliberately restrictive. A separate variant could allow a bounded base-expansion reader. An impossibility result for integer registers alone cannot settle that variant.

## 4. Logical consequences and limits

Equation (1) implies that machine halt is equivalent to observing the halt control cell at a prescribed event, including the launch if appropriate. Waiting for that observation semidecides halting. It supplies no terminating negative answer on an infinite computation.

Equation (1) alone does not give a fixed open detector in continuous phase space. An orbit may cross a halt-labelled region between events. A reduction to continuous open-set reachability needs an additional geometric argument excluding spurious entries. Conversely, a halting reduction alone supplies no configuration decoder or transition law. Neither implication may be assumed without specifying the interface.

Existence of a complicated orbit, a shift on a real invariant set, a single threshold truth table, or hard prediction at a specified time leaves (1) unproved. Efficient rational initialization still allows a polynomial amount of preprocessing. Its purpose is to fix where the finite input enters and exclude arbitrary infinite advice.

## 5. A sufficient architecture using three ordinary counters

A standard counter stores a nonnegative integer. The finite program can increment and jump, or branch on zero and otherwise decrement and jump. A finite sequence of such instructions may implement an unconditional jump. No external instruction stream is supplied.

**Proposition 1.** Three such counters with finite control suffice to simulate every step of the fixed U from an initial register tuple of linear bit length in the input length. For exact head position use a marked origin on the tape. The logical transition program need not itself be reversible.

**Proof.** Decorate each tape symbol with one bit marking the origin. Exactly one marked cell exists, possibly the scanned cell. Store the machine state and scanned decorated symbol in finite control. Store the cells strictly left and right of the head as two stacks, nearest first. Initialize the visited interval to contain the input and the origin. When moving into previously unrepresented territory read a blank. A written symbol retains the origin flag of the overwritten cell.

Choose a fixed base b larger than the decorated alphabet size and assign distinct digits from 1 through b−1, including a digit for blank. A stack with nearest cell first has code

$$
A=\sum_{j=0}^{m-1}d_j b^j .
$$

The empty stack is zero. Pushing digit d replaces A by bA+d. Popping a nonempty stack returns its residue modulo b and replaces A by its quotient. An empty pop returns an unmarked blank and leaves zero. The marked symbol permits direct recovery of head position by counting its offset. No absolute position counter is necessary.

Let the third counter S be scratch space, zero at every logical boundary. For push, transfer A into S one unit at a time, incrementing S exactly b times per unit removed from A. Transfer S back into A and increment A another d times. For pop, test for the empty case. Otherwise drain A, counting residues in the finite control and incrementing S whenever a complete group of b units has been removed. Transfer S back to A. The final residue is the popped digit. A destructive nonzero test can be undone by one increment when required. The other stack remains untouched.

For a right move push the written symbol onto the left stack and pop the right stack into the scanned cell. For a left move interchange the roles. For a stationary move update the scanned symbol directly. Update the state and enter a distinguished boundary instruction exactly once. These finite routines restore S to zero. Induction proves (1) at the instruction boundaries. Integer values may grow exponentially in the visited tape length, but their binary descriptions have linear length. Initial conversion of the finite input to base b is polynomial time. ∎

A gravitational implementation must implement the counter transitions on the same evolving states. Initializing each isolated operation separately would not prove the proposition's physical premise. A fixed guard may distinguish logical boundaries from internal counter instructions. Each finite counter routine must consume finite physical time, and an infinite sequence of logical steps must consume unbounded time.

A reversible two-counter machine is another candidate. Morita established universality in the conventional counter-machine sense [1]. Before using that result here, verify the bit cost of the actual initial encoding and the decoder at logical instruction boundaries. Compiling several counters into exponents of primes may expand an already exponential counter value into an exponentially long binary integer. The three-counter proof avoids this input-size issue. Newtonian invertibility permits irreversible logical transitions when distinct physical states with the same decoded result retain different histories. Realizing those histories is part of the physical construction.

A companion archive ([GUC-Specification-Data.zip](https://axionic.org/papers/data/GUC-Specification-Data.zip)) contains `check_counters.py` and its reference output, exercising the push, pop and tape routines of this section over 1,554 round trips and 324 transitions. The checks are finite and logical only; no physical implementation is tested. Anthropic Claude Fable 5 audited the propositions, reran the companion checks, and independently verified the three-counter construction at the counter-instruction level against a reference Turing machine.

## 6. A negative result about the previous milestone

**Proposition 2.** In an autonomous deterministic machine with finite control, one ordinary counter and only the instructions above, every infinite run has eventually periodic control and zero-test outcomes. The counter is eventually periodic or has constant positive drift per period.

**Proof.** If the counter is zero infinitely often, a configuration consisting of its zero value and a control state repeats. Determinism gives an eventual cycle of full configurations. Otherwise the counter stays positive after some time. The control now follows a deterministic function on a finite set, so it eventually cycles. The net increment along that cycle is constant. A negative net increment would force a later zero. Zero drift repeats full configurations and positive drift grows by the same amount each cycle. ∎

This rules out one ordinary counter as the entire architecture under direct finite-control observation, including machines required to reproduce a nonperiodic output trace in finite control. For example, a Turing machine can emit a pulse, then one quiet output, then a pulse, then two quiet outputs, and so on. Sampling by a fixed subset of recurrent control labels preserves eventual periodicity. The argument does not cover an extra real-valued memory, a counter with stronger operations, or arbitrary external sampling.

## 7. The physical proof obligation

Use a fixed physical return P at the counter-instruction level. For a counter program with successor T, exhibit nonempty sets of valid physical states V indexed by reachable logical configurations c. The sets may be thin and need not equal the whole decoder cells. At a minimum establish

$$
E(w)\in V_{c_0(w)},\qquad
V_c\subseteq D_{\mathrm{reg}}^{-1}(c),\qquad
P(V_c)\subseteq V_{T(c)} . \qquad (2)
$$

Require a finite, independently specified description of validity and a proof that P is defined, collision-free and correctly timed throughout the claimed domain. Defining validity to mean that the whole future computation is already correct makes (2) circular. For the direct two-stack architecture one may replace the counter program by the push, pop and empty-branch operations of Section 5.

The first target for the return-map analysis is a single fixed-base stack with push of either of two distinct digits, pop with recovery of the top digit, and a correct empty branch. The same representation must survive mixed sequences selected by internal control. In the final implementation the inactive second stack must retain its content through each operation. A standalone test may use a fixed internal test program. Its finite trace by itself is insufficient evidence for closure.

For the three-counter route the analogous test is addressed increment and conditional decrement with preservation of the inactive counters. Prove the transition on an unbounded family of values. Then demonstrate that the control can route the result of a zero test or pop into different subsequent operations. A proof for one fixed repeating instruction establishes only that instruction.

## 8. A physical restriction implied by this interface

**Proposition 3.** Suppose an infinite computation has pairwise distinct configurations. Under Sections 2–3 no positive observation state on its physical trajectory can be forward recurrent in full phase space. The launch cannot be forward recurrent either.

**Proof.** Fix a positive observation. Its control tests are strict and all denominator and rounding tests hold with slack. By continuity, all valid observations in some neighbourhood decode to the same configuration, even if the neighbourhood is extremely small. If the flow returns arbitrarily close to this observation at arbitrarily late times, transversality gives a nearby oriented crossing. More explicitly, take short time offsets on either side of the observation where g has opposite signs. In a sufficiently small flow box the guard stays open and the derivative of g is positive. Nearby states have the same sign change between those offsets, so a late return produces a later eligible observation in the same decoding neighbourhood. The rule counts every such observation. This repeats a configuration, a contradiction. Recurrence at launch propagates to its first observation by continuity of the fixed finite-time flow. ∎

A universal machine computing a partial function with undecidable domain must have at least one nonhalting input with no repeated configuration. Otherwise simulation until halt or a repeated configuration would decide its domain. Thus a simulation meeting this specification must place at least one rational launch on a nonrecurrent orbit. This is necessary even though no uniform noise margin was assumed.

Poincaré recurrence [4] excludes a positive-volume set of such launches in any invariant finite-volume region carrying the preserved volume. It says nothing conclusive about a countable rational encoder image. An irrational rotation of a compact torus with a continuous physical embedding, for example, fails this test even if a coarse symbolic readout of that rotation is aperiodic. A single recurrent physical trajectory can still simulate a periodic logical run.

**Register consequence.** On a compact region where all finitely many decoder denominators are bounded away from zero, each readout has bounded range. Only finitely many integer tuples can occur. An infinite nonrepeating computation must therefore leave every such region. Along any bounded convergent subsequence of its observations at least one decoder denominator must vanish at the limit. This consequence is specific to the integer-register convention. It does not prove that a mass must escape to infinity or that a collision occurs.

## 9. Audit against false positives

| Candidate | What to check |
|---|---|
| A free clock with the input stored unchanged | Computing U for k steps from the clock inside the decoder violates Section 3. |
| A preloaded infinite itinerary | Arbitrary real initial data violate the rational encoder requirement. A rational seed still needs the full configuration law. |
| A clock with an externally chosen event index | The fixed crossing rule requires every eligible event. |
| Finite runs of any prescribed length | A nonhalting input has one launch with infinitely many decoded steps. |
| A coordinate that stores only parity | It cannot distinguish arbitrary tape configurations. |
| A trajectory entering a detector exactly on halting inputs | This addresses a reachability reduction. Require equation (1) independently. |
| A reversible real flow with a logical merge | Allow hidden history. Verify the physical map stays injective where required. |
| A return map controlled to all polynomial orders | Assess the range of scales and margins. The conjecture places no polynomial bound on the physical runtime. |

## 10. Relation to the earlier gravitational work

The published XOR construction establishes a sampled response and a fixed-control recurrence over a finite horizon. At the logical level the recurrence holds or toggles one bit. Its scalar ordering obstruction is restricted to the preparation family and observation schedule analyzed there. The rational excursion construction produces arbitrarily long finite visit histories followed by escape. Neither publication supplies the transition inclusion (2) for unbounded storage. No conclusion about all gravitational encodings follows from these limitations.

The proposed momentum amplifier, eccentricity memory, effective oscillatory orbit and all-orders integrability argument remain research leads. They are excluded from the premises of this specification.

## References

1. Kenichi Morita, [Universality of a reversible two-counter machine](https://doi.org/10.1016/S0304-3975(96)00081-3), Theoretical Computer Science 168 (1996), 303–320.
2. Jordan Cotler and Semon Rezchikov, [Computational Dynamical Systems](https://arxiv.org/abs/2409.12179). Relevant to the computational cost of simulation interfaces and the extra assumptions in robust simulation.
3. Robert Cardona, Eva Miranda, Daniel Peralta-Salas and Francisco Presas, [Constructing Turing complete Euler flows in dimension 3](https://arxiv.org/abs/2012.12828). Relevant to generalized shifts, finite symbolic encodings and the distinction between simulation and reachability.
4. [Poincaré recurrence theorem](https://mathworld.wolfram.com/PoincareRecurrenceTheorem.html), MathWorld. The almost-everywhere conclusion on a second-countable space follows by applying recurrence to a countable basis.
