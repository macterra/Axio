import SikoraCompetition

/-!
# Consecutive records bounding the exceptional block

For the two large endpoint fractions a coarse approximation suffices:
the next coefficient exceeds twice the denominator, and separation of
fractions bounds every earlier coefficient by twice that denominator.
Theorem block7470 uses the explicit block fractions, independently of
the ordinal numbers of the records.
-/

namespace Sikora.Counterexample

def Excellent (p d x y : Int) :=
  0 < err (-p) (-d) x y ∧ (2*d+2)*d*err (-p) (-d) x y < y

theorem upperDigit (p d : Int) (hd : 1 < d) (hg : Int.gcd p d = 1) (cap : Nat)
    (est : Eventually (fun x y => Excellent p d x y ∧
      y < (cap : Int)*d*err (-p) (-d) x y)) :
    ∃ i k, DigitAt i p d k ∧ 2*d < k := by
  have hg' : Int.gcd (-p) d = 1 := by
    change (-p).natAbs.gcd d.natAbs = 1
    rw [Int.natAbs_neg]
    exact hg
  obtain ⟨_,c,b,_,hb,hl,hc⟩ := predecessor (-p) d hd hg'
  let a := -c
  have det : a*d-b*p = -1 := by unfold a; grind
  have hn : b ≠ 0 := by
    intro hz
    rw [hz, Int.zero_mul, Int.sub_zero] at hc
    have hv : d ∣ 1 := hc ▸ Int.dvd_mul_left c d
    exact (Int.not_le_of_gt hd) (Int.le_of_dvd (by decide) hv)
  have hp : 0 < d := by omega
  obtain ⟨i,fr⟩ := unwind a b p d hb hp hl (.inr det) (fun h => (hn h).elim)
  have aux (x y : Int) :
      d*((-a)*y-(-b)*x)+b*err (-p) (-d) x y = y := by unfold err; grind
  have low : Eventually (fun x y =>
      0 < err (-p) (-d) x y ∧ Above (-a) (-b) (-p) (-d) 1 x y) := by
    apply est.map
    intro x y _ h
    obtain ⟨⟨he,h₁⟩,_⟩ := h
    refine ⟨he, ?_⟩
    unfold Above
    have h₂ := Int.mul_lt_mul_of_pos_right hl he
    have h₃ := aux x y
    have h₄ := Int.mul_pos (Int.mul_pos hp hp) he
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hp)
    grind
  have high : Eventually (fun x y =>
      (-a)*y-(-b)*x < (cap : Int)*err (-p) (-d) x y) := by
    apply est.map
    intro x y _ h
    obtain ⟨⟨he,_⟩,h₁⟩ := h
    have h₂ := Int.mul_nonneg hb (Int.le_of_lt he)
    have h₃ := aux x y
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hp)
    grind
  obtain ⟨k,hk,hw⟩ := stableFloor
    (by grind : (-a)*(-d)-(-b)*(-p) ≠ 0) low cap high
  refine ⟨i,k,⟨a,b,fr,hb,hk,.inr hw⟩,?_⟩
  obtain ⟨x,y,_,⟨he,_,hu⟩,⟨_,h₁⟩,_⟩ := (hw.both est).witness
  have h₂ := Int.mul_lt_mul_of_pos_right hl he
  have h₃ := aux x y
  have h₄ := Int.mul_lt_mul_of_pos_left hu hp
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hp he))
  grind

private theorem blockEst (d w x y t u p f : Int) (hd : 1 < d) (hw : 0 < w)
    (hs : 20*d^3 < w) (he : d < p*w-f*d) (hl : p*w-f*d ≤ 2*d)
    (hu : 0 < u) (ht : 0 ≤ t) (ht' : t ≤ u) (hx : x = f*u+t) (hy : y = w*u) :
    Excellent p d x y ∧ y < (w+1)*d*err (-p) (-d) x y := by
  have hp : 0 < d := by omega
  have eq : err (-p) (-d) x y = (p*w-f*d)*u-d*t := by unfold err; rw [hx,hy]; grind
  have h₁ := Int.mul_le_mul_of_nonneg_right (by omega : d+1 ≤ p*w-f*d) (Int.le_of_lt hu)
  have h₂ := Int.mul_le_mul_of_nonneg_right hl (Int.le_of_lt hu)
  have h₃ := Int.mul_le_mul_of_nonneg_left ht' (Int.le_of_lt hp)
  have h₄ := Int.mul_nonneg (Int.le_of_lt hp) ht
  rw [Int.add_mul, Int.one_mul] at h₁
  have lo : u ≤ err (-p) (-d) x y := by omega
  have hi : err (-p) (-d) x y ≤ 2*d*u := by omega
  have h₅ := Int.mul_le_mul_of_nonneg_left hi
    (Int.le_of_lt (Int.mul_pos (by omega : 0 < 2*d+2) hp))
  have h₆ := Int.mul_lt_mul_of_pos_right hs hu
  have h₇ := grow (Int.le_of_lt (Int.mul_pos (Int.mul_pos hp hp) hu)) hp
  have h₈ := Int.mul_le_mul_of_nonneg_left lo
    (Int.le_of_lt (Int.mul_pos (by omega : 0 < w+1) hp))
  have h₉ := grow (Int.le_of_lt (Int.mul_pos (by omega : 0 < w+1) hu)) hp
  have h₁₀ := Int.mul_pos (Int.pow_pos (m := 3) hp) hu
  refine ⟨⟨by omega, ?_⟩, ?_⟩ <;> grind

/-- Record among the partial quotients after convergents with smaller
denominator. At the two blocks here the denominator is greater than 1. -/
def RecordAt (p d : Int) (k : Nat) : Prop :=
  (∃ i, DigitAt i p d k) ∧
    ∀ i' k' p' d', DigitAt i' p' d' k' → 0 < d' → d' < d → k' < k

private theorem priorBound (p d r b x y : Int) (hd : 1 < d) (hb : 0 < b)
    (hlt : b < d) (hn : p*b-d*r ≠ 0) (hy : 0 < y) (he : Excellent p d x y) :
    y < 2*d*mag (err r b x y) := by
  have eq : (p*b-d*r)*y = d*err r b x y + b*err (-p) (-d) x y := by unfold err; grind
  have ht := magAdd (d*err r b x y) (b*err (-p) (-d) x y)
  obtain ⟨hp,hl⟩ := he
  have hd' : 0 < d := by omega
  rw [← eq,magMul,magMul,magMul,magEq (Int.le_of_lt hy),magEq (Int.le_of_lt hd'),
    magEq (Int.le_of_lt hb),magEq (Int.le_of_lt hp)] at ht
  have h₁ := grow (Int.le_of_lt hy) (magPos hn)
  have h₂ := Int.mul_lt_mul_of_pos_right hlt hp
  have h₃ := Int.mul_pos (Int.mul_pos hd' hd') hp
  grind

theorem blockRecord (n : Nat) (p d : Int) (hd : 1 < d) (hg : Int.gcd p d = 1)
    (hs : 20*d^3 < unitAt n)
    (he : d < p*unitAt n-through n*d) (hl : p*unitAt n-through n*d ≤ 2*d) :
    ∃ k, RecordAt p d k ∧ 2*d < k := by
  have hw := unitPos n
  have est : Eventually (fun x y => Excellent p d x y ∧
      y < (↑((unitAt n+1).toNat) : Int)*d*err (-p) (-d) x y) := by
    rw [Int.toNat_of_nonneg (by omega : 0 ≤ unitAt n+1)]
    apply (covers n).map
    intro x y _ h
    obtain ⟨t,u,hu,ht,ht',hx,hy⟩ := h
    exact blockEst d _ _ _ t u _ _ hd hw hs he hl hu ht ht' hx hy
  obtain ⟨i,k,hcf,large⟩ := upperDigit p d hd hg _ est
  refine ⟨k,⟨⟨i,hcf⟩,?_⟩,large⟩
  intro i' k' r b cf hb hlt
  have hn : p*b-d*r ≠ 0 := by
    intro h
    have dv : d ∣ b*p := by
      rw [Int.mul_comm, Int.sub_eq_zero.mp h]
      exact Int.dvd_mul_right _ _
    rw [← Int.dvd_mul_gcd_iff_dvd_mul, Int.gcd_comm, hg, Int.natCast_one, Int.mul_one] at dv
    exact (Int.not_le_of_gt hlt) (Int.le_of_dvd hb dv)
  obtain ⟨a,c,fr,hc,_,hw'⟩ := cf
  have det : a*b-c*r = 1 ∨ a*b-c*r = -1 := (evenIndex fr).imp And.right And.right
  have win : Eventually (fun x y =>
      Window a c r b k' x y ∨ Window (-a) (-c) (-r) (-b) k' x y) := by
    rcases hw' with hh | hh
    · exact hh.map fun _ _ _ h => .inl h
    · exact hh.map fun _ _ _ h => .inr h
  obtain ⟨x,y,hy,⟨hm,_⟩,ht⟩ := (est.both win).witness
  obtain ⟨hp,hk⟩ := windowBound hb hy hc det ht
  have hu := priorBound p d r b x y hd hb hlt hn hy hm
  have ha := Int.lt_of_mul_lt_mul_right (Int.lt_trans hk hu) (Int.le_of_lt hp)
  have hv := grow (Int.natCast_nonneg k') hb
  omega

private theorem size {d : Int} {a b : Nat} (hd : 0 < d) (hu : d ≤ 10^a)
    (hs : a*3+3 ≤ b) : 20*d^3 < (10 : Int)^b := by
  have ht := Int.mul_le_mul (Int.mul_self_le_mul_self (Int.le_of_lt hd) hu) hu
    (Int.le_of_lt hd) (Int.le_of_lt (Int.mul_pos (Int.pow_pos (by decide)) (Int.pow_pos (by decide))))
  have hm : d^3 ≤ ((10 : Int)^a)^3 := by
    rw [show ∀ v : Int, v^3 = v*v*v by intros; grind]
    rw [show ∀ v : Int, v^3 = v*v*v by intros; grind]
    exact ht
  have hp := Int.mul_lt_mul_of_pos_right (by decide : (20 : Int) < 10^3)
    (Int.pow_pos (m := 3) hd)
  have hh := Int.mul_le_mul_of_nonneg_left hm (by decide : (0 : Int) ≤ 10^3)
  have h := Int.lt_of_lt_of_le hp hh
  rw [Int.mul_comm (10^3), ← Int.pow_mul, ← Int.pow_add] at h
  exact Int.lt_of_lt_of_le h (monoTen hs)

theorem leftRecord : ∃ k, RecordAt U X k ∧ 2*X < k := by
  have hl : X ≤ (10 : Int)^(Y+16000) := by
    unfold X den
    rw [Int.pow_add, Int.mul_comm 5, Int.mul_assoc]
    exact Int.mul_le_mul_of_nonneg_left (by decide +kernel) (Int.le_of_lt (Int.pow_pos (by decide)))
  have hp : 0 < 5*(10 : Int)^Y := Int.mul_pos (by decide) (Int.pow_pos (by decide))
  have hd : 1 < X := Int.lt_of_lt_of_le (by decide +kernel : (1 : Int) < (10*L-1)^2)
    (by unfold X den; rw [Int.mul_comm (5*10^Y)]; exact grow (by decide +kernel) hp)
  have eq : U*unitAt 7470-through 7470*X = 5*10^Y*(B*(B-1)+1) := by
    change U*10^s-through 7470*X = _
    rw [Int.mul_comm U, show U = num L (next start) by rfl, shiftedNum]
    exact (show ∀ a b c t : Int, a*(b*c+t+1)-b*(a*c) = a*(t+1) by intros; grind)
      (5*10^Y) (through 7470) ((B-1)^2) (B*(B-1))
  apply blockRecord 7470 U X hd (reduced (by decide +kernel) (by decide +kernel) _ _)
    (size Xpos hl (by decide +kernel))
  · rw [eq]
    exact Int.mul_lt_mul_of_pos_left (by decide +kernel) hp
  · rw [eq]
    unfold X den
    rw [Int.mul_left_comm 2]
    exact Int.mul_le_mul_of_nonneg_left (by decide +kernel) (Int.le_of_lt hp)

def Ynum := num B beforeY

theorem rightRecord : ∃ k, RecordAt Ynum Yden k ∧ 2*Yden < k := by
  have hp : 0 < 5*(10 : Int)^(s-7471) := Int.mul_pos (by decide) (Int.pow_pos (by decide))
  have hd : 1 < Yden := Int.lt_of_lt_of_le (by decide +kernel : (1 : Int) < (10*B-1)^2)
    (by unfold Yden den; rw [Int.mul_comm (5*10^(s-7471))]; exact grow (by decide +kernel) hp)
  have hu : Yden ≤ W := by
    rw [formW, Int.mul_comm]
    exact grow (Int.le_of_lt Ypositive) (by decide +kernel)
  have eq : 2*B*(Ynum*unitAt 7471-through 7471*Yden) = 10^s*(10*B*V+1) := by
    change 2*B*(num B beforeY*10^after-last*Yden) = _
    rw [Int.mul_sub, ← Int.mul_assoc, ← formE, Int.mul_left_comm (2*B) last, ← formW]
    have he : (10 : Int)^after*E = 10^s*(last*V^2+(10*B*V+1)) := by
      rw [← show (10 : Int)^(after-s)*E = last*V^2+(10*B*V+1) from
          lastBlock.trans (Int.add_assoc _ _ _), ← Int.mul_assoc, ← Int.pow_add,
          show s+(after-s) = after by decide +kernel]
    rw [Int.mul_comm E,he]
    exact (show ∀ a b c t : Int, a*(b*c+t)-b*(a*c) = a*t by intros; grind)
      (10^s) last (V^2) (10*B*V+1)
  have hB : 0 < 2*B := by decide +kernel
  have hs : 0 < (10 : Int)^s := Int.pow_pos (by decide)
  apply blockRecord 7471 Ynum Yden hd (reduced (by decide +kernel) (by decide +kernel) _ _)
    (size Ypositive (Int.le_trans hu Wbound) (by decide +kernel))
  · apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hB)
    rw [eq, ← formW]
    exact Int.mul_lt_mul_of_pos_left (by decide +kernel) hs
  · apply Int.le_of_mul_le_mul_left _ hB
    rw [eq, Int.mul_left_comm (2*B) 2, ← formW]
    unfold W
    rw [Int.mul_left_comm 2 (10^s)]
    exact Int.mul_le_mul_of_nonneg_left (by decide +kernel) (Int.le_of_lt hs)

theorem frameOrder {i a b p d} (fr : Frame i a b p d) :
    0 ≤ b ∧ 0 < d ∧ b ≤ d ∧ (1 < d → b < d) := by
  induction fr with
  | initial => decide
  | @step i a b p d f k hk ih =>
    have hu := grow (Int.le_of_lt ih.2.1) hk
    rw [Int.mul_comm] at hu
    have hz : b = 0 → d = 1 := by
      intro he
      have det := evenIndex f
      rw [he, Int.zero_mul, Int.sub_zero] at det
      have hv : d ∣ a*d := Int.dvd_mul_left _ _
      rcases det with h | h
      · rw [h.2] at hv; have := Int.le_of_dvd (by decide) hv; omega
      · rw [h.2] at hv; have := Int.le_of_dvd (by decide) (Int.dvd_neg.mp hv); omega
    omega

private theorem dividesDen {p d p' d' a b : Int} (det : a*d-b*p = 1 ∨ a*d-b*p = -1)
    (he : p*d' = d*p') : d ∣ d' := by
  rcases det with h | h
  · exact ⟨a*d'-b*p', by grind⟩
  · exact ⟨b*p'-a*d', by grind⟩

private theorem uniqueWindow {a b c f p d x y : Int} {k l : Nat}
    (hd : 1 < d) (hy : 0 < y) (hb : 0 ≤ b) (hb' : b < d)
    (hf : 0 ≤ f) (hf' : f < d)
    (det : a*d-b*p = 1) (det' : c*d-f*p = 1 ∨ c*d-f*p = -1)
    (hw : Window a b p d k x y) (hw' : Window c f p d l x y) : k = l := by
  obtain ⟨he,hl,hu⟩ := hw
  obtain ⟨_,hl',hu'⟩ := hw'
  unfold Above at hl hl'
  have hp : 0 < d := by omega
  have h₀ := Int.mul_lt_mul_of_pos_left hl' hp
  have h₁ := Int.mul_nonneg hf (Int.le_of_lt he)
  have h₂ := Int.mul_nonneg (Int.natCast_nonneg l) (Int.le_of_lt he)
  have h₃ := Int.mul_nonneg (Int.le_of_lt hp) h₂
  have eq : d*(c*y-f*x)+f*err p d x y = (c*d-f*p)*y := by unfold err; grind
  have hc : c*d-f*p = 1 := by
    rcases det' with h | h
    · exact h
    · rw [h] at eq; grind
  have dv : d ∣ (b-f)*p := ⟨a-c, by grind⟩
  have dz : d ∣ b-f := by
    have h := Int.dvd_sub (Int.dvd_mul_of_dvd_right (a := d) (b := (b-f)*a)
      (Int.dvd_refl d)) (Int.dvd_mul_of_dvd_right (b := b) dv)
    rw [show (b-f)*a*d-b*((b-f)*p) = b-f by grind] at h
    exact h
  have hf₀ := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs dz (by omega)
  have heq : c = a := (Int.mul_eq_mul_right_iff (Int.ne_of_gt hp)).mp (by grind)
  have heq' : f = b := by omega
  subst c f
  have h₄ := Int.lt_of_mul_lt_mul_right (Int.lt_trans hl hu') (Int.le_of_lt he)
  have h₅ := Int.lt_of_mul_lt_mul_right (Int.lt_trans hl' hu) (Int.le_of_lt he)
  omega

theorem sameConvergent {i i' k l : Nat} {p d p' d' : Int}
    (cf : LowerCF i p d k) (od : DigitAt i' p' d' l) (hd : 1 < d)
    (he : p'*d = d'*p) : p' = p ∧ d' = d ∧ l = k := by
  obtain ⟨a,b,fr,det,hb,hb',_,hw⟩ := cf
  obtain ⟨c,f,fr',hf,_,hw'⟩ := od
  have det' := (evenIndex fr').imp And.right And.right
  have hp := (frameOrder fr').2.1
  have h₁ := Int.le_of_dvd hp (dividesDen (.inl det) (by grind : p*d' = d*p'))
  have h₂ := Int.le_of_dvd (by omega : 0 < d) (dividesDen det' he)
  have ed : d' = d := by omega
  subst d'
  have ep : p' = p := (Int.mul_eq_mul_right_iff (Int.ne_of_gt hp)).mp (by grind)
  subst p'
  refine ⟨rfl,rfl,?_⟩
  rcases hw' with h | h
  · obtain ⟨x,y,hy,w,w'⟩ := (hw.both h).witness
    exact (uniqueWindow hd hy hb hb' hf ((frameOrder fr').2.2.2 hd) det det' w w').symm
  · obtain ⟨x,y,_,⟨hx,_⟩,⟨hx',_⟩⟩ := (hw.both h).witness
    unfold err at hx hx'
    grind

private theorem tenCast (n : Nat) : (↑(10^n : Nat) : Int) = 10^n := by
  rw [Int.natCast_pow]; rfl

theorem belowLeft : (↑(10^(J+9) : Nat) : Int) ≤ X := by
  rw [tenCast]
  apply Int.le_trans (monoTen (n := Y) (by decide +kernel))
  unfold X den
  rw [Int.mul_comm 5, Int.mul_assoc]
  exact grow (Int.le_of_lt (Int.pow_pos (by decide))) (by decide +kernel)

/-- The block-7470 result, indexed by the two explicit block fractions.
RecordAt orders digits by the denominator of the preceding convergent. -/
theorem block7470 :
    ∃ left right i k, RecordAt U X left ∧ RecordAt Ynum Yden right ∧
      LowerCF i reflected.num q k ∧ (i+1)%2 = 1 ∧ X < q ∧ q < Yden ∧
      Digits k (J+9) ∧ Digits reflected.den (nominal-4) ∧ k < left ∧ left < right ∧
      ∀ i' l p d, DigitAt i' p d l → X < d → d < Yden →
        ¬RecordAt p d l ∧
        ((p = reflected.num ∧ d = q ∧ l = k) ∨ (l < 10^(J-1) ∧ l < k)) := by
  obtain ⟨left,hl,hbig⟩ := leftRecord
  obtain ⟨right,hr,_⟩ := rightRecord
  obtain ⟨i,k,hcf,hodd,hk,hd⟩ := infiniteCF
  obtain ⟨h₁,h₂⟩ := placement
  have small : k < left := by
    have h₃ := belowLeft
    have h₄ := hk.2
    omega
  obtain ⟨n,hleft⟩ := hl.1
  have bigger := hr.2 _ _ _ _ hleft Xpos (Int.lt_trans h₁ h₂)
  refine ⟨left,right,i,k,hl,hr,hcf,hodd,h₁,h₂,hk,hd,small,bigger,?_⟩
  intro i' l p d digit hx hy
  have hnr (h : l ≤ k) : ¬ RecordAt p d l := by
    intro hr'
    have := hr'.2 _ _ _ _ hleft Xpos hx
    omega
  by_cases h : p*q = d*reflected.num
  · have eq := sameConvergent hcf digit denominatorLarge h
    exact ⟨hnr (Nat.le_of_eq eq.2.2), .inl eq⟩
  · have hu := competitor digit hx hy h
    have hpow := Nat.pow_le_pow_right (by decide : 0 < 10) (show J-1 ≤ J+9-1 by omega)
    have hlt := Nat.lt_of_lt_of_le hu (Nat.le_trans hpow hk.1)
    exact ⟨hnr (Nat.le_of_lt hlt), .inr ⟨hu,hlt⟩⟩

/-! ## Checking all possible template indices -/

/-- Total of the four field lengths in Section 6. The 7n-3 digits
of the third field cancel the subtraction in the run of nines. -/
def predictedDen (n : Nat) :=
  (7*n-2) + (9*n*10^(n-1)-1) + (lengthThrough (n-2)-(n-1))

/-- The nominal J from Section 5, after substituting the record formula. -/
def predictedChild (n : Nat) :=
  lengthThrough (n-1)+5-(2*lengthThrough (n-2)+12*n)

theorem denMono {n m : Nat} (h : n ≤ m) : predictedDen n ≤ predictedDen m := by
  have hl : lengthThrough (n-2) ≤ lengthThrough (m-2) := by
    have aux (a b : Nat) (he : a ≤ b) : lengthThrough a ≤ lengthThrough b := by
      induction he with
      | refl => exact Nat.le_refl _
      | step _ ih => rw [lengthStep]; omega
    exact aux _ _ (by omega)
  have ht := Nat.mul_le_mul (show 9*n ≤ 9*m by omega)
    (Nat.pow_le_pow_right (by decide : 0 < 10) (show n-1 ≤ m-1 by omega))
  unfold predictedDen
  omega

theorem childMono {n m : Nat} (hn : 3 ≤ n) (h : n ≤ m) :
    predictedChild n ≤ predictedChild m := by
  induction h with
  | refl => exact Nat.le_refl _
  | @step k h ih =>
    apply Nat.le_trans ih
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le (Nat.le_trans hn h)
    rw [hr,Nat.add_comm 3 r]
    unfold predictedChild
    change lengthThrough (r+2)+5-(2*lengthThrough (r+1)+12*(r+3)) ≤
      lengthThrough (r+3)+5-(2*lengthThrough (r+2)+12*(r+4))
    have h₁ : lengthThrough (r+2) = lengthThrough (r+1)+(r+2)*9*10^(r+1) := lengthStep (r+1)
    have h₂ : lengthThrough (r+3) = lengthThrough (r+2)+(r+3)*9*10^(r+2) := lengthStep (r+2)
    have hp : 0 < (10 : Nat)^(r+1) := Nat.pow_pos (by decide)
    have hg : 2*((r+2)*9*10^(r+1))+12 ≤ (r+3)*9*10^(r+2) := by
      rw [Nat.pow_succ 10 (r+1)]
      grind
    omega

private theorem gapMiss {f : Nat → Nat} {i d k : Nat}
    (mono : ∀ {a b}, 3 ≤ a → a ≤ b → f a ≤ f b)
    (hi : 3 ≤ i) (low : f i < d) (high : d < f (i+1)) (hk : Digits k d)
    (n : Nat) (hn : 3 ≤ n) : ¬ Digits k (f n) := by
  intro h
  by_cases he : n ≤ i
  · have h₁ := Nat.lt_of_le_of_lt (mono hn he) low
    have h₂ := Nat.pow_le_pow_right (by decide : 0 < 10) (by omega : f n ≤ d-1)
    exact (Nat.not_le_of_gt h.2) (Nat.le_trans h₂ hk.1)
  · have h₁ := Nat.lt_of_lt_of_le high (mono (by omega) (by omega : i+1 ≤ n))
    have h₂ := Nat.pow_le_pow_right (by decide : 0 < 10) (by omega : d ≤ f n-1)
    exact (Nat.not_le_of_gt hk.2) (Nat.le_trans h₂ h.1)

theorem noDenIndex (n : Nat) (hn : 3 ≤ n) :
    ¬ Digits reflected.den (predictedDen n) :=
  gapMiss (f := predictedDen) (i := 7469) (fun _ => denMono) (by decide)
    (by decide +kernel) (by decide +kernel) fourFewer n hn

theorem noChildIndex {k : Nat} (hk : Digits k (J+9)) (n : Nat) (hn : 3 ≤ n) :
    ¬ Digits k (predictedChild n) :=
  gapMiss (f := predictedChild) (i := 7470) childMono (by decide)
    (by decide +kernel) (by decide +kernel) hk n hn


def fields (n : Nat) :=
  let t := 9*n*10^(n-1)-1
  (7*n-2)+(t-(7*n-3))+(7*n-3)+(lengthThrough (n-2)-(n-1))

theorem fieldsEq (n : Nat) : fields n = predictedDen n := by
  have hp := Nat.le_mul_of_pos_right (9*n) (Nat.pow_pos (by decide : 0 < 10) :
    0 < 10^(n-1))
  unfold fields predictedDen
  dsimp only
  omega

/-- Even without counting earlier records, neither length occurs anywhere
in the corresponding nominal sequence. -/
theorem missedPredictions :
    ∃ left right i k, RecordAt U X left ∧ RecordAt Ynum Yden right ∧
      LowerCF i reflected.num q k ∧ X < q ∧ q < Yden ∧
      (∀ i' l p d, DigitAt i' p d l → X < d → d < Yden →
        ¬RecordAt p d l ∧ l ≤ k) ∧
      ∀ n ≥ 3, ¬ Digits reflected.den (fields n) ∧ ¬ Digits k (predictedChild n) := by
  obtain ⟨l,r,i,k,hl,hr,hcf,_,hx,hy,hk,_,_,_,hmax⟩ := block7470
  refine ⟨l,r,i,k,hl,hr,hcf,hx,hy,?_,?_⟩
  · intro i' a p d cf h₁ h₂
    obtain ⟨hn,he⟩ := hmax i' a p d cf h₁ h₂
    exact ⟨hn, he.elim (fun h => Nat.le_of_eq h.2.2) (fun h => Nat.le_of_lt h.2)⟩
  · intro n hn
    rw [fieldsEq]
    exact ⟨noDenIndex n hn, noChildIndex hk n hn⟩

#print axioms blockRecord
#print axioms block7470
#print axioms missedPredictions

end Sikora.Counterexample
