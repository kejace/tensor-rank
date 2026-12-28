module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.ERNormalizedClassification
import Maxrank444.Real.ERNormalizedRankOnePi
import Maxrank444.Real.ERNormalizedRankTwoPi
import Maxrank444.Real.EverywhereRepeated31Rank8
import Maxrank444.Real.QuadraticIdentityERComplete
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Complete Unconditional Classification & Rank-8 Bound for Normalized ER 4-Spaces

Proves unconditionally that every normalized everywhere-repeated 4-space
`T : Tensor3 ℝ 4 4 4` (`IsEverywhereRepeatedNormalized T`) has real tensor rank
at most 8, discharging the `hER` obligation of
`SemidefiniteFourSpaceDispatch.semidefinite_fourSpace_hasRankLe_eight_of_closures`.

## Architecture
1. **Traceless basis normalization:** Replace one slice by `1` and subtract traces to
   obtain a slice-equivalent basis `![1, X₁, X₂, X₃]` with `X_i.trace = 0`.
2. **Positive-norm reduction:** If `erTraceNorm ≤ 0` everywhere on `E = span(X₁, X₂, X₃)`,
   either `erTraceNorm ≡ 0` (`er_zero_traceNorm_hasRankLe_eight`), or pick `G ∈ E` with
   `erTraceNorm G < 0` and orthogonal complement `span(H₁, H₂)` (`(G * H_i).trace = 0`):
   - If `erTraceNorm ≡ 0` on `span(H₁, H₂)`, `det(r•1 + s•G + u•H₁ + v•H₂) = (r² - n₀ s²)²`
     vanishes on a hyperplane (`singular_hyperplane_hasRankLe_eight`).
   - Otherwise pick `H ∈ span(H₁, H₂)` with `erTraceNorm H < 0`; left multiplication by
     `G⁻¹` produces a normalized ER 4-space containing `Z = G⁻¹ * H` with `Z.trace = 0`
     and `0 < erTraceNorm Z = (-erTraceNorm H) / (-erTraceNorm G)`.
3. **Positive-norm defective dispatch:**
   - If `erSquareResidual ≡ 0` on `E` → `quadraticIdentity_er_hasRankLe_eight`.
   - Otherwise `er_exists_positive_defective_in_submodule` +
     `er_positive_defective_slice_normalization` conjugates to `![1, erDefectiveX, U₁, U₂]`,
     and splits on the rank of the lower-left anticonformal projection `π`:
     - `rank π = 0` → `er_rho0_invariantTwoPlane_hasRankLe_eight`,
     - `rank π = 1` → `er_defective_rankOnePi_hasRankLe_eight`,
     - `rank π = 2` → `er_defective_rankTwoPi_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial

set_option maxHeartbeats 2400000

/-! ### Part 1: Tensor Equivalence and Elementary Helpers -/

private def ERTensorEquiv (T₁ T₂ : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ P R : Matrix (Fin 4) (Fin 4) ℝ,
    P.det ≠ 0 ∧ R.det ≠ 0 ∧
    ∀ k : Fin 4, T₁ k = P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹

private theorem er_mat_mul_inv_rev {P₁ P₂ : Matrix (Fin 4) (Fin 4) ℝ}
    (h₁ : P₁.det ≠ 0) (h₂ : P₂.det ≠ 0) :
    (P₁ * P₂)⁻¹ = P₂⁻¹ * P₁⁻¹ := by
  apply Matrix.inv_eq_right_inv
  calc
    (P₁ * P₂) * (P₂⁻¹ * P₁⁻¹) = P₁ * (P₂ * P₂⁻¹) * P₁⁻¹ := by simp only [Matrix.mul_assoc]
    _ = P₁ * 1 * P₁⁻¹ := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₂)]
    _ = 1 := by rw [Matrix.mul_one, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₁)]

private theorem erTensorEquiv_trans {T₁ T₂ T₃ : Tensor3 ℝ 4 4 4}
    (h₁₂ : ERTensorEquiv T₁ T₂) (h₂₃ : ERTensorEquiv T₂ T₃) : ERTensorEquiv T₁ T₃ := by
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
  rw [hsum, er_mat_mul_inv_rev hP₁ hP₂]
  simp only [Matrix.mul_assoc]

private theorem erTensorEquiv_symm {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (h : ERTensorEquiv T₁ T₂) : ERTensorEquiv T₂ T₁ := by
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

private theorem hasRankLe_of_erTensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4} {r : ℕ}
    (heq : ERTensorEquiv T₁ T₂) (hr : HasRankLe T₂ r) : HasRankLe T₁ r := by
  rcases heq with ⟨P, R, _, _, hT⟩
  have h1 := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P (hasRankLe_slice_map R hr))
  convert h1 using 1
  ext k i j
  exact congrFun (congrFun (hT k) i) j

private theorem er_of_erTensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (heq : ERTensorEquiv T₁ T₂)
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

private theorem er_extend_basis_fin3 (x₀ y₀ z₀ : ℝ) (hne : x₀ ≠ 0 ∨ y₀ ≠ 0 ∨ z₀ ≠ 0) :
    ∃ A : Matrix (Fin 3) (Fin 3) ℝ, A.det ≠ 0 ∧ A 0 0 = x₀ ∧ A 0 1 = y₀ ∧ A 0 2 = z₀ := by
  by_cases hx : x₀ ≠ 0
  · refine ⟨!![x₀, y₀, z₀; 0, 1, 0; 0, 0, 1], ?_, rfl, rfl, rfl⟩
    simp [Matrix.det_fin_three, hx]
  · by_cases hy : y₀ ≠ 0
    · refine ⟨!![x₀, y₀, z₀; 1, 0, 0; 0, 0, 1], ?_, rfl, rfl, rfl⟩
      simp [Matrix.det_fin_three, hy]
    · have hz : z₀ ≠ 0 := by tauto
      refine ⟨!![x₀, y₀, z₀; 1, 0, 0; 0, 1, 0], ?_, rfl, rfl, rfl⟩
      simp [Matrix.det_fin_three, hz]

private theorem er_eval_charpoly_newton (X : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    X.charpoly.eval t =
      t ^ 4 - X.trace * t ^ 3 +
      ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
      ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
      X.det := by
  rw [Matrix.eval_charpoly, Matrix.det_succ_row_zero, Matrix.det_succ_row_zero]
  simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.sub_apply,
    Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
  ring

private theorem erTraceNorm_add (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    erTraceNorm (X + Y) = erTraceNorm X - (X * Y).trace / 2 + erTraceNorm Y := by
  unfold erTraceNorm
  rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add,
    Matrix.trace_add, Matrix.trace_add, Matrix.trace_add, Matrix.trace_mul_comm Y X]
  ring

private theorem er_defective_orthog_lower_left
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (htr : Y.trace = 0) (horth : (erDefectiveX * Y).trace = 0)
    (htr3 : ∀ s : ℝ, ((s • erDefectiveX + Y) * (s • erDefectiveX + Y) * (s • erDefectiveX + Y)).trace = 0)
    (hdet : ∀ s : ℝ, (s • erDefectiveX + Y).det = (erTraceNorm (s • erDefectiveX + Y)) ^ 2) :
    Y 2 1 = Y 3 0 ∧ Y 2 0 + Y 3 1 = 0 := by
  have h1 := htr3 1; have hm1 := htr3 (-1); have h0 := htr3 0
  have htr_M2Y : (erDefectiveX * erDefectiveX * Y).trace = 0 := by
    have hexp (s : ℝ) :
        ((s • erDefectiveX + Y) * (s • erDefectiveX + Y) * (s • erDefectiveX + Y)).trace =
          s ^ 3 * (erDefectiveX * erDefectiveX * erDefectiveX).trace +
          3 * s ^ 2 * (erDefectiveX * erDefectiveX * Y).trace +
          3 * s * (erDefectiveX * Y * Y).trace +
          (Y * Y * Y).trace := by
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.trace_add, Matrix.trace_smul, smul_eq_mul]
      have hc1 : (erDefectiveX * Y * erDefectiveX).trace = (erDefectiveX * erDefectiveX * Y).trace := by
        rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
      have hc2 : (Y * erDefectiveX * erDefectiveX).trace = (erDefectiveX * erDefectiveX * Y).trace := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm]
      have hc3 : (Y * erDefectiveX * Y).trace = (erDefectiveX * Y * Y).trace := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm, Matrix.mul_assoc]
      have hc4 : (Y * Y * erDefectiveX).trace = (erDefectiveX * Y * Y).trace := by
        rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
      rw [hc1, hc2, hc3, hc4]; ring
    rw [hexp 1] at h1; rw [hexp (-1)] at hm1; rw [hexp 0] at h0
    linarith
  have h21_30 : Y 2 1 = Y 3 0 := by
    have hcalc : (erDefectiveX * erDefectiveX * Y).trace + Y.trace = 2 * Y 2 1 - 2 * Y 3 0 := by
      simp [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four]
      ring
    linarith
  have hnorm_s (s : ℝ) : erTraceNorm (s • erDefectiveX + Y) = s ^ 2 + erTraceNorm Y := by
    rw [erTraceNorm_add, erTraceNorm_smul]
    have hm : erTraceNorm erDefectiveX = 1 := by
      norm_num [erTraceNorm, erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four]
    have hb : (s • erDefectiveX * Y).trace = 0 := by
      rw [Matrix.smul_mul, Matrix.trace_smul, horth, smul_zero]
    rw [hm, hb]; ring
  have hdet_poly (s : ℝ) :
      (s • erDefectiveX + Y).det =
        s ^ 4 + (2 * (Y 2 0 + Y 3 1) - (erDefectiveX * Y).trace) * s ^ 3 +
        (((1 : ℝ) • erDefectiveX + Y).det + ((-1 : ℝ) • erDefectiveX + Y).det - 2 - 2 * Y.det) / 2 * s ^ 2 +
        (((1 : ℝ) • erDefectiveX + Y).det - ((-1 : ℝ) • erDefectiveX + Y).det -
          2 * (2 * (Y 2 0 + Y 3 1) - (erDefectiveX * Y).trace)) / 2 * s + Y.det := by
    have hcoeff3 : ∀ t : ℝ,
        (t • erDefectiveX + Y).det - (((1 : ℝ) • erDefectiveX + Y).det + ((-1 : ℝ) • erDefectiveX + Y).det) / 2 * t ^ 2 -
        (((1 : ℝ) • erDefectiveX + Y).det - ((-1 : ℝ) • erDefectiveX + Y).det) / 2 * t +
        (t ^ 2 - 1) * Y.det - (t ^ 4 - t ^ 2) =
        (t ^ 3 - t) * (2 * (Y 2 0 + Y 3 1) - (erDefectiveX * Y).trace) := by
      intro t
      rw [Matrix.det_succ_row_zero, Matrix.det_succ_row_zero, Matrix.det_succ_row_zero,
        Matrix.det_succ_row_zero]
      simp [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
        Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
      ring
    linarith [hcoeff3 s]
  have hd2 := hdet 2; have hd1 := hdet 1; have hdm1 := hdet (-1); have hd0 := hdet 0
  rw [hdet_poly 2, hnorm_s 2] at hd2
  rw [hnorm_s 1] at hd1; rw [hnorm_s (-1)] at hdm1
  rw [zero_smul, zero_add] at hd0
  have hsum20 : Y 2 0 + Y 3 1 = 0 := by
    rw [hd1, hdm1, hd0, horth] at hd2
    ring_nf at hd2
    linarith
  exact ⟨h21_30, hsum20⟩

/-! ### Part 2: Traceless Basis Normalization -/

private theorem er_reduce_to_traceless_basis (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T)) :
    ∃ X₁ X₂ X₃ : Matrix (Fin 4) (Fin 4) ℝ,
      X₁.trace = 0 ∧ X₂.trace = 0 ∧ X₃.trace = 0 ∧
      ERTensorEquiv T (![1, X₁, X₂, X₃]) := by
  obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp h1
  have he₀_ne : ∃ k₀ : Fin 4, e₀ k₀ ≠ 0 := by
    by_contra! hall
    have h0 : (1 : Matrix (Fin 4) (Fin 4) ℝ) = 0 := by
      rw [← he₀]; simp [hall]
    exact one_ne_zero h0
  obtain ⟨k₀, hk₀⟩ := he₀_ne
  -- Swap k₀ to index 0, then replace index 0 by 1 = ∑ k, e₀ k • T k
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 k₀
  let T₁ : Tensor3 ℝ 4 4 4 := fun k => T (σ k)
  let c : Fin 4 → ℝ := fun k => e₀ (σ k)
  have hc0 : c 0 ≠ 0 := by simpa [c, σ] using hk₀
  have hc_sum : ∑ k : Fin 4, c k • T₁ k = 1 := by
    dsimp only [c, T₁]
    rw [Equiv.sum_comp σ (fun k => e₀ k • T k)]
    exact he₀
  have heq_swap : ERTensorEquiv T T₁ := by
    let R : Matrix (Fin 4) (Fin 4) ℝ := fun i j => if σ j = i then 1 else 0
    have hR : R.det ≠ 0 := by
      have hRR : R * R = 1 := by
        ext i j
        rw [Matrix.mul_apply, Matrix.one_apply]
        simp only [R, mul_ite, mul_one, mul_zero]
        have hsum : (∑ x : Fin 4, if σ j = x then if σ x = i then (1 : ℝ) else 0 else 0) =
            if σ (σ j) = i then 1 else 0 := by simp
        rw [hsum, Equiv.swap_apply_self]
        by_cases h : i = j <;> simp [h, eq_comm]
      intro hz
      have h1' := congrArg Matrix.det hRR
      rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at h1'
      exact zero_ne_one h1'
    have h1inv : (1 : Matrix (Fin 4) (Fin 4) ℝ)⁻¹ = 1 :=
      Matrix.inv_eq_right_inv (Matrix.mul_one 1)
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    simp only [Matrix.one_mul, h1inv, Matrix.mul_one, R, T₁]
    have hsum : (∑ h : Fin 4, (if σ h = k then (1 : ℝ) else 0) • T (σ h)) = T (σ (σ k)) := by
      rw [Finset.sum_eq_single (σ k)]
      · simp [σ]
      · intro b _ hne
        have : σ b ≠ k := fun heq => hne (by rw [← heq, Equiv.swap_apply_self])
        simp [this]
      · simp
    rw [hsum]; simp [σ]
  let M₁ := T₁ 1; let M₂ := T₁ 2; let M₃ := T₁ 3
  let X₁ := M₁ - (M₁.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  let X₂ := M₂ - (M₂.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  let X₃ := M₃ - (M₃.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  have heq_1 : ERTensorEquiv (![1, M₁, M₂, M₃]) T₁ := by
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![c 0, c 1, c 2, c 3; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
    have hR : R.det ≠ 0 := by
      have hd : R.det = c 0 := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact hc0
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k
    · simpa [R, Fin.sum_univ_four] using hc_sum.symm
    · simp [R, Fin.sum_univ_four, M₁]
    · simp [R, Fin.sum_univ_four, M₂]
    · simp [R, Fin.sum_univ_four, M₃]
  have heq_tr : ERTensorEquiv (![1, M₁, M₂, M₃]) (![1, X₁, X₂, X₃]) := by
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0; M₁.trace / 4, 1, 0, 0; M₂.trace / 4, 0, 1, 0; M₃.trace / 4, 0, 0, 1]
    have hR : R.det ≠ 0 := by
      rw [Matrix.det_succ_row_zero]
      simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k <;> simp [R, Fin.sum_univ_four, X₁, X₂, X₃]
  refine ⟨X₁, X₂, X₃, ?_, ?_, ?_,
    erTensorEquiv_trans heq_swap (erTensorEquiv_trans (erTensorEquiv_symm heq_1) heq_tr)⟩
  · simp [X₁, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]
  · simp [X₂, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]
  · simp [X₃, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]

/-! ### Part 3: Positive-Norm Closure (Scalar-Square, `rank π = 0, 1, 2`) -/

private theorem er_positive_norm_traceless_basis_hasRankLe_eight
    (X₁ X₂ X₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : X₁.trace = 0) (htr2 : X₂.trace = 0) (htr3 : X₃.trace = 0)
    (hER : IsEverywhereRepeatedNormalized (![1, X₁, X₂, X₃]))
    (hpos : ∃ x y z : ℝ, 0 < erTraceNorm (x • X₁ + y • X₂ + z • X₃)) :
    HasRankLe (![1, X₁, X₂, X₃]) 8 := by
  by_cases hsemi : ∀ x y z : ℝ, erSquareResidual (x • X₁ + y • X₂ + z • X₃) = 0
  · apply quadraticIdentity_er_hasRankLe_eight (![X₁, X₂, X₃])
    · intro i; fin_cases i <;> assumption
    · intro v
      have hcomb : ∑ i : Fin 3, v i • (![X₁, X₂, X₃] : Fin 3 → _) i =
          v 0 • X₁ + v 1 • X₂ + v 2 • X₃ := by simp [Fin.sum_univ_three, add_assoc]
      rw [hcomb]
      refine ⟨-erTraceNorm (v 0 • X₁ + v 1 • X₂ + v 2 • X₃), ?_⟩
      have h0 := hsemi (v 0) (v 1) (v 2)
      unfold erSquareResidual at h0
      rw [pow_two] at h0
      rw [neg_smul]
      exact eq_neg_of_add_eq_zero_left h0
  · push Not at hsemi
    let E_sub : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
      Submodule.span ℝ (Set.range (![X₁, X₂, X₃] : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ))
    have hmem_E (x y z : ℝ) : x • X₁ + y • X₂ + z • X₃ ∈ E_sub := by
      rw [Submodule.mem_span_range_iff_exists_fun]
      refine ⟨![x, y, z], ?_⟩; simp [Fin.sum_univ_three, add_assoc]
    obtain ⟨Y₀, hY₀_E, hY₀_pos, hY₀_def⟩ :=
      er_exists_positive_defective_in_submodule E_sub
        (by obtain ⟨x, y, z, hp⟩ := hpos; exact ⟨_, hmem_E x y z, hp⟩)
        (by obtain ⟨x, y, z, hd⟩ := hsemi; exact ⟨_, hmem_E x y z, hd⟩)
    obtain ⟨v₀, hv₀⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hY₀_E
    have hY₀_eq : Y₀ = v₀ 0 • X₁ + v₀ 1 • X₂ + v₀ 2 • X₃ := by
      rw [← hv₀]; simp [Fin.sum_univ_three, add_assoc]
    have hY₀_span : Y₀ ∈ Submodule.span ℝ (Set.range (![1, X₁, X₂, X₃] : Tensor3 ℝ 4 4 4)) := by
      rw [Submodule.mem_span_range_iff_exists_fun]
      refine ⟨![0, v₀ 0, v₀ 1, v₀ 2], ?_⟩; simp [hY₀_eq, Fin.sum_univ_four, add_assoc]
    have hY₀_tr : Y₀.trace = 0 := by
      rw [hY₀_eq]; simp [Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3]
    obtain ⟨Y', P, hY'span, hY'tr, hY'n, -, -, hPdet, hPconj⟩ :=
      er_positive_defective_slice_normalization (![1, X₁, X₂, X₃]) hER Y₀ hY₀_span hY₀_tr
        hY₀_pos hY₀_def
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hY'span
    have hc0 : c 0 = 0 := by
      have ht := congrArg Matrix.trace hc
      simp [Fin.sum_univ_four, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hY'tr] at ht
      linarith
    have hY'_comb : Y' = c 1 • X₁ + c 2 • X₂ + c 3 • X₃ := by
      rw [← hc]; simp [Fin.sum_univ_four, hc0, add_assoc]
    have hc_ne : c 1 ≠ 0 ∨ c 2 ≠ 0 ∨ c 3 ≠ 0 := by
      by_contra! hz
      rcases hz with ⟨h1, h2, h3⟩
      rw [h1, h2, h3, zero_smul, zero_smul, zero_smul, add_zero, add_zero] at hY'_comb
      rw [hY'_comb] at hY'n
      norm_num [erTraceNorm] at hY'n
    obtain ⟨A3, hA3_det, hA00, hA01, hA02⟩ := er_extend_basis_fin3 (c 1) (c 2) (c 3) hc_ne
    let W₁' := A3 1 0 • X₁ + A3 1 1 • X₂ + A3 1 2 • X₃
    let W₂' := A3 2 0 • X₁ + A3 2 1 • X₂ + A3 2 2 • X₃
    let α₁ := -(W₁' * Y').trace / 4
    let α₂ := -(W₂' * Y').trace / 4
    let W₁ := W₁' - α₁ • Y'
    let W₂ := W₂' - α₂ • Y'
    have hY'A : A3 0 0 • X₁ + A3 0 1 • X₂ + A3 0 2 • X₃ = Y' := by
      rw [hA00, hA01, hA02, ← hY'_comb]
    have heq_base : ERTensorEquiv (![1, Y', W₁, W₂]) (![1, X₁, X₂, X₃]) := by
      let S₁ : Matrix (Fin 4) (Fin 4) ℝ :=
        !![1, 0, 0, 0;
           0, A3 0 0, A3 0 1, A3 0 2;
           0, A3 1 0, A3 1 1, A3 1 2;
           0, A3 2 0, A3 2 1, A3 2 2]
      have hS₁ : S₁.det ≠ 0 := by
        have hd : S₁.det = A3.det := by
          rw [Matrix.det_succ_row_zero]
          simp [S₁, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
        rw [hd]; exact hA3_det
      let S₂ : Matrix (Fin 4) (Fin 4) ℝ :=
        !![1, 0, 0, 0; 0, 1, 0, 0; 0, -α₁, 1, 0; 0, -α₂, 0, 1]
      have hS₂ : S₂.det ≠ 0 := by
        rw [Matrix.det_succ_row_zero]
        simp [S₂, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      have he1 : ERTensorEquiv (![1, Y', W₁', W₂']) (![1, X₁, X₂, X₃]) := by
        refine ⟨1, S₁, by simp, hS₁, fun k => ?_⟩
        fin_cases k <;> simp [S₁, Fin.sum_univ_four, hY'A, W₁', W₂']
      have he2 : ERTensorEquiv (![1, Y', W₁, W₂]) (![1, Y', W₁', W₂']) := by
        refine ⟨1, S₂, by simp, hS₂, fun k => ?_⟩
        fin_cases k <;> simp [S₂, Fin.sum_univ_four, W₁, W₂] <;> abel
      exact erTensorEquiv_trans he2 he1
    let U₁ := P⁻¹ * W₁ * P
    let U₂ := P⁻¹ * W₂ * P
    have hPinv_det : P⁻¹.det ≠ 0 := by
      rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hPdet
    have hPinv_inv : (P⁻¹)⁻¹ = P := by
      apply Matrix.inv_eq_right_inv
      exact Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet)
    have hPconj' : P⁻¹ * Y' * P = erDefectiveX := hPconj
    have heq_conj : ERTensorEquiv (![1, erDefectiveX, U₁, U₂]) (![1, Y', W₁, W₂]) := by
      refine ⟨P⁻¹, 1, hPinv_det, by simp, fun k => ?_⟩
      rw [hPinv_inv]
      fin_cases k
      · simp [Matrix.one_apply, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet)]
      · simpa [Matrix.one_apply] using hPconj'.symm
      · simp [Matrix.one_apply, U₁]
      · simp [Matrix.one_apply, U₂]
    have heq_U : ERTensorEquiv (![1, erDefectiveX, U₁, U₂]) (![1, X₁, X₂, X₃]) :=
      erTensorEquiv_trans heq_conj heq_base
    have hER_U : IsEverywhereRepeatedNormalized (![1, erDefectiveX, U₁, U₂]) :=
      er_of_erTensorEquiv heq_U (Submodule.subset_span ⟨0, rfl⟩) hER
    have hconj_tr (M : Matrix (Fin 4) (Fin 4) ℝ) : (P⁻¹ * M * P).trace = M.trace := by
      rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
        Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mul]
    have hconj_mul (M N : Matrix (Fin 4) (Fin 4) ℝ) :
        (P⁻¹ * M * P) * (P⁻¹ * N * P) = P⁻¹ * (M * N) * P := by
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc P P⁻¹, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet),
        Matrix.one_mul]
    have hW1_tr : W₁.trace = 0 := by
      simp [W₁, W₁', Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hY'tr]
    have hW2_tr : W₂.trace = 0 := by
      simp [W₂, W₂', Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hY'tr]
    have hU1_tr : U₁.trace = 0 := by dsimp [U₁]; rw [hconj_tr, hW1_tr]
    have hU2_tr : U₂.trace = 0 := by dsimp [U₂]; rw [hconj_tr, hW2_tr]
    have hY'2 : (Y' * Y').trace = -4 := by unfold erTraceNorm at hY'n; linarith
    have hU1_orth : (erDefectiveX * U₁).trace = 0 := by
      rw [← hPconj']; dsimp [U₁]; rw [hconj_mul, hconj_tr, Matrix.trace_mul_comm]
      simp [W₁, Matrix.sub_mul, Matrix.trace_sub, Matrix.trace_smul, hY'2, α₁]
    have hU2_orth : (erDefectiveX * U₂).trace = 0 := by
      rw [← hPconj']; dsimp [U₂]; rw [hconj_mul, hconj_tr, Matrix.trace_mul_comm]
      simp [W₂, Matrix.sub_mul, Matrix.trace_sub, Matrix.trace_smul, hY'2, α₂]
    have hXtr : erDefectiveX.trace = 0 := by
      simp [erDefectiveX, Matrix.trace, Matrix.diag, Fin.sum_univ_four]
    have hU1_ll : U₁ 2 1 = U₁ 3 0 ∧ U₁ 2 0 + U₁ 3 1 = 0 := by
      apply er_defective_orthog_lower_left U₁ hU1_tr hU1_orth
      · intro r
        have hmem : r • erDefectiveX + U₁ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, U₁, U₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, r, 1, 0], ?_⟩; simp [Fin.sum_univ_four]
        have htrM : (r • erDefectiveX + U₁).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hU1_tr]
        exact (er_traceless_identities _ hER_U _ hmem htrM).2.1
      · intro r
        have hmem : r • erDefectiveX + U₁ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, U₁, U₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, r, 1, 0], ?_⟩; simp [Fin.sum_univ_four]
        have htrM : (r • erDefectiveX + U₁).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hU1_tr]
        exact (er_traceless_identities _ hER_U _ hmem htrM).2.2.1
    have hU2_ll : U₂ 2 1 = U₂ 3 0 ∧ U₂ 2 0 + U₂ 3 1 = 0 := by
      apply er_defective_orthog_lower_left U₂ hU2_tr hU2_orth
      · intro r
        have hmem : r • erDefectiveX + U₂ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, U₁, U₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, r, 0, 1], ?_⟩; simp [Fin.sum_univ_four]
        have htrM : (r • erDefectiveX + U₂).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hU2_tr]
        exact (er_traceless_identities _ hER_U _ hmem htrM).2.1
      · intro r
        have hmem : r • erDefectiveX + U₂ ∈
            Submodule.span ℝ (Set.range (![1, erDefectiveX, U₁, U₂] : Tensor3 ℝ 4 4 4)) := by
          rw [Submodule.mem_span_range_iff_exists_fun]
          refine ⟨![0, r, 0, 1], ?_⟩; simp [Fin.sum_univ_four]
        have htrM : (r • erDefectiveX + U₂).trace = 0 := by
          simp [Matrix.trace_add, Matrix.trace_smul, hXtr, hU2_tr]
        exact (er_traceless_identities _ hER_U _ hmem htrM).2.2.1
    have hrank_U : HasRankLe (![1, erDefectiveX, U₁, U₂]) 8 := by
      by_cases hdet : U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0 ≠ 0
      · exact er_defective_rankTwoPi_hasRankLe_eight U₁ U₂ hU1_tr hU2_tr hU1_orth hU2_orth
          hU1_ll hU2_ll hdet hER_U
      · push Not at hdet
        by_cases hnz : U₁ 2 0 ≠ 0 ∨ U₁ 2 1 ≠ 0 ∨ U₂ 2 0 ≠ 0 ∨ U₂ 2 1 ≠ 0
        · exact er_defective_rankOnePi_hasRankLe_eight U₁ U₂ hU1_tr hU2_tr hU1_orth hU2_orth
            hU1_ll hU2_ll hdet hnz hER_U
        · push Not at hnz
          rcases hnz with ⟨h10, h11, h20, h21⟩
          apply er_rho0_invariantTwoPlane_hasRankLe_eight
          intro k i j hi hj
          fin_cases i <;> fin_cases j <;>
            first
            | omega
            | (fin_cases k <;>
                simp only [erDefectiveX, Matrix.one_apply, Fin.zero_eta, Fin.mk_one,
                  Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
                  Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
                  Matrix.cons_val_two, Matrix.cons_val_three,
                  Matrix.head_cons, Matrix.tail_cons] <;>
                linarith [h10, h11, h20, h21, hU1_ll.1, hU1_ll.2, hU2_ll.1, hU2_ll.2])
    exact hasRankLe_of_erTensorEquiv (erTensorEquiv_symm heq_U) hrank_U

/-! ### Part 4: Nonpositive-Norm Reduction (`G⁻¹ * H`) & Top-Level Theorems -/

private theorem er_traceless_basis_hasRankLe_eight
    (X₁ X₂ X₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : X₁.trace = 0) (htr2 : X₂.trace = 0) (htr3 : X₃.trace = 0)
    (hER : IsEverywhereRepeatedNormalized (![1, X₁, X₂, X₃])) :
    HasRankLe (![1, X₁, X₂, X₃]) 8 := by
  by_cases hpos : ∃ x y z : ℝ, 0 < erTraceNorm (x • X₁ + y • X₂ + z • X₃)
  · exact er_positive_norm_traceless_basis_hasRankLe_eight X₁ X₂ X₃ htr1 htr2 htr3 hER hpos
  · push Not at hpos
    by_cases hall0 : ∀ x y z : ℝ, erTraceNorm (x • X₁ + y • X₂ + z • X₃) = 0
    · apply er_zero_traceNorm_hasRankLe_eight (![1, X₁, X₂, X₃]) hER
      intro X hX hXtr
      obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hX
      have hc0 : c 0 = 0 := by
        have ht := congrArg Matrix.trace hc
        simp [Fin.sum_univ_four, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hXtr] at ht
        linarith
      have hX_eq : X = c 1 • X₁ + c 2 • X₂ + c 3 • X₃ := by
        rw [← hc]; simp [Fin.sum_univ_four, hc0, add_assoc]
      rw [hX_eq]; exact hall0 (c 1) (c 2) (c 3)
    · push Not at hall0
      obtain ⟨x₀, y₀, z₀, hG_ne⟩ := hall0
      let G := x₀ • X₁ + y₀ • X₂ + z₀ • X₃
      have hG_neg : erTraceNorm G < 0 := lt_of_le_of_ne (hpos x₀ y₀ z₀) hG_ne
      let n₀ := -erTraceNorm G
      have hn₀_pos : 0 < n₀ := by dsimp [n₀]; linarith
      have hxyz_ne : x₀ ≠ 0 ∨ y₀ ≠ 0 ∨ z₀ ≠ 0 := by
        by_contra! hz; rcases hz with ⟨rfl, rfl, rfl⟩
        simp [erTraceNorm] at hG_ne
      obtain ⟨A3, hA3_det, hA00, hA01, hA02⟩ := er_extend_basis_fin3 x₀ y₀ z₀ hxyz_ne
      let H₁' := A3 1 0 • X₁ + A3 1 1 • X₂ + A3 1 2 • X₃
      let H₂' := A3 2 0 • X₁ + A3 2 1 • X₂ + A3 2 2 • X₃
      let β₁ := -(H₁' * G).trace / (4 * erTraceNorm G)
      let β₂ := -(H₂' * G).trace / (4 * erTraceNorm G)
      let H₁ := H₁' - β₁ • G
      let H₂ := H₂' - β₂ • G
      have hGA : A3 0 0 • X₁ + A3 0 1 • X₂ + A3 0 2 • X₃ = G := by
        rw [hA00, hA01, hA02]
      have heq_GH : ERTensorEquiv (![1, G, H₁, H₂]) (![1, X₁, X₂, X₃]) := by
        let S₁ : Matrix (Fin 4) (Fin 4) ℝ :=
          !![1, 0, 0, 0;
             0, A3 0 0, A3 0 1, A3 0 2;
             0, A3 1 0, A3 1 1, A3 1 2;
             0, A3 2 0, A3 2 1, A3 2 2]
        have hS₁ : S₁.det ≠ 0 := by
          have hd : S₁.det = A3.det := by
            rw [Matrix.det_succ_row_zero]
            simp [S₁, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
          rw [hd]; exact hA3_det
        let S₂ : Matrix (Fin 4) (Fin 4) ℝ :=
          !![1, 0, 0, 0; 0, 1, 0, 0; 0, -β₁, 1, 0; 0, -β₂, 0, 1]
        have hS₂ : S₂.det ≠ 0 := by
          rw [Matrix.det_succ_row_zero]
          simp [S₂, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
        have he1 : ERTensorEquiv (![1, G, H₁', H₂']) (![1, X₁, X₂, X₃]) := by
          refine ⟨1, S₁, by simp, hS₁, fun k => ?_⟩
          fin_cases k <;> simp [S₁, Fin.sum_univ_four, hGA, H₁', H₂']
        have he2 : ERTensorEquiv (![1, G, H₁, H₂]) (![1, G, H₁', H₂']) := by
          refine ⟨1, S₂, by simp, hS₂, fun k => ?_⟩
          fin_cases k <;> simp [S₂, Fin.sum_univ_four, H₁, H₂] <;> abel
        exact erTensorEquiv_trans he2 he1
      have hER_GH : IsEverywhereRepeatedNormalized (![1, G, H₁, H₂]) :=
        er_of_erTensorEquiv heq_GH (Submodule.subset_span ⟨0, rfl⟩) hER
      have hG_tr : G.trace = 0 := by
        simp [G, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3]
      have hH1_tr : H₁.trace = 0 := by
        simp [H₁, H₁', Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hG_tr]
      have hH2_tr : H₂.trace = 0 := by
        simp [H₂, H₂', Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3, hG_tr]
      have hG2 : (G * G).trace = -4 * erTraceNorm G := by unfold erTraceNorm; ring
      have hH1_orth : (G * H₁).trace = 0 := by
        rw [Matrix.trace_mul_comm]
        simp only [H₁, Matrix.sub_mul, Matrix.smul_mul, Matrix.trace_sub, Matrix.trace_smul,
          smul_eq_mul, hG2, β₁]
        have hne : erTraceNorm G ≠ 0 := hG_neg.ne
        field_simp [hne]; ring
      have hH2_orth : (G * H₂).trace = 0 := by
        rw [Matrix.trace_mul_comm]
        simp only [H₂, Matrix.sub_mul, Matrix.smul_mul, Matrix.trace_sub, Matrix.trace_smul,
          smul_eq_mul, hG2, β₂]
        have hne : erTraceNorm G ≠ 0 := hG_neg.ne
        field_simp [hne]; ring
      have hrank_GH : HasRankLe (![1, G, H₁, H₂]) 8 := by
        by_cases hH0 : ∀ u v : ℝ, erTraceNorm (u • H₁ + v • H₂) = 0
        · -- Singular hyperplane {r - √n₀ * s = 0}
          let φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
            LinearMap.proj (0 : Fin 4) - Real.sqrt n₀ • LinearMap.proj (1 : Fin 4)
          apply singular_hyperplane_hasRankLe_eight (![1, G, H₁, H₂]) φ
          intro x hx
          have hx0 : x 0 = Real.sqrt n₀ * x 1 := by
            have h1 : x 0 - Real.sqrt n₀ * x 1 = 0 := by
              simpa [φ, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] using hx
            linarith
          have hmem : leafMatrix (![1, G, H₁, H₂]) x ∈
              Submodule.span ℝ (Set.range (![1, G, H₁, H₂] : Tensor3 ℝ 4 4 4)) :=
            (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mpr ⟨x, rfl⟩
          rw [er_det_eq_canonicalQuadric_sq _ hER_GH _ hmem]
          have hcomb : leafMatrix (![1, G, H₁, H₂]) x =
              x 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + (x 1 • G + (x 2 • H₁ + x 3 • H₂)) := by
            simp [leafMatrix, Fin.sum_univ_four, add_assoc]
          have hZ_tr : (x 1 • G + (x 2 • H₁ + x 3 • H₂)).trace = 0 := by
            simp [Matrix.trace_add, Matrix.trace_smul, hG_tr, hH1_tr, hH2_tr]
          have hcq : erCanonicalQuadric (leafMatrix (![1, G, H₁, H₂]) x) =
              x 0 ^ 2 + erTraceNorm (x 1 • G + (x 2 • H₁ + x 3 • H₂)) := by
            rw [hcomb]
            set Z := x 1 • G + (x 2 • H₁ + x 3 • H₂)
            unfold erCanonicalQuadric erTraceNorm
            have ht1 : (x 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + Z).trace = 4 * x 0 := by
              simp [Matrix.trace_add, Matrix.trace_smul, hZ_tr]; ring
            have ht2 : ((x 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + Z) *
                (x 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + Z)).trace = 4 * x 0 ^ 2 + (Z * Z).trace := by
              simp [Matrix.add_mul, Matrix.mul_add, Matrix.trace_add, Matrix.trace_smul, hZ_tr]
              ring
            rw [ht1, ht2]; ring
          have horthZ : (x 1 • G * (x 2 • H₁ + x 3 • H₂)).trace = 0 := by
            simp [Matrix.mul_add, Matrix.trace_add, Matrix.trace_smul, hH1_orth, hH2_orth]
          rw [hcq, erTraceNorm_add, horthZ, erTraceNorm_smul, hH0 (x 2) (x 3), hx0]
          have hsq : (Real.sqrt n₀ * x 1) ^ 2 = n₀ * x 1 ^ 2 := by
            rw [mul_pow, Real.sq_sqrt hn₀_pos.le]
          rw [hsq]
          have : n₀ * x 1 ^ 2 + (x 1 ^ 2 * erTraceNorm G - 0 / 2 + 0) = 0 := by
            dsimp [n₀]; ring
          rw [this]; norm_num
        · -- Pick H ∈ span(H₁, H₂) with erTraceNorm H < 0, left-multiply by G⁻¹
          push Not at hH0
          obtain ⟨u₀, v₀, hH_ne⟩ := hH0
          let H := u₀ • H₁ + v₀ • H₂
          have hH_comb_X : ∃ a b c : ℝ, H = a • X₁ + b • X₂ + c • X₃ := by
            refine ⟨u₀ * (A3 1 0 - β₁ * x₀) + v₀ * (A3 2 0 - β₂ * x₀),
                    u₀ * (A3 1 1 - β₁ * y₀) + v₀ * (A3 2 1 - β₂ * y₀),
                    u₀ * (A3 1 2 - β₁ * z₀) + v₀ * (A3 2 2 - β₂ * z₀), ?_⟩
            dsimp [H, H₁, H₂, H₁', H₂', G]; module
          have hH_le : erTraceNorm H ≤ 0 := by
            obtain ⟨a, b, c, hEq⟩ := hH_comb_X; rw [hEq]; exact hpos a b c
          have hH_neg : erTraceNorm H < 0 := lt_of_le_of_ne hH_le hH_ne
          let m₀ := -erTraceNorm H
          have hm₀_pos : 0 < m₀ := by dsimp [m₀]; linarith
          have hG_det : G.det = n₀ ^ 2 := by
            have hd := (er_traceless_identities _ hER_GH G (Submodule.subset_span ⟨1, rfl⟩) hG_tr).2.2.1
            rw [hd]; dsimp [n₀]; ring
          have hG_det_ne : G.det ≠ 0 := by rw [hG_det]; exact pow_ne_zero 2 hn₀_pos.ne'
          let T' : Tensor3 ℝ 4 4 4 := fun k => G⁻¹ * (![1, G, H₁, H₂] : Tensor3 ℝ 4 4 4) k
          have h1_T' : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') := by
            have hT'1 : T' 1 = 1 := by
              dsimp [T']; exact Matrix.nonsing_inv_mul G (isUnit_iff_ne_zero.mpr hG_det_ne)
            rw [← hT'1]; exact Submodule.subset_span ⟨1, rfl⟩
          have hER_T' : IsEverywhereRepeatedNormalized T' :=
            er_mul_left_normalized (![1, G, H₁, H₂]) hER_GH G⁻¹ h1_T'
          obtain ⟨Z₁, Z₂, Z₃, hZ1_tr, hZ2_tr, hZ3_tr, heq_Z⟩ := er_reduce_to_traceless_basis T' h1_T'
          have hER_Z : IsEverywhereRepeatedNormalized (![1, Z₁, Z₂, Z₃]) :=
            er_of_erTensorEquiv (erTensorEquiv_symm heq_Z) (Submodule.subset_span ⟨0, rfl⟩) hER_T'
          -- Construct Z = G⁻¹ * H ∈ span T' with Z.trace = 0 and erTraceNorm Z = m₀ / n₀ > 0
          let Z := G⁻¹ * H
          have hGH_orth : (G * H).trace = 0 := by
            simp [H, Matrix.mul_add, Matrix.trace_add, Matrix.trace_smul, hH1_orth, hH2_orth]
          have hZ_char (t : ℝ) : Z.charpoly.eval t = (t ^ 2 + m₀ / n₀) ^ 2 := by
            rw [Matrix.eval_charpoly]
            have hsc : Matrix.scalar (Fin 4) t - Z = G⁻¹ * (t • G - H) := by
              have h1 : Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
                ext a b; by_cases h : a = b <;> simp [Matrix.scalar_apply, h]
              rw [h1, Matrix.mul_sub, Matrix.mul_smul,
                Matrix.nonsing_inv_mul G (isUnit_iff_ne_zero.mpr hG_det_ne)]
            rw [hsc, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv', hG_det]
            have hmem : t • G - H ∈ Submodule.span ℝ (Set.range (![1, G, H₁, H₂] : Tensor3 ℝ 4 4 4)) := by
              rw [Submodule.mem_span_range_iff_exists_fun]
              refine ⟨![0, t, -u₀, -v₀], ?_⟩; simp [H, Fin.sum_univ_four]; module
            have htrM : (t • G - H).trace = 0 := by
              simp [H, Matrix.trace_sub, Matrix.trace_add, Matrix.trace_smul, hG_tr, hH1_tr, hH2_tr]
            rw [(er_traceless_identities _ hER_GH _ hmem htrM).2.2.1]
            have hnormM : erTraceNorm (t • G - H) = -(n₀ * t ^ 2 + m₀) := by
              rw [sub_eq_add_neg, erTraceNorm_add, erTraceNorm_smul]
              have hnegH : erTraceNorm (-H) = erTraceNorm H := by
                simpa using erTraceNorm_smul (-1) H
              have horthM : (t • G * -H).trace = 0 := by
                rw [Matrix.smul_mul, Matrix.mul_neg, Matrix.trace_smul, Matrix.trace_neg, hGH_orth]
                simp
              rw [hnegH, horthM]; dsimp [n₀, m₀]; ring
            rw [hnormM]
            field_simp [hn₀_pos.ne']
          have hZ_tr : Z.trace = 0 := by
            have h1 := hZ_char 1; have hm1 := hZ_char (-1)
            have h2 := hZ_char 2; have hm2 := hZ_char (-2)
            rw [er_eval_charpoly_newton] at h1 hm1 h2 hm2
            linarith
          have hZ_norm : erTraceNorm Z = m₀ / n₀ := by
            have h0 := hZ_char 0; have h1 := hZ_char 1; have hm1 := hZ_char (-1)
            have h2 := hZ_char 2; have hm2 := hZ_char (-2)
            rw [er_eval_charpoly_newton] at h0 h1 hm1 h2 hm2
            rw [hZ_tr] at h0 h1 hm1 h2 hm2
            unfold erTraceNorm
            linarith
          have hZ_mem_T' : Z ∈ Submodule.span ℝ (Set.range T') := by
            rw [Submodule.mem_span_range_iff_exists_fun]
            refine ⟨![0, 0, u₀, v₀], ?_⟩
            simp [Z, H, T', Fin.sum_univ_four, Matrix.mul_add]
          have hpos_Z : ∃ x y z : ℝ, 0 < erTraceNorm (x • Z₁ + y • Z₂ + z • Z₃) := by
            rcases heq_Z with ⟨P, R, hP, _, hT⟩
            obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hZ_mem_T'
            let Z' := P⁻¹ * Z * P
            have hZ'_mem : Z' ∈ Submodule.span ℝ (Set.range (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4)) := by
              rw [Submodule.mem_span_range_iff_exists_fun]
              refine ⟨Rᵀ *ᵥ c, ?_⟩
              have hcomb : Z = P * (∑ h : Fin 4, (Rᵀ *ᵥ c) h • (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4) h) * P⁻¹ := by
                rw [← hc]
                simp only [hT, Matrix.mulVec, dotProduct, Matrix.transpose_apply]
                calc
                  ∑ k : Fin 4, c k • (P * (∑ h : Fin 4, R k h • (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4) h) * P⁻¹)
                      = ∑ k : Fin 4, P * (∑ h : Fin 4, (c k * R k h) • (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4) h) * P⁻¹ := by
                        refine Finset.sum_congr rfl fun k _ => ?_
                        rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
                        simp only [smul_smul]
                  _ = P * (∑ k : Fin 4, ∑ h : Fin 4, (c k * R k h) • (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4) h) * P⁻¹ := by
                        rw [← Matrix.sum_mul, ← Matrix.mul_sum]
                  _ = P * (∑ h : Fin 4, (∑ k : Fin 4, R k h * c k) • (![1, Z₁, Z₂, Z₃] : Tensor3 ℝ 4 4 4) h) * P⁻¹ := by
                        congr 2; rw [Finset.sum_comm]
                        refine Finset.sum_congr rfl fun h _ => ?_
                        rw [Finset.sum_smul]; refine Finset.sum_congr rfl fun k _ => by ring_nf
              dsimp only [Z']
              rw [hcomb]
              simp only [Matrix.mul_assoc]
              rw [← Matrix.mul_assoc P⁻¹ P, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP),
                Matrix.one_mul, Matrix.mul_one]
            have hconj_tr (M : Matrix (Fin 4) (Fin 4) ℝ) : (P⁻¹ * M * P).trace = M.trace := by
              rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
                Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
            have hZ'_tr : Z'.trace = 0 := by dsimp [Z']; rw [hconj_tr, hZ_tr]
            have hZ'_norm : erTraceNorm Z' = m₀ / n₀ := by
              dsimp [Z']; unfold erTraceNorm
              have hmul : (P⁻¹ * Z * P) * (P⁻¹ * Z * P) = P⁻¹ * (Z * Z) * P := by
                simp only [Matrix.mul_assoc]
                rw [← Matrix.mul_assoc P P⁻¹, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP),
                  Matrix.one_mul]
              rw [hmul, hconj_tr]; exact hZ_norm
            obtain ⟨d, hd⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hZ'_mem
            have hd0 : d 0 = 0 := by
              have ht := congrArg Matrix.trace hd
              simp [Fin.sum_univ_four, Matrix.trace_add, Matrix.trace_smul, hZ1_tr, hZ2_tr, hZ3_tr, hZ'_tr] at ht
              linarith
            have hZ'_eq : Z' = d 1 • Z₁ + d 2 • Z₂ + d 3 • Z₃ := by
              rw [← hd]; simp [Fin.sum_univ_four, hd0, add_assoc]
            exact ⟨d 1, d 2, d 3, by rw [← hZ'_eq, hZ'_norm]; exact div_pos hm₀_pos hn₀_pos⟩
          have hrank_Z : HasRankLe (![1, Z₁, Z₂, Z₃]) 8 :=
            er_positive_norm_traceless_basis_hasRankLe_eight Z₁ Z₂ Z₃ hZ1_tr hZ2_tr hZ3_tr hER_Z hpos_Z
          have hrank_T' : HasRankLe T' 8 := hasRankLe_of_erTensorEquiv heq_Z hrank_Z
          convert hasRankLe_mul_left G hrank_T' using 1
          funext k
          simp [T', ← Matrix.mul_assoc, Matrix.mul_nonsing_inv G (isUnit_iff_ne_zero.mpr hG_det_ne)]
      exact hasRankLe_of_erTensorEquiv (erTensorEquiv_symm heq_GH) hrank_GH

/-- Every normalized everywhere-repeated 4-space has real tensor rank at most 8,
with no nondegeneracy or division hypothesis required. -/
public theorem er_normalized_unconditional_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T) : HasRankLe T 8 := by
  obtain ⟨X₁, X₂, X₃, htr1, htr2, htr3, heq⟩ := er_reduce_to_traceless_basis T hER.1
  have hER_X : IsEverywhereRepeatedNormalized (![1, X₁, X₂, X₃]) :=
    er_of_erTensorEquiv (erTensorEquiv_symm heq) (Submodule.subset_span ⟨0, rfl⟩) hER
  exact hasRankLe_of_erTensorEquiv heq
    (er_traceless_basis_hasRankLe_eight X₁ X₂ X₃ htr1 htr2 htr3 hER_X)

/-- **Complete Unconditional Normalized ER Rank-8 Theorem:**
discharges the `hER` obligation of
`SemidefiniteFourSpaceDispatch.semidefinite_fourSpace_hasRankLe_eight_of_closures`. -/
public theorem er_normalized_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (_hw : IsNonnegDetWithZeros T)
    (_hnd : ¬ IsDegenerateSemidefinite T)
    (hER : IsEverywhereRepeatedNormalized T) : HasRankLe T 8 :=
  er_normalized_unconditional_hasRankLe_eight T hER

end Maxrank444.Real
