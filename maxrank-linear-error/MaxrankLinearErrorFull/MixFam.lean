module

public import MaxrankLinearErrorFull.Columns

/-!
# The mixed block family: blocks of size `3` and `2`

The coordinates are `m` blocks of size `3` and `t` blocks of size `2`, so
`n = 3 m + 2 t`. Ordinary points `((i, j), s)` carry the labels `{0, 1, 2}`
when both blocks have size `3` and the labels `{0, 2}` otherwise. The third
factors use `p₀ j` for the labels `0, 1`, `p₂ j` for `2`, `q₀ i` for `0` and
`q₁ i` for `1, 2`. Column `j` has `5` cancellation terms if its block has
size `3` and `4` otherwise, and the same holds for rows. The length is
`3 m² + 4 m t + 2 t² + 10 m + 8 t`.

All local vectors are written in `Fin 3`; on a block of size `2` the
coordinate `2` is a dummy. The cell matrices have rows `Ω × Fin 3 × Fin 3`,
and a dummy row is hit by its own unit column.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Mix
open TensorRankCore BMAsymptotics

/-- Blocks: `m` of size `3`, `t` of size `2`. -/
abbrev Blk (m t : ℕ) := Fin m ⊕ Fin t

/-- Coordinates. -/
abbrev Om (m t : ℕ) := (Fin m × Fin 3) ⊕ (Fin t × Fin 2)

theorem card_Om (m t : ℕ) : Fintype.card (Om m t) = 3 * m + 2 * t := by
  simp only [Om, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]; ring

/-- An enumeration of the coordinates. -/
def eO (m t : ℕ) : Om m t ≃ Fin (3 * m + 2 * t) := Fintype.equivFinOfCardEq (card_Om m t)

variable {m t : ℕ}

/-- The block of a coordinate. -/
def blk : Om m t → Blk m t
  | .inl (i, _) => .inl i
  | .inr (u, _) => .inr u

/-- The local index of a coordinate. -/
def loc : Om m t → Fin 3
  | .inl (_, a) => a
  | .inr (_, c) => c.castSucc

/-- The coordinate with local index `a` in block `b`. -/
def crd : Blk m t → Fin 3 → Om m t
  | .inl i, a => .inl (i, a)
  | .inr u, a => .inr (u, ⟨a.val % 2, Nat.mod_lt _ (by norm_num)⟩)

theorem crd_blk_loc (x : Om m t) : crd (blk x) (loc x) = x := by
  rcases x with ⟨i, a⟩ | ⟨u, c⟩
  · rfl
  · simp only [blk, loc, crd, Fin.val_castSucc]
    congr; exact Nat.mod_eq_of_lt c.2

/-- Dummy local indices: index `2` in a block of size `2`. -/
def dum : Blk m t → Fin 3 → Bool
  | .inl _, _ => false
  | .inr _, a => decide (a = 2)

theorem dum_loc (x : Om m t) : dum (blk x) (loc x) = false := by
  rcases x with ⟨i, a⟩ | ⟨u, c⟩
  · rfl
  · simp only [dum, blk, loc, decide_eq_false_iff_not]
    intro h
    have := congrArg Fin.val h
    simp at this
    omega

/-- Extension of a local vector by zero. -/
def eb {R : Type*} [Zero R] : Blk m t → (Fin 3 → R) → Om m t → R
  | .inl i, v, .inl (i', c) => if i' = i then v c else 0
  | .inr u, v, .inr (u', c) => if u' = u then v c.castSucc else 0
  | .inl _, _, .inr _ => 0
  | .inr _, _, .inl _ => 0

theorem eb_eq {R : Type*} [Zero R] (b : Blk m t) (v : Fin 3 → R) (x : Om m t) :
    eb b v x = if blk x = b then v (loc x) else 0 := by
  rcases b with i | u <;> rcases x with ⟨i', c⟩ | ⟨u', c⟩ <;> simp [eb, blk, loc]

/-! ### Ordinary points -/

/-- Pairs of blocks that are not both of size `3`. -/
abbrev PX (m t : ℕ) := (Fin m × Fin t) ⊕ ((Fin t × Fin m) ⊕ (Fin t × Fin t))

def pxRow : PX m t → Blk m t
  | .inl (i, _) => .inl i
  | .inr (.inl (u, _)) => .inr u
  | .inr (.inr (u, _)) => .inr u

def pxCol : PX m t → Blk m t
  | .inl (_, u) => .inr u
  | .inr (.inl (_, j)) => .inl j
  | .inr (.inr (_, u)) => .inr u

/-- Ordinary points: labels `{0,1,2}` on size-3 pairs, `{0,2}` elsewhere. -/
abbrev Ord (m t : ℕ) := ((Fin m × Fin m) × Fin 3) ⊕ (PX m t × Fin 2)

def orow : Ord m t → Blk m t
  | .inl ((i, _), _) => .inl i
  | .inr (x, _) => pxRow x

def ocol : Ord m t → Blk m t
  | .inl ((_, j), _) => .inl j
  | .inr (x, _) => pxCol x

def olab : Ord m t → Fin 3
  | .inl (_, s) => s
  | .inr (_, τ) => ![0, 2] τ

theorem card_Ord (m t : ℕ) : Fintype.card (Ord m t) = 3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 := by
  simp only [Ord, PX, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]; ring

/-- Scalar parameters. Local vectors are indexed by `Fin 3` in every block. -/
inductive PM (m t : ℕ) where
  | lam (j : Blk m t)
  | mu (i : Blk m t)
  | f (i : Blk m t) (s a : Fin 3)
  | f' (i : Blk m t) (s a : Fin 3)
  | g (j : Blk m t) (s b : Fin 3)
  | g' (j : Blk m t) (s b : Fin 3)
  | p0 (j : Blk m t) (k : Om m t)
  | p2 (j : Blk m t) (k : Om m t)
  | q0 (i : Blk m t) (k : Om m t)
  | q1 (i : Blk m t) (k : Om m t)
  deriving DecidableEq

set_option synthInstance.maxSize 4096 in
set_option synthInstance.maxHeartbeats 400000 in
deriving instance Fintype for PM

variable {R : Type*} [CommRing R]

/-- The `p` vector of label `s`. -/
def Pv (θ : PM m t → R) (s : Fin 3) (j : Blk m t) (k : Om m t) : R :=
  ![θ (.p0 j k), θ (.p0 j k), θ (.p2 j k)] s

/-- The `q` vector of label `s`. -/
def Qv (θ : PM m t → R) (s : Fin 3) (i : Blk m t) (k : Om m t) : R :=
  ![θ (.q0 i k), θ (.q1 i k), θ (.q1 i k)] s

theorem map_Pv {S : Type*} [CommRing S] (φ : R →+* S) (θ : PM m t → R) (s : Fin 3)
    (j : Blk m t) (k : Om m t) : φ (Pv θ s j k) = Pv (fun x => φ (θ x)) s j k := by
  fin_cases s <;> rfl

theorem map_Qv {S : Type*} [CommRing S] (φ : R →+* S) (θ : PM m t → R) (s : Fin 3)
    (i : Blk m t) (k : Om m t) : φ (Qv θ s i k) = Qv (fun x => φ (θ x)) s i k := by
  fin_cases s <;> rfl

def oA (θ : PM m t → R) (i j : Blk m t) (s : Fin 3) (a : Fin 3) : R :=
  θ (.f i s a) + θ (.lam j) * θ (.f' i s a)

def oB (θ : PM m t → R) (i j : Blk m t) (s : Fin 3) (b : Fin 3) : R :=
  θ (.g j s b) + θ (.mu i) * θ (.g' j s b)

/-- Local vectors of an ordinary point. -/
def qA (θ : PM m t → R) (q : Ord m t) : Fin 3 → R := oA θ (orow q) (ocol q) (olab q)
def qB (θ : PM m t → R) (q : Ord m t) : Fin 3 → R := oB θ (orow q) (ocol q) (olab q)
def qC (θ : PM m t → R) (q : Ord m t) : Om m t → R :=
  fun k => Pv θ (olab q) (ocol q) k + Qv θ (olab q) (orow q) k

/-! ### Cell matrices -/

abbrev Row (m t : ℕ) := Om m t × Fin 3 × Fin 3

/-- Extra column labels: `p`-side terms of the column (first-factor
variations) and `q`-side terms of the row (second-factor variations). -/
abbrev ExP := Fin 3 × (Fin 3 ⊕ Fin 2)
abbrev ExQ := Fin 3 × (Fin 2 ⊕ Fin 3)

abbrev Col (m t : ℕ) := (Ord m t × (Fin 3 ⊕ (Fin 3 ⊕ Om m t))) ⊕ ((ExP ⊕ ExQ) ⊕ Row m t)

def dl (w : Fin 3) : Fin 3 → R := fun b => if b = w then 1 else 0

/-- Second factor (local) of the `p`-side term `e` of column `j`. -/
def exB (θ : PM m t → R) : Blk m t → Fin 3 ⊕ Fin 2 → Fin 3 → R
  | _, .inl w => dl w
  | .inl j, .inr τ => fun b => ![θ (.g (.inl j) 2 b), θ (.g' (.inl j) 2 b)] τ
  | .inr _, .inr τ => dl τ.castSucc

/-- Third factor of the `p`-side term `e` of column `j`. -/
def exC (θ : PM m t → R) (j : Blk m t) : Fin 3 ⊕ Fin 2 → Om m t → R
  | .inl _ => fun k => θ (.p0 j k)
  | .inr _ => fun k => θ (.p2 j k)

/-- First factor (local) of the `q`-side term `e` of row `i`. -/
def exA (θ : PM m t → R) : Blk m t → Fin 2 ⊕ Fin 3 → Fin 3 → R
  | .inl i, .inl τ => fun a => ![θ (.f (.inl i) 0 a), θ (.f' (.inl i) 0 a)] τ
  | .inr _, .inl τ => dl τ.castSucc
  | _, .inr w => dl w

/-- Third factor of the `q`-side term `e` of row `i`. -/
def exD (θ : PM m t → R) (i : Blk m t) : Fin 2 ⊕ Fin 3 → Om m t → R
  | .inl _ => fun k => θ (.q0 i k)
  | .inr _ => fun k => θ (.q1 i k)

/-- The ordinary part of the cell matrix. -/
def Jord (i j : Blk m t) (θ : PM m t → R) : Matrix (Row m t) (Ord m t × (Fin 3 ⊕ (Fin 3 ⊕ Om m t))) R :=
  fun r c => match c.2 with
  | .inl a => if ocol c.1 = j ∧ r.2.1 = a then qB θ c.1 r.2.2 * qC θ c.1 r.1 else 0
  | .inr (.inl b) => if orow c.1 = i ∧ r.2.2 = b then qA θ c.1 r.2.1 * qC θ c.1 r.1 else 0
  | .inr (.inr k) => if orow c.1 = i ∧ ocol c.1 = j ∧ r.1 = k then
      qA θ c.1 r.2.1 * qB θ c.1 r.2.2 else 0

/-- The extra part of the cell matrix. -/
def Jex (i j : Blk m t) (θ : PM m t → R) : Matrix (Row m t) (ExP ⊕ ExQ) R :=
  fun r c => match c with
  | .inl (a, e) => if r.2.1 = a then exB θ j e r.2.2 * exC θ j e r.1 else 0
  | .inr (b, e) => if r.2.2 = b then exA θ i e r.2.1 * exD θ i e r.1 else 0

/-- The dummy part of the cell matrix. -/
def Jdum (i j : Blk m t) : Matrix (Row m t) (Row m t) R :=
  fun r c => if r = c ∧ (dum i r.2.1 || dum j r.2.2) = true then 1 else 0

def JM (i j : Blk m t) (θ : PM m t → R) : Matrix (Row m t) (Col m t) R :=
  Matrix.fromCols (Jord i j θ) (Matrix.fromCols (Jex i j θ) (Jdum i j))

theorem JM_map {S : Type*} [CommRing S] (φ : R →+* S) (i j : Blk m t) (θ : PM m t → R) :
    (JM i j θ).map φ = JM i j (fun x => φ (θ x)) := by
  ext r (⟨q, a | b | k⟩ | (⟨a, e⟩ | ⟨b, e⟩) | c)
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inl, Jord]
    split_ifs <;> simp [qB, qC, oB, map_Pv, map_Qv]
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inl, Jord]
    split_ifs <;> simp [qA, qC, oA, map_Pv, map_Qv]
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inl, Jord]
    split_ifs <;> simp [qA, qB, oA, oB]
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inr, Matrix.fromCols_apply_inl, Jex]
    split_ifs
    · rcases j with j | u <;> rcases e with w | τ <;>
        simp only [exB, exC, dl, map_mul] <;> (try split_ifs) <;> simp <;> fin_cases τ <;> rfl
    · simp
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inr, Matrix.fromCols_apply_inl, Jex]
    split_ifs
    · rcases i with i | u <;> rcases e with τ | w <;>
        simp only [exA, exD, dl, map_mul] <;> (try split_ifs) <;> simp <;> fin_cases τ <;> rfl
    · simp
  · simp only [JM, Matrix.map_apply, Matrix.fromCols_apply_inr, Jdum]
    split_ifs <;> simp

/-! ### Cancellation terms -/

abbrev CP (m t : ℕ) := (Fin m × (Fin 3 ⊕ Fin 2)) ⊕ (Fin t × (Fin 2 ⊕ Fin 2))
abbrev CQ (m t : ℕ) := (Fin m × (Fin 2 ⊕ Fin 3)) ⊕ (Fin t × (Fin 2 ⊕ Fin 2))

def cpB : CP m t → Blk m t
  | .inl (j, _) => .inl j
  | .inr (u, _) => .inr u

def cpE : CP m t → Fin 3 ⊕ Fin 2
  | .inl (_, e) => e
  | .inr (_, .inl w) => .inl w.castSucc
  | .inr (_, .inr τ) => .inr τ

def cqB : CQ m t → Blk m t
  | .inl (i, _) => .inl i
  | .inr (u, _) => .inr u

def cqE : CQ m t → Fin 2 ⊕ Fin 3
  | .inl (_, e) => e
  | .inr (_, .inl τ) => .inl τ
  | .inr (_, .inr w) => .inr w.castSucc

theorem card_terms (m t : ℕ) : Fintype.card (Ord m t ⊕ (CP m t ⊕ CQ m t)) =
    3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t := by
  simp only [Fintype.card_sum, card_Ord, CP, CQ, Fintype.card_prod, Fintype.card_fin]; ring

variable (θ : PM m t → R)

/-- First factor of a `p`-side term. -/
def cpA : CP m t → Om m t → R
  | .inl (j, .inl w) => fun x =>
      (∑ i : Fin m, (oB θ (.inl i) (.inl j) 0 w * eb (.inl i) (oA θ (.inl i) (.inl j) 0) x +
        oB θ (.inl i) (.inl j) 1 w * eb (.inl i) (oA θ (.inl i) (.inl j) 1) x)) +
      ∑ u : Fin t, oB θ (.inr u) (.inl j) 0 w * eb (.inr u) (oA θ (.inr u) (.inl j) 0) x
  | .inl (j, .inr τ) => fun x =>
      ∑ i : Blk m t, ![1, θ (.mu i)] τ * eb i (oA θ i (.inl j) 2) x
  | .inr (u, .inl w) => fun x =>
      ∑ i : Blk m t, oB θ i (.inr u) 0 w.castSucc * eb i (oA θ i (.inr u) 0) x
  | .inr (u, .inr w) => fun x =>
      ∑ i : Blk m t, oB θ i (.inr u) 2 w.castSucc * eb i (oA θ i (.inr u) 2) x

/-- Second factor of a `q`-side term. -/
def cqBv : CQ m t → Om m t → R
  | .inl (i, .inl τ) => fun y =>
      ∑ j : Blk m t, ![1, θ (.lam j)] τ * eb j (oB θ (.inl i) j 0) y
  | .inl (i, .inr w) => fun y =>
      (∑ j : Fin m, (oA θ (.inl i) (.inl j) 1 w * eb (.inl j) (oB θ (.inl i) (.inl j) 1) y +
        oA θ (.inl i) (.inl j) 2 w * eb (.inl j) (oB θ (.inl i) (.inl j) 2) y)) +
      ∑ u : Fin t, oA θ (.inl i) (.inr u) 2 w * eb (.inr u) (oB θ (.inl i) (.inr u) 2) y
  | .inr (u, .inl w) => fun y =>
      ∑ j : Blk m t, oA θ (.inr u) j 0 w.castSucc * eb j (oB θ (.inr u) j 0) y
  | .inr (u, .inr w) => fun y =>
      ∑ j : Blk m t, oA θ (.inr u) j 2 w.castSucc * eb j (oB θ (.inr u) j 2) y

set_option maxHeartbeats 8000000 in
/-- The residual identity. -/
theorem residual (k x y : Om m t) :
    (∑ q : Ord m t, eb (orow q) (qA θ q) x * eb (ocol q) (qB θ q) y * qC θ q k) =
      (∑ c : CP m t, cpA θ c x * eb (cpB c) (exB θ (cpB c) (cpE c)) y * exC θ (cpB c) (cpE c) k) +
      ∑ c : CQ m t, eb (cqB c) (exA θ (cqB c) (cqE c)) x * cqBv θ c y * exD θ (cqB c) (cqE c) k := by
  rcases x with ⟨i', a⟩ | ⟨u', a⟩ <;> rcases y with ⟨j', b⟩ | ⟨v', b⟩ <;>
  simp only [Fintype.sum_sum_type, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_three,
    cpA, cqBv, cpB, cpE, cqB, cqE, exA, exB, exC, exD, dl, eb, orow, ocol, olab, pxRow, pxCol,
    qA, qB, qC, Pv, Qv, Matrix.cons_val, ite_mul, mul_ite, zero_mul, mul_zero, one_mul, mul_one,
    Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_add_distrib,
    Finset.sum_mul, Finset.mul_sum, Finset.sum_const_zero, add_zero, zero_add] <;>
  simp only [oA, oB] <;> fin_cases a <;> fin_cases b <;> simp <;> ring

end Mix
end MaxrankLinearErrorFull
