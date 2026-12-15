import Std

/-!
# Arithmetic for the Champernowne paper, Section 6

Run with Lean 4.37.0: lean papers/verification/Sikora.lean
Only the Lean standard library is needed.

The variable i is the paper's n - 1. The main result exactGCD gives the
full common divisor of the two cubic values for every positive i.
This is distinct from the gcd of the reflected convergent's coordinates.
For those coordinates, cancelOnce checks the 11393 factor at n = 7470
for the factored forms given in Section 6. doubleHit checks the zero
residue in (11) at n = 21287726. The continued-fraction, analytic and
digit-length arguments are outside this file.
-/

namespace Sikora
def F (x : Int) : Int := 10*x^3 - 11*x^2 + 12*x - 2

theorem reduceExp (a m t n : Nat) (h : a^t % m = 1) :
    a^n % m = a^(n % t) % m := by
  conv => lhs; rw [← Nat.mod_add_div n t, Nat.pow_add, Nat.pow_mul, Nat.mul_mod]
  rw [Nat.pow_mod (a^t), h, Nat.one_pow, ← Nat.mul_mod, Nat.mul_one]

-- Factoring a difference of cubic values avoids any primality hypothesis.
theorem cubicCongr (x y m : Int) (h : x % m = y % m) : F x % m = F y % m := by
  have diff : m ∣ x-y :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h)
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  apply Int.emod_eq_zero_of_dvd
  rw [show F x - F y = (x-y)*(10*(x^2+x*y+y^2)-11*(x+y)+12) by unfold F; grind]
  exact Int.dvd_mul_of_dvd_left diff

theorem cubicMod (x m : Int) : F (x % m) % m = F x % m :=
  cubicCongr _ _ _ (Int.emod_emod x m)

def both (m i : Nat) : Bool :=
  let x : Int := ↑(10^i % m : Nat)
  F x % m == 0 && F (10*x) % m == 0

-- Use a balanced tree to keep the kernel evaluation stack shallow.
def checkRange (f : Nat → Bool) (lo : Nat) : Nat → Bool
  | 0 => f lo
  | d+1 => checkRange f lo d && checkRange f (lo+2^d) d

theorem rangeSound {f : Nat → Bool} {i lo d : Nat}
    (h : checkRange f lo d = true) (a : lo ≤ i) (b : i < lo + 2^d) :
    f i = true := by
  induction d generalizing lo with
  | zero =>
    have : i = lo := by simp at b; omega
    rw [this]; exact h
  | succ d ih =>
    simp only [checkRange, Bool.and_eq_true] at h
    rw [Nat.pow_succ] at b
    by_cases c : i < lo + 2^d
    · exact ih h.1 a c
    · exact ih h.2 (by omega) (by omega)

def test (i : Nat) : Bool :=
  i >= 11392 || (both 11393 i == (i == 7469))

def hit (m i : Nat) : Prop :=
  (m : Int) ∣ F (10^i) ∧ (m : Int) ∣ F (10^(i+1))

theorem bothSpec (m i : Nat) : both m i = true ↔ hit m i := by
  simp only [both, hit, Bool.and_eq_true, beq_iff_eq, Int.natCast_emod, Int.natCast_pow]
  have fac : (↑(10 : Nat) : Int) = 10 := rfl
  rw [fac, cubicMod, Int.pow_succ, Int.mul_comm ((10 : Int)^i)]
  have eq : ∀ x : Int, F (10 * (x % (m : Int))) % m = F (10*x) % m := by
    intro x
    rw [← cubicMod (10 * (x % (m : Int))), ← cubicMod (10*x),
      Int.mul_emod 10 (x % (m : Int)), Int.emod_emod, ← Int.mul_emod]
  rw [eq]
  exact and_congr ⟨Int.dvd_of_emod_eq_zero, Int.emod_eq_zero_of_dvd⟩
                  ⟨Int.dvd_of_emod_eq_zero, Int.emod_eq_zero_of_dvd⟩

theorem bothReduce (m t i : Nat) (h : 10^t % m = 1) :
    both m i = both m (i % t) := by
  unfold both
  rw [reduceExp 10 m t i h]

set_option maxHeartbeats 4000000 in
private theorem period : checkRange test 0 14 = true := by decide +kernel

/-- All simultaneous hits, including the converse, by one period of powers. -/
theorem collisionIff (i : Nat) :
    hit 11393 i ↔ i % 11392 = 7469 := by
  rw [← bothSpec, bothReduce 11393 11392 i (by decide +kernel)]
  have h := Nat.mod_lt i (show 0 < 11392 by decide)
  have cert := rangeSound (i := i%11392) period (Nat.zero_le _) (by omega)
  simp [test, show ¬ (i % 11392 >= 11392) by omega] at cert
  rw [cert]
  simp

/-- An integral Bézout certificate. The smaller constant suffices in place
of the Sylvester determinant for bounding possible common divisors. -/
theorem cubicBound (x d : Int) (h : d ∣ F x) (k : d ∣ F (10*x)) :
    d ∣ (2 * 3^2 * 157 * 11393 : Int) := by
  have id :
      2 * 3^2 * 157 * 11393 =
      (-676500000*x^2 - 58795000*x - 16786900) * F x +
      (676500*x^2 - 610940*x + 688591) * F (10*x) := by
    unfold F
    grind
  rw [id]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_right h) (Int.dvd_mul_of_dvd_right k)

def test157 (i : Nat) : Bool := i >= 78 || !both 157 i

theorem no157 (i : Nat) : ¬ hit 157 i := by
  have table : checkRange test157 0 7 = true := by decide +kernel
  have h := Nat.mod_lt i (show 0 < 78 by decide)
  have cert := rangeSound (i := i%78) table (Nat.zero_le _) (by omega)
  simp [test157, show ¬ (i % 78 >= 78) by omega] at cert
  rw [← bothSpec, bothReduce 157 78 i (by decide +kernel), cert]
  decide

theorem firstBlock :
    hit 11393 (7470-1) ∧ ∀ n : Nat, 1 ≤ n → n < 7470 → ¬hit 11393 (n-1) := by
  constructor
  · exact (collisionIff _).mpr (by decide)
  · intro n _ h
    rw [collisionIff, Nat.mod_eq_of_lt (show n-1 < 11392 by omega)]
    omega

-- The two candidate moduli have no proper positive divisors.
def divisorTest (q d : Nat) : Bool := d ≤ 1 || q ≤ d || q % d != 0

theorem noProperDivisor (q : Nat) (small : q < 2^14)
    (cert : checkRange (divisorTest q) 0 14 = true)
    (d : Nat) (hd : 1 < d) (lt : d < q) : ¬ d ∣ q := by
  have test := rangeSound (i := d) cert (Nat.zero_le _) (by omega)
  simp [divisorTest, show ¬ d ≤ 1 by omega, show ¬ q ≤ d by omega] at test
  exact fun h => test (Nat.mod_eq_zero_of_dvd h)

theorem primes (q : Nat) (hq : q = 157 ∨ q = 11393) :
    1 < q ∧ ∀ d : Nat, 1 < d → d < q → ¬ d ∣ q := by
  rcases hq with rfl | rfl
  · exact ⟨by decide, noProperDivisor _ (by decide) (by decide +kernel)⟩
  · exact ⟨by decide, noProperDivisor _ (by decide) (by decide +kernel)⟩

theorem coprimeOfMiss (m q : Nat) (hq : q = 157 ∨ q = 11393)
    (miss : ¬q ∣ m) : m.Coprime q := by
  have h := primes q hq
  have dq := Nat.gcd_dvd_right m q
  have pos := Nat.gcd_pos_of_pos_right m (show 0 < q by omega)
  have le := Nat.le_of_dvd (show 0 < q by omega) dq
  have ne : m.gcd q ≠ q := by
    intro eq
    exact miss (eq ▸ Nat.gcd_dvd_left m q)
  rw [Nat.coprime_iff_gcd_eq_one]
  apply Classical.byContradiction
  intro hx
  exact h.2 _ (by omega) (by omega) dq

theorem always18 (i : Nat) (hi : 0 < i) : hit 18 i := by
  have rem (k : Nat) : 10^(k+1) % 18 = 10 := by
    induction k with
    | zero => decide
    | succ k ih =>
      rw [Nat.pow_succ, Nat.mul_mod, ih]
  rw [← bothSpec]
  unfold both
  cases i with
  | zero => omega
  | succ i => rw [rem]; decide

/-- Exact common divisor at every consecutive pair of positive powers. -/
theorem exactGCD (i : Nat) (hi : 0 < i) :
    Int.gcd (F (10^i)) (F (10^(i+1))) =
    if i % 11392 = 7469 then 18 * 11393 else 18 := by
  let g := Int.gcd (F (10^i)) (F (10^(i+1)))
  have key (q : Nat) : q ∣ g ↔ hit q i := Int.dvd_gcd_iff
  have all : g ∣ 18*11393*157 := by
    apply Int.natCast_dvd_natCast.mp
    rw [show (↑(18*11393*157 : Nat) : Int) = 2 * 3^2 * 157 * 11393 by decide]
    apply cubicBound (10^i) _ (Int.gcd_dvd_left _ _)
    rw [Int.mul_comm, ← Int.pow_succ]
    exact Int.gcd_dvd_right _ _
  have miss : ¬157 ∣ g := fun h => no157 i ((key 157).mp h)
  have upper := (coprimeOfMiss g 157 (.inl rfl) miss).dvd_of_dvd_mul_right all
  have base := (key 18).mpr (always18 i hi)
  have cond := (key 11393).trans (collisionIff i)
  split
  next h =>
    exact Nat.dvd_antisymm upper
      ((show Nat.Coprime 18 11393 by decide).mul_dvd_of_dvd_of_dvd base (cond.mpr h))
  next h =>
    have cp := coprimeOfMiss g 11393 (.inr rfl) (fun d => h (cond.mp d))
    exact Nat.dvd_antisymm (cp.dvd_of_dvd_mul_right upper) base

/-! ## The first exceptional block -/

def p : Nat := 11393
def L : Int := ↑(10^7469 : Nat)
def B : Int := 10*L
def T : Nat := 9*7470*10^7469 - 1

theorem powerT : (10 : Int)^T % p = 5163 := by
  rw [show (10 : Int) = ↑(10 : Nat) by rfl, ← Int.natCast_pow, ← Int.natCast_emod]
  rw [reduceExp 10 p 11392 T (by decide +kernel),
      show T % 11392 = 10623 by decide +kernel]
  decide +kernel

def first : Int := F B * (L-1)^2
def second : Int := F L * (10*B-1)^2

theorem residue : (first - 10^T * second) % (p : Int)^2 = 53182524 := by
  have h : (p : Int) ∣ second := Int.dvd_of_emod_eq_zero (by decide +kernel)
  have h' : (p : Int) ∣ (10 : Int)^T - 5163 :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
      (powerT.trans (by decide +kernel)))
  have h'' : (p : Int)^2 ∣ (first - 10^T * second) - (first - 5163 * second) := by
    rw [show ∀ a b c : Int, (a-b*c)-(a-5163*c) = (b-5163)*(-c) by intro a b c; grind,
      Int.pow_succ, Int.pow_one]
    exact Int.mul_dvd_mul h' (Int.dvd_neg.mpr h)
  exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    (Int.emod_eq_zero_of_dvd h'')).trans (by decide +kernel)


-- Removing units cannot create an extra factor of p.
theorem exactFactor (z : Nat) :
    (p : Int) ∣ 45 * 10^z * (B-1)^2 * (first - 10^T * second) ∧
    ¬ (p : Int)^2 ∣ 45 * 10^z * (B-1)^2 * (first - 10^T * second) := by
  let d : Int := first - 10^T * second
  let a : Int := 45 * 10^z * (B-1)^2
  have adjust : (p : Int)^2 ∣ d - 53182524 :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
      (residue.trans (by decide +kernel)))
  have p2 : (p : Int) ∣ (p : Int)^2 := by decide +kernel
  have pd : (p : Int) ∣ d := by
    have h : (p : Int) ∣ (53182524 : Int) := by decide +kernel
    simpa using Int.dvd_add (Int.dvd_trans p2 adjust) h
  refine ⟨Int.dvd_mul_of_dvd_right pd, ?_⟩
  intro h
  have ha : (p^2).Coprime a.natAbs := by
    unfold a
    rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow 10]
    exact ((show (p^2).Coprime (45 : Int).natAbs by decide +kernel).mul_right
      ((show (p^2).Coprime (10 : Int).natAbs by decide +kernel).pow_right z)).mul_right
        (by decide +kernel)
  have hd : (p : Int)^2 ∣ d := by
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_natCast]
    apply ha.dvd_of_dvd_mul_left
    rw [← Int.natAbs_mul, ← Int.natAbs_natCast (p^2), Int.natCast_pow, Int.natAbs_dvd_natAbs]
    exact h
  have hz : d % (p : Int)^2 = 0 := Int.emod_eq_zero_of_dvd hd
  exact (show (53182524 : Int) ≠ 0 by decide) (residue.symm.trans hz)

/-- In the paper, take a = P and b = A * u₀ * (9 * 10^(Z+1) / 4).
The proof works for arbitrary integer multipliers, since both numerator
terms are multiples of p and the denominator has exactly one factor p.
The exponent z here is the paper's Z, not the reflected rational. -/
theorem cancelOnce (z : Nat) (a b : Int) :
    let j := 9*(B-1)^2*F B*a - b*F L
    let h := 45*10^z*(B-1)^2*(first - 10^T*second)
    p ∣ Int.gcd j h ∧ ¬ p^2 ∣ Int.gcd j h := by
  intro j h
  have hj : (p : Int) ∣ j := by
    have hb : (p : Int) ∣ F B := Int.dvd_of_emod_eq_zero (by decide +kernel)
    have hl : (p : Int) ∣ F L := Int.dvd_of_emod_eq_zero (by decide +kernel)
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_right hb))
      (Int.dvd_mul_of_dvd_right hl)
  refine ⟨Int.dvd_gcd hj (exactFactor z).1, fun sq => (exactFactor z).2 ?_⟩
  rw [← Int.natCast_pow]
  exact (Int.dvd_gcd_iff.mp sq).2

/-! ## The second residue test, without expanding astronomical powers -/

def powTen (m : Nat) : Nat → Nat → Nat
  | 0, n => 10^n % m
  | d+1, n => (10^(n%2) * (powTen m d (n/2))^2) % m

theorem powTenEq (m d n : Nat) : 10^n % m = powTen m d n := by
  induction d generalizing n with
  | zero => rfl
  | succ d ih =>
    rw [powTen, ← ih]
    conv => lhs; rw [← Nat.mod_add_div n 2, Nat.pow_add, Nat.mul_comm 2, Nat.pow_mul]
    rw [Nat.mul_mod, Nat.pow_mod (10^(n/2)), ← Nat.mul_mod]

def phi : Nat := p*(p-1)
def bigN : Nat := 21287726

theorem intModPow (a e m v : Nat) (h : a^e % m = v) :
    (a : Int)^e % m = (v : Int) := by
  rw [← Int.natCast_pow, ← Int.natCast_emod, h]

theorem bigPowerAux (a : Nat) (ha : a % phi = 35235072) :
    (10 : Int)^(a-1) % (p^2 : Nat) = 79439476 := by
  have per : 10^phi % p^2 = 1 := (powTenEq _ 30 _).trans (by decide +kernel)
  have step : (a-1) % phi = 35235071 := by
    unfold phi p at *
    omega
  apply intModPow 10 _ _ 79439476
  rw [reduceExp 10 (p^2) phi (a-1) per, powTenEq _ 30, step]
  decide +kernel

theorem bigPower :
    (10 : Int)^(9*bigN*10^(bigN-1)-1) % (p^2 : Nat) = 79439476 := by
  apply bigPowerAux (9*bigN*10^(bigN-1))
  rw [Nat.mul_mod, powTenEq _ 30]
  decide +kernel

theorem bigL : (10 : Int)^(bigN-1) % (p^2 : Nat) = 76293962 :=
  intModPow 10 _ _ 76293962 ((powTenEq _ 30 _).trans (by decide +kernel))
def discr (x y : Int) := F (10*x)*(x-1)^2 - y*F x*(100*x-1)^2

theorem discrCongr (x y x' y' m : Int) (a : x % m = x' % m) (b : y % m = y' % m) :
    discr x y % m = discr x' y' % m := by
  have mul {r s t u : Int} (h : r % m = s % m) (k : t % m = u % m) :
      (r*t) % m = (s*u) % m := by rw [Int.mul_emod, Int.mul_emod s, h, k]
  have sub {r s t u : Int} (h : r % m = s % m) (k : t % m = u % m) :
      (r-t) % m = (s-u) % m := by rw [Int.sub_emod, Int.sub_emod s, h, k]
  have sq {r s : Int} (h : r % m = s % m) : r^2 % m = s^2 % m := by
    rw [show ∀ i : Int, i^2=i*i by intro i; grind, show s^2=s*s by grind]
    exact mul h h
  exact sub (mul (cubicCongr _ _ _ (mul rfl a)) (sq (sub a rfl)))
    (mul (mul b (cubicCongr _ _ _ a)) (sq (sub (mul rfl a) rfl)))

theorem doubleHit :
    discr (10^(bigN-1)) (10^(9*bigN*10^(bigN-1)-1)) % (p^2 : Nat) = 0 := by
  have eq := discrCongr _ _ 76293962 79439476 (↑(p^2 : Nat))
    (bigL.trans (by decide +kernel)) (bigPower.trans (by decide +kernel))
  exact eq.trans (by decide +kernel)

#print axioms exactGCD
#print axioms firstBlock
#print axioms cancelOnce
#print axioms doubleHit

end Sikora
