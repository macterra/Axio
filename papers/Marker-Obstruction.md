# A marker-return obstruction to scaling a single phase

*A first-return itinerary bound: one rigid phase with bounded cuts cannot scale the storage exercise.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft

*Proposed reduction for the [WGUC-3P specification](https://axionic.org/papers/WGUC-3P-Specification.html). Companion to [WGUC programmability](https://axionic.org/papers/WGUC-Programmability.html).*

## 1. Why the total period alone is insufficient

A rational rotation with one adjustable angle can have arbitrarily large period. Thus bounding the number of observation regions alone does not bound the period of a general phase clock. The two-bit data instead suggest counting distinct lengths of excursions away from the marker. This gives an obstruction even if the rotation period, the number of raw events discarded between observations and the phase precision all grow with the input.

## 2. An elementary first-return bound

Take a circle cut at b ≥ 1 points or an open interval cut at b ≥ 0 interior points. On the resulting open atoms a raw update T is continuous on each atom and injective on their union, with values in the circle or open interval. Positive, negative and mixed orientations are allowed. Each atom has one fixed label, including a possible skip label. Mark a union A of a atoms. Consider orbits avoiding every cut during the segments in question.

**Lemma.** The number of distinct finite first-return itineraries from A back to A, including both endpoint atom names and all raw intermediate atom names, is at most

$$
a+b .
$$

**Proof.** From each cut follow the inverse of T for as long as it exists in the union of open atoms. Global injectivity makes this a single chain. Stop at its first visit to A and mark that point if it exists. Thus there are at most b exceptional points in A. An exceptional point reaches a cut before a return and cannot begin a valid segment of the stated kind.

Delete the exceptional points from A. There are at most a+b connected pieces left. On any such piece all starting points have the same initial atom. Suppose the first j iterates are continuous there and the points have not returned at times 1 through j. The next image is connected. It cannot meet a cut, because the preimage in the piece would have been the first marked inverse visit from that cut. Consequently the whole image is in one atom. All points return together to the same atom or the induction continues. Starting the induction at j = 0 proves the assertion, including the possibility of no return on a piece. ∎

Deleting skip symbols cannot increase the number of distinct resulting words or lengths. No preservation of length or measure is used. For a globally continuous injective circle update, one may always add a spare cut outside the countable trajectory if needed. The finite-cut hypothesis is on the raw phase description, not the physical time between observations.

## 3. Application to WGUC-3P

Mark the accepted label Return scanning the origin marker. Between successive marker visits in the repeating n-bit exercise every possible number of trailing ones r from 0 through n occurs. The return length in accepted transitions equals 2r+2. The incoming word with its first r cells one and its next cell zero achieves each r below n, and the full word of ones achieves n. Every infinite tail contains all these cases. The label requires only finite control and the scanned symbol.

It follows that

$$
n+1\le a+b .
$$

In particular there is no uniform WGUC family whose entire late raw dynamics factors through one such phase with uniformly bounded cuts and with the three decisions skip, accepted marker, and accepted other determined by its atom. This remains true if the raw map and cut locations vary by input or capacity. In the circle case a ≤ b, so b must grow at least linearly with width. With a phase described by a unit vector and fixed-degree polynomial tests, the roots of the nonzero trigonometric polynomials give a uniform cut bound. Identically zero tests can be replaced by their constant outcomes. This last application assumes the relevant trajectory avoids the cut points, as when the comparisons are strict. For a finite periodic rotation with equality cases, a small interval around each exceptional site can isolate that one point of the finite orbit, adding at most a fixed number of cuts per equality site.

A useful consequence covers any proposed extension of the weak storage exercise using a single rigid phase and fixed-complexity guard at arbitrarily fine resonances. Merely increasing the denominator of the rotation cannot solve the problem. The [angular clock](https://axionic.org/papers/Angular-Two-Bit.html) and the leading-order phase model of [Torque-Carry](https://axionic.org/papers/Torque-Carry.html) are examples at fixed size. Applying the theorem to the exact finite-time torque trajectories would require an exact phase factor or an independent argument that every relevant decision shadows it. An extra slowly varying action, a second phase, a noninjective projection or an increasing number of cuts can violate the premises. Injectivity of the full Newtonian flow alone does not imply injectivity of a phase projection.

## 4. Context and checks

First-return itinerary bounds are classical for interval exchanges. See [Itineraries induced by exchange of three intervals](https://ojs.cvut.cz/ojs/index.php/ap/article/view/3794). The proof above is included to delimit the assumptions used for the marker argument. No priority claim is made.

The companion audit_architecture.py, archived at [WGUC-Milestones-Data.zip](https://axionic.org/papers/data/WGUC-Milestones-Data.zip), checks the marker lengths through width thirteen, rational rotations with skip labels and finite interval exchanges with independent orientation flips. Discrete interval cells in the last test can be realized by samples at the centres of equal subintervals. The tests are finite consistency checks. Developed with ChatGPT. The lemma, its proof and the width-bound application received AI proof review by Claude Fable, including an independent brute-force check on six hundred random labelled rotations and flipped interval exchanges in exact arithmetic. This is not formal verification or external peer review.
