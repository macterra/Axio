# Lean verification of the decimal counterexample arithmetic

These proofs accompany [Sections 5–7 of the paper](../Sikora-Champernowne.md). From the repository root, run the following command with Lean 4.37.0 on the path.

```sh
bash papers/verification/SikoraCheck.sh
```

The script builds all three modules in a temporary directory using only the Lean standard library. The final lines of each module print the axioms used by the main results. The expected dependencies are drawn from `propext`, `Classical.choice` and `Quot.sound`.

## What is proved

- [Sikora.lean](Sikora.lean) computes the gcd of the two cubic values for every positive exponent. It proves the first exceptional block is 7,470 and checks the second modular test at block 21,287,726.
- [SikoraCounterexample.lean](SikoraCounterexample.lean) constructs the decimal prefixes by appending consecutive integers. At block 7,470, `cancellation` proves that the two coordinates of the reflected fraction have gcd 149,498,946. The theorem `fourFewer` proves that the reduced denominator returned by Lean has exactly four fewer digits than the total of the four proposed field lengths.
- [SikoraInterval.lean](SikoraInterval.lean) bounds the error using both ends of the decimal interval through block 7,471. This avoids evaluating the infinite decimal or computing its continued fraction.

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

## Scope

The files establish integer identities, rational reduction, endpoint inequalities and the floor calculation. The paper supplies the passage to the infinite decimal, the continued-fraction criterion, the identification of the neighboring records, and the exclusion of competing coefficients. Those steps remain outside the Lean proofs.
