import SikoraDecimal

/-!
# Continued fractions of the infinite decimal

A frame is built by the regular continued-fraction recurrence. Window
specifies the open interval for the next complete quotient. The proof of
infiniteCF produces one frame and one digit, fixed for the entire tail
of the nested intervals, by proving a one-sided Legendre criterion.
-/
namespace Sikora.Counterexample

/-- The two final columns of a finite regular continued fraction.
The index is zero for the integer part. -/
inductive Frame : Nat → Int → Int → Int → Int → Prop
  | initial (p : Int) : Frame 0 1 0 p 1
  | step {i a b p d} (prior : Frame i a b p d) (k : Int) (hk : 0 < k) :
      Frame (i+1) p d (k*p+a) (k*d+b)

/-- Unimodular pairs with ordered denominators can be unwound by Euclidean
division. The case of equal unit denominators fixes the terminal 1. -/
theorem unwind (a b p d : Int) (hb : 0 ≤ b) (hd : 0 < d) (hlt : b < d)
    (det : a*d-b*p = 1 ∨ a*d-b*p = -1) (base : b = 0 → a = 1) :
    ∃ i, Frame i a b p d := by
  by_cases h : b = 0
  · have ha := base h
    subst b a
    simp at det
    have he : d = 1 := by omega
    subst d
    exact ⟨_, .initial p⟩
  by_cases h1 : b = 1
  · subst b
    rcases det with hpos | hneg
    · have fr := ((Frame.initial (a-1)).step 1 (by decide)).step (d-1) (by omega)
      exact ⟨2, by grind⟩
    · have fr := (Frame.initial a).step d hd
      exact ⟨1, by grind⟩
  have hp : 0 < b := by omega
  let k := d/b
  let r := d%b
  have hr : 0 ≤ r := Int.emod_nonneg _ h
  have hr' : r < b := Int.emod_lt_of_pos _ hp
  have he : k*b+r = d := by rw [Int.mul_comm]; exact Int.mul_ediv_add_emod _ _
  have hk : 0 < k := by
    apply Int.lt_of_not_ge; intro hn
    have aux := Int.mul_le_mul_of_nonneg_right hn (Int.le_of_lt hp)
    rw [Int.zero_mul] at aux
    omega
  have prev : (p-k*a)*b-r*a = 1 ∨ (p-k*a)*b-r*a = -1 := by grind
  have nz : r ≠ 0 := by
    intro hz
    rw [hz, Int.zero_mul, Int.sub_zero] at prev
    have aux : b ∣ (p-k*a)*b := Int.dvd_mul_left _ _
    rcases prev with hpos | hneg
    · rw [hpos] at aux
      have := Int.le_of_dvd (by decide) aux
      omega
    · rw [hneg] at aux
      have := Int.le_of_dvd (by decide) (Int.dvd_neg.mp aux)
      omega
  obtain ⟨i, fr⟩ := unwind (p-k*a) r a b hr hp hr' prev (fun h => (nz h).elim)
  have next := fr.step k hk
  rw [he, show k*a+(p-k*a) = p by omega] at next
  exact ⟨_, next⟩
termination_by d.toNat
decreasing_by omega

theorem evenIndex {i a b p d} (fr : Frame i a b p d) :
    (i % 2 = 0 ∧ a*d-b*p = 1) ∨ (i % 2 = 1 ∧ a*d-b*p = -1) := by
  induction fr with
  | initial => simp
  | @step i a b p d _ k _ ih =>
    rw [show p*(k*d+b)-d*(k*p+a) = -(a*d-b*p) by grind]
    omega

theorem predecessor (p d : Int) (hd : 1 < d) (hg : Int.gcd p d = 1) :
    ∃ i a b, Frame i a b p d ∧ 0 ≤ b ∧ b < d ∧ a*d-b*p = 1 := by
  have h : ∃ c t : Int, c*d-t*p = 1 := by
    have hc := Nat.extendedGcd_bezout p.natAbs d.natAbs
    rw [show p.natAbs.gcd d.natAbs = 1 from hg, Int.natAbs_of_nonneg (by omega : 0 ≤ d)] at hc
    let w := p.natAbs.extendedGcd d.natAbs
    change (1 : Int) = (p.natAbs : Int)*w.coeffA+d*w.coeffB at hc
    rcases Int.natAbs_eq p with hpos | hneg
    · exact ⟨w.coeffB, -w.coeffA, by grind⟩
    · exact ⟨w.coeffB, w.coeffA, by grind⟩
  obtain ⟨c,t,ht⟩ := h
  let a := c-(t/d)*p
  let b := t%d
  have hp : 0 < d := Int.lt_trans (by decide) hd
  have hb : 0 ≤ b := Int.emod_nonneg _ (Int.ne_of_gt hp)
  have hl : b < d := Int.emod_lt_of_pos _ hp
  have he : a*d-b*p = 1 := by unfold a b; rw [Int.emod_def]; grind
  have hn : b ≠ 0 := by
    intro hz
    rw [hz, Int.zero_mul, Int.sub_zero] at he
    have hdv : d ∣ 1 := he ▸ Int.dvd_mul_left a d
    have := Int.le_of_dvd (by decide) hdv
    exact (Int.not_le_of_gt hd) this
  obtain ⟨i,fr⟩ := unwind a b p d hb hp hl (.inl he) (fun h => (hn h).elim)
  exact ⟨i,a,b,fr,hb,hl,he⟩

def err (p d x y : Int) := d*x-p*y

/-- The complete quotient after the current column is (a*y-b*x)/(d*x-p*y).
For a lower convergent both terms are positive. -/
def Above (a b p d k x y : Int) := k*err p d x y < a*y-b*x

theorem splitTail {a b p d : Int} (det : a*d-b*p ≠ 0) (k : Int) :
    Eventually (Above a b p d k) ∨
      Eventually (fun x y => a*y-b*x < k*err p d x y) := by
  have hn : -b-k*d ≠ 0 ∨ a+k*p ≠ 0 := by grind
  rcases irrational _ _ hn with pos | neg
  · exact .inl (pos.map fun x y _ h => by unfold Above err; grind)
  · exact .inr (neg.map fun x y _ h => by unfold err; grind)

def Window (a b p d : Int) (k : Nat) (x y : Int) :=
  0 < err p d x y ∧ Above a b p d k x y ∧ a*y-b*x < ((k : Int)+1)*err p d x y

theorem stableFloor {a b p d : Int} (det : a*d-b*p ≠ 0)
    (lo : Eventually (fun x y => 0 < err p d x y ∧ Above a b p d 1 x y))
    (n : Nat) (hi : Eventually (fun x y => a*y-b*x < (n : Int)*err p d x y)) :
    ∃ k : Nat, 0 < k ∧ Eventually (Window a b p d k) := by
  induction n with
  | zero =>
    obtain ⟨x,y,_,⟨hp,hl⟩,hu⟩ := (lo.both hi).witness
    unfold Above at hl
    simp at hu hl
    omega
  | succ n ih =>
    rcases splitTail det n with h | h
    · have hn : 0 < n := by
        obtain ⟨x,y,_,⟨_,hl⟩,hu⟩ := (lo.both hi).witness
        unfold Above at hl
        by_cases hz : n = 0
        · subst n; simp at hu hl; omega
        · omega
      refine ⟨n, hn, ((lo.both h).both hi).map ?_⟩
      intro x y _ he
      exact ⟨he.1.1.1, he.1.2, by simpa only [Int.natCast_succ] using he.2⟩
    · exact ih h

/-- A regular CF prefix ending in p/d, followed by the positive digit k.
The frame records the continuant recurrence. The open tail window holds on
both endpoints of every sufficiently deep interval, fixing the next digit. -/
def LowerCF (i : Nat) (p d : Int) (k : Nat) :=
  ∃ a b, Frame i a b p d ∧ a*d-b*p = 1 ∧ 0 ≤ b ∧ b < d ∧
    0 < k ∧ Eventually (Window a b p d k)

/-- Legendre's criterion from below with a finite upper bound on R. -/
theorem legendre (z : Rat) (hd : 1 < (z.den : Int)) (cap : Nat)
    (est : Eventually (fun x y =>
      let e := err z.num z.den x y
      0 < e ∧ 2*z.den*e < y ∧ y < (cap : Int)*z.den*e)) :
    ∃ i k, LowerCF i z.num z.den k := by
  obtain ⟨i,a,b,fr,hb,hl,det⟩ := predecessor z.num z.den hd (by
    change z.num.natAbs.gcd (z.den : Int).natAbs = 1
    rw [Int.natAbs_natCast]; exact z.reduced)
  have aux (x y : Int) : (z.den : Int)*(a*y-b*x)+b*err z.num z.den x y = y := by
    unfold err
    grind
  have low : Eventually (fun x y =>
      0 < err z.num z.den x y ∧ Above a b z.num z.den 1 x y) := by
    apply est.map
    intro x y _ h
    obtain ⟨hp,h₁,_⟩ := h
    refine ⟨hp, ?_⟩
    unfold Above
    have h₂ := Int.mul_lt_mul_of_pos_right hl hp
    have h₃ := aux x y
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (Int.lt_trans (by decide) hd))
    grind
  have high : Eventually (fun x y => a*y-b*x < (cap : Int)*err z.num z.den x y) := by
    apply est.map
    intro x y _ h
    obtain ⟨hp,_,h₁⟩ := h
    have h₂ := Int.mul_nonneg hb (Int.le_of_lt hp)
    have h₃ := aux x y
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (Int.lt_trans (by decide) hd))
    grind
  obtain ⟨k,hk,hw⟩ := stableFloor (show a*(z.den : Int)-b*z.num ≠ 0 by omega) low cap high
  exact ⟨i,k,a,b,fr,det,hb,hl,hk,hw⟩

theorem reflectedCross : j*q = reflected.num*h := by
  have hz : Rat.divInt j h = Rat.divInt reflected.num q :=
    (Rat.num_divInt_den reflected).symm
  exact (Rat.divInt_eq_divInt_iff (Int.ne_of_lt hneg)
    (Int.ne_of_gt distancesPos.1)).mp hz

private theorem transferInterval (a b r d t u x y p j' l w : Int)
    (hr : 0 < r) (hu : 0 < u) (ht : 0 ≤ t) (ht' : t ≤ u)
    (hd : 0 < d) (ha : 0 < a) (hb : 0 < b)
    (hx : x = l*u+t) (hy : y = w*u) (hj : j'*d = p*(-r))
    (he : 0 < w*j'+l*r)
    (h₁ : a*d^2*(w*j'+(l+1)*r) < w*r) (h₂ : w*r < b*d^2*(w*j'+l*r)) :
    0 < err p d x y ∧ a*d*err p d x y < y ∧ y < b*d*err p d x y := by
  let e := w*j'+l*r
  have eq : r*err p d x y = d*(u*e+t*r) := by
    unfold err e
    rw [hx,hy]
    grind
  have t₀ := Int.mul_nonneg ht (Int.le_of_lt hr)
  have t₁ := Int.mul_le_mul_of_nonneg_right ht' (Int.le_of_lt hr)
  have pos : 0 < u*e+t*r := Int.lt_of_lt_of_le (Int.mul_pos hu (show 0 < e from he)) (by omega)
  have high := Int.mul_lt_mul_of_pos_right h₂ hu
  have low := Int.mul_lt_mul_of_pos_right h₁ hu
  have ab := Int.mul_le_mul_of_nonneg_left t₁ (Int.le_of_lt (Int.mul_pos ha (Int.pow_pos (m := 2) hd)))
  have bb := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos hb (Int.pow_pos (m := 2) hd))) t₀
  have heq : w*j'+(l+1)*r = e+r := by unfold e; grind
  rw [heq] at low
  change w*r*u < b*d^2*e*u at high
  clear hj hx h₁ h₂
  refine ⟨?_, ?_, ?_⟩
  · apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hr)
    rw [eq, Int.mul_zero]
    exact Int.mul_pos hd pos
  · apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hr)
    rw [Int.mul_left_comm r (a*d), eq]
    rw [show a*d*(d*(u*e+t*r)) = a*d^2*(e+r)*u-a*d^2*(u*r)+a*d^2*(t*r) by grind,
        hy, show r*(w*u) = w*r*u by grind]
    omega
  · apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hr)
    rw [Int.mul_left_comm r (b*d), eq]
    clear low ab
    rw [show b*d*(d*(u*e+t*r)) = b*d^2*e*u+b*d^2*(t*r) by grind,
        hy, show r*(w*u) = w*r*u by grind]
    omega

theorem thresholdPos : 0 < threshold := Int.pow_pos (by decide)

theorem infiniteBounds : Eventually (fun x y =>
    let e := err reflected.num q x y
    0 < e ∧ (threshold+2)*q*e < y ∧ y < threshold*10*q*e) := by
  apply (covers 7471).map
  intro x y _ hxy
  obtain ⟨t,u,hu,ht,ht',hx,hy⟩ := hxy
  have r := reciprocalBounds
  have hp := distancesPos.2.1
  have eq (i : Int) : dist i = 10^after*j+i*(-h) := by
    unfold dist
    rw [Int.mul_neg, Int.sub_eq_add_neg]
  rw [eq,eq] at r
  rw [eq] at hp
  exact transferInterval _ _ (-h) q t u x y reflected.num j last (10^after)
    (Int.neg_pos.mpr hneg) hu ht ht' distancesPos.1
    (Int.add_pos thresholdPos (by decide)) (Int.mul_pos thresholdPos (by decide))
    hx hy (by rw [Int.neg_neg]; exact reflectedCross) hp r.1 r.2

private theorem fromWindow {a b p d x y l u : Int} {k : Nat}
    (hb : 0 ≤ b) (hd : b < d) (det : a*d-b*p = 1) (win : Window a b p d k x y)
    (low : (l+2)*d*err p d x y < y) (high : y < u*d*err p d x y) :
    l < k ∧ (k : Int) < u := by
  obtain ⟨he,hw,hw'⟩ := win
  unfold Above at hw
  have hp := Int.lt_of_le_of_lt hb hd
  have h₁ := Int.mul_lt_mul_of_pos_left hw hp
  have h₂ := Int.mul_lt_mul_of_pos_left hw' hp
  have h₃ := Int.mul_lt_mul_of_pos_right hd he
  have h₄ := Int.mul_nonneg hb (Int.le_of_lt he)
  have eq : d*(a*y-b*x) + b*err p d x y = y := by unfold err; grind
  constructor <;> apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hp he)) <;> grind

private theorem lengthOfWindow {n k : Nat} (hl : (10 : Int)^n < k)
    (hu : (k : Int) < 10^n*10) : Digits k (n+1) := by
  unfold Digits
  rw [Nat.add_sub_cancel, Nat.pow_succ, ← Int.ofNat_le, ← Int.ofNat_lt, Int.natCast_mul,
    Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl]
  exact ⟨Int.le_of_lt hl, hu⟩

private theorem positiveScale (z : Nat) : 0 < scale z := Nat.pow_pos (by decide)

theorem denominatorLarge : 1 < q := by
  have hp := qBounds.1
  have hpos := positiveScale Z
  exact (show ∀ (x : Int) (f : Nat), 29*(f : Int) ≤ 10*x → 0 < f → 1 < x
    by intros; omega) q _ hp hpos

private theorem capEq (n : Nat) : (↑(10^n*10 : Nat) : Int) = 10^n*10 := by
  rw [Int.natCast_mul, Int.natCast_pow]; rfl

theorem infiniteCF :
    ∃ i k, LowerCF i reflected.num q k ∧ (i+1)%2 = 1 ∧
      Digits k (J+9) ∧ Digits reflected.den (nominal-4) := by
  have est := infiniteBounds
  have cap : (↑(10^(J+8)*10 : Nat) : Int) = threshold*10 := capEq _
  obtain ⟨i,k,cf⟩ := legendre reflected denominatorLarge (10^(J+8)*10) (by
    rw [cap]
    apply est.map
    intro x y _ hh
    obtain ⟨he,l,u⟩ := hh
    have hp := Int.mul_pos (Int.mul_pos thresholdPos distancesPos.1) he
    rw [Int.add_mul, Int.add_mul] at l
    exact ⟨he, Int.lt_of_le_of_lt (Int.le_add_of_nonneg_left (Int.le_of_lt hp)) l, u⟩)
  refine ⟨i,k,cf,?_,?_,fourFewer⟩
  · obtain ⟨a,b,fr,hdet,_⟩ := cf
    have := evenIndex fr
    omega
  · obtain ⟨a,b,_,hdet,hb,hd,_,hw⟩ := cf
    obtain ⟨x,y,_,hw',_,hl,hu⟩ := (hw.both est).witness
    have h := fromWindow hb hd hdet hw' hl hu
    exact lengthOfWindow (n := J+8) h.1 h.2

#print axioms legendre
#print axioms infiniteCF
end Sikora.Counterexample
