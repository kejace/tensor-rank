module

public import Maxrank444.Real.FullModeInvariantPlaneUnconditional
import Mathlib.Tactic

/-!
# Coordinate reductions for the full mode-invariant plane problem

The regular fourth-slice replacement and the upper-rank-one case are proved
here. These reductions do not supply the remaining general border
normalization needed for the unconditional plane bound.
General border frames remain a separate classification obligation.
The rank-two section extracts the zero block product for every pencil member
and separates its two square coefficients and mixed coefficient.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Replace only the fourth slice by the prescribed combination. -/
public def completeRegularSliceChange (c : Fin 4 → ℝ)
    (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  ![T 0, T 1, T 2, ∑ i, c i • T i]

/-- A regular combination lies outside the singular frontal plane. -/
public theorem completeRegularCoefficient_ne_zero
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (c : Fin 4 → ℝ) (hc : (∑ i, c i • T i).det ≠ 0) : c 3 ≠ 0 := by
  intro hz
  apply hc
  simpa [Fin.sum_univ_four, hz] using hs (c 0) (c 1) (c 2)

/-- The replacement preserves the specified singular plane exactly. -/
public theorem completeRegularSliceChange_singular_iff
    (T : Tensor3 ℝ 4 4 4) (c : Fin 4 → ℝ) :
    HasFrontalSingularPlane (completeRegularSliceChange c T) ↔
      HasFrontalSingularPlane T := by
  rfl

/-- The replacement is itself a slice map. -/
public theorem completeRegularSliceChange_hasRankLe
    (T : Tensor3 ℝ 4 4 4) (c : Fin 4 → ℝ) {r : ℕ}
    (h : HasRankLe T r) : HasRankLe (completeRegularSliceChange c T) r := by
  have hm := hasRankLe_slice_map
    (!![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0;
      c 0, c 1, c 2, c 3] : BorderMatrix4) h
  convert hm using 1
  funext k
  fin_cases k <;> simp [completeRegularSliceChange, Fin.sum_univ_four]

/-- The explicit inverse slice map transports every tensor rank bound back. -/
public theorem completeRegularSliceChange_hasRankLe_iff
    (T : Tensor3 ℝ 4 4 4) (c : Fin 4 → ℝ) (hc : c 3 ≠ 0) (r : ℕ) :
    HasRankLe (completeRegularSliceChange c T) r ↔ HasRankLe T r := by
  constructor
  · intro h
    have hm := hasRankLe_slice_map
      (!![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0;
        -(c 0 / c 3), -(c 1 / c 3), -(c 2 / c 3), (c 3)⁻¹] : BorderMatrix4) h
    convert hm using 1
    funext k i j
    fin_cases k <;>
      simp [completeRegularSliceChange, Fin.sum_univ_four,
        Matrix.add_apply, Matrix.smul_apply]
    field_simp [hc]
    ring
  · exact completeRegularSliceChange_hasRankLe T c

/-- Independence also survives the regular fourth-slice replacement. -/
public theorem completeRegularSliceChange_independent
    (T : Tensor3 ℝ 4 4 4) (c : Fin 4 → ℝ) (hc : c 3 ≠ 0)
    (hi : LinearIndependent ℝ T) :
    LinearIndependent ℝ (completeRegularSliceChange c T) := by
  apply Fintype.linearIndependent_iff.mpr
  intro a ha k
  let b : Fin 4 → ℝ :=
    ![a 0 + a 3 * c 0, a 1 + a 3 * c 1, a 2 + a 3 * c 2, a 3 * c 3]
  have hb : ∑ i, b i • T i = 0 := by
    calc
      ∑ i, b i • T i = ∑ i, a i • completeRegularSliceChange c T i := by
        ext i j
        simp [b, completeRegularSliceChange, Fin.sum_univ_four,
          Matrix.add_apply, Matrix.smul_apply]
        ring
      _ = 0 := ha
  have hz := Fintype.linearIndependent_iff.mp hi b hb
  have ha3 : a 3 = 0 := (mul_eq_zero.mp (hz 3)).resolve_right hc
  fin_cases k
  · simpa [b, ha3] using hz 0
  · simpa [b, ha3] using hz 1
  · simpa [b, ha3] using hz 2
  · exact ha3

/-- A regular slice can be placed last without changing the plane or rank. -/
public theorem completeRegularFourthSlice
    (T : Tensor3 ℝ 4 4 4) (hs : HasFrontalSingularPlane T)
    (hi : LinearIndependent ℝ T)
    (hr : ∃ c : Fin 4 → ℝ, (∑ i, c i • T i).det ≠ 0) :
    ∃ S : Tensor3 ℝ 4 4 4,
      (∀ k : Fin 3, S k.castSucc = T k.castSucc) ∧
      HasFrontalSingularPlane S ∧ LinearIndependent ℝ S ∧
      (S 3).det ≠ 0 ∧ (∀ r, HasRankLe S r ↔ HasRankLe T r) := by
  obtain ⟨c, hc⟩ := hr
  have hc3 := completeRegularCoefficient_ne_zero T hs c hc
  refine ⟨completeRegularSliceChange c T, ?_, hs,
    completeRegularSliceChange_independent T c hc3 hi, hc, ?_⟩
  · intro k
    fin_cases k <;> rfl
  · exact completeRegularSliceChange_hasRankLe_iff T c hc3

/-- Three rank-at-most-one slices and an arbitrary fourth need seven terms. -/
public theorem completeThreeRankOne_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 4)
    (h : ∀ k : Fin 3, (T k.castSucc).rank ≤ 1) : HasRankLe T 7 := by
  have h0 := hasRankLe_mono
    (hasRankLe_matrix_smul (T 0) (Pi.single 0 1 : Fin 4 → ℝ)) (h 0)
  have h1 := hasRankLe_mono
    (hasRankLe_matrix_smul (T 1) (Pi.single 1 1 : Fin 4 → ℝ)) (h 1)
  have h2 := hasRankLe_mono
    (hasRankLe_matrix_smul (T 2) (Pi.single 2 1 : Fin 4 → ℝ)) (h 2)
  have h3 : HasRankLe (fun k ↦ (Pi.single 3 1 : Fin 4 → ℝ) k • T 3) 4 := hasRankLe_mono
    (hasRankLe_matrix_smul (T 3) (Pi.single 3 1 : Fin 4 → ℝ))
    (by simpa using Matrix.rank_le_card_width (T 3))
  convert hasRankLe_add (hasRankLe_add (hasRankLe_add h0 h1) h2) h3 using 1
  funext k
  fin_cases k <;> simp [Pi.single_apply]

/-- In particular the entire upper-rank-one plane case is closed. -/
public theorem completeUpperRankOnePlane_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (h : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 1) :
    HasRankLe T 8 := by
  apply hasRankLe_mono (completeThreeRankOne_hasRankLe_seven T ?_) (by decide)
  intro k
  fin_cases k
  · simpa using h 1 0 0
  · simpa using h 0 1 0
  · simpa using h 0 0 1

/-- The seven-term bound is invariant under the two auxiliary mode changes.
Only the three displayed slices are constrained; the fourth stays arbitrary.
This also covers dependent singular planes without a regularity assumption. -/
public theorem completeThreeRankOneModes_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 4)
    (h : (∀ k : Fin 3, (T k.castSucc).rank ≤ 1) ∨
      (∀ k : Fin 3, (mode2 T k.castSucc).rank ≤ 1) ∨
      (∀ k : Fin 3, (mode3 T k.castSucc).rank ≤ 1)) : HasRankLe T 7 := by
  rcases h with h | h | h
  · exact completeThreeRankOne_hasRankLe_seven T h
  · exact (hasRankLe_mode2_iff T).mp
      (completeThreeRankOne_hasRankLe_seven (mode2 T) h)
  · exact (hasRankLe_mode3_iff T).mp
      (completeThreeRankOne_hasRankLe_seven (mode3 T) h)

/-- The upper-right two-by-two block in rank-two coordinates. -/
public def completeUpperRightBlock (M : BorderMatrix4) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j ↦ M (i.castAdd 2) (j.natAdd 2)

/-- The lower-left two-by-two block in rank-two coordinates. -/
public def completeLowerLeftBlock (M : BorderMatrix4) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j ↦ M (i.natAdd 2) (j.castAdd 2)

/-- The off-diagonal pencil blocks have zero product for every parameter. -/
public theorem completeRankTwoPencilProduct
    (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = singularPlaneRankTwoFrame)
    (h : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2)
    (y z : ℝ) :
    completeLowerLeftBlock (y • T 1 + z • T 2) *
      completeUpperRightBlock (y • T 1 + z • T 2) = 0 := by
  have hb (x : ℝ) :
      (x • singularPlaneRankTwoFrame + (y • T 1 + z • T 2)).rank ≤ 2 := by
    simpa only [h0, add_assoc] using h x y z
  ext i j
  have hp := singularPlane_rankTwo_pencil_pairing_zero
    (y • T 1 + z • T 2) hb (i.natAdd 2) (j.natAdd 2)
    (Fin.le_coe_natAdd 2 i) (Fin.le_coe_natAdd 2 j)
  simpa [completeLowerLeftBlock, completeUpperRightBlock,
    Matrix.mul_apply, Fin.sum_univ_two] using hp

/-- Separate the two square coefficients and the polarized mixed coefficient. -/
public theorem completeRankTwoBlockRelations
    (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = singularPlaneRankTwoFrame)
    (h : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2) :
    completeLowerLeftBlock (T 1) * completeUpperRightBlock (T 1) = 0 ∧
    completeLowerLeftBlock (T 2) * completeUpperRightBlock (T 2) = 0 ∧
    completeLowerLeftBlock (T 1) * completeUpperRightBlock (T 2) +
      completeLowerLeftBlock (T 2) * completeUpperRightBlock (T 1) = 0 := by
  have hB := completeRankTwoPencilProduct T h0 h 1 0
  have hC := completeRankTwoPencilProduct T h0 h 0 1
  simp only [one_smul, zero_smul, add_zero, zero_add] at hB hC
  refine ⟨hB, hC, ?_⟩
  ext i j
  have hBij := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j) hB
  have hCij := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j) hC
  have hMij := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j)
    (completeRankTwoPencilProduct T h0 h 1 1)
  simp [completeLowerLeftBlock, completeUpperRightBlock,
    Matrix.mul_apply, Fin.sum_univ_two] at hBij hCij hMij ⊢
  linear_combination hMij - hBij - hCij

/-- Only independent tensors with an invertible fourth slice remain.
The hypothesis here is the remaining rank bound, rather than a consequence
of the coordinate reductions above. -/
public theorem completePlaneBound_of_regularFourth
    (hregular : ∀ S : Tensor3 ℝ 4 4 4,
      HasFrontalSingularPlane S → LinearIndependent ℝ S →
      (S 3).det ≠ 0 → HasRankLe S 8) : SingularPlaneBound := by
  intro T hs
  by_cases h8 : HasRankLe T 8
  · exact h8
  · obtain ⟨S, _, hS, hiS, hdS, he⟩ := completeRegularFourthSlice T hs
      (singularPlane_counterexample_independent T h8)
      (singularPlane_counterexample_regular T h8)
    exact (he 8).mp (hregular S hS hiS hdS)

/-- The same single remaining input suffices in every mode. -/
public theorem completeModes_of_regularFourth
    (hregular : ∀ S : Tensor3 ℝ 4 4 4,
      HasFrontalSingularPlane S → LinearIndependent ℝ S →
      (S 3).det ≠ 0 → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasSingularPlaneInSomeMode T) :
    HasRankLe T 8 := by
  exact full_mode_invariant_plane_hasRankLe_eight_of_plane_bound
    (completePlaneBound_of_regularFourth hregular) T hs

end Maxrank444.Real

