module

public import Maxrank444.Real.DefectiveDivisionRank8
import Maxrank444.Real.RealInvariantPlaneFinal
import Maxrank444.Real.SingularPlaneTypeIRank8
import Maxrank444.Real.PfaffianP2FullClosure

/-!
# Defective form (22): tensor rank ≤ 8 for ALL (c, d) ∈ ℝ² and ε = ±1

R35 §6.5 / audit #43, with exactly the tensor in `DefectiveDivisionRank8`.
There is no restriction on `c` or `d`.

Report mode 2 fixes an original row: it is Lean's `mode3`, whose transpose
is `modeA`. Report mode 3 fixes an original column: its transpose is Lean's
`mode2`, also called `modeB`. The calculations therefore use `modeA` for
ε = +1 and `modeB` for ε = -1. The final steps undo these permutations
using `hasRankLe_mode3` and `hasRankLe_mode2`.

The shifted right generator satisfies `(2 • Cr + ε • I)^2 = disc • I`.
For `disc < 0`, explicit invertible frames give complex-linear slices and
we apply `m2c_universal_rank_le_eight` directly. For `disc ≥ 0`, explicit
2-plane frames give the hypotheses of `real_invariant_plane_rank_le_eight`
directly, including the square-zero boundary. Invertibility of the switched
space follows from a fixed slice with constant determinant ±1, a stronger
certificate than a nonzero constant coefficient in its determinant quartic.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix Maxrank444
open Maxrank444.Real.PfaffianP2 (J₀ complexMatrix realify_complexMatrix)

private abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

private def disc (c d : ℝ) : ℝ := 1 + 4 * c - 4 * d ^ 2

/-- The exact right generators from R35's symbolic certificate. -/
private def Cr (ε c d : ℝ) : Mat :=
  if ε = 1 then
    !![-1, -d, -c, -d; d, -1, -d, c; -1, 0, 0, -d; 0, 1, d, 0]
  else
    !![1, -d, 1, 0; d, 1, 0, -1; c, d, 0, -d; d, -c, d, 0]

private theorem shifted_generator_square (ε c d : ℝ) (hε : ε = 1 ∨ ε = -1) :
    (2 • Cr ε c d + ε • (1 : Mat)) ^ 2 = disc c d • (1 : Mat) := by
  rcases hε with rfl | rfl <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Cr, disc, pow_two, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply] <;> ring

/-! ### ε = -1: report mode 3, transposed

`NrNeg` is `(2 • Cr (-1) c d - I)ᵀ`; `NlNeg` is its left companion.
The constant determinant below is the coefficient of the pure fourth power
of the first slice coordinate in the determinant quartic.
-/

private def NrNeg (c d : ℝ) : Mat :=
  !![1, 2*d, 2*c, 2*d; -(2*d), 1, 2*d, -(2*c); 2, 0, -1, 2*d; 0, -2, -(2*d), -1]

private def NlNeg (c d : ℝ) : Mat :=
  !![0, 2*d, 2*c + 1/2, 0; -(2*d), 0, 0, -(2*c) - 1/2; 2, 0, 0, 2*d; 0, -2, -(2*d), 0]

set_option maxHeartbeats 4000000 in
private theorem N_intertwiner_neg (c d : ℝ) (k : Fin 4) :
    NrNeg c d * modeB (defectiveTensor (-1) c d) k =
      modeB (defectiveTensor (-1) c d) k * NlNeg c d := by
  ext i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [NrNeg, NlNeg, defectiveTensor, defectiveM, defectiveB, defectiveC,
      modeB, Matrix.mul_apply, Fin.sum_univ_four, Matrix.of_apply] <;> ring

private theorem modeB_neg_det_zero (c d : ℝ) :
    (modeB (defectiveTensor (-1) c d) 0).det = 1 := by
  simp only [defectiveTensor, defectiveM, defectiveB, defectiveC, modeB]
  rw [det_succ_row_zero]
  norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]

/-! #### disc ≥ 0 : invariant-plane route -/

set_option maxHeartbeats 4000000 in
private theorem modeB_neg_nonneg (c d : ℝ) (hδ : 0 ≤ disc c d) :
    HasRankLe (modeB (defectiveTensor (-1) c d)) 8 := by
  set Z := modeB (defectiveTensor (-1) c d) with hZ
  set s := Real.sqrt (disc c d)
  have hs : s ^ 2 = disc c d := Real.sq_sqrt hδ
  unfold disc at hs
  let V : Matrix (Fin 4) (Fin 2) ℝ := !![s, 2*d; -(2*d), s; 2, 0; 0, -2]
  let W : Matrix (Fin 4) (Fin 2) ℝ := !![1+s, 2*d; -(2*d), 1+s; 2, 0; 0, -2]
  have hVinj : Function.Injective V.mulVecLin := by
    intro u v huv
    have h2 := congrFun huv (2 : Fin 4)
    have h3 := congrFun huv (3 : Fin 4)
    norm_num [mulVecLin_apply, V, mulVec, dotProduct, Fin.sum_univ_two] at h2 h3
    ext k; fin_cases k <;> assumption
  have hWinj : Function.Injective W.mulVecLin := by
    intro u v huv
    have h2 := congrFun huv (2 : Fin 4)
    have h3 := congrFun huv (3 : Fin 4)
    norm_num [mulVecLin_apply, W, mulVec, dotProduct, Fin.sum_univ_two] at h2 h3
    ext k; fin_cases k <;> assumption
  have hfac (k : Fin 4) : ∃ M : Matrix (Fin 2) (Fin 2) ℝ, Z k * V = W * M := by
    fin_cases k
    · exact ⟨1, by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeB, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply, Matrix.one_apply] <;>
        ring⟩
    · exact ⟨!![0, -1; 1, 0], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeB, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply, add_comm]⟩
    · exact ⟨!![(s-1)/2, d+1; d, (1-s)/2], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeB, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply] <;>
        nlinarith [hs]⟩
    · exact ⟨!![d, (1-s)/2; (1-s)/2, 1-d], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeB, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply] <;>
        nlinarith [hs]⟩
  exact real_invariant_plane_rank_le_eight Z
    ⟨Pi.single 0 1, by
      simp [Fin.sum_univ_four, Pi.single]
      rw [isUnit_iff_isUnit_det, modeB_neg_det_zero]
      exact isUnit_one⟩
    ⟨LinearMap.range V.mulVecLin, LinearMap.range W.mulVecLin,
      by simpa [Module.finrank_fin_fun] using
           (LinearEquiv.ofInjective V.mulVecLin hVinj).finrank_eq.symm,
      by simpa [Module.finrank_fin_fun] using
           (LinearEquiv.ofInjective W.mulVecLin hWinj).finrank_eq.symm,
      fun k v hv => by
        obtain ⟨u, rfl⟩ := hv
        obtain ⟨M, hM⟩ := hfac k
        exact ⟨M.mulVec u, by
          simp only [mulVecLin_apply]
          rw [mulVec_mulVec, mulVec_mulVec, hM]⟩⟩

/-! #### disc < 0 : conjugation to J₀ route -/

set_option maxHeartbeats 4000000 in
private theorem modeB_neg_neg (c d : ℝ) (hδ : disc c d < 0) :
    HasRankLe (modeB (defectiveTensor (-1) c d)) 8 := by
  set Z := modeB (defectiveTensor (-1) c d) with hZ
  set r := Real.sqrt (-(disc c d)) with hr_def
  have hr_pos : 0 < r := Real.sqrt_pos.mpr (by linarith)
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr_sq : r ^ 2 = -(disc c d) := Real.sq_sqrt (by linarith)
  unfold disc at hr_sq
  let PS : Mat := !![r, 1, 0, 2*d; 0, -(2*d), r, 1; 0, 2, 0, 0; 0, 0, 0, -2]
  let QS : Mat := !![r, 0, 0, 2*d; 0, -(2*d), r, 0; 0, 2, 0, 0; 0, 0, 0, -2]
  have hPS_det : PS.det ≠ 0 := by
    rw [show PS.det = 4 * r ^ 2 from by
      simp only [PS]; rw [det_succ_row_zero]
      norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]; ring]
    positivity
  have hQS_det : QS.det ≠ 0 := by
    rw [show QS.det = 4 * r ^ 2 from by
      simp only [QS]; rw [det_succ_row_zero]
      norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]; ring]
    positivity
  have hPS_unit : IsUnit PS.det := isUnit_iff_ne_zero.mpr hPS_det
  have hQS_unit : IsUnit QS.det := isUnit_iff_ne_zero.mpr hQS_det
  have hNrPS : NrNeg c d * PS = PS * (r • J₀) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [NrNeg, PS, J₀, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;>
      nlinarith [hr_sq]
  have hNlQS : NlNeg c d * QS = QS * (r • J₀) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [NlNeg, QS, J₀, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;>
      nlinarith [hr_sq]
  have hPI : PS⁻¹ * PS = 1 := nonsing_inv_mul PS hPS_unit
  have hPR : PS * PS⁻¹ = 1 := mul_nonsing_inv PS hPS_unit
  have hJ_PS : (r • J₀) * PS⁻¹ = PS⁻¹ * NrNeg c d := by
    suffices h : NrNeg c d = PS * ((r • J₀) * PS⁻¹) by
      calc (r • J₀) * PS⁻¹
          = 1 * ((r • J₀) * PS⁻¹) := (one_mul _).symm
        _ = (PS⁻¹ * PS) * ((r • J₀) * PS⁻¹) := by rw [hPI]
        _ = PS⁻¹ * (PS * ((r • J₀) * PS⁻¹)) := by simp only [mul_assoc]
        _ = PS⁻¹ * NrNeg c d := by rw [h]
    calc NrNeg c d
        = NrNeg c d * 1 := (mul_one _).symm
      _ = NrNeg c d * (PS * PS⁻¹) := by rw [hPR]
      _ = (NrNeg c d * PS) * PS⁻¹ := by rw [mul_assoc]
      _ = (PS * (r • J₀)) * PS⁻¹ := by rw [hNrPS]
      _ = PS * ((r • J₀) * PS⁻¹) := by rw [mul_assoc]
  have hXcomm (k : Fin 4) : (PS⁻¹ * Z k * QS) * J₀ = J₀ * (PS⁻¹ * Z k * QS) := by
    suffices h : (r • J₀) * (PS⁻¹ * Z k * QS) = (PS⁻¹ * Z k * QS) * (r • J₀) by
      rw [smul_mul_assoc, mul_smul_comm] at h
      have := congr_arg (r⁻¹ • ·) h
      simp only [smul_smul, inv_mul_cancel₀ hr_ne, one_smul] at this
      exact this.symm
    calc (r • J₀) * (PS⁻¹ * Z k * QS)
        = ((r • J₀) * PS⁻¹) * (Z k * QS) := by simp only [mul_assoc]
      _ = (PS⁻¹ * NrNeg c d) * (Z k * QS) := by rw [hJ_PS]
      _ = PS⁻¹ * ((NrNeg c d * Z k) * QS) := by simp only [mul_assoc]
      _ = PS⁻¹ * ((Z k * NlNeg c d) * QS) := by rw [N_intertwiner_neg c d k]
      _ = PS⁻¹ * (Z k * (NlNeg c d * QS)) := by simp only [mul_assoc]
      _ = PS⁻¹ * (Z k * (QS * (r • J₀))) := by rw [hNlQS]
      _ = (PS⁻¹ * Z k * QS) * (r • J₀) := by simp only [mul_assoc]
  have hXrank := m2c_universal_rank_le_eight
    (fun k => complexMatrix (PS⁻¹ * Z k * QS))
  have hreal : (fun k => realify₂ (complexMatrix (PS⁻¹ * Z k * QS))) =
      (fun k => PS⁻¹ * Z k * QS) := by
    funext k
    exact realify_complexMatrix _ (hXcomm k)
  rw [hreal] at hXrank
  have h1 := hasRankLe_mul_left PS hXrank
  have h2 := hasRankLe_mul_right QS⁻¹ h1
  convert h2 using 1; ext k; symm
  simp only [mul_assoc]
  rw [mul_nonsing_inv QS hQS_unit, mul_one, ← mul_assoc PS PS⁻¹ _, hPR, one_mul]

/-! #### Combined ε = -1 -/

private theorem defective_neg_rank (c d : ℝ) :
    HasRankLe (defectiveTensor (-1) c d) 8 := by
  have h : HasRankLe (modeB (defectiveTensor (-1) c d)) 8 := by
    by_cases hδ : 0 ≤ disc c d
    · exact modeB_neg_nonneg c d hδ
    · exact modeB_neg_neg c d (not_le.mp hδ)
  exact hasRankLe_mode2 h

/-! ### ε = +1: report mode 2, transposed

`NrPos` is `(2 • Cr 1 c d + I)ᵀ`. The third slice has constant determinant
`-1`, giving the nonzero pure fourth-power coefficient for every `(c,d)`.
-/

private def NrPos (c d : ℝ) : Mat :=
  !![-1, 2*d, -2, 0; -(2*d), -1, 0, 2; -(2*c), -(2*d), 1, 2*d; -(2*d), 2*c, -(2*d), 1]

private def NlPos (c d : ℝ) : Mat :=
  !![0, -(2*d), -(2*c) - 1/2, 0; 2*d, 0, 0, -(2*c) - 1/2; -2, 0, 0, 2*d; 0, -2, -(2*d), 0]

set_option maxHeartbeats 4000000 in
private theorem N_intertwiner_pos (c d : ℝ) (k : Fin 4) :
    NrPos c d * modeA (defectiveTensor 1 c d) k =
      modeA (defectiveTensor 1 c d) k * NlPos c d := by
  ext i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [NrPos, NlPos, defectiveTensor, defectiveM, defectiveB, defectiveC,
      modeA, Matrix.mul_apply, Fin.sum_univ_four, Matrix.of_apply] <;> ring

private theorem modeA_pos_det_two (c d : ℝ) :
    (modeA (defectiveTensor 1 c d) 2).det = -1 := by
  simp only [defectiveTensor, defectiveM, defectiveB, defectiveC, modeA]
  rw [det_succ_row_zero]
  norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]

/-! #### disc ≥ 0 : invariant-plane route for ε = +1 -/

set_option maxHeartbeats 4000000 in
private theorem modeA_pos_nonneg (c d : ℝ) (hδ : 0 ≤ disc c d) :
    HasRankLe (modeA (defectiveTensor 1 c d)) 8 := by
  set Z := modeA (defectiveTensor 1 c d) with hZ
  set s := Real.sqrt (disc c d)
  have hs : s ^ 2 = disc c d := Real.sq_sqrt hδ
  unfold disc at hs
  let V : Matrix (Fin 4) (Fin 2) ℝ := !![s, -(2*d); 2*d, s; -2, 0; 0, -2]
  let W : Matrix (Fin 4) (Fin 2) ℝ := !![-2, 0; 0, 2; 1+s, 2*d; -(2*d), 1+s]
  have hVinj : Function.Injective V.mulVecLin := by
    intro u v huv
    have h2 := congrFun huv (2 : Fin 4)
    have h3 := congrFun huv (3 : Fin 4)
    norm_num [mulVecLin_apply, V, mulVec, dotProduct, Fin.sum_univ_two] at h2 h3
    ext k; fin_cases k <;> assumption
  have hWinj : Function.Injective W.mulVecLin := by
    intro u v huv
    have h0 := congrFun huv (0 : Fin 4)
    have h1 := congrFun huv (1 : Fin 4)
    norm_num [mulVecLin_apply, W, mulVec, dotProduct, Fin.sum_univ_two] at h0 h1
    ext k; fin_cases k <;> assumption
  have hfac (k : Fin 4) : ∃ M : Matrix (Fin 2) (Fin 2) ℝ, Z k * V = W * M := by
    fin_cases k
    · exact ⟨!![(1-s)/2, d+1; -d, (1-s)/2], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeA, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply] <;>
        nlinarith [hs]⟩
    · exact ⟨!![-d, (1-s)/2; (s-1)/2, 1-d], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeA, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply] <;>
        nlinarith [hs]⟩
    · exact ⟨!![1, 0; 0, -1], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeA, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply, add_comm]⟩
    · exact ⟨!![0, 1; 1, 0], by ext i j; fin_cases i <;> fin_cases j <;>
        norm_num [hZ, V, W, defectiveTensor, defectiveM, defectiveB, defectiveC,
          modeA, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two, Matrix.of_apply, add_comm]⟩
  exact real_invariant_plane_rank_le_eight Z
    ⟨Pi.single 2 1, by
      simp [Fin.sum_univ_four, Pi.single]
      rw [isUnit_iff_isUnit_det, modeA_pos_det_two]
      simp⟩
    ⟨LinearMap.range V.mulVecLin, LinearMap.range W.mulVecLin,
      by simpa [Module.finrank_fin_fun] using
           (LinearEquiv.ofInjective V.mulVecLin hVinj).finrank_eq.symm,
      by simpa [Module.finrank_fin_fun] using
           (LinearEquiv.ofInjective W.mulVecLin hWinj).finrank_eq.symm,
      fun k v hv => by
        obtain ⟨u, rfl⟩ := hv
        obtain ⟨M, hM⟩ := hfac k
        exact ⟨M.mulVec u, by
          simp only [mulVecLin_apply]
          rw [mulVec_mulVec, mulVec_mulVec, hM]⟩⟩

/-! #### disc < 0 : conjugation to J₀ route for ε = +1 -/

set_option maxHeartbeats 4000000 in
private theorem modeA_pos_neg (c d : ℝ) (hδ : disc c d < 0) :
    HasRankLe (modeA (defectiveTensor 1 c d)) 8 := by
  set Z := modeA (defectiveTensor 1 c d) with hZ
  set r := Real.sqrt (-(disc c d)) with hr_def
  have hr_pos : 0 < r := Real.sqrt_pos.mpr (by linarith)
  have hr_ne : r ≠ 0 := ne_of_gt hr_pos
  have hr_sq : r ^ 2 = -(disc c d) := Real.sq_sqrt (by linarith)
  unfold disc at hr_sq
  have hcd : 0 < c ^ 2 + d ^ 2 := by
    rcases eq_or_ne c 0 with rfl | hc
    · rcases eq_or_ne d 0 with rfl | hd
      · norm_num [disc] at hδ
      · positivity
    · positivity
  let PS : Mat := !![r, -1, 0, 2*d; 0, -(2*d), r, -1; 0, -(2*c), 0, -(2*d); 0, -(2*d), 0, 2*c]
  let QS : Mat := !![r, 0, 0, -(2*d); 0, 2*d, r, 0; 0, -2, 0, 0; 0, 0, 0, -2]
  have hPS_det : PS.det ≠ 0 := by
    rw [show PS.det = 4 * r ^ 2 * (c ^ 2 + d ^ 2) from by
      simp only [PS]; rw [det_succ_row_zero]
      norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]; ring]
    positivity
  have hQS_det : QS.det ≠ 0 := by
    have hval : QS.det = -(4 * r ^ 2) := by
      simp only [QS]; rw [det_succ_row_zero]
      norm_num [Fin.sum_univ_four, det_fin_three, submatrix, Fin.succAbove]; ring
    rw [hval]
    have : 0 < 4 * r ^ 2 := by positivity
    intro h; linarith
  have hPS_unit : IsUnit PS.det := isUnit_iff_ne_zero.mpr hPS_det
  have hQS_unit : IsUnit QS.det := isUnit_iff_ne_zero.mpr hQS_det
  have hNrPS : NrPos c d * PS = PS * (r • J₀) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [NrPos, PS, J₀, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;>
      nlinarith [hr_sq]
  have hNlQS : NlPos c d * QS = QS * (r • J₀) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [NlPos, QS, J₀, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;>
      nlinarith [hr_sq]
  have hPI : PS⁻¹ * PS = 1 := nonsing_inv_mul PS hPS_unit
  have hPR : PS * PS⁻¹ = 1 := mul_nonsing_inv PS hPS_unit
  have hJ_PS : (r • J₀) * PS⁻¹ = PS⁻¹ * NrPos c d := by
    suffices h : NrPos c d = PS * ((r • J₀) * PS⁻¹) by
      calc (r • J₀) * PS⁻¹
          = 1 * ((r • J₀) * PS⁻¹) := (one_mul _).symm
        _ = (PS⁻¹ * PS) * ((r • J₀) * PS⁻¹) := by rw [hPI]
        _ = PS⁻¹ * (PS * ((r • J₀) * PS⁻¹)) := by simp only [mul_assoc]
        _ = PS⁻¹ * NrPos c d := by rw [h]
    calc NrPos c d
        = NrPos c d * 1 := (mul_one _).symm
      _ = NrPos c d * (PS * PS⁻¹) := by rw [hPR]
      _ = (NrPos c d * PS) * PS⁻¹ := by rw [mul_assoc]
      _ = (PS * (r • J₀)) * PS⁻¹ := by rw [hNrPS]
      _ = PS * ((r • J₀) * PS⁻¹) := by rw [mul_assoc]
  have hXcomm (k : Fin 4) : (PS⁻¹ * Z k * QS) * J₀ = J₀ * (PS⁻¹ * Z k * QS) := by
    suffices h : (r • J₀) * (PS⁻¹ * Z k * QS) = (PS⁻¹ * Z k * QS) * (r • J₀) by
      rw [smul_mul_assoc, mul_smul_comm] at h
      have := congr_arg (r⁻¹ • ·) h
      simp only [smul_smul, inv_mul_cancel₀ hr_ne, one_smul] at this
      exact this.symm
    calc (r • J₀) * (PS⁻¹ * Z k * QS)
        = ((r • J₀) * PS⁻¹) * (Z k * QS) := by simp only [mul_assoc]
      _ = (PS⁻¹ * NrPos c d) * (Z k * QS) := by rw [hJ_PS]
      _ = PS⁻¹ * ((NrPos c d * Z k) * QS) := by simp only [mul_assoc]
      _ = PS⁻¹ * ((Z k * NlPos c d) * QS) := by rw [N_intertwiner_pos c d k]
      _ = PS⁻¹ * (Z k * (NlPos c d * QS)) := by simp only [mul_assoc]
      _ = PS⁻¹ * (Z k * (QS * (r • J₀))) := by rw [hNlQS]
      _ = (PS⁻¹ * Z k * QS) * (r • J₀) := by simp only [mul_assoc]
  have hXrank := m2c_universal_rank_le_eight
    (fun k => complexMatrix (PS⁻¹ * Z k * QS))
  have hreal : (fun k => realify₂ (complexMatrix (PS⁻¹ * Z k * QS))) =
      (fun k => PS⁻¹ * Z k * QS) := by
    funext k
    exact realify_complexMatrix _ (hXcomm k)
  rw [hreal] at hXrank
  have h1 := hasRankLe_mul_left PS hXrank
  have h2 := hasRankLe_mul_right QS⁻¹ h1
  convert h2 using 1; ext k; symm
  simp only [mul_assoc]
  rw [mul_nonsing_inv QS hQS_unit, mul_one, ← mul_assoc PS PS⁻¹ _, hPR, one_mul]

/-! #### Combined ε = +1 -/

private theorem defective_pos_rank (c d : ℝ) :
    HasRankLe (defectiveTensor 1 c d) 8 := by
  have h : HasRankLe (modeA (defectiveTensor 1 c d)) 8 := by
    by_cases hδ : 0 ≤ disc c d
    · exact modeA_pos_nonneg c d hδ
    · exact modeA_pos_neg c d (not_le.mp hδ)
  exact hasRankLe_mode3 (hasRankLe_transpose h)

/-! ### Main theorem -/

/-- For ALL `(c, d) ∈ ℝ²` and `ε = ±1`, the defective tensor from R9/R27
    form (22) has tensor rank at most 8. -/
theorem defectiveTensor_all_cd_hasRankLe_eight (ε c d : ℝ)
    (hε : ε = 1 ∨ ε = -1) : HasRankLe (defectiveTensor ε c d) 8 := by
  rcases hε with rfl | rfl
  · exact defective_pos_rank c d
  · exact defective_neg_rank c d


end Maxrank444.Real
