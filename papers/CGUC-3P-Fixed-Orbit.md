# Unbounded tapes and a single computable orbit in the planar three-body problem

*One fixed computable state whose rational dilations carry every program's full history, on tapes without a capacity bound.*

David McFadzean<br>
*Axionic Agency Lab*<br>
2026.12.21 · Research draft, revision 3

*Companion to the [GUC specification](https://axionic.org/papers/GUC-Specification.html), building on the [CWGUC-3P proof](https://axionic.org/papers/CWGUC-3P-Proof.html). Supplement: [How exceptional are the faithful seeds?](https://axionic.org/papers/CGUC-3P-Detector-Density.html)*

## 1. Claim and dependencies

Use the GUC-3P specification [1], Sections 1–3. Replace the demand for rational positions and velocities by one uniform algorithm taking a finite input w and unary precision p and returning dyadic approximations to one launch, to absolute error at most 2⁻ᵖ in time polynomial in |w|+p+1. Call this variant CGUC-3P. There is **no capacity parameter**. Every finite configuration of a nonhalting run must be observed in order, even if the machine visits infinitely many cells over the course of the run.

Fix a deterministic universal single-tape machine U in advance, with a nonhalting initial state. Its tape is infinite in both directions. It starts at the origin on a finite binary word, possibly empty. Fix the same masses, event rule and decoder for all inputs. Use only gravitational constant one, planar motion and zero centre of mass and momentum. The observer sees the current state, with no supplied input, clock or index. Observation zero is launch. After launch every eligible positive crossing counts. The reader uses strict rational semialgebraic tests and rational registers within 1/4 of the intended integers, followed by word unpacking and assembly. We include the first halt and require permanent collision freedom. Repeating the last configuration after halt is harmless.

**Theorem A.** Under hypothesis H of [2], CGUC-3P holds. One may take all launches in a common compact collision-free region, with their entire physical trajectories in that region. Every raw marker after launch is an instruction. If the number of represented cells stays bounded, the physical time between successive instructions is bounded for the entire run, with a bound depending on that space bound.

**Theorem B.** Under the same hypothesis, there exists one fixed polynomial-time computable state Z of physical angular momentum one. For every input w, choose a rational number λ by a polynomial-time computation on w alone. Its bit length is linear in |w|+1 and 1 < λ < 4. The launch is exactly

$$
E(w)=(\lambda^2 q_{\ast},\lambda^{-1}v_{\ast}),\qquad Z=(q_{\ast},v_{\ast}).
$$

A single fixed rational semialgebraic guard and reader give the full history of U on w. All the orbits coincide up to Newtonian similarity, including the time change. The guard selects the corresponding records by comparing the physical angular momentum to a rational function of the current direction. All crossings passing this guard count. This is an explicit dependence on a conserved quantity inside the state. If an interpretation of the interface forbids that selection, Theorem A uses no such selection. The uniform waiting bound of A is not claimed for B.

**Corollary.** For this same Z and a fixed rational semialgebraic open set, entry at any future time from the rational dilations in B is undecidable. The reduction is from ordinary halting, and does not decide halting.

**Proposition C.** In every neighborhood of the fixed seed of B there are other polynomial-time computable seeds retaining all its decoded histories. Every neighborhood also contains polynomial-time computable seeds for which reachability on the input family is decidable. Finally, for any one nonhalting input, arbitrarily small changes can create a false halt for that input while retaining undecidability of the family. Section 6 specifies the constraints kept fixed.

The dynamical premise is a transverse homoclinic orbit to a hyperbolic reduced periodic orbit with nonzero derivative of reconstructed rotation along a fixed-energy, variable-momentum periodic family. The orbits are compact after adjoining the limiting orbit, regular and collision-free. The masses are positive rational and the energy is polynomial-time computable. The proposed proof of H for masses 1, μ/2, μ/2 for all sufficiently small positive rational μ is [2], Sections 7–10. That input remains subject to independent verification. Here we give the strengthening using Sections 1–3 and 6 of [2], independently of its summable angle schedule.

## 2. A steering lemma for decreasing tolerances

We recall the precise data used from [2]. There is a full two-sided binary block system in the rotation quotient, at one chosen positive angular momentum h. Block 0 consists of a fixed number of local periods. Block 1 contains one marked excursion. The all-zero angle per block β in turns is a quadratic irrational modulo one. All blocks lie in one compact regular region with durations bounded above and below by positive constants. A fixed rational polynomial section with an open rational semialgebraic guard marks exactly one point per 1 and no other points. It can be made invariant under similarity by normalizing positions and velocities using angular momentum as in [2]. Rescale once by the constant 1/h to put angular momentum at one. This scaling is part of the fixed computable construction.

Write σ for left shift, A for the real angular increment of a labelled relative position over a block, and D for the increment from the start of block 1 to its marker. Use continuous real integrals in turns. Agreement of two words on the radius-r window implies differences in A and, where defined, D bounded by Cρʳ with 0<ρ<1. Fixed finite words extended by zeros can be evaluated to p bits in polynomial time in word length plus p by the mixed contraction and compact flight algorithms of [2]. All constants below can be bounded by fixed rational choices. β can be lifted to the actual all-zero increment.

Use a marker at index 0 and zeros to its left. Rotate the state so that this initial marker has prescribed absolute angle θ₀. For a word b also marked at N define the actual orientation there modulo one by

$$
F_N(b)=\theta_0-D(b)+\sum_{i=0}^{N-1} A(\sigma^i b)+D(\sigma^N b).
$$

There are two estimates. The constants are independent of the length and content of the preceding history.

**Tail estimate.** Suppose two completions agree through block N+g−1, with identical past. Then

$$
|F_N(b)-F_N(b')|\le C_0\rho^g .
$$

At index i the error is bounded by a constant times ρ raised to N+g−1−i. The geometric sum, including both D terms, gives the assertion after adjusting the constant. This controls *all* later edits together.

**Insertion estimate.** Let b end in a last marker N followed by zeros, and let b[m] add just the marker at N+m. There is a real number P(b) independent of m such that

$$
F_{N+m}(b[m])=m\beta+P(b)+O(\rho^{\lfloor m/2\rfloor}).
$$

For clarity let e be the word with one marker at zero. A choice of P is

$$
\theta_0-D(b)+\sum_{i=0}^{N-1}A(\sigma^i b)
+\sum_{i=N}^\infty(A(\sigma^i b)-\beta)
+\sum_{k=1}^\infty(A(\sigma^{-k}e)-\beta)+D(e).
$$

In the increment sum through the first half of the gap compare with b. The omission of the last marker costs at most a geometric sum from distance about m/2, even including the whole prefix. In the second half compare with the isolated final marker. The preceding markers are at distance at least about m/2. Complete each decaying tail to infinity, with the same error order. The endpoint D terms obey the same bounds. In particular no error proportional to N occurs.

**Lemma.** Any target sequence of rational slopes in [0,1/2], with prescribed angular tolerances ηⱼ given by negative integer powers of two, can be realized at all the markers, with launch exactly horizontal if its target is zero. Assume the first j+1 target records and tolerance exponents are computable in time polynomial in j+1 and the length of any external input, with the exponents themselves polynomially bounded. Then the launch is uniformly polynomial-time computable as a real state.

To choose the next marker, keep the current finite word with zeros elsewhere. Require m large enough that the tail estimate for the current marker is below ηⱼ/4, and the insertion error is below ηⱼ₊₁/16. Use the maximum of two fixed affine upper estimates in the tolerance exponents, rounded up, and one. This gives a deterministic cutoff even when exact comparison of bounds is unavailable. For each m in increasing order evaluate the circular distance from the **whole predicted orientation** F at the proposed marker to the desired angle arctan(slope)/(2π), within ηⱼ₊₁/16. Accept when the dyadic estimate is below ηⱼ₊₁/2. Fix the approximation routine and its precision independently of any later query about the launch. By density of irrational rotation, mβ+P(b) comes within ηⱼ₊₁/4 of the target for some such m, so this terminates. The accepted true error is below 9ηⱼ₊₁/16. The next prescribed gap protects it against every remaining edit, giving final error below 13ηⱼ₊₁/16. All this recursion is in the definition of the launch, with no feedback to a moving body.

To compute just the first n blocks, never test a candidate beyond block n. If no candidate has passed by then, all remaining blocks of that prefix are zero. All tested words have length at most n+1. There are at most n positive candidate locations because each accepted position becomes the new starting point. The angle sum costs O(n+1) evaluations per test with O(log(n+2)) guard bits beyond the required absolute precision. The target index is at most n+1. The two-sided mixed contraction gives the normalized launch to p bits from n=O(p+1) blocks plus a fixed margin, including the rotation fixing θ₀. The cosine and sine of this initial direction are obtained by normalizing the vector (1, initial slope). The gap choices depend on the tested prefix, target record and candidate location only. Working accuracy for any given test is chosen using that location, never the ultimate n. The contraction initially supplies a state at the start of the block indexed zero, which has symbol 1. To obtain the launch, flow to the marker inside this block before applying the final rotation. In a fixed crossing bracket the derivative of the marker function with respect to time is bounded below by a positive constant. The implicit crossing time therefore changes by O(ρⁿ) under the state error from truncation, as does the crossing state by smooth dependence on a fixed finite arc. A fixed approximate inverse derivative gives a local contracting iteration on the bracket after shrinking it. The finite-flight algorithm of [2, Section 6] and O(p+1) iterations with fixed guard margins give the marker state in polynomial time. Thus the total bit cost is polynomial. This argument does not enumerate an entire large gap to decide a short prefix.

If all tolerances exceed a fixed positive number, there is a uniform upper bound on the gaps. Starting beyond the common lower cutoff, a finite initial interval of the irrational rotation is a net at one quarter of that minimum tolerance, by compactness and density. Translating that same net by P(b) works for every prefix. Bounded block durations give the asserted physical-time bound. No efficient dependence on the minimum tolerance is implied.

## 3. Encoding unbounded configurations

Use a fixed base b with distinct nonzero digits for the symbol, origin flag and left/scanned/right designation of each cell. Pack precisely the interval spanned by the origin, initial input and visited cells, in increasing order. Denote the positive integer by M. Digit unpacking determines the head position by subtracting the two marked indices and gives the two tape halves. Finite control and scanned symbol must also be read by strict tests. Index the full Cartesian product of control states and tape symbols by i=0,…,r−1. This reserves a sector for the halt state paired with each possible scanned symbol, whether or not that pair occurs on a legal run. Choose

$$
\delta=\frac1{16(r+1)},\qquad c_i=\frac14+4i\delta,\qquad
u(i,M)=c_i+\frac{\delta}{M+1}.
$$

All the open intervals (cᵢ,cᵢ+δ) are disjoint inside (1/4,1/2). Indeed the last upper endpoint is 1/4+(4r−3)/(16(r+1)), strictly below 1/2. For an observed value u in the selected interval, read

$$
R_i(u)=\frac{\delta}{u-c_i}-1.
$$

Here and below M≥1 since the origin is represented even on an empty input. An error in u below δ/[16(M+1)²] keeps it inside its interval and changes the register by less than 1/4. Indeed the perturbed denominator is at least 15δ/[16(M+1)], giving error at most 1/15. Every denominator is nonzero on the open cell. The approach to a pole as the tape grows is expressly permitted by [1]. No growing precision is supplied to the trajectory.

For A use the slope y=Y/X of the chosen labelled pair vector, X positive, as u itself. Here X,Y denote Cartesian components only. Take the exact initial direction using the rational target slope and place a marker at launch. All later markers count. A tolerance at most δ/[512(M+1)²] in turns suffices since the slope derivative in turns is less than 16 in this neighborhood. Choose the largest dyadic power of two below the bound. Machine simulation through j steps takes polynomial time in j+|w|+1, and M has O(j+|w|+1) bits. Repeat the terminal record forever if necessary. The lemma proves A including the effective crossing procedure inherited from [2]. Bounded space means finitely many values of M and a positive minimum tolerance. In particular an indefinitely running bounded computation need never slow down without bound in this construction.

## 4. One orbit for every input

Let n(w)=M₀(w)+1, using the initial packed word. These integers are distinct, at least two, and have O(|w|+1) bits. Use a fixed enumeration of all pairs (w,k) with k≥1 by increasing |w|+k, breaking ties by increasing length then lexicographically. It lists each input in step order. At a pair, run U for k steps or to halt and produce the corresponding record, repeating the halt record when needed. The first j pairs and their records cost polynomial time in j+1. The enumeration never tests whether a machine eventually halts. In fact the jth pair has |w|+k=O(log(j+2)). The previous shell of weight s−1 alone contains 2^(s−2) words with k=1 for s≥2. Both the initial and current codes therefore have logarithmic bit length in j+2.

Marker zero is horizontal. At every later raw marker for (w,k) prescribe the slope

$$
y_{\ast}=\frac{1}{n(w)+u(i,M)}.
$$

Take a dyadic angular tolerance at most

$$
\frac{\delta}{4096(n(w)+1)^2(M+1)^2}
$$

and within a factor two of this bound. The exponent is polynomial in the enumeration index. Actual slope differs by at most 16 times the tolerance and stays above half its target. Therefore

$$
\left|\frac1y-n(w)-u(i,M)\right|
\le 2(n(w)+1)^2 |y-y_{\ast}|
<\frac{\delta}{16(M+1)^2}.
$$

Apply the lemma **once**. The resulting fixed Z has a polynomial-time name with no external input. Its entire orbit stays in a compact collision-free region.

Number the possible initial scanned symbols blank, zero and one by a=1,2,3. Set

$$
\lambda(w)=a+\frac1{n(w)}.
$$

Newtonian similarity multiplies positions by λ², velocities by 1/λ, angular momentum by λ and times by λ³. Thus actual angular momentum L equals λ, orientations are unchanged and all raw marker visits are preserved by the normalized section. All dilations stay in a common compact collision-free region. The only input-dependent calculation is a fixed-base packing and rational arithmetic of linear bit length. In particular the encoder on (w,p) can first request the *same* p+O(1) bits of Z for every w, then apply rational arithmetic and round. There is no simulation of the supplied input required in the input-dependent part.

The fixed interface distinguishes the disjoint cells a<L<a+3/4. Inside them form the rational quantity N=1/(L−a). It equals n(w) on that launch. At launch use the open decoder cell X>0 and |Ny|<1/2. Read the initial state and the scanned symbol from the cell label and the initial tape integer as N−1. This also handles the empty word. At each subsequent eligible marker require X>0, y>0 and

$$
1/4<1/y-N<3/4.
$$

This additional guard is fixed once for all inputs. Launch fails it strictly in the sense of being outside its closure locally, since the equivalent inequalities (N+1/4)y<1<(N+3/4)y exclude a neighborhood of y=0. Use those latter inequalities in the actual guard. At every raw record the reciprocal slope lies strictly in the addressed interval by the error estimate. Another address differs by a nonzero integer, so all its raw crossings are excluded with strict slack. No external time schedule, index or selected list is consulted. The authorized observations therefore correspond to k=1,2,… for that input. There are finitely many intervening raw markers at each step. Their transverse isolation and the strict guard tests give an effective next-event algorithm on valid state names. Infinite event times diverge by the block bound.

On accepted records put u=1/y−N, use its sector i for the control and scanned symbol, and use Rᵢ for the packed word. These cells have Ny>1/2 and are disjoint from the launch cell. Clearing denominators of known signs implements every partition and guard by fixed rational semialgebraic tests. No digit of another address appears in the decoded tape. This proves B.

## 5. Continuous-time open reachability

Fix a universal U for which halting on binary input is undecidable, with a nonhalting initial state. An event result alone would not exclude spurious visits between events. We thicken the raw section with thickness that shrinks with the input address. We do not need to resolve the tape integer inside the thickened region.

Use normalized invariants at angular momentum one. Denote the raw rational marker function by g. Choose an open rational box V in these invariants as in [2], containing every raw crossing with slack. Choose the two nested boxes V and V′, with the closure of V inside V′, and all bounds η, C, C′ and κ below once for the compact block system and all its dilations with 1≤λ≤4. Thus Section 6 can change the continuation of a seed while keeping the same detector. The crossing estimate is as follows. For some η>0, every point with invariants in V and |g|<η lies on a short crossing arc with a raw zero at time distance at most C|g|. To verify it, use the larger isolating box V′ where the derivative of g along the flow is bounded below by a positive constant. Such nested boxes exist because the reduced marker point is regular, the block lengths are chosen to put all crossing points sufficiently close to it, and all other portions outside the crossing tube are separated from the closed box. Equivalently use a compact subarc around the selected zero and its monotone neighborhood. Speeds are bounded on the compact family and the inner box has positive clearance to the boundary of the larger box. Thus there is a uniform time available on both sides to integrate with the derivative bound until the zero is reached. The zero may be taken in the larger isolating box, which marks exactly the same crossings. All estimates are uniform since 1≤λ≤4. For a visit close to launch the time interval used to find the zero may extend before launch. For the words used in Theorem B and Section 6 all negative block indices have symbol 0, and their arcs stay in the periodic-orbit tube away from the closure of the larger box. For the seeds considered here, the portion of the first marked block preceding launch contains no zero in that box since the block has just one such crossing. Thus the associated zero cannot have negative time. The zero at time zero has horizontal direction.

Write Hᵢ=(cᵢ−δ,cᵢ+2δ) for the enlarged sectors of halt pairs only. These intervals remain in (0,1) and have positive distance at least δ from any occupied nonhalt interval, including after adding any nonzero integer to the other interval. For the latter assertion all occupied intervals lie in (1/4,3/4). A halt may approach its pole, which is why the detector uses enlarged sectors independent of the tape.

Define the open set by the union over the three momentum cells and the halt pairs of the following conditions. Use the same N as in Section 4 and a fixed small positive rational κ.

$$
\text{invariants in }V,\qquad
X>0,\quad y>0,\quad 1/y-N\in H_i,\qquad
|g|<\frac{\kappa}{(N+1)^2}.
$$

Every inequality is strict, and all denominators can be cleared on the sign-restricted domain. This is one rational semialgebraic open set, independent of the input. At a halt record it is entered.

Conversely at any visit the slope is between 1/(N+1) and 1/N. Along the compact collision-free family the pair vector has length bounded below and speed bounded above. In this positive horizontal sector X is uniformly bounded below. Thus for κ sufficiently small the slope remains defined with a fixed derivative bound along the short arc to the associated raw marker. Write y₀ for the slope at that marker. Then

$$
|y_0-y|\le C'\kappa/(N+1)^2,\qquad
y_0>y/2,\qquad |1/y_0-1/y|\le 2C'\kappa .
$$

Take κ smaller than η and small enough that the last bound is below δ/2. This excludes the horizontal launch marker, all other addresses and every nonhalt record. Therefore a visit implies a halt on the selected input. The use of a rational κ is existential, as are the fixed isolating boxes. All are independent of w.

The reduction sends w to λ(w), a rational number in (1,4). A decision procedure on this promised set of rationals for the fixed reachability problem would decide the halting problem. Consequently a procedure deciding entry on all rational dilations in (1,4) is also impossible. This establishes the corollary. It does not give a halting decider. The open target can have arbitrarily thin parts. The theorem gives no uniform noise margin.

## 6. Stability of the fixed-seed construction

Fix the same masses, energy and angular momentum of the undilated seed, the horizontal launch orientation, the address function, the decoder and the open detector of Sections 4–5. Denote the input-dependent dilation by S(w). Define the language of a seed Z′ to be the set of words w for which the orbit launched at S(w)Z′ enters the fixed open detector at a future time. We study this language on the specified input family only. Our statements concern perturbations of phase points, with no perturbation of the force law.

**Common prefix argument.** Choose a cutoff J in the raw record sequence and keep the entire block word through its marker, with its zero past. The index of this marker goes to infinity with J. Any completion in the block system with this prefix, recentered to make the launch horizontal, gives a seed exponentially close to Z in that block index by Section 2. Every resulting orbit stays in the common compact collision-free region. Closeness of the dilated launches holds uniformly in w since the dilation factors are bounded.

The first J records remain correct if the next gap satisfies the tail cutoff for the last retained marker, or if no later marker is inserted. Indeed the finite prediction when each retained marker was first inserted had error below 9/16 of its tolerance. All subsequent edits together cost below 1/4 of its tolerance, measured from that prediction. For the earlier retained markers the necessary next gaps are already fixed. The isolating boxes and constants of Section 5 may be chosen uniformly on the block system, since the regular block arcs stay in the same compact tubes. The open-detector argument thus applies to each completion below. All the new seeds have polynomial-time names for each fixed cutoff, by hardwiring the finite prefix and using the same prefix algorithm thereafter. The cutoff can be arbitrarily large. No uniform bound on its description length is claimed.

**Preserve every history.** Resume the original target sequence. At the first new marker, increase the lower cutoff beyond the original next gap, then apply the full-orientation search as usual and continue indefinitely. Density guarantees success. The resulting seed gives the same decoded records and the same halting language. To see that it can be made distinct even without unique symbolic coding, take the increased cutoff so large that the lower duration bound for its intervening blocks exceeds the upper duration bound for the old next inter-marker time. The two trajectories have different elapsed times between the same consecutive raw crossing numbers. Arbitrarily many disjoint choices of these time ranges are possible.

**Truncate the language.** Put zeros everywhere after the retained prefix. Only finitely many raw markers remain in the future of launch. Every open-detector visit has to be associated to one of them, and a halt sector is entered at every halt record on its own address. Consequently the language consists exactly of the finitely many addresses with halt records in that prefix. It is decidable, even by simulating just the indicated finite list of pairs. This seed need not provide a next instruction after the prefix. It is used to test stability of reachability alone.

**Change one answer while preserving undecidability.** Fix a nonhalting word w₀. Choose a future record for it beyond the retained prefix. From that record on, give this word the halt label and retain the tape, head and scanned symbol at that chosen step, freezing the resulting configuration. Leave every other word's target sequence unchanged. Recompute the gaps after the cutoff using Section 2, allowing an enlarged cutoff if the new tolerance requires it. This is polynomial-time at the level of finite target prefixes since the chosen word and step are fixed. No decision of nonhalting occurs in this algorithm. The proof considers any word known mathematically to be nonhalting. The detector language is precisely the original halting set with w₀ added. A finite change cannot make an undecidable language decidable, since a decision procedure could be corrected at the exceptional word. Yet the trajectory for w₀ now gives an incorrect halt after an arbitrarily long correct prefix.

This proves Proposition C. At every nonhalting launch of B, every neighborhood contains a collision-free state reaching the detector, even within the displayed constraints. Hence a ball of launches preserving that negative answer cannot exist. A positive answer, in contrast, persists locally to its finite witness time by continuous dependence and openness. The perturbation changes the seed while keeping the input and its dilation fixed. It need not be another member of the original list of launches obtained by varying only the input. This is a boundary statement at the constructed nonhalting launches. It does not imply that all states avoiding the detector have empty interior in the full Newtonian phase space.

## 7. Interpretation and remaining gap

There are two distinct restrictions on the computation in the launch. Theorem A permits a different polynomial-time real state for each input. Theorem B requires a single polynomial-time computable vector and rational dilations only. Yet the fixed vector encodes a dovetailing of every computation. The input-dependent operation selects a stream. It does not alter the scale-free motion.

This directly answers one proposed test for genuine execution. Even forbidding the input-dependent part of preparation to simulate the supplied program does not exclude playback. The same dynamical method would encode deliberately incorrect traces if those traces were generated in place of the correct ones. A stronger causal criterion would need a separate specification.

Neither result yields exact rational positions and velocities. In B an invertible rational dilation preserves rationality in both directions. To obtain the original GUC-3P by this method one would need an appropriate rational Z or a different construction. Density of rational states only gives finite-window approximations. No claim of rational-launch undecidability, practical preparation or efficient physical runtime follows.

### Companion check

Run check_fixed_orbit.py using Python 3.10 or later with assertions enabled. Its exact rational examples test distinct input addresses, the two register margins and separation from other sectors. These are arithmetic checks only. The analytic proof uses the inequalities above and the dynamical construction of [2]. The checker and its reference output are archived at [CGUC-3P-Data.zip](https://axionic.org/papers/data/CGUC-3P-Data.zip); run `python3 -I check_fixed_orbit.py` and compare with results.txt.

### References

1. D. McFadzean, *The Gravitational Universality Conjecture*, Sections 1–3, [GUC-3P specification](https://axionic.org/papers/GUC-Specification.html).
2. *[Computable launches and phase selection in the planar three-body problem](https://axionic.org/papers/CWGUC-3P-Proof.html)*, CWGUC-3P revision 2, 21 December 2026, especially Sections 1–3, 6 and 7–10. This draft depends on its physical construction and local computability estimates. The new steering lemma replaces its Section 4.

Developed with ChatGPT. Gemini Neon reviewed revisions 1 and 2, including Proposition C in revision 2, conditional on H. Revision 3 clarifies the common detector, the quantifiers in Proposition C, the halt sectors and the scope of the perturbations. Claude Fable 5 reviewed revision 2 and the revision 3 changes, audited and reproduced the companion checker, and independently verified the encoding inequalities in exact arithmetic, reporting no invalid implication conditional on H. This is AI proof review; the dynamical input and the extension await independent mathematical refereeing and have not been formally verified.
