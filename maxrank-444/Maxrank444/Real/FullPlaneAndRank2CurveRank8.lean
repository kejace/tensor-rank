module

public import Maxrank444.UpperBound.MaxRank443
import Mathlib.Tactic

/-!
# Elementary reductions for the rank-two locus

This file proves the full-span branch without any analytic geometry: four
rank-at-most-two generators give eight rank-one terms. In particular, a
four-dimensional span of the rank-two locus need not be ruled out by a
secant argument.

The two unconditional assembly theorems are not asserted here. The current
singular-three-space interfaces still lack a universal classification, and
the Type N interface still requires a normalization certificate. The
infinite-locus argument in dimensions two and three also requires additional
geometry; infinitude of a set is not an analytic-arc certificate.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

/-- Rank-at-most-two matrices in the frontal slice space. This is the affine
cone, so infinitude of this set alone does not express projective infinitude. -/
def rankLeTwoSliceLocus (T : Tensor3 ℝ 4 4 4) :
    Set (Matrix (Fin 4) (Fin 4) ℝ) :=
  {S | S ∈ Submodule.span ℝ (Set.range T) ∧ S.rank ≤ 2}

/-- Four frontal matrices of rank at most two use at most eight terms. -/
public theorem four_rankLeTwo_slices_hasRankLe_eight
    (S : Tensor3 ℝ 4 4 4) (hS : ∀ i, (S i).rank ≤ 2) :
    HasRankLe S 8 := by
  have h (i : Fin 4) := hasRankLe_mono
    (hasRankLe_matrix_smul (S i) (Pi.single i 1 : Fin 4 → ℝ)) (hS i)
  convert hasRankLe_add (hasRankLe_add (hasRankLe_add (h 0) (h 1)) (h 2)) (h 3)
    using 1
  funext i
  fin_cases i <;> simp [Pi.single_apply]

/-- A spanning family of four low-rank matrices suffices. No independence,
regularity, or singular-chord hypotheses are necessary. -/
public theorem rank_le_eight_of_four_rankLeTwo_spanning
    (T S : Tensor3 ℝ 4 4 4) (hS : ∀ i, (S i).rank ≤ 2)
    (hspan : ∀ i, T i ∈ Submodule.span ℝ (Set.range S)) :
    HasRankLe T 8 := by
  classical
  have hc (i : Fin 4) : ∃ c : Fin 4 → ℝ, ∑ j, c j • S j = T i :=
    (Submodule.mem_span_range_iff_exists_fun ℝ).mp (hspan i)
  choose c hc using hc
  convert hasRankLe_slice_map c (four_rankLeTwo_slices_hasRankLe_eight S hS)
    using 1
  funext i
  exact (hc i).symm

/-- The rank-two locus spans a subspace of the frontal slice space. -/
public theorem rankLeTwoSliceLocus_span_le (T : Tensor3 ℝ 4 4 4) :
    Submodule.span ℝ (rankLeTwoSliceLocus T) ≤
      Submodule.span ℝ (Set.range T) := by
  apply Submodule.span_le.mpr
  intro S hS
  exact hS.1

/-- The affine rank-two locus has span dimension at most four. -/
public theorem rankLeTwoSliceLocus_finrank_le_four (T : Tensor3 ℝ 4 4 4) :
    Module.finrank ℝ (Submodule.span ℝ (rankLeTwoSliceLocus T)) ≤ 4 := by
  calc
    _ ≤ Module.finrank ℝ (Submodule.span ℝ (Set.range T)) :=
      Submodule.finrank_mono (rankLeTwoSliceLocus_span_le T)
    _ ≤ 4 := by simpa [Set.finrank] using finrank_range_le_card T

/-- Dimension four of the low-rank span closes directly by a four-element
generating family selected from the locus itself. -/
public theorem rank_le_eight_of_rankLeTwo_locus_finrank_four
    (T : Tensor3 ℝ 4 4 4)
    (hd : Module.finrank ℝ (Submodule.span ℝ (rankLeTwoSliceLocus T)) = 4) :
    HasRankLe T 8 := by
  classical
  have he : Submodule.span ℝ (rankLeTwoSliceLocus T) =
      Submodule.span ℝ (Set.range T) := by
    apply Submodule.eq_of_le_of_finrank_le (rankLeTwoSliceLocus_span_le T)
    rw [hd]
    simpa [Set.finrank] using finrank_range_le_card T
  have hf := Submodule.exists_fun_fin_finrank_span_eq ℝ (rankLeTwoSliceLocus T)
  rw [hd] at hf
  obtain ⟨S, hS, hs, _⟩ := hf
  apply rank_le_eight_of_four_rankLeTwo_spanning T S (fun i ↦ (hS i).2)
  intro i
  rw [hs, he]
  exact Submodule.subset_span ⟨i, rfl⟩

/-- Every remaining counterexample has low-rank span dimension at most three.
This reduction does not need the infinitude hypothesis. -/
public theorem rankLeTwo_locus_finrank_le_three_of_not_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h : ¬ HasRankLe T 8) :
    Module.finrank ℝ (Submodule.span ℝ (rankLeTwoSliceLocus T)) ≤ 3 := by
  have hle := rankLeTwoSliceLocus_finrank_le_four T
  have hne : Module.finrank ℝ (Submodule.span ℝ (rankLeTwoSliceLocus T)) ≠ 4 :=
    fun hd ↦ h (rank_le_eight_of_rankLeTwo_locus_finrank_four T hd)
  omega

end Maxrank444.Real
