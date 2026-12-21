# The remaining physical reduction for universal programmability

*Every transition of the reference machine compiles to counter routines; a Newtonian realization of those routines would settle WGUC-3P.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Companion to the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) and the [marker obstruction](https://axionic.org/papers/Marker-Obstruction.html).*

The [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html) fixes one independently universal tape machine and a compulsory cyclic mode. For that fixed machine we can compile every transition from the same finite set of counter routines. The following statement separates the proved logical implication from the unsolved physical premise.

## 1. Logical compiler

Store the scanned symbol and finite program state in control. Decorate exactly one cell as the origin. Use one digit per decorated symbol in a fixed base b with no zero digit. The two positive-digit stacks L and R encode the two sides, nearest cell first in the least significant position. A third nonnegative integer S starts at zero. Empty stack code zero is distinct from the digit for an unmarked blank.

The only primitives are increment and branch-if-zero-else-decrement on one addressed register, preserving the other two. Jumps can be incorporated in the successor control. The following loops compile to a finite control graph because b and the alphabet are fixed.

1. A push of digit d drains the chosen stack into S with b increments per unit, adds d to S and drains S back one-for-one. The resulting integer is b times the previous value plus d.
2. A pop drains the chosen stack, counting modulo b in control. Each completed group increments S. Restore S to the stack one-for-one. The nonzero residue is the popped symbol. A zero residue can only arise from the empty code, since all nonempty inputs have a nonzero low digit. In that case return an unmarked blank.
3. A tape transition writes the prescribed symbol retaining the origin flag. On a move, push it onto the departing side and pop from the arriving side. On a stationary write both stacks are unchanged. Restore the successor control and mark exactly one logical instruction boundary.

Initially the input and origin determine the stacks by ordinary base conversion. At all required transitions and their internal instructions every register is strictly below b raised to the tape capacity B. Each encoded stack at a boundary has at most B−1 digits. The temporary push can add one digit and the scratch register grows only to the completed push value or the pop quotient. All loops terminate, even though their runtime may be exponential in B.

## 2. Conditional physical theorem

Suppose the fixed compiled graph has a Newtonian realization with one rational mass triple, a polynomial-time rational launch for the initial tuples and capacity, and independently specified admissible sets for the reachable internal configurations. Suppose each required internal successor occurs in finite time, implements the indicated operation including its control edge, preserves the two inactive registers and lands in the next admissible set. Assume the fixed guarded section selects precisely the logical boundaries, the restricted register reader is valid there, the physical future is collision-free including after termination or overflow, and infinite boundary times diverge.

Then WGUC-3P holds for the same reference machine. Induct over each terminating routine to get one correct boundary, then over the required steps. This does not require an infinite-capacity launch. It does require closure of the physical transition relation at each fixed budget. It is a sufficient architecture, not a necessary condition for WGUC-3P.

The companion checker implements the primitive operations, including individual scratch increments and zero branches. It exercises all local writes and directions for the three-symbol alphabet with each head and marked-origin placement on lengths one through four. It checks stack contents, scanned symbol, scratch restoration and intermediate range. The proof generalizes by the base arithmetic above. These are tests of the logical compiler and do not implement the primitives by gravity.

## 3. Gap exposed by the experiments

The [flyby](https://axionic.org/papers/Gravitational-Write.html) supplies a durable integer with a fixed zero test. It writes once into an initially common binary state. The [two-raw-return experiment](https://axionic.org/papers/Two-Raw-Returns.html) supplies two branch decisions from a separate phase encoding with different masses. Neither preserves a triple of independently addressed registers. The two encoders cannot be connected by an external conversion under WGUC-3P. The next physical test should require two different commands on the same post-write representation, followed by another read and an inactive-register check on the same trajectory. No claim of universal gravitational programmability is made.

The compiler checker is archived at [WGUC-Milestones-Data.zip](https://axionic.org/papers/data/WGUC-Milestones-Data.zip). Developed with ChatGPT. The reduction and the checker received AI proof review by Claude Fable. This is not formal verification or external peer review.
