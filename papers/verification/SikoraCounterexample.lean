import Sikora

/-!
# Exact reduction at decimal block 7470

This file constructs the integers in Section 6 from decimal blocks.
The general determinant argument bounds the common divisor by the square
of the coefficient gcd. At this block the only possible extra factors
are 2, 3 and 11393. Eliminating all three gives cancellation. The theorem
fourFewer compares the reduced denominator with the four field lengths
of Conjecture 10. It does not identify the continued-fraction index.
-/
namespace Sikora.Counterexample

def D : Int := 9 * (B-1)^2 * F B
def K : Int := 9 * (10*B-1)^2 * F L
def g : Nat := 13122 * p

theorem coeffGcd (r : Nat) : Int.gcd D (K*10^r) = g := by
  let d := D / (g : Int)
  let a := K / (g : Int)
  have hd : D = (g : Int)*d := by unfold d; decide +kernel
  have ha : K = (g : Int)*a := by unfold a; decide +kernel
  have h1 : d.natAbs.Coprime a.natAbs := by unfold d a; decide +kernel
  have h2 : d.natAbs.Coprime (10 : Int).natAbs := by unfold d; decide +kernel
  have h3 := h1.mul_right (h2.pow_right r)
  rw [← Int.natAbs_pow, ← Int.natAbs_mul] at h3
  have h4 : Int.gcd d (a*10^r) = 1 := h3
  rw [hd, ha, Int.mul_assoc, Int.gcd_mul_left, h4, Nat.mul_one, Int.natAbs_natCast]

theorem primitive {d t a b : Int} (hab : Int.gcd a b = 1)
    (ha : d ∣ t*a) (hb : d ∣ t*b) : d ∣ t := by
  have h := Int.dvd_coe_gcd ha hb
  rw [Int.gcd_mul_left, hab, Nat.mul_one] at h
  exact Int.dvd_natAbs.mp h

theorem transfer {d a c u v P Q : Int} (hw : Int.gcd P Q = 1)
    (hj : d ∣ a*P - c*u) (hh : d ∣ a*Q - c*v) (hc : d ∣ c) : d ∣ a := by
  apply primitive hw
  · simpa using Int.dvd_add hj (Int.dvd_mul_of_dvd_left (c := u) hc)
  · simpa using Int.dvd_add hh (Int.dvd_mul_of_dvd_left (c := v) hc)

theorem crossBound {a c u v P Q : Int} (hw : Int.gcd P Q = 1)
    (hc : (v*P-u*Q) ∣ c) :
    Int.gcd (a*P-c*u) (a*Q-c*v) ∣ (Int.gcd a c)^2 := by
  let d := Int.gcd (a*P-c*u) (a*Q-c*v)
  let f := Int.gcd a c
  let k := v*P-u*Q
  have hj : (d : Int) ∣ a*P-c*u := Int.gcd_dvd_left _ _
  have hh : (d : Int) ∣ a*Q-c*v := Int.gcd_dvd_right _ _
  have h₁ : (d : Int) ∣ a*k := by
    rw [show a*k = v*(a*P-c*u)-u*(a*Q-c*v) by unfold k; grind]
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_right hj) (Int.dvd_mul_of_dvd_right hh)
  have h₂ : (d : Int) ∣ c*k := by
    rw [show c*k = Q*(a*P-c*u)-P*(a*Q-c*v) by unfold k; grind]
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_right hj) (Int.dvd_mul_of_dvd_right hh)
  have h₃ := Int.dvd_coe_gcd h₁ h₂
  rw [Int.gcd_mul_right, Int.natCast_mul, ← Int.natAbs_of_nonneg (Int.natCast_nonneg f),
      ← Int.natCast_mul, ← Int.natAbs_mul, Int.dvd_natAbs] at h₃
  have h₄ : (d : Int) ∣ f*c := Int.dvd_trans h₃ (Int.mul_dvd_mul_left _ hc)
  have h₅ : (d : Int) ∣ (f : Int)*a := by
    apply transfer (c := (f : Int)*c) (u := u) (v := v) hw
    · rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_sub]
      exact Int.dvd_mul_of_dvd_right hj
    · rw [Int.mul_assoc, Int.mul_assoc, ← Int.mul_sub]
      exact Int.dvd_mul_of_dvd_right hh
    · exact h₄
  have h₆ := Int.dvd_gcd h₅ h₄
  rw [Int.gcd_mul_left, Int.natAbs_natCast] at h₆
  rw [Nat.pow_two]
  exact h₆

private theorem squeeze (n : Nat) (lo : g ∣ n) (hi : n ∣ g^2)
    (h₂ : ¬ 2*g ∣ n) (h₃ : ¬ 3*g ∣ n) (hp : ¬ p*g ∣ n) : n = g := by
  obtain ⟨t, rfl⟩ := lo
  have miss (a : Nat) (h : ¬ a*g ∣ g*t) : ¬ a ∣ t := by
    intro hd
    exact h (by rw [Nat.mul_comm a]; exact Nat.mul_dvd_mul_left _ hd)
  have small (a : Nat) (ha : a = 2 ∨ a = 3) (h : ¬ a ∣ t) : t.Coprime a := by
    have hd := Nat.gcd_dvd_right t a
    have he := Nat.gcd_dvd_left t a
    have hl := Nat.gcd_le_right t (n := a) (by omega)
    change Nat.gcd t a = 1
    have ne : Nat.gcd t a ≠ a := fun eq => h (eq ▸ he)
    have nz : Nat.gcd t a ≠ 0 := by intro eq; rw [eq] at hd; simp at hd; omega
    have aux : Nat.gcd t a ≠ 2 := by intro eq; rw [eq] at hd; omega
    omega
  have co : t.Coprime g :=
    ((small 2 (.inl rfl) (miss 2 h₂)).mul_right
      ((small 3 (.inr rfl) (miss 3 h₃)).pow_right 8)).mul_right
        (coprimeOfMiss t p (.inr rfl) (miss p hp))
  have ht : t ∣ g := Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < g)
    (by rw [Nat.pow_two] at hi; exact hi)
  have one : t = 1 := (Nat.gcd_eq_left ht).symm.trans co
  rw [one, Nat.mul_one]

theorem reflectionGcd {P Q u v : Int} {r z : Nat}
    (hw : Int.gcd P Q = 1) (hx : Int.gcd u v = 1)
    (hr : 0 < r) (hk : v*P-u*Q ∣ K*10^r)
    (hh : D*Q-K*10^r*v = 45*10^z*(B-1)^2*(first - 10^T*second)) :
    Int.gcd (D*P-K*10^r*u) (D*Q-K*10^r*v) = g := by
  apply squeeze
  · have hd : (g : Int) ∣ D := coeffGcd r ▸ Int.gcd_dvd_left D (K*10^r)
    have hc : (g : Int) ∣ K*10^r := coeffGcd r ▸ Int.gcd_dvd_right D (K*10^r)
    exact Int.dvd_gcd (Int.dvd_sub (Int.dvd_mul_of_dvd_left hd) (Int.dvd_mul_of_dvd_left hc))
      (Int.dvd_sub (Int.dvd_mul_of_dvd_left hd) (Int.dvd_mul_of_dvd_left hc))
  · rw [← coeffGcd r]
    exact crossBound hw hk
  · intro h
    obtain ⟨hj, he⟩ := Int.dvd_gcd_iff.mp h
    apply (show ¬ (↑(2*g) : Int) ∣ D by decide +kernel)
    apply transfer hw hj he
    cases r with
    | zero => omega
    | succ r =>
      rw [Int.pow_succ, Int.mul_comm (10^r) 10, ← Int.mul_assoc]
      exact Int.dvd_mul_of_dvd_left (by decide +kernel)
  · intro h
    obtain ⟨hj, he⟩ := Int.dvd_gcd_iff.mp (Nat.dvd_trans (by decide : 19683 ∣ 3*g) h)
    have hc : (19683 : Int) ∣ K*10^r := by
      apply transfer (c := D) (u := P) (v := Q) hx
      · simpa only [Int.neg_sub] using! Int.dvd_neg.mpr hj
      · simpa only [Int.neg_sub] using! Int.dvd_neg.mpr he
      · decide +kernel
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_pow] at hc
    exact (show ¬ (19683 : Int).natAbs ∣ K.natAbs by decide +kernel)
      (((show (19683 : Int).natAbs.Coprime (10 : Int).natAbs by decide).pow_right r).dvd_of_dvd_mul_right hc)
  · intro h
    have he := (Int.dvd_gcd_iff.mp (Nat.dvd_trans (by decide : p^2 ∣ p*g) h)).2
    rw [hh, Int.natCast_pow] at he
    exact (exactFactor z).2 he

/-! ## The size of the reduced denominator -/

def R := 45*(B-1)^2*second
def S := 45*(B-1)^2*first

private theorem sandwich {r s f b t : Int} (hb : 0 < b) (ht : 10 ≤ t)
    (hs : 0 ≤ s) (hl : 29*f ≤ 10*r-s) (hu : 10*r ≤ 31*f) :
    29*(b*t*f) ≤ 10*(b*(t*r-s)) ∧ 10*(b*(t*r-s)) ≤ 31*(b*t*f) := by
  have aux := Int.mul_le_mul_of_nonneg_right ht hs
  have h₁ := Int.mul_le_mul_of_nonneg_left hl (by omega : 0 ≤ t)
  have h₂ := Int.mul_le_mul_of_nonneg_left hu (by omega : 0 ≤ t)
  have h₃ : 29*(t*f) ≤ 10*(t*r-s) := by grind
  have h₄ : 10*(t*r-s) ≤ 31*(t*f) := by grind
  have h₅ := Int.mul_le_mul_of_nonneg_left h₃ (Int.le_of_lt hb)
  have h₆ := Int.mul_le_mul_of_nonneg_left h₄ (Int.le_of_lt hb)
  constructor <;> grind

private theorem regroup (x y b t u : Int) :
    -(45*b*u*(x-t*y)) = b*(t*(45*u*y)-45*u*x) := by grind

def H (z : Nat) : Int := 45*10^z*(B-1)^2*(first - 10^T*second)

def scale (z : Nat) : Nat := 10^(z+T+52283)

theorem bounds (z : Nat) :
    29*(g*scale z : Nat) ≤ 10*(-H z) ∧ 10*(-H z) ≤ 31*(g*scale z : Nat) := by
  have ht : 10 ≤ (10 : Int)^T := by
    have aux (n : Nat) (hn : 0 < n) : 10 ≤ (10 : Int)^n := by
      cases n with
      | zero => omega
      | succ n =>
        rw [Int.pow_succ]
        have hp : 0 < (10 : Int)^n := Int.pow_pos (by decide)
        omega
    exact aux T (by decide +kernel)
  have hb := sandwich (r := R) (s := S) (f := g*(10 : Int)^52283)
    (b := (10 : Int)^z) (Int.pow_pos (by decide)) ht
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
  have hm (a b c d : Int) : a*(b*c*d) = b*c*(a*d) := by grind
  unfold H scale
  rw [regroup, Int.natCast_mul, Int.natCast_pow, Int.pow_add, Int.pow_add, hm]
  exact hb

/-- A positive integer with exactly d decimal digits. -/
def Digits (q d : Nat) : Prop := 10^(d-1) ≤ q ∧ q < 10^d

private theorem normalize {j h : Int} {d f : Nat} (hg : Int.gcd j h = d)
    (hd : 0 < d) (hf : 0 < f)
    (hb : 29*(d*f : Nat) ≤ 10*(-h) ∧ 10*(-h) ≤ 31*(d*f : Nat)) :
    let q := (Rat.divInt j h).den
    29*f ≤ 10*q ∧ 10*q ≤ 31*f := by
  intro q
  have hpos := Nat.mul_pos hd hf
  have hn : h < 0 := by omega
  have he : q = h.natAbs / d := by
    unfold q
    rw [Rat.den_divInt, ite_eq_right (by omega), Int.gcd_comm, hg]
  have hq : d*q = h.natAbs := by
    rw [he, Nat.mul_div_cancel' (hg ▸ Int.gcd_dvd_natAbs_right j h : d ∣ h.natAbs)]
  have hl : 29*(d*f) ≤ 10*(d*q) := by omega
  have hu : 10*(d*q) ≤ 31*(d*f) := by omega
  rw [Nat.mul_left_comm 29, Nat.mul_left_comm 10] at hl
  rw [Nat.mul_left_comm 10, Nat.mul_left_comm 31] at hu
  exact ⟨Nat.le_of_mul_le_mul_left hl hd, Nat.le_of_mul_le_mul_left hu hd⟩

theorem denBounds {j : Int} {z : Nat} (hg : Int.gcd j (H z) = g) :
    let q := (Rat.divInt j (H z)).den
    29*scale z ≤ 10*q ∧ 10*q ≤ 31*scale z :=
  normalize hg (by decide) (Nat.pow_pos (by decide)) (bounds z)

theorem denDigits {j : Int} {z : Nat} (hg : Int.gcd j (H z) = g) :
    Digits (Rat.divInt j (H z)).den (z+T+52284) := by
  have hb := denBounds hg
  dsimp only [scale] at hb
  unfold Digits
  rw [show z+T+52284-1 = z+T+52283 by omega, Nat.pow_succ 10 (z+T+52283)]
  have hp : 0 < 10^(z+T+52283) := Nat.pow_pos (by decide)
  constructor <;> omega

/-! ## Constructing the two input fractions

For a block starting with l, the previous two entries are l-2 and l-1.
Writing a for one plus the prefix before them, the new prefix is
a*l²-l-1. The coordinates below divide both terms by 2*l. -/

def ending (l a : Int) := a*l^2-l-1
def offset (l : Int) := 9-35*l-50*l^2
def num (l a : Int) := a*(l/2)*(10*l-1)^2 + offset l
def den (l : Int) (e : Nat) := 5*10^e*(10*l-1)^2

theorem numIdentity {l : Int} (h : 2*(l/2) = l) (a : Int) :
    2*l*num l a = ending l a*(10*l-1)^2+l*(10*l-1)+1 := by
  unfold num offset ending
  grind

theorem reduced {l : Int} (hd : 10 ∣ l/2)
    (ho : Int.gcd (offset l) (10*(10*l-1)^2) = 1) (a : Int) (e : Nat) :
    Int.gcd (num l a) (den l e) = 1 := by
  let b := (10*l-1)^2
  have hm : 10*b ∣ a*(l/2)*b := Int.mul_dvd_mul (Int.dvd_mul_of_dvd_right hd) (Int.dvd_refl _)
  have h : Int.gcd (num l a) (10*b) = 1 := by
    apply Nat.dvd_one.mp
    have h₁ := Int.gcd_dvd_left (num l a) (10*b)
    have h₂ := Int.gcd_dvd_right (num l a) (10*b)
    have h₃ := Int.dvd_sub h₁ (Int.dvd_trans h₂ hm)
    rw [show num l a - a*(l/2)*b = offset l by unfold num b; grind] at h₃
    exact Nat.dvd_trans (Int.dvd_gcd h₃ h₂) (by unfold b; rw [ho]; decide)
  have co : (num l a).natAbs.Coprime (10*b).natAbs := h
  have c₁ := Nat.Coprime.coprime_dvd_right (Int.natAbs_dvd_natAbs.mpr
    (show (10 : Int) ∣ 10*b from Int.dvd_mul_right _ _)) co
  have c₂ := Nat.Coprime.coprime_dvd_right (Int.natAbs_dvd_natAbs.mpr
    (show b ∣ 10*b from Int.dvd_mul_left _ _)) co
  have c₃ := Nat.Coprime.coprime_dvd_right (by decide : (5 : Int).natAbs ∣ (10 : Int).natAbs) c₁
  change (num l a).natAbs.Coprime (5*10^e*b).natAbs
  rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow 10]
  exact (c₃.mul_right (c₁.pow_right e)).mul_right c₂

/-- Append count consecutive base-b entries starting with i. -/
def append (b a i : Int) : Nat → Int
  | 0 => a
  | n+1 => append b a i n * b + (i + n)

theorem block (b a i : Int) (n : Nat) :
    append b a i n * (b-1)^2 + (i+n)*(b-1)+1 =
      b^n*(a*(b-1)^2+i*(b-1)+1) := by
  induction n with
  | zero => simp [append]
  | succ n ih =>
    rw [append, Int.natCast_succ, Int.pow_succ b n, Int.mul_comm (b^n), Int.mul_assoc b (b^n), ← ih]
    grind

private theorem detIdentity {l i a P u t y z : Int}
    (hi : 10*i = l) (hl : l ≠ 0) (hy : y*10 = z*t)
    (hw : a*(l-1)^2+l*(l-1)+1 = t*(2*i*P))
    (hx : 2*l*u = a*(10*l-1)^2+l*(10*l-1)+1) :
    4*(5*y*(10*l-1)^2*P-u*(5*z*(l-1)^2)) = 9*(z*10)*F l := by
  apply (Int.mul_eq_mul_left_iff hl).mp
  have h : 2*l*y*P = z*(a*(l-1)^2+l*(l-1)+1) := by
    rw [hw, ← hi]
    grind
  unfold F
  grind

def M : Int := ↑(10^7468 : Nat)
def count := 9*10^7468
def gap := 7469*count
def next (a : Int) := append L (ending M a) M (count-2) + 1

theorem appended (a : Int) :
    ending L (next a) = append L (ending M a) M count := by
  have hc : count = count-2+1+1 := by decide +kernel
  have hm : M+↑(count-2 : Nat) = L-2 := by decide +kernel
  unfold next ending
  conv => rhs; rw [hc, append, append, Int.natCast_succ]
  generalize (append L _ M (count-2)) = b
  grind

theorem determinant (a : Int) {y z : Nat} (hy : y+1 = z+gap) :
    4*(den L y*num M a-num L (next a)*den M z) = 9*10^(z+1)*F L := by
  have hw := block L (ending M a) M count
  rw [← appended, show M+↑count = L by decide +kernel,
      show L = 10*M by decide +kernel] at hw
  rw [← numIdentity (l := M) (by decide +kernel) a] at hw
  rw [← show L = 10*M by decide +kernel] at hw
  have hp : L^count = 10^gap := by
    rw [show L = (10 : Int)^7469 by decide +kernel, ← Int.pow_mul]
    rfl
  rw [hp] at hw
  unfold den
  rw [← show L = 10*M by decide +kernel, Int.pow_succ 10 z]
  exact detIdentity (by decide +kernel) (by decide +kernel)
    (by rw [← Int.pow_succ, ← Int.pow_add]; exact congrArg (fun n => (10 : Int)^n) hy) hw (numIdentity (by decide +kernel) _)

private theorem detDivides {k b f : Int} {z r : Nat} (hr : z+1 ≤ r)
    (hk : 4*k = 9*10^(z+1)*f) : k ∣ 9*(10*b-1)^2*f*10^r := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hr
  refine ⟨4*(10*b-1)^2*10^d, ?_⟩
  rw [Int.pow_add 10 (z+1) d]
  grind

private theorem factor (l b y z r t : Int) (he : y*r = z*t) :
    9*(b-1)^2*F b*(5*z*(l-1)^2) - 9*(10*b-1)^2*F l*r*(5*y*(b-1)^2) =
      45*z*(b-1)^2*(F b*(l-1)^2-t*(F l*(10*b-1)^2)) := by grind

theorem rawDen {y z r : Nat} (he : y+r = z+T) :
    D*den M z-K*10^r*den L y = H z := by
  unfold D K den H first second
  rw [← show L = 10*M by decide +kernel]
  exact factor L B _ _ _ _ (by rw [← Int.pow_add, ← Int.pow_add, he])

def rawNum (a : Int) (r : Nat) := D*num M a-K*10^r*num L (next a)

theorem fullGcd (a : Int) {y z r : Nat} (hy : y+1 = z+gap)
    (hr : z+1 ≤ r) (he : y+r = z+T) : Int.gcd (rawNum a r) (H z) = g := by
  rw [← rawDen he]
  apply reflectionGcd (z := z)
  · exact reduced (by decide +kernel) (by decide +kernel) _ _
  · exact reduced (by decide +kernel) (by decide +kernel) _ _
  · omega
  · exact detDivides hr (determinant a hy)
  · exact rawDen he

/-! ## Specialization to Champernowne's decimal blocks -/

/-- Closed form for the number of digits through block n. -/
def lengthThrough (n : Nat) := (9*n*10^n+1-10^n)/9

theorem lengthStep (n : Nat) :
    lengthThrough (n+1) = lengthThrough n + (n+1)*9*10^n := by
  have h : 10^n ≤ 9*n*10^n+1 := by
    cases n with
    | zero => decide
    | succ n => exact Nat.le_trans (Nat.le_mul_of_pos_left _ (by omega)) (Nat.le_succ _)
  unfold lengthThrough
  rw [Nat.pow_succ]
  have eq : 9*(n+1)*(10^n*10)+1 + 10^n =
      9*n*10^n+1 + 10^n*10 + 9*((n+1)*9*10^n) := by grind
  omega

def through : Nat → Int
  | 0 => 0
  | n+1 => append (10^(n+1)) (through n) (10^n) (9*10^n)

def start := append M (through 7467) (10^7467) (9*10^7467-2) + 1

set_option exponentiation.threshold 7471 in
theorem previousPrefix : ending M start = through 7468 := by
  have hc : 9*10^7467 = 9*10^7467-2+1+1 := by decide +kernel
  have hm : (10 : Int)^7467+↑(9*10^7467-2 : Nat) = M-2 := by decide +kernel
  unfold start ending
  conv => rhs; rw [through, hc, append, append, Int.natCast_succ]
  rw [show (10 : Int)^(7467+1) = M by decide +kernel]
  generalize (append M _ _ (9*10^7467-2)) = b
  grind

theorem currentPrefix : ending L (next start) = through 7469 := by
  rw [appended, previousPrefix]
  conv => rhs; rw [through]
  rw [show (10 : Int)^(7468+1) = L by decide +kernel,
    show (10 : Int)^7468 = M by decide +kernel]
  rfl

def ell := lengthThrough 7468
def m := lengthThrough 7469
def s := lengthThrough 7470
def Y := m-7470
def Z := ell-7469
def exponent := s-2*m+ell
def J := m-2*ell-12*7470+5
def nominal := (7*7470-2)+(T-(7*7470-3))+(7*7470-3)+Z

def reflected := Rat.divInt (rawNum start exponent) (H Z)

theorem cancellation : Int.gcd (rawNum start exponent) (H Z) = 149498946 :=
  fullGcd start (y := Y) (z := Z) (r := exponent)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem fourFewer : Digits reflected.den (nominal-4) := by
  rw [show nominal-4 = Z+T+52284 by decide +kernel]
  exact denDigits cancellation

#print axioms fourFewer
end Sikora.Counterexample
