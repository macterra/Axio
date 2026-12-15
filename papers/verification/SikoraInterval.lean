import SikoraCounterexample

/-!
# Decimal error bounds and the nine-digit gain

The numerator j and negative denominator h come from Section 6. We
compare j/h directly to both endpoints after the 7471-digit block,
using the integer residual against the next block approximation E.
All powers with very large exponents are handled symbolically.

The endpoint inequalities in reciprocalBounds do not assume (9) or (13).
quotientDigits evaluates the floor formula uniformly for rational tails.
Identifying the convergent and excluding competitors are separate steps
in the paper, outside the scope of this file.
-/

namespace Sikora.Counterexample

def V := 10*B-1
def N := 45*first*(9*B*F B)
def j := rawNum start exponent
def h := H Z
def E := through 7470*V^2+B*V+1

private theorem residualAux (b l x z t y d k u v j' h' : Int)
    (hv : v = 5*y*(b-1)^2) (hp : v ≠ 0)
    (hj : v*j'-u*h' = 9*(b-1)^2*F b*k)
    (hd : d = y*b*(10*t)) (hk : 4*k = 9*(z*10)*F l)
    (hh : h' = 45*z*(b-1)^2*(F b*(l-1)^2 - t*(F l*(10*b-1)^2)))
    (hu : d*u = 5*y*(x*(b-1)^2+b*(b-1)+1)) :
    (10*b-1)^2*d*j' - (x*(10*b-1)^2+b*(10*b-1)+1)*h' =
      z*(45*(F b*(l-1)^2)*(9*b*F b)) := by
  let e := x*(10*b-1)^2+b*(10*b-1)+1
  have he : (10*b-1)^2*(d*u) - e*v = 5*y*(9*b*F b) := by
    rw [hu, hv]
    unfold e F
    grind
  have hm : (10*b-1)^2*d*(9*(b-1)^2*F b*k) + h'*(5*y*(9*b*F b)) =
      v*(z*(45*(F b*(l-1)^2)*(9*b*F b))) := by
    rw [hv, hh, hd]
    clear hv hp hj hd hh hu he
    grind
  rw [← hj, ← he] at hm
  apply (Int.mul_eq_mul_left_iff hp).mp
  change v*((10*b-1)^2*d*j' - e*h') = _
  clear hv hp hj hd hk hh hu he
  grind

theorem shift : (10 : Int)^s = 10^Y*B*(10*10^T) := by
  rw [show B = (10 : Int)^7470 by decide +kernel, ← Int.pow_add,
    Int.mul_comm 10 (10^T), ← Int.pow_succ, ← Int.pow_add]
  exact congrArg (fun n => (10 : Int)^n) (by decide +kernel)

theorem shiftedNum :
    (10 : Int)^s*num L (next start) =
      5*10^Y*(through 7470*(B-1)^2+B*(B-1)+1) := by
  have hw := block B (through 7469) L (9*10^7469)
  have hs : through 7470 = append B (through 7469) L (9*10^7469) := by
    conv => lhs; rw [through]
    rw [show (10 : Int)^(7469+1) = B by decide +kernel,
        show (10 : Int)^7469 = L by decide +kernel]
  have hp : B^(9*10^7469) = 10*10^T := by
    rw [show B = (10 : Int)^7470 by decide +kernel, ← Int.pow_mul,
      Int.mul_comm 10 (10^T), ← Int.pow_succ]
    exact congrArg (fun n => (10 : Int)^n) (by decide +kernel)
  have hu : through 7469*(B-1)^2+L*(B-1)+1 = 2*L*num L (next start) := by
    rw [← currentPrefix, numIdentity (by decide +kernel)]
    rfl
  rw [← hs, show L+↑(9*10^7469 : Nat) = B by decide +kernel, hp, hu] at hw
  rw [hw, shift]
  exact (show ∀ a b c d : Int, a*(10*b)*c*d = 5*a*(c*(2*b*d)) by intros; grind) _ _ _ _

private theorem cross (a c P Q u v : Int) :
    v*(a*P-c*u)-u*(a*Q-c*v) = a*(v*P-u*Q) := by grind

theorem residual : V^2*10^s*j - E*h = 10^Z*N := by
  have hv : den L Y ≠ 0 := by
    have hy : 0 < (10 : Int)^Y := Int.pow_pos (by decide)
    have hu : 0 < (10*L-1)^2 := by decide +kernel
    exact Int.ne_of_gt (Int.mul_pos (Int.mul_pos (by decide) hy) hu)
  have hd := determinant start (y := Y) (z := Z) (by decide +kernel)
  rw [Int.pow_succ 10 Z] at hd
  refine residualAux B L (through 7470) (10^Z) (10^T) (10^Y) (10^s)
    _ _ _ j h rfl hv ?_ shift hd rfl shiftedNum
  unfold j rawNum h
  rw [← rawDen (y := Y) (r := exponent) (by decide +kernel)]
  exact cross _ _ _ _ _ _

private theorem big (n : Nat) (hn : 3 ≤ n) : 1000 ≤ (10 : Int)^n := by
  have hp := Nat.pow_le_pow_right (by decide : 0 < 10) hn
  rw [show (10 : Int) = ↑(10 : Nat) by rfl, ← Int.natCast_pow]
  exact Int.ofNat_le.mpr hp

private theorem errorBound (n r s v t z : Int)
    (hs : 0 ≤ s) (hv : 0 < v) (ht : 1000 ≤ t) (hz : 0 < z)
    (hl : 899*(v*r) ≤ 10000*n)
    (hu : 1000*(10000*n) ≤ 901*(v*(1000*r-s))) :
    899*(v*(z*(t*r-s))) ≤ 1000*(10*t)*(z*n) ∧
    1000*(10*t)*(z*n) ≤ 901*(v*(z*(t*r-s))) := by
  have ht' : 0 ≤ t := by omega
  have hh := Int.mul_le_mul_of_nonneg_left ht (Int.le_of_lt hv)
  have hs' := Int.mul_le_mul_of_nonneg_right hh hs
  have h₁ := Int.mul_le_mul_of_nonneg_left hl ht'
  have h₂ := Int.mul_le_mul_of_nonneg_left hu ht'
  have h₃ := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hv)
  have low : 899*(v*(t*r-s)) ≤ 1000*(10*t)*n := by grind
  have high : 1000*(10*t)*n ≤ 901*(v*(t*r-s)) := by grind
  have l := Int.mul_le_mul_of_nonneg_left low (Int.le_of_lt hz)
  have u := Int.mul_le_mul_of_nonneg_left high (Int.le_of_lt hz)
  constructor <;> grind

theorem approximation :
    899*(V^2*(-h)) ≤ 1000*(10*10^T)*(10^Z*N) ∧
    1000*(10*10^T)*(10^Z*N) ≤ 901*(V^2*(-h)) := by
  have eq : -h = 10^Z*(10^T*R-S) := by
    exact (show ∀ z u x t y : Int, -(45*z*u*(x-t*y)) =
      z*(t*(45*u*y)-45*u*x) by intros; grind) _ _ _ _ _
  rw [eq]
  exact errorBound _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)
    (big T (by decide +kernel)) (Int.pow_pos (by decide)) (by decide +kernel) (by decide +kernel)

def after := lengthThrough 7471
def extra := after-(2*s-m)
def last := through 7471

theorem lastBlock :
    10^(after-s)*E = last*V^2+(10*B)*V+1 := by
  have hw := block (10*B) (through 7470) B (9*10^7470)
  have hs : last = append (10*B) (through 7470) B (9*10^7470) := by
    unfold last
    conv => lhs; rw [through]
    rw [show (10 : Int)^(7470+1) = 10*B by decide +kernel,
        show (10 : Int)^7470 = B by decide +kernel]
  have hp : (10*B)^(9*10^7470) = 10^(after-s) := by
    rw [show 10*B = (10 : Int)^7471 by decide +kernel, ← Int.pow_mul]
    exact congrArg (fun n => (10 : Int)^n) (by decide +kernel)
  rw [← hs, show B+↑(9*10^7470 : Nat) = 10*B by decide +kernel, hp] at hw
  exact hw.symm

private theorem endpoints (v d f a b w e x r c : Int)
    (hv : 0 < v) (hd : 0 < d) (hf : 1000 ≤ f)
    (hw : w = f*a) (he : v*b+e*d = r) (hx : w*e = x*v+c)
    (hc : v ≤ c ∧ c ≤ 2*v)
    (hb : 899*(v*d) ≤ 1000*a*r ∧ 1000*a*r ≤ 901*(v*d)) :
    89*(f*d) ≤ 100*(w*b+x*d) ∧ 100*(w*b+(x+1)*d) ≤ 91*(f*d) := by
  have eq : v*(w*b+x*d) = f*(a*r)-c*d := by rw [← he, ← Int.mul_assoc f, ← hw]; grind
  have ht := Int.mul_le_mul_of_nonneg_right hf (Int.le_of_lt (Int.mul_pos hv hd))
  have hl := Int.mul_le_mul_of_nonneg_left hb.1 (by omega : 0 ≤ f)
  have hu := Int.mul_le_mul_of_nonneg_left hb.2 (by omega : 0 ≤ f)
  have l := Int.mul_le_mul_of_nonneg_right hc.2 (Int.le_of_lt hd)
  have u := Int.mul_le_mul_of_nonneg_right hc.1 (Int.le_of_lt hd)
  clear hw he hx hc hb
  constructor <;> apply Int.le_of_mul_le_mul_left _ hv <;> grind

private theorem negAux (x : Int) (q : Nat) (h₁ : 29*(q : Nat) ≤ 10*(-x)) (h₂ : 0 < q) : x < 0 := by omega

private theorem negH (z : Nat) : H z < 0 := negAux (H z) (g*scale z) (bounds z).1
  (Nat.mul_pos (by decide : 0 < g) (Nat.pow_pos (by decide : 0 < 10)))

theorem hneg : h < 0 := negH Z

/-- Unnormalized distances at the two ends of the closed decimal interval. -/
def dist (x : Int) := 10^after*j-x*h

/-- The normalized error is in [0.89, 0.91] throughout the decimal interval.
The common scaling of both distances is 10^after * (-h). -/
theorem cylinder :
    89*(10^extra*(-h)) ≤ 100*dist last ∧
    100*dist (last+1) ≤ 91*(10^extra*(-h)) := by
  have he : V^2*(10^s*j)+E*(-h) = 10^Z*N := by
    rw [← Int.mul_assoc, Int.mul_neg, ← Int.sub_eq_add_neg, residual]
  have hw : (10 : Int)^(after-s) = 10^extra*(10*10^T) := by
    rw [Int.mul_comm 10 (10^T), ← Int.pow_succ, ← Int.pow_add]
    exact congrArg (fun n => (10 : Int)^n) (by decide +kernel)
  have hx : (10 : Int)^(after-s)*E = last*V^2+((10*B)*V+1) :=
    lastBlock.trans (Int.add_assoc _ _ _)
  have eq (x : Int) : dist x = 10^(after-s)*(10^s*j)+x*(-h) := by
    rw [← Int.mul_assoc, ← Int.pow_add, show after-s+s = after by decide +kernel,
        Int.mul_neg, ← Int.sub_eq_add_neg]
    rfl
  rw [eq, eq]
  exact endpoints (V^2) (-h) (10^extra) (10*10^T) (10^s*j) (10^(after-s))
    E last (10^Z*N) (10*B*V+1) (by decide +kernel) (Int.neg_pos.mpr hneg)
    (big extra (by decide +kernel)) hw he hx (by decide +kernel) approximation

private theorem interval (w f q d lo hi : Int) (hw : 100 ≤ w) (hf : 0 < f)
    (hq : 29*f ≤ 10*q ∧ 10*q ≤ 31*f) (hd : 0 < d)
    (he : 89*d ≤ 100*lo ∧ 100*hi ≤ 91*d) :
    (w+2)*q^2*hi < 10*w*f^2*d ∧ 10*w*f^2*d < (w*10)*q^2*lo := by
  have h₁ := Int.mul_self_le_mul_self (by omega) hq.1
  have h₂ := Int.mul_self_le_mul_self (by omega) hq.2
  have h₃ := Int.mul_le_mul h₁ he.1 (by omega)
    (Int.le_of_lt (Int.mul_pos (by omega) (by omega)))
  have h₄ := Int.mul_le_mul_of_nonneg_left he.2
    (Int.le_of_lt (Int.mul_pos (by omega : 0 < 10*q) (by omega : 0 < 10*q)))
  have h₅ := Int.mul_le_mul_of_nonneg_right h₂ (by omega : 0 ≤ 91*d)
  have h₆ := Int.mul_le_mul_of_nonneg_left (Int.le_trans h₄ h₅) (by omega : 0 ≤ w+2)
  have h₇ := Int.mul_le_mul_of_nonneg_left h₃ (by omega : 0 ≤ w)
  have h₈ := Int.mul_le_mul_of_nonneg_right hw (Int.le_of_lt (Int.mul_pos (Int.mul_pos hf hf) hd))
  have h₉ := Int.mul_pos (Int.mul_pos hf hf) hd
  clear h₁ h₂ h₃ h₄ h₅ he hq
  constructor <;> grind

def threshold := (10 : Int)^(J+8)
def q : Int := reflected.den
def common := (10 : Int)^after*(-h)

private theorem castBounds {f n : Nat} (b : 29*f ≤ 10*n ∧ 10*n ≤ 31*f) :
    29*(f : Int) ≤ 10*(n : Int) ∧ 10*(n : Int) ≤ 31*(f : Int) := by omega

private theorem qBoundsAux {n : Int} {z : Nat} (hg : Int.gcd n (H z) = g) :
    29*(scale z : Int) ≤ 10*((Rat.divInt n (H z)).den : Int) ∧
    10*((Rat.divInt n (H z)).den : Int) ≤ 31*(scale z : Int) :=
  castBounds (denBounds hg)

theorem qBounds : 29*(scale Z : Int) ≤ 10*q ∧ 10*q ≤ 31*(scale Z : Int) :=
  qBoundsAux (n := rawNum start exponent) (z := Z) cancellation

private theorem powEq (n r t i : Nat) (b : Int) (eq : n = (r+1)+t*2+i) :
    (10 : Int)^n*b = 10*10^r*(↑(10^t : Nat) : Int)^2*(10^i*b) := by
  rw [Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl, Int.mul_comm 10,
    ← Int.pow_succ, ← Int.pow_mul, ← Int.pow_add, ← Int.mul_assoc, ← Int.pow_add, eq]

private theorem scaleEq (z : Nat) (e : after = (J+8+1)+(z+T+52283)*2+extra) :
    common = 10*threshold*((scale z : Int)^2)*(10^extra*(-h)) :=
  powEq after (J+8) (z+T+52283) extra (-h) e

theorem commonPow : common = 10*threshold*((scale Z : Int)^2)*(10^extra*(-h)) :=
  scaleEq Z (by decide +kernel)

private theorem scalePos (z : Nat) : (0 : Int) < ↑(scale z) :=
  Int.ofNat_lt.mpr (Nat.pow_pos (by decide))

/-- At the right endpoint R exceeds 10^(J+8)+2. At the left endpoint
it is below 10^(J+9). Since both are above j/h this traps R throughout. -/
theorem reciprocalBounds :
    (threshold+2)*q^2*dist (last+1) < common ∧
    common < (threshold*10)*q^2*dist last := by
  rw [commonPow]
  refine interval threshold (scale Z) q (10^extra*(-h)) (dist last) (dist (last+1)) ?_ ?_ qBounds ?_ cylinder
  · exact Int.le_trans (by decide) (big (J+8) (by decide +kernel))
  · exact scalePos Z
  · exact Int.mul_pos (Int.pow_pos (by decide)) (Int.neg_pos.mpr hneg)

/-- The endpoint consequences of (5) if a follows j/h. For a point X in
[last,last+1] / 10^after, the reciprocal approximation coefficient is
between common / (q² * dist (last+1)) and common / (q² * dist last). -/
def Compatible (a : Nat) : Prop :=
  (a : Int)*q^2*dist last ≤ common ∧ common ≤ ((a : Int)+2)*q^2*dist (last+1)

private theorem forceLength (a n : Nat) (b c d e : Int)
    (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h₁ : ((10 : Int)^n+2)*b^2*d < e ∧ e < ((10 : Int)^n*10)*b^2*c)
    (h₂ : (a : Int)*b^2*c ≤ e ∧ e ≤ ((a : Int)+2)*b^2*d) :
    Digits a (n+1) := by
  have hp : 0 < b^2 := Int.pow_pos hb
  have h₃ := Int.lt_of_mul_lt_mul_right (Int.lt_of_le_of_lt h₂.1 h₁.2) (Int.le_of_lt hc)
  have h₄ := Int.lt_of_mul_lt_mul_right (Int.lt_of_lt_of_le h₁.1 h₂.2) (Int.le_of_lt hd)
  have h₅ := Int.lt_of_mul_lt_mul_right h₃ (Int.le_of_lt hp)
  have h₆ := Int.lt_of_mul_lt_mul_right h₄ (Int.le_of_lt hp)
  unfold Digits
  rw [Nat.add_sub_cancel, Nat.pow_succ, ← Int.ofNat_le, ← Int.ofNat_lt, Int.natCast_mul,
    Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl]
  constructor <;> omega

private theorem positive (f q b r c d : Int)
    (hf : 0 < f) (hq : 29*f ≤ 10*q) (hb : 0 < b) (hr : 0 < r)
    (hc : 89*(b*r) ≤ 100*c) (hd : d = c+r) : 0 < q ∧ 0 < c ∧ 0 < d := by
  have hp := Int.mul_pos hb hr
  omega

theorem distStep : dist (last+1) = dist last+(-h) := by
  unfold dist
  rw [Int.add_mul, Int.one_mul, ← Int.sub_sub, Int.sub_eq_add_neg]

theorem distancesPos : 0 < q ∧ 0 < dist last ∧ 0 < dist (last+1) :=
  positive _ _ _ _ _ _ (scalePos Z) qBounds.1
    (Int.pow_pos (by decide)) (Int.neg_pos.mpr hneg) cylinder.1 distStep

theorem nineMore (a : Nat) (ha : Compatible a) : Digits a (J+9) := by
  have hp := distancesPos
  exact forceLength a (J+8) q (dist last) (dist (last+1)) common
    hp.1 hp.2.1 hp.2.2 reciprocalBounds ha


/-- For the point (last + t/u)/10^after, take the floor of the reciprocal
approximation coefficient minus b/q. For a convergent, b is the preceding
denominator and this floor is the next partial quotient. -/
def quotient (b t u : Int) : Nat :=
  let d := u*dist last+t*(-h)
  ((u*common-b*q*d)/(q^2*d)).toNat

private theorem roundDown (n c k : Int) (hc : 0 < c) (hn : 0 ≤ n)
    (hk : 0 ≤ k) (hm : k ≤ c) :
    let a : Int := ((n-k)/c).toNat
    a*c ≤ n ∧ n ≤ (a+2)*c := by
  intro a
  have hl := Int.ediv_mul_le (n-k) (Int.ne_of_gt hc)
  have hu := Int.lt_ediv_add_one_mul_self (n-k) hc
  rw [Int.add_mul, Int.one_mul] at hu
  by_cases h : 0 ≤ (n-k)/c
  · unfold a
    rw [Int.toNat_of_nonneg h, Int.add_mul]
    omega
  · have ht := Int.mul_le_mul_of_nonneg_right (by omega : (n-k)/c ≤ 0) (Int.le_of_lt hc)
    have eq : a = 0 := by unfold a; omega
    rw [eq, Int.zero_mul, Int.zero_add]
    omega

private theorem fit (n c r b t u q d : Int) (hn : 0 < n) (hc : 0 < c)
    (hr : 0 < r) (hb : 0 ≤ b) (hbq : b ≤ q) (ht : 0 ≤ t) (htu : t ≤ u)
    (hu : 0 < u) (hq : 0 < q) (hd : d = u*c+t*r) :
    let a : Int := ((u*n-b*q*d)/(q^2*d)).toNat
    a*q^2*c ≤ n ∧ n ≤ (a+2)*q^2*(c+r) := by
  intro a
  have l : u*c ≤ d := by
    have hh := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt hr)
    grind
  have v : d ≤ u*(c+r) := by
    have hh := Int.mul_le_mul_of_nonneg_right htu (Int.le_of_lt hr)
    grind
  have dp := Int.lt_of_lt_of_le (Int.mul_pos hu hc) l
  have sq : 0 < q^2 := Int.pow_pos hq
  have hp := Int.le_of_lt (Int.mul_pos hq dp)
  have hk : 0 ≤ b*q*d := by
    rw [Int.mul_assoc]
    exact Int.mul_nonneg hb hp
  have hm : b*q*d ≤ q^2*d := by
    rw [show q^2 = q*q by grind]
    exact Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_right hbq
      (Int.le_of_lt hq)) (Int.le_of_lt dp)
  have hh : a*(q^2*d) ≤ u*n ∧ u*n ≤ (a+2)*(q^2*d) :=
    roundDown _ _ _ (Int.mul_pos sq dp) (Int.le_of_lt (Int.mul_pos hu hn)) hk hm
  have ha : 0 ≤ a := Int.natCast_nonneg _
  have hl := Int.mul_le_mul_of_nonneg_left l (Int.mul_nonneg ha (Int.le_of_lt sq))
  have hv := Int.mul_le_mul_of_nonneg_left v (Int.mul_nonneg (by omega : 0 ≤ a+2) (Int.le_of_lt sq))
  clear hd hm hk
  constructor <;> apply Int.le_of_mul_le_mul_left _ hu <;> grind

theorem quotientDigits {b t u : Int} (hb : 0 ≤ b) (hbq : b ≤ q)
    (ht : 0 ≤ t) (htu : t ≤ u) (hu : 0 < u) : Digits (quotient b t u) (J+9) := by
  have hp := distancesPos
  apply nineMore
  unfold Compatible
  rw [distStep]
  exact fit common (dist last) (-h) b t u q (u*dist last+t*(-h))
    (Int.mul_pos (Int.pow_pos (by decide)) (Int.neg_pos.mpr hneg)) hp.2.1
    (Int.neg_pos.mpr hneg) hb hbq ht htu hu hp.1 rfl

#print axioms cylinder
#print axioms reciprocalBounds
#print axioms nineMore
#print axioms quotientDigits

end Sikora.Counterexample
