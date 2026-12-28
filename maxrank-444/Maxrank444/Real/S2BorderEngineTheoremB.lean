module

public import Maxrank444.Real.QZeroMonoidRank8
import Maxrank444.Real.NonDiv443Rank3
import Mathlib.Tactic

/-!
# Finite border completions for the two canonical S2 cores

The supported-diagonal perturbation theorem supplies a finite correction.
The four generators are shared by both core slices and both corrections.
All changes of matrix coordinates below have explicit inverse witnesses.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096

private def unitVector (i : Fin 4) : BorderVector4 := Pi.single i 1

private theorem lastCases_three (d : Fin 3 → ℝ) :
    Fin.lastCases (0 : ℝ) d = ![d 0, d 1, d 2, 0] := by
  ext i
  fin_cases i <;> rfl

private theorem diagonal_mem (w : BorderVector4) (d : Fin 3 → ℝ) :
    diagonal (Fin.lastCases 0 d) ∈ Submodule.span ℝ
      (Set.range (fun j : Fin 4 ↦ vecMulVec
        (![unitVector 0, unitVector 1, unitVector 2, w] j)
        (unitVector j))) := by
  let M := Submodule.span ℝ (Set.range (fun j : Fin 4 ↦ vecMulVec
    (![unitVector 0, unitVector 1, unitVector 2, w] j) (unitVector j)))
  have hm (j : Fin 4) : vecMulVec
      (![unitVector 0, unitVector 1, unitVector 2, w] j) (unitVector j) ∈ M :=
    Submodule.subset_span ⟨j, rfl⟩
  have h := M.add_mem (M.add_mem (M.smul_mem (d 0) (hm 0))
    (M.smul_mem (d 1) (hm 1))) (M.smul_mem (d 2) (hm 2))
  convert h using 1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [unitVector, vecMulVec, lastCases_three]

/-- A normalized four-generator border engine. The final generator can have
arbitrary left factor; the first three are the supported diagonal matrices. -/
private theorem s2Border_normalized_hasRankLe_eight
    (U : Tensor3 ℝ 4 4 4) (d e : Fin 3 → ℝ) (w : BorderVector4) (c : ℝ)
    (h₂ : U 2 = diagonal (Fin.lastCases 0 d) + c • vecMulVec w (unitVector 3))
    (h₃ : U 3 = diagonal (Fin.lastCases 0 e) + vecMulVec w (unitVector 3))
    (h : U 0 3 3 ≠ 0 ∨ U 1 3 3 ≠ 0) : HasRankLe U 8 := by
  obtain ⟨a, b, hp⟩ := real_supported_perturbation_of_bottom_right_ne_zero (U 0) (U 1) h
  apply border_principle_hasRankLe (s := 4) U
    ![unitVector 0, unitVector 1, unitVector 2, w] unitVector
    (-diagonal (Fin.lastCases 0 a)) (-diagonal (Fin.lastCases 0 b))
  · rw [h₂]
    exact Submodule.add_mem _ (diagonal_mem w d)
      (Submodule.smul_mem _ c (Submodule.subset_span ⟨3, rfl⟩))
  · rw [h₃]
    exact Submodule.add_mem _ (diagonal_mem w e) (Submodule.subset_span ⟨3, rfl⟩)
  · exact Submodule.neg_mem _ (diagonal_mem w a)
  · exact Submodule.neg_mem _ (diagonal_mem w b)
  · simpa only [sub_eq_add_neg] using hp


private def l3Left : BorderMatrix4 :=
  !![0, 3, -5/2, 1/2; 0, -3, 4, -1; 0, 1, -3/2, 1/2; 1, 0, 0, 0]
private def l3LeftInv : BorderMatrix4 :=
  !![0, 0, 0, 1; 1, 1, 1, 0; 1, 2, 3, 0; 1, 4, 9, 0]
private def l3Right : BorderMatrix4 :=
  !![1, 1, 1, 1; 1, 2, 3, 0; 1, 4, 9, 0; 1, 8, 27, 0]
private def l3RightInv : BorderMatrix4 :=
  !![0, 3, -5/2, 1/2; 0, -3/2, 2, -1/2;
     0, 1/3, -1/2, 1/6; 1, -11/6, 1, -1/6]
private def l2Left : BorderMatrix4 :=
  !![0, 2, -1, 0; 0, -1, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0]
private def l2LeftInv : BorderMatrix4 :=
  !![0, 0, 0, 1; 1, 1, 0, 0; 1, 2, 0, 0; 0, 0, 1, 0]
private def l2Right : BorderMatrix4 :=
  !![1, 1, 0, 1; 1, 2, 0, 0; 1, 4, 0, 0; 0, 0, 1, 0]
private def l2RightInv : BorderMatrix4 :=
  !![0, 2, -1, 0; 0, -1/2, 1/2, 0; 0, 0, 0, 1; 1, -3/2, 1/2, 0]

private theorem transport_back (U : Tensor3 ℝ 4 4 4)
    (L R Li Ri : BorderMatrix4) (hL : Li * L = 1) (hR : R * Ri = 1)
    (h : HasRankLe (fun k ↦ L * U k * R) 8) : HasRankLe U 8 := by
  have hh := hasRankLe_mul_right Ri (hasRankLe_mul_left Li h)
  simp only [Matrix.mul_assoc, hR, Matrix.mul_one] at hh
  simpa only [← Matrix.mul_assoc, hL, Matrix.one_mul] using hh

/-- R43 Theorem B for the canonical minimal-index-three core.
The upper blocks are completely unrestricted. -/
public theorem s2Chart_canonicalL3_hasRankLe_eight (A B : S2Blocks) :
    HasRankLe (s2ChartTensor A B s2CanonicalC s2CanonicalL3T) 8 := by
  apply (s2RowView_hasRankLe_iff _ _).mp
  apply transport_back _ l3Left l3Right l3LeftInv l3RightInv
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [l3LeftInv, l3Left, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [l3Right, l3RightInv, Matrix.mul_apply, Fin.sum_univ_four]
  apply s2Border_normalized_hasRankLe_eight _ ![1, 2, 3] ![-1, -1, -1] ![-3, 3, -1, 0] 0
  · simp only [zero_smul, add_zero]
    rw [s2Chart_mode3_two, s2CanonicalL3_core]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [l3Left, l3Right, s2CoreLift, s2L3Core,
        Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, lastCases_three]
  · rw [s2Chart_mode3_three, s2CanonicalL3_core]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [l3Left, l3Right, s2CoreLift, s2L3Core, unitVector, vecMulVec,
        Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, lastCases_three]
  · left
    simp only [Matrix.mul_apply, Fin.sum_univ_four]
    norm_num [l3Left, l3Right, Matrix.mul_apply, Fin.sum_univ_four,
      s2RowView, s2ChartTensor, s2ChartS]


/-- R43 Theorem B for the canonical minimal-index-two core with a scalar block.
No regularity assumption is imposed on the chart. -/
public theorem s2Chart_canonicalL2Plus1_hasRankLe_eight (A B : S2Blocks) :
    HasRankLe (s2ChartTensor A B s2CanonicalC s2CanonicalL2Plus1T) 8 := by
  apply (s2RowView_hasRankLe_iff _ _).mp
  apply transport_back _ l2Left l2Right l2LeftInv l2RightInv
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [l2LeftInv, l2Left, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [l2Right, l2RightInv, Matrix.mul_apply, Fin.sum_univ_four]
  apply s2Border_normalized_hasRankLe_eight _ ![1, 2, 1] ![-1, -1, 0] ![-2, 1, 0, 0] 0
  · simp only [zero_smul, add_zero]
    rw [s2Chart_mode3_two, s2CanonicalL2Plus1_core]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [l2Left, l2Right, s2CoreLift, s2L2Plus1Core,
        Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, lastCases_three]
  · rw [s2Chart_mode3_three, s2CanonicalL2Plus1_core]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [l2Left, l2Right, s2CoreLift, s2L2Plus1Core, unitVector, vecMulVec,
        Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, lastCases_three]
  · left
    simp only [Matrix.mul_apply, Fin.sum_univ_four]
    norm_num [l2Left, l2Right, Matrix.mul_apply, Fin.sum_univ_four,
      s2RowView, s2ChartTensor, s2ChartS]




private def chosenCore (b : Bool) := if b then s2L3Core else s2L2Plus1Core
private def chosenKernel (b : Bool) := if b then s2CubicKernel else s2ConicKernel

-- Lagrange frames for three translated kernel points and the distinguished point.
private def frameL (b : Bool) (u : ℝ) : BorderMatrix4 :=
  if b then
    !![0, (u+2)*(u+3)/2, -(2*u+5)/2, 1/2;
       0, -(u+1)*(u+3), 2*u+4, -1;
       0, (u+1)*(u+2)/2, -(2*u+3)/2, 1/2; 1, 0, 0, 0]
  else !![0, u+2, -1, 0; 0, -(u+1), 1, 0; 0, 0, 0, 1; 1, 0, 0, 0]
private def frameLi (b : Bool) (u : ℝ) : BorderMatrix4 :=
  if b then !![0, 0, 0, 1; 1, 1, 1, 0;
    u+1, u+2, u+3, 0; (u+1)^2, (u+2)^2, (u+3)^2, 0]
  else !![0, 0, 0, 1; 1, 1, 0, 0; u+1, u+2, 0, 0; 0, 0, 1, 0]
private def frameR (b : Bool) (u : ℝ) : BorderMatrix4 :=
  if b then !![1, 1, 1, 1; u+1, u+2, u+3, u;
    (u+1)^2, (u+2)^2, (u+3)^2, u^2;
    (u+1)^3, (u+2)^3, (u+3)^3, u^3]
  else !![1, 1, 0, 1; u+1, u+2, 0, u;
    (u+1)^2, (u+2)^2, 0, u^2; 0, 0, 1, 0]
private def frameRi (b : Bool) (u : ℝ) : BorderMatrix4 :=
  if b then
    !![-u*(u+2)*(u+3)/2, (3*u^2+10*u+6)/2, -(3*u+5)/2, 1/2;
       u*(u+1)*(u+3)/2, -(3*u^2+8*u+3)/2, (3*u+4)/2, -1/2;
       -u*(u+1)*(u+2)/6, (3*u^2+6*u+2)/6, -(u+1)/2, 1/6;
       (u+1)*(u+2)*(u+3)/6, -(3*u^2+12*u+11)/6, (u+2)/2, -1/6]
  else !![-u*(u+2), 2*u+2, -1, 0;
    u*(u+1)/2, -(2*u+1)/2, 1/2, 0; 0, 0, 0, 1;
    (u+1)*(u+2)/2, -(2*u+3)/2, 1/2, 0]

private theorem frame_inverses (b : Bool) (u : ℝ) :
    frameLi b u * frameL b u = 1 ∧ frameR b u * frameRi b u = 1 := by
  constructor <;> ext i j <;> cases b <;> fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
    norm_num [frameLi, frameL, frameR, frameRi] <;> ring

private theorem canonical_view_bound (b : Bool) (U : Tensor3 ℝ 4 4 4)
    (h₂ : U 2 = s2CoreLift (chosenCore b 1 0))
    (h₃ : U 3 = s2CoreLift (chosenCore b 0 1))
    (u : ℝ) (hu : (U 0 0) ⬝ᵥ chosenKernel b u ≠ 0 ∨
      (U 1 0) ⬝ᵥ chosenKernel b u ≠ 0) : HasRankLe U 8 := by
  apply transport_back U (frameL b u) (frameR b u) (frameLi b u) (frameRi b u)
    (frame_inverses b u).1 (frame_inverses b u).2
  apply s2Border_normalized_hasRankLe_eight _
    (if b then ![u+1, u+2, u+3] else ![u+1, u+2, 1])
    (if b then ![-1, -1, -1] else ![-1, -1, 0])
    (if b then ![-3, 3, -1, 0] else ![-2, 1, 0, 0]) (-u)
  · rw [h₂]
    ext i j
    cases b <;> fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [frameL, frameR,
        chosenCore, s2CoreLift, s2L3Core, s2L2Plus1Core, lastCases_three,
        unitVector, vecMulVec, Matrix.diagonal_apply] <;> ring
  · rw [h₃]
    ext i j
    cases b <;> fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [frameL, frameR,
        chosenCore, s2CoreLift, s2L3Core, s2L2Plus1Core, lastCases_three,
        unitVector, vecMulVec, Matrix.diagonal_apply] <;> ring
  · have he (k : Fin 4) : (frameL b u * U k * frameR b u) 3 3 =
        (U k 0) ⬝ᵥ chosenKernel b u := by
      cases b <;>
        simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
        norm_num [frameL, frameR,
          chosenKernel, s2CubicKernel, s2ConicKernel, dotProduct, Fin.sum_univ_four]
    simpa only [he] using hu



private theorem exists_kernel_pairing (b : Bool) (Q : BorderMatrix4) (hQ : Q.det ≠ 0) :
    ∃ u : ℝ, (Q 0) ⬝ᵥ chosenKernel b u ≠ 0 ∨
      (Q 1) ⬝ᵥ chosenKernel b u ≠ 0 := by
  by_contra hn
  push Not at hn
  have h0 := hn 0
  have h1 := hn 1
  have h2 := hn 2
  have h3 := hn 3
  cases b
  · norm_num [chosenKernel, s2ConicKernel, dotProduct, Fin.sum_univ_four] at h0 h1 h2
    have hz (i : Fin 2) (j : Fin 3) : Q (i.castAdd 2) j.castSucc = 0 := by
      fin_cases i <;> fin_cases j <;> norm_num at * <;> linarith
    have h00 := hz 0 0
    have h01 := hz 0 1
    have h02 := hz 0 2
    have h10 := hz 1 0
    have h11 := hz 1 1
    have h12 := hz 1 2
    change Q 0 0 = 0 at h00
    change Q 0 1 = 0 at h01
    change Q 0 2 = 0 at h02
    change Q 1 0 = 0 at h10
    change Q 1 1 = 0 at h11
    change Q 1 2 = 0 at h12
    apply hQ
    rw [Matrix.det_succ_row_zero]
    norm_num [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix,
      Fin.succAbove, h00, h01, h02, h10, h11, h12]
  · norm_num [chosenKernel, s2CubicKernel, dotProduct, Fin.sum_univ_four] at h0 h1 h2 h3
    apply hQ
    apply Matrix.det_eq_zero_of_row_eq_zero 0
    intro j
    fin_cases j
    · change Q 0 0 = 0
      exact h0.1
    · change Q 0 1 = 0
      linarith [h0.1, h1.1, h2.1, h3.1]
    · change Q 0 2 = 0
      linarith [h0.1, h1.1, h2.1, h3.1]
    · change Q 0 3 = 0
      linarith [h0.1, h1.1, h2.1, h3.1]

private def extendP (P : Matrix (Fin 3) (Fin 3) ℝ) : BorderMatrix4 :=
  !![1, 0, 0, 0; 0, P 0 0, P 0 1, P 0 2;
    0, P 1 0, P 1 1, P 1 2; 0, P 2 0, P 2 1, P 2 2]

private theorem extendP_mul (P R : Matrix (Fin 3) (Fin 3) ℝ) :
    extendP P * extendP R = extendP (P * R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [extendP, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem extendP_one : extendP 1 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [extendP]

private theorem extendP_lift (P : Matrix (Fin 3) (Fin 3) ℝ)
    (K : Matrix (Fin 3) (Fin 4) ℝ) (Q : BorderMatrix4) :
    extendP P * s2CoreLift K * Q = s2CoreLift (P * K * Q) := by
  ext i j
  fin_cases i <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_four] <;>
    simp [extendP, s2CoreLift] <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem equivalent_core_bound (b : Bool) (A B C T : S2Blocks)
    (P : Matrix (Fin 3) (Fin 3) ℝ) (Q : BorderMatrix4)
    (hP : P.det ≠ 0) (hQ : Q.det ≠ 0)
    (hcore : ∀ s t, P * s2Core C T s t * Q = chosenCore b s t) :
    HasRankLe (s2ChartTensor A B C T) 8 := by
  apply (s2RowView_hasRankLe_iff _ _).mp
  apply transport_back _ (extendP P) Q (extendP P⁻¹) Q⁻¹
  · rw [extendP_mul, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP), extendP_one]
  · exact Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hQ)
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ extendP P * s2RowView (s2ChartTensor A B C T) k * Q
  obtain ⟨u, hu⟩ := exists_kernel_pairing b Q hQ
  apply canonical_view_bound b U (u := u)
  · dsimp [U]
    rw [s2Chart_mode3_two, extendP_lift, hcore]
  · dsimp [U]
    rw [s2Chart_mode3_three, extendP_lift, hcore]
  · have he (k : Fin 2) (j : Fin 4) : U (k.castAdd 2) 0 j = Q (k.castAdd 2) j := by
      fin_cases k <;>
        simp only [U, Matrix.mul_apply, Fin.sum_univ_four] <;>
        norm_num [extendP, s2RowView, s2ChartTensor, s2ChartS]
    simpa only [show U 0 0 = Q 0 from funext (he 0),
      show U 1 0 = Q 1 from funext (he 1)] using hu

/-- Strict left/right equivalence of the entire core pencil to either canonical
core implies rank at most eight. The two changes of basis are invertible;
there is no regularity hypothesis on the chart or its upper blocks. -/
public theorem s2Chart_equiv_L3_or_L2Plus1_hasRankLe_eight
    (A B C T : S2Blocks) (P : Matrix (Fin 3) (Fin 3) ℝ) (Q : BorderMatrix4)
    (hP : P.det ≠ 0) (hQ : Q.det ≠ 0)
    (hcore : (∀ s t, P * s2Core C T s t * Q = s2L3Core s t) ∨
      (∀ s t, P * s2Core C T s t * Q = s2L2Plus1Core s t)) :
    HasRankLe (s2ChartTensor A B C T) 8 := by
  rcases hcore with h | h
  · exact equivalent_core_bound true A B C T P Q hP hQ h
  · exact equivalent_core_bound false A B C T P Q hP hQ h


end Maxrank444.Real
