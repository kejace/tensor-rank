module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
public import Maxrank444.Real.EverywhereRepeated31Rank8
import Maxrank444.Real.ERNormalizedClassification
import Maxrank444.Real.UniversalTriangularAndBetaRank8
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Rank-One Lower-Left Map (`rank π = 1`) Closure for Normalized ER 4-Spaces

Closes every normalized everywhere-repeated 4-space `span(1, erDefectiveX, U₁, U₂)`
whose lower-left `2 × 2` anticonformal map `π : span(U₁, U₂) → span(K, L)` has
rank 1 (`M_π ≠ 0` and `det M_π = 0`), with **no division assumption**.

Following R42 §5 (`t3b_er.py`):
1. Normalize `(U₁, U₂)` to `(Y, D)` with `Y₂₁ = K`, `Y₁₁ = conf(e)`, `D₂₁ = 0`.
2. Deduce `D₁₁ = anti(δ₁)`, `D₂₂ = anti(-conj δ₁)`, `g' = i/2 - 2 i e²`.
3. `δ₁ = 0`:
   - `Re m' = 0` ⇒ `rank D ≤ 1` (`rankLeOne_any_mode_hasRankLe_eight`).
   - `Re m' ≠ 0` ⇒ `(γ)` family (`er_gamma_hasRankLe_eight`).
4. `δ₁ ≠ 0`: rescale `|δ₁| = 1` and gauge-fix `Re m' = 0`:
   - `|e| = 1/2` ⇒ `(α)` family (`er_alpha_hasRankLe_eight_of_planeBound`).
   - `|e| ≠ 1/2` ⇒ `(β±)` family (`beta_all_hasRankLe_eight`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

set_option maxHeartbeats 2400000

/-! ### Part 1: Tensor Equivalence, Centralizer, and Matrix Builders -/

private def R1TensorEquiv (T₁ T₂ : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ P R : Matrix (Fin 4) (Fin 4) ℝ,
    P.det ≠ 0 ∧ R.det ≠ 0 ∧
    ∀ k : Fin 4, T₁ k = P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹

private theorem r1_mat_mul_inv_rev {P₁ P₂ : Matrix (Fin 4) (Fin 4) ℝ}
    (h₁ : P₁.det ≠ 0) (h₂ : P₂.det ≠ 0) :
    (P₁ * P₂)⁻¹ = P₂⁻¹ * P₁⁻¹ := by
  apply Matrix.inv_eq_right_inv
  calc
    (P₁ * P₂) * (P₂⁻¹ * P₁⁻¹) = P₁ * (P₂ * P₂⁻¹) * P₁⁻¹ := by simp only [Matrix.mul_assoc]
    _ = P₁ * 1 * P₁⁻¹ := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₂)]
    _ = 1 := by rw [Matrix.mul_one, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₁)]

private theorem r1TensorEquiv_trans {T₁ T₂ T₃ : Tensor3 ℝ 4 4 4}
    (h₁₂ : R1TensorEquiv T₁ T₂) (h₂₃ : R1TensorEquiv T₂ T₃) : R1TensorEquiv T₁ T₃ := by
  rcases h₁₂ with ⟨P₁, R₁, hP₁, hR₁, h1⟩
  rcases h₂₃ with ⟨P₂, R₂, hP₂, hR₂, h2⟩
  refine ⟨P₁ * P₂, R₁ * R₂, by rw [Matrix.det_mul]; exact mul_ne_zero hP₁ hP₂,
    by rw [Matrix.det_mul]; exact mul_ne_zero hR₁ hR₂, fun k => ?_⟩
  rw [h1 k]
  have hsum : (∑ h : Fin 4, R₁ k h • T₂ h) =
      P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
    calc
      ∑ h : Fin 4, R₁ k h • T₂ h
          = ∑ h : Fin 4, R₁ k h • (P₂ * (∑ l : Fin 4, R₂ h l • T₃ l) * P₂⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [h2 h]
      _ = ∑ h : Fin 4, P₂ * (∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P₂ * (∑ h : Fin 4, ∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            rw [← Matrix.sum_mul, ← Matrix.mul_sum]
      _ = P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
  rw [hsum, r1_mat_mul_inv_rev hP₁ hP₂]
  simp only [Matrix.mul_assoc]

private theorem r1TensorEquiv_symm {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (h : R1TensorEquiv T₁ T₂) : R1TensorEquiv T₂ T₁ := by
  rcases h with ⟨P, R, hP, hR, hT⟩
  have hPinv : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hRinv : R⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hR
  have hPinv_inv : (P⁻¹)⁻¹ = P := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  refine ⟨P⁻¹, R⁻¹, hPinv, hRinv, fun k => ?_⟩
  have hsum : (∑ h : Fin 4, R⁻¹ k h • T₁ h) = P * T₂ k * P⁻¹ := by
    calc
      ∑ h : Fin 4, R⁻¹ k h • T₁ h
          = ∑ h : Fin 4, R⁻¹ k h • (P * (∑ l : Fin 4, R h l • T₂ l) * P⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [hT h]
      _ = P * (∑ h : Fin 4, ∑ l : Fin 4, (R⁻¹ k h * R h l) • T₂ l) * P⁻¹ := by
            rw [Matrix.mul_sum, Matrix.sum_mul]
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P * (∑ l : Fin 4, (R⁻¹ * R) k l • T₂ l) * P⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
      _ = P * T₂ k * P⁻¹ := by
            rw [Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)]
            simp [Matrix.one_apply]
  rw [hsum, hPinv_inv]
  calc
    T₂ k = 1 * T₂ k * 1 := by simp
    _ = (P⁻¹ * P) * T₂ k * (P⁻¹ * P) := by
          rw [Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)]
    _ = P⁻¹ * (P * T₂ k * P⁻¹) * P := by simp only [Matrix.mul_assoc]

private theorem hasRankLe_of_r1TensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4} {r : ℕ}
    (heq : R1TensorEquiv T₁ T₂) (hr : HasRankLe T₂ r) : HasRankLe T₁ r := by
  rcases heq with ⟨P, R, _, _, hT⟩
  have h1 := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P (hasRankLe_slice_map R hr))
  convert h1 using 1
  ext k i j
  exact congrFun (congrFun (hT k) i) j

private theorem er_of_r1TensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (heq : R1TensorEquiv T₁ T₂)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T₁))
    (hER₂ : IsEverywhereRepeatedNormalized T₂) :
    IsEverywhereRepeatedNormalized T₁ := by
  rcases heq with ⟨P, R, hP, _, hT⟩
  refine ⟨h1, fun x => ?_⟩
  have hcomb : leafMatrix T₁ x = P * leafMatrix T₂ (Rᵀ *ᵥ x) * P⁻¹ := by
    simp only [leafMatrix, hT, Matrix.mulVec, dotProduct, Matrix.transpose_apply]
    rw [Matrix.mul_sum, Matrix.sum_mul]
    calc
      ∑ k : Fin 4, x k • (P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹)
          = ∑ k : Fin 4, P * (∑ h : Fin 4, (x k * R k h) • T₂ h) * P⁻¹ := by
            refine Finset.sum_congr rfl fun k _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P * (∑ k : Fin 4, ∑ h : Fin 4, (x k * R k h) • T₂ h) * P⁻¹ := by
            rw [← Matrix.sum_mul, ← Matrix.mul_sum]
      _ = P * (∑ h : Fin 4, (∑ k : Fin 4, R k h * x k) • T₂ h) * P⁻¹ := by
            congr 2; rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [Finset.sum_smul]; refine Finset.sum_congr rfl fun k _ => by ring_nf
      _ = ∑ h : Fin 4, P * ((∑ k : Fin 4, R k h * x k) • T₂ h) * P⁻¹ := by
            rw [Matrix.mul_sum, Matrix.sum_mul]
  rw [hcomb]
  have hcp : (P * leafMatrix T₂ (Rᵀ *ᵥ x) * P⁻¹).charpoly = (leafMatrix T₂ (Rᵀ *ᵥ x)).charpoly := by
    apply Polynomial.funext; intro t
    rw [Matrix.eval_charpoly, Matrix.eval_charpoly]
    have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hrew : Matrix.scalar (Fin 4) t - P * leafMatrix T₂ (Rᵀ *ᵥ x) * P⁻¹ =
        P * (Matrix.scalar (Fin 4) t - leafMatrix T₂ (Rᵀ *ᵥ x)) * P⁻¹ := by
      rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc]
      congr 1
      have hsc : Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
        ext a b; by_cases h : a = b <;> simp [Matrix.scalar_apply, h]
      rw [hsc, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, hPP]
    rw [hrew, Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    field_simp [hP]
  rw [hcp]
  exact hER₂.2 (Rᵀ *ᵥ x)

private theorem li_of_r1TensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (heq : R1TensorEquiv T₁ T₂) (hli : LinearIndependent ℝ T₂) :
    LinearIndependent ℝ T₁ := by
  rcases heq with ⟨P, R, hP, hR, hT⟩
  apply Fintype.linearIndependent_iff.mpr
  intro c hc i
  have hcomb : P * (∑ h : Fin 4, (Rᵀ *ᵥ c) h • T₂ h) * P⁻¹ = 0 := by
    have h1 : ∑ k : Fin 4, c k • T₁ k = P * (∑ h : Fin 4, (Rᵀ *ᵥ c) h • T₂ h) * P⁻¹ := by
      simp only [hT, Matrix.mulVec, dotProduct, Matrix.transpose_apply]
      calc
        ∑ k : Fin 4, c k • (P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹)
            = ∑ k : Fin 4, P * (∑ h : Fin 4, (c k * R k h) • T₂ h) * P⁻¹ := by
              refine Finset.sum_congr rfl fun k _ => ?_
              rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
              simp only [smul_smul]
        _ = P * (∑ k : Fin 4, ∑ h : Fin 4, (c k * R k h) • T₂ h) * P⁻¹ := by
              rw [← Matrix.sum_mul, ← Matrix.mul_sum]
        _ = P * (∑ h : Fin 4, (∑ k : Fin 4, R k h * c k) • T₂ h) * P⁻¹ := by
              congr 2; rw [Finset.sum_comm]
              refine Finset.sum_congr rfl fun h _ => ?_
              rw [Finset.sum_smul]; refine Finset.sum_congr rfl fun k _ => by ring_nf
    rw [← h1, hc]
  have hmid : ∑ h : Fin 4, (Rᵀ *ᵥ c) h • T₂ h = 0 := by
    have h1 := congrArg (fun M => P⁻¹ * M * P) hcomb
    simp only [Matrix.mul_zero, Matrix.zero_mul] at h1
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul,
      Matrix.mul_assoc, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP),
      Matrix.mul_one] at h1
    exact h1
  have hRc : Rᵀ *ᵥ c = 0 := by
    ext h; exact Fintype.linearIndependent_iff.mp hli (Rᵀ *ᵥ c) hmid h
  have hRT : Rᵀ.det ≠ 0 := by simpa using hR
  have hc0 : c = 0 := by
    have h1 := congrArg (fun v => (Rᵀ)⁻¹ *ᵥ v) hRc
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hRT),
      Matrix.one_mulVec, Matrix.mulVec_zero] at h1
    exact h1
  exact congrFun hc0 i

private def r1Centralizer (ar ai br bi : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ar, -ai, br, -bi;
     ai,  ar, bi,  br;
      0,   0, ar, -ai;
      0,   0, ai,  ar]

private theorem r1Centralizer_det (ar ai br bi : ℝ) :
    (r1Centralizer ar ai br bi).det = (ar ^ 2 + ai ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [r1Centralizer, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem r1Centralizer_comm_X (ar ai br bi : ℝ) :
    r1Centralizer ar ai br bi * erDefectiveX = erDefectiveX * r1Centralizer ar ai br bi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r1Centralizer, erDefectiveX, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul] <;> ring

private theorem r1Centralizer_conj_X (ar ai br bi : ℝ) (h : ar ^ 2 + ai ^ 2 ≠ 0) :
    r1Centralizer ar ai br bi * erDefectiveX * (r1Centralizer ar ai br bi)⁻¹ = erDefectiveX := by
  rw [r1Centralizer_comm_X, Matrix.mul_assoc,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr (by rw [r1Centralizer_det]; exact pow_ne_zero 2 h)),
    Matrix.mul_one]

private def r1Y (er ei br bi Br Bi gr gi : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![er, -ei, br + Br, -bi + Bi;
     ei,  er, bi + Bi,  br - Br;
      1,   0, -er + gr, ei + gi;
      0,  -1, -ei + gi, -er - gr]

private def r1D (d1r d1i d2r d2i mr mi mpr mpi : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![d1r,  d1i, mr + mpr, -mi + mpi;
     d1i, -d1r, mi + mpi,  mr - mpr;
       0,    0, d2r,       d2i;
       0,    0, d2i,      -d2r]

/-! ### Part 2: D Diagonal Blocks Are Purely Anticonformal -/

private theorem r1_D_anticonformal_diag
    (D : Matrix (Fin 4) (Fin 4) ℝ)
    (htr : D.trace = 0) (horth : (erDefectiveX * D).trace = 0)
    (hll : D 2 0 = 0 ∧ D 2 1 = 0 ∧ D 3 0 = 0 ∧ D 3 1 = 0)
    (hdet : ∀ r s : ℝ,
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D).det =
        (r ^ 2 + s ^ 2 + erTraceNorm D) ^ 2) :
    D 0 0 + D 1 1 = 0 ∧ D 1 0 - D 0 1 = 0 ∧ D 2 2 + D 3 3 = 0 ∧ D 3 2 - D 2 3 = 0 := by
  have htr' : D 0 0 + D 1 1 + D 2 2 + D 3 3 = 0 := by
    simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htr
  have horth' : -D 1 0 + D 0 1 - D 3 2 + D 2 3 = 0 := by
    simp only [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      hll.1, hll.2.1, hll.2.2.1, hll.2.2.2] at horth
    linarith
  have hblock (r s : ℝ) :
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D).det =
        ((r + D 0 0) * (r + D 1 1) - (-s + D 0 1) * (s + D 1 0)) *
        ((r + D 2 2) * (r + D 3 3) - (-s + D 2 3) * (s + D 3 2)) := by
    have hM : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D =
        !![r + D 0 0, -s + D 0 1, s + D 0 2, D 0 3;
           s + D 1 0, r + D 1 1, D 1 2, s + D 1 3;
           0, 0, r + D 2 2, -s + D 2 3;
           0, 0, s + D 3 2, r + D 3 3] := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [erDefectiveX, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
          hll.1, hll.2.1, hll.2.2.1, hll.2.2.2,
          mul_zero, add_zero, zero_add, mul_one, mul_neg]
    rw [hM, Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    ring
  have h10 := hdet 1 0; have hm10 := hdet (-1) 0
  have h01 := hdet 0 1; have h0m1 := hdet 0 (-1)
  have h11 := hdet 1 1; have hm11 := hdet (-1) 1
  have h1m1 := hdet 1 (-1); have hm1m1 := hdet (-1) (-1)
  rw [hblock] at h10 hm10 h01 h0m1 h11 hm11 h1m1 hm1m1
  have h22 : D 3 3 = -(D 0 0 + D 1 1 + D 2 2) := by linarith
  have h32 : D 3 2 = D 2 3 + D 0 1 - D 1 0 := by linarith
  have hdiff_sq : (D 0 0 + D 1 1) ^ 2 - (D 1 0 - D 0 1) ^ 2 = 0 := by
    have h0 : ((1 + D 0 0) * (1 + D 1 1) - (0 + D 0 1) * (0 + D 1 0)) *
          ((1 + D 2 2) * (1 + D 3 3) - (0 + D 2 3) * (0 + D 3 2)) +
        ((-1 + D 0 0) * (-1 + D 1 1) - (0 + D 0 1) * (0 + D 1 0)) *
          ((-1 + D 2 2) * (-1 + D 3 3) - (0 + D 2 3) * (0 + D 3 2)) -
        (((0 + D 0 0) * (0 + D 1 1) - (-1 + D 0 1) * (1 + D 1 0)) *
          ((0 + D 2 2) * (0 + D 3 3) - (-1 + D 2 3) * (1 + D 3 2)) +
        ((0 + D 0 0) * (0 + D 1 1) - (1 + D 0 1) * (-1 + D 1 0)) *
          ((0 + D 2 2) * (0 + D 3 3) - (1 + D 2 3) * (-1 + D 3 2))) = 0 := by
      norm_num at h10 hm10 h01 h0m1 ⊢
      linear_combination h10 + hm10 - h01 - h0m1
    rw [h22, h32] at h0
    linear_combination -h0 / 2
  have hprod : (D 0 0 + D 1 1) * (D 1 0 - D 0 1) = 0 := by
    have h0 : ((1 + D 0 0) * (1 + D 1 1) - (-1 + D 0 1) * (1 + D 1 0)) *
          ((1 + D 2 2) * (1 + D 3 3) - (-1 + D 2 3) * (1 + D 3 2)) +
        ((-1 + D 0 0) * (-1 + D 1 1) - (1 + D 0 1) * (-1 + D 1 0)) *
          ((-1 + D 2 2) * (-1 + D 3 3) - (1 + D 2 3) * (-1 + D 3 2)) -
        (((-1 + D 0 0) * (-1 + D 1 1) - (-1 + D 0 1) * (1 + D 1 0)) *
          ((-1 + D 2 2) * (-1 + D 3 3) - (-1 + D 2 3) * (1 + D 3 2)) +
        ((1 + D 0 0) * (1 + D 1 1) - (1 + D 0 1) * (-1 + D 1 0)) *
          ((1 + D 2 2) * (1 + D 3 3) - (1 + D 2 3) * (-1 + D 3 2))) = 0 := by
      norm_num at h11 hm1m1 hm11 h1m1 ⊢
      linear_combination h11 + hm1m1 - hm11 - h1m1
    rw [h22, h32] at h0
    linear_combination -h0 / 8
  have hsum_sq : ((D 0 0 + D 1 1) ^ 2 + (D 1 0 - D 0 1) ^ 2) ^ 2 = 0 := by
    linear_combination ((D 0 0 + D 1 1) ^ 2 - (D 1 0 - D 0 1) ^ 2) * hdiff_sq +
      4 * ((D 0 0 + D 1 1) * (D 1 0 - D 0 1)) * hprod
  have hsq0 : (D 0 0 + D 1 1) ^ 2 + (D 1 0 - D 0 1) ^ 2 = 0 := sq_eq_zero_iff.mp hsum_sq
  have hc0 : D 0 0 + D 1 1 = 0 := by
    have h1 : (D 0 0 + D 1 1) ^ 2 = 0 := by nlinarith only [hsq0, sq_nonneg (D 1 0 - D 0 1), sq_nonneg (D 0 0 + D 1 1)]
    exact sq_eq_zero_iff.mp h1
  have hc1 : D 1 0 - D 0 1 = 0 := by
    have h1 : (D 1 0 - D 0 1) ^ 2 = 0 := by nlinarith only [hsq0, sq_nonneg (D 1 0 - D 0 1), sq_nonneg (D 0 0 + D 1 1)]
    exact sq_eq_zero_iff.mp h1
  exact ⟨hc0, hc1, by linarith only [htr', hc0], by linarith only [horth', hc1]⟩

/-! ### Part 3: Complexified Sparse ER Equations on `(r1Y, r1D)` -/

private def r1P3 (Y D : Matrix (Fin 4) (Fin 4) ℝ) (s p t : ℝ) : ℝ :=
  let M := s • erDefectiveX + p • Y + t • D
  (M * M * M).trace

private def r1Q4 (Y D : Matrix (Fin 4) (Fin 4) ℝ) (s p t : ℝ) : ℝ :=
  let M := s • erDefectiveX + p • Y + t • D
  16 * M.det - ((M * M).trace) ^ 2

private def r1Cmat : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1, Complex.I, 0, 0; 1, -Complex.I, 0, 0; 0, 0, 1, Complex.I; 0, 0, 1, -Complex.I]

private def r1Cinv : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1/2, 1/2, 0, 0; -Complex.I/2, Complex.I/2, 0, 0; 0, 0, 1/2, 1/2; 0, 0, -Complex.I/2, Complex.I/2]

private theorem r1_I_pow3 : (Complex.I : ℂ) ^ 3 = -Complex.I := by
  rw [show (3 : ℕ) = 2 + 1 from rfl, pow_succ, Complex.I_sq]; ring

private theorem r1_I_pow4 : (Complex.I : ℂ) ^ 4 = 1 := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, Complex.I_sq]; ring

private theorem r1Cmat_mul_Cinv : r1Cmat * r1Cinv = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp only [r1Cmat, r1Cinv, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      ↓reduceIte, mul_zero, zero_mul, add_zero, zero_add] <;>
    (ring_nf; simp only [Complex.I_sq]; ring)

private theorem r1Cinv_mul_Cmat : r1Cinv * r1Cmat = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp only [r1Cmat, r1Cinv, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      ↓reduceIte, mul_zero, zero_mul, add_zero, zero_add] <;>
    first | (ring; done) | (ring_nf; simp only [Complex.I_sq]; ring)

private def R1Tmat (e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc s p t : ℂ) :
    Matrix (Fin 4) (Fin 4) ℂ :=
  !![Complex.I * s + p * e, t * d1, s + p * b + t * m, p * bp + t * mp;
     t * d1c, -Complex.I * s + p * ec, p * bpc + t * mpc, s + p * bc + t * mc;
     0, p, Complex.I * s - p * e, p * gp + t * d2;
     p, 0, p * gpc + t * d2c, -Complex.I * s - p * ec]

private def R1P3c (e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc s p t : ℂ) : ℂ :=
  let M := R1Tmat e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc s p t
  (M * M * M).trace

private def R1Q4c (e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc s p t : ℂ) : ℂ :=
  let M := R1Tmat e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc s p t
  16 * M.det - ((M * M).trace) ^ 2

private theorem r1_det_Tmat_expand (M : Matrix (Fin 4) (Fin 4) ℂ)
    (h20 : M 2 0 = 0) (h31 : M 3 1 = 0) :
    M.det =
      M 0 0 * (M 1 1 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (M 2 1 * M 3 3) + M 1 3 * (M 2 1 * M 3 2)) -
      M 0 1 * (M 1 0 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (-M 2 3 * M 3 0) + M 1 3 * (-M 2 2 * M 3 0)) +
      M 0 2 * (M 1 0 * (M 2 1 * M 3 3) - M 1 1 * (-M 2 3 * M 3 0) - M 1 3 * (M 2 1 * M 3 0)) -
      M 0 3 * (M 1 0 * (M 2 1 * M 3 2) - M 1 1 * (-M 2 2 * M 3 0) - M 1 2 * (M 2 1 * M 3 0)) := by
  rw [Matrix.det_succ_row_zero]
  simp [h20, h31, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem r1_conj_real_to_complex
    (er ei br bi Br Bi gr gi d1r d1i d2r d2i mr mi mpr mpi s p t : ℝ) :
    let Y := r1Y er ei br bi Br Bi gr gi
    let D := r1D d1r d1i d2r d2i mr mi mpr mpi
    let M := s • erDefectiveX + p • Y + t • D
    r1Cmat * M.map (algebraMap ℝ ℂ) * r1Cinv =
      R1Tmat ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
        ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
        (s : ℂ) (p : ℂ) (t : ℂ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    apply Complex.ext <;>
    simp only [r1Cmat, r1Cinv, R1Tmat, erDefectiveX, r1Y, r1D, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Complex.coe_algebraMap,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero] <;>
    ring

private theorem r1_P3c_eq_ofReal
    (er ei br bi Br Bi gr gi d1r d1i d2r d2i mr mi mpr mpi s p t : ℝ) :
    R1P3c ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
      ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
      (s : ℂ) (p : ℂ) (t : ℂ) =
    (r1P3 (r1Y er ei br bi Br Bi gr gi) (r1D d1r d1i d2r d2i mr mi mpr mpi) s p t : ℂ) := by
  unfold R1P3c r1P3
  dsimp only
  rw [← r1_conj_real_to_complex]
  set M := (s • erDefectiveX + p • r1Y er ei br bi Br Bi gr gi + t • r1D d1r d1i d2r d2i mr mi mpr mpi)
  set Mc := M.map (algebraMap ℝ ℂ)
  have h3 : (r1Cmat * Mc * r1Cinv) * (r1Cmat * Mc * r1Cinv) * (r1Cmat * Mc * r1Cinv) =
      r1Cmat * (Mc * Mc * Mc) * r1Cinv := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc r1Cinv r1Cmat, r1Cinv_mul_Cmat, Matrix.one_mul,
        ← Matrix.mul_assoc r1Cinv r1Cmat, r1Cinv_mul_Cmat, Matrix.one_mul]
  rw [h3, Matrix.trace_mul_comm, ← Matrix.mul_assoc, r1Cinv_mul_Cmat, Matrix.one_mul]
  have htr : ∀ A : Matrix (Fin 4) (Fin 4) ℝ, (A.map (algebraMap ℝ ℂ)).trace = algebraMap ℝ ℂ A.trace := by
    intro A; simp [Matrix.trace, Matrix.diag]
  have hmul : ∀ A B : Matrix (Fin 4) (Fin 4) ℝ,
      A.map (algebraMap ℝ ℂ) * B.map (algebraMap ℝ ℂ) = (A * B).map (algebraMap ℝ ℂ) := by
    intro A B; ext i j; simp [Matrix.mul_apply]
  rw [hmul, hmul, htr, Complex.coe_algebraMap]

private theorem r1_Q4c_eq_ofReal
    (er ei br bi Br Bi gr gi d1r d1i d2r d2i mr mi mpr mpi s p t : ℝ) :
    R1Q4c ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
      ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
      (s : ℂ) (p : ℂ) (t : ℂ) =
    (r1Q4 (r1Y er ei br bi Br Bi gr gi) (r1D d1r d1i d2r d2i mr mi mpr mpi) s p t : ℂ) := by
  unfold R1Q4c r1Q4
  dsimp only
  rw [← r1_conj_real_to_complex]
  set M := (s • erDefectiveX + p • r1Y er ei br bi Br Bi gr gi + t • r1D d1r d1i d2r d2i mr mi mpr mpi)
  set Mc := M.map (algebraMap ℝ ℂ)
  have h2 : (r1Cmat * Mc * r1Cinv) * (r1Cmat * Mc * r1Cinv) = r1Cmat * (Mc * Mc) * r1Cinv := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc r1Cinv r1Cmat, r1Cinv_mul_Cmat, Matrix.one_mul]
  have hCdet : r1Cmat.det * r1Cinv.det = 1 := by
    rw [← Matrix.det_mul, r1Cmat_mul_Cinv, Matrix.det_one]
  rw [h2, Matrix.trace_mul_comm, ← Matrix.mul_assoc, r1Cinv_mul_Cmat, Matrix.one_mul,
    Matrix.det_mul, Matrix.det_mul]
  have hdet_eq : r1Cmat.det * Mc.det * r1Cinv.det = Mc.det := by
    calc r1Cmat.det * Mc.det * r1Cinv.det = (r1Cmat.det * r1Cinv.det) * Mc.det := by ring
      _ = Mc.det := by rw [hCdet, one_mul]
  rw [hdet_eq]
  have htr : ∀ A : Matrix (Fin 4) (Fin 4) ℝ, (A.map (algebraMap ℝ ℂ)).trace = algebraMap ℝ ℂ A.trace := by
    intro A; simp [Matrix.trace, Matrix.diag]
  have hmul : ∀ A B : Matrix (Fin 4) (Fin 4) ℝ,
      A.map (algebraMap ℝ ℂ) * B.map (algebraMap ℝ ℂ) = (A * B).map (algebraMap ℝ ℂ) := by
    intro A B; ext i j; simp [Matrix.mul_apply]
  rw [hmul, htr, ← Complex.coe_algebraMap]
  simp only [Mc, map_sub, map_mul, map_ofNat, map_pow, RingHom.map_det, RingHom.mapMatrix_apply]

private theorem r1_low_order_elim
    (er ei br bi Br Bi gr gi d1r d1i d2r d2i mr mi mpr mpi : ℝ)
    (hP : ∀ s p t : ℝ, r1P3 (r1Y er ei br bi Br Bi gr gi) (r1D d1r d1i d2r d2i mr mi mpr mpi) s p t = 0)
    (hQ : ∀ s p t : ℝ, r1Q4 (r1Y er ei br bi Br Bi gr gi) (r1D d1r d1i d2r d2i mr mi mpr mpi) s p t = 0) :
    d2r = -d1r ∧ d2i = d1i ∧ gr = 4 * er * ei ∧ gi = 1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2 := by
  have hp_c (s p t : ℝ) :
      R1P3c ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
        ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
        (s : ℂ) (p : ℂ) (t : ℂ) = 0 := by
    rw [r1_P3c_eq_ofReal, hP, Complex.ofReal_zero]
  have hq_c (s p t : ℝ) :
      R1Q4c ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
        ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
        (s : ℂ) (p : ℂ) (t : ℂ) = 0 := by
    rw [r1_Q4c_eq_ofReal, hQ, Complex.ofReal_zero]
  have hp111 : ∀ e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc : ℂ,
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 1 -
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 0 -
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 0 1 -
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 1 1 +
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 0 0 +
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 1 0 +
      R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 0 1 =
      3 * d1 + 3 * d1c + 3 * d2 + 3 * d2c := by
    intro e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc
    simp only [R1P3c, R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq211 : ∀ e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc : ℂ,
      ((R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 1 +
        R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc (-1) 1 1) / 2 -
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 1 1) -
      ((R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 (-1) +
        R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc (-1) 1 (-1)) / 2 -
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 1 (-1)) =
      32 * Complex.I * d1 - 32 * Complex.I * d1c - 32 * Complex.I * d2 + 32 * Complex.I * d2c := by
    intro e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hp120 : ∀ e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc : ℂ,
      (R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 0 -
       R1P3c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc (-1) 1 0) / 2 =
      6 * Complex.I * e ^ 2 - 6 * Complex.I * ec ^ 2 + 3 * gp + 3 * gpc := by
    intro e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc
    simp only [R1P3c, R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq220 : ∀ e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc : ℂ,
      (R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 1 1 0 +
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc (-1) 1 0) / 2 -
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc 0 1 0 =
      32 * e ^ 2 + 32 * ec ^ 2 - 16 * Complex.I * gp + 16 * Complex.I * gpc - 16 := by
    intro e ec b bc bp bpc gp gpc d1 d1c d2 d2c m mc mp mpc
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring_nf; simp only [Complex.I_sq]; ring
  have h1 := hp111 ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
    ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
  have h2 := hq211 ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
    ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
  have h3 := hp120 ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
    ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
  have h4 := hq220 ⟨er, ei⟩ ⟨er, -ei⟩ ⟨br, bi⟩ ⟨br, -bi⟩ ⟨Br, Bi⟩ ⟨Br, -Bi⟩ ⟨gr, gi⟩ ⟨gr, -gi⟩
    ⟨d1r, d1i⟩ ⟨d1r, -d1i⟩ ⟨d2r, d2i⟩ ⟨d2r, -d2i⟩ ⟨mr, mi⟩ ⟨mr, -mi⟩ ⟨mpr, mpi⟩ ⟨mpr, -mpi⟩
  have hz1 : 3 * (⟨d1r, d1i⟩ : ℂ) + 3 * ⟨d1r, -d1i⟩ + 3 * ⟨d2r, d2i⟩ + 3 * ⟨d2r, -d2i⟩ = 0 := by
    rw [← h1]
    have a1 := hp_c 1 1 1; have a2 := hp_c 1 1 0; have a3 := hp_c 1 0 1
    have a4 := hp_c 0 1 1; have a5 := hp_c 1 0 0; have a6 := hp_c 0 1 0; have a7 := hp_c 0 0 1
    simp only [Complex.ofReal_zero, Complex.ofReal_one] at a1 a2 a3 a4 a5 a6 a7
    rw [a1, a2, a3, a4, a5, a6, a7]; ring
  have hz2 : 32 * Complex.I * (⟨d1r, d1i⟩ : ℂ) - 32 * Complex.I * ⟨d1r, -d1i⟩ -
      32 * Complex.I * ⟨d2r, d2i⟩ + 32 * Complex.I * ⟨d2r, -d2i⟩ = 0 := by
    rw [← h2]
    have a1 := hq_c 1 1 1; have a2 := hq_c (-1) 1 1; have a3 := hq_c 0 1 1
    have a4 := hq_c 1 1 (-1); have a5 := hq_c (-1) 1 (-1); have a6 := hq_c 0 1 (-1)
    simp only [Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at a1 a2 a3 a4 a5 a6
    rw [a1, a2, a3, a4, a5, a6]; ring
  have hz3 : 6 * Complex.I * (⟨er, ei⟩ : ℂ) ^ 2 - 6 * Complex.I * ⟨er, -ei⟩ ^ 2 +
      3 * ⟨gr, gi⟩ + 3 * ⟨gr, -gi⟩ = 0 := by
    rw [← h3]
    have a1 := hp_c 1 1 0; have a2 := hp_c (-1) 1 0
    simp only [Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at a1 a2
    rw [a1, a2]; ring
  have hz4 : 32 * (⟨er, ei⟩ : ℂ) ^ 2 + 32 * ⟨er, -ei⟩ ^ 2 - 16 * Complex.I * ⟨gr, gi⟩ +
      16 * Complex.I * ⟨gr, -gi⟩ - 16 = 0 := by
    rw [← h4]
    have a1 := hq_c 1 1 0; have a2 := hq_c (-1) 1 0; have a3 := hq_c 0 1 0
    simp only [Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at a1 a2 a3
    rw [a1, a2, a3]; ring
  have h1re := congrArg Complex.re hz1
  have h2re := congrArg Complex.re hz2
  have h3re := congrArg Complex.re hz3
  have h4re := congrArg Complex.re hz4
  simp [sq] at h1re h2re h3re h4re
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

private theorem r1_pureY_identities (er ei br bi Br Bi gr gi : ℝ) (D : Matrix (Fin 4) (Fin 4) ℝ) :
    let Y := r1Y er ei br bi Br Bi gr gi
    r1P3 Y D 0 1 0 = -12 * Bi * ei - 6 * bi * gi + 6 * br * gr - 6 * er * gi ^ 2 - 6 * er * gr ^ 2 ∧
    r1Q4 Y D 1 1 0 - r1Q4 Y D (-1) 1 0 =
      128 * Bi * er + 64 * bi * gr + 64 * br * gi - 64 * br -
      64 * ei * gi ^ 2 + 64 * ei * gi - 64 * ei * gr ^ 2 + 64 * er * gr ∧
    r1Q4 Y D 0 1 0 =
      16 * Bi ^ 2 + 64 * Br * ei ^ 2 - 16 * Br * gi ^ 2 - 16 * Br * gr ^ 2 -
      16 * bi ^ 2 + 32 * bi * ei * gr - 32 * bi * er * gi - 16 * br ^ 2 +
      32 * br * ei * gi + 32 * br * er * gr + 64 * ei ^ 2 * er ^ 2 -
      32 * er ^ 2 * gi ^ 2 - 32 * er ^ 2 * gr ^ 2 - 4 * gi ^ 4 - 8 * gi ^ 2 * gr ^ 2 - 4 * gr ^ 4 := by
  dsimp only
  let Y := r1Y er ei br bi Br Bi gr gi
  have hD0_P : r1P3 Y D 0 1 0 = r1P3 Y (r1D 0 0 0 0 0 0 0 0) 0 1 0 := by simp [r1P3]
  have hD0_Q1 : r1Q4 Y D 1 1 0 = r1Q4 Y (r1D 0 0 0 0 0 0 0 0) 1 1 0 := by simp [r1Q4]
  have hD0_Qm1 : r1Q4 Y D (-1) 1 0 = r1Q4 Y (r1D 0 0 0 0 0 0 0 0) (-1) 1 0 := by simp [r1Q4]
  have hD0_Q0 : r1Q4 Y D 0 1 0 = r1Q4 Y (r1D 0 0 0 0 0 0 0 0) 0 1 0 := by simp [r1Q4]
  rw [hD0_P, hD0_Q1, hD0_Qm1, hD0_Q0]
  have hp0 : ∀ e ec b bc bp bpc gp gpc : ℂ,
      R1P3c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 0 0 0 1 0 =
      3 * b * gp + 3 * bc * gpc + 3 * bp * e - 3 * bp * ec - 3 * bpc * e + 3 * bpc * ec -
      3 * e * gp * gpc - 3 * ec * gp * gpc := by
    intro e ec b bc bp bpc gp gpc
    simp only [R1P3c, R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq1 : ∀ e ec b bc bp bpc gp gpc : ℂ,
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 0 0 1 1 0 -
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 0 0 (-1) 1 0 =
      -32 * Complex.I * b * gp - 32 * b + 32 * Complex.I * bc * gpc - 32 * bc -
      32 * Complex.I * bp * e - 32 * Complex.I * bp * ec + 32 * Complex.I * bpc * e +
      32 * Complex.I * bpc * ec + 32 * Complex.I * e * gp * gpc + 32 * e * gpc -
      32 * Complex.I * ec * gp * gpc + 32 * ec * gp := by
    intro e ec b bc bp bpc gp gpc
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq0 : ∀ e ec b bc bp bpc gp gpc : ℂ,
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 0 0 0 1 0 =
      -16 * b * bc + 16 * b * ec * gp + 16 * bc * e * gpc - 4 * bp ^ 2 + 8 * bp * bpc -
      8 * bp * e ^ 2 + 16 * bp * e * ec - 8 * bp * ec ^ 2 - 8 * bp * gp * gpc - 4 * bpc ^ 2 -
      8 * bpc * e ^ 2 + 16 * bpc * e * ec - 8 * bpc * ec ^ 2 - 8 * bpc * gp * gpc - 4 * e ^ 4 +
      8 * e ^ 2 * ec ^ 2 - 8 * e ^ 2 * gp * gpc - 16 * e * ec * gp * gpc - 4 * ec ^ 4 -
      8 * ec ^ 2 * gp * gpc - 4 * gp ^ 2 * gpc ^ 2 := by
    intro e ec b bc bp bpc gp gpc
    simp only [R1Q4c]
    rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have h0c : (⟨0, 0⟩ : ℂ) = 0 := Complex.ext rfl rfl
  have h0cn : (⟨0, -0⟩ : ℂ) = 0 := Complex.ext rfl (by simp)
  refine ⟨?_, ?_, ?_⟩
  · have hc := r1_P3c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 0 0 0 1 0
    simp only [h0c, h0cn, Complex.ofReal_zero, Complex.ofReal_one] at hc
    rw [hp0] at hc
    have hre := congrArg Complex.re hc
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  · have hc1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 0 0 1 1 0
    have hc2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 0 0 (-1) 1 0
    simp only [h0c, h0cn, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at hc1 hc2
    have hsub := congrArg Complex.re (show _ = ((r1Q4 Y (r1D 0 0 0 0 0 0 0 0) 1 1 0 -
        r1Q4 Y (r1D 0 0 0 0 0 0 0 0) (-1) 1 0 : ℝ) : ℂ) by rw [Complex.ofReal_sub, ← hc1, ← hc2, hq1])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
      Complex.re_ofNat, Complex.im_ofNat] at hsub
    linarith
  · have hc := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 0 0 0 1 0
    simp only [h0c, h0cn, Complex.ofReal_zero, Complex.ofReal_one] at hc
    rw [hq0] at hc
    have hre := congrArg Complex.re hc
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat,
      pow_two, show ∀ z : ℂ, z ^ 4 = (z * z) * (z * z) from fun z => by ring] at hre
    linarith

/-- On `4 er² + 4 ei² = 1`, the pure-`Y` ER equations force `Y = erAlphaY er ei Bi Br`. -/
private theorem r1_half_circle_Y_eq_erAlphaY
    (er ei br bi Br Bi : ℝ) (he : 4 * er ^ 2 + 4 * ei ^ 2 = 1)
    (D : Matrix (Fin 4) (Fin 4) ℝ)
    (hP : ∀ s p t : ℝ, r1P3 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)) D s p t = 0)
    (hQ : ∀ s p t : ℝ, r1Q4 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)) D s p t = 0) :
    r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) = erAlphaY er ei Bi Br := by
  let Y := r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)
  let Lb := Bi + 2 * bi * ei - 2 * br * er + 2 * ei * er
  obtain ⟨hp010', hq110', hq010'⟩ :=
    r1_pureY_identities er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) D
  have he0 : 4 * er ^ 2 + 4 * ei ^ 2 - 1 = 0 := by linarith
  have hLb_ei : ei * Lb = 0 := by
    have h0 := hP 0 1 0; rw [hp010'] at h0
    have hid : -12 * ei * Lb = -((3 * bi - 6 * ei ^ 2 * er - 6 * er ^ 3 + 3 * er / 2) *
        (4 * er ^ 2 + 4 * ei ^ 2 - 1)) := by dsimp [Lb]; linear_combination h0
    rw [he0, mul_zero, neg_zero] at hid; linarith
  have hLb_er : er * Lb = 0 := by
    have h0 : r1Q4 Y D 1 1 0 - r1Q4 Y D (-1) 1 0 = 0 := by rw [hQ, hQ]; ring
    rw [hq110'] at h0
    have hid : 128 * er * Lb = -((32 * br - 64 * ei ^ 3 - 64 * ei * er ^ 2 - 16 * ei) *
        (4 * er ^ 2 + 4 * ei ^ 2 - 1)) := by dsimp [Lb]; linear_combination h0
    rw [he0, mul_zero, neg_zero] at hid; linarith
  have hLb : Lb = 0 := by
    have h1 : (4 * er ^ 2 + 4 * ei ^ 2) * Lb = 0 := by
      linear_combination 4 * er * hLb_er + 4 * ei * hLb_ei
    rw [he, one_mul] at h1; exact h1
  have hsq : Bi ^ 2 - bi ^ 2 - (br - ei) ^ 2 = 0 := by
    have h0 := hQ 0 1 0; rw [hq010'] at h0
    have hid : 16 * (Bi ^ 2 - bi ^ 2 - (br - ei) ^ 2) =
        -((-16 * Br * er ^ 2 + 4 * Br + 16 * bi * er + 16 * br * ei - 16 * ei ^ 6 +
          ei ^ 4 * (-48 * er ^ 2 - 20) + ei ^ 2 * (-16 * Br - 48 * er ^ 4 - 40 * er ^ 2 - 11) -
          16 * er ^ 6 - 20 * er ^ 4 + 5 * er ^ 2 + 1 / 4) * (4 * er ^ 2 + 4 * ei ^ 2 - 1)) := by
      linear_combination h0
    rw [he0, mul_zero, neg_zero] at hid; linarith
  have hBi : Bi = 2 * (br - ei) * er - 2 * bi * ei := by dsimp [Lb] at hLb; linarith
  have him : 2 * (br - ei) * ei + 2 * bi * er = 0 := by
    have hid : (2 * (br - ei) * ei + 2 * bi * er) ^ 2 = 0 := by
      rw [hBi] at hsq
      linear_combination -hsq + (bi ^ 2 + (br - ei) ^ 2) * he0
    exact sq_eq_zero_iff.mp hid
  have hbr : br = ei + 2 * Bi * er := by
    linear_combination -(br - ei) * he0 - 2 * er * hBi + 2 * ei * him
  have hbi : bi = -2 * Bi * ei := by
    linear_combination -bi * he0 + 2 * ei * hBi + 2 * er * him
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r1Y, erAlphaY, hbr, hbi, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;>
    first | (ring; done) | linear_combination -he0 / 2

/-! ### Part 4: Rank-≤-1 Helper and Case `δ₁ = 0` (Rank-1 Slice or Gamma) -/

private theorem rank_le_one_of_upper_right_det_zero (a b c d : ℝ) (hdet : a * d - b * c = 0) :
    (!![0, 0, a, b; 0, 0, c, d; 0, 0, 0, 0; 0, 0, 0, 0] : Matrix (Fin 4) (Fin 4) ℝ).rank ≤ 1 := by
  have hex : ∃ u v : Fin 4 → ℝ,
      (!![0, 0, a, b; 0, 0, c, d; 0, 0, 0, 0; 0, 0, 0, 0] : Matrix (Fin 4) (Fin 4) ℝ) =
        Matrix.vecMulVec u v := by
    by_cases ha : a ≠ 0
    · refine ⟨![a, c, 0, 0], ![0, 0, 1, b / a], ?_⟩
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.vecMulVec]
      · rw [mul_div_cancel₀ _ ha]
      · rw [← mul_div_assoc, eq_div_iff ha]; linear_combination hdet
    · push Not at ha
      by_cases hb : b ≠ 0
      · have hc : c = 0 := by
          rw [ha, zero_mul, zero_sub, neg_eq_zero] at hdet
          exact (mul_eq_zero.mp hdet).resolve_left hb
        refine ⟨![b, d, 0, 0], ![0, 0, 0, 1], ?_⟩
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.vecMulVec, ha, hc]
      · push Not at hb
        refine ⟨![0, 1, 0, 0], ![0, 0, c, d], ?_⟩
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.vecMulVec, ha, hb]
  obtain ⟨u, v, hM⟩ := hex
  rw [hM, Matrix.rank]
  have hle : LinearMap.range (Matrix.vecMulVec u v).mulVecLin ≤ Submodule.span ℝ ({u} : Set (Fin 4 → ℝ)) := by
    rintro _ ⟨x, rfl⟩
    have hmul : (Matrix.vecMulVec u v).mulVecLin x = (v ⬝ᵥ x) • u := by
      ext i; simp [Matrix.mulVec, Matrix.vecMulVec, dotProduct, Fin.sum_univ_four]; ring
    rw [hmul]
    exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
  calc
    Module.finrank ℝ (LinearMap.range (Matrix.vecMulVec u v).mulVecLin)
        ≤ Module.finrank ℝ (Submodule.span ℝ ({u} : Set (Fin 4 → ℝ))) := Submodule.finrank_mono hle
    _ ≤ ({u} : Set (Fin 4 → ℝ)).toFinset.card := finrank_span_le_card _
    _ = 1 := by simp

private theorem r1_delta0_identities (er ei br bi Br Bi gr gi mr mi mpr mpi : ℝ) :
    let Y := r1Y er ei br bi Br Bi gr gi
    let D := r1D 0 0 0 0 mr mi mpr mpi
    r1Q4 Y D 0 1 1 + r1Q4 Y D 0 1 (-1) - 2 * r1Q4 Y D 0 1 0 =
      -32 * mi ^ 2 + 32 * mpi ^ 2 - 32 * mr ^ 2 ∧
    r1P3 Y D 0 1 1 - r1P3 Y D 0 1 (-1) = -24 * ei * mpi - 12 * gi * mi + 12 * gr * mr ∧
    (r1Q4 Y D 1 1 1 - r1Q4 Y D (-1) 1 1) - (r1Q4 Y D 1 1 (-1) - r1Q4 Y D (-1) 1 (-1)) =
      256 * er * mpi + 128 * gi * mr + 128 * gr * mi - 128 * mr := by
  dsimp only
  have hq022 : ∀ e ec b bc bp bpc gp gpc m mc mp mpc : ℂ,
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 0 1 1 +
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 0 1 (-1) -
      2 * R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 0 1 0 =
      -32 * m * mc - 8 * mp ^ 2 + 16 * mp * mpc - 8 * mpc ^ 2 := by
    intro e ec b bc bp bpc gp gpc m mc mp mpc
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hp021 : ∀ e ec b bc bp bpc gp gpc m mc mp mpc : ℂ,
      R1P3c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 0 1 1 -
      R1P3c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 0 1 (-1) =
      6 * e * mp - 6 * e * mpc - 6 * ec * mp + 6 * ec * mpc + 6 * gp * m + 6 * gpc * mc := by
    intro e ec b bc bp bpc gp gpc m mc mp mpc
    simp only [R1P3c, R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq121 : ∀ e ec b bc bp bpc gp gpc m mc mp mpc : ℂ,
      (R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 1 1 1 -
       R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc (-1) 1 1) -
      (R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc 1 1 (-1) -
       R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 m mc mp mpc (-1) 1 (-1)) =
      -64 * Complex.I * e * mp + 64 * Complex.I * e * mpc - 64 * Complex.I * ec * mp +
      64 * Complex.I * ec * mpc - 64 * Complex.I * gp * m + 64 * Complex.I * gpc * mc -
      64 * m - 64 * mc := by
    intro e ec b bc bp bpc gp gpc m mc mp mpc
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have h0c : (⟨0, 0⟩ : ℂ) = 0 := Complex.ext rfl rfl
  have h0cn : (⟨0, -0⟩ : ℂ) = 0 := Complex.ext rfl (by simp)
  let Y := r1Y er ei br bi Br Bi gr gi
  let D := r1D 0 0 0 0 mr mi mpr mpi
  refine ⟨?_, ?_, ?_⟩
  · have h1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 0 1 1
    have h2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 0 1 (-1)
    have h3 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 0 1 0
    simp only [h0c, h0cn, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2 h3
    have hre := congrArg Complex.re (show _ = ((r1Q4 Y D 0 1 1 + r1Q4 Y D 0 1 (-1) - 2 * r1Q4 Y D 0 1 0 : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_ofNat, ← h1, ← h2, ← h3, hq022])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith
  · have h1 := r1_P3c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 0 1 1
    have h2 := r1_P3c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 0 1 (-1)
    simp only [h0c, h0cn, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2
    have hre := congrArg Complex.re (show _ = ((r1P3 Y D 0 1 1 - r1P3 Y D 0 1 (-1) : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, ← h1, ← h2, hp021])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  · have h1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 1 1 1
    have h2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi (-1) 1 1
    have h3 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi 1 1 (-1)
    have h4 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 mr mi mpr mpi (-1) 1 (-1)
    simp only [h0c, h0cn, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2 h3 h4
    have hre := congrArg Complex.re (show _ =
        (((r1Q4 Y D 1 1 1 - r1Q4 Y D (-1) 1 1) - (r1Q4 Y D 1 1 (-1) - r1Q4 Y D (-1) 1 (-1)) : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, Complex.ofReal_sub, Complex.ofReal_sub, ← h1, ← h2, ← h3, ← h4, hq121])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith

private theorem r1_delta0_q031_zero (er ei br bi Br Bi gr gi mpr : ℝ) :
    let Y := r1Y er ei br bi Br Bi gr gi
    let D := r1D 0 0 0 0 0 0 mpr 0
    r1Q4 Y D 0 1 1 - r1Q4 Y D 0 1 (-1) = 128 * ei ^ 2 * mpr - 32 * gi ^ 2 * mpr - 32 * gr ^ 2 * mpr := by
  dsimp only
  have hq031 : ∀ e ec b bc bp bpc gp gpc mp : ℂ,
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 mp mp 0 1 1 -
      R1Q4c e ec b bc bp bpc gp gpc 0 0 0 0 0 0 mp mp 0 1 (-1) =
      -32 * e ^ 2 * mp + 64 * e * ec * mp - 32 * ec ^ 2 * mp - 32 * gp * gpc * mp := by
    intro e ec b bc bp bpc gp gpc mp
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have h0c : (⟨0, 0⟩ : ℂ) = 0 := Complex.ext rfl rfl
  have h0cn : (⟨0, -0⟩ : ℂ) = 0 := Complex.ext rfl (by simp)
  have hmpr_eq : (⟨mpr, -0⟩ : ℂ) = ⟨mpr, 0⟩ := Complex.ext rfl (by simp)
  have h1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 mpr 0 0 1 1
  have h2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi 0 0 0 0 0 0 mpr 0 0 1 (-1)
  simp only [h0c, h0cn, hmpr_eq, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2
  have hre := congrArg Complex.re (show _ =
      ((r1Q4 (r1Y er ei br bi Br Bi gr gi) (r1D 0 0 0 0 0 0 mpr 0) 0 1 1 -
        r1Q4 (r1Y er ei br bi Br Bi gr gi) (r1D 0 0 0 0 0 0 mpr 0) 0 1 (-1) : ℝ) : ℂ) by
    rw [Complex.ofReal_sub, ← h1, ← h2, hq031])
  simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
    Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
  linarith

private theorem r1_delta0_hasRankLe_eight
    (er ei br bi Br Bi mr mi mpr mpi : ℝ)
    (hP : ∀ s p t : ℝ, r1P3 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2))
      (r1D 0 0 0 0 mr mi mpr mpi) s p t = 0)
    (hQ : ∀ s p t : ℝ, r1Q4 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2))
      (r1D 0 0 0 0 mr mi mpr mpi) s p t = 0) :
    HasRankLe (![1, erDefectiveX,
      r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2),
      r1D 0 0 0 0 mr mi mpr mpi] : Tensor3 ℝ 4 4 4) 8 := by
  let Y := r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)
  let D := r1D 0 0 0 0 mr mi mpr mpi
  obtain ⟨hq022, hp021, hq121⟩ :=
    r1_delta0_identities er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) mr mi mpr mpi
  have hnorm_m : mr ^ 2 + mi ^ 2 = mpi ^ 2 := by
    have h0 : -32 * mi ^ 2 + 32 * mpi ^ 2 - 32 * mr ^ 2 = 0 := by rw [← hq022, hQ, hQ, hQ]; ring
    linarith
  by_cases hmpr : mpr = 0
  · apply rankLeOne_any_mode_hasRankLe_eight
    left
    refine ⟨![0, 0, 0, 1], by intro h; have := congrFun h 3; norm_num at this, ?_⟩
    have hleaf : leafMatrix (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4) ![0, 0, 0, 1] =
        !![0, 0, mr, -mi + mpi; 0, 0, mi + mpi, mr; 0, 0, 0, 0; 0, 0, 0, 0] := by
      have h1 : leafMatrix (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4) ![0, 0, 0, 1] = D := by
        simp only [leafMatrix, Fin.sum_univ_four, Fin.isValue, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
          Matrix.tail_cons, zero_smul, one_smul, zero_add]
      rw [h1]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [D, r1D, hmpr, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, add_zero, sub_zero, neg_zero]
    rw [hleaf]
    exact rank_le_one_of_upper_right_det_zero _ _ _ _ (by linear_combination hnorm_m)
  · have hA : mr + 4 * (er ^ 2 - ei ^ 2) * mr - 8 * ei * er * mi - 4 * er * mpi = 0 := by
      have h0 : 256 * er * mpi + 128 * (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) * mr +
          128 * (4 * er * ei) * mi - 128 * mr = 0 := by
        rw [← hq121, hQ, hQ, hQ, hQ]; ring
      linarith
    have hB : -mi + 4 * (er ^ 2 - ei ^ 2) * mi + 8 * ei * er * mr - 4 * ei * mpi = 0 := by
      have h0 : -24 * ei * mpi - 12 * (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) * mi +
          12 * (4 * er * ei) * mr = 0 := by
        rw [← hp021, hP, hP]; ring
      linarith
    have hhalf_m : 4 * er ^ 2 + 4 * ei ^ 2 = 1 ∧ mr = 2 * mpi * er ∧ mi = -2 * mpi * ei := by
      by_cases hmpi : mpi = 0
      · have hmr : mr = 0 := by
          have h1 : mr ^ 2 = 0 := by nlinarith only [hnorm_m, hmpi, sq_nonneg mr, sq_nonneg mi]
          exact sq_eq_zero_iff.mp h1
        have hmi : mi = 0 := by
          have h1 : mi ^ 2 = 0 := by nlinarith only [hnorm_m, hmpi, sq_nonneg mr, sq_nonneg mi]
          exact sq_eq_zero_iff.mp h1
        have hq031 := r1_delta0_q031_zero er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) mpr
        have h0 : 128 * ei ^ 2 * mpr - 32 * (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) ^ 2 * mpr -
            32 * (4 * er * ei) ^ 2 * mpr = 0 := by
          dsimp only at hq031
          rw [← hq031]
          have h1 := hQ 0 1 1; have h2 := hQ 0 1 (-1)
          rw [hmr, hmi, hmpi] at h1 h2
          rw [h1, h2]; ring
        have hfac : -8 * mpr * (4 * er ^ 2 + 4 * ei ^ 2 - 1) ^ 2 = 0 := by linear_combination h0
        have hsq0 : (4 * er ^ 2 + 4 * ei ^ 2 - 1) ^ 2 = 0 :=
          (mul_eq_zero.mp hfac).resolve_left (mul_ne_zero (by norm_num) hmpr)
        have hlin0 : 4 * er ^ 2 + 4 * ei ^ 2 - 1 = 0 := sq_eq_zero_iff.mp hsq0
        exact ⟨by linarith only [hlin0], by simp [hmr, hmpi], by simp [hmi, hmpi]⟩
      · let U := 2 * (er * mr - ei * mi) - mpi
        let V := 2 * (er * mi + ei * mr)
        have hUV1 : U ^ 2 - V ^ 2 = 0 := by
          dsimp [U, V]; linear_combination mr * hA - mi * hB - hnorm_m
        have hUV2 : 2 * U * V = 0 := by
          dsimp [U, V]; linear_combination mi * hA + mr * hB
        have hU0 : U = 0 := by
          have hsum : (U ^ 2 + V ^ 2) ^ 2 = 0 := by
            linear_combination (U ^ 2 - V ^ 2) * hUV1 + (2 * U * V) * hUV2
          have hsum0 : U ^ 2 + V ^ 2 = 0 := sq_eq_zero_iff.mp hsum
          exact sq_eq_zero_iff.mp (by nlinarith only [hsum0, sq_nonneg U, sq_nonneg V] : U ^ 2 = 0)
        have hV0 : V = 0 := by
          exact sq_eq_zero_iff.mp (by nlinarith only [hU0, hUV1] : V ^ 2 = 0)
        have he_mul : (4 * er ^ 2 + 4 * ei ^ 2 - 1) * mpi ^ 2 = 0 := by
          dsimp [U, V] at hU0 hV0
          linear_combination (2 * (er * mr - ei * mi) + mpi) * hU0 +
            (2 * (er * mi + ei * mr)) * hV0 - (4 * er ^ 2 + 4 * ei ^ 2) * hnorm_m
        have he : 4 * er ^ 2 + 4 * ei ^ 2 = 1 := by
          have := (mul_eq_zero.mp he_mul).resolve_right (pow_ne_zero 2 hmpi); linarith
        have hmr : mr = 2 * mpi * er := by
          dsimp [U, V] at hU0 hV0
          linear_combination 2 * er * hU0 + 2 * ei * hV0 - mr * he
        have hmi : mi = -2 * mpi * ei := by
          dsimp [U, V] at hU0 hV0
          linear_combination -2 * ei * hU0 + 2 * er * hV0 - mi * he
        exact ⟨he, hmr, hmi⟩
    rcases hhalf_m with ⟨he, hmr, hmi⟩
    have hYeq : Y = erAlphaY er ei Bi Br := r1_half_circle_Y_eq_erAlphaY er ei br bi Br Bi he D hP hQ
    have hDeq : D = erGammaD er ei mpi mpr := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [D, r1D, erGammaD, hmr, hmi, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
    have hTeq : (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4) = erGammaTensor er ei Bi Br mpi mpr := by
      rw [erGammaTensor, hYeq, hDeq, erDefectiveX, erAlphaY]
    rw [hTeq]
    exact er_gamma_hasRankLe_eight er ei Bi Br mpi mpr he

/-! ### Part 5: Case `|δ₁| = 1, Re m' = 0` (Alpha and Beta±) -/

private theorem r1_unit_delta_identities (er ei br bi Br Bi gr gi d1r d1i mr mi mpi : ℝ) :
    let Y := r1Y er ei br bi Br Bi gr gi
    let D := r1D d1r d1i (-d1r) d1i mr mi 0 mpi
    r1P3 Y D 0 1 1 - r1P3 Y D 0 1 (-1) =
      -24 * d1i * er * gi + 24 * d1r * er * gr - 24 * ei * mpi - 12 * gi * mi + 12 * gr * mr ∧
    (r1Q4 Y D 1 1 1 - r1Q4 Y D (-1) 1 1) - (r1Q4 Y D 1 1 (-1) - r1Q4 Y D (-1) 1 (-1)) =
      -256 * d1i * ei * gi + 256 * d1i * ei + 256 * d1r * ei * gr - 256 * d1r * er +
      256 * er * mpi + 128 * gi * mr + 128 * gr * mi - 128 * mr ∧
    r1Q4 Y D 0 1 1 + r1Q4 Y D 0 1 (-1) - 2 * r1Q4 Y D 0 1 0 - 2 * r1Q4 Y D 0 0 1 =
      -128 * d1i ^ 2 * er ^ 2 - 32 * d1i ^ 2 * gi ^ 2 + 64 * d1i * d1r * gi * gr +
      128 * d1i * ei * mr - 128 * d1i * er * mi - 64 * d1i * gr * mpi -
      128 * d1r ^ 2 * er ^ 2 - 32 * d1r ^ 2 * gr ^ 2 - 128 * d1r * ei * mi -
      128 * d1r * er * mr - 64 * d1r * gi * mpi - 32 * mi ^ 2 + 32 * mpi ^ 2 - 32 * mr ^ 2 := by
  dsimp only
  have hp021 : ∀ e ec b bc bp bpc gp gpc d1 d1c m mc mp : ℂ,
      R1P3c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 1 1 -
      R1P3c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 1 (-1) =
      6 * d1 * e * gp + 6 * d1 * ec * gp + 6 * d1c * e * gpc + 6 * d1c * ec * gpc +
      12 * e * mp - 12 * ec * mp + 6 * gp * m + 6 * gpc * mc := by
    intro e ec b bc bp bpc gp gpc d1 d1c m mc mp
    simp only [R1P3c, R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq121 : ∀ e ec b bc bp bpc gp gpc d1 d1c m mc mp : ℂ,
      (R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 1 1 1 -
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) (-1) 1 1) -
      (R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 1 1 (-1) -
       R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) (-1) 1 (-1)) =
      -64 * Complex.I * d1 * e * gp - 128 * d1 * e + 64 * Complex.I * d1 * ec * gp -
      64 * Complex.I * d1c * e * gpc + 64 * Complex.I * d1c * ec * gpc - 128 * d1c * ec -
      128 * Complex.I * e * mp - 128 * Complex.I * ec * mp - 64 * Complex.I * gp * m +
      64 * Complex.I * gpc * mc - 64 * m - 64 * mc := by
    intro e ec b bc bp bpc gp gpc d1 d1c m mc mp
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hq022 : ∀ e ec b bc bp bpc gp gpc d1 d1c m mc mp : ℂ,
      R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 1 1 +
      R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 1 (-1) -
      2 * R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 1 0 -
      2 * R1Q4c e ec b bc bp bpc gp gpc d1 d1c (-d1c) (-d1) m mc mp (-mp) 0 0 1 =
      -8 * d1 ^ 2 * gp ^ 2 - 32 * d1 * d1c * e ^ 2 - 64 * d1 * d1c * e * ec -
      32 * d1 * d1c * ec ^ 2 - 16 * d1 * d1c * gp * gpc - 64 * d1 * e * mc +
      32 * d1 * gp * mp - 8 * d1c ^ 2 * gpc ^ 2 - 64 * d1c * ec * m -
      32 * d1c * gpc * mp - 32 * m * mc - 32 * mp ^ 2 := by
    intro e ec b bc bp bpc gp gpc d1 d1c m mc mp
    simp only [R1Q4c]
    repeat rw [r1_det_Tmat_expand _ rfl rfl]
    simp only [R1Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
    ring
  have hd2_eq : (⟨-d1r, d1i⟩ : ℂ) = -⟨d1r, -d1i⟩ := Complex.ext rfl (by simp)
  have hd2c_eq : (⟨-d1r, -d1i⟩ : ℂ) = -⟨d1r, d1i⟩ := Complex.ext rfl rfl
  have hmpc_eq : (⟨0, -mpi⟩ : ℂ) = -⟨0, mpi⟩ := Complex.ext (by simp) rfl
  let Y := r1Y er ei br bi Br Bi gr gi
  let D := r1D d1r d1i (-d1r) d1i mr mi 0 mpi
  refine ⟨?_, ?_, ?_⟩
  · have h1 := r1_P3c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 1 1
    have h2 := r1_P3c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 1 (-1)
    simp only [hd2_eq, hd2c_eq, hmpc_eq, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2
    have hre := congrArg Complex.re (show _ = ((r1P3 Y D 0 1 1 - r1P3 Y D 0 1 (-1) : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, ← h1, ← h2, hp021])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  · have h1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 1 1 1
    have h2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi (-1) 1 1
    have h3 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 1 1 (-1)
    have h4 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi (-1) 1 (-1)
    simp only [hd2_eq, hd2c_eq, hmpc_eq, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2 h3 h4
    have hre := congrArg Complex.re (show _ =
        (((r1Q4 Y D 1 1 1 - r1Q4 Y D (-1) 1 1) - (r1Q4 Y D 1 1 (-1) - r1Q4 Y D (-1) 1 (-1)) : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, Complex.ofReal_sub, Complex.ofReal_sub, ← h1, ← h2, ← h3, ← h4, hq121])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  · have h1 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 1 1
    have h2 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 1 (-1)
    have h3 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 1 0
    have h4 := r1_Q4c_eq_ofReal er ei br bi Br Bi gr gi d1r d1i (-d1r) d1i mr mi 0 mpi 0 0 1
    simp only [hd2_eq, hd2c_eq, hmpc_eq, Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at h1 h2 h3 h4
    have hre := congrArg Complex.re (show _ =
        ((r1Q4 Y D 0 1 1 + r1Q4 Y D 0 1 (-1) - 2 * r1Q4 Y D 0 1 0 - 2 * r1Q4 Y D 0 0 1 : ℝ) : ℂ) by
      rw [Complex.ofReal_sub, Complex.ofReal_sub, Complex.ofReal_add, Complex.ofReal_mul,
          Complex.ofReal_mul, Complex.ofReal_ofNat, ← h1, ← h2, ← h3, ← h4, hq022])
    simp only [Complex.ofReal_re, Complex.add_re, Complex.sub_re,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith

private theorem r1_unit_delta_hasRankLe_eight
    (er ei br bi Br Bi d1r d1i mr mi mpi : ℝ) (hcirc : d1r ^ 2 + d1i ^ 2 = 1)
    (hP : ∀ s p t : ℝ, r1P3 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2))
      (r1D d1r d1i (-d1r) d1i mr mi 0 mpi) s p t = 0)
    (hQ : ∀ s p t : ℝ, r1Q4 (r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2))
      (r1D d1r d1i (-d1r) d1i mr mi 0 mpi) s p t = 0) :
    HasRankLe (![1, erDefectiveX,
      r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2),
      r1D d1r d1i (-d1r) d1i mr mi 0 mpi] : Tensor3 ℝ 4 4 4) 8 := by
  let Y := r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)
  let D := r1D d1r d1i (-d1r) d1i mr mi 0 mpi
  obtain ⟨hp021, hq121, hq022⟩ :=
    r1_unit_delta_identities er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)
      d1r d1i mr mi mpi
  have hP021_0 : -48 * d1i * ei ^ 2 * er + 48 * d1i * er ^ 3 - 12 * d1i * er + 96 * d1r * ei * er ^ 2 -
      24 * ei ^ 2 * mi + 48 * ei * er * mr - 24 * ei * mpi + 24 * er ^ 2 * mi - 6 * mi = 0 := by
    have h0 : r1P3 Y D 0 1 1 - r1P3 Y D 0 1 (-1) = 0 := by rw [hP, hP]; ring
    rw [hp021] at h0; linear_combination h0
  have hQ121_0 : -512 * d1i * ei ^ 3 + 512 * d1i * ei * er ^ 2 + 128 * d1i * ei +
      1024 * d1r * ei ^ 2 * er - 256 * d1r * er + 256 * ei ^ 2 * mr +
      512 * ei * er * mi - 256 * er ^ 2 * mr + 256 * er * mpi - 64 * mr = 0 := by
    have h0 : (r1Q4 Y D 1 1 1 - r1Q4 Y D (-1) 1 1) - (r1Q4 Y D 1 1 (-1) - r1Q4 Y D (-1) 1 (-1)) = 0 := by
      rw [hQ, hQ, hQ, hQ]; ring
    rw [hq121] at h0; linear_combination h0
  have hQ022_0 : -128 * d1i ^ 2 * ei ^ 4 + 256 * d1i ^ 2 * ei ^ 2 * er ^ 2 - 64 * d1i ^ 2 * ei ^ 2 -
      128 * d1i ^ 2 * er ^ 4 - 64 * d1i ^ 2 * er ^ 2 - 8 * d1i ^ 2 +
      512 * d1i * d1r * ei ^ 3 * er - 512 * d1i * d1r * ei * er ^ 3 + 128 * d1i * d1r * ei * er -
      256 * d1i * ei * er * mpi + 128 * d1i * ei * mr - 128 * d1i * er * mi -
      512 * d1r ^ 2 * ei ^ 2 * er ^ 2 - 128 * d1r ^ 2 * er ^ 2 -
      128 * d1r * ei ^ 2 * mpi - 128 * d1r * ei * mi + 128 * d1r * er ^ 2 * mpi -
      128 * d1r * er * mr - 32 * d1r * mpi - 32 * mi ^ 2 + 32 * mpi ^ 2 - 32 * mr ^ 2 = 0 := by
    have h0 : r1Q4 Y D 0 1 1 + r1Q4 Y D 0 1 (-1) - 2 * r1Q4 Y D 0 1 0 - 2 * r1Q4 Y D 0 0 1 = 0 := by
      rw [hQ, hQ, hQ, hQ]; ring
    rw [hq022] at h0; linear_combination h0
  by_cases he : 4 * er ^ 2 + 4 * ei ^ 2 = 1
  · -- Family (α)
    have hYeq : Y = erAlphaY er ei Bi Br := r1_half_circle_Y_eq_erAlphaY er ei br bi Br Bi he D hP hQ
    let Lm := 4 * d1r * er ^ 2 - 4 * ei * er * d1i - 2 * ei * mi + 2 * er * mr - mpi
    have he0 : 4 * er ^ 2 + 4 * ei ^ 2 - 1 = 0 := by linarith
    have hLm_ei : ei * Lm = 0 := by
      have hid : 24 * ei * Lm + (12 * d1i * er + 6 * mi) * (4 * er ^ 2 + 4 * ei ^ 2 - 1) = 0 := by
        dsimp [Lm]; linear_combination hP021_0
      rw [he0, mul_zero, add_zero] at hid; linarith
    have hLm_er : er * Lm = 0 := by
      have hid : -256 * er * Lm + (-128 * d1i * ei + 256 * d1r * er + 64 * mr) *
          (4 * er ^ 2 + 4 * ei ^ 2 - 1) = 0 := by
        dsimp [Lm]; linear_combination hQ121_0
      rw [he0, mul_zero, add_zero] at hid; linarith
    have hLm : Lm = 0 := by
      have h1 : (4 * er ^ 2 + 4 * ei ^ 2) * Lm = 0 := by
        linear_combination 4 * er * hLm_er + 4 * ei * hLm_ei
      rw [he, one_mul] at h1; exact h1
    let mur := 2 * er * mr - 2 * ei * mi
    let mui := 2 * ei * mr + 2 * er * mi
    have hmr_eq : mr = 2 * er * mur + 2 * ei * mui := by dsimp [mur, mui]; linear_combination -mr * he0
    have hmi_eq : mi = -2 * ei * mur + 2 * er * mui := by dsimp [mur, mui]; linear_combination -mi * he0
    have hmpi_eq : mpi = mur + 2 * er * (2 * er * d1r - 2 * ei * d1i) := by
      dsimp [mur, Lm] at hLm ⊢; linarith
    have hmui : mui = -erAlphaSine er ei d1r d1i := by
      have hsq0 : (mui + erAlphaSine er ei d1r d1i) ^ 2 = 0 := by
        rw [hmr_eq, hmi_eq, hmpi_eq] at hQ022_0
        have hid : 32 * (mui + erAlphaSine er ei d1r d1i) ^ 2 =
            8 * (12 * d1i ^ 2 * ei ^ 2 + 12 * d1i ^ 2 * er ^ 2 + d1i ^ 2 -
              32 * d1i * d1r * ei * er + 32 * d1r ^ 2 * er ^ 2 + 4 * d1r * mur -
              4 * mui ^ 2 - 4 * mur ^ 2) * (4 * er ^ 2 + 4 * ei ^ 2 - 1) := by
          dsimp [erAlphaSine]; linear_combination -hQ022_0
        rw [he0, mul_zero] at hid; linarith
      have := sq_eq_zero_iff.mp hsq0; linarith
    have hDeq : D = erAlphaD er ei d1r d1i mur := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [D, r1D, erAlphaD, erAlphaSine, hmr_eq, hmi_eq, hmpi_eq, hmui,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
    have hTeq : (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4) = erAlphaTensor er ei d1r d1i Bi Br mur := by
      rw [erAlphaTensor, hYeq, hDeq]
    rw [hTeq]
    exact er_alpha_hasRankLe_eight_of_planeBound
      singularThreeSpace_hasRankLe_eight_unconditional er ei d1r d1i Bi Br mur he hcirc
  · -- Family (β±)
    have h4m : 4 * er ^ 2 + 4 * ei ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr he
    have h4p_pos : 0 < 4 * er ^ 2 + 4 * ei ^ 2 + 1 := by positivity
    have h4p : 4 * er ^ 2 + 4 * ei ^ 2 + 1 ≠ 0 := h4p_pos.ne'
    have hmr_lin : (4 * er ^ 2 + 4 * ei ^ 2 + 1) * mr =
        -2 * (8 * d1r * ei ^ 2 * er + 2 * d1r * er - 4 * ei ^ 3 * d1i +
          4 * ei * er ^ 2 * d1i - ei * d1i - 2 * er * mpi) := by
      have hid : 384 * (4 * er ^ 2 + 4 * ei ^ 2 - 1) *
          ((4 * er ^ 2 + 4 * ei ^ 2 + 1) * mr +
            2 * (8 * d1r * ei ^ 2 * er + 2 * d1r * er - 4 * ei ^ 3 * d1i +
              4 * ei * er ^ 2 * d1i - ei * d1i - 2 * er * mpi)) = 0 := by
        linear_combination (512 * ei * er) * hP021_0 + (24 * ei ^ 2 - 24 * er ^ 2 + 6) * hQ121_0
      have h1 := (mul_eq_zero.mp hid).resolve_left (mul_ne_zero (by norm_num) h4m)
      linarith
    have hmi_lin : (4 * er ^ 2 + 4 * ei ^ 2 + 1) * mi =
        -2 * (8 * d1r * ei * er ^ 2 - 4 * ei ^ 2 * er * d1i + 2 * ei * mpi +
          4 * er ^ 3 * d1i + er * d1i) := by
      have hid : 384 * (4 * er ^ 2 + 4 * ei ^ 2 - 1) *
          ((4 * er ^ 2 + 4 * ei ^ 2 + 1) * mi +
            2 * (8 * d1r * ei * er ^ 2 - 4 * ei ^ 2 * er * d1i + 2 * ei * mpi +
              4 * er ^ 3 * d1i + er * d1i)) = 0 := by
        linear_combination (-256 * ei ^ 2 + 256 * er ^ 2 + 64) * hP021_0 + (48 * ei * er) * hQ121_0
      have h1 := (mul_eq_zero.mp hid).resolve_left (mul_ne_zero (by norm_num) h4m)
      linarith
    have hmr_val : mr = -2 * (8 * d1r * ei ^ 2 * er + 2 * d1r * er - 4 * ei ^ 3 * d1i +
        4 * ei * er ^ 2 * d1i - ei * d1i - 2 * er * mpi) / (4 * er ^ 2 + 4 * ei ^ 2 + 1) :=
      (eq_div_iff h4p).mpr (by linarith)
    have hmi_val : mi = -2 * (8 * d1r * ei * er ^ 2 - 4 * ei ^ 2 * er * d1i + 2 * ei * mpi +
        4 * er ^ 3 * d1i + er * d1i) / (4 * er ^ 2 + 4 * ei ^ 2 + 1) :=
      (eq_div_iff h4p).mpr (by linarith)
    let a_th := d1r * (4 * ei ^ 2 - 4 * er ^ 2 + 1) + 8 * er * ei * d1i
    have hmpi_sq : (2 * mpi - a_th) ^ 2 = (4 * er ^ 2 + 4 * ei ^ 2 + 1) ^ 2 := by
      have hmul := congrArg (fun x => x * (4 * er ^ 2 + 4 * ei ^ 2 + 1) ^ 2) hQ022_0
      rw [hmr_val, hmi_val] at hmul
      field_simp [h4p] at hmul
      have hfac : 8 * (4 * er ^ 2 + 4 * ei ^ 2 - 1) ^ 2 *
          ((2 * mpi - a_th) ^ 2 - (4 * er ^ 2 + 4 * ei ^ 2 + 1) ^ 2) = 0 := by
        have hc0 : d1r ^ 2 + d1i ^ 2 - 1 = 0 := by linarith
        dsimp [a_th]
        linear_combination hmul + 8 * (4 * er ^ 2 + 4 * ei ^ 2 - 1) ^ 2 *
          (4 * er ^ 2 + 4 * ei ^ 2 + 1) ^ 2 * hc0
      have h1 := (mul_eq_zero.mp hfac).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 h4m))
      linarith
    have hsig : ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧
        mpi = (a_th + σ * (4 * er ^ 2 + 4 * ei ^ 2 + 1)) / 2 := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp hmpi_sq with hpos | hneg
      · exact ⟨1, Or.inl rfl, by linarith⟩
      · exact ⟨-1, Or.inr rfl, by linarith⟩
    obtain ⟨σ, hσ, hmpi_eq⟩ := hsig
    have hmr_b : mr = -2 * (d1r * er - d1i * ei - σ * er) := by
      rw [hmr_val, hmpi_eq]
      dsimp [a_th]
      field_simp [h4p]
      ring
    have hmi_b : mi = -2 * (d1r * ei + d1i * er + σ * ei) := by
      rw [hmi_val, hmpi_eq]
      dsimp [a_th]
      field_simp [h4p]
      ring
    have hDeq : D = betaD σ er ei d1r d1i := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [D, r1D, betaD, hmr_b, hmi_b, hmpi_eq, a_th,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
    have hbeta : HasRankLe (betaTensor σ er ei d1r d1i Y) 8 :=
      beta_all_hasRankLe_eight σ er ei d1r d1i hσ hcirc Y
        (by simp [Y, r1Y]) (by simp [Y, r1Y]) (by simp [Y, r1Y]) (by simp [Y, r1Y])
    let C : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0]
    have hX_br : branchIVX = erDefectiveX := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    convert hasRankLe_slice_map C hbeta using 1
    funext k; fin_cases k <;>
      simp only [betaTensor, C, Fin.sum_univ_four, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        zero_smul, one_smul, add_zero, zero_add, hX_br]
    · rfl
    · exact hDeq

/-! ### Part 6: Reduction from General `rank π = 1` to Normalized `(r1Y, r1D)` -/

private theorem r1_exists_unit_rot (x y : ℝ) (hxy : x ^ 2 + y ^ 2 = 1) :
    ∃ ur ui : ℝ, ur ^ 2 + ui ^ 2 = 1 ∧
      (ur ^ 2 - ui ^ 2) * x - (2 * ur * ui) * y = 1 ∧
      (ur ^ 2 - ui ^ 2) * y + (2 * ur * ui) * x = 0 := by
  have hx1 : -1 ≤ x ∧ x ≤ 1 := by
    constructor <;> nlinarith [sq_nonneg y, sq_nonneg (x + 1), sq_nonneg (x - 1)]
  let ur := Real.sqrt ((1 + x) / 2)
  let sgn : ℝ := if 0 ≤ y then -1 else 1
  let ui := sgn * Real.sqrt ((1 - x) / 2)
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  have hur_sq : ur ^ 2 = (1 + x) / 2 := Real.sq_sqrt (by linarith)
  have hui_sq : ui ^ 2 = (1 - x) / 2 := by
    dsimp [ui]; rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt (by linarith)]
  have hprod : 2 * ur * ui = -y := by
    dsimp only [ur, ui]
    have hmul : Real.sqrt ((1 + x) / 2) * Real.sqrt ((1 - x) / 2) =
        Real.sqrt (((1 + x) / 2) * ((1 - x) / 2)) :=
      (Real.sqrt_mul (by linarith) _).symm
    have heq : ((1 + x) / 2) * ((1 - x) / 2) = (y / 2) ^ 2 := by nlinarith [hxy]
    calc
      2 * Real.sqrt ((1 + x) / 2) * (sgn * Real.sqrt ((1 - x) / 2))
          = sgn * (2 * Real.sqrt ((y / 2) ^ 2)) := by rw [← heq, ← hmul]; ring
      _ = sgn * (2 * |y / 2|) := by rw [Real.sqrt_sq_eq_abs]
      _ = sgn * |y| := by rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
      _ = -y := by
            dsimp [sgn]; split_ifs with hy
            · rw [abs_of_nonneg hy]; ring
            · rw [abs_of_neg (not_le.mp hy)]; ring
  refine ⟨ur, ui, by linarith, ?_, ?_⟩
  · rw [show (ur ^ 2 - ui ^ 2) * x - 2 * ur * ui * y = (ur ^ 2 - ui ^ 2) * x - (2 * ur * ui) * y by ring,
      hur_sq, hui_sq, hprod]; linarith
  · rw [show (ur ^ 2 - ui ^ 2) * y + 2 * ur * ui * x = (ur ^ 2 - ui ^ 2) * y + (2 * ur * ui) * x by ring,
      hur_sq, hui_sq, hprod]; ring

private theorem r1_normalized_pair_hasRankLe_eight
    (Y D : Matrix (Fin 4) (Fin 4) ℝ)
    (htrY : Y.trace = 0) (htrD : D.trace = 0)
    (horthY : (erDefectiveX * Y).trace = 0) (horthD : (erDefectiveX * D).trace = 0)
    (hYll : Y 2 0 = 1 ∧ Y 2 1 = 0 ∧ Y 3 0 = 0 ∧ Y 3 1 = -1)
    (hYep : Y 0 0 = Y 1 1 ∧ Y 0 1 + Y 1 0 = 0)
    (hDll : D 2 0 = 0 ∧ D 2 1 = 0 ∧ D 3 0 = 0 ∧ D 3 1 = 0)
    (hER : IsEverywhereRepeatedNormalized (![1, erDefectiveX, Y, D])) :
    HasRankLe (![1, erDefectiveX, Y, D]) 8 := by
  have hXtr : erDefectiveX.trace = 0 := by
    simp [erDefectiveX, Matrix.trace, Matrix.diag, Fin.sum_univ_four]
  have hXnorm : erTraceNorm erDefectiveX = 1 := by
    norm_num [erTraceNorm, erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four]
  have hDdet : ∀ r s : ℝ,
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D).det =
        (r ^ 2 + s ^ 2 + erTraceNorm D) ^ 2 := by
    intro r s
    have hmem : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D ∈
        Submodule.span ℝ (Set.range (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4)) := by
      rw [Submodule.mem_span_range_iff_exists_fun]
      refine ⟨![r, s, 0, 1], ?_⟩
      simp [Fin.sum_univ_four, add_assoc]
    rw [er_det_eq_canonicalQuadric_sq _ hER _ hmem]
    congr 1
    unfold erCanonicalQuadric erTraceNorm
    have htr_comb : (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D).trace = 4 * r := by
      simp [Matrix.trace_add, Matrix.trace_smul, hXtr, htrD]; ring
    have hsq_comb : ((r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D) *
        (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX + D)).trace =
        4 * r ^ 2 + s ^ 2 * (erDefectiveX * erDefectiveX).trace + (D * D).trace := by
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.one_mul, Matrix.mul_one, Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one,
        Fintype.card_fin, Nat.cast_ofNat, smul_eq_mul, hXtr, htrD, horthD,
        Matrix.trace_mul_comm D erDefectiveX]
      ring
    have hX2 : (erDefectiveX * erDefectiveX).trace = -4 := by
      unfold erTraceNorm at hXnorm; linarith
    rw [htr_comb, hsq_comb, hX2]; ring
  obtain ⟨hD00, hD10, hD22, hD32⟩ := r1_D_anticonformal_diag D htrD horthD hDll hDdet
  let er := Y 0 0; let ei := Y 1 0
  let br := (Y 0 2 + Y 1 3) / 2; let bi := (Y 1 2 - Y 0 3) / 2
  let Br := (Y 0 2 - Y 1 3) / 2; let Bi := (Y 0 3 + Y 1 2) / 2
  let gr := (Y 2 2 - Y 3 3) / 2; let gi := (Y 2 3 + Y 3 2) / 2
  let d1r := D 0 0; let d1i := D 0 1
  let d2r := D 2 2; let d2i := D 2 3
  let mr := (D 0 2 + D 1 3) / 2; let mi := (D 1 2 - D 0 3) / 2
  let mpr := (D 0 2 - D 1 3) / 2; let mpi := (D 0 3 + D 1 2) / 2
  have hY_eq : Y = r1Y er ei br bi Br Bi gr gi := by
    have htrY' : Y 0 0 + Y 1 1 + Y 2 2 + Y 3 3 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htrY
    have horthY' : -Y 1 0 + Y 0 1 + Y 2 0 + Y 3 1 - Y 3 2 + Y 2 3 = 0 := by
      simp only [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at horthY
      linarith
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [r1Y, er, ei, br, bi, Br, Bi, gr, gi, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hYll.1, hYll.2.1, hYll.2.2.1, hYll.2.2.2] <;>
      linarith
  have hD_eq : D = r1D d1r d1i d2r d2i mr mi mpr mpi := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [r1D, d1r, d1i, d2r, d2i, mr, mi, mpr, mpi, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hDll.1, hDll.2.1, hDll.2.2.1, hDll.2.2.2] <;>
      linarith
  have hPQ : (∀ s p t : ℝ, r1P3 Y D s p t = 0) ∧ (∀ s p t : ℝ, r1Q4 Y D s p t = 0) := by
    constructor <;> intro s p t
    · have hmem : s • erDefectiveX + p • Y + t • D ∈
          Submodule.span ℝ (Set.range (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4)) := by
        rw [Submodule.mem_span_range_iff_exists_fun]
        refine ⟨![0, s, p, t], ?_⟩; simp [Fin.sum_univ_four, add_assoc]
      have htrM : (s • erDefectiveX + p • Y + t • D).trace = 0 := by
        simp [Matrix.trace_add, Matrix.trace_smul, hXtr, htrY, htrD]
      exact (er_traceless_identities _ hER _ hmem htrM).2.1
    · have hmem : s • erDefectiveX + p • Y + t • D ∈
          Submodule.span ℝ (Set.range (![1, erDefectiveX, Y, D] : Tensor3 ℝ 4 4 4)) := by
        rw [Submodule.mem_span_range_iff_exists_fun]
        refine ⟨![0, s, p, t], ?_⟩; simp [Fin.sum_univ_four, add_assoc]
      have htrM : (s • erDefectiveX + p • Y + t • D).trace = 0 := by
        simp [Matrix.trace_add, Matrix.trace_smul, hXtr, htrY, htrD]
      have hdetM := (er_traceless_identities _ hER _ hmem htrM).2.2.1
      unfold r1Q4; dsimp only; rw [hdetM]; unfold erTraceNorm; ring
  rw [hY_eq, hD_eq] at hPQ hER ⊢
  obtain ⟨hd2r, hd2i, hgr, hgi⟩ := r1_low_order_elim er ei br bi Br Bi gr gi d1r d1i d2r d2i mr mi mpr mpi hPQ.1 hPQ.2
  rw [hd2r, hd2i, hgr, hgi] at hPQ ⊢
  by_cases hd1 : d1r = 0 ∧ d1i = 0
  · rcases hd1 with ⟨hd1r0, hd1i0⟩
    rw [hd1r0, hd1i0, neg_zero] at hPQ ⊢
    exact r1_delta0_hasRankLe_eight er ei br bi Br Bi mr mi mpr mpi hPQ.1 hPQ.2
  · -- Rescale D so |δ₁| = 1, then gauge-fix Re m' = 0
    have hnorm_pos : 0 < d1r ^ 2 + d1i ^ 2 := by
      by_contra! hle
      have hd1r0 : d1r ^ 2 = 0 := by nlinarith only [hle, sq_nonneg d1r, sq_nonneg d1i]
      have hd1i0 : d1i ^ 2 = 0 := by nlinarith only [hle, sq_nonneg d1r, sq_nonneg d1i]
      exact hd1 ⟨sq_eq_zero_iff.mp hd1r0, sq_eq_zero_iff.mp hd1i0⟩
    let ρ := Real.sqrt (d1r ^ 2 + d1i ^ 2)
    have hρ_pos : 0 < ρ := Real.sqrt_pos.mpr hnorm_pos
    have hρ_sq : ρ ^ 2 = d1r ^ 2 + d1i ^ 2 := Real.sq_sqrt hnorm_pos.le
    let ct := d1r / ρ; let st := d1i / ρ
    let mr' := mr / ρ; let mi' := mi / ρ; let mpr' := mpr / ρ; let mpi' := mpi / ρ
    have hcirc : ct ^ 2 + st ^ 2 = 1 := by
      dsimp [ct, st]; rw [div_pow, div_pow, ← add_div, hρ_sq, div_self hnorm_pos.ne']
    let Y₀ := r1Y er ei br bi Br Bi (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2)
    let D₀ := r1D d1r d1i (-d1r) d1i mr mi mpr mpi
    let D₁ := r1D ct st (-ct) st mr' mi' mpr' mpi'
    have hD₁_eq : D₁ = ρ⁻¹ • D₀ := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [D₁, D₀, r1D, ct, st, mr', mi', mpr', mpi', Matrix.smul_apply, smul_eq_mul,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
    -- Apply shear gauge Q = centralizer(1, 0, mpr' * ct / 2, mpr' * st / 2) to (Y₀ - (mpr'/2) • D₁, D₁)
    let lam := -mpr' / 2
    let Q := r1Centralizer 1 0 (-lam * ct) (-lam * st)
    have hQdet : Q.det = 1 := by rw [r1Centralizer_det]; norm_num
    have hQinv : Q⁻¹ = r1Centralizer 1 0 (lam * ct) (lam * st) := by
      apply Matrix.inv_eq_right_inv
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [Q, r1Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
    let Y₂ := Q * (Y₀ + lam • D₁) * Q⁻¹
    let D₂ := Q * D₁ * Q⁻¹
    have hD₂_eq : D₂ = r1D ct st (-ct) st mr' mi' 0 mpi' := by
      dsimp only [D₂]; rw [hQinv]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [Q, r1Centralizer, D₁, r1D, Matrix.mul_apply, Fin.sum_univ_four, lam,
          Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
          mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero] <;>
        first | (ring; done) | (linear_combination -mpr' * hcirc) | (linear_combination mpr' * hcirc)
    have hY₂_eq : Y₂ = r1Y er ei ((Y₂ 0 2 + Y₂ 1 3) / 2) ((Y₂ 1 2 - Y₂ 0 3) / 2)
        ((Y₂ 0 2 - Y₂ 1 3) / 2) ((Y₂ 0 3 + Y₂ 1 2) / 2)
        (4 * er * ei) (1 / 2 - 2 * er ^ 2 + 2 * ei ^ 2) := by
      have hQ_Y2 (i j : Fin 4) : Y₂ i j = (Q * (Y₀ + lam • D₁) * r1Centralizer 1 0 (lam * ct) (lam * st)) i j := by
        dsimp [Y₂]; rw [hQinv]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp only [r1Y, hQ_Y2, Q, r1Centralizer, Y₀, D₁, r1D, Matrix.mul_apply,
          Fin.sum_univ_four, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
          Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
          mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero] <;>
        ring
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, lam * ρ⁻¹; 0, 0, 0, ρ⁻¹]
    have hRdet : R.det ≠ 0 := by
      have hd : R.det = ρ⁻¹ := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact inv_ne_zero hρ_pos.ne'
    have heq2 : R1TensorEquiv (![1, erDefectiveX, Y₂, D₂]) (![1, erDefectiveX, Y₀, D₀]) := by
      refine ⟨Q, R, by rw [hQdet]; norm_num, hRdet, fun k => ?_⟩
      fin_cases k
      · simp [R, Fin.sum_univ_four, Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr (by rw [hQdet]; norm_num))]
      · have hQX : Q * erDefectiveX * Q⁻¹ = erDefectiveX :=
          r1Centralizer_conj_X 1 0 (-lam * ct) (-lam * st) (by norm_num)
        simp [R, Fin.sum_univ_four, hQX]
      · simp [R, Fin.sum_univ_four, Y₂, hD₁_eq, smul_smul]
      · simp [R, Fin.sum_univ_four, D₂, hD₁_eq]
    have hER2 : IsEverywhereRepeatedNormalized (![1, erDefectiveX, Y₂, D₂]) :=
      er_of_r1TensorEquiv heq2 (Submodule.subset_span ⟨0, rfl⟩)
        (by simpa [Y₀, D₀, hd2r, hd2i, hgr, hgi] using hER)
    have hPQ2 : (∀ s p t : ℝ, r1P3 Y₂ D₂ s p t = 0) ∧ (∀ s p t : ℝ, r1Q4 Y₂ D₂ s p t = 0) := by
      have hY₂tr : Y₂.trace = 0 := by
        rw [hY₂_eq]; simp [r1Y, Matrix.trace, Matrix.diag, Fin.sum_univ_four]
      have hD₂tr : D₂.trace = 0 := by
        rw [hD₂_eq]; simp [r1D, Matrix.trace, Matrix.diag, Fin.sum_univ_four]
      constructor <;> intro s p t
      · have hmem : s • erDefectiveX + p • Y₂ + t • D₂ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, Y₂, D₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, s, p, t], ?_⟩; simp [Fin.sum_univ_four, add_assoc]
        have htrM : (s • erDefectiveX + p • Y₂ + t • D₂).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hY₂tr, hD₂tr]
        exact (er_traceless_identities _ hER2 _ hmem htrM).2.1
      · have hmem : s • erDefectiveX + p • Y₂ + t • D₂ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, Y₂, D₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, s, p, t], ?_⟩; simp [Fin.sum_univ_four, add_assoc]
        have htrM : (s • erDefectiveX + p • Y₂ + t • D₂).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hY₂tr, hD₂tr]
        have hdetM := (er_traceless_identities _ hER2 _ hmem htrM).2.2.1
        unfold r1Q4; dsimp only; rw [hdetM]; unfold erTraceNorm; ring
    have hr2 : HasRankLe (![1, erDefectiveX, Y₂, D₂] : Tensor3 ℝ 4 4 4) 8 := by
      rw [hY₂_eq, hD₂_eq] at hPQ2 ⊢
      exact r1_unit_delta_hasRankLe_eight er ei _ _ _ _ ct st mr' mi' mpi' hcirc hPQ2.1 hPQ2.2
    exact hasRankLe_of_r1TensorEquiv (r1TensorEquiv_symm heq2) hr2

/-! ### Part 7: Public Entry Theorem for `rank π = 1` -/

/-- **Unconditional `rank π = 1` Closure for Normalized ER 4-Spaces:**
every normalized everywhere-repeated 4-space `span(1, erDefectiveX, U₁, U₂)` whose
lower-left anticonformal map on `span(U₁, U₂)` has rank 1 has real tensor rank at most 8. -/
public theorem er_defective_rankOnePi_hasRankLe_eight
    (U₁ U₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : U₁.trace = 0) (htr2 : U₂.trace = 0)
    (horth1 : (erDefectiveX * U₁).trace = 0) (horth2 : (erDefectiveX * U₂).trace = 0)
    (hll1 : U₁ 2 1 = U₁ 3 0 ∧ U₁ 2 0 + U₁ 3 1 = 0)
    (hll2 : U₂ 2 1 = U₂ 3 0 ∧ U₂ 2 0 + U₂ 3 1 = 0)
    (hdet0 : U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0 = 0)
    (hnz : U₁ 2 0 ≠ 0 ∨ U₁ 2 1 ≠ 0 ∨ U₂ 2 0 ≠ 0 ∨ U₂ 2 1 ≠ 0)
    (hER : IsEverywhereRepeatedNormalized (![1, erDefectiveX, U₁, U₂])) :
    HasRankLe (![1, erDefectiveX, U₁, U₂]) 8 := by
  -- Step 1: Basis change on (U₁, U₂) to (V, D₀) with (V₂₁) unit-norm and (D₀)₂₁ = 0
  have hex_VD : ∃ (a b c d : ℝ), a * d - b * c ≠ 0 ∧
      let V := a • U₁ + b • U₂
      let D₀ := c • U₁ + d • U₂
      V 2 0 ^ 2 + V 2 1 ^ 2 = 1 ∧ D₀ 2 0 = 0 ∧ D₀ 2 1 = 0 := by
    by_cases h1 : U₁ 2 0 ≠ 0 ∨ U₁ 2 1 ≠ 0
    · have hn : 0 < U₁ 2 0 ^ 2 + U₁ 2 1 ^ 2 := by
        rcases h1 with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (U₁ 2 0), sq_nonneg (U₁ 2 1)]
      let r := Real.sqrt (U₁ 2 0 ^ 2 + U₁ 2 1 ^ 2)
      have hr : 0 < r := Real.sqrt_pos.mpr hn
      have hr2 : r ^ 2 = U₁ 2 0 ^ 2 + U₁ 2 1 ^ 2 := Real.sq_sqrt hn.le
      let k := (U₁ 2 0 * U₂ 2 0 + U₁ 2 1 * U₂ 2 1) / (U₁ 2 0 ^ 2 + U₁ 2 1 ^ 2)
      refine ⟨r⁻¹, 0, -k, 1, by simp [hr.ne'], ?_, ?_, ?_⟩
      · simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, zero_mul, add_zero]
        rw [mul_pow, mul_pow, ← mul_add, inv_pow, hr2, inv_mul_cancel₀ hn.ne']
      · simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, k]
        field_simp [hn.ne']; linear_combination -U₁ 2 1 * hdet0
      · simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, k]
        field_simp [hn.ne']; linear_combination U₁ 2 0 * hdet0
    · push Not at h1
      have h2 : U₂ 2 0 ≠ 0 ∨ U₂ 2 1 ≠ 0 := by tauto
      have hn : 0 < U₂ 2 0 ^ 2 + U₂ 2 1 ^ 2 := by
        rcases h2 with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (U₂ 2 0), sq_nonneg (U₂ 2 1)]
      let r := Real.sqrt (U₂ 2 0 ^ 2 + U₂ 2 1 ^ 2)
      have hr : 0 < r := Real.sqrt_pos.mpr hn
      have hr2 : r ^ 2 = U₂ 2 0 ^ 2 + U₂ 2 1 ^ 2 := Real.sq_sqrt hn.le
      refine ⟨0, r⁻¹, 1, 0, by simp [hr.ne'], ?_, ?_, ?_⟩
      · simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, zero_mul, zero_add]
        rw [mul_pow, mul_pow, ← mul_add, inv_pow, hr2, inv_mul_cancel₀ hn.ne']
      · simp [h1.1]
      · simp [h1.2]
  obtain ⟨a, b, c, d, habcd, hVnorm, hD0_20, hD0_21⟩ := hex_VD
  let V := a • U₁ + b • U₂
  let D₀ := c • U₁ + d • U₂
  have hV_ll : V 2 1 = V 3 0 ∧ V 2 0 + V 3 1 = 0 := by
    constructor
    · simp only [V, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hll1.1, hll2.1]
    · simp only [V, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      linear_combination a * hll1.2 + b * hll2.2
  have hD0_ll : D₀ 2 0 = 0 ∧ D₀ 2 1 = 0 ∧ D₀ 3 0 = 0 ∧ D₀ 3 1 = 0 := by
    refine ⟨hD0_20, hD0_21, ?_, ?_⟩
    · have : D₀ 3 0 = D₀ 2 1 := by simp [D₀, hll1.1, hll2.1]
      rw [this]; exact hD0_21
    · have : D₀ 2 0 + D₀ 3 1 = 0 := by
        simp only [D₀, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
        linear_combination c * hll1.2 + d * hll2.2
      linarith
  have heq1 : R1TensorEquiv (![1, erDefectiveX, V, D₀]) (![1, erDefectiveX, U₁, U₂]) := by
    let R : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, a, b; 0, 0, c, d]
    have hR : R.det ≠ 0 := by
      have hd : R.det = a * d - b * c := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact habcd
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k <;> simp [R, Fin.sum_univ_four, V, D₀]
  -- Step 2: Rotate V₂₁ to K via Q₁ = centralizer(ur, ui, 0, 0)
  obtain ⟨ur, ui, hu, hrot1, hrot2⟩ := r1_exists_unit_rot (V 2 0) (V 2 1) hVnorm
  let Q₁ := r1Centralizer ur ui 0 0
  have hQ₁det : Q₁.det = 1 := by rw [r1Centralizer_det, hu]; norm_num
  have hQ₁inv : Q₁⁻¹ = r1Centralizer ur (-ui) 0 0 := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Q₁, r1Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;>
      first | linear_combination hu | ring
  let V₁ := Q₁ * V * Q₁⁻¹
  let D₁ := Q₁ * D₀ * Q₁⁻¹
  have hV₁_ll : V₁ 2 0 = 1 ∧ V₁ 2 1 = 0 ∧ V₁ 3 0 = 0 ∧ V₁ 3 1 = -1 := by
    have hV30 : V 3 0 = V 2 1 := hV_ll.1.symm
    have hV31 : V 3 1 = -V 2 0 := by linarith [hV_ll.2]
    dsimp only [V₁]; rw [hQ₁inv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q₁, r1Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, hV30, hV31] <;>
      first | linear_combination hrot1 | linear_combination hrot2 | linear_combination -hrot1
  have hD₁_ll : D₁ 2 0 = 0 ∧ D₁ 2 1 = 0 ∧ D₁ 3 0 = 0 ∧ D₁ 3 1 = 0 := by
    dsimp only [D₁]; rw [hQ₁inv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q₁, r1Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hD0_ll.1, hD0_ll.2.1, hD0_ll.2.2.1, hD0_ll.2.2.2, mul_zero, zero_mul, add_zero, zero_add]
  -- Step 3: Shear away e' of V₁ via Q₂ = centralizer(1, 0, -(V₁ 0 0 - V₁ 1 1)/2, -(V₁ 0 1 + V₁ 1 0)/2)
  let sbr := -(V₁ 0 0 - V₁ 1 1) / 2
  let sbi := -(V₁ 0 1 + V₁ 1 0) / 2
  let Q₂ := r1Centralizer 1 0 sbr sbi
  have hQ₂det : Q₂.det = 1 := by rw [r1Centralizer_det]; norm_num
  have hQ₂inv : Q₂⁻¹ = r1Centralizer 1 0 (-sbr) (-sbi) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Q₂, r1Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
  let Y := Q₂ * V₁ * Q₂⁻¹
  let D := Q₂ * D₁ * Q₂⁻¹
  have hY_ll : Y 2 0 = 1 ∧ Y 2 1 = 0 ∧ Y 3 0 = 0 ∧ Y 3 1 = -1 := by
    dsimp only [Y]; rw [hQ₂inv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q₂, r1Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hV₁_ll.1, hV₁_ll.2.1, hV₁_ll.2.2.1, hV₁_ll.2.2.2,
        mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero]
  have hY_ep : Y 0 0 = Y 1 1 ∧ Y 0 1 + Y 1 0 = 0 := by
    dsimp only [Y]; rw [hQ₂inv]
    constructor <;>
      (simp only [Q₂, r1Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hV₁_ll.1, hV₁_ll.2.1, hV₁_ll.2.2.1, hV₁_ll.2.2.2, sbr, sbi]; ring)
  have hD_ll : D 2 0 = 0 ∧ D 2 1 = 0 ∧ D 3 0 = 0 ∧ D 3 1 = 0 := by
    dsimp only [D]; rw [hQ₂inv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q₂, r1Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hD₁_ll.1, hD₁_ll.2.1, hD₁_ll.2.2.1, hD₁_ll.2.2.2, mul_zero, zero_mul, add_zero, zero_add]
  have heq2 : R1TensorEquiv (![1, erDefectiveX, V₁, D₁]) (![1, erDefectiveX, V, D₀]) := by
    refine ⟨Q₁, 1, by rw [hQ₁det]; norm_num, by simp, fun k => ?_⟩
    fin_cases k
    · simp [Matrix.one_apply, Matrix.mul_nonsing_inv Q₁ (isUnit_iff_ne_zero.mpr (by rw [hQ₁det]; norm_num))]
    · simpa [Matrix.one_apply] using (r1Centralizer_conj_X ur ui 0 0 (by linarith)).symm
    · simp [Matrix.one_apply, V₁]
    · simp [Matrix.one_apply, D₁]
  have heq3 : R1TensorEquiv (![1, erDefectiveX, Y, D]) (![1, erDefectiveX, V₁, D₁]) := by
    refine ⟨Q₂, 1, by rw [hQ₂det]; norm_num, by simp, fun k => ?_⟩
    fin_cases k
    · simp [Matrix.one_apply, Matrix.mul_nonsing_inv Q₂ (isUnit_iff_ne_zero.mpr (by rw [hQ₂det]; norm_num))]
    · simpa [Matrix.one_apply] using (r1Centralizer_conj_X 1 0 sbr sbi (by norm_num)).symm
    · simp [Matrix.one_apply, Y]
    · simp [Matrix.one_apply, D]
  have heq_tot : R1TensorEquiv (![1, erDefectiveX, Y, D]) (![1, erDefectiveX, U₁, U₂]) :=
    r1TensorEquiv_trans heq3 (r1TensorEquiv_trans heq2 heq1)
  have hER_YD : IsEverywhereRepeatedNormalized (![1, erDefectiveX, Y, D]) :=
    er_of_r1TensorEquiv heq_tot (Submodule.subset_span ⟨0, rfl⟩) hER
  have hconj_tr (P M : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0) : (P * M * P⁻¹).trace = M.trace := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
  have hconj_orth (P M : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0)
      (hPX : P * erDefectiveX * P⁻¹ = erDefectiveX) (hm : (erDefectiveX * M).trace = 0) :
      (erDefectiveX * (P * M * P⁻¹)).trace = 0 := by
    rw [← hPX]
    have hmul : (P * erDefectiveX * P⁻¹) * (P * M * P⁻¹) = P * (erDefectiveX * M) * P⁻¹ := by
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc P⁻¹ P, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
    rw [hmul, hconj_tr P _ hP, hm]
  have hQ₁ne : Q₁.det ≠ 0 := by rw [hQ₁det]; norm_num
  have hQ₂ne : Q₂.det ≠ 0 := by rw [hQ₂det]; norm_num
  have hQ₁X : Q₁ * erDefectiveX * Q₁⁻¹ = erDefectiveX := r1Centralizer_conj_X ur ui 0 0 (by linarith)
  have hQ₂X : Q₂ * erDefectiveX * Q₂⁻¹ = erDefectiveX := r1Centralizer_conj_X 1 0 sbr sbi (by norm_num)
  have hVtr : V.trace = 0 := by simp [V, Matrix.trace_add, Matrix.trace_smul, htr1, htr2]
  have hD0tr : D₀.trace = 0 := by simp [D₀, Matrix.trace_add, Matrix.trace_smul, htr1, htr2]
  have hVorth : (erDefectiveX * V).trace = 0 := by
    simp [V, Matrix.mul_add, Matrix.trace_add, Matrix.trace_smul, horth1, horth2]
  have hD0orth : (erDefectiveX * D₀).trace = 0 := by
    simp [D₀, Matrix.mul_add, Matrix.trace_add, Matrix.trace_smul, horth1, horth2]
  have hYtr : Y.trace = 0 := by
    dsimp only [Y, V₁]; rw [hconj_tr Q₂ _ hQ₂ne, hconj_tr Q₁ _ hQ₁ne, hVtr]
  have hDtr : D.trace = 0 := by
    dsimp only [D, D₁]; rw [hconj_tr Q₂ _ hQ₂ne, hconj_tr Q₁ _ hQ₁ne, hD0tr]
  have hYorth : (erDefectiveX * Y).trace = 0 :=
    hconj_orth Q₂ V₁ hQ₂ne hQ₂X (hconj_orth Q₁ V hQ₁ne hQ₁X hVorth)
  have hDorth : (erDefectiveX * D).trace = 0 :=
    hconj_orth Q₂ D₁ hQ₂ne hQ₂X (hconj_orth Q₁ D₀ hQ₁ne hQ₁X hD0orth)
  exact hasRankLe_of_r1TensorEquiv (r1TensorEquiv_symm heq_tot)
    (r1_normalized_pair_hasRankLe_eight Y D hYtr hDtr hYorth hDorth hY_ll hY_ep hD_ll hER_YD)

end Maxrank444.Real
