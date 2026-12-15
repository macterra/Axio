# Lean verification of the exceptional decimal block

These proofs accompany [Sections 5–7 of the paper](../Sikora-Champernowne.md). From the repository root, run the following command with Lean 4.37.0 on the path.

```sh
bash papers/verification/SikoraCheck.sh
```

The script builds all seven modules in a temporary directory using only the Lean standard library. The final lines of each module print the axioms used by the main results. The expected dependencies are drawn from `propext`, `Classical.choice` and `Quot.sound`.

## Main result

Start with [SikoraRecords.lean](SikoraRecords.lean). The theorem `block7470` proves that the explicit fractions for decimal blocks 7,470 and 7,471 precede consecutive records. Between them, the largest partial quotient follows the reflected fraction at an odd coefficient index. Its length exceeds the nominal $J$ by nine digits. The reduced denominator of that fraction is four digits shorter than the proposed pattern. Every different intervening convergent has a following coefficient shorter than $J$ digits.

The theorem `missedPredictions` removes a possible ambiguity about indexing. For every $n\ge 3$, the denominator length differs from the sum of the four proposed field lengths at $n$. It lies strictly between the predictions for 7,469 and 7,470. The coefficient length lies between $J(7470)$ and $J(7471)$ and misses the entire nominal sequence.

## Proof files

- [Sikora.lean](Sikora.lean) computes the gcd of the two cubic values for every positive exponent. It proves the first exceptional block is 7,470 and checks the second modular test at block 21,287,726.
- [SikoraCounterexample.lean](SikoraCounterexample.lean) constructs the decimal prefixes by appending consecutive integers. At block 7,470, `cancellation` proves that the two coordinates of the reflected fraction have gcd 149,498,946. The theorem `fourFewer` proves that the reduced denominator returned by Lean has exactly four fewer digits than the total of the four proposed field lengths.
- [SikoraInterval.lean](SikoraInterval.lean) bounds the error using both ends of the decimal interval through block 7,471. This avoids evaluating the infinite decimal or computing its continued fraction.
- [SikoraDecimal.lean](SikoraDecimal.lean) constructs nested decimal intervals. It uses the run of zeros after each power of ten to prove that every rational eventually lies outside them.
- [SikoraCF.lean](SikoraCF.lean) proves a one-sided Legendre criterion by unwinding a unimodular pair with Euclidean division. The theorem `infiniteCF` produces a single continued-fraction prefix and next digit for the infinite decimal.
- [SikoraCompetition.lean](SikoraCompetition.lean) bounds every competing fraction by two determinant identities, controls the remaining decimal tail, and transfers the bound to both upper and lower convergents.
- [SikoraRecords.lean](SikoraRecords.lean) proves that each endpoint sets a record, rules out records in between, and checks both sequences of predicted lengths.

## Reading the interval proof

Let $P$ be the integer formed by concatenation through block 7,471, $A$ its digit count, and $z=j/h$ the reflected fraction with $h<0$ and reduced denominator $q$. For $X=x/10^A$ the code uses

$$
\operatorname{dist}(x)=10^A j-xh,\qquad
R_X(z)=\frac{10^A(-h)}{q^2\operatorname{dist}(x)}.
$$

The theorem `cylinder` bounds the scaled error at $P$ and $P+1$. Both endpoints lie above $z$. The theorem `reciprocalBounds` proves the two endpoint inequalities giving

$$
10^{J+8}+2<R_X(z)<10^{J+9}
$$

throughout the interval. The theorem `nineMore` gives $J+9$ digits for any integer satisfying the endpoint consequences of equation (5). The theorem `quotientDigits` also proves this digit count directly for $\lfloor R_X(z)-b/q\rfloor$ for every rational $x=P+t/u$ with $0\le t\le u$, $u>0$, and every integer $0\le b\le q$. Here $b$ plays the role of the preceding denominator.

## From intervals to continued fractions

The infinite decimal is represented by nested closed intervals. The predicate `Eventually` requires a test to hold at both endpoints of every sufficiently late block. The tests for a fixed continued-fraction prefix are strict linear inequalities in the point being tested. Thus they hold throughout the interval once both endpoints pass.

`Frame` builds adjacent convergents by the regular continued-fraction recurrence, starting with the integer part. For columns $a/b,p/d$ and a rational endpoint $x/y$, the next complete quotient is $(ay-bx)/(dx-py)$. The predicate `DigitAt` requires this quotient to lie strictly between $k$ and $k+1$ in the appropriate orientation. The proof chooses one $k$ before quantifying over later endpoints. `RecordAt` compares digits by the denominator of the preceding convergent. The denominators increase strictly beyond the initial possible tie at one.

## A shorter comparison at this block

Write $U/X$ for the left fraction, $E/W$ for the next block approximation in unreduced form, and $j/h$ for the reflected fraction. For a competitor $p/d$, put $k=Ud-Xp$, $e=Ed-Wp$, and $r=UW-XE$. Then

$$
Wk=rd+Xe, \qquad r(jd-hp)=(jW-hE)k-(Xj-Uh)e.
$$

If $d\ge X$ and the competitor differs from all three fractions, $k,e,jd-hp$ are nonzero integers. The triangle inequality gives

$$
W\le (|jW-hE|+|Xj-Uh|+1)d|e|.
$$

The two determinants on the right were already controlled by the residual and cancellation calculations. This gives a direct alternative to applying the comparison map twice at this block.

## Scope

The formalization uses the standard library and its own nested-interval and continued-fraction definitions. It does not import a real-number or continued-fraction library. It proves the local record statements without counting all earlier records. The ordinal labels 7,473 and 7,474 still rely on the paper. For Conjecture 8 the formal comparison uses the nominal $J(n)$ from Section 5. Its derivation from the earlier record length uses Theorem 1 in the paper. The general record classification across bases and the full family of decimal blocks remain outside these proofs.
