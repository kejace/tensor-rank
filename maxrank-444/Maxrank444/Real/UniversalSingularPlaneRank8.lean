module

public import Maxrank444.Real.SingularPlaneTypeNCompleteUnconditional
public import Maxrank444.Real.SingularThreeSpaceComplete
import Maxrank444.Real.FullPlaneAndRank2CurveRank8
import Maxrank444.Real.IdenticallySingularReal444
import Maxrank444.Real.NonDiv443Rank3
import Maxrank444.Real.SO4SubspaceRank7
import Mathlib.Tactic

/-!
# Singular-plane assembly and the outstanding classification

Type (N) now has an unconditional bound. This module proves that all the
explicit normal forms, their images, and their mode permutations have rank
at most eight. It also proves the low-rank/rank-three dichotomy and the
rank-three matrix normalization.

The universal classification of singular three-spaces is not proved here.
`SingularPlaneStructuralClassification` states that remaining obligation;
the theorems with `_of_classification` explicitly take it as an input.
In particular this file does not assert the two unconditional universal
rank bounds requested in the mission. R49's initial compression hypothesis
is stronger than singularity of a three-space and cannot be dropped by
applying its Type (N) normalization.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Singularity of the specified first three frontal directions. -/
public def HasFrontalSingularPlane (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).det = 0

/-- The specified three-space is singular in at least one tensor mode. -/
public def HasSingularPlaneInSomeMode (T : Tensor3 ℝ 4 4 4) : Prop :=
  HasFrontalSingularPlane T ∨ HasFrontalSingularPlane (mode2 T) ∨
    HasFrontalSingularPlane (mode3 T)

/-- All singular frontal combinations have matrix rank at most three. -/
public theorem singularPlane_combination_rank_le_three
    (T : Tensor3 ℝ 4 4 4) (h : HasFrontalSingularPlane T)
    (x y z : ℝ) : (x • T 0 + y • T 1 + z • T 2).rank ≤ 3 := by
  exact matrix_rank_le_of_det_eq_zero _ (h x y z)

/-- Exhaustive rank split, without assuming independent generators. -/
public theorem singularPlane_low_rank_or_rank_three
    (T : Tensor3 ℝ 4 4 4) (h : HasFrontalSingularPlane T) :
    (∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2) ∨
      (∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 3) := by
  by_cases hl : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2
  · exact Or.inl hl
  · push Not at hl
    obtain ⟨x, y, z, hr⟩ := hl
    have hb := singularPlane_combination_rank_le_three T h x y z
    exact Or.inr ⟨x, y, z, by omega⟩

/-- A rank-three combination admits the prescribed matrix normal form.
This concerns row and column coordinates; it does not classify its borders. -/
public theorem singularPlane_rank_three_matrix_frame
    (T : Tensor3 ℝ 4 4 4) (x y z : ℝ)
    (hr : (x • T 0 + y • T 1 + z • T 2).rank = 3) :
    ∃ L W : BorderMatrix4, IsUnit L ∧ IsUnit W ∧
      L * (x • T 0 + y • T 1 + z • T 2) * W = singularSliceRankThree := by
  obtain ⟨L, W, hL, hW, he⟩ := real_rankThree_normal_form _ hr
  refine ⟨L, W, hL, hW, he.trans ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- Singularity of the three-space survives arbitrary row and column maps. -/
public theorem singularPlane_mul_left_right
    (T : Tensor3 ℝ 4 4 4) (h : HasFrontalSingularPlane T)
    (L W : BorderMatrix4) :
    HasFrontalSingularPlane (fun i ↦ L * T i * W) := by
  intro x y z
  have he : x • (L * T 0 * W) + y • (L * T 1 * W) +
      z • (L * T 2 * W) = L * (x • T 0 + y • T 1 + z • T 2) * W := by
    simp [Matrix.mul_add, Matrix.add_mul]
  rw [he, Matrix.det_mul, Matrix.det_mul, h x y z]
  ring

/-- Concrete closed families. The constructors carry actual matrix identities
or kernel conditions, rather than an assumed tensor-rank bound. -/
public inductive SingularPlaneRank8Form (T : Tensor3 ℝ 4 4 4) : Prop
  | commonKernel (k : Fin 4 → ℝ) (hk : k ≠ 0)
      (he : ∀ i : Fin 3, T i.castSucc *ᵥ k = 0)
  | commonCokernel (k : Fin 4 → ℝ) (hk : k ≠ 0)
      (he : ∀ i : Fin 3, k ᵥ* T i.castSucc = 0)
  | typeI (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : BorderMatrix4)
      (he : TypeNFinalTransport T (typeIGeneralTensor Ψ β G))
  | typeN (p : TypeNParams) (he : TypeNFinalTransport T (typeNTensor p))
  | zeroCorner (S : Tensor3 ℝ 4 4 4)
      (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → S k i j = 0)
      (he : TypeNFinalTransport T S)
  | alternating (S : Tensor3 ℝ 4 4 4)
      (hs : ∀ k, (S k).transpose = -(S k)) (he : TypeNFinalTransport T S)

/-- Each listed normal form has an unconditional tensor-rank bound. -/
public theorem singularPlane_rank8Form_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h : SingularPlaneRank8Form T) : HasRankLe T 8 := by
  cases h with
  | commonKernel k hk he =>
    exact singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel T
      (Or.inl ⟨k, hk, he⟩)
  | commonCokernel k hk he =>
    exact singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel T
      (Or.inr ⟨k, hk, he⟩)
  | typeI Ψ β G he =>
    exact typeNFinalTransport_hasRankLe he
      (singularPlane_typeI_raw_hasRankLe_eight Ψ β G)
  | typeN p he =>
    exact typeNFinalTransport_hasRankLe he
      (singularPlane_typeN_unconditional_hasRankLe_eight p)
  | zeroCorner S hz he =>
    exact typeNFinalTransport_hasRankLe he (zeroCorner_444_hasRankLe_eight S hz)
  | alternating S hs he =>
    exact typeNFinalTransport_hasRankLe he
      (hasRankLe_mono (so4_fourSlice_hasRankLe_seven S hs) (by omega))

/-- The structural input still needed for the universal plane theorem.
Dependent and identically singular four-slice spaces are handled separately. -/
public def SingularPlaneStructuralClassification : Prop :=
  ∀ T : Tensor3 ℝ 4 4 4, HasFrontalSingularPlane T →
    LinearIndependent ℝ T →
    (∃ c : Fin 4 → ℝ, (∑ i, c i • T i).det ≠ 0) →
    SingularPlaneRank8Form T

/-- Explicit assembly of the singular-three-space bound from classification. -/
public theorem singularThreeSpace_hasRankLe_eight_of_classification
    (hc : SingularPlaneStructuralClassification)
    (T : Tensor3 ℝ 4 4 4) (hU : HasFrontalSingularPlane T) : HasRankLe T 8 := by
  by_cases hi : LinearIndependent ℝ T
  · by_cases hr : ∃ c : Fin 4 → ℝ, (∑ i, c i • T i).det ≠ 0
    · exact singularPlane_rank8Form_hasRankLe_eight T (hc T hU hi hr)
    · apply identically_singular_real_444_hasRankLe_eight T
      simpa only [not_exists, not_not] using hr
  · exact rankTwoLine_hasRankLe_eight_of_dependent_slices T hi

/-- Classification is sufficient for the existing universal frontal interface. -/
public theorem singularPlaneBound_of_structural_classification
    (hc : SingularPlaneStructuralClassification) : SingularPlaneBound := by
  intro T hU
  exact singularThreeSpace_hasRankLe_eight_of_classification hc T hU

/-- Mode invariance requires only the frontal-plane theorem as input. -/
public theorem full_mode_invariant_plane_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hs : HasSingularPlaneInSomeMode T) : HasRankLe T 8 := by
  rcases hs with hs | hs | hs
  · exact hPlane T hs
  · exact (hasRankLe_mode2_iff T).mp (hPlane (mode2 T) hs)
  · exact (hasRankLe_mode3_iff T).mp (hPlane (mode3 T) hs)

/-- The mode-invariant assembly from the same explicit structural input. -/
public theorem full_mode_invariant_plane_hasRankLe_eight_of_classification
    (hc : SingularPlaneStructuralClassification) (T : Tensor3 ℝ 4 4 4)
    (hs : HasSingularPlaneInSomeMode T) : HasRankLe T 8 := by
  exact full_mode_invariant_plane_hasRankLe_eight_of_plane_bound
    (singularPlaneBound_of_structural_classification hc) T hs

/-- Passing to arbitrary modes adds no independent mathematical obligation. -/
public theorem singularPlaneBound_iff_full_mode_invariant :
    SingularPlaneBound ↔
      ∀ T : Tensor3 ℝ 4 4 4, HasSingularPlaneInSomeMode T → HasRankLe T 8 := by
  constructor
  · exact full_mode_invariant_plane_hasRankLe_eight_of_plane_bound
  · intro h T hs
    exact h T (Or.inl hs)

/-- A closed frontal normal form in any mode suffices unconditionally. -/
public theorem full_mode_invariant_rank8Form_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (h : SingularPlaneRank8Form T ∨ SingularPlaneRank8Form (mode2 T) ∨
      SingularPlaneRank8Form (mode3 T)) : HasRankLe T 8 := by
  rcases h with h | h | h
  · exact singularPlane_rank8Form_hasRankLe_eight T h
  · exact (hasRankLe_mode2_iff T).mp
      (singularPlane_rank8Form_hasRankLe_eight (mode2 T) h)
  · exact (hasRankLe_mode3_iff T).mp
      (singularPlane_rank8Form_hasRankLe_eight (mode3 T) h)

/-- Type (N) also closes after either of the two mode permutations. -/
public theorem full_mode_invariant_typeN_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (h : (∃ p, TypeNFinalTransport T (typeNTensor p)) ∨
      (∃ p, TypeNFinalTransport (mode2 T) (typeNTensor p)) ∨
      (∃ p, TypeNFinalTransport (mode3 T) (typeNTensor p))) : HasRankLe T 8 := by
  apply full_mode_invariant_rank8Form_hasRankLe_eight
  rcases h with ⟨p, hp⟩ | ⟨p, hp⟩ | ⟨p, hp⟩
  · exact Or.inl (.typeN p hp)
  · exact Or.inr (Or.inl (.typeN p hp))
  · exact Or.inr (Or.inr (.typeN p hp))

/-- Four rank-at-most-two slices close without any singular-space classification.
A rank-at-most-two hypothesis on only the first three slices is weaker. -/
public theorem full_mode_invariant_four_low_rank_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (h : (∀ i, (T i).rank ≤ 2) ∨
      (∀ i, (mode2 T i).rank ≤ 2) ∨ (∀ i, (mode3 T i).rank ≤ 2)) :
    HasRankLe T 8 := by
  rcases h with h | h | h
  · exact four_rankLeTwo_slices_hasRankLe_eight T h
  · exact (hasRankLe_mode2_iff T).mp
      (four_rankLeTwo_slices_hasRankLe_eight (mode2 T) h)
  · exact (hasRankLe_mode3_iff T).mp
      (four_rankLeTwo_slices_hasRankLe_eight (mode3 T) h)

/-- Any counterexample must have four independent frontal slices. -/
public theorem singularPlane_counterexample_independent
    (T : Tensor3 ℝ 4 4 4) (hn : ¬ HasRankLe T 8) : LinearIndependent ℝ T := by
  by_contra hi
  exact hn (rankTwoLine_hasRankLe_eight_of_dependent_slices T hi)

/-- Any counterexample must have a regular four-slice space. -/
public theorem singularPlane_counterexample_regular
    (T : Tensor3 ℝ 4 4 4) (hn : ¬ HasRankLe T 8) :
    ∃ c : Fin 4 → ℝ, (∑ i, c i • T i).det ≠ 0 := by
  by_contra hr
  apply hn
  apply identically_singular_real_444_hasRankLe_eight T
  simpa only [not_exists, not_not] using hr

/-- No concrete closed normal form can occur in a counterexample. -/
public theorem singularPlane_counterexample_no_rank8Form
    (T : Tensor3 ℝ 4 4 4) (hn : ¬ HasRankLe T 8) :
    ¬ SingularPlaneRank8Form T := by
  intro h
  exact hn (singularPlane_rank8Form_hasRankLe_eight T h)

/-- The low-rank/rank-three distinction persists after all elementary exclusions.
This theorem records the precise unresolved alternatives. -/
public theorem singularPlane_counterexample_reduction
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hn : ¬ HasRankLe T 8) :
    LinearIndependent ℝ T ∧
    (∃ c : Fin 4 → ℝ, (∑ i, c i • T i).det ≠ 0) ∧
    (¬ SingularPlaneRank8Form T) ∧
    ((∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2) ∨
      (∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 3)) := by
  exact ⟨singularPlane_counterexample_independent T hn,
    singularPlane_counterexample_regular T hn,
    singularPlane_counterexample_no_rank8Form T hn,
    singularPlane_low_rank_or_rank_three T hs⟩

/-- A singular hyperplane can be specified by an arbitrary linear functional
in any of the three modes. Its coefficients need not be coordinate vectors. -/
public def HasSingularHyperplaneInSomeMode (T : Tensor3 ℝ 4 4 4) : Prop :=
  (∃ l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
    ∀ v, l v = 0 → (∑ i, v i • T i).det = 0) ∨
  (∃ l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
    ∀ v, l v = 0 → (∑ i, v i • mode2 T i).det = 0) ∨
  (∃ l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
    ∀ v, l v = 0 → (∑ i, v i • mode3 T i).det = 0)

/-- The arbitrary-coordinate version of mode-invariant assembly. -/
public theorem full_mode_invariant_hyperplane_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hs : HasSingularHyperplaneInSomeMode T) : HasRankLe T 8 := by
  rcases hs with ⟨l, hs⟩ | ⟨l, hs⟩ | ⟨l, hs⟩
  · exact singularPlane_linearFactor_hasRankLe_eight_of_plane_bound hPlane T l hs
  · exact singularPlane_mode2_linearFactor_hasRankLe_eight_of_plane_bound hPlane T l hs
  · exact singularPlane_mode3_linearFactor_hasRankLe_eight_of_plane_bound hPlane T l hs

/-- A frontal singular three-space gives a hyperplane specified by the last
coordinate functional, even if the three matrices are dependent. -/
public theorem frontalSingularPlane_hasSingularHyperplane
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T) :
    HasSingularHyperplaneInSomeMode T := by
  left
  refine ⟨LinearMap.proj 3, ?_⟩
  intro v hv
  change v 3 = 0 at hv
  simpa [Fin.sum_univ_four, hv] using hs (v 0) (v 1) (v 2)

/-- The arbitrary-coordinate, arbitrary-mode formulation has exactly the
strength of the frontal universal plane bound. -/
public theorem singularPlaneBound_iff_full_mode_hyperplane :
    SingularPlaneBound ↔
      ∀ T : Tensor3 ℝ 4 4 4, HasSingularHyperplaneInSomeMode T → HasRankLe T 8 := by
  constructor
  · exact full_mode_invariant_hyperplane_hasRankLe_eight_of_plane_bound
  · intro h T hs
    exact h T (frontalSingularPlane_hasSingularHyperplane T hs)

/-- Structural classification would also close arbitrary hyperplanes in every
mode; the same missing input is displayed in this formulation. -/
public theorem full_mode_invariant_hyperplane_hasRankLe_eight_of_classification
    (hc : SingularPlaneStructuralClassification) (T : Tensor3 ℝ 4 4 4)
    (hs : HasSingularHyperplaneInSomeMode T) : HasRankLe T 8 := by
  exact full_mode_invariant_hyperplane_hasRankLe_eight_of_plane_bound
    (singularPlaneBound_of_structural_classification hc) T hs

/-- Transposing every matrix preserves the singular three-space condition. -/
public theorem frontalSingularPlane_transpose
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T) :
    HasFrontalSingularPlane (fun i ↦ (T i).transpose) := by
  intro x y z
  have he : x • (T 0).transpose + y • (T 1).transpose + z • (T 2).transpose =
      (x • T 0 + y • T 1 + z • T 2).transpose := by
    simp
  rw [he, Matrix.det_transpose]
  exact hs x y z

end Maxrank444.Real
