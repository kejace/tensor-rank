module

public import Maxrank444.Real.FullModeInvariantPlaneFinal
import Mathlib.Tactic

/-!
# Transport to distinguished singular-plane frames

Plane-coordinate and spatial changes preserve the rank-bound problem. The
results below reduce the universal bound to two normalized border problems.
The remaining border classification is an explicit hypothesis of assembly.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Complete any nonzero plane coefficient vector to an invertible row frame. -/
public theorem theoremPlaneRowFrame (x y z : ℝ)
    (hn : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    ∃ P Q : Matrix (Fin 3) (Fin 3) ℝ, P * Q = 1 ∧
      Q 0 = ![x, y, z] := by
  suffices ∃ Q : Matrix (Fin 3) (Fin 3) ℝ,
      Q.det ≠ 0 ∧ Q 0 = ![x, y, z] by
    obtain ⟨Q, hQ, he⟩ := this
    exact ⟨Q⁻¹, Q, Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQ), he⟩
  by_cases hx : x ≠ 0
  · exact ⟨!![x, y, z; 0, 1, 0; 0, 0, 1], by simpa [Matrix.det_fin_three], rfl⟩
  by_cases hy : y ≠ 0
  · exact ⟨!![x, y, z; 1, 0, 0; 0, 0, 1], by simpa [Matrix.det_fin_three], rfl⟩
  have hz : z ≠ 0 := hn.resolve_left hx |>.resolve_left hy
  exact ⟨!![x, y, z; 1, 0, 0; 0, 1, 0], by simpa [Matrix.det_fin_three], rfl⟩

/-- Plane combinations transform by the transpose action on coefficients. -/
public theorem theoremPlaneMap_combination
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (T : Tensor3 ℝ 4 4 4) (x y z : ℝ) :
    x • finalPlaneMap Q T 0 + y • finalPlaneMap Q T 1 +
        z • finalPlaneMap Q T 2 =
      (x * Q 0 0 + y * Q 1 0 + z * Q 2 0) • T 0 +
      (x * Q 0 1 + y * Q 1 1 + z * Q 2 1) • T 1 +
      (x * Q 0 2 + y * Q 1 2 + z * Q 2 2) • T 2 := by
  ext i j
  simp [finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four,
    Matrix.add_apply, Matrix.smul_apply]
  ring

/-- Every plane-coordinate change preserves singularity. -/
public theorem theoremPlaneMap_singular
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (T : Tensor3 ℝ 4 4 4)
    (hs : HasFrontalSingularPlane T) :
    HasFrontalSingularPlane (finalPlaneMap Q T) := by
  intro x y z
  rw [theoremPlaneMap_combination]
  exact hs _ _ _

/-- Upper matrix-rank bounds survive every plane-coordinate change. -/
public theorem theoremPlaneMap_upperRank
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (T : Tensor3 ℝ 4 4 4) (r : ℕ)
    (hr : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ r) :
    ∀ x y z : ℝ, (x • finalPlaneMap Q T 0 + y • finalPlaneMap Q T 1 +
      z • finalPlaneMap Q T 2).rank ≤ r := by
  intro x y z
  rw [theoremPlaneMap_combination]
  exact hr _ _ _

/-- A positive-rank plane member can be placed in slice zero. -/
public theorem theoremPlaneMember_first
    (T : Tensor3 ℝ 4 4 4) (x y z : ℝ)
    (hr : 0 < (x • T 0 + y • T 1 + z • T 2).rank) :
    ∃ P Q : Matrix (Fin 3) (Fin 3) ℝ, P * Q = 1 ∧
      finalPlaneMap Q T 0 = x • T 0 + y • T 1 + z • T 2 := by
  have hn : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0 := by
    by_contra h
    push Not at h
    simp [h.1, h.2.1, h.2.2] at hr
  obtain ⟨P, Q, hPQ, hQ⟩ := theoremPlaneRowFrame x y z hn
  refine ⟨P, Q, hPQ, ?_⟩
  have h0 := congrFun hQ 0
  have h1 := congrFun hQ 1
  have h2 := congrFun hQ 2
  simp [finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four, h0, h1, h2]

/-- Spatial equivalence recovers a tensor bound using the inverse matrices. -/
public theorem theoremSpatial_hasRankLe_iff
    (T : Tensor3 ℝ 4 4 4) (L W : BorderMatrix4)
    (hL : IsUnit L) (hW : IsUnit W) (r : ℕ) :
    HasRankLe (fun k ↦ L * T k * W) r ↔ HasRankLe T r := by
  constructor
  · intro h
    have hdL := (Matrix.isUnit_iff_isUnit_det L).mp hL
    have hdW := (Matrix.isUnit_iff_isUnit_det W).mp hW
    have he := hasRankLe_mul_right W⁻¹ (hasRankLe_mul_left L⁻¹ h)
    convert he using 1
    funext k
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul L hdL,
      Matrix.one_mul, Matrix.mul_assoc, Matrix.mul_nonsing_inv W hdW, Matrix.mul_one]
  · intro h
    exact hasRankLe_mul_right W (hasRankLe_mul_left L h)

/-- Spatial equivalence preserves upper matrix rank throughout the plane. -/
public theorem theoremSpatial_upperRank
    (T : Tensor3 ℝ 4 4 4) (L W : BorderMatrix4)
    (hL : IsUnit L) (hW : IsUnit W) (r : ℕ)
    (hr : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ r) :
    ∀ x y z : ℝ, (x • (L * T 0 * W) + y • (L * T 1 * W) +
      z • (L * T 2 * W)).rank ≤ r := by
  intro x y z
  have he : x • (L * T 0 * W) + y • (L * T 1 * W) +
      z • (L * T 2 * W) = L * (x • T 0 + y • T 1 + z • T 2) * W := by
    simp [Matrix.mul_add, Matrix.add_mul]
  rw [he, Matrix.rank_mul_eq_left_of_isUnit_det W _
    ((Matrix.isUnit_iff_isUnit_det W).mp hW),
    Matrix.rank_mul_eq_right_of_isUnit_det L _
    ((Matrix.isUnit_iff_isUnit_det L).mp hL)]
  exact hr x y z

/-- Combine the slice and spatial frames, keeping every transport explicit. -/
public theorem theoremPlane_normalization
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hG : IsUnit (T 3)) (x y z : ℝ)
    (hp : 0 < (x • T 0 + y • T 1 + z • T 2).rank)
    (L W D : BorderMatrix4) (hL : IsUnit L) (hW : IsUnit W)
    (hD : L * (x • T 0 + y • T 1 + z • T 2) * W = D)
    (r : ℕ) (hb : ∀ a b c : ℝ, (a • T 0 + b • T 1 + c • T 2).rank ≤ r) :
    ∃ S : Tensor3 ℝ 4 4 4, S 0 = D ∧ HasFrontalSingularPlane S ∧
      IsUnit (S 3) ∧ (∀ n, HasRankLe S n ↔ HasRankLe T n) ∧
      ∀ a b c : ℝ, (a • S 0 + b • S 1 + c • S 2).rank ≤ r := by
  obtain ⟨P, Q, hPQ, hfirst⟩ := theoremPlaneMember_first T x y z hp
  let R := finalPlaneMap Q T
  let S : Tensor3 ℝ 4 4 4 := fun k ↦ L * R k * W
  have hR : HasFrontalSingularPlane R := theoremPlaneMap_singular Q T hs
  refine ⟨S, ?_, singularPlane_mul_left_right R hR L W, ?_, ?_, ?_⟩
  · change L * finalPlaneMap Q T 0 * W = D
    rw [hfirst, hD]
  · change IsUnit (L * finalPlaneMap Q T 3 * W)
    rw [finalPlaneMap_fourth]
    exact (hL.mul hG).mul hW
  · intro n
    exact (theoremSpatial_hasRankLe_iff R L W hL hW n).trans
      (finalPlaneMap_hasRankLe_iff P Q hPQ T n)
  · exact theoremSpatial_upperRank R L W hL hW r
      (theoremPlaneMap_upperRank Q T r hb)

/-- An upper-rank-two plane with a rank-two member has a regular frame. -/
public theorem theoremRankTwo_normalization
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hG : IsUnit (T 3))
    (hb : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2)
    (hw : ∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 2) :
    ∃ S : Tensor3 ℝ 4 4 4,
      S 0 = singularPlaneRankTwoFrame ∧ HasFrontalSingularPlane S ∧
      IsUnit (S 3) ∧ (∀ n, HasRankLe S n ↔ HasRankLe T n) ∧
      ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2 := by
  obtain ⟨x, y, z, hr⟩ := hw
  obtain ⟨L, W, hL, hW, he⟩ := singularPlane_rankTwo_matrix_frame _ hr
  exact theoremPlane_normalization T hs hG x y z (by omega)
    L W singularPlaneRankTwoFrame hL hW he 2 hb

/-- A rank-three member has a regular frame without independence assumptions. -/
public theorem theoremRankThree_normalization
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hG : IsUnit (T 3))
    (hw : ∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 3) :
    ∃ S : Tensor3 ℝ 4 4 4,
      S 0 = singularSliceRankThree ∧ HasFrontalSingularPlane S ∧
      IsUnit (S 3) ∧ (∀ n, HasRankLe S n ↔ HasRankLe T n) ∧
      ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 3 := by
  obtain ⟨x, y, z, hr⟩ := hw
  obtain ⟨L, W, hL, hW, he⟩ := singularPlane_rank_three_matrix_frame T x y z hr
  exact theoremPlane_normalization T hs hG x y z (by omega)
    L W singularSliceRankThree hL hW he 3
    (singularPlane_combination_rank_le_three T hs)

/-- Both conclusions of the minor calculation hold in the rank-two frame. -/
public theorem theoremRankTwo_borderIdentities
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2) :
    (∀ k : Fin 3, ∀ i j : Fin 4, 2 ≤ i.val → 2 ≤ j.val →
      S k.castSucc i j = 0) ∧
    ∀ y z : ℝ, completeLowerLeftBlock (y • S 1 + z • S 2) *
      completeUpperRightBlock (y • S 1 + z • S 2) = 0 := by
  exact ⟨singularPlane_rankTwo_normalized_generators_corner_zero S h0 hb,
    completeRankTwoPencilProduct S h0 hb⟩

/-- The rank-three frame supplies the corner and the full pencil pairing. -/
public theorem theoremRankThree_borderIdentities
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularSliceRankThree)
    (hs : HasFrontalSingularPlane S) :
    (∀ y z : ℝ, (y • S 1 + z • S 2) 3 3 = 0) ∧
    ∀ y z : ℝ,
      dotProduct (y • SingularThreeSpace.rowBorder (S 1) +
        z • SingularThreeSpace.rowBorder (S 2))
        (y • SingularThreeSpace.columnBorder (S 1) +
        z • SingularThreeSpace.columnBorder (S 2)) = 0 := by
  have h : SingularThreeSpace.SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hs t y z
  exact ⟨SingularThreeSpace.pencil_corner_zero _ _ h,
    SingularThreeSpace.pencil_pairing_zero _ _ h⟩

/-- The remaining upper-rank-two obligation can be restricted to the frame. -/
public theorem regularRankLeTwoPlane_hasRankLe_eight_of_normalized
    (htwo : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularPlaneRankTwoFrame → HasFrontalSingularPlane S →
      IsUnit (S 3) →
      (∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2) →
      HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hG : IsUnit (T 3))
    (hb : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2) :
    HasRankLe T 8 := by
  by_cases h8 : HasRankLe T 8
  · exact h8
  obtain ⟨S, h0, hS, hSG, he, hSb⟩ := theoremRankTwo_normalization T hs hG hb
    (finalRankTwoCounterexample_witness T hb h8)
  exact (he 8).mp (htwo S h0 hS hSG hSb)

/-- The remaining rank-three obligation can likewise be restricted to the frame. -/
public theorem regularRankThreePlane_hasRankLe_eight_of_normalized
    (hthree : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularSliceRankThree → HasFrontalSingularPlane S →
      IsUnit (S 3) → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hG : IsUnit (T 3))
    (hw : ∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 3) :
    HasRankLe T 8 := by
  obtain ⟨S, h0, hS, hSG, he, _⟩ := theoremRankThree_normalization T hs hG hw
  exact (he 8).mp (hthree S h0 hS hSG)

/-- Assembly after the two normalized border bounds have been supplied. -/
public theorem singularThreeSpace_hasRankLe_eight_of_normalized
    (htwo : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularPlaneRankTwoFrame → HasFrontalSingularPlane S →
      IsUnit (S 3) →
      (∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2) →
      HasRankLe S 8)
    (hthree : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularSliceRankThree → HasFrontalSingularPlane S →
      IsUnit (S 3) → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T) :
    HasRankLe T 8 := by
  apply completePlaneBound_of_regularFourth ?_ T hs
  intro S hS _ hdS
  have hG : IsUnit (S 3) :=
    (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdS)
  rcases singularPlane_low_rank_or_rank_three S hS with hb | hw
  · exact regularRankLeTwoPlane_hasRankLe_eight_of_normalized htwo S hS hG hb
  · exact regularRankThreePlane_hasRankLe_eight_of_normalized hthree S hS hG hw

/-- The same two normalized border bounds suffice in all three modes. -/
public theorem full_mode_invariant_plane_hasRankLe_eight_of_normalized
    (htwo : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularPlaneRankTwoFrame → HasFrontalSingularPlane S →
      IsUnit (S 3) →
      (∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2) →
      HasRankLe S 8)
    (hthree : ∀ S : Tensor3 ℝ 4 4 4,
      S 0 = singularSliceRankThree → HasFrontalSingularPlane S →
      IsUnit (S 3) → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasSingularPlaneInSomeMode T) :
    HasRankLe T 8 := by
  exact full_mode_invariant_plane_hasRankLe_eight_of_plane_bound
    (singularThreeSpace_hasRankLe_eight_of_normalized htwo hthree) T hs

end Maxrank444.Real
