module

public import Maxrank444.Real.DefectiveDivisionRank8
import Maxrank444.Real.DefectiveDivisionRank8Final
import Maxrank444.Real.DefectiveDivisionRank8Absorption
import Maxrank444.Real.RealC3NullToAbsorptionComplete
import Mathlib.Tactic

/-!
# Unconditional rank-8 bound for the defective division family

Seals the unconditional real rank-8 bound `HasRankLe (defectiveTensor eps c d) 8`
for every `eps ∈ {1, -1}`, `c < -1/4`, and `d : ℝ`.

The proof instantiates the universal real C3 null-witness rank-8 theorem
`FourSlice.hasRankLe_eight_of_null_eta_neg` at the cyclic null vector
`defectiveV` (`μ₀ = μ₁ = μ₂ = 0`, `μ₃ = 1`), the positive simple Pfaffian root
`defectiveAlpha c d`, and the transverse slice `defectiveB c d`:
1. `realC3R defectiveM defectiveOmega defectiveV y * (Div443.realKrylov defectiveM defectiveV)⁻¹`
   agrees entrywise with `defectiveCollisionJLeading y`.
2. The adaptive skew-kernel vector at `defectiveV` agrees entrywise with
   `defectiveCollisionXLeading eps (defectiveAlpha c d)`.
3. Consequently `realC3Eta` coincides with
   `defectiveCollisionEta (defectiveCollisionResidualLeading eps c d) < 0`.
4. The skew pairing `e₁ ⬝ᵥ ((Ω * B - Bᵀ * Ω) *ᵥ e₂) = (2 * α + 4 * d) / 4 ≠ 0`
   gives transversality for `D = defectiveB c d`.
5. An invertible slice map recovers `defectiveTensor eps c d` from
   `![1, defectiveM, defectiveA eps c d, defectiveB c d]`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

private def defectiveKrylovInv : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-1/2, 0, 0, 3/4;
     0, -1/2, -5/4, 0;
     -1/2, 0, 0, -1/4;
     0, -1/2, -1/4, 0]

private theorem defectiveV_krylov_inv :
    (Div443.realKrylov defectiveM defectiveV)⁻¹ = defectiveKrylovInv := by
  apply Matrix.inv_eq_left_inv
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveKrylovInv, Div443.realKrylov, defectiveM, defectiveV,
      pow_succ, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Matrix.one_apply]

private theorem defective_realC3R_mul_inv (y : Fin 4 → ℝ) :
    realC3R defectiveM defectiveOmega defectiveV y *
      (Div443.realKrylov defectiveM defectiveV)⁻¹ =
      defectiveCollisionJLeading y := by
  have hM2 : defectiveM ^ 2 =
      !![-1, 0, 0, -2; 0, -1, 2, 0; 0, 0, -1, 0; 0, 0, 0, -1] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [defectiveM, pow_two, Matrix.mul_apply, Fin.sum_univ_four]
  have hh : defectiveV ᵥ* defectiveOmega = ![0, -1/2, -1/4, 0] := by
    ext j
    fin_cases j <;>
      norm_num [defectiveV, defectiveOmega, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  have hMv : defectiveM *ᵥ defectiveV = ![0, 1/2, -1, 0] := by
    ext i
    fin_cases i <;>
      norm_num [defectiveM, defectiveV, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hM2v : (defectiveM ^ 2) *ᵥ defectiveV = ![-3/2, 0, 0, -1] := by
    rw [hM2]
    ext i
    fin_cases i <;>
      norm_num [defectiveV, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hR : realC3R defectiveM defectiveOmega defectiveV y =
      !![0, -y 1/4 - y 2/8, -y 0/4 - y 3/8, -y 1/2 - 3*y 2/4;
         0, 0, y 1/4 + y 2/8, y 0/4 + y 3/8;
         0, 0, -y 1/2 - y 2/4, -y 0/2 - y 3/4;
         0, y 1/2 + y 2/4, y 0/2 + y 3/4, -y 1 + y 2/2] := by
    ext i j
    dsimp only [realC3R]
    rw [hh, hMv, hM2v, hM2]
    fin_cases i <;> fin_cases j <;>
      norm_num [defectiveM, defectiveV, Matrix.mulVec, dotProduct,
        Fin.sum_univ_four] <;>
      ring
  rw [defectiveV_krylov_inv, hR]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveKrylovInv, defectiveCollisionJLeading,
      Matrix.mul_apply, Fin.sum_univ_four] <;>
    ring

private theorem defective_adaptive_eq_leading (eps a : ℝ) :
    let e₁ : Fin 4 → ℝ := fun i => defectiveKernel eps a i 0
    let e₂ : Fin 4 → ℝ := fun i => defectiveKernel eps a i 1
    ((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₂) • e₁ -
      ((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₁) • e₂ =
      defectiveCollisionXLeading eps a := by
  ext i
  fin_cases i <;>
    norm_num [defectiveOmega, defectiveV, defectiveKernel,
      defectiveCollisionXLeading, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four] <;>
    ring

private theorem defective_realC3Eta_eq (eps c d : ℝ) :
    let e₁ : Fin 4 → ℝ := fun i => defectiveKernel eps (defectiveAlpha c d) i 0
    let e₂ : Fin 4 → ℝ := fun i => defectiveKernel eps (defectiveAlpha c d) i 1
    realC3Eta defectiveM defectiveOmega (defectiveA eps c d) defectiveV
      (((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₂) • e₁ -
        ((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₁) • e₂) =
      defectiveCollisionEta (defectiveCollisionResidualLeading eps c d) := by
  dsimp only
  rw [defective_adaptive_eq_leading]
  unfold realC3Eta realC3Leading defectiveCollisionEta defectiveCollisionResidualLeading
  simp only [defective_realC3R_mul_inv]

private theorem defective_transversality (eps a c d : ℝ) :
    (fun i => defectiveKernel eps a i 0) ⬝ᵥ
      ((defectiveOmega * defectiveB c d - (defectiveB c d)ᵀ * defectiveOmega) *ᵥ
        (fun i => defectiveKernel eps a i 1)) = (2 * a + 4 * d) / 4 := by
  norm_num [defectiveKernel, defectiveOmega, defectiveB, Matrix.mul_apply,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- Unconditional rank-8 upper bound for the entire defective division family
`defectiveTensor eps c d` (`eps ∈ {1, -1}`, `c < -1/4`, `d : ℝ`). -/
public theorem defectiveTensor_hasRankLe_eight (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    HasRankLe (defectiveTensor eps c d) 8 := by
  let a := defectiveAlpha c d
  let e₁ : Fin 4 → ℝ := fun i => defectiveKernel eps a i 0
  let e₂ : Fin 4 → ℝ := fun i => defectiveKernel eps a i 1
  have hM : ∀ r : ℝ, (defectiveM - r • (1 : Matrix (Fin 4) (Fin 4) ℝ)).det ≠ 0 := by
    intro r hr
    apply defectiveM_no_real_roots r
    rw [Matrix.eval_charpoly]
    have hs : Matrix.scalar (Fin 4) r - defectiveM = -(defectiveM - r • 1) := by
      ext i j
      simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
    rw [hs, Matrix.det_neg, hr, mul_zero]
  have hker := defectiveA_kernel eps c d heps hc
  have he₁ : (defectiveOmega * defectiveA eps c d -
      (defectiveA eps c d)ᵀ * defectiveOmega) *ᵥ e₁ = 0 := by
    ext i
    have hi := congrFun (congrFun hker i) 0
    simpa [defectiveSkew, Matrix.mulVec, Matrix.mul_apply, dotProduct, e₁, a] using hi
  have he₂ : (defectiveOmega * defectiveA eps c d -
      (defectiveA eps c d)ᵀ * defectiveOmega) *ᵥ e₂ = 0 := by
    ext i
    have hi := congrFun (congrFun hker i) 1
    simpa [defectiveSkew, Matrix.mulVec, Matrix.mul_apply, dotProduct, e₂, a] using hi
  have hQne : defectiveOmega * defectiveA eps c d -
      (defectiveA eps c d)ᵀ * defectiveOmega ≠ 0 := by
    intro h
    have h01 := congrFun (congrFun h 0) 1
    have hp := defective_skew_pivot eps a c d
    change (defectiveSkew (defectiveA eps c d)) 0 1 = 0 at h01
    rw [defectiveA, hp] at h01
    norm_num at h01
  have htrans : e₁ ⬝ᵥ ((defectiveOmega * defectiveB c d -
      (defectiveB c d)ᵀ * defectiveOmega) *ᵥ e₂) ≠ 0 := by
    rw [defective_transversality eps a c d]
    have hsimple := (defectiveA_pfaffian_data eps c d heps hc).2.2
    exact div_ne_zero hsimple (by norm_num)
  have h₀ : FourSlice.nullMoment defectiveOmega defectiveM defectiveV 0 = 0 := by
    simpa [FourSlice.nullMoment] using defective_moments 0
  have h₁ : FourSlice.nullMoment defectiveOmega defectiveM defectiveV 1 = 0 := by
    simpa [FourSlice.nullMoment] using defective_moments 1
  have hη : realC3Eta defectiveM defectiveOmega (defectiveA eps c d) defectiveV
      (((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₂) • e₁ -
        ((defectiveOmega *ᵥ defectiveV) ⬝ᵥ e₁) • e₂) < 0 := by
    rw [defective_realC3Eta_eq eps c d]
    exact defectiveCollisionResidualLeading_eta_neg eps c d heps hc
  have h8 : HasRankLe
      (fun i : Fin 4 => ![1, defectiveM, defectiveA eps c d, defectiveB c d] i) 8 :=
    FourSlice.hasRankLe_eight_of_null_eta_neg
      defectiveOmega defectiveM (defectiveA eps c d) (defectiveB c d)
      defectiveV e₁ e₂
      defectiveOmega_isSymm.eq
      (by rw [defectiveOmega_det]; norm_num)
      defectiveOmega_symmetrizes.symm
      hM he₁ he₂ hQne htrans h₀ h₁ hη
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       0, 0, 0, 1;
       0, 0, 1, -a]
  have hmap := hasRankLe_slice_map R h8
  convert hmap using 1
  ext k i j
  fin_cases k <;>
    simp [defectiveTensor, defectiveA, R, a, Fin.sum_univ_four]


end Maxrank444.Real
