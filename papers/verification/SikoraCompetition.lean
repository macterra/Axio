import SikoraCF

/-!
# Excluding competing coefficients by determinants

For a competitor p/d, use k = U*d-X*p and e = E*d-W*p. Eliminating
p and d twice gives the two identities in comparison. Both determinants
in its bound are small by residual and determinant, even though W is
very large. This bypasses the two successive maps in Section 7.
-/

namespace Sikora.Counterexample

def mag (a : Int) : Int := a.natAbs

theorem magPos {a : Int} (ha : a ≠ 0) : 0 < mag a :=
  Int.ofNat_lt.mpr (Int.natAbs_pos.mpr ha)

theorem magMul (a b : Int) : mag (a*b) = mag a*mag b := by
  unfold mag
  rw [Int.natAbs_mul, Int.natCast_mul]

theorem magSub (a b : Int) : mag (a-b) ≤ mag a+mag b := by
  unfold mag
  rw [← Int.natCast_add, Int.ofNat_le]
  exact Int.natAbs_sub_le _ _

theorem magAdd (a b : Int) : mag (a+b) ≤ mag a+mag b := by
  unfold mag
  rw [← Int.natCast_add, Int.ofNat_le]
  exact Int.natAbs_add_le _ _

theorem magEq {a : Int} (ha : 0 ≤ a) : mag a = a := Int.natAbs_of_nonneg ha

theorem grow {x y : Int} (hx : 0 ≤ x) (hy : 0 < y) : x ≤ x*y := by
  have h := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ y) hx
  rwa [Int.mul_one] at h

private theorem combine (w v d k e s t r : Int)
    (hk : 0 < k) (he : 0 < e) (hd : 0 < d) (hv : v ≤ d)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h₁ : w*k ≤ r*d+v*e) (h₂ : r ≤ s*k+t*e) :
    w ≤ (s+t+1)*d*e := by
  have hr := Int.mul_le_mul_of_nonneg_right h₂ (Int.le_of_lt hd)
  have h₃ := grow (Int.mul_nonneg (Int.mul_nonneg hs (Int.le_of_lt hk)) (Int.le_of_lt hd)) he
  have h₄ := grow (Int.mul_nonneg (Int.mul_nonneg ht (Int.le_of_lt he)) (Int.le_of_lt hd)) hk
  have h₅ := grow (Int.le_of_lt (Int.mul_pos hd he)) hk
  have h₆ := Int.mul_le_mul_of_nonneg_right hv (Int.le_of_lt he)
  apply Int.le_of_mul_le_mul_right _ hk
  grind

/-- A two-determinant bound. The residuals of the two reference fractions
against E/W are linked by their mutual determinant. -/
theorem comparison (u v j h E W p d : Int) (hv : 0 < v) (hw : 0 < W) (hd : v ≤ d)
    (hx : u*d-v*p ≠ 0) (hz : j*d-h*p ≠ 0) (hy : E*d-W*p ≠ 0) :
    W ≤ (mag (j*W-h*E)+mag (v*j-u*h)+1)*d*mag (E*d-W*p) := by
  let k := u*d-v*p
  let e := E*d-W*p
  let r := u*W-v*E
  have hp := Int.lt_of_lt_of_le hv hd
  have eq₁ : W*k = r*d+v*e := by unfold k r e; grind
  have eq₂ : r*(j*d-h*p) = (j*W-h*E)*k-(v*j-u*h)*e := by unfold r k e; grind
  have bound := magAdd (r*d) (v*e)
  rw [← eq₁, magMul, magMul, magMul, magEq (Int.le_of_lt hw),
    magEq (Int.le_of_lt hp), magEq (Int.le_of_lt hv)] at bound
  apply combine W v d (mag k) (mag e) _ _ (mag r) (magPos hx) (magPos hy) hp hd
    (Int.natCast_nonneg _) (Int.natCast_nonneg _) bound
  have aux := magSub ((j*W-h*E)*k) ((v*j-u*h)*e)
  rw [← eq₂, magMul, magMul, magMul] at aux
  exact Int.le_trans (grow (Int.natCast_nonneg _) (magPos hz)) aux

private theorem changeTarget (E W p d x y c : Int) (hw : 0 < W) (hd : 0 < d)
    (hy : 0 < y) (hc : 0 < c) (hr : W ≤ c*d*mag (E*d-W*p))
    (hs : 2*c*d^2*mag (E*y-W*x) ≤ W*y) :
    y ≤ 2*c*d*mag (err p d x y) := by
  have eq : y*(E*d-W*p) = d*(E*y-W*x)+W*err p d x y := by unfold err; grind
  have aux := magAdd (d*(E*y-W*x)) (W*err p d x y)
  rw [← eq, magMul, magMul, magMul, magEq (Int.le_of_lt hy),
    magEq (Int.le_of_lt hd), magEq (Int.le_of_lt hw)] at aux
  have h₁ := Int.mul_le_mul_of_nonneg_right hr (Int.le_of_lt hy)
  have h₂ := Int.mul_le_mul_of_nonneg_left aux (Int.le_of_lt (Int.mul_pos hc hd))
  apply Int.le_of_mul_le_mul_left _ hw
  clear eq
  grind

def U := num L (next start)
def X := den L Y
def W := (10 : Int)^s * V^2
def Yden := den B (s-7471)
def coeff := mag (j*W-h*E)+mag (X*j-U*h)+1

theorem Xpos : 0 < X := Int.mul_pos (Int.mul_pos (by decide) (Int.pow_pos (by decide)))
  (by decide +kernel)

theorem Wpos : 0 < W := Int.mul_pos (Int.pow_pos (by decide)) (by decide +kernel)

theorem coeffPos : 0 < coeff := by
  unfold coeff mag
  omega

theorem secondDet : 4*(X*j-U*h) = D*(9*10^(Z+1)*F L) := by
  have hd := determinant start (y := Y) (z := Z) (by decide +kernel)
  rw [← hd]
  unfold j h rawNum
  rw [← rawDen (y := Y) (r := exponent) (by decide +kernel)]
  exact (show ∀ a b c d e f : Int, 4*(a*(b*c-d*e)-e*(b*f-d*a)) =
    b*(4*(a*c-e*f)) by intros; grind) _ _ _ _ _ _

theorem coeffBound : coeff ≤ 10^(Z+200000) := by
  have hr : j*W-h*E = 10^Z*N := by
    rw [← residual]
    unfold W
    exact (show ∀ a b c d e : Int, a*(b*c)-d*e = c*b*a-e*d by intros; grind) _ _ _ _ _
  have hd : 4*(X*j-U*h) = 10^Z*(D*(90*F L)) := by
    rw [secondDet, Int.pow_succ 10 Z]
    exact (show ∀ a b c : Int, a*(9*(b*10)*c) = b*(a*(90*c)) by intros; grind) _ _ _
  have hp : 0 < (10 : Int)^Z := Int.pow_pos (by decide)
  have he := congrArg mag hd
  rw [magMul 4, magMul (10^Z), magEq (by decide : (0 : Int) ≤ 4),
    magEq (Int.le_of_lt hp)] at he
  have hb := Int.mul_le_mul_of_nonneg_left (by decide +kernel :
    mag N + mag (D*(90*F L))+1 ≤ (10 : Int)^200000) (Int.le_of_lt hp)
  unfold coeff
  rw [hr, magMul, magEq (Int.le_of_lt hp), Int.pow_add]
  rw [Int.mul_add, Int.mul_add, Int.mul_one, ← he] at hb
  have hn : 0 ≤ mag (X*j-U*h) := Int.natCast_nonneg _
  omega

def beforeY := append B (through 7469) L (9*10^7469-2)+1

set_option exponentiation.threshold 7471 in
theorem prefixY : through 7470 = ending B beforeY := by
  have hc : 9*10^7469 = 9*10^7469-2+1+1 := by decide +kernel
  have hm : L+↑(9*10^7469-2 : Nat) = B-2 := by decide +kernel
  have hx : through 7470 = append B (through 7469) L (9*10^7469) := by
    conv => lhs; rw [through]
    rw [show (10 : Int)^(7469+1) = B by decide +kernel,
        show (10 : Int)^7469 = L by decide +kernel]
  rw [hx]
  unfold beforeY ending
  conv => lhs; rw [hc, append, append, Int.natCast_succ]
  generalize (append B _ L (9*10^7469-2)) = b
  grind

theorem formE : E = 2*B*num B beforeY := by
  unfold E V
  rw [prefixY, numIdentity (by decide +kernel)]

theorem formW : W = 2*B*Yden := by
  have he : (10 : Int)^s = 10^(s-7471)*(10*B) := by
    rw [show 10*B = (10 : Int)^7471 by decide +kernel, ← Int.pow_add,
      show s-7471+7471 = s by decide +kernel]
  unfold W Yden den V
  rw [he]
  exact (show ∀ a b c : Int, a*(10*b)*c = 2*b*(5*a*c) by intros; grind) _ _ _

theorem Ypositive : 0 < Yden :=
  Int.mul_pos (Int.mul_pos (by decide) (Int.pow_pos (by decide))) (by decide +kernel)

theorem differentY {p d : Int} (hd : 0 < d) (hy : d < Yden) : E*d-W*p ≠ 0 := by
  rw [formE, formW, Int.mul_assoc, Int.mul_assoc (2*B), ← Int.mul_sub]
  intro h
  rw [← Int.mul_zero (2*B), Int.mul_eq_mul_left_iff (by decide +kernel : 2*B ≠ 0)] at h
  have he := h
  have hr : Int.gcd Yden (num B beforeY) = 1 := by
    rw [Int.gcd_comm]
    exact reduced (by decide +kernel) (by decide +kernel) _ _
  have hv : Yden ∣ d*num B beforeY := by
    rw [Int.mul_comm, Int.sub_eq_zero.mp he]
    exact Int.dvd_mul_right _ _
  rw [← Int.dvd_mul_gcd_iff_dvd_mul, hr, Int.natCast_one, Int.mul_one] at hv
  exact (Int.not_le_of_gt hy) (Int.le_of_dvd hd hv)

theorem monoTen {m n : Nat} (h : m ≤ n) : (10 : Int)^m ≤ 10^n := by
  have hp := Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide : 0 < 10) h)
  rw [Int.natCast_pow, Int.natCast_pow] at hp
  exact hp

theorem Wbound : W ≤ (10 : Int)^(s+16000) := by
  unfold W
  rw [Int.pow_add]
  exact Int.mul_le_mul_of_nonneg_left (by decide +kernel)
    (Int.le_of_lt (Int.pow_pos (by decide)))

theorem smallTail : 2*coeff*W^2*(2*V^2) ≤ (10 : Int)^after := by
  have hm := Int.mul_self_le_mul_self (Int.le_of_lt Wpos) Wbound
  have h₁ := Int.mul_le_mul coeffBound hm (Int.le_of_lt (Int.mul_pos Wpos Wpos))
    (Int.le_of_lt (Int.pow_pos (by decide)))
  have h₂ := Int.mul_le_mul h₁ (show 4*V^2 ≤ (10 : Int)^16000 by decide +kernel)
    (by decide +kernel) (Int.le_of_lt (Int.mul_pos (Int.pow_pos (by decide))
      (Int.mul_pos (Int.pow_pos (by decide)) (Int.pow_pos (by decide)))))
  rw [← Int.pow_add, ← Int.pow_add, ← Int.pow_add] at h₂
  rw [show 2*coeff*W^2*(2*V^2) = coeff*(W*W)*(4*V^2) by grind]
  exact Int.le_trans h₂ (monoTen (by decide +kernel))

theorem decimalTail : Eventually (fun x y =>
    2*coeff*W^2*mag (E*y-W*x) ≤ W*y) := by
  apply (covers 7471).map
  intro x y _ hxy
  obtain ⟨t,u,hu,ht,ht',hx,hy⟩ := hxy
  change x = last*u+t at hx
  change y = 10^after*u at hy
  let c := 10*B*V+1
  have hc : V^2 ≤ c ∧ c ≤ 2*V^2 := by unfold c; decide +kernel
  have he : (10 : Int)^after*E = 10^s*(last*V^2+c) := by
    rw [← show (10 : Int)^(after-s)*E = last*V^2+c from
        lastBlock.trans (Int.add_assoc _ _ _), ← Int.mul_assoc, ← Int.pow_add,
        show s+(after-s) = after by decide +kernel]
  have ht₁ : E*y-W*x = 10^s*(c*u-V^2*t) := by
    rw [hy,hx,← Int.mul_assoc,Int.mul_comm E,he]
    unfold W
    exact (show ∀ a b c d e f : Int, a*(b*c+d)*e-a*c*(b*e+f) =
      a*(d*e-c*f) by intros; grind) _ _ _ _ _ _
  have hv : 0 < V^2 := by decide +kernel
  have h₁ := Int.mul_le_mul_of_nonneg_right hc.1 (Int.le_of_lt hu)
  have h₂ := Int.mul_le_mul_of_nonneg_right hc.2 (Int.le_of_lt hu)
  have h₃ := Int.mul_le_mul_of_nonneg_left ht' (Int.le_of_lt hv)
  have h₄ := Int.mul_nonneg (Int.le_of_lt hv) ht
  have hn : 0 ≤ c*u-V^2*t := by omega
  have hm : c*u-V^2*t ≤ 2*V^2*u := by omega
  have hp : 0 < (10 : Int)^s := Int.pow_pos (by decide)
  rw [ht₁,magEq (Int.mul_nonneg (Int.le_of_lt hp) hn),hy]
  have hab := Int.mul_le_mul_of_nonneg_left hm (Int.le_of_lt hp)
  have hr := Int.mul_le_mul_of_nonneg_left hab
    (Int.le_of_lt (Int.mul_pos (Int.mul_pos (by decide : 0 < (2 : Int)) coeffPos)
      (Int.pow_pos (m := 2) Wpos)))
  apply Int.le_trans hr
  have ht₂ := Int.mul_le_mul_of_nonneg_right smallTail (Int.le_of_lt (Int.mul_pos hp hu))
  have hw : 10^s ≤ W := grow (Int.le_of_lt hp) hv
  have ht₃ := Int.mul_le_mul_of_nonneg_right hw
    (Int.le_of_lt (Int.mul_pos (Int.pow_pos (m := after) (by decide : (0 : Int) < 10)) hu))
  clear ht₁ he
  grind

theorem compareInfinite {p d : Int} (hd : X < d) (hy : d < Yden)
    (hx : U*d-X*p ≠ 0) (hz : j*d-h*p ≠ 0) :
    Eventually (fun x y => y ≤ 2*coeff*d*mag (err p d x y)) := by
  have hp := Int.lt_trans Xpos hd
  have hr := comparison U X j h E W p d Xpos Wpos (Int.le_of_lt hd) hx hz (differentY hp hy)
  have hw : d ≤ W := Int.le_trans (Int.le_of_lt hy) (by
    rw [formW, Int.mul_comm]
    exact grow (Int.le_of_lt Ypositive) (by decide +kernel))
  have hs := Int.mul_self_le_mul_self (Int.le_of_lt hp) hw
  rw [← show d^2 = d*d by grind, ← show W^2 = W*W by grind] at hs
  have ht := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt
    (Int.mul_pos (by decide : 0 < (2 : Int)) coeffPos))
  apply decimalTail.map
  intro x y hpos htail
  exact changeTarget E W p d x y coeff Wpos hp hpos coeffPos hr
    (Int.le_trans (Int.mul_le_mul_of_nonneg_right ht (Int.natCast_nonneg _)) htail)

theorem coeffSmall : 2*coeff ≤ (10 : Int)^(J-1) := by
  have he := Int.mul_le_mul_of_nonneg_right (by decide : (2 : Int) ≤ 10) (Int.le_of_lt coeffPos)
  have ht := Int.mul_le_mul_of_nonneg_left coeffBound (by decide : (0 : Int) ≤ 10)
  rw [Int.mul_comm 10 (10^(Z+200000)), ← Int.pow_succ] at ht
  exact Int.le_trans (Int.le_trans he ht) (monoTen (by decide +kernel))

private theorem denLower (z : Nat) :
    10*(10 : Int)^(z+T+52282) ≤ (scale z : Int) := by
  unfold scale
  rw [Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl, Int.mul_comm, ← Int.pow_succ]
  exact Int.le_refl _

private theorem denUpper (z : Nat) :
    100*(scale z : Int) ≤ (10 : Int)^(z+T+52285) := by
  unfold scale
  rw [Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl, Int.mul_comm,
    show (100 : Int) = 10^2 by decide, ← Int.pow_add]
  exact Int.le_refl _

theorem placement : X < q ∧ q < Yden := by
  have hl : X ≤ (10 : Int)^(Y+16000) := by
    unfold X den
    rw [Int.pow_add, Int.mul_comm 5, Int.mul_assoc]
    exact Int.mul_le_mul_of_nonneg_left (by decide +kernel) (Int.le_of_lt (Int.pow_pos (by decide)))
  have hu : (10 : Int)^(s-7471) ≤ Yden := by
    unfold Yden den
    rw [Int.mul_comm 5, Int.mul_assoc]
    exact grow (Int.le_of_lt (Int.pow_pos (by decide))) (by decide +kernel)
  have lo := Int.le_trans hl (monoTen (n := Z+T+52282) (by decide +kernel))
  have up := Int.le_trans (denUpper Z) (Int.le_trans (monoTen (by decide +kernel)) hu)
  have h₁ := Int.le_trans (Int.mul_le_mul_of_nonneg_left lo (by decide : (0 : Int) ≤ 10)) (denLower Z)
  have h₂ := qBounds
  have h₃ := Xpos
  omega

/-- The window for either orientation of a regular continued-fraction prefix. -/
def DigitAt (i : Nat) (p d : Int) (k : Nat) :=
  ∃ a b, Frame i a b p d ∧ 0 ≤ b ∧ 0 < k ∧
    (Eventually (Window a b p d k) ∨ Eventually (Window (-a) (-b) (-p) (-d) k))

theorem windowBound {a b p d x y : Int} {k : Nat}
    (hd : 0 < d) (hy : 0 < y) (hb : 0 ≤ b)
    (det : a*d-b*p = 1 ∨ a*d-b*p = -1)
    (win : Window a b p d k x y ∨ Window (-a) (-b) (-p) (-d) k x y) :
    0 < mag (err p d x y) ∧ (k : Int)*d*mag (err p d x y) < y := by
  have eq : d*(a*y-b*x)+b*err p d x y = (a*d-b*p)*y := by unfold err; grind
  rcases win with ⟨he,hw,_⟩ | ⟨he,hw,_⟩
  · unfold Above at hw
    rw [magEq (Int.le_of_lt he)]
    have h₁ := Int.mul_lt_mul_of_pos_left hw hd
    have h₂ := Int.mul_nonneg hb (Int.le_of_lt he)
    refine ⟨he, ?_⟩
    rcases det with h | h <;> rw [h] at eq <;> grind
  · unfold Above at hw
    have hn : err (-p) (-d) x y = -err p d x y := by unfold err; grind
    rw [hn] at he hw
    have hm : mag (err p d x y) = -err p d x y := by
      rw [← magEq (Int.le_of_lt he)]
      unfold mag
      rw [Int.natAbs_neg]
    rw [hm]
    have h₁ := Int.mul_lt_mul_of_pos_left hw hd
    have h₂ := Int.mul_nonneg hb (Int.le_of_lt he)
    refine ⟨he, ?_⟩
    rcases det with h | h <;> rw [h] at eq <;> grind

private theorem different {a b p d u v : Int} (hc : a*v = u*b) (hb : b ≠ 0)
    (hz : p*v ≠ d*u) : a*d-b*p ≠ 0 := by
  intro he
  apply hz
  apply (Int.mul_eq_mul_left_iff hb).mp
  grind

theorem competitor {i k : Nat} {p d : Int}
    (cf : DigitAt i p d k) (hd : X < d) (hy : d < Yden)
    (hz : p*q ≠ d*reflected.num) : k < 10^(J-1) := by
  obtain ⟨a,b,fr,hb,_,hw⟩ := cf
  have det : a*d-b*p = 1 ∨ a*d-b*p = -1 := (evenIndex fr).imp And.right And.right
  have hp := Int.lt_trans Xpos hd
  have hx : U*d-X*p ≠ 0 := by
    intro he
    have dv : d ∣ X := by
      rcases det with h | h
      · exact ⟨a*X-b*U, by grind⟩
      · exact ⟨b*U-a*X, by grind⟩
    exact (Int.not_le_of_gt hd) (Int.le_of_dvd Xpos dv)
  have hj := different reflectedCross (Int.ne_of_lt hneg) hz
  have cmp := compareInfinite hd hy hx hj
  have win : Eventually (fun x y =>
      Window a b p d k x y ∨ Window (-a) (-b) (-p) (-d) k x y) := by
    rcases hw with hw | hw
    · exact hw.map fun _ _ _ h => .inl h
    · exact hw.map fun _ _ _ h => .inr h
  obtain ⟨x,y,hyp,hm,ht⟩ := (cmp.both win).witness
  obtain ⟨he,hk⟩ := windowBound hp hyp hb det ht
  have hn := Int.lt_of_mul_lt_mul_right (Int.lt_of_lt_of_le hk hm) (Int.le_of_lt he)
  have hu := Int.lt_of_mul_lt_mul_right hn (Int.le_of_lt hp)
  have hv := Int.lt_of_lt_of_le hu coeffSmall
  rw [← Int.ofNat_lt, Int.natCast_pow]
  exact hv

/-- Within the open denominator interval, every competing regular
continued-fraction digit has fewer than J digits. -/
theorem largest :
    ∃ i k, DigitAt i reflected.num q k ∧ (i+1)%2 = 1 ∧
      X < q ∧ q < Yden ∧ Digits k (J+9) ∧ Digits reflected.den (nominal-4) ∧
      ∀ i' k' p d, DigitAt i' p d k' → X < d → d < Yden →
        p*q ≠ d*reflected.num → k' < 10^(J-1) ∧ k' < k := by
  obtain ⟨i,k,⟨a,b,fr,_,hb,_,hk,win⟩,odd,digits,den⟩ := infiniteCF
  refine ⟨i,k,⟨a,b,fr,hb,hk,.inl win⟩,odd,placement.1,placement.2,digits,den,?_⟩
  intro i' k' p d cf hd hy hz
  have hu := competitor cf hd hy hz
  have hl := Nat.pow_le_pow_right (by decide : 0 < 10) (show J-1 ≤ J+9-1 by omega)
  exact ⟨hu, Nat.lt_of_lt_of_le hu (Nat.le_trans hl digits.1)⟩

#print axioms comparison
#print axioms competitor
#print axioms largest

end Sikora.Counterexample
