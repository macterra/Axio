# How exceptional are the faithful seeds?

*Faithful seeds are nowhere dense: every cylinder contains computable seeds that light the detector on any chosen input.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research note

*Supplement to [Unbounded tapes and a single computable orbit](https://axionic.org/papers/CGUC-3P-Fixed-Orbit.html). Conditional on the same block construction and insertion estimate as that paper, hence on hypothesis H of the [CWGUC-3P proof](https://axionic.org/papers/CWGUC-3P-Proof.html).*

## Relative topology

Let K consist of the angular-momentum-one states obtained by placing marker zero at launch, rotating its labelled pair direction to the positive horizontal axis, fixing every negative block to 0 and allowing **every** future binary block sequence. The future sequences need not obey the steering algorithm. The entire family has the same energy. K is compact and nonempty because the map from binary sequences to initial states is continuous by exponential agreement, transverse marker evaluation and horizontal recentering. Injectivity is unnecessary.

Fix the detector O and rational dilations S(w) from Theorem B. For each input word w let

$$
A_w=\lbrace z\in K:\ \exists t>0,\ \Phi_t(S(w)z)\in O\rbrace.
$$

**Claim.** Each A_w is relatively open and dense in K. Thus its complement is closed and nowhere dense in K. A dense countable intersection of relatively open sets consists of seeds for which every input reaches O. Seeds implementing the correct halting language form a nowhere dense subset of K.

## Proof

A visit at positive time is witnessed by a finite regular arc ending in an open set. Continuous dependence gives relative openness.

Take any nonempty relatively open subset of K. Its inverse image in the future sequence space is open and nonempty, hence contains a cylinder fixing finitely many initial symbols. Keep these symbols, put zeros thereafter and call the resulting word b. Let N be its last marker, possibly zero. No accuracy property of this prefix is needed.

Choose any halt pair i. For the integer address n(w), use the target slope

$$
y_{\ast} = 1/(n(w)+c_i+\delta/2).
$$

At that direction the enlarged halt interval contains the reciprocal-slope offset strictly. At a raw marker the section function is zero and the normalized shape lies inside V. Thus a whole open interval of orientations about this target passes the detector for this particular w, with positive horizontal component. Its width need not be uniform over w.

Insert a single new marker at N+m beyond the fixed cylinder, with zeros afterwards. Section 2 gives its actual orientation after recentering as

$$
m\beta+P(b)+O(\rho^{\lfloor m/2\rfloor})\pmod 1 .
$$

The irrational rotation visits a smaller interval strictly inside the target interval at arbitrarily large m. Choose such an m with the error below the remaining margin. This gives a positive-time detector visit without changing any fixed symbol. Hits at earlier times are immaterial. The construction works in every cylinder, proving density. In fact these single-input witnesses have eventually zero itineraries, so each has a polynomial-time computable name by the finite-word construction.

Baire’s theorem applies to K. The countable intersection over binary inputs is dense. For any nonhalting input w₀ all seeds giving the correct halting language lie in the single closed nowhere dense complement of A_{w₀}. This proves the last assertion without requiring the set of faithful seeds to be closed.

## Scope

The dense-intersection argument quantifies over all of K. It gives no probability estimate, no category statement relative to the countable computable seeds, and no claim about arbitrary states on an energy surface. A separate explicit example of a polynomial-time computable seed triggering every input is obtained by prescribing a halt pair at every post-launch address in the enumeration of Section 4. The steering lemma realizes this deliberately incorrect sequence. Such examples can be placed in any cylinder by scheduling these targets after its fixed finite prefix, starting beyond that prefix with a sufficiently long first gap. Earlier visits cannot invalidate a positive answer.

A seed that triggers every input gives a trivial decision problem on the stipulated address family. It need not decode a valid computation. The detector is being tested for reachability only. These conclusions concern the constructed detector and block family and impose no general restriction on rational-launch gravitational computation.

Developed with ChatGPT. Claude Fable 5 gave this note its first review, verifying the compactness and continuity of K, the openness and density arguments, and the Baire conclusion, and reporting no invalid implication conditional on H. This is AI proof review, not formal verification or external refereeing.
