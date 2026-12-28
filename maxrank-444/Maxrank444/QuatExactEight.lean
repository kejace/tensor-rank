module

public import Maxrank444.Real.QuatLowerBound6

@[expose] public section
namespace Maxrank444
open Matrix Maxrank444.Real

/-- Real quaternion multiplication in the Hamilton basis `(1,i,j,k)`. -/
def quatMulTensor : Tensor3 ℝ 4 4 4 := fun k => L (e k)

namespace QuatExactEight
private theorem quaternion_det (a : Fin 4 → ℝ) :
    (L a).det = (∑ i, a i ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  norm_num [L, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  ring

private theorem quaternion_det_ne_zero (a : Fin 4 → ℝ) (ha : a ≠ 0) :
    (L a).det ≠ 0 := by
  rw [quaternion_det]
  apply pow_ne_zero
  have hp : 0 < ∑ i, a i ^ 2 := by
    apply Finset.sum_pos'
    · intro i _; exact sq_nonneg _
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp ha
      exact ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero hi⟩
  exact ne_of_gt hp

private def hyperplaneQuaternion (w : Fin 4 → ℝ) : Fin 4 → ℝ :=
  ![w 3, -w 2, w 1, -w 0]

private theorem hyperplaneQuaternion_ne_zero (w : Fin 4 → ℝ) (hw : w ≠ 0) :
    hyperplaneQuaternion w ≠ 0 := by
  intro hz
  apply hw
  have hh := fun i => congrFun hz i
  ext i
  fin_cases i
  · simpa [hyperplaneQuaternion] using hh 3
  · simpa [hyperplaneQuaternion] using hh 2
  · simpa [hyperplaneQuaternion] using hh 1
  · simpa [hyperplaneQuaternion] using hh 0

private theorem hyperplaneQuaternion_orthogonal (w : Fin 4 → ℝ) (k : Fin 3) :
    ∑ h, L (hyperplaneQuaternion w) h k.castSucc * w h = 0 := by
  fin_cases k <;> simp [L, hyperplaneQuaternion, Fin.sum_univ_four] <;> ring

private theorem quaternion_slice_mul (n : Fin 4 → ℝ) (k : Fin 4) :
    (∑ h, L n h k • L (e h)) = L n * L (e k) := by
  ext i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [L, e, Fin.sum_univ_four, Matrix.mul_apply]

private theorem triple_of_four (h : HasRankLe quatMulTensor 7) : HasRankLe H3 6 := by
  classical
  obtain ⟨u, v, w, hw⟩ := h
  obtain ⟨n, hn, hz⟩ : ∃ n : Fin 4 → ℝ, n ≠ 0 ∧
      ∀ k : Fin 3, ∑ h, L n h k.castSucc * w (Fin.last 6) h = 0 := by
    by_cases hzero : w (Fin.last 6) = 0
    · refine ⟨e 0, ?_, ?_⟩
      · intro he; have := congrFun he 0; norm_num [e] at this
      · intro k; simp only [hzero, Pi.zero_apply, mul_zero, Finset.sum_const_zero]
    · exact ⟨hyperplaneQuaternion (w (Fin.last 6)),
        hyperplaneQuaternion_ne_zero _ hzero, hyperplaneQuaternion_orthogonal _⟩
  have hr := hasRankLe_contract_omit_last (fun h => L (e h)) u v w hw
    (fun k h => L n h k.castSucc) hz
  have he : (fun k : Fin 3 => ∑ h, L n h k.castSucc • L (e h)) =
      (fun k => L n * H3 k) := by
    funext k
    exact quaternion_slice_mul n k.castSucc
  rw [he] at hr
  have hunit : IsUnit (L n).det := isUnit_iff_ne_zero.mpr (quaternion_det_ne_zero n hn)
  have hh := hasRankLe_mul_left (L n)⁻¹ hr
  convert hh using 1
  funext k
  exact ((L n).nonsing_inv_mul_cancel_left (H3 k) hunit).symm

end QuatExactEight

/-- Quaternion multiplication has real tensor rank exactly eight. -/
theorem quatMulTensor_exact_rank_eight :
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 := by
  refine ⟨?_, fun h => quaternion_triple_exact_rank_seven.2
    (QuatExactEight.triple_of_four h)⟩
  change HasRankLe (fun h => L (e h)) 8
  have ht := m2c_four_phase_tensorRank_le_eight (fun _ => e 0)
    (by intro h; simp [e]) (by intro h; simp [e])
    (by intro h hz; have hh := congrFun hz 0; norm_num [e] at hh)
  have he : R (e 0) = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [R, e]
  simpa only [he, mul_one] using ht

end Maxrank444
