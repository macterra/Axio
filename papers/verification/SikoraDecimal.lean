import SikoraInterval
/-!
# The infinite decimal as nested closed intervals

At block n the endpoints are through n / unitAt n and
(through n + 1) / unitAt n. All inequalities used for infinite continued
fractions are strict linear tests on both endpoints of sufficiently late
intervals. Theorem irrational shows that these tests decide every
nontrivial rational cut.
-/

namespace Sikora.Counterexample

def unitAt (n : Nat) : Int := 10^lengthThrough n

theorem unitPos (n : Nat) : 0 < unitAt n := Int.pow_pos (by decide)

/-- Both endpoints of every sufficiently late decimal interval satisfy P. -/
def Eventually (P : Int → Int → Prop) : Prop :=
  ∃ n : Nat, ∀ m ≥ n, ∀ i : Int, 0 ≤ i → i ≤ 1 → P (through m+i) (unitAt m)

theorem Eventually.both {P Q : Int → Int → Prop} (a : Eventually P) (b : Eventually Q) :
    Eventually (fun x y => P x y ∧ Q x y) := by
  obtain ⟨n, hn⟩ := a
  obtain ⟨k, hk⟩ := b
  exact ⟨max n k, fun m hm i hi hj =>
    ⟨hn m (by omega) i hi hj, hk m (by omega) i hi hj⟩⟩

theorem Eventually.map {P Q : Int → Int → Prop} (a : Eventually P)
    (f : ∀ x y, 0 < y → P x y → Q x y) : Eventually Q := by
  obtain ⟨n, hn⟩ := a
  exact ⟨n, fun m hm i hi hj => f _ _ (unitPos m) (hn m hm i hi hj)⟩

theorem Eventually.witness {P : Int → Int → Prop} (a : Eventually P) :
    ∃ x y, 0 < y ∧ P x y := by
  obtain ⟨n, hn⟩ := a
  exact ⟨_, _, unitPos n, hn n (Nat.le_refl _) 0 (by decide) (by decide)⟩

theorem appendBounds (b a i : Int) (d : Nat) (hb : 0 < b) (hi : 0 ≤ i) (hd : i+d ≤ b) :
    a*b^d ≤ append b a i d ∧ append b a i d + 1 ≤ (a+1)*b^d := by
  induction d with
  | zero => simp [append]
  | succ d ih =>
    rw [Int.natCast_succ] at hd
    obtain ⟨l,u⟩ := ih (by omega)
    have hl := Int.mul_le_mul_of_nonneg_right l (Int.le_of_lt hb)
    have hu := Int.mul_le_mul_of_nonneg_right u (Int.le_of_lt hb)
    rw [append, Int.pow_succ b d, ← Int.mul_assoc, ← Int.mul_assoc]
    constructor <;> grind

theorem unitStep (n : Nat) :
    unitAt (n+1) = unitAt n * ((10 : Int)^(n+1))^(9*10^n) := by
  unfold unitAt
  rw [lengthStep, Int.pow_add, Nat.mul_assoc (n+1), Int.pow_mul]

theorem radix (n : Nat) : (10 : Int)^n+↑(9*10^n : Nat) = 10^(n+1) := by
  rw [Int.natCast_mul, Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl,
    show (↑(9 : Nat) : Int) = 9 by rfl, Int.pow_succ]
  omega

theorem nested (n m : Nat) (hm : n ≤ m) :
    ∃ w : Int, 0 < w ∧ unitAt m = unitAt n*w ∧
      through n*w ≤ through m ∧ through m+1 ≤ (through n+1)*w := by
  induction hm with
  | refl => exact ⟨1, by decide, by simp⟩
  | @step k _ ih =>
    obtain ⟨w, hw, e, l, u⟩ := ih
    let t := ((10 : Int)^(k+1))^(9*10^k)
    have ht : 0 < t := Int.pow_pos (Int.pow_pos (by decide))
    have ha := appendBounds _ (through k) _ _ (Int.pow_pos (by decide))
      (Int.le_of_lt (Int.pow_pos (by decide))) (Int.le_of_eq (radix k))
    refine ⟨w*t, Int.mul_pos hw ht, ?_, ?_, ?_⟩
    · rw [unitStep, e, Int.mul_assoc]
    · rw [← Int.mul_assoc]
      exact Int.le_trans (Int.mul_le_mul_of_nonneg_right l (Int.le_of_lt ht)) ha.1
    · rw [← Int.mul_assoc]
      exact Int.le_trans ha.2 (Int.mul_le_mul_of_nonneg_right u (Int.le_of_lt ht))

theorem covers (n : Nat) : Eventually (fun x y =>
    ∃ t u : Int, 0 < u ∧ 0 ≤ t ∧ t ≤ u ∧ x = through n*u+t ∧ y = unitAt n*u) := by
  refine ⟨n, ?_⟩
  intro m h i hi hj
  obtain ⟨u, hp, he, hl, hu⟩ := nested n m h
  rw [Int.add_mul, Int.one_mul] at hu
  exact ⟨through m+i-through n*u, u, hp, by omega, by omega, by omega, he⟩

private theorem skip (b a i : Int) (d : Nat) :
    append b a i (d+1) = append b (a*b+i) (i+1) d := by
  induction d with
  | zero => simp [append]
  | succ d ih =>
    rw [append, ih, append, Int.natCast_succ]
    grind

/-- The zeros after the first digit of 10^n give a short rational interval.
The next entry makes the lower endpoint strict. -/
theorem zeros (n : Nat) :
    ∃ w : Int, 0 < w ∧ unitAt (n+1) = unitAt n * 10^(n+1)*w ∧
      (through n*10+1)*10^n*w < through (n+1) ∧
      through (n+1)+1 ≤ ((through n*10+1)*10^n+1)*w := by
  let d := 9*10^n-2
  have hp : 0 < (10 : Int)^n := Int.pow_pos (by decide)
  have he : 9*10^n = d+1+1 := by
    have hh : 0 < (10 : Nat)^n := Nat.pow_pos (by decide)
    unfold d
    omega
  let b := (10 : Int)^(n+1)
  let a := (through n*10+1)*10^n
  have hb : 0 < b := Int.pow_pos (by decide)
  have hd : 10^n+1+1+(d : Int) ≤ b := by
    have hr := radix n
    rw [he, Int.natCast_succ, Int.natCast_succ] at hr
    unfold b
    omega
  have hw : 0 < b^d := Int.pow_pos hb
  have ht : through (n+1) = append b (a*b+(10^n+1)) (10^n+1+1) d := by
    rw [through, he, skip, skip, show through n*10^(n+1)+10^n = a by
      unfold a; rw [Int.pow_succ]; grind]
  have ht' := appendBounds b (a*b+(10^n+1)) _ d hb (by omega) hd
  refine ⟨b^(d+1), Int.pow_pos hb, ?_, ?_, ?_⟩
  · rw [unitStep, he, Int.pow_succ _ (d+1)]
    unfold b
    grind
  · have h := Int.mul_lt_mul_of_pos_right (by omega : a*b < a*b+(10^n+1)) hw
    rw [ht, Int.pow_succ b d, Int.mul_comm (b^d), ← Int.mul_assoc]
    exact Int.lt_of_lt_of_le h ht'.1
  · have h := Int.mul_le_mul_of_nonneg_right (by rw [Int.add_mul, Int.one_mul]; omega :
        a*b+(10^n+1)+1 ≤ (a+1)*b) (Int.le_of_lt hw)
    rw [ht, Int.pow_succ b d, Int.mul_comm (b^d), ← Int.mul_assoc]
    exact Int.le_trans ht'.2 h

private theorem separate (a b e f r x y u : Int) (ha : 0 < a) (hr : a < r)
    (hu : 0 < u) (hl : e*r*u < x) (hh : x ≤ (e*r+1)*u) (he : y = f*r*u) :
    (0 ≤ a*e+b*f → 0 < a*x+b*y) ∧ (a*e+b*f < 0 → a*x+b*y < 0) := by
  have hp := Int.mul_pos (Int.lt_trans ha hr) hu
  rw [he]
  constructor
  · intro h
    have h₁ := Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt hp)
    have h₂ := Int.mul_lt_mul_of_pos_left hl ha
    grind
  · intro h
    have h₁ := Int.mul_le_mul_of_nonneg_right (by omega : a*e+b*f ≤ -1) (Int.le_of_lt hp)
    have h₂ := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt ha)
    have h₃ := Int.mul_lt_mul_of_pos_right hr hu
    grind

private theorem splitPos (a b : Int) (ha : 0 < a) :
    Eventually (fun x y => 0 < a*x+b*y) ∨ Eventually (fun x y => a*x+b*y < 0) := by
  let n := a.toNat
  have hr : a < (10 : Int)^n := by
    have h := Nat.lt_pow_self (n := n) (a := 10) (by decide)
    have h' := Int.ofNat_lt.mpr h
    rw [Int.natCast_pow, show (↑(10 : Nat) : Int) = 10 by rfl] at h'
    unfold n at *
    omega
  obtain ⟨w, hw, he, hl, hu⟩ := zeros n
  let e := through n*10+1
  let f := unitAt n*10
  have stable : Eventually (fun x y =>
      (0 ≤ a*e+b*f → 0 < a*x+b*y) ∧ (a*e+b*f < 0 → a*x+b*y < 0)) := by
    apply (covers (n+1)).map
    intro x y _ h
    obtain ⟨t,u,hp,ht,ht',rfl,rfl⟩ := h
    apply separate a b e f _ _ _ (w*u) ha hr (Int.mul_pos hw hp)
    · rw [← Int.mul_assoc]
      exact Int.lt_of_lt_of_le (Int.mul_lt_mul_of_pos_right hl hp) (by omega)
    · rw [← Int.mul_assoc]
      have aux := Int.mul_le_mul_of_nonneg_right hu (Int.le_of_lt hp)
      rw [Int.add_mul, Int.one_mul] at aux
      exact Int.le_trans (by omega) aux
    · rw [he, Int.pow_succ 10 n]
      unfold f
      grind
  by_cases h : 0 ≤ a*e+b*f
  · exact .inl (stable.map fun _ _ _ h' => h'.1 h)
  · exact .inr (stable.map fun _ _ _ h' => h'.2 (by omega))

/-- No rational can belong to every interval of the infinite decimal. -/
theorem irrational (a b : Int) (ha : a ≠ 0 ∨ b ≠ 0) :
    Eventually (fun x y => 0 < a*x+b*y) ∨ Eventually (fun x y => a*x+b*y < 0) := by
  by_cases h : 0 < a
  · exact splitPos a b h
  by_cases h' : a < 0
  · rcases splitPos (-a) (-b) (by omega) with hp | hn
    · exact .inr (hp.map fun _ _ _ hx => by rw [Int.neg_mul, Int.neg_mul] at hx; omega)
    · exact .inl (hn.map fun _ _ _ hx => by rw [Int.neg_mul, Int.neg_mul] at hx; omega)
  have hz : a = 0 := by omega
  subst a
  by_cases hb : 0 < b
  · exact .inl ⟨0, fun m _ _ _ _ => by simpa using Int.mul_pos hb (unitPos m)⟩
  · exact .inr ⟨0, fun m _ _ _ _ => by
      have ht := Int.mul_pos (by omega : 0 < -b) (unitPos m)
      rw [Int.neg_mul] at ht
      simp; omega⟩

#print axioms irrational
end Sikora.Counterexample
