module

public import MaxrankLinearErrorFull.TangentBlockLinearAlgebra
public import MaxrankLinearErrorFull.ThreeByThreeTangentWitness

/-!
# Cell parameters for the block specialization

Ordinary points have three labels in each cell. Two further points are placed
in each diagonal cell. Coordinates of the first two factors are local to their
respective three dimensional summands.
-/

@[expose] public section
noncomputable section
namespace BMAsymptotics
open TensorRankCore

/-- Three ordinary points in every cell and two extra diagonal points. -/
abbrev BlockPoint (m : ℕ) := ((Fin m × Fin m) × Fin 3) ⊕ (Fin m × Fin 2)

/-- Row containing a point. -/
def pointRow {m : ℕ} : BlockPoint m → Fin m
  | .inl q => q.1.1
  | .inr q => q.1

/-- Column containing a point. -/
def pointCol {m : ℕ} : BlockPoint m → Fin m
  | .inl q => q.1.2
  | .inr q => q.1

/-- Number of points in the arrangement. -/
theorem card_blockPoint (m : ℕ) :
    Fintype.card (BlockPoint m) = 3 * m * m + 2 * m := by
  simp only [BlockPoint, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]
  ring

/-- A fixed enumeration of all the points. -/
def blockPointEquiv (m : ℕ) : BlockPoint m ≃ Fin (3 * m * m + 2 * m) :=
  let e : BlockPoint m ≃ Fin ((m * m) * 3 + m * 2) :=
    (Equiv.sumCongr
      ((Equiv.prodCongr finProdFinEquiv (Equiv.refl (Fin 3))).trans finProdFinEquiv)
      finProdFinEquiv).trans finSumFinEquiv
  e.trans (finCongr (by ring))

/-- Local factor-coordinate labels at a point. -/
abbrev FactorCoord (m : ℕ) := Fin 3 ⊕ (Fin 3 ⊕ Fin (3 * m))

/-- The polynomial variable labels. -/
abbrev ParamIdx (m : ℕ) := BlockPoint m × FactorCoord m

/-- A scalar assignment to the local factor coordinates. -/
abbrev LocalParams (m : ℕ) (K : Type*) := ParamIdx m → K

/-- There are s+6 scalar parameters per point. -/
theorem card_paramIdx (m : ℕ) :
    Fintype.card (ParamIdx m) = (3 * m * m + 2 * m) * (3 * m + 6) := by
  simp only [ParamIdx, FactorCoord, Fintype.card_prod, Fintype.card_sum,
    Fintype.card_fin]
  ring

/-- First factor in its local three dimensional summand. -/
def localU {m : ℕ} {K : Type*} (p : LocalParams m K) (q : BlockPoint m)
    (a : Fin 3) : K := p (q, .inl a)

/-- Second factor in its local three dimensional summand. -/
def localV {m : ℕ} {K : Type*} (p : LocalParams m K) (q : BlockPoint m)
    (b : Fin 3) : K := p (q, .inr (.inl b))

/-- Third factor, which has no cell support restriction. -/
def localW {m : ℕ} {K : Type*} (p : LocalParams m K) (q : BlockPoint m)
    (k : Fin (3 * m)) : K := p (q, .inr (.inr k))

/-- Coordinates of a vector grouped into three dimensional summands. -/
def blockCoordEquiv (m : ℕ) : (Fin m × Fin 3) ≃ Fin (3 * m) :=
  finProdFinEquiv.trans (finCongr (Nat.mul_comm m 3))

/-- Extend a local vector by zero to the designated summand. -/
def extendBlock {m : ℕ} {K : Type*} [Zero K] (i : Fin m) (v : Fin 3 → K)
    (a : Fin (3 * m)) : K :=
  if ((blockCoordEquiv m).symm a).1 = i then v ((blockCoordEquiv m).symm a).2 else 0

@[simp] theorem extendBlock_apply {m : ℕ} {K : Type*} [Zero K]
    (i j : Fin m) (v : Fin 3 → K) (a : Fin 3) :
    extendBlock i v (blockCoordEquiv m (j, a)) = if j = i then v a else 0 := by
  simp [extendBlock]

/-- Embedding into the global factor space, extending the first two factors
by zero and enumerating points using `blockPointEquiv`. -/
def embedParams {m : ℕ} {K : Type*} [Zero K] (p : LocalParams m K) :
    FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m * m + 2 * m) :=
  (fun l => let q := (blockPointEquiv m).symm l
            extendBlock (pointRow q) (localU p q),
   fun l => let q := (blockPointEquiv m).symm l
            extendBlock (pointCol q) (localV p q),
   fun l => localW p ((blockPointEquiv m).symm l))

/-- Row labels for a local block, ordered C, A, B. -/
abbrev BlockRow (m : ℕ) := Fin (3 * m) × (Fin 3 × Fin 3)

/-- Differential column labels. Unsupported columns are zero. Keeping them
makes a common column type available for every cell. -/
abbrev BlockCol (m : ℕ) := ParamIdx m

/-- The polynomial-compatible coordinate formula for the block Jacobian. -/
def blockJac {m : ℕ} {K : Type*} [CommSemiring K] (i j : Fin m)
    (p : LocalParams m K) : Matrix (BlockRow m) (BlockCol m) K :=
  fun r c => match c.2 with
  | .inl a => if pointCol c.1 = j ∧ r.2.1 = a then
      localV p c.1 r.2.2 * localW p c.1 r.1 else 0
  | .inr (.inl b) => if pointRow c.1 = i ∧ r.2.2 = b then
      localU p c.1 r.2.1 * localW p c.1 r.1 else 0
  | .inr (.inr k) => if pointRow c.1 = i ∧ pointCol c.1 = j ∧ r.1 = k then
      localU p c.1 r.2.1 * localV p c.1 r.2.2 else 0

/-- Exactly 9s scalar equations in a block. -/
theorem card_blockRow (m : ℕ) : Fintype.card (BlockRow m) = 9 * (3 * m) := by
  simp only [BlockRow, Fintype.card_prod, Fintype.card_fin]
  ring

/-- Points supplying A-only variations: all ordinary points in the target
column outside the target row, followed by the first diagonal extra. -/
abbrev AListIdx {m : ℕ} (i : Fin m) := ({a : Fin m // a ≠ i} × Fin 3) ⊕ Unit

/-- The A-list point at a structural list index. -/
def aListPoint {m : ℕ} (i j : Fin m) : AListIdx i → BlockPoint m
  | .inl q => .inl ((q.1.1, j), q.2)
  | .inr _ => .inr (j, 0)

/-- The B-list point at a structural list index. -/
def bListPoint {m : ℕ} (i j : Fin m) : AListIdx j → BlockPoint m
  | .inl q => .inl ((i, q.1.1), q.2)
  | .inr _ => .inr (i, 1)

theorem aListPoint_injective {m : ℕ} (i j : Fin m) :
    Function.Injective (aListPoint i j) := by
  intro a b h
  cases a with
  | inl a => cases b with
    | inl b => simpa [aListPoint, Subtype.ext_iff, Prod.ext_iff] using h
    | inr b => simp [aListPoint] at h
  | inr a => cases b with
    | inl b => simp [aListPoint] at h
    | inr b => congr

theorem bListPoint_injective {m : ℕ} (i j : Fin m) :
    Function.Injective (bListPoint i j) := by
  intro a b h
  cases a with
  | inl a => cases b with
    | inl b => simpa [bListPoint, Subtype.ext_iff, Prod.ext_iff] using h
    | inr b => simp [bListPoint] at h
  | inr a => cases b with
    | inl b => simp [bListPoint] at h
    | inr b => congr

theorem auxiliary_lists_disjoint {m : ℕ} (i j : Fin m)
    (a : AListIdx i) (b : AListIdx j) : aListPoint i j a ≠ bListPoint i j b := by
  cases a with
  | inl a => cases b with
    | inl b => simp only [aListPoint, bListPoint, ne_eq, Sum.inl.injEq,
        Prod.mk.injEq]; exact fun h => a.1.2 h.1.1
    | inr b => simp [aListPoint, bListPoint]
  | inr a => cases b with
    | inl b => simp [aListPoint, bListPoint]
    | inr b => simp [aListPoint, bListPoint]

@[simp] theorem aListPoint_col {m : ℕ} (i j : Fin m) (a : AListIdx i) :
    pointCol (aListPoint i j a) = j := by cases a <;> rfl

@[simp] theorem bListPoint_row {m : ℕ} (i j : Fin m) (b : AListIdx j) :
    pointRow (bListPoint i j b) = i := by cases b <;> rfl

/-- Every A list has precisely s−2 points. -/
theorem card_auxiliary_list {m : ℕ} (i : Fin m) :
    Fintype.card (AListIdx i) = 3 * m - 2 := by
  classical
  have h : Fintype.card {a : Fin m // a ≠ i} = m - 1 := by
    simp [Fintype.card_subtype_compl]
  simp only [AListIdx, Fintype.card_sum, Fintype.card_prod, Fintype.card_unit, h,
    Fintype.card_fin]
  have := i.isLt
  omega

/-- Enumerate each auxiliary list by the local slice coordinates. -/
def auxiliaryEquiv {m : ℕ} (i : Fin m) : Fin (3 * m - 2) ≃ AListIdx i :=
  (finCongr (card_auxiliary_list i).symm).trans
    (Fintype.equivFin (AListIdx i)).symm

/-- The three full-tangent points and the two auxiliary lists. -/
abbrev LocalSlot (m : ℕ) := Fin 3 ⊕ (Fin (3 * m - 2) ⊕ Fin (3 * m - 2))

/-- Embed the local witness's point labels into the global arrangement. -/
def slotPoint {m : ℕ} (i j : Fin m) : LocalSlot m → BlockPoint m
  | .inl a => .inl ((i, j), a)
  | .inr (.inl t) => aListPoint i j (auxiliaryEquiv i t)
  | .inr (.inr b) => bListPoint i j (auxiliaryEquiv j b)

theorem main_ne_aList {m : ℕ} (i j : Fin m) (a : Fin 3) (t : AListIdx i) :
    (Sum.inl ((i, j), a) : BlockPoint m) ≠ aListPoint i j t := by
  cases t with
  | inl t => intro h; exact t.1.2 (congrArg (fun q => q.1.1) (Sum.inl.inj h)).symm
  | inr t => simp [aListPoint]

theorem main_ne_bList {m : ℕ} (i j : Fin m) (a : Fin 3) (t : AListIdx j) :
    (Sum.inl ((i, j), a) : BlockPoint m) ≠ bListPoint i j t := by
  cases t with
  | inl t => intro h; exact t.1.2 (congrArg (fun q => q.1.2) (Sum.inl.inj h)).symm
  | inr t => simp [bListPoint]

theorem slotPoint_injective {m : ℕ} (i j : Fin m) :
    Function.Injective (slotPoint i j) := by
  intro a b h
  rcases a with a | (a | a) <;> rcases b with b | (b | b)
  · simpa [slotPoint] using h
  · exact False.elim (main_ne_aList i j a _ h)
  · exact False.elim (main_ne_bList i j a _ h)
  · exact False.elim (main_ne_aList i j b _ h.symm)
  · exact congrArg (fun t => Sum.inr (Sum.inl t))
      ((auxiliaryEquiv i).injective (aListPoint_injective i j h))
  · exact False.elim (auxiliary_lists_disjoint i j _ _ h)
  · exact False.elim (main_ne_bList i j b _ h.symm)
  · exact False.elim (auxiliary_lists_disjoint i j _ _ h.symm)
  · exact congrArg (fun t => Sum.inr (Sum.inr t))
      ((auxiliaryEquiv j).injective (bListPoint_injective i j h))

/-- Coordinates of the explicit local specialization. All unassigned factors
are zero. The first two C coordinates are the full tangents' pencil. -/
def slotValue (m : ℕ) : LocalSlot m → FactorCoord m → ℚ
  | .inl a, .inl b => if b = a then 1 else 0
  | .inl a, .inr (.inl b) => if b = a then 1 else 0
  | .inl a, .inr (.inr k) => if k.val = 0 then 1 else
      if k.val = 1 then (a.val : ℚ) else 0
  | .inr (.inl _), .inl _ => 0
  | .inr (.inl t), .inr (.inl b) => ![1, (t.val + 1 : ℚ), 1] b
  | .inr (.inl t), .inr (.inr k) => if k.val = 2 + t.val then 1 else 0
  | .inr (.inr b), .inl a => ![1, 1, (b.val + 1 : ℚ)] a
  | .inr (.inr _), .inr (.inl _) => 0
  | .inr (.inr b), .inr (.inr k) => if 2 ≤ k.val then
      (k.val - 2 + 1 : ℚ) ^ b.val else 0

/-- The rational witness for a single block. -/
def localWitness {m : ℕ} (i j : Fin m) : LocalParams m ℚ :=
  fun q => Function.extend (slotPoint i j) (slotValue m) (fun _ _ => 0) q.1 q.2

@[simp] theorem localWitness_slot {m : ℕ} (i j : Fin m)
    (t : LocalSlot m) (c : FactorCoord m) :
    localWitness i j (slotPoint i j t, c) = slotValue m t c := by
  exact congrFun ((slotPoint_injective i j).extend_apply _ _ t) c

/-- Every selected full tangent is in the target cell. -/
@[simp] theorem slotPoint_main_row {m : ℕ} (i j : Fin m) (a : Fin 3) :
    pointRow (slotPoint i j (.inl a)) = i := rfl

@[simp] theorem slotPoint_main_col {m : ℕ} (i j : Fin m) (a : Fin 3) :
    pointCol (slotPoint i j (.inl a)) = j := rfl

@[simp] theorem slotPoint_A_col {m : ℕ} (i j : Fin m) (t : Fin (3 * m - 2)) :
    pointCol (slotPoint i j (.inr (.inl t))) = j := aListPoint_col _ _ _

@[simp] theorem slotPoint_B_row {m : ℕ} (i j : Fin m) (t : Fin (3 * m - 2)) :
    pointRow (slotPoint i j (.inr (.inr t))) = i := bListPoint_row _ _ _

/-- Finite coordinate functionals are given by scalar coordinate pairings. -/
theorem functional_eq_sum {R I : Type*} [Field R] [Fintype I] [DecidableEq I]
    (φ : (I → R) →ₗ[R] R) (v : I → R) :
    φ v = ∑ r, φ (Pi.single r 1) * v r := by
  have hv : v = ∑ r, v r • Pi.single r 1 := by
    ext r
    simp [Pi.single_apply, Finset.sum_apply, smul_eq_mul, mul_ite]
  conv_lhs => rw [hv, map_sum]
  simp only [map_smul, smul_eq_mul, mul_comm]

/-- The column annihilator criterion in finite matrix coordinates. -/
theorem matrix_surjective_of_annihilator {R I J : Type*} [Field R]
    [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    (M : Matrix I J R)
    (h : ∀ X : I → R, (∀ c, ∑ r, X r * M r c = 0) → X = 0) :
    Function.Surjective M.mulVec := by
  apply (surjective_iff_annihilator_eq_zero M.mulVecLin).mpr
  intro φ hφ
  have hc (c : J) : φ (fun r => M r c) = 0 := by
    change φ (M.col c) = 0
    simpa using hφ (Pi.single c 1)
  have hz := h (fun r => φ (Pi.single r 1)) (fun c => by
    rw [← functional_eq_sum]; exact hc c)
  apply LinearMap.ext
  intro v
  rw [functional_eq_sum]
  have he (r : I) : φ (Pi.single r 1) = 0 := congrFun hz r
  simp [he]

/-- A single column equation at the explicit witness, in local coordinates. -/
theorem witness_column_equation {m : ℕ} (i j : Fin m)
    (X : BlockRow m → ℚ)
    (hX : ∀ c, ∑ r, X r * blockJac i j (localWitness i j) r c = 0)
    (t : LocalSlot m) (c : FactorCoord m) :
    (∑ r, X r * blockJac i j (localWitness i j) r (slotPoint i j t, c)) = 0 :=
  hX _

/-- Sum a pencil supported on the first two coordinate slices. -/
theorem sum_initial {n : ℕ} (hn : 2 ≤ n) (f : Fin n → ℚ) (a : ℚ) :
    (∑ k : Fin n, if k.val = 0 then f k else if k.val = 1 then a * f k else 0) =
      f ⟨0, by omega⟩ + a * f ⟨1, by omega⟩ := by
  have h0 (k : Fin n) : k.val = 0 ↔ k = ⟨0, by omega⟩ := by simp [Fin.ext_iff]
  have h1 (k : Fin n) : k.val = 1 ↔ k = ⟨1, by omega⟩ := by simp [Fin.ext_iff]
  simp_rw [h0, h1]
  calc
    _ = (∑ k : Fin n, if k = ⟨0, by omega⟩ then f k else 0) +
        ∑ k : Fin n, if k = ⟨1, by omega⟩ then a * f k else 0 := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro k _
      split_ifs <;> simp_all
    _ = _ := by simp

set_option maxHeartbeats 800000 in
/-- The explicit witness makes each block surjective. -/
theorem blockJac_localWitness_surjective {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    Function.Surjective (blockJac i j (localWitness i j)).mulVec := by
  classical
  apply matrix_surjective_of_annihilator
  intro X hX
  have hs : 2 + (3 * m - 2) = 3 * m := by omega
  let Y : Tensor3 ℚ 3 3 (2 + (3 * m - 2)) :=
    fun k a b => X (Fin.cast hs k, a, b)
  have hzero : Fin.cast hs (0 : Fin (2 + (3 * m - 2))) = (⟨0, by omega⟩ : Fin (3 * m)) := by
    apply Fin.ext; simp
  have hone : Fin.cast hs (1 : Fin (2 + (3 * m - 2))) = (⟨1, by omega⟩ : Fin (3 * m)) := by
    apply Fin.ext; simp [Nat.mod_eq_of_lt (by omega : 1 < 2 + (3 * m - 2))]
  have hY : LocalThreeAnnihilator Y := by
    constructor
    · intro a b
      have h := hX (slotPoint i j (.inl a), .inl b)
      simp [blockJac, localV, localW, slotValue,
        Fintype.sum_prod_type, mul_ite, mul_comm] at h
      rw [sum_initial (by omega)] at h
      simpa only [Y, hzero, hone] using h
    · intro a b
      have h := hX (slotPoint i j (.inl a), .inr (.inl b))
      simp [blockJac, localU, localW, slotValue,
        Fintype.sum_prod_type, mul_ite, mul_comm] at h
      rw [sum_initial (by omega)] at h
      simpa only [Y, hzero, hone] using h
    · intro a k
      have h := hX (slotPoint i j (.inl a), .inr (.inr (Fin.cast hs k)))
      simpa [blockJac, localU, localV, localW, slotValue,
        Fintype.sum_prod_type, Y, mul_ite, ite_mul] using h
    · intro t a
      have h := hX (slotPoint i j (.inr (.inl t)), .inl a)
      have he (k : Fin (3 * m)) : k.val = 2 + t.val ↔
          k = Fin.cast hs (Fin.natAdd 2 t) := by simp [Fin.ext_iff]
      simpa [blockJac, localU, localV, localW, slotValue,
        Fintype.sum_prod_type, Fin.sum_univ_succ, Y, mul_ite, ite_mul,
        he, add_assoc, mul_comm] using h
    · intro b a
      have h := hX (slotPoint i j (.inr (.inr b)), .inr (.inl a))
      simp [blockJac, localU, localW, slotValue,
        Fintype.sum_prod_type, Fin.sum_univ_succ, mul_ite] at h
      rw [← (finCongr hs).sum_comp, Fin.sum_univ_add] at h
      simp [Fin.sum_univ_succ] at h
      convert h using 1
      apply Finset.sum_congr rfl
      intro t _
      dsimp [Y]
      ring
  have hz := local_three_tangent_annihilator (by omega : 2 ≤ 3 * m - 2) Y hY
  funext r
  exact congrFun (congrFun (congrFun hz (Fin.cast hs.symm r.1)) r.2.1) r.2.2

/-- Assemble blockwise differential coefficients into one global variation.
An A column uses the block given by its destination row and original column;
a B column uses its original row and destination column. -/
def assembleVariation {m : ℕ} {K : Type*}
    (v : Fin m → Fin m → BlockCol m → K) :
    FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m * m + 2 * m) :=
  (fun l a => let q := (blockPointEquiv m).symm l
              let t := (blockCoordEquiv m).symm a
              v t.1 (pointCol q) (q, .inl t.2),
   fun l b => let q := (blockPointEquiv m).symm l
              let t := (blockCoordEquiv m).symm b
              v (pointRow q) t.1 (q, .inr (.inl t.2)),
   fun l k => let q := (blockPointEquiv m).symm l
              v (pointRow q) (pointCol q) (q, .inr (.inr k)))

set_option maxHeartbeats 1000000 in
/-- The differential in any output cell is exactly its block matrix applied
to the coefficients assigned to that cell. -/
theorem addMapDerivLin_block {m : ℕ} {K : Type*} [CommSemiring K]
    (p : LocalParams m K) (v : Fin m → Fin m → BlockCol m → K)
    (i j : Fin m) (k : Fin (3 * m)) (a b : Fin 3) :
    addMapDerivLin (embedParams p) (assembleVariation v) k
        (blockCoordEquiv m (i, a)) (blockCoordEquiv m (j, b)) =
      (blockJac i j p).mulVec (v i j) (k, a, b) := by
  classical
  change (∑ l : Fin (3 * m * m + 2 * m),
    ((assembleVariation v).1 l (blockCoordEquiv m (i, a)) *
      (embedParams p).2.1 l (blockCoordEquiv m (j, b)) * (embedParams p).2.2 l k +
    (embedParams p).1 l (blockCoordEquiv m (i, a)) *
      (assembleVariation v).2.1 l (blockCoordEquiv m (j, b)) * (embedParams p).2.2 l k +
    (embedParams p).1 l (blockCoordEquiv m (i, a)) *
      (embedParams p).2.1 l (blockCoordEquiv m (j, b)) * (assembleVariation v).2.2 l k)) = _
  rw [← (blockPointEquiv m).sum_comp]
  simp only [embedParams, assembleVariation, Equiv.symm_apply_apply, extendBlock_apply]
  conv_rhs =>
    unfold Matrix.mulVec dotProduct
    rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro q _
  simp only [blockJac, Fintype.sum_sum_type]
  by_cases hr : pointRow q = i
  · by_cases hc : pointCol q = j
    · simp [hr, hc, mul_comm, mul_left_comm, mul_assoc, add_assoc]
    · simp [hr, hc, Ne.symm hc, mul_comm, mul_left_comm, mul_assoc]
  · by_cases hc : pointCol q = j
    · simp [hr, Ne.symm hr, hc, mul_comm, mul_left_comm, mul_assoc]
    · simp [hr, Ne.symm hr, hc, Ne.symm hc]

/-- Surjective local blocks give a surjective global differential. -/
theorem block_diagonal_differential {m : ℕ} {K : Type*} [CommSemiring K]
    (p : LocalParams m K)
    (h : ∀ i j, Function.Surjective (blockJac i j p).mulVec) :
    Function.Surjective (addMapDerivLin (embedParams p)) := by
  classical
  intro T
  have hv (i j : Fin m) := h i j (fun r : BlockRow m =>
    T r.1 (blockCoordEquiv m (i, r.2.1)) (blockCoordEquiv m (j, r.2.2)))
  choose v hv using hv
  refine ⟨assembleVariation v, ?_⟩
  funext k a b
  obtain ⟨⟨i, a⟩, rfl⟩ := (blockCoordEquiv m).surjective a
  obtain ⟨⟨j, b⟩, rfl⟩ := (blockCoordEquiv m).surjective b
  rw [addMapDerivLin_block]
  exact congrFun (hv i j) (k, a, b)

/-- A full row rank matrix has a nonsingular square selection of columns. -/
theorem exists_nonsingular_column_selection {R I J : Type*} [Field R]
    [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    (M : Matrix I J R) (hM : Function.Surjective M.mulVec) :
    ∃ c : I → J, Function.Injective c ∧ (M.submatrix id c).det ≠ 0 := by
  classical
  have hspan : Submodule.span R (Set.range M.col) = ⊤ := by
    rw [← Matrix.range_mulVecLin, LinearMap.range_eq_top]
    exact hM
  obtain ⟨κ, a, ha, hsp, hi⟩ := exists_linearIndependent' R M.col
  have : Finite κ := Finite.of_injective a ha
  let := Fintype.ofFinite κ
  let b := Module.Basis.mk hi (by rw [hsp, hspan])
  have hc : Fintype.card κ = Fintype.card I := by
    rw [← Module.finrank_eq_card_basis b, Module.finrank_pi]
  let e : I ≃ κ := Fintype.equivOfCardEq hc.symm
  refine ⟨a ∘ e, ha.comp e.injective, ?_⟩
  have hind : LinearIndependent R (M.submatrix id (a ∘ e)).col := hi.comp e e.injective
  have hu := Matrix.mulVec_injective_iff_isUnit.mp (Matrix.mulVec_injective_iff.mpr hind)
  exact isUnit_iff_ne_zero.mp ((M.submatrix id (a ∘ e)).isUnit_iff_isUnit_det.mp hu)

/-- The full-size minor certified by the local rational witness. -/
def minorColumns {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) : BlockRow m → BlockCol m :=
  Classical.choose (exists_nonsingular_column_selection (blockJac i j (localWitness i j))
    (blockJac_localWitness_surjective hm i j))

theorem minorColumns_injective {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    Function.Injective (minorColumns hm i j) :=
  (Classical.choose_spec (exists_nonsingular_column_selection _
    (blockJac_localWitness_surjective hm i j))).1

theorem localWitness_minor_ne_zero {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    ((blockJac i j (localWitness i j)).submatrix id (minorColumns hm i j)).det ≠ 0 :=
  (Classical.choose_spec (exists_nonsingular_column_selection _
    (blockJac_localWitness_surjective hm i j))).2

end BMAsymptotics
