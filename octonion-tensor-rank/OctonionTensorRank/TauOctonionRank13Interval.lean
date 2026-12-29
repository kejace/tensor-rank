module

public import Mathlib.Tactic

/-! Integer interval arithmetic on a fixed dyadic grid. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Interval

def grid : ℤ := 2 ^ 120

theorem grid_pos : 0 < grid := by decide +kernel

theorem grid_real_pos : (0 : ℝ) < grid := by exact_mod_cast grid_pos

structure Iv where
  lo : ℤ
  hi : ℤ
  deriving DecidableEq, Repr

/-- Membership uses scaled real values, avoiding division in arithmetic proofs. -/
def Contains (a : Iv) (x : ℝ) : Prop :=
  (a.lo : ℝ) ≤ x * grid ∧ x * grid ≤ a.hi

def iadd (a b : Iv) : Iv := ⟨a.lo + b.lo, a.hi + b.hi⟩

def ineg (a : Iv) : Iv := ⟨-a.hi, -a.lo⟩

def isub (a b : Iv) : Iv := iadd a (ineg b)

theorem iadd_sound {a b : Iv} {x y : ℝ}
    (hx : Contains a x) (hy : Contains b y) : Contains (iadd a b) (x + y) := by
  dsimp [Contains, iadd] at *
  push_cast
  constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

theorem ineg_sound {a : Iv} {x : ℝ} (hx : Contains a x) :
    Contains (ineg a) (-x) := by
  dsimp [Contains, ineg] at *
  push_cast
  constructor <;> linarith [hx.1, hx.2]

theorem isub_sound {a b : Iv} {x y : ℝ}
    (hx : Contains a x) (hy : Contains b y) : Contains (isub a b) (x - y) := by
  exact iadd_sound hx (ineg_sound hy)

def lowerProduct (a b : Iv) : ℤ :=
  min (min (a.lo * b.lo) (a.lo * b.hi)) (min (a.hi * b.lo) (a.hi * b.hi))

def upperProduct (a b : Iv) : ℤ :=
  max (max (a.lo * b.lo) (a.lo * b.hi)) (max (a.hi * b.lo) (a.hi * b.hi))

/-- Downward integer division and its dual upward division. -/
def imul (a b : Iv) : Iv :=
  ⟨lowerProduct a b / grid, -((-upperProduct a b) / grid)⟩

theorem floor_div_le (a : ℤ) {b : ℤ} (hb : 0 < b) :
    ((a / b : ℤ) : ℝ) * b ≤ a := by
  exact_mod_cast Int.ediv_mul_le a (ne_of_gt hb)

theorem le_ceil_div (a : ℤ) {b : ℤ} (hb : 0 < b) :
    (a : ℝ) ≤ (-((-a) / b) : ℤ) * (b : ℝ) := by
  have h := floor_div_le (-a) hb
  push_cast at *
  linarith

/-- Multiplication by a constant preserves the bounds given at both endpoints. -/
theorem linear_bounds {l u x c L U : ℝ}
    (hx : l ≤ x ∧ x ≤ u) (hl : L ≤ c*l ∧ c*l ≤ U)
    (hu : L ≤ c*u ∧ c*u ≤ U) : L ≤ c*x ∧ c*x ≤ U := by
  rcases le_total 0 c with hc | hc
  · constructor <;> nlinarith [mul_le_mul_of_nonneg_left hx.1 hc,
      mul_le_mul_of_nonneg_left hx.2 hc]
  · constructor <;> nlinarith [mul_le_mul_of_nonpos_left hx.1 hc,
      mul_le_mul_of_nonpos_left hx.2 hc]

/-- A bilinear function on a rectangle lies between its four corner values. -/
theorem rectangle_product {l u m v x y L U : ℝ}
    (hx : l ≤ x ∧ x ≤ u) (hy : m ≤ y ∧ y ≤ v)
    (hL : L ≤ l*m ∧ L ≤ l*v ∧ L ≤ u*m ∧ L ≤ u*v)
    (hU : l*m ≤ U ∧ l*v ≤ U ∧ u*m ≤ U ∧ u*v ≤ U) :
    L ≤ x*y ∧ x*y ≤ U := by
  have hl := linear_bounds hy ⟨hL.1, hU.1⟩ ⟨hL.2.1, hU.2.1⟩
  have hu := linear_bounds hy ⟨hL.2.2.1, hU.2.2.1⟩ ⟨hL.2.2.2, hU.2.2.2⟩
  have hl' : L ≤ y*l ∧ y*l ≤ U := by simpa only [mul_comm] using hl
  have hu' : L ≤ y*u ∧ y*u ≤ U := by simpa only [mul_comm] using hu
  simpa only [mul_comm] using linear_bounds hx hl' hu'

theorem imul_sound {a b : Iv} {x y : ℝ}
    (hx : Contains a x) (hy : Contains b y) : Contains (imul a b) (x * y) := by
  have hl : lowerProduct a b ≤ a.lo*b.lo ∧ lowerProduct a b ≤ a.lo*b.hi ∧
      lowerProduct a b ≤ a.hi*b.lo ∧ lowerProduct a b ≤ a.hi*b.hi := by
    dsimp [lowerProduct]
    omega
  have hu : a.lo*b.lo ≤ upperProduct a b ∧ a.lo*b.hi ≤ upperProduct a b ∧
      a.hi*b.lo ≤ upperProduct a b ∧ a.hi*b.hi ≤ upperProduct a b := by
    dsimp [upperProduct]
    omega
  have hlr : (lowerProduct a b : ℝ) ≤ (a.lo : ℝ)*b.lo ∧
      (lowerProduct a b : ℝ) ≤ (a.lo : ℝ)*b.hi ∧
      (lowerProduct a b : ℝ) ≤ (a.hi : ℝ)*b.lo ∧
      (lowerProduct a b : ℝ) ≤ (a.hi : ℝ)*b.hi := by exact_mod_cast hl
  have hur : (a.lo : ℝ)*b.lo ≤ (upperProduct a b : ℝ) ∧
      (a.lo : ℝ)*b.hi ≤ (upperProduct a b : ℝ) ∧
      (a.hi : ℝ)*b.lo ≤ (upperProduct a b : ℝ) ∧
      (a.hi : ℝ)*b.hi ≤ (upperProduct a b : ℝ) := by exact_mod_cast hu
  have hc := rectangle_product hx hy hlr hur
  constructor
  · apply (mul_le_mul_iff_left₀ grid_real_pos).mp
    convert (floor_div_le (lowerProduct a b) grid_pos).trans hc.1 using 1 <;>
      (try simp only [imul]); ring
  · apply (mul_le_mul_iff_left₀ grid_real_pos).mp
    convert hc.2.trans (le_ceil_div (upperProduct a b) grid_pos) using 1 <;>
      (try simp only [imul]); ring

/-- Floor of a signed rational number; the actual division has positive denominator. -/
def ratioFloor (a b : ℤ) : ℤ := if 0 < b then a / b else (-a) / (-b)

def ratioCeil (a b : ℤ) : ℤ := -ratioFloor (-a) b

theorem ratioFloor_le (a : ℤ) {b : ℤ} (hb : b ≠ 0) :
    (ratioFloor a b : ℝ) ≤ (a : ℝ) / b := by
  by_cases hp : 0 < b
  · have hbr : (0 : ℝ) < b := by exact_mod_cast hp
    simpa [ratioFloor, hp] using (le_div_iff₀ hbr).mpr (floor_div_le a hp)
  · have hn : 0 < -b := by omega
    have hbr : (0 : ℝ) < -b := by exact_mod_cast hn
    have hh := floor_div_le (-a) hn
    push_cast at hh
    simpa [ratioFloor, hp] using (le_div_iff₀ hbr).mpr hh

theorem le_ratioCeil (a : ℤ) {b : ℤ} (hb : b ≠ 0) :
    (a : ℝ) / b ≤ (ratioCeil a b : ℝ) := by
  have h := ratioFloor_le (-a) hb
  dsimp [ratioCeil]
  push_cast at *
  rw [neg_div] at h
  linarith

def irec (a : Iv) : Iv :=
  ⟨ratioFloor (grid * grid) a.hi, ratioCeil (grid * grid) a.lo⟩

theorem irec_sound {a : Iv} {x : ℝ} (hx : Contains a x)
    (ha : 0 < a.lo ∨ a.hi < 0) : Contains (irec a) (1 / x) := by
  have hs : (1 / (a.hi : ℝ) ≤ 1 / (x * grid) ∧
      1 / (x * grid) ≤ 1 / (a.lo : ℝ)) ∧
      a.lo ≠ 0 ∧ a.hi ≠ 0 ∧ x ≠ 0 := by
    rcases ha with hp | hn
    · have hp' : (0 : ℝ) < a.lo := by exact_mod_cast hp
      have hx' : 0 < x * (grid : ℝ) := hp'.trans_le hx.1
      have hh' : (0 : ℝ) < a.hi := hx'.trans_le hx.2
      refine ⟨⟨one_div_le_one_div_of_le hx' hx.2,
        one_div_le_one_div_of_le hp' hx.1⟩, ne_of_gt hp, ?_, ?_⟩
      · exact_mod_cast ne_of_gt hh'
      · exact ne_of_gt ((mul_pos_iff_of_pos_right grid_real_pos).mp hx')
    · have hn' : (a.hi : ℝ) < 0 := by exact_mod_cast hn
      have hx' : x * (grid : ℝ) < 0 := hx.2.trans_lt hn'
      have hl' : (a.lo : ℝ) < 0 := hx.1.trans_lt hx'
      refine ⟨⟨one_div_le_one_div_of_neg_of_le hn' hx.2,
        one_div_le_one_div_of_neg_of_le hx' hx.1⟩, ?_, ne_of_lt hn, ?_⟩
      · exact_mod_cast ne_of_lt hl'
      · apply ne_of_lt
        nlinarith [grid_real_pos]
  have hg : (0 : ℝ) ≤ grid * grid := mul_self_nonneg _
  have hid : (grid : ℝ) * grid * (1 / (x * grid)) = (1 / x) * grid := by
    field_simp
  have hlow := ratioFloor_le (grid * grid) hs.2.2.1
  have hhigh := le_ratioCeil (grid * grid) hs.2.1
  push_cast at hlow hhigh
  constructor
  · have hm := mul_le_mul_of_nonneg_left hs.1.1 hg
    rw [hid] at hm
    exact hlow.trans (by simpa only [div_eq_mul_inv, one_div, one_mul] using hm)
  · have hm := mul_le_mul_of_nonneg_left hs.1.2 hg
    rw [hid] at hm
    exact (show (1 / x) * grid ≤ (grid : ℝ) * grid / a.lo by
      simpa only [div_eq_mul_inv, one_div, one_mul] using hm).trans hhigh

def point (n : ℤ) : Iv := ⟨n * grid, n * grid⟩

theorem point_sound (n : ℤ) : Contains (point n) (n : ℝ) := by
  simp [Contains, point]

def ipow (a : Iv) : ℕ → Iv
  | 0 => point 1
  | n + 1 => imul (ipow a n) a

theorem ipow_sound {a : Iv} {x : ℝ} (hx : Contains a x) (n : ℕ) :
    Contains (ipow a n) (x ^ n) := by
  induction n with
  | zero => simpa [ipow] using point_sound 1
  | succ n hn => simpa [ipow, pow_succ] using imul_sound hn hx

/-- A sparse polynomial term with a dyadic interval for its coefficient. -/
structure Term (d : ℕ) where
  coefficient : Iv
  exponent : Fin d → ℕ

/-- The variables are multiplied in coordinate order. -/
def monomial {d : ℕ} (a : Fin d → Iv) (e : Fin d → ℕ) : Iv :=
  (List.finRange d).foldr (fun i acc => imul (ipow (a i) (e i)) acc) (point 1)

theorem monomial_sound {d : ℕ} (a : Fin d → Iv) (x : Fin d → ℝ)
    (hx : ∀ i, Contains (a i) (x i)) (e : Fin d → ℕ) :
    Contains (monomial a e) (∏ i, x i ^ e i) := by
  have h : ∀ l : List (Fin d), Contains
      (l.foldr (fun i acc => imul (ipow (a i) (e i)) acc) (point 1))
      ((l.map (fun i => x i ^ e i)).prod) := by
    intro l
    induction l with
    | nil => simpa using point_sound 1
    | cons i l hl => exact imul_sound (ipow_sound (hx i) (e i)) hl
  simpa [monomial, List.prod_ofFn, ← List.ofFn_eq_map] using h (List.finRange d)

def sparseEval {d : ℕ} (a : Fin d → Iv) (p : List (Term d)) : Iv :=
  p.foldr (fun t acc => iadd (imul t.coefficient (monomial a t.exponent)) acc) (point 0)

/-- Sound sparse evaluation, with arbitrary real coefficients enclosed by the data. -/
theorem sparseEval_sound {d : ℕ} (a : Fin d → Iv) (x : Fin d → ℝ)
    (hx : ∀ i, Contains (a i) (x i)) (p : List (Term d))
    (c : Term d → ℝ) (hc : ∀ t ∈ p, Contains t.coefficient (c t)) :
    Contains (sparseEval a p) ((p.map (fun t => c t * ∏ i, x i ^ t.exponent i)).sum) := by
  induction p with
  | nil => simpa [sparseEval] using point_sound 0
  | cons t p hp =>
    exact iadd_sound (imul_sound (hc t (by simp)) (monomial_sound a x hx t.exponent))
      (hp (fun t ht => hc t (by simp [ht])))

/-- Exact rational constants are rounded after scaling, including negative denominators. -/
def rational (n d : ℤ) : Iv :=
  ⟨ratioFloor (n * grid) d, ratioCeil (n * grid) d⟩

theorem rational_sound (n : ℤ) {d : ℤ} (hd : d ≠ 0) :
    Contains (rational n d) ((n : ℝ) / d) := by
  dsimp only [Contains, rational]
  constructor
  · convert ratioFloor_le (n * grid) hd using 1; push_cast; ring
  · convert le_ratioCeil (n * grid) hd using 1; push_cast; ring

def idiv (a b : Iv) : Iv := imul a (irec b)

theorem idiv_sound {a b : Iv} {x y : ℝ}
    (hx : Contains a x) (hy : Contains b y) (hb : 0 < b.lo ∨ b.hi < 0) :
    Contains (idiv a b) (x / y) := by
  simpa only [idiv, div_eq_mul_inv, one_div, one_mul] using imul_sound hx (irec_sound hy hb)

theorem positive_of_lower {a : Iv} {x : ℝ} (hx : Contains a x) (ha : 0 < a.lo) :
    0 < x := by
  have hl : (0 : ℝ) < a.lo := by exact_mod_cast ha
  have hg := grid_real_pos
  have hh := hx.1
  nlinarith

theorem le_of_upper {a : Iv} {x e : ℝ} (hx : Contains a x)
    (ha : (a.hi : ℝ) ≤ e * grid) : x ≤ e := by
  have hg := grid_real_pos
  have hh := hx.2
  nlinarith

end OctonionTensorRank.Rank13Interval
