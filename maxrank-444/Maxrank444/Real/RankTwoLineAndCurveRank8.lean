module

public import Maxrank444.Real.ComplementaryRank2AndQuaternionRank8
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.SO4SubspaceRank7
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.NonDiv443Complete
import Maxrank444.Real.IdenticallySingularReal444
import Mathlib.Tactic

/-!
# Rank-two secants and the mixed rank-two pencil

The determinant identities use real matrices and allow ranks strictly below two.
The universal pencil classification and the line alternative of the curve
bridge are not asserted in this module. The implemented interfaces close the
common-kernel, common-cokernel, rank-one, and mixed normal forms.

The mixed pencil is written with zero-based indices. Its mode-two contraction
has the original matrix index as its column index.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The secant identity for two matrices of rank at most two. -/
theorem det_add_smul_of_rank_le_two
    (S R : Matrix (Fin 4) (Fin 4) ℝ) (hS : S.rank ≤ 2) (hR : R.rank ≤ 2)
    (a b : ℝ) :
    (a • S + b • R).det = a ^ 2 * b ^ 2 * (S + R).det := by
  obtain ⟨u, v, x, y, rfl⟩ := exists_two_outerProducts_of_rank_le_two S hS
  obtain ⟨w, z, p, q, rfl⟩ := exists_two_outerProducts_of_rank_le_two R hR
  let U : Matrix (Fin 4) (Fin 4) ℝ := fun i j => ![u i, x i, w i, p i] j
  let V : Matrix (Fin 4) (Fin 4) ℝ := ![v, y, z, q]
  have hf (a b : ℝ) :
      a • (vecMulVec u v + vecMulVec x y) +
        b • (vecMulVec w z + vecMulVec p q) =
      U * diagonal ![a, a, b, b] * V := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal]
    norm_num [U, V, Fin.sum_univ_four, vecMulVec_apply]
    ring
  rw [hf a b]
  have hsum := hf 1 1
  simp only [one_smul] at hsum
  rw [hsum, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul,
    Matrix.det_diagonal, Matrix.det_diagonal]
  norm_num [Fin.prod_univ_four]
  ring


/-- If the sum is singular, its entire real secant is singular. -/
theorem det_add_smul_eq_zero_of_rank_le_two
    (S R : Matrix (Fin 4) (Fin 4) ℝ) (hS : S.rank ≤ 2) (hR : R.rank ≤ 2)
    (hsum : (S + R).det = 0) (a b : ℝ) : (a • S + b • R).det = 0 := by
  rw [det_add_smul_of_rank_le_two S R hS hR, hsum, mul_zero]


/-- An invertible sum forces both of the ranks to be exactly two. -/
theorem rank_eq_two_of_complementary_lowRank
    (S R : Matrix (Fin 4) (Fin 4) ℝ) (hS : S.rank ≤ 2) (hR : R.rank ≤ 2)
    (hsum : (S + R).det ≠ 0) : S.rank = 2 ∧ R.rank = 2 := by
  have hadd : (S + R).rank ≤ S.rank + R.rank := by
    apply le_trans (Submodule.finrank_mono (show LinearMap.range (S + R).mulVecLin ≤
      LinearMap.range S.mulVecLin ⊔ LinearMap.range R.mulVecLin from ?_))
    · exact Submodule.finrank_add_le_finrank_add_finrank _ _
    · rw [Matrix.mulVecLin_add]
      exact LinearMap.range_add_le _ _
  have hfull := Matrix.rank_of_det_ne_zero hsum
  simp only [Fintype.card_fin] at hfull
  omega


/-- The complementary-slice theorem with rank upper bounds as hypotheses. -/
theorem complementary_rank_le_two_slices_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (S R : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S ∈ Submodule.span ℝ (Set.range T))
    (hR : R ∈ Submodule.span ℝ (Set.range T))
    (hs : S.rank ≤ 2) (hr : R.rank ≤ 2) (hreg : (S + R).det ≠ 0) :
    HasRankLe T 8 := by
  obtain ⟨hs', hr'⟩ := rank_eq_two_of_complementary_lowRank S R hs hr hreg
  exact complementary_rank2_slices_hasRankLe_eight T S R hS hR hs' hr' hreg


/-- The first matrix of the mixed Kronecker row. -/
def rankTwoMixedA : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,0,0; 0,0,1,0; 0,0,0,0; 0,0,0,0]

/-- The second matrix of the mixed Kronecker row. -/
def rankTwoMixedB : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,1,0,0; 0,0,0,0; 0,0,1,0; 0,0,0,0]

/-- The four frontal slices in mixed-row coordinates. -/
def rankTwoMixedTensor (C D : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  ![rankTwoMixedA, rankTwoMixedB, C, D]

/-- Mode-two contraction, with `A v, B v, C v, D v` as columns. -/
def mode2Slice (A B C D : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => ![(A *ᵥ v) i, (B *ᵥ v) i, (C *ᵥ v) i, (D *ᵥ v) i] j

/-- The quadratic `P` in (L2). -/
def rankTwoMixedP (C : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) : ℝ :=
  v 2 * (C *ᵥ v) 0 - v 0 * (C *ᵥ v) 1 - v 1 * (C *ᵥ v) 2

/-- Exact mixed-row determinant factorization (L2). -/
theorem rankTwoLine_mixed_mode2_det
    (C D : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) :
    (mode2Slice rankTwoMixedA rankTwoMixedB C D v).det =
      v 2 * (rankTwoMixedP C v * (D *ᵥ v) 3 -
        rankTwoMixedP D v * (C *ᵥ v) 3) := by
  rw [Matrix.det_succ_row_zero]
  simp [mode2Slice, rankTwoMixedA, rankTwoMixedB, rankTwoMixedP,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove]
  ring


private theorem mixed_mode2_contraction
    (C D : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) :
    (∑ k, v k • modeB (rankTwoMixedTensor C D) k) =
      mode2Slice rankTwoMixedA rankTwoMixedB C D v := by
  ext i j
  fin_cases j <;>
    simp [modeB, rankTwoMixedTensor, mode2Slice, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, mul_comm]

/-- The everywhere-singular mode-two branch, without a regularity assumption.
The sealed identically-singular real tensor theorem covers the entire mode. -/
theorem rankTwoLine_mixed_singularMode2_hasRankLe_eight
    (C D : Matrix (Fin 4) (Fin 4) ℝ)
    (hsing : ∀ v, (mode2Slice rankTwoMixedA rankTwoMixedB C D v).det = 0) :
    HasRankLe (rankTwoMixedTensor C D) 8 := by
  have h := identically_singular_real_444_hasRankLe_eight
    (modeB (rankTwoMixedTensor C D)) (fun v => by
      rw [mixed_mode2_contraction]
      exact hsing v)
  exact hasRankLe_modeB h


/-- Dependent frontal slices admit a nonzero zero contraction, so the sealed
443 bound applies after a change of slice basis. -/
theorem rankTwoLine_hasRankLe_eight_of_dependent_slices
    (T : Tensor3 ℝ 4 4 4) (hli : ¬ LinearIndependent ℝ T) : HasRankLe T 8 := by
  classical
  by_contra h
  apply hli
  apply Fintype.linearIndependent_iff.mpr
  intro c hc i
  have hz : c = 0 := by
    by_contra hn
    apply h
    exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
      T c hn (by rw [hc, Matrix.rank_zero]; omega)
  exact congrFun hz i


/-- The regular singular-plane input used by the mixed-row bridge.
A nonzero linear functional specifies its singular three-plane. -/
def RankTwoLinePlaneTheorem : Prop :=
  ∀ U : Tensor3 ℝ 4 4 4, LinearIndependent ℝ U →
    (∃ c : Fin 4 → ℝ, (∑ k, c k • U k).det ≠ 0) →
    ∀ l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, l ≠ 0 →
      (∀ c, l c = 0 → (∑ k, c k • U k).det = 0) → HasRankLe U 8

/-- The full mixed-row closure, including an everywhere-singular second mode. -/
theorem rankTwoLine_mixed_hasRankLe_eight_of_planeTheorem
    (hPlane : RankTwoLinePlaneTheorem) (C D : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (rankTwoMixedTensor C D) 8 := by
  classical
  by_cases hs : ∀ v, (mode2Slice rankTwoMixedA rankTwoMixedB C D v).det = 0
  · exact rankTwoLine_mixed_singularMode2_hasRankLe_eight C D hs
  push Not at hs
  by_cases hi : LinearIndependent ℝ (modeB (rankTwoMixedTensor C D))
  · apply hasRankLe_modeB
    apply hPlane (modeB (rankTwoMixedTensor C D)) hi
      (by simpa only [mixed_mode2_contraction] using hs)
      (LinearMap.proj 2)
    · intro hz
      have he := congrArg (fun l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ => l (Pi.single 2 1)) hz
      norm_num at he
    · intro c hc
      rw [mixed_mode2_contraction, rankTwoLine_mixed_mode2_det]
      change c 2 = 0 at hc
      rw [hc, zero_mul]
  · exact hasRankLe_modeB (rankTwoLine_hasRankLe_eight_of_dependent_slices _ hi)


private theorem rankTwo_basis_tail (v : Fin 2 → Fin 4 → ℝ)
    (hv : LinearIndependent ℝ v) :
    ∃ β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), β 2 = v 0 ∧ β 3 = v 1 := by
  classical
  obtain ⟨a, ha⟩ := exists_linearIndependent_cons_of_lt_finrank hv (by simp)
  obtain ⟨b, hb⟩ := exists_linearIndependent_cons_of_lt_finrank ha (by simp)
  exact ⟨basisOfPiSpaceOfLinearIndependent hb,
    by rw [coe_basisOfPiSpaceOfLinearIndependent]; rfl,
    by rw [coe_basisOfPiSpaceOfLinearIndependent]; rfl⟩

/-- A two-dimensional common kernel for two independent span members suffices.
The slice basis is extended before the zero corner is used in the row mode. -/
theorem hasRankLe_eight_of_common_kernel_twoPlane
    (T : Tensor3 ℝ 4 4 4) (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ Submodule.span ℝ (Set.range T))
    (hB : B ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![A, B] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
    (hdim : 2 ≤ Module.finrank ℝ ↥(LinearMap.ker A.mulVecLin ⊓ LinearMap.ker B.mulVecLin)) :
    HasRankLe T 8 := by
  classical
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hA
  obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hB
  let F := Fintype.linearCombination ℝ T
  have hab : LinearIndependent ℝ (![a, b] : Fin 2 → Fin 4 → ℝ) := by
    apply LinearIndependent.of_comp F
    convert hli using 1
    funext i
    fin_cases i <;> simp [F, Fintype.linearCombination_apply, ha, hb]
  obtain ⟨β, hβa, hβb⟩ := rankTwo_basis_tail _ hab
  let U : Tensor3 ℝ 4 4 4 := fun k => F (β k)
  have hU2 : U 2 = A := by simpa [U, hβa, F, Fintype.linearCombination_apply] using ha
  have hU3 : U 3 = B := by simpa [U, hβb, F, Fintype.linearCombination_apply] using hb
  let K := LinearMap.ker A.mulVecLin ⊓ LinearMap.ker B.mulVecLin
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank hdim
  have hv' : LinearIndependent ℝ (fun i : Fin 2 => (v i : Fin 4 → ℝ)) :=
    hv.map' K.subtype (Submodule.ker_subtype K)
  have hr : HasRankLe (mode3 U) 8 := by
    apply two_plane_image_hasRankLe_eight (mode3 U) _ hv'
      (Pi.single 0 1) (Pi.single 1 1)
    intro k j
    have hz2 : (mode3 U k *ᵥ (v j : Fin 4 → ℝ)) 2 = 0 := by
      change (U 2 *ᵥ (v j : Fin 4 → ℝ)) k = 0
      rw [hU2]
      exact congrFun (v j).property.1 k
    have hz3 : (mode3 U k *ᵥ (v j : Fin 4 → ℝ)) 3 = 0 := by
      change (U 3 *ᵥ (v j : Fin 4 → ℝ)) k = 0
      rw [hU3]
      exact congrFun (v j).property.2 k
    refine ⟨(mode3 U k *ᵥ (v j : Fin 4 → ℝ)) 0,
      (mode3 U k *ᵥ (v j : Fin 4 → ℝ)) 1, ?_⟩
    ext i
    fin_cases i <;> simp [hz2, hz3]
  have hu : HasRankLe U 8 := (hasRankLe_mode3_iff U).mp hr
  convert hasRankLe_slice_map (fun k j => β.repr (Pi.single k 1) j) hu using 1
  funext k
  have he := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [F]
  simpa only [map_sum, map_smul, hs] using he.symm


private theorem two_generators_of_finrank_le_two
    (W : Submodule ℝ (Fin 4 → ℝ)) (hd : Module.finrank ℝ W ≤ 2) :
    ∃ p q : Fin 4 → ℝ, ∀ x ∈ W, ∃ s t : ℝ, x = s • p + t • q := by
  rcases (show Module.finrank ℝ W = 0 ∨ Module.finrank ℝ W = 1 ∨
      Module.finrank ℝ W = 2 by omega) with hn | hn | hn
  · let β := Module.finBasisOfFinrankEq ℝ W hn
    refine ⟨0, 0, fun x hx => ⟨0, 0, ?_⟩⟩
    have he := congrArg Subtype.val (β.sum_repr (⟨x, hx⟩ : W))
    simpa using he.symm
  · let β := Module.finBasisOfFinrankEq ℝ W hn
    refine ⟨β 0, 0, fun x hx => ⟨β.repr ⟨x, hx⟩ 0, 0, ?_⟩⟩
    have he := congrArg Subtype.val (β.sum_repr (⟨x, hx⟩ : W))
    simpa using he.symm
  · let β := Module.finBasisOfFinrankEq ℝ W hn
    refine ⟨β 0, β 1, fun x hx => ⟨β.repr ⟨x, hx⟩ 0, β.repr ⟨x, hx⟩ 1, ?_⟩⟩
    have he := congrArg Subtype.val (β.sum_repr (⟨x, hx⟩ : W))
    simpa only [Fin.sum_univ_two, Submodule.coe_add, Submodule.coe_smul] using he.symm

/-- A common image space of dimension at most two closes two independent
members of the slice span. -/
theorem hasRankLe_eight_of_common_cokernel_twoPlane
    (T : Tensor3 ℝ 4 4 4) (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ Submodule.span ℝ (Set.range T))
    (hB : B ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![A, B] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
    (hdim : Module.finrank ℝ ↥(LinearMap.range A.mulVecLin ⊔
      LinearMap.range B.mulVecLin) ≤ 2) : HasRankLe T 8 := by
  classical
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hA
  obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hB
  let F := Fintype.linearCombination ℝ T
  have hab : LinearIndependent ℝ (![a, b] : Fin 2 → Fin 4 → ℝ) := by
    apply LinearIndependent.of_comp F
    convert hli using 1
    funext i
    fin_cases i <;> simp [F, Fintype.linearCombination_apply, ha, hb]
  obtain ⟨p, q, hpq⟩ := two_generators_of_finrank_le_two _ hdim
  apply hasRankLe_modeB
  apply two_plane_image_hasRankLe_eight (modeB T) _ hab p q
  intro k j
  apply hpq
  have he (c : Fin 4 → ℝ) : modeB T k *ᵥ c =
      (∑ l, c l • T l) *ᵥ Pi.single k 1 := by
    ext i
    rw [Matrix.mulVec_single_one]
    simp [modeB, Matrix.mulVec, dotProduct, mul_comm]
  fin_cases j
  · change modeB T k *ᵥ a ∈ _
    rw [he, ha]
    exact Submodule.mem_sup_left (LinearMap.mem_range_self _ _)
  · change modeB T k *ᵥ b ∈ _
    rw [he, hb]
    exact Submodule.mem_sup_right (LinearMap.mem_range_self _ _)


/-- Common kernel or common cokernel closure, with no regularity assumption. -/
theorem hasRankLe_eight_of_common_kernel_or_cokernel_twoPlane
    (T : Tensor3 ℝ 4 4 4) (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ Submodule.span ℝ (Set.range T))
    (hB : B ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![A, B] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
    (hdim : (2 ≤ Module.finrank ℝ ↥(LinearMap.ker A.mulVecLin ⊓
      LinearMap.ker B.mulVecLin)) ∨
      (Module.finrank ℝ ↥(LinearMap.range A.mulVecLin ⊔
        LinearMap.range B.mulVecLin) ≤ 2)) : HasRankLe T 8 := by
  rcases hdim with hk | hi
  · exact hasRankLe_eight_of_common_kernel_twoPlane T A B hA hB hli hk
  · exact hasRankLe_eight_of_common_cokernel_twoPlane T A B hA hB hli hi


/-- The secant bridge: an invertible sum closes the tensor; otherwise the
whole line is singular. No independence or regularity is needed here. -/
theorem rankTwoCurve_secant_pair_or_singular_line
    (T : Tensor3 ℝ 4 4 4) (S R : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S ∈ Submodule.span ℝ (Set.range T))
    (hR : R ∈ Submodule.span ℝ (Set.range T))
    (hs : S.rank ≤ 2) (hr : R.rank ≤ 2) :
    ((S + R).det ≠ 0 ∧ HasRankLe T 8) ∨
      (∀ a b : ℝ, (a • S + b • R).det = 0) := by
  by_cases hreg : (S + R).det ≠ 0
  · exact Or.inl ⟨hreg,
      complementary_rank_le_two_slices_hasRankLe_eight T S R hS hR hs hr hreg⟩
  · exact Or.inr (det_add_smul_eq_zero_of_rank_le_two S R hs hr (not_ne_iff.mp hreg))


/-- A rank-one member anywhere in the displayed slice span closes the tensor. -/
theorem rankTwoLine_hasRankLe_eight_of_rankOne_mem_span
    (T : Tensor3 ℝ 4 4 4) (S : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S ∈ Submodule.span ℝ (Set.range T)) (hr : S.rank = 1) :
    HasRankLe T 8 := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hS
  have hcn : c ≠ 0 := by
    intro hz
    have hs : S = 0 := by simpa [hz] using hc.symm
    rw [hs, Matrix.rank_zero] at hr
    omega
  exact rank_le_eight_of_rankOne_slice T (Or.inl ⟨c, hcn, by rw [hc]; exact hr⟩)


/-- Invertible left multiplication into the skew matrices closes the tensor.
In fact the transported tensor has a seven-term decomposition. -/
theorem rankTwoLine_hasRankLe_eight_of_left_skew
    (T : Tensor3 ℝ 4 4 4) (L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : IsUnit L.det) (hskew : ∀ k, (L * T k)ᵀ = -(L * T k)) :
    HasRankLe T 8 := by
  have hs := so4_fourSlice_hasRankLe_seven (fun k => L * T k) hskew
  have ht := hasRankLe_mul_left L⁻¹ hs
  have he : (fun k => L⁻¹ * (L * T k)) = T := by
    funext k
    rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L hL, Matrix.one_mul]
  rw [he] at ht
  exact hasRankLe_mono ht (by omega)


/-- Mixed-row closure transported through arbitrary invertible row and column
operations and a basis of slice coefficients. This is the interface needed by
a strict-equivalence classification of the rank-two pencil. -/
theorem rankTwoLine_mixed_frame_hasRankLe_eight_of_planeTheorem
    (hPlane : RankTwoLinePlaneTheorem) (T : Tensor3 ℝ 4 4 4)
    (β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ))
    (P Q C D : Matrix (Fin 4) (Fin 4) ℝ)
    (hP : IsUnit P.det) (hQ : IsUnit Q.det)
    (hform : ∀ k, P * (∑ l, β k l • T l) * Q = rankTwoMixedTensor C D k) :
    HasRankLe T 8 := by
  let F := Fintype.linearCombination ℝ T
  let U : Tensor3 ℝ 4 4 4 := fun k => F (β k)
  have hn : HasRankLe (fun k => P * U k * Q) 8 := by
    have he : (fun k => P * U k * Q) = rankTwoMixedTensor C D := by
      funext k
      exact hform k
    rw [he]
    exact rankTwoLine_mixed_hasRankLe_eight_of_planeTheorem hPlane C D
  have hu : HasRankLe U 8 := by
    have h := hasRankLe_mul_right Q⁻¹ (hasRankLe_mul_left P⁻¹ hn)
    convert h using 1
    funext k
    simp [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left P _ hP,
      Matrix.mul_nonsing_inv Q hQ]
  convert hasRankLe_slice_map (fun k j => β.repr (Pi.single k 1) j) hu using 1
  funext k
  have he := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [F]
  simpa only [map_sum, map_smul, hs] using he.symm


/-- The complementary-pair test is independent of nonzero real choices of
representatives of the two projective rank-two points. -/
theorem rankTwoCurve_complementary_rescaling_iff
    (S R : Matrix (Fin 4) (Fin 4) ℝ) (hS : S.rank ≤ 2) (hR : R.rank ≤ 2)
    (a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a • S + b • R).det ≠ 0 ↔ (S + R).det ≠ 0 := by
  rw [det_add_smul_of_rank_le_two S R hS hR]
  simp [ha, hb]


end Maxrank444.Real
