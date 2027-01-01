# The Necessity of Fallibilism

*Induction, Error Correction and the Conditions of Persistent Agency*

David McFadzean<br>
*Axionic Agency Lab*<br>
Research draft 0.3<br>
2027.01.01

## Abstract

An agent can predict correctly forever and still have a reason to keep checking. We establish this result in a binary decision problem where errors consume a finite reserve and the agent chooses which outcomes to observe. We characterize the environments in which finite bounds on both errors and observations are possible. We then consider a world that can change permanently at most once. An agent able to survive $R$ errors can guarantee persistence by checking every $R$ rounds. On the history where nothing ever changes, every policy offering that guarantee must eventually check at least this often. The argument supplies a conditional justification for preserving the capacity to detect and correct error. It leaves open which environmental regularities deserve belief.

## 1. A perfect record

A spacecraft draws power from one of two supply lines. Initially the left line is live. An automatic transfer may switch power to the right line at any time. Once made, the transfer is permanent.

The controller selects a line at the start of each cycle. A wrong selection consumes one unit of emergency power. The reserve can cover ten such cycles. At the end of any cycle the controller can run a diagnostic that identifies the live line. Without the diagnostic, the reserve masks the failure and the controller receives no indication that it chose incorrectly.

After a million cycles the controller has a perfect record. Every diagnostic has confirmed its expectation. Can it safely retire the diagnostic?

Consider the flight on which the transfer never occurs. This is the flight on which the controller will have to keep checking forever. On a flight where the transfer occurs, a single observation of the right line in service settles the matter permanently.

The asymmetry raises a question about the value of criticism. What can justify a continuing search for error when that search may yield an uninterrupted succession of confirmations?

We use *operational fallibilism* to mean preserving and exercising the capacity to detect and respond to failures of a current prediction. A controller can exhibit this behaviour without holding beliefs about its own reliability. The distinction limits what a mathematical result about controllers can establish about epistemology.

## 2. The decision problem

At round $t$ a deterministic agent chooses a binary action before learning the binary outcome. Matching costs nothing. A mismatch consumes one unit of an initial nonrenewable reserve $R$, a nonnegative integer. The agent survives $R$ errors and fails on the next. After acting it may query the outcome. Its decision to query must precede any information about that outcome.

The agent knows the time, its previous actions and the answers to its queries. It receives no separate error signal and cannot read its remaining reserve. In a binary problem either signal could reveal the outcome for free. Actions leave the environmental sequence unchanged. We count queries separately from errors and initially impose no resource cost for observing.

Let $C$ be a nonempty class of admissible infinite binary histories. A policy guarantees persistence if it survives every history in $C$. We ask when such a policy exists, allowing arbitrary causal functions and unlimited computation. An implementation also needs to compute its decisions in time.

The guarantee is a chosen objective. An agent might accept a small chance of destruction to reduce monitoring costs. Section 6 examines what such a concession buys. The existence of an agent supplies neither its risk tolerance nor the class of histories against which it seeks protection.

Our model combines the mistake bounds of online learning [1] with the option to request labels after prediction [2]. We seek uniform bounds on cumulative errors and queries over an infinite horizon. A vanishing average error rate can coexist with exhaustion of every finite reserve.

Reliability theory has long studied when to inspect for failures that only inspection reveals, including schedules chosen against the worst failure time [8] and schedules that minimize the maximum detection time [9]. That work optimizes costs or detection times. We ask what a finite reserve of errors requires of any policy, including one that adapts to what it observes.

## 3. Which inductive rule does survival favour?

First give the agent every outcome after it acts. Write $A$ for its prediction rule and $M_A$ for its cumulative errors.

$$
M_A(x_{1:n})=\sum_{t=1}^{n}\mathbf 1\lbrace A(x_{1:t-1})\ne x_t\rbrace.
$$

**Proposition 1 (Equal coverage).** Every deterministic policy survives exactly the following number of binary histories through round $n$.

$$
\left|\lbrace u\in\lbrace 0,1\rbrace^n:M_A(u)\le R\rbrace\right|
=\sum_{j=0}^{\min(R,n)}\binom nj.
$$

*Proof.* Encode each history by recording a one for every error and a zero for every success. To decode, run the policy on the prefix already reconstructed and invert its prediction whenever the next error bit is one. This gives a bijection. The surviving histories correspond exactly to strings with at most $R$ ones. The same argument works with selective observation because the decoder can simulate the query decisions. ∎

Switching policies gains exactly as many unrestricted finite histories as it loses. Counting supplies no reason to give those histories equal probability. A probability measure or a restriction on admissible histories can break the symmetry.

**Theorem 2 (Rule symmetry).** Fix any causal rule $f$ and allow every infinite history on which $f$ makes at most $K$ errors. The minimum reserve for guaranteed persistence is $K$. With that reserve, every successful full-feedback policy must agree with $f$ on every admissible prefix.

*Proof.* Following $f$ suffices. Every prefix of length $K$ can be extended by following $f$ forever, so any policy can be made wrong $K$ times initially.

Suppose a rival policy first deviates from $f$ on an admissible prefix where both have made $j$ errors. Supply the bit prescribed by $f$. The rival incurs one additional error. For the next $K-j$ rounds supply the opposite of the rival's prediction. This costs $f$ at most $K-j$ further errors, for a total of at most $K$. Continue by following $f$ forever. The history is admissible, and the rival has made at least $K+1$ errors on it. ∎

The same conclusion holds under selective observation. A policy that queries only some outcomes acts as a full-feedback policy that ignores the rest. If it guarantees persistence with reserve $K$, it too must agree with $f$ on every admissible prefix.

Given an initial bit, a bound on changes forces prediction by repetition. A bound on repetitions forces prediction by alternation. The construction works equally well for a rule that changes its prescription on a specified future date. Goodman's problem of which regularities deserve projection [3] survives even when the required action is unique.

Nor does a unique action determine a credence. Suppose a zero would leave a continuation requiring three units of reserve and a one would leave a continuation requiring ten. With ten units the agent must prepare for one. If zero occurs it retains nine units, more than enough. Preparing for zero risks entering the harder continuation with only nine. The agent could consistently assign zero a probability of 0.99999.

## 4. When experience is necessary

For two infinite sequences define their Hamming distance as the number of positions at which they disagree, possibly infinite.

$$
d(x,y)=\sum_{t\ge1}\mathbf 1\lbrace x_t\ne y_t\rbrace.
$$

The Hamming diameter of $C$ is the supremum of the distances between its members.

**Proposition 3 (No observation).** A fixed schedule of actions guarantees persistence with some finite reserve if and only if $C$ has finite Hamming diameter.

*Proof.* If every history lies within $R$ errors of the schedule, any two histories differ in at most $2R$ positions. Conversely, if the diameter is finite, use any member of $C$ as the schedule. The diameter bounds its errors. ∎

Devulapalli and Hanneke give the exact minimum number of errors without observation [10, Lemma B.2].

Two possible constant signals already have infinite diameter. One observation and one unit of reserve suffice to handle both. Dependence on experience can therefore amount to storing a single bit at the outset.

The cost of uncertainty can be higher. Given a common initial bit, suppose the signal either changes at most $K$ times or repeats at most $K$ times. With full feedback the exact reserve is

$$
2K+1.
$$

Every string of that many transitions contains at most $K$ changes or at most $K$ repetitions. Each can be extended under the corresponding rule, so the environment can force that many initial errors on any policy. Conversely, predict repetition until change number $K+1$ and then predict alternation. A history with more than $K$ changes has at most $K$ repetitions, so at most $K$ further errors are possible. This realizes the familiar sum-plus-one bound for combining two mistake-bounded classes [4].

Neither example settles when an agent must remain receptive to evidence indefinitely. For that we need to count observations.

## 5. When inquiry can end

A Hamming ball of radius $r$ contains every history differing from a specified sequence in at most $r$ positions. Its centre can be any fixed schedule of actions.

**Theorem 4 (Finite observation criterion).** There exists a policy with uniform finite bounds on both errors and queries if and only if finitely many Hamming balls of finite radius cover $C$. Equivalently, there exist finite $m$ and $r$ and schedules $s_1,\ldots,s_m$ satisfying

$$
C\subseteq\bigcup_{i=1}^{m}\lbrace x:d(x,s_i)\le r\rbrace.
$$

*Proof of necessity.* Suppose the policy uses at most $Q$ queries and incurs at most $R$ errors. Its possible answer transcripts form a binary decision tree of depth at most $Q$. The policy determines when to ask the next question from the answers already received and the clock. Each terminal transcript therefore determines an entire action schedule, including its actions before the last query. At most $2^Q$ schedules suffice, each with radius $R$.

*Proof of sufficiency.* Keep all $m$ centres as candidates. Whenever the remaining centres agree, take their common action without querying. Whenever they disagree, follow any remaining centre and query the outcome. Charge one discrepancy to each remaining centre that was wrong on that query. Eliminate a centre when its charges reach $r+1$.

Fix a centre that covers the actual history. It disagrees with that history at most $r$ times, so it is never eliminated and receives at most $r$ charges. Each of the other centres receives at most $r+1$. Every query charges at least one remaining centre, so the total number of queries is at most

$$
(m-1)(r+1)+r=m(r+1)-1.
$$

The same bound holds for errors. An error on a queried round is charged to the centre being followed. On an unqueried round the policy agrees with the covering centre, so an error there is one of that centre's own disagreements with the history. Those disagreements number at most $r$ over all rounds, and the other centres together receive at most $(m-1)(r+1)$ charges. ∎

For two constant signals, $m=2$ and $r=0$. The bound then gives the one query and one error found in Section 4.

The criterion can also be stated without centres. A ball of radius $r$ has diameter at most $2r$, and a set of finite diameter lies in a ball of finite radius around any of its members. Finite observation therefore suffices exactly when $C$ is a union of finitely many sets of finite Hamming diameter. Proposition 3 is the case of a single set.

Devulapalli and Hanneke [10] study the same form of feedback and characterize the optimal number of mistakes for each fixed query budget by a recursive quantity on query trees. Theorem 4 gives a geometric criterion for when some finite budget suffices.

The theorem concerns the existence of some finite budgets. It need not preserve the minimum reserve available under full feedback. Moreover, when the covering condition fails, no policy that guarantees persistence has a uniform finite query bound. By itself that failure does not identify a particular history on which every viable policy must query forever. The next example does.

## 6. The price of a perfect record

Return to the spacecraft. Denote the initial state by zero and the transferred state by one. The admissible histories are

$$
C=\lbrace 0^\infty\rbrace\cup\lbrace 0^n1^\infty:n\ge0\rbrace.
$$

The case $n=0$ is a transfer before the first selection. Every history is computable and eventually constant. Appendix A returns to this point, because a short description of every history does not make observation dispensable. Full feedback permits survival with one unit of reserve. Yet the histories with finite transfer dates have pairwise distances equal to the differences between their dates. A ball of radius $r$ can contain dates spanning at most $2r$ rounds. Finitely many such balls cannot cover the class.

**Theorem 5 (Sharp monitoring bound).** Let $R$ be a positive integer. On the all-zero history, every policy guaranteeing persistence must eventually query at least once in every $R$ consecutive rounds. If $Q(T)$ counts queries through round $T$ on that history, then

$$
\boxed{
\liminf_{T\to\infty}\frac{Q(T)}{T}\ge\frac1R.
}
$$

The bound is attainable.

*Proof.* On the all-zero history each choice of one is an error, so the policy can choose one at most $R$ times. After some finite round it always chooses zero. Suppose a block of $R$ consecutive rounds after that point contains no query. Consider a transfer at the beginning of the block.

The agent receives the same information throughout the block as on the all-zero history. It chooses zero $R$ times. Its next action is also zero because even a query on that next round would come after the action. It has now incurred at least $R+1$ errors. Thus every sufficiently late block of $R$ rounds contains a query. Partitioning the tail into disjoint blocks gives the frequency bound.

For equality, choose zero and check at rounds $R$, $2R$, $3R$ and so on until a one is observed. Then choose one forever and stop checking. A transfer at the first round after a check, or at the first round of all, costs exactly $R$ errors. A transfer at any other round costs fewer. ∎

With ten units of reserve, the controller must eventually check at least once in every ten consecutive cycles. More frequent checks early in the flight cannot purchase a longer unchecked interval later. Nor can the controller spend its whole reserve on the all-zero flight. It would then have to choose zero on the next cycle, and a transfer at that moment would destroy it. If it has spent $e$ units there, the same argument applies with the remaining $R-e$, and it must eventually check at least once in every $R-e$ consecutive cycles.

**Corollary.** If each diagnostic also consumes a fixed positive quantity of a finite, nonrenewable monitoring resource, no policy with finite emergency power guarantees indefinite operation in this environment.

The flight on which the reserve is never needed can require an unlimited cumulative expenditure on checking. A designer seeking indefinite operation must provide renewable monitoring, arrange for the transfer itself to produce an observable signal, permit action that works in either state, or relax the guarantee.

One way to relax the guarantee is to tolerate a small probability of destruction. This buys little if the tolerance must hold for every transfer date. Suppose a randomized policy survives each history in $C$ with probability at least $1-\delta$. On the all-zero history its long-run expected checking rate must still be at least $(1-\delta)/R$. Appendix B proves this and shows that the rate is attainable. Lin found the same rate for randomized patrols that must detect an attack of fixed duration [11]. Accepting a one percent risk on every flight therefore lowers the minimum expected rate by only one percent.

Averaging over transfer dates is different. Consider a Bayesian agent that minimizes its expected total cost, counting a fixed positive cost for each check and a fixed finite loss for destruction. It assigns positive prior probability to the transfer never occurring. As confirmations accumulate, the probability that a transfer will ever occur tends to zero. Once that probability times the loss falls below the cost of a single check, the agent does better to stop checking. What keeps the controller checking is its refusal to discount late transfers.

## 7. What has been justified?

Hume asked what warrants inference from observed cases to unobserved ones [5]. Pragmatic approaches associated with Reichenbach and developed by Schurz ask what predictive performance a method can secure relative to available alternatives [6]. Mortality introduces a separate question. How much error can accumulate before the method becomes useful?

Consider the class of all eventually constant sequences. Repeating the last observation eventually succeeds forever on each member. Yet every finite prefix can be extended by a constant tail. Whatever the policy, its first $R+1$ actions can all fail on a member of the class. No finite reserve guarantees survival. Eventual success can come too late for the learner that earned it.

The single-transfer world permits a stronger conclusion because the timing of a possible change remains open while the number of changes is bounded. A million confirmations and a trillion confirmations leave the same possibility of a transfer on the next cycle. Failing to notice it in time still exhausts the reserve.

The connection to Popper's emphasis on testing [7] deserves precision. The diagnostic tests whether the initial state still obtains. Observing a transfer would confirm a possibility already admitted by the model. The controller might be completely dogmatic about the reliability of the diagnostic, the permanence of a transfer and the adequacy of its two-state description. Nothing in the theorem requires it to entertain a rival theory of the apparatus.

This limitation explains why the controller can rationally stop checking after observing a transfer. Under the stipulated model, every remaining history then calls for the same action. To justify continued criticism of that model itself, we would need to admit additional possibilities and show how an agent could detect and survive them. Enlarging the class indiscriminately can destroy every guarantee.

The argument therefore supports a specific form of fallibilism. Suppose an agent seeks guaranteed persistence, a consequential change remains possible, and acting without news of that change would exhaust the reserve. The agent must then preserve a means of discovering the change soon enough to respond. Whether actual scientific institutions face analogous conditions is an empirical question.

## 8. Conclusion

On a successful flight the diagnostic may never once alter the controller's behaviour. Judging its value by the number of corrections it produced would assign it zero value. Retiring it would nevertheless destroy the guarantee that justified the design.

The controller can know exactly how its environment works and still need to investigate it indefinitely. Its reason for continuing is the combination of an unresolved possibility, a finite tolerance for error and a deadline for discovering a change. Until a transfer is observed, a perfect record leaves all three intact.

## Appendix A. What persistence implies about compression

For a fixed computable policy $A$, the error positions determine the history by Proposition 1. Given the horizon and reserve, the index of the error pattern supplies the following bound on the prefix Kolmogorov complexity of every history that $A$ survives through round $n$.

$$
K(x_{1:n}\mid A,n,R)
\le\left\lceil\log_2\sum_{j=0}^{\min(R,n)}\binom nj\right\rceil+O(1).
$$

An indefinitely surviving history has only finitely many error positions. A program can incorporate the complete list and simulate the policy, including its queries. Conversely, a computable history admits a policy that runs its generator and makes no errors. Write $S_\infty(A,R)$ for the set of infinite histories on which $A$ makes at most $R$ errors. Then

$$
\bigcup_{A\ \mathrm{computable}}\ \bigcup_{R\in\mathbb N}S_\infty(A,R)
=\lbrace x:x\text{ is a computable binary sequence}\rbrace.
$$

For a fixed policy and finite reserve the survival set is countable and has fair-coin measure zero. The result assumes no hidden input to the policy. It concerns the signal on which survival depends.

A short description can also provide a mistake bound when the learner has access to the right family. Give a finite set of deterministic predictors positive weights summing to at most one. Follow the weighted majority of those still consistent with the data and eliminate predictors contradicted by each observation. Under full feedback each majority error removes at least half the surviving mass. If a perfect predictor has initial weight $w$, the number of mistakes $M$ satisfies

$$
M\le\log_2(1/w).
$$

A prefix-free code permits a predictor with a code word of length $L$ to receive weight $2^{-L}$, giving a bound of $L$ mistakes when that predictor is perfect. This argument assumes the votes can be computed in time. No such bound can cover every computable history. For any fixed computable learner, a program can generate the opposite of its next action recursively. The resulting computable history defeats that learner forever.

The spacecraft illustrates a further distinction. Every possible flight has a short description given the transfer date or the fact that no transfer occurs. The controller on the all-zero flight can generate its entire correct action sequence by repeating a single bit. What it cannot obtain from the sequence of confirmations is a date after which testing becomes dispensable.

## Appendix B. Tolerating a small probability of failure

Return to the single-transfer class $C$ of Section 6. Let the policy randomize, with the history fixed in advance and independent of the policy's random choices.

**Proposition 6 (Small failure probability).** Let $R$ be a positive integer and $0\le\delta\lt 1$. If a randomized policy survives each history in $C$ with probability at least $1-\delta$, then its queries on the all-zero history satisfy

$$
\liminf_{T\to\infty}\frac{\mathbb E[Q(T)]}{T}\ge\frac{1-\delta}{R}.
$$

The bound is attainable.

*Proof.* Consider a run of the policy on the all-zero history and a block of $R$ consecutive rounds beginning at round $n$. Call the run unsettled at $n$ if it has made at most $R$ errors before round $n$ but chooses one at round $n$ or later. A run with at most $R$ errors in total eventually makes no more, and any other run eventually exceeds $R$ errors. Each run is therefore unsettled at only finitely many $n$, so the probability of being unsettled at $n$ tends to zero.

Suppose the run is not unsettled and the block contains no query. Compare the run that uses the same random choices when a transfer occurs at the beginning of the block. If the reserve was already exceeded before the block, both runs have failed. Otherwise the agent receives the same information in both and chooses zero until it is destroyed or through the round after the block, whichever comes first. A query on that last round would come after the action. Each of these choices is an error, so the agent is destroyed by the round after the block. The event therefore has probability at most $\delta$.

It follows that the block contains a query with probability at least $1-\delta$ minus a quantity that tends to zero. Partitioning the rounds into disjoint blocks and adding these probabilities gives the bound.

For equality, follow the periodic policy of Theorem 5 with probability $1-\delta$ and otherwise choose zero forever without checking. ∎

Lin [11, Theorems 2 and 3] obtained this rate for patrols in continuous time. With perfect detection and a long-run patrol rate $\lambda$, the best guaranteed probability of detecting an attack of duration $t$ is $\min(1,\lambda t)$. Setting $t=R$ and requiring probability $1-\delta$ gives the same threshold. Proposition 6 derives that requirement from adaptive prediction with a finite reserve of errors.

## References

1. Littlestone, N. (1988). [Learning Quickly When Irrelevant Attributes Abound: A New Linear-threshold Algorithm](https://www.cs.columbia.edu/~cs4252/pdf/winnow.pdf). *Machine Learning*, 2(4), 285–318.
2. Cesa-Bianchi, N., Lugosi, G. and Stoltz, G. (2005). [Minimizing Regret With Label Efficient Prediction](https://cesa-bianchi.di.unimi.it/Pubblicazioni/J22.pdf). *IEEE Transactions on Information Theory*, 51(6), 2152–2162.
3. Goodman, N. (1955). *Fact, Fiction, and Forecast*, chapter III. [Discussion of projectibility](https://plato.stanford.edu/entries/goodman/).
4. Alon, N., Beimel, A., Moran, S. and Stemmer, U. (2020). [Closure Properties for Private Classification and Online Prediction](https://proceedings.mlr.press/v125/alon20a.html). *Proceedings of Machine Learning Research*, 125, 119–152. Proposition 4.2 in the [arXiv version](https://arxiv.org/abs/2003.04509).
5. Hume, D. (1748). *An Enquiry concerning Human Understanding*, [Section IV](https://davidhume.org/texts/e/4).
6. Schurz, G. (2008). [The Meta-inductivist's Winning Strategy in the Prediction Game: A New Approach to Hume's Problem](https://doi.org/10.1086/592550). *Philosophy of Science*, 75(3), 278–305.
7. Popper, K. R. (1959). *The Logic of Scientific Discovery*. [Discussion of falsifiability and testing](https://plato.stanford.edu/entries/popper/).
8. Derman, C. (1961). [On Minimax Surveillance Schedules](https://doi.org/10.1002/nav.3800080409). *Naval Research Logistics Quarterly*, 8(4), 415–419.
9. Cohen, E., Hassidim, A., Kaplan, H., Mansour, Y., Raz, D. and Tzur, Y. (2014). [Probe Scheduling for Efficient Detection of Silent Failures](https://doi.org/10.1016/j.peva.2014.07.005). *Performance Evaluation*, 79, 73–89. [arXiv version](https://arxiv.org/abs/1302.0792).
10. Devulapalli, P. and Hanneke, S. (2024). [Learning from Snapshots of Discrete and Continuous Data Streams](https://proceedings.neurips.cc/paper_files/paper/2024/file/929814ae1e76ae131a473e3f30609fef-Paper-Conference.pdf). *Advances in Neural Information Processing Systems*, 37, 80082–80106.
11. Lin, K. Y. (2022). [Technical Note—Optimal Patrol of a Perimeter](https://doi.org/10.1287/opre.2021.2117). *Operations Research*, 70(5), 2860–2866. [arXiv version](https://arxiv.org/abs/1905.03600).

## Research status

This draft has not undergone independent review. The proofs are included for evaluation. Earlier work relates the guaranteed detection time of a fixed schedule to its checking frequency [9], characterizes prediction with a fixed query budget [10] and gives the rate in Proposition 6 for randomized patrols [11]. We have not found the sharp monitoring bound or its randomized version derived for adaptive policies with a finite reserve, but their priority remains unestablished.
