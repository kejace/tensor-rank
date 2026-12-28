module

public import Maxrank444.Real.SingularPlaneTypeNReduction
public import Maxrank444.Real.RankTwoLineAndCurveRank8
import Maxrank444.Real.IdenticallySingularReal444
import Mathlib.Tactic

/-!
# Singular-plane assembly: verified reductions

This module records the assembly steps justified by the available interfaces.
It does not assert the unconditional singular-plane theorem.

There are two distinct structural obligations before that theorem can be
assembled. First, an arbitrary singular three-space must be classified and
transported to a proved normal form. Second, the exceptional common-factor
branch for arbitrary `TypeNParams` must be transported to the square families.
Neither transport is a consequence of the rank bounds for the normal forms.

The supplied Type K and Type I results are in `SingularPlaneTypeIRank8`.
The file named `SingularPlaneTypesKI` in the task is absent in this checkout.
`IdenticallySingularReal444` proves the bound under identical singularity of
the entire four-slice tensor; singularity of just three slices is weaker.

The theorems below deliberately retain the structural input where needed.
In particular, no definition of a proposition is used as a proof of it.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The frontal singular-plane bound, isolated as a proposition. -/
def SingularPlaneBound : Prop :=
  ∀ T : Tensor3 ℝ 4 4 4,
    (∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).det = 0) →
      HasRankLe T 8

/-- The quadratic block to which the proved quadratic dichotomy applies. -/
def typeNQuadraticBlock (p : TypeNParams) :
    Fin 2 → Fin 2 → (ℝ × ℝ → ℝ) :=
  fun i j z ↦ typeNQuadMatrix (typeNCore p z.1 z.2) i j

/-- Each entry is a homogeneous binary quadratic. -/
theorem typeNQuadraticBlock_isBinaryQuadratic (p : TypeNParams) (i j : Fin 2) :
    IsBinaryQuadratic (typeNQuadraticBlock p i j) := by
  intro x y
  fin_cases i <;> fin_cases j <;>
    simp [typeNQuadraticBlock, typeNQuadMatrix, typeNCore] <;> ring

/-- All unclosed normal-form cases have a common nonzero semidefinite factor.
This is a necessary condition for failure of the bound, not a classification
of arbitrary singular matrix spaces. -/
theorem typeN_common_factor_of_not_hasRankLe_eight (p : TypeNParams)
    (h : ¬ HasRankLe (typeNTensor p) 8) :
    ∃ (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      IsBinaryQuadratic Q ∧ Q ≠ 0 ∧ BinarySemidefinite Q ∧ C ≠ 0 ∧
        ∀ i j, typeNQuadraticBlock p i j = C i j • Q := by
  rcases quad_matrix_dichotomy (typeNQuadraticBlock p)
      (typeNQuadraticBlock_isBinaryQuadratic p) with hi | hz | hf
  · exact (h (typeN_indefinite_contraction_hasRankLe_eight p hi)).elim
  · apply (h (typeN_zero_minors_hasRankLe_eight p ?_)).elim
    intro x y
    ext i j
    exact congrArg (fun A ↦ A i j (x,y)) hz
  · obtain ⟨Q, C, hQ, hn, hs, he⟩ := hf
    refine ⟨Q, C, hQ, hn, hs, ?_, he⟩
    intro hc
    apply h
    apply typeN_zero_minors_hasRankLe_eight p
    intro x y
    ext i j
    have hh := congrFun (he i j) (x,y)
    simpa [typeNQuadraticBlock, hc] using hh

/-- Once the common-semidefinite-factor case is supplied, the complete
quadratic dichotomy proves the normal-form bound. The remaining premise
includes the transport to the two common-square families. -/
theorem singularPlane_typeN_hasRankLe_eight_of_common_factor
    (p : TypeNParams)
    (hfactor : ∀ (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      IsBinaryQuadratic Q → Q ≠ 0 → BinarySemidefinite Q → C ≠ 0 →
      (∀ i j, typeNQuadraticBlock p i j = C i j • Q) →
        HasRankLe (typeNTensor p) 8) :
    HasRankLe (typeNTensor p) 8 := by
  by_contra h
  obtain ⟨Q, C, hQ, hn, hs, hc, he⟩ :=
    typeN_common_factor_of_not_hasRankLe_eight p h
  exact h (hfactor Q C hQ hn hs hc he)


private theorem singularPlane_kernel_basis
    (l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) :
    ∃ β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ),
      ∀ i : Fin 3, l (β i.castSucc) = 0 := by
  classical
  have hr : Module.finrank ℝ (LinearMap.range l) ≤ 1 := by
    simpa using Submodule.finrank_le (LinearMap.range l)
  have hd : 3 ≤ Module.finrank ℝ (LinearMap.ker l) := by
    have hh := l.finrank_range_add_finrank_ker
    simp only [Module.finrank_pi, Fintype.card_fin] at hh
    omega
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank hd
  have hv' : LinearIndependent ℝ (fun i : Fin 3 ↦ (v i : Fin 4 → ℝ)) :=
    hv.map' _ (Submodule.ker_subtype _)
  obtain ⟨a, ha⟩ := exists_linearIndependent_cons_of_lt_finrank hv' (by simp)
  let γ := basisOfPiSpaceOfLinearIndependent ha
  refine ⟨γ.reindex (Equiv.swap 0 3), ?_⟩
  intro i
  fin_cases i <;>
    simp [Module.Basis.reindex_apply, Equiv.swap_apply_def, γ,
      coe_basisOfPiSpaceOfLinearIndependent]
  all_goals exact (v _).property

/-- A singular hyperplane can be made the first three coefficient directions.
The input `hPlane` is the still-missing universal frontal-plane theorem.
No independence or regularity hypothesis on the tensor is needed for this
coordinate argument. -/
theorem singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hsing : ∀ v, l v = 0 → (∑ i, v i • T i).det = 0) :
    HasRankLe T 8 := by
  classical
  obtain ⟨β, hβ⟩ := singularPlane_kernel_basis l
  let F := Fintype.linearCombination ℝ T
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ F (β k)
  have hu : HasRankLe U 8 := by
    apply hPlane U
    intro x y z
    have hz : l (x • β 0 + y • β 1 + z • β 2) = 0 := by
      have h0 : l (β 0) = 0 := hβ 0
      have h1 : l (β 1) = 0 := hβ 1
      have h2 : l (β 2) = 0 := hβ 2
      simp only [map_add, map_smul, h0, h1, h2, smul_zero, add_zero]
    have he := hsing (x • β 0 + y • β 1 + z • β 2) hz
    change (F (x • β 0 + y • β 1 + z • β 2)).det = 0 at he
    simpa only [map_add, map_smul] using he
  convert hasRankLe_slice_map (fun k j ↦ β.repr (Pi.single k 1) j) hu using 1
  funext k
  have he := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [F]
  simpa only [map_sum, map_smul, hs] using he.symm


/-- The regular, independent hyperplane interface follows from the frontal
plane bound. Its extra hypotheses are unnecessary for this direction. -/
theorem rankTwoLinePlaneTheorem_of_singularPlaneBound
    (hPlane : SingularPlaneBound) : RankTwoLinePlaneTheorem := by
  intro T _ _ l _ hs
  exact singularPlane_linearFactor_hasRankLe_eight_of_plane_bound hPlane T l hs

/-- Conversely, the regular hyperplane interface suffices: dependent frontal
slices and identically singular tensors already have unconditional bounds. -/
theorem singularPlaneBound_of_rankTwoLinePlaneTheorem
    (hPlane : RankTwoLinePlaneTheorem) : SingularPlaneBound := by
  classical
  intro T hs
  by_cases hi : LinearIndependent ℝ T
  · by_cases hr : ∃ c : Fin 4 → ℝ, (∑ k, c k • T k).det ≠ 0
    · apply hPlane T hi hr (LinearMap.proj 3)
      · intro hz
        have he := congrArg
          (fun l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ ↦ l (Pi.single 3 1)) hz
        norm_num at he
      · intro c hc
        change c 3 = 0 at hc
        simpa [Fin.sum_univ_four, hc] using hs (c 0) (c 1) (c 2)
    · apply identically_singular_real_444_hasRankLe_eight T
      simpa only [not_exists, not_not] using hr
  · exact rankTwoLine_hasRankLe_eight_of_dependent_slices T hi

/-- The existing rank-two-plane interface has precisely the strength of the
universal frontal-plane theorem. This equivalence does not prove either side. -/
theorem singularPlaneBound_iff_rankTwoLinePlaneTheorem :
    SingularPlaneBound ↔ RankTwoLinePlaneTheorem :=
  ⟨rankTwoLinePlaneTheorem_of_singularPlaneBound,
    singularPlaneBound_of_rankTwoLinePlaneTheorem⟩

/-- A singular frontal plane after column-mode permutation suffices, provided
the universal plane input has been proved. -/
theorem singularPlane_mode2_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hs : ∀ x y z : ℝ,
      (x • mode2 T 0 + y • mode2 T 1 + z • mode2 T 2).det = 0) :
    HasRankLe T 8 :=
  (hasRankLe_mode2_iff T).mp (hPlane (mode2 T) hs)

/-- The corresponding row-mode permutation of the conditional plane bound. -/
theorem singularPlane_mode3_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hs : ∀ x y z : ℝ,
      (x • mode3 T 0 + y • mode3 T 1 + z • mode3 T 2).det = 0) :
    HasRankLe T 8 :=
  (hasRankLe_mode3_iff T).mp (hPlane (mode3 T) hs)

/-- Hyperplane version in the column mode. -/
theorem singularPlane_mode2_linearFactor_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hs : ∀ v, l v = 0 → (∑ i, v i • mode2 T i).det = 0) :
    HasRankLe T 8 :=
  (hasRankLe_mode2_iff T).mp
    (singularPlane_linearFactor_hasRankLe_eight_of_plane_bound hPlane (mode2 T) l hs)

/-- Hyperplane version in the row mode. -/
theorem singularPlane_mode3_linearFactor_hasRankLe_eight_of_plane_bound
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (l : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hs : ∀ v, l v = 0 → (∑ i, v i • mode3 T i).det = 0) :
    HasRankLe T 8 :=
  (hasRankLe_mode3_iff T).mp
    (singularPlane_linearFactor_hasRankLe_eight_of_plane_bound hPlane (mode3 T) l hs)


/-- The common-kernel and common-cokernel plane cases are unconditional.
The first three slices need not be independent, and the last is arbitrary. -/
theorem singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel
    (T : Tensor3 ℝ 4 4 4)
    (hk : (∃ k : Fin 4 → ℝ, k ≠ 0 ∧
        ∀ i : Fin 3, T i.castSucc *ᵥ k = 0) ∨
      (∃ k : Fin 4 → ℝ, k ≠ 0 ∧
        ∀ i : Fin 3, k ᵥ* T i.castSucc = 0)) :
    HasRankLe T 8 := by
  have ht : HasRankLe (![T 0, T 1, T 2, T 3] : Tensor3 ℝ 4 4 4) 8 := by
    rcases hk with ⟨k, hn, he⟩ | ⟨k, hn, he⟩
    · exact singularPlane_typeK_hasRankLe_eight
        (fun i ↦ T i.castSucc) (T 3) k hn he
    · exact singularPlane_typeK_transpose_hasRankLe_eight
        (fun i ↦ T i.castSucc) (T 3) k hn he
  convert ht using 1
  funext i
  fin_cases i <;> rfl


end Maxrank444.Real
