module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Maxrank444.LowerBound.ExteriorAlgebra
import Maxrank444.Real.SingularPlaneTypeIRank8
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Closure.BorderNormalization
import Mathlib.Tactic

/-!
# Identically singular real tensors and the real lower bound

The exterior-algebra witness specializes directly to the reals. For the upper
bound, normalize a rank-three slice and a rank-two border map. On the plane
spanned by the first two slices and the distinguished slice, the quartic splits
into two polynomials. Either vanishing factor supplies a Type I presentation
of that plane. The sealed real Type I theorem permits an arbitrary fourth
slice, so no real triangularization or eigenvalue assumption is needed.
-/

noncomputable section
namespace Maxrank444.Real
open Matrix

public theorem real_444_exists_not_hasRankLe_seven : ∃ T : Tensor3 ℝ 4 4 4, ¬ HasRankLe T 7 :=
  ⟨exteriorTensor ℝ, exteriorTensor_not_hasRankLe_seven⟩

namespace IdenticallySingular
private abbrev AssemblyMatrix := Matrix (Fin 4) (Fin 4) ℝ
private abbrev AssemblyVector := Fin 4 → ℝ
private def assemblyCombination (T : Tensor3 ℝ 4 4 4) (c : AssemblyVector) := ∑ k, c k • T k
local macro "fc" x:ident : tactic => `(tactic| fin_cases $x:ident)
private lemma sum_fin4 {M : Type*} [AddCommMonoid M] (f : Fin 4 → M) : ∑ k, f k = (∑ k : Fin 3, f k.castSucc) + f 3 := by
  exact Fin.sum_univ_castSucc f
private lemma matrix4_ext {A B : AssemblyMatrix} (h : ∀ i j : Fin 3, A i.castSucc j.castSucc = B i.castSucc j.castSucc)
    (hc : ∀ i : Fin 3, A i.castSucc 3 = B i.castSucc 3)
    (hr : ∀ j : Fin 3, A 3 j.castSucc = B 3 j.castSucc) (hb : A 3 3 = B 3 3) : A = B := by
  ext i j
  refine Fin.lastCases ?_ (fun i ↦ ?_) i
  · exact Fin.lastCases hb hr j
  · exact Fin.lastCases (hc i) (h i) j
private theorem singularSliceCombination_map (T : Tensor3 ℝ 4 4 4) (c : AssemblyVector) (P Q : AssemblyMatrix) :
    assemblyCombination (fun k ↦ P * T k * Q) c = P * assemblyCombination T c * Q := by
  simp only [assemblyCombination, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
private def borderTransposeUnit {n : ℕ} (Q : (Matrix (Fin n) (Fin n) ℝ)ˣ) : (Matrix (Fin n) (Fin n) ℝ)ˣ where
  val := Q.val.transpose
  inv := Q.inv.transpose
  val_inv := by rw [← Matrix.transpose_mul, Q.inv_val, Matrix.transpose_one]
  inv_val := by rw [← Matrix.transpose_mul, Q.val_inv, Matrix.transpose_one]
private theorem borderCombination_single (T : Tensor3 ℝ 4 4 4) (k : Fin 4) : assemblyCombination T (Pi.single k 1) = T k := by
  simp only [assemblyCombination, Pi.single_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
/-- A slice-coordinate change with the same row convention as `AssemblyReducesTo`. -/
private def borderSliceChange (R : AssemblyMatrix) (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 := fun k ↦ assemblyCombination T (R k)
/-- Arbitrary contraction after a slice-coordinate change. -/
private theorem borderSliceChange_combination (R : AssemblyMatrix) (T : Tensor3 ℝ 4 4 4) (c : AssemblyVector) : assemblyCombination (borderSliceChange R T) c =
      assemblyCombination T (Matrix.vecMul c R) := by
  simp only [borderSliceChange, assemblyCombination, Finset.smul_sum, smul_smul, Matrix.vecMul, dotProduct, Finset.sum_smul]; rw [Finset.sum_comm]
/-- Cycling twice gives the transpose of the column contraction. -/
private def borderBasisChange (P Q R : AssemblyMatrix) (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 := fun k ↦ P * borderSliceChange R T k * Q
private theorem borderBasisChange_combination (P Q R : AssemblyMatrix) (T : Tensor3 ℝ 4 4 4) (c : AssemblyVector) : assemblyCombination (borderBasisChange P Q R T) c =
      P * assemblyCombination T (Matrix.vecMul c R) * Q := by
  change assemblyCombination (fun k ↦ P * borderSliceChange R T k * Q) c = _; rw [singularSliceCombination_map, borderSliceChange_combination]
/-- Identical singularity transports even through noninvertible coordinate changes. -/
private theorem borderBasisChange_singular (P Q R : AssemblyMatrix) (T : Tensor3 ℝ 4 4 4) (hdet : ∀ c, (assemblyCombination T c).det = 0) :
    ∀ c, (assemblyCombination (borderBasisChange P Q R T) c).det = 0 := by
  intro c; rw [borderBasisChange_combination, Matrix.det_mul, Matrix.det_mul, hdet]; ring
/-- The three supplied inverse matrices undo a simultaneous basis change. -/
private theorem borderBasisChange_inverse (P Q R : AssemblyMatrixˣ) (T : Tensor3 ℝ 4 4 4) : borderBasisChange P.inv Q.inv R.inv (borderBasisChange P.val Q.val R.val T) = T := by
  funext k; change P.inv * assemblyCombination (borderBasisChange P.val Q.val R.val T)
    (R.inv k) * Q.inv = T k
  rw [borderBasisChange_combination]
  have he : Matrix.vecMul (R.inv k) R.val = (1 : AssemblyMatrix) k := by
    change (R.inv * R.val) k = _; rw [R.inv_val]
  rw [he]; simp only [assemblyCombination, Matrix.one_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  calc
    P.inv * (P.val * T k * Q.val) * Q.inv = (P.inv * P.val) * T k * (Q.val * Q.inv) := by simp only [Matrix.mul_assoc]
    _ = T k := by rw [P.inv_val, Q.val_inv, Matrix.one_mul, Matrix.mul_one]
private theorem borderRankThree_diagonal : Matrix.diagonal (Fin.lastCases (0 : ℝ) (fun _ : Fin 3 ↦ 1)) = singularSliceRankThree := by
  ext i j
  fc i <;> fc j <;> rfl
/-- Put any specified rank-three slice last, using the checked Schur matrix normal form. -/
private theorem border_rankThree_frame (T : Tensor3 ℝ 4 4 4) (k : Fin 4) (hk : (T k).rank = 3) : ∃ P Q R : AssemblyMatrixˣ,
      borderBasisChange P.val Q.val R.val T 3 = singularSliceRankThree := by
  classical
  obtain ⟨L, W, hL, hW, hn⟩ := real_rankThree_normal_form (T k) hk
  obtain ⟨P, rfl⟩ := hL
  obtain ⟨Q, rfl⟩ := hW
  let e := Equiv.swap k (3 : Fin 4)
  let S : AssemblyMatrix := (1 : AssemblyMatrix).submatrix e id
  have hS : IsUnit S := (Matrix.isUnit_submatrix_equiv e (Equiv.refl _)).mpr isUnit_one
  obtain ⟨R, hR⟩ := hS
  have hs : borderSliceChange R.val T 3 = T k := by
    simp [borderSliceChange, assemblyCombination, hR, S, Matrix.one_apply, e]
  refine ⟨P, Q, R, ?_⟩
  change P.val * borderSliceChange R.val T 3 * Q.val = _; rw [hs, hn, borderRankThree_diagonal]
private lemma singularSliceRankThree_cc {K : Type*} [CommRing K] (i j : Fin 3) : (singularSliceRankThree : Matrix (Fin 4) (Fin 4) K) i.castSucc j.castSucc =
      (1 : Matrix (Fin 3) (Fin 3) K) i j := by
  fc i <;> fc j <;> simp [singularSliceRankThree]
private lemma singularSliceRankThree_c3 {K : Type*} [CommRing K] (i : Fin 3) : (singularSliceRankThree : Matrix (Fin 4) (Fin 4) K) i.castSucc 3 = 0 := by
  fc i <;> rfl
private lemma singularSliceRankThree_3c {K : Type*} [CommRing K] (j : Fin 3) : (singularSliceRankThree : Matrix (Fin 4) (Fin 4) K) 3 j.castSucc = 0 := by
  fc j <;> rfl
private lemma singularSliceRankThree_33 {K : Type*} [CommRing K] : (singularSliceRankThree : Matrix (Fin 4) (Fin 4) K) 3 3 = 0 := rfl
private theorem border_shift_singular (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0) (c : AssemblyVector) (t : ℝ) :
    (assemblyCombination T c + t • singularSliceRankThree).det = 0 := by
  have hs : assemblyCombination T (c + t • Pi.single 3 1) = assemblyCombination T c + t • T 3 := by
    simp [assemblyCombination, add_smul, Finset.sum_add_distrib, Pi.single_apply]
  rw [← hT, ← hs]; exact hdet _
/-- The bottom right entry vanishes in every slice combination, without a coefficient assumption. -/
private theorem border_corner_zero (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0) (c : AssemblyVector) :
    assemblyCombination T c 3 3 = 0 := by
  have h := border_det_third_difference (assemblyCombination T c)
  have h1 : (assemblyCombination T c + singularSliceRankThree).det = 0 := by
    simpa only [one_smul] using border_shift_singular T hT hdet c 1
  rw [border_shift_singular T hT hdet c 3, border_shift_singular T hT hdet c 2, h1, hdet c] at h
  linear_combination -h / 6
/-- The quadratic border pairing vanishes on the entire coefficient space. -/
private theorem border_pairing_zero (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0) (c : AssemblyVector) :
    let B := assemblyCombination T c
    B 3 0 * B 0 3 + B 3 1 * B 1 3 + B 3 2 * B 2 3 = 0 := by
  have h := border_det_second_difference (assemblyCombination T c)
    (border_corner_zero T hT hdet c)
  have h1 : (assemblyCombination T c + singularSliceRankThree).det = 0 := by
    simpa only [one_smul] using border_shift_singular T hT hdet c 1
  have hn : (assemblyCombination T c - singularSliceRankThree).det = 0 := by
    simpa only [neg_one_smul, sub_eq_add_neg] using border_shift_singular T hT hdet c (-1)
  rw [h1, hn, hdet c] at h
  dsimp
  linear_combination h / 2
/-- An arbitrary zero-corner block, with its column and row borders explicit. -/
private def borderRawBlock (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) : AssemblyMatrix :=
  !![M 0 0, M 0 1, M 0 2, u 0;
     M 1 0, M 1 1, M 1 2, u 1;
     M 2 0, M 2 1, M 2 2, u 2;
     v 0, v 1, v 2, 0]
/-- The skew border pattern after the column map has been reduced to rank normal form. -/
private def borderRawTensor (A : Tensor3 ℝ 3 3 3) (a b c d : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![borderRawBlock (A 0) ![1, 0, 0] ![0, a, b], borderRawBlock (A 1) ![0, 1, 0] ![-a, 0, c], borderRawBlock (A 2) 0 ![0, 0, d], singularSliceRankThree]
/-- The zero alternating coefficient would give a rank-at-most-one row-mode slice. -/
private theorem border_rawTensor_of_column_frame (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0)
    (hcol : ∀ k : Fin 3, ∀ i : Fin 3, T k.castSucc i.castSucc 3 = if i = k ∧ k ≠ 2 then 1 else 0) :
    ∃ (A : Tensor3 ℝ 3 3 3) (a b c d : ℝ), T = borderRawTensor A a b c d := by
  let A : Tensor3 ℝ 3 3 3 := fun k i j ↦ T k.castSucc i.castSucc j.castSucc
  have hu00 : T 0 0 3 = 1 := hcol 0 0
  have hu01 : T 0 1 3 = 0 := hcol 0 1
  have hu02 : T 0 2 3 = 0 := hcol 0 2
  have hu10 : T 1 0 3 = 0 := hcol 1 0
  have hu11 : T 1 1 3 = 1 := hcol 1 1
  have hu12 : T 1 2 3 = 0 := hcol 1 2
  have hu20 : T 2 0 3 = 0 := hcol 2 0
  have hu21 : T 2 1 3 = 0 := hcol 2 1
  have hu22 : T 2 2 3 = 0 := hcol 2 2
  have hc (k : Fin 4) : T k 3 3 = 0 := by
    simpa only [borderCombination_single] using
      border_corner_zero T hT hdet (Pi.single k 1)
  have h00 : T 0 3 0 = 0 := by
    simpa [assemblyCombination, Fin.sum_univ_succ, hu00, hu01, hu02] using
      border_pairing_zero T hT hdet ![1, 0, 0, 0]
  have h11 : T 1 3 1 = 0 := by
    simpa [assemblyCombination, Fin.sum_univ_succ, hu10, hu11, hu12] using
      border_pairing_zero T hT hdet ![0, 1, 0, 0]
  have h01 : T 1 3 0 = -T 0 3 1 := by
    have h := border_pairing_zero T hT hdet ![1, 1, 0, 0]
    simp [assemblyCombination, Fin.sum_univ_succ, hu00, hu01, hu02, hu10, hu11, hu12, h00, h11] at h
    linear_combination h
  have h20 : T 2 3 0 = 0 := by
    have h := border_pairing_zero T hT hdet ![1, 0, 1, 0]
    simpa [assemblyCombination, Fin.sum_univ_succ, hu00, hu01, hu02, hu20, hu21, hu22, h00] using h
  have h21 : T 2 3 1 = 0 := by
    have h := border_pairing_zero T hT hdet ![0, 1, 1, 0]
    simpa [assemblyCombination, Fin.sum_univ_succ, hu10, hu11, hu12, hu20, hu21, hu22, h11] using h
  refine ⟨A, T 0 3 1, T 0 3 2, T 1 3 2, T 2 3 2, ?_⟩
  funext k
  fc k
  · refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) (hc 0)
    · fc i <;> fc j <;> rfl
    · fc i <;> simp [borderRawTensor, borderRawBlock, hu00, hu01, hu02]
    · fc j <;> simp [borderRawTensor, borderRawBlock, h00]
  · refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) (hc 1)
    · fc i <;> fc j <;> rfl
    · fc i <;> simp [borderRawTensor, borderRawBlock, hu10, hu11, hu12]
    · fc j <;> simp [borderRawTensor, borderRawBlock, h11, h01]
  · refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) (hc 2)
    · fc i <;> fc j <;> rfl
    · fc i <;> simp [borderRawTensor, borderRawBlock, hu20, hu21, hu22]
    · fc j <;> simp [borderRawTensor, borderRawBlock, h20, h21]
  · exact hT
private def borderGaugeMatrix (s b c : ℝ) : AssemblyMatrix :=
  !![1, 0, c, 0; 0, 1, b, 0; 0, 0, 1, 0; 0, 0, 0, s]
private theorem borderGaugeMatrix_mul (s b c t e f : ℝ) : borderGaugeMatrix s b c * borderGaugeMatrix t e f = borderGaugeMatrix (s * t) (b + e) (c + f) := by
  simp [borderGaugeMatrix, add_comm]
private theorem borderGaugeMatrix_one : borderGaugeMatrix 1 0 0 = 1 := by
  simp [borderGaugeMatrix, ← Matrix.ext_iff, Fin.forall_fin_succ, Matrix.one_apply]
/-- The shear and last-row scaling have an explicit inverse. -/
private def borderGaugeUnit (s : ℝˣ) (b c : ℝ) : AssemblyMatrixˣ where
  val := borderGaugeMatrix s.val b c
  inv := borderGaugeMatrix s.inv (-b) (-c)
  val_inv := by rw [borderGaugeMatrix_mul, s.val_inv]; simp [borderGaugeMatrix_one]
  inv_val := by rw [borderGaugeMatrix_mul, s.inv_val]; simp [borderGaugeMatrix_one]
/-- The corresponding three-dimensional shear on the top block. -/
private def borderGaugeThree (b c : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![1, 0, c; 0, 1, b; 0, 0, 1]
private lemma borderRawBlock_cc (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) (i j : Fin 3) : borderRawBlock M u v i.castSucc j.castSucc = M i j := by
  fc i <;> fc j <;> rfl
private lemma borderRawBlock_c3 (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) (i : Fin 3) : borderRawBlock M u v i.castSucc 3 = u i := by
  fc i <;> rfl
private lemma borderRawBlock_3c (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) (j : Fin 3) : borderRawBlock M u v 3 j.castSucc = v j := by
  fc j <;> rfl
private lemma borderRawBlock_33 (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) : borderRawBlock M u v 3 3 = 0 := rfl
private lemma borderGaugeMatrix_cc (s b c : ℝ) (i j : Fin 3) : borderGaugeMatrix s b c i.castSucc j.castSucc = borderGaugeThree b c i j := by
  fc i <;> fc j <;> rfl
private lemma borderGaugeMatrix_c3 (s b c : ℝ) (i : Fin 3) : borderGaugeMatrix s b c i.castSucc 3 = 0 := by
  fc i <;> rfl
private lemma borderGaugeMatrix_3c (s b c : ℝ) (j : Fin 3) : borderGaugeMatrix s b c 3 j.castSucc = 0 := by
  fc j <;> rfl
private lemma borderGaugeMatrix_33 (s b c : ℝ) : borderGaugeMatrix s b c 3 3 = s := rfl
private lemma borderGaugeThree_mul (b c e f : ℝ) : borderGaugeThree b c * borderGaugeThree e f = borderGaugeThree (b + e) (c + f) := by
  ext i j
  fc i <;> fc j <;>
    simp [borderGaugeThree, Matrix.mul_apply, Fin.sum_univ_three, add_comm]
private lemma borderGaugeThree_one : borderGaugeThree 0 0 = 1 := by
  ext i j
  fc i <;> fc j <;> simp [borderGaugeThree]
private lemma singularSliceRankThree_eq_rawBlock : (singularSliceRankThree : AssemblyMatrix) = borderRawBlock 1 0 0 :=
  matrix4_ext (fun i j ↦ (singularSliceRankThree_cc i j).trans (borderRawBlock_cc 1 0 0 i j).symm)
    (fun i ↦ (singularSliceRankThree_c3 i).trans (borderRawBlock_c3 1 0 0 i).symm)
    (fun j ↦ (singularSliceRankThree_3c j).trans (borderRawBlock_3c 1 0 0 j).symm)
    rfl
private lemma blockDiag4_mul_rawBlock {P Q : AssemblyMatrix}
    {L R : Matrix (Fin 3) (Fin 3) ℝ} {s t : ℝ}
    (hPcc : ∀ i j : Fin 3, P i.castSucc j.castSucc = L i j)
    (hPc3 : ∀ i : Fin 3, P i.castSucc 3 = 0)
    (hP3c : ∀ j : Fin 3, P 3 j.castSucc = 0)
    (hP33 : P 3 3 = s)
    (hQcc : ∀ i j : Fin 3, Q i.castSucc j.castSucc = R i j)
    (hQc3 : ∀ i : Fin 3, Q i.castSucc 3 = 0)
    (hQ3c : ∀ j : Fin 3, Q 3 j.castSucc = 0)
    (hQ33 : Q 3 3 = t)
    (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) : P * borderRawBlock M u v * Q = borderRawBlock (L * M * R) (t • L.mulVec u) (s • Matrix.vecMul v R) := by
  have hPM_cc : ∀ i j : Fin 3, (P * borderRawBlock M u v) i.castSucc j.castSucc = (L * M) i j := by
    intro i j; rw [Matrix.mul_apply, sum_fin4]; simp only [Matrix.mul_apply, hPcc, hPc3, borderRawBlock_cc, zero_mul, add_zero]
  have hPM_c3 : ∀ i : Fin 3, (P * borderRawBlock M u v) i.castSucc 3 = L.mulVec u i := by
    intro i; rw [Matrix.mul_apply, sum_fin4]; simp only [Matrix.mulVec, dotProduct, hPcc, hPc3, borderRawBlock_c3, zero_mul, add_zero]
  have hPM_3c : ∀ j : Fin 3, (P * borderRawBlock M u v) 3 j.castSucc = s * v j := by
    intro j; rw [Matrix.mul_apply, sum_fin4]; simp only [hP3c, hP33, borderRawBlock_3c, zero_mul, Finset.sum_const_zero, zero_add]
  have hPM_33 : (P * borderRawBlock M u v) 3 3 = 0 := by
    rw [Matrix.mul_apply, sum_fin4]; simp only [hP3c, hP33, borderRawBlock_33, zero_mul, mul_zero, Finset.sum_const_zero, add_zero]
  refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) ?_
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [Matrix.mul_apply, hPM_cc, hQcc, hQ3c, borderRawBlock_cc, mul_zero, add_zero]
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [hPM_c3, hQc3, hQ33, borderRawBlock_c3, Pi.smul_apply, smul_eq_mul, mul_zero, Finset.sum_const_zero, zero_add]; exact mul_comm _ _
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [Matrix.vecMul, dotProduct, hPM_3c, hPM_33, hQcc, hQ3c, borderRawBlock_3c, Pi.smul_apply, smul_eq_mul, mul_zero, add_zero, Finset.mul_sum, mul_assoc]
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [hPM_33, hQc3, borderRawBlock_33, mul_zero, zero_mul, Finset.sum_const_zero, add_zero]
/-- A symbolic block calculation records every effect of the shear on both borders. -/
private theorem borderRawBlock_gauge (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) (s b c : ℝ) :
    borderGaugeMatrix s b c * borderRawBlock M u v * borderGaugeMatrix 1 (-b) (-c) = borderRawBlock (borderGaugeThree b c * M * borderGaugeThree (-b) (-c))
        ((borderGaugeThree b c).mulVec u)
        (s • Matrix.vecMul v (borderGaugeThree (-b) (-c))) := by
  simpa only [one_smul] using blockDiag4_mul_rawBlock
    (borderGaugeMatrix_cc s b c) (borderGaugeMatrix_c3 s b c)
    (borderGaugeMatrix_3c s b c) (borderGaugeMatrix_33 s b c)
    (borderGaugeMatrix_cc 1 (-b) (-c)) (borderGaugeMatrix_c3 1 (-b) (-c))
    (borderGaugeMatrix_3c 1 (-b) (-c)) (borderGaugeMatrix_33 1 (-b) (-c)) M u v
/-- The same gauge preserves the distinguished rank-three slice exactly. -/
private theorem borderRankThree_gauge (s b c : ℝ) : borderGaugeMatrix s b c * singularSliceRankThree * borderGaugeMatrix 1 (-b) (-c) = singularSliceRankThree := by
  rw [singularSliceRankThree_eq_rawBlock, borderRawBlock_gauge, Matrix.mul_one, borderGaugeThree_mul, add_neg_cancel, add_neg_cancel, borderGaugeThree_one,
    Matrix.mulVec_zero, Matrix.zero_vecMul, smul_zero]
/-- An identity change of slice coordinates acts as the identity. -/
private theorem borderSliceChange_one (T : Tensor3 ℝ 4 4 4) : borderSliceChange 1 T = T := by
  funext k; simp [borderSliceChange, assemblyCombination, Matrix.one_apply]
/-- Removing the two free border coefficients leaves only the scalar `d/a`. -/
private theorem borderRawTensor_gauge (A : Tensor3 ℝ 3 3 3) (a b c d : ℝ) (ha : a ≠ 0) : ∃ A' : Tensor3 ℝ 3 3 3, borderBasisChange (borderGaugeMatrix a⁻¹ (b / a) (-c / a))
        (borderGaugeMatrix 1 (-(b / a)) (-(-c / a))) 1 (borderRawTensor A a b c d) = singularSliceNormalized A' (d / a) := by
  let B := b / a
  let C := -c / a
  let S := borderGaugeThree B C
  let W := borderGaugeThree (-B) (-C)
  let A' : Tensor3 ℝ 3 3 3 := fun k ↦ S * A k * W
  have hu0 : S.mulVec ![1, 0, 0] = ![1, 0, 0] := by
    ext i
    fc i <;> simp [S, borderGaugeThree, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
  have hu1 : S.mulVec ![0, 1, 0] = ![0, 1, 0] := by
    ext i
    fc i <;> simp [S, borderGaugeThree, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
  have hv0 : a⁻¹ • Matrix.vecMul ![0, a, b] W = ![0, 1, 0] := by
    ext i
    fc i <;>
      simp [W, B, C, borderGaugeThree, ha]
    field_simp [ha]; ring
  have hv1 : a⁻¹ • Matrix.vecMul ![-a, 0, c] W = ![-1, 0, 0] := by
    ext i
    fc i <;>
      simp [W, B, C, borderGaugeThree, ha]
    field_simp [ha]; ring
  have hv2 : a⁻¹ • Matrix.vecMul ![0, 0, d] W = ![0, 0, d / a] := by
    ext i
    fc i <;>
      simp [W, borderGaugeThree, div_eq_mul_inv, mul_comm]
  refine ⟨A', ?_⟩
  funext k; change borderGaugeMatrix a⁻¹ B C * borderSliceChange 1 (borderRawTensor A a b c d) k *
    borderGaugeMatrix 1 (-B) (-C) = _
  rw [borderSliceChange_one]
  fc k
  · change borderGaugeMatrix a⁻¹ B C * borderRawBlock (A 0) ![1, 0, 0] ![0, a, b] *
      borderGaugeMatrix 1 (-B) (-C) = _
    rw [borderRawBlock_gauge, hu0, hv0]; simp [singularSliceNormalized, singularSliceBorder, borderRawBlock, A', S, W]
  · change borderGaugeMatrix a⁻¹ B C * borderRawBlock (A 1) ![0, 1, 0] ![-a, 0, c] *
      borderGaugeMatrix 1 (-B) (-C) = _
    rw [borderRawBlock_gauge, hu1, hv1]; simp [singularSliceNormalized, singularSliceBorder, borderRawBlock, A', S, W]
  · change borderGaugeMatrix a⁻¹ B C * borderRawBlock (A 2) 0 ![0, 0, d] *
      borderGaugeMatrix 1 (-B) (-C) = _
    rw [borderRawBlock_gauge, hv2, Matrix.mulVec_zero]; simp [singularSliceNormalized, singularSliceBorder, borderRawBlock, A', S, W]
  · exact borderRankThree_gauge a⁻¹ B C
/-- Diagonal changes with individually certified nonzero entries. -/
private def borderColumnCoefficients (T : Tensor3 ℝ 4 4 4) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i k ↦ T k.castSucc i.castSucc 3
/-- The coefficient matrix of the last-row border. -/
private def borderRowCoefficients (T : Tensor3 ℝ 4 4 4) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i k ↦ T k.castSucc 3 i.castSucc
/-- Polarization of a vanishing quadratic form gives a skew matrix. -/
private theorem border_skew_of_quadratic_zero (C : Matrix (Fin 3) (Fin 3) ℝ) (h : ∀ x : Fin 3 → ℝ, x ⬝ᵥ C.mulVec x = 0) : C.transpose = -C := by
  have hd (i : Fin 3) : C i i = 0 := by
    simpa [Matrix.mulVec] using h (Pi.single i 1)
  ext i j
  have hij := h (Pi.single i 1 + Pi.single j 1)
  simp only [Matrix.mulVec_add, add_dotProduct, dotProduct_add, single_dotProduct, one_mul, Matrix.mulVec_single_one, Matrix.col_apply] at hij
  change C j i = -C i j
  linear_combination hij - hd i - hd j
/-- Orthogonality makes the product of the two border maps skew. -/
private theorem border_coefficient_product_skew (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0) :
    ((borderRowCoefficients T).transpose * borderColumnCoefficients T).transpose = -((borderRowCoefficients T).transpose * borderColumnCoefficients T) := by
  apply border_skew_of_quadratic_zero
  intro x; rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  convert border_pairing_zero T hT hdet ![x 0, x 1, x 2, 0] using 1
  simp [borderColumnCoefficients, borderRowCoefficients, assemblyCombination, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]; ring
/-- A skew matrix of odd order has zero determinant, in characteristic zero. -/
private theorem border_skew_three_det (C : Matrix (Fin 3) (Fin 3) ℝ) (hC : C.transpose = -C) : C.det = 0 := by
  have h := congrArg Matrix.det hC
  rw [Matrix.det_transpose, Matrix.det_neg] at h; norm_num at h
  linear_combination h / 2
/-- At least one of the two border coefficient maps is singular. -/
private theorem border_coefficient_det_cases (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hdet : ∀ c, (assemblyCombination T c).det = 0) :
    (borderColumnCoefficients T).det = 0 ∨ (borderRowCoefficients T).det = 0 := by
  have h := border_skew_three_det _ (border_coefficient_product_skew T hT hdet)
  rw [Matrix.det_mul, Matrix.det_transpose] at h; exact (mul_eq_zero.mp h).symm
/-- Adding a zero row and column cannot increase the rank of the remaining corner. -/
private theorem border_rank_le_corner (C : AssemblyMatrix) (hr : ∀ i, C i 3 = 0) (hc : ∀ j, C 3 j = 0) : C.rank ≤ (C.submatrix Fin.castSucc Fin.castSucc).rank := by
  let E : Matrix (Fin 4) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, 0, 1; 0, 0, 0]
  have he : C = E * C.submatrix Fin.castSucc Fin.castSucc * E.transpose := by
    ext i j
    fc i <;> fc j <;>
      simp [E, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_succ, hr, hc]
  calc
    C.rank = (E * C.submatrix Fin.castSucc Fin.castSucc * E.transpose).rank := congrArg Matrix.rank he
    _ ≤ (E * C.submatrix Fin.castSucc Fin.castSucc).rank := Matrix.rank_mul_le_left _ _
    _ ≤ (C.submatrix Fin.castSucc Fin.castSucc).rank := Matrix.rank_mul_le_right _ _
private def borderSupportMatrix (G : Matrix (Fin 3) (Fin 3) ℝ) : AssemblyMatrix :=
  !![G 0 0, G 0 1, G 0 2, 0; G 1 0, G 1 1, G 1 2, 0;
     G 2 0, G 2 1, G 2 2, 0; 0, 0, 0, 1]
private lemma borderSupportMatrix_cc (G : Matrix (Fin 3) (Fin 3) ℝ) (i j : Fin 3) : borderSupportMatrix G i.castSucc j.castSucc = G i j := by
  fc i <;> fc j <;> rfl
private lemma borderSupportMatrix_c3 (G : Matrix (Fin 3) (Fin 3) ℝ) (i : Fin 3) : borderSupportMatrix G i.castSucc 3 = 0 := by
  fc i <;> rfl
private lemma borderSupportMatrix_3c (G : Matrix (Fin 3) (Fin 3) ℝ) (j : Fin 3) : borderSupportMatrix G 3 j.castSucc = 0 := by
  fc j <;> rfl
private lemma borderSupportMatrix_33 (G : Matrix (Fin 3) (Fin 3) ℝ) : borderSupportMatrix G 3 3 = 1 := rfl
private theorem borderSupportMatrix_mul (G H : Matrix (Fin 3) (Fin 3) ℝ) : borderSupportMatrix G * borderSupportMatrix H = borderSupportMatrix (G * H) := by
  refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) ?_
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [Matrix.mul_apply, borderSupportMatrix_cc, borderSupportMatrix_c3, zero_mul, add_zero]
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [borderSupportMatrix_c3, mul_zero, zero_mul, Finset.sum_const_zero, add_zero]
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [borderSupportMatrix_3c, zero_mul, mul_zero, Finset.sum_const_zero, zero_add]
  · rw [Matrix.mul_apply, sum_fin4]
    simp only [borderSupportMatrix_3c, borderSupportMatrix_33, zero_mul, Finset.sum_const_zero, zero_add, mul_one]
private theorem borderSupportMatrix_one : borderSupportMatrix 1 = 1 := by
  refine matrix4_ext (fun i j ↦ ?_) (fun i ↦ ?_) (fun j ↦ ?_) ?_
  · simp [borderSupportMatrix_cc, Matrix.one_apply]
  · have h : i.castSucc ≠ (3 : Fin 4) := by fc i <;> decide
    simp [borderSupportMatrix_c3, h]
  · have h : (3 : Fin 4) ≠ j.castSucc := by fc j <;> decide
    simp [borderSupportMatrix_3c, h]
  · simp [borderSupportMatrix_33]
private def borderSupportUnit (G : (Matrix (Fin 3) (Fin 3) ℝ)ˣ) : AssemblyMatrixˣ where
  val := borderSupportMatrix G.val
  inv := borderSupportMatrix G.inv
  val_inv := by rw [borderSupportMatrix_mul, G.val_inv, borderSupportMatrix_one]
  inv_val := by rw [borderSupportMatrix_mul, G.inv_val, borderSupportMatrix_one]
/-- Inverse changes on the support preserve the normalized rank-three slice. -/
private theorem borderSupport_rankThree (G : (Matrix (Fin 3) (Fin 3) ℝ)ˣ) : borderSupportMatrix G.val * singularSliceRankThree * borderSupportMatrix G.inv =
      singularSliceRankThree := by
  rw [singularSliceRankThree_eq_rawBlock, blockDiag4_mul_rawBlock
    (borderSupportMatrix_cc G.val) (borderSupportMatrix_c3 G.val)
    (borderSupportMatrix_3c G.val) (borderSupportMatrix_33 G.val)
    (borderSupportMatrix_cc G.inv) (borderSupportMatrix_c3 G.inv)
    (borderSupportMatrix_3c G.inv) (borderSupportMatrix_33 G.inv), Matrix.mul_one, G.val_inv, Matrix.mulVec_zero, Matrix.zero_vecMul, one_smul]
/-- The border coefficient matrix transforms by ordinary left and right multiplication. -/
private theorem borderSupport_columnCoefficients (P Q R : Matrix (Fin 3) (Fin 3) ℝ) (T : Tensor3 ℝ 4 4 4) : borderColumnCoefficients (borderBasisChange (borderSupportMatrix P)
      (borderSupportMatrix Q) (borderSupportMatrix R) T) = P * borderColumnCoefficients T * R.transpose := by
  ext i k
  have h1 : (borderBasisChange (borderSupportMatrix P) (borderSupportMatrix Q)
      (borderSupportMatrix R) T) k.castSucc i.castSucc 3 = ∑ a : Fin 3, P i a * (borderSliceChange (borderSupportMatrix R) T k.castSucc) a.castSucc 3 := by
    change ((borderSupportMatrix P * borderSliceChange (borderSupportMatrix R) T k.castSucc) *
      borderSupportMatrix Q) i.castSucc 3 = _
    rw [Matrix.mul_apply, sum_fin4]; simp only [borderSupportMatrix_c3, borderSupportMatrix_33, mul_zero, Finset.sum_const_zero, zero_add, mul_one]
    rw [Matrix.mul_apply, sum_fin4]; simp only [borderSupportMatrix_cc, borderSupportMatrix_c3, zero_mul, add_zero]
  have h2 : ∀ a : Fin 3, (borderSliceChange (borderSupportMatrix R) T k.castSucc) a.castSucc 3 = ∑ b : Fin 3, R k b * T b.castSucc a.castSucc 3 := by
    intro a; simp only [borderSliceChange, assemblyCombination, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]; rw [sum_fin4]
    simp only [borderSupportMatrix_cc, borderSupportMatrix_c3, zero_mul, add_zero]
  simp only [borderColumnCoefficients, Matrix.of_apply, h1, h2, Matrix.mul_apply, Matrix.transpose_apply, Finset.mul_sum, Finset.sum_mul]; rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro b _
  apply Finset.sum_congr rfl; intro a _
  ring
/-- The finite rank normal form, with its two nonzero entries in prescribed coordinates.
This is the same reindexing argument as `real_rankThree_normal_form`. -/
private theorem border_rankTwo_normal_form (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.rank = 2) : ∃ L W : Matrix (Fin 3) (Fin 3) ℝ, IsUnit L ∧ IsUnit W ∧
      L * M * W = !![1, 0, 0; 0, 1, 0; 0, 0, 0] := by
  classical
  have hn : ∃ (L W : Matrix (Fin 3) (Fin 3) ℝ) (e : Fin 3 ≃ Fin 2 ⊕ Fin 1), IsUnit L ∧ IsUnit W ∧ L * M * W = (Matrix.fromBlocks 1 0 0 0).submatrix e e := by
    have hn := Matrix.exists_rank_normal_form M
    rw [hM] at hn
    obtain ⟨L, W, e, hL, hW, hn⟩ := hn
    exact ⟨L, W, e, hL, hW, hn⟩
  obtain ⟨L, W, e, hL, hW, hn⟩ := hn
  let f : Fin 2 ⊕ Fin 1 ≃ Fin 3 := finSumFinEquiv
  let s := e.trans f
  let E : Matrix (Fin 3) (Fin 3) ℝ := (1 : Matrix (Fin 3) (Fin 3) ℝ).submatrix s.symm id
  let F : Matrix (Fin 3) (Fin 3) ℝ := (1 : Matrix (Fin 3) (Fin 3) ℝ).submatrix id s.symm
  have hE : IsUnit E := (Matrix.isUnit_submatrix_equiv s.symm (Equiv.refl _)).mpr isUnit_one
  have hF : IsUnit F := (Matrix.isUnit_submatrix_equiv (Equiv.refl _) s.symm).mpr isUnit_one
  refine ⟨E * L, W * F, hE.mul hL, hW.mul hF, ?_⟩
  have he : e ∘ s.symm = f.symm := by funext i; simp [s]
  calc
    (E * L) * M * (W * F) = E * (L * M * W) * F := by simp only [Matrix.mul_assoc]
    _ = ((Matrix.fromBlocks 1 0 0 0).submatrix e e).submatrix s.symm s.symm := by
      rw [hn]; change (1 : Matrix (Fin 3) (Fin 3) ℝ).submatrix s.symm (Equiv.refl _) *
        (Matrix.fromBlocks 1 0 0 0).submatrix e e *
        (1 : Matrix (Fin 3) (Fin 3) ℝ).submatrix (Equiv.refl _) s.symm = _
      rw [Matrix.one_submatrix_mul s.symm (Equiv.refl _), Matrix.mul_submatrix_one (Equiv.refl _) s.symm]; rfl
    _ = (Matrix.fromBlocks 1 0 0 0).submatrix f.symm f.symm := by
      rw [Matrix.submatrix_submatrix, he]
    _ = _ := by ext i j; fc i <;> fc j <;> rfl
/-- A rank-two column border has an explicit frame preserving the distinguished slice. -/
private theorem border_rankTwo_column_frame (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hr : (borderColumnCoefficients T).rank = 2) : ∃ P Q R : AssemblyMatrixˣ,
      borderBasisChange P.val Q.val R.val T 3 = singularSliceRankThree ∧ ∀ k i : Fin 3, borderBasisChange P.val Q.val R.val T k.castSucc i.castSucc 3 =
        if i = k ∧ k ≠ 2 then 1 else 0 := by
  obtain ⟨L, W, hL, hW, hn⟩ := border_rankTwo_normal_form (borderColumnCoefficients T) hr
  obtain ⟨G, rfl⟩ := hL
  obtain ⟨H, rfl⟩ := hW
  let P := borderSupportUnit G
  let Q := borderSupportUnit G⁻¹
  let R := borderSupportUnit (borderTransposeUnit H)
  refine ⟨P, Q, R, ?_, ?_⟩
  · have hs : borderSliceChange R.val T 3 = T 3 := by
      simp [R, borderSupportUnit, borderSliceChange, assemblyCombination, borderSupportMatrix, Fin.sum_univ_succ]
    change P.val * borderSliceChange R.val T 3 * Q.val = _; rw [hs, hT]; exact borderSupport_rankThree G
  · have hm := borderSupport_columnCoefficients G.val G.inv H.val.transpose T
    rw [Matrix.transpose_transpose, hn] at hm; intro k i
    have he := congrArg (fun M : Matrix (Fin 3) (Fin 3) ℝ ↦ M i k) hm
    fc k <;> fc i <;>
      simpa [P, Q, R, borderSupportUnit, borderTransposeUnit, borderColumnCoefficients] using he
private theorem basis_rank (P Q R : AssemblyMatrixˣ) (T : Tensor3 ℝ 4 4 4) (h : HasRankLe (borderBasisChange P.val Q.val R.val T) 8) : HasRankLe T 8 := by
  rw [← borderBasisChange_inverse P Q R T]; exact hasRankLe_mul_right Q.inv (hasRankLe_mul_left P.inv (hasRankLe_slice_map R.inv h))
/-- Transport an explicit Type I presentation of a three-slice subspace. -/
private theorem typeI_change_rank (W : Fin 3 → AssemblyMatrix) (G : AssemblyMatrix) (Q : AssemblyMatrixˣ) (Ψ β : Matrix (Fin 4) (Fin 3) ℝ)
    (he : ∀ k, W k * Q.val = typeISlice Ψ β (Pi.single k 1)) : HasRankLe (![W 0, W 1, W 2, G] : Tensor3 ℝ 4 4 4) 8 := by
  have hb := singularPlane_typeI_raw_hasRankLe_eight Ψ β (G * Q.val)
  have hm := hasRankLe_mul_right Q.inv hb
  convert hm using 1
  funext k
  fc k
  · change W 0 = typeISlice Ψ β (Pi.single 0 1) * Q.inv
    rw [← he 0]; rw [Matrix.mul_assoc, Q.val_inv, Matrix.mul_one]
  · change W 1 = typeISlice Ψ β (Pi.single 1 1) * Q.inv
    rw [← he 1]; rw [Matrix.mul_assoc, Q.val_inv, Matrix.mul_one]
  · change W 2 = typeISlice Ψ β (Pi.single 2 1) * Q.inv
    rw [← he 2]; rw [Matrix.mul_assoc, Q.val_inv, Matrix.mul_one]
  · change G = (G * Q.val) * Q.inv
    rw [Matrix.mul_assoc, Q.val_inv, Matrix.mul_one]
private theorem singularSliceNormalized_combination (A : Tensor3 ℝ 3 3 3) (d x y z t : ℝ) : assemblyCombination (singularSliceNormalized A d) ![x, y, z, t] =
      singularSliceBorder (singularSliceLinear A x y z + t • 1) x y (d * z) := by
  ext i j; rw [assemblyCombination, Matrix.sum_apply, Fin.sum_univ_four]
  fc i <;> fc j <;>
    dsimp [singularSliceNormalized, singularSliceLinear, singularSliceRankThree,
      singularSliceBorder, Matrix.one_apply, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one] <;>
    simp only [mul_zero, mul_one, add_zero, zero_add, neg_zero, mul_neg, mul_comm z d] <;> rfl
private theorem plane_identities (A : Tensor3 ℝ 3 3 3) (d : ℝ) (hs : ∀ c, (assemblyCombination (singularSliceNormalized A d) c).det = 0) :
    (∀ x y, singularSliceCubic (singularSliceLinear A x y 0) x y 0 = 0) ∧ ((∀ x y, singularSliceColumnFactor A x y 0 = 0) ∨
     (∀ x y, singularSliceRowFactor A x y 0 = 0)) := by
  have hq (x y t : ℝ) : singularSliceQuartic (singularSliceLinear A x y 0 + t • 1) x y 0 = 0 := by
    have h := hs ![x, y, 0, t]
    rw [singularSliceNormalized_combination, singularSliceBorder_det] at h
    simpa using h
  have hc (x y : ℝ) : singularSliceCubic (singularSliceLinear A x y 0) x y 0 = 0 := by
    have h0 := hq x y 0
    have h1 := hq x y 1
    rw [singularSliceQuartic_shift] at h1; simp only [zero_smul, add_zero] at h0
    linarith
  refine ⟨hc, ?_⟩
  let m (i j : Fin 3) : MvPolynomial (Fin 2) ℝ := MvPolynomial.X 0 * MvPolynomial.C (A 0 i j) + MvPolynomial.X 1 * MvPolynomial.C (A 1 i j)
  let f := -MvPolynomial.X 1 * m 0 2 + MvPolynomial.X 0 * m 1 2
  let g := MvPolynomial.X 0 * m 2 0 + MvPolynomial.X 1 * m 2 1
  have hf (v : Fin 2 → ℝ) : MvPolynomial.eval v f = singularSliceColumnFactor A (v 0) (v 1) 0 := by
    simp [f, m, singularSliceColumnFactor, singularSliceLinear]
  have hg (v : Fin 2 → ℝ) : MvPolynomial.eval v g = singularSliceRowFactor A (v 0) (v 1) 0 := by
    simp [g, m, singularSliceRowFactor, singularSliceLinear]
  have hp : f * g = 0 := by
    apply MvPolynomial.funext
    intro v; rw [map_mul, hf, hg, map_zero]
    have he := singularSliceQuartic_zero_factor (singularSliceLinear A (v 0) (v 1) 0) (v 0) (v 1)
    have hz := hq (v 0) (v 1) 0
    simp only [zero_smul, add_zero] at hz; rw [hc, hz, mul_zero, sub_zero] at he; exact he.symm
  rcases mul_eq_zero.mp hp with h | h
  · left; intro x y
    simpa only [hf, map_zero, Matrix.cons_val_zero, Matrix.cons_val_one] using
      congrArg (MvPolynomial.eval ![x, y]) h
  · right; intro x y
    simpa only [hg, map_zero, Matrix.cons_val_zero, Matrix.cons_val_one] using
      congrArg (MvPolynomial.eval ![x, y]) h
private def leftFrame (a c : ℝ) : AssemblyMatrixˣ :=
  { val := !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, 1; a, c, 1, 0]
    inv := !![0, -1, 0, 0; 1, 0, 0, 0; -c, a, 0, 1; 0, 0, 1, 0]
    val_inv := by ext i j; fc i <;> fc j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
    inv_val := by ext i j; fc i <;> fc j <;> simp [Matrix.mul_apply, Fin.sum_univ_four] }
private def rightFrame (a c : ℝ) : AssemblyMatrixˣ :=
  { val := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; -a, -c, -1, 0]
    inv := !![1, 0, 0, 0; 0, 1, 0, 0; -a, -c, 0, -1; 0, 0, 1, 0]
    val_inv := by ext i j; fc i <;> fc j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
    inv_val := by ext i j; fc i <;> fc j <;> simp [Matrix.mul_apply, Fin.sum_univ_four] }
private lemma leftFrame_val (a c : ℝ) : (leftFrame a c).val = !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, 1; a, c, 1, 0] := rfl
private lemma rightFrame_val (a c : ℝ) : (rightFrame a c).val = !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; -a, -c, -1, 0] := rfl
private theorem typeI_basis (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (k : Fin 3) (i j : Fin 4) : typeISlice Ψ β (Pi.single k 1) i j =
      ![![0, Ψ i 2, -Ψ i 1, β i 0], ![-Ψ i 2, 0, Ψ i 0, β i 1], ![Ψ i 1, -Ψ i 0, 0, β i 2]] k j := by
  change (if hj : j.val < 3 then ∑ l : Fin 3, Ψ i l * crossMat (Pi.single k 1) l ⟨j.val, hj⟩
    else ∑ l : Fin 3, β i l * (Pi.single k 1 : Fin 3 → ℝ) l) = _
  fc k <;> fc j <;> simp [crossMat, Fin.sum_univ_three]
private theorem mul_leftFrame (M : AssemblyMatrix) (a c : ℝ) (i j : Fin 4) : (M * (leftFrame a c).val) i j =
      ![-M i 1 + a * M i 3, M i 0 + c * M i 3, M i 3, M i 2] j := by
  rw [Matrix.mul_apply, leftFrame_val, Fin.sum_univ_four]
  fc j <;> simp <;> ring
private theorem mul_rightFrame (M : AssemblyMatrix) (a c : ℝ) (i j : Fin 4) : (M * (rightFrame a c).val) i j =
      ![M i 0 - a * M i 3, M i 1 - c * M i 3, -M i 3, M i 2] j := by
  rw [Matrix.mul_apply, rightFrame_val, Fin.sum_univ_four]
  fc j <;> simp <;> ring
private theorem left_branch_rank (A : Tensor3 ℝ 3 3 3) (d : ℝ) (hz0 : A 0 1 0 = 0) (hz1 : A 1 0 1 = 0) (hdiag : A 0 0 0 = A 0 1 1 + A 1 1 0)
    (hupper : A 0 0 1 = A 1 1 1 - A 1 0 0)
    (hf : ∀ x y, singularSliceColumnFactor A x y 0 = 0) : HasRankLe (![singularSliceNormalized A d 0, singularSliceNormalized A d 1,
      singularSliceNormalized A d 3, singularSliceNormalized A d 2] : Tensor3 ℝ 4 4 4) 8 := by
  let S := singularSliceNormalized A d
  let W : Fin 3 → AssemblyMatrix := ![S 0, S 1, S 3]
  have hf10 := hf 1 0
  have hf01 := hf 0 1
  have hf11 := hf 1 1
  norm_num [singularSliceColumnFactor, singularSliceLinear] at hf10 hf01 hf11
  have hz2 : A 0 1 2 = 0 := hf10
  have hz3 : A 1 0 2 = 0 := by linarith
  have hcol : A 1 1 2 = A 0 0 2 := by linarith
  let Q := leftFrame (A 0 1 1) (A 1 0 0)
  let Ψ : Matrix (Fin 4) (Fin 3) ℝ := !![-1, 0, A 0 0 0; 0, -1, A 1 1 1; 0, 0, A 0 0 2; 0, 0, 1]
  let β : Matrix (Fin 4) (Fin 3) ℝ := !![A 0 2 0, A 1 2 0, 0; A 0 2 1, A 1 2 1, 0; A 0 2 2, A 1 2 2, 1; 0, 0, 0]
  have he (k : Fin 3) : (W k).transpose * Q.val = typeISlice Ψ β (Pi.single k 1) := by
    ext i j; change ((W k).transpose * (leftFrame (A 0 1 1) (A 1 0 0)).val) i j = _; rw [mul_leftFrame, typeI_basis]
    fc k <;> fc i <;> fc j <;>
      simp [W, S, Ψ, β, singularSliceNormalized, singularSliceBorder, singularSliceRankThree, hz0, hz1, hdiag, hupper, hz2, hz3, hcol]
  have hh := hasRankLe_transpose
    (typeI_change_rank (fun k => (W k).transpose) (S 2).transpose Q Ψ β he)
  convert hh using 1
  funext k; fc k <;> rfl
private theorem right_branch_rank (A : Tensor3 ℝ 3 3 3) (d : ℝ) (hz0 : A 0 1 0 = 0) (hz1 : A 1 0 1 = 0) (hdiag : A 0 0 0 = A 0 1 1 + A 1 1 0)
    (hupper : A 0 0 1 = A 1 1 1 - A 1 0 0)
    (hf : ∀ x y, singularSliceRowFactor A x y 0 = 0) : HasRankLe (![singularSliceNormalized A d 0, singularSliceNormalized A d 1,
      singularSliceNormalized A d 3, singularSliceNormalized A d 2] : Tensor3 ℝ 4 4 4) 8 := by
  let S := singularSliceNormalized A d
  let W : Fin 3 → AssemblyMatrix := ![S 0, S 1, S 3]
  have hf10 := hf 1 0
  have hf01 := hf 0 1
  have hf11 := hf 1 1
  norm_num [singularSliceRowFactor, singularSliceLinear] at hf10 hf01 hf11
  have hz2 : A 0 2 0 = 0 := hf10
  have hz3 : A 1 2 1 = 0 := hf01
  have hcol : A 1 2 0 = -A 0 2 1 := by linarith
  let Q := rightFrame (A 0 1 1 + A 1 1 0) (A 1 1 1)
  let Ψ : Matrix (Fin 4) (Fin 3) ℝ := !![0, 1, -A 1 0 0; -1, 0, A 0 1 1; 0, 0, A 0 2 1; 0, 0, 1]
  let β : Matrix (Fin 4) (Fin 3) ℝ := !![A 0 0 2, A 1 0 2, 0; A 0 1 2, A 1 1 2, 0; A 0 2 2, A 1 2 2, 1; 0, 0, 0]
  apply typeI_change_rank W (S 2) Q Ψ β
  intro k; ext i j; change (W k * (rightFrame (A 0 1 1 + A 1 1 0) (A 1 1 1)).val) i j = _; rw [mul_rightFrame, typeI_basis]
  fc k <;> fc i <;> fc j <;>
    simp [W, S, Ψ, β, singularSliceNormalized, singularSliceBorder, singularSliceRankThree, hz0, hz1, hdiag, hupper, hz2, hz3, hcol]
private theorem cubic_relations (A : Tensor3 ℝ 3 3 3) (hc : ∀ x y, singularSliceCubic (singularSliceLinear A x y 0) x y 0 = 0) :
    A 0 1 0 = 0 ∧ A 1 0 1 = 0 ∧ A 0 0 0 = A 0 1 1 + A 1 1 0 ∧ A 0 0 1 = A 1 1 1 - A 1 0 0 := by
  have h10 := hc 1 0
  have h01 := hc 0 1
  have h11 := hc 1 1
  have h1n := hc 1 (-1)
  norm_num [singularSliceCubic, singularSliceLinear] at h10 h01 h11 h1n; exact ⟨h10, h01, by linarith, by linarith⟩
private theorem reorder_rank (T : Tensor3 ℝ 4 4 4) (hh : HasRankLe (![T 0, T 1, T 3, T 2] : Tensor3 ℝ 4 4 4) 8) : HasRankLe T 8 := by
  let R : AssemblyMatrix := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0]
  convert hasRankLe_slice_map R hh using 1
  funext k
  fc k <;> simp [R, Fin.sum_univ_four]
/-- Only a two-dimensional section of the quartic identity is needed. -/
private theorem normalized_rank (A : Tensor3 ℝ 3 3 3) (d : ℝ) (hs : ∀ c, (assemblyCombination (singularSliceNormalized A d) c).det = 0) :
    HasRankLe (singularSliceNormalized A d) 8 := by
  obtain ⟨hc, hf⟩ := plane_identities A d hs
  obtain ⟨hz0, hz1, hdiag, hupper⟩ := cubic_relations A hc
  apply reorder_rank
  rcases hf with hf | hf
  · exact left_branch_rank A d hz0 hz1 hdiag hupper hf
  · exact right_branch_rank A d hz0 hz1 hdiag hupper hf
private theorem raw_rank (A : Tensor3 ℝ 3 3 3) (a b c d : ℝ) (hs : ∀ x, (assemblyCombination (borderRawTensor A a b c d) x).det = 0) :
    HasRankLe (borderRawTensor A a b c d) 8 := by
  by_cases ha : a = 0
  · subst a
    apply rank_le_eight_of_modeA_slice_of_bound maxrank_real_443_eq_seven.1 _ 3
    have he : modeA (borderRawTensor A 0 b c d) 3 = vecMulVec ![0, 0, 1, 0] ![b, c, d, 0] := by
      ext i j; fc i <;> fc j <;> simp [modeA, borderRawTensor, borderRawBlock, singularSliceRankThree]
    rw [he]; exact Matrix.rank_vecMulVec_le _ _
  obtain ⟨A', hn⟩ := borderRawTensor_gauge A a b c d ha
  let P := borderGaugeUnit (Units.mk0 a⁻¹ (inv_ne_zero ha)) (b / a) (-c / a)
  let Q := borderGaugeUnit 1 (-(b / a)) (-(-c / a))
  have he : borderBasisChange P.val Q.val 1 (borderRawTensor A a b c d) = singularSliceNormalized A' (d / a) := hn
  apply basis_rank P Q 1 (borderRawTensor A a b c d)
  change HasRankLe (borderBasisChange P.val Q.val 1 (borderRawTensor A a b c d)) 8; rw [he]
  apply normalized_rank
  have hd := borderBasisChange_singular P.val Q.val 1 (borderRawTensor A a b c d) hs
  rwa [he] at hd
private theorem column_rank (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hs : ∀ x, (assemblyCombination T x).det = 0)
    (hd : (borderColumnCoefficients T).det = 0) : HasRankLe T 8 := by
  have hl := matrix_rank_le_of_det_eq_zero (borderColumnCoefficients T) hd
  by_cases hsmall : (borderColumnCoefficients T).rank ≤ 1
  · apply rank_le_eight_of_modeB_slice_of_bound maxrank_real_443_eq_seven.1 T 3
    have hz (j : Fin 4) : T j 3 3 = 0 := by
      simpa only [borderCombination_single] using border_corner_zero T hT hs (Pi.single j 1)
    have hr := border_rank_le_corner (modeB T 3)
      (fun i => by fc i <;> simp [modeB, hT, singularSliceRankThree]) (fun j => hz j)
    have he : (modeB T 3).submatrix Fin.castSucc Fin.castSucc = borderColumnCoefficients T := rfl
    rw [he] at hr; exact hr.trans hsmall
  have hr : (borderColumnCoefficients T).rank = 2 := by omega
  obtain ⟨P, Q, R, hn, hcol⟩ := border_rankTwo_column_frame T hT hr
  have hs' := borderBasisChange_singular P.val Q.val R.val T hs
  obtain ⟨A, a, b, c, d, he⟩ := border_rawTensor_of_column_frame _ hn hs' hcol
  apply basis_rank P Q R T
  rw [he] at hs' ⊢; exact raw_rank A a b c d hs'
private theorem frame_rank (T : Tensor3 ℝ 4 4 4) (hT : T 3 = singularSliceRankThree) (hs : ∀ x, (assemblyCombination T x).det = 0) : HasRankLe T 8 := by
  rcases border_coefficient_det_cases T hT hs with h | h
  · exact column_rank T hT hs h
  · have ht : (fun k => (T k).transpose) 3 = singularSliceRankThree := by
      change (T 3).transpose = singularSliceRankThree; rw [hT]; ext i j; fc i <;> fc j <;> rfl
    have hd (x) : (assemblyCombination (fun k => (T k).transpose) x).det = 0 := by
      have he : assemblyCombination (fun k => (T k).transpose) x = (assemblyCombination T x).transpose := by
        ext i j; simp [assemblyCombination, Matrix.sum_apply, Matrix.smul_apply]
      rw [he, Matrix.det_transpose]; exact hs x
    have hh := column_rank (fun k => (T k).transpose) ht hd h
    exact hasRankLe_transpose hh
private theorem all_two_rank (T : Tensor3 ℝ 4 4 4) (ht : ∀ k, (T k).rank ≤ 2) : HasRankLe T 8 := by
  have h (k : Fin 4) := hasRankLe_mono
    (hasRankLe_matrix_smul (T k) (Pi.single k 1 : Fin 4 → ℝ)) (ht k)
  convert hasRankLe_add (hasRankLe_add (hasRankLe_add (h 0) (h 1)) (h 2)) (h 3) using 1
  funext k
  fc k <;> simp [Pi.single_apply]
end IdenticallySingular

/-- Every identically singular real four-by-four-by-four tensor uses at most eight terms. -/
public theorem identically_singular_real_444_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hsing : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = 0) : HasRankLe T 8 := by
  classical
  by_cases ht : ∀ k, (T k).rank ≤ 2
  · exact IdenticallySingular.all_two_rank T ht
  obtain ⟨k, hk⟩ := not_forall.mp ht
  have hd : (T k).det = 0 := by
    simpa [Pi.single_apply] using hsing (Pi.single k 1)
  have hr : (T k).rank = 3 := by
    have hl := matrix_rank_le_of_det_eq_zero (T k) hd
    omega
  obtain ⟨P, Q, R, hn⟩ := IdenticallySingular.border_rankThree_frame T k hr
  apply IdenticallySingular.basis_rank P Q R T
  exact IdenticallySingular.frame_rank _ hn
    (IdenticallySingular.borderBasisChange_singular P.val Q.val R.val T hsing)

end Maxrank444.Real
