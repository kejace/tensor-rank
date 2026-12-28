module

public import Maxrank444.Real.FullModeInvariantPlaneUnconditionalSealed
public import Maxrank444.Real.Rank2CurveCompleteRank8
import Mathlib.Tactic

/-!
# Elementary pencil reduction

The rank-two pencil alternative is proved using only matrix cancellation and
the determinant identities in dimension two. It closes the normalized
rank-two bound. The normalized rank-three bound remains an explicit input
to the assembly results below.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

private theorem pencil_det_zero
    (C D B E : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ y z : ℝ, (y • C + z • D) * (y • B + z • E) = 0)
    (hn : ¬ (B = 0 ∧ E = 0)) : C.det = 0 := by
  by_contra hd
  have hu : IsUnit C := (Matrix.isUnit_iff_isUnit_det C).mpr
    (isUnit_iff_ne_zero.mpr hd)
  have hB : B = 0 := hu.mul_left_cancel (by simpa using h 1 0)
  have hE : E = 0 := hu.mul_left_cancel (by
    have hDE : D * E = 0 := by simpa using h 0 1
    have hp := h 1 1
    simpa [hB, Matrix.add_mul, hDE] using hp)
  exact hn ⟨hB, hE⟩

private theorem singular_pencil_entries (a b c d e f g h : ℝ)
    (h0 : a*d-b*c = 0) (h1 : e*h-f*g = 0)
    (h2 : (a+e)*(d+h)-(b+f)*(c+g) = 0) (ha : a ≠ 0) :
    (a*g-c*e = 0 ∧ a*h-c*f = 0) ∨
      (a*f-b*e = 0 ∧ a*h-b*g = 0) := by
  have hm : a*h+d*e-b*g-c*f = 0 := by linear_combination h2-h0-h1
  have ht : (a*g-c*e)*(a*f-b*e) = 0 := by
    linear_combination -a^2*h1+a*e*hm-e^2*h0
  rcases mul_eq_zero.mp ht with ht | ht
  · left
    refine ⟨ht, (mul_eq_zero.mp ?_).resolve_left ha⟩
    linear_combination a*hm-e*h0+b*ht
  · right
    refine ⟨ht, (mul_eq_zero.mp ?_).resolve_left ha⟩
    linear_combination a*hm-e*h0+c*ht

private theorem pencil_pivot
    (C D B E : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ y z : ℝ, (y • C + z • D) * (y • B + z • E) = 0)
    (hn : ¬ (B = 0 ∧ E = 0)) (ha : C 0 0 ≠ 0) :
    (∃ w : Fin 2 → ℝ, w ≠ 0 ∧ w ᵥ* C = 0 ∧ w ᵥ* D = 0) ∨
      (∃ u : Fin 2 → ℝ, u ≠ 0 ∧ u ᵥ* B = 0 ∧ u ᵥ* E = 0) := by
  have hc := pencil_det_zero C D B E h hn
  have hd := pencil_det_zero D C E B
    (fun y z => by simpa [add_comm] using h z y)
    (fun hz => hn ⟨hz.2, hz.1⟩)
  have hs := pencil_det_zero (C+D) D (B+E) E
    (fun y z => by
      convert h y (y+z) using 1; simp [smul_add, add_smul, add_assoc])
    (by intro hz; apply hn; simpa [hz.2] using hz)
  simp only [Matrix.det_fin_two, Matrix.add_apply] at hc hd hs
  have hCB : C * B = 0 := by simpa using h 1 0
  have hDE : D * E = 0 := by simpa using h 0 1
  have hCE : C * E + D * B = 0 := by
    simpa [Matrix.add_mul, Matrix.mul_add, hCB, hDE, add_comm] using h 1 1
  rcases singular_pencil_entries _ _ _ _ _ _ _ _ hc hd hs ha with hk | hr
  · left
    refine ⟨![-C 1 0, C 0 0], ?_, ?_, ?_⟩
    · intro hz
      exact ha (congrFun hz 1)
    · ext j
      fin_cases j <;> simp [Matrix.vecMul, dotProduct, Fin.sum_univ_two] <;>
        nlinarith [hc]
    · ext j
      fin_cases j <;> simp [Matrix.vecMul, dotProduct, Fin.sum_univ_two] <;>
        nlinarith [hk.1, hk.2]
  · right
    refine ⟨![C 0 0, C 0 1], ?_, ?_, ?_⟩
    · intro hz
      exact ha (congrFun hz 0)
    · ext j
      simpa [Matrix.vecMul, Matrix.mul_apply, dotProduct, Fin.sum_univ_two]
        using congrFun (congrFun hCB 0) j
    · ext j
      have h1 := congrFun (congrFun hCB 0) j
      have hm := congrFun (congrFun hCE 0) j
      simp only [Matrix.mul_apply, Matrix.add_apply,
        Fin.sum_univ_two, Matrix.zero_apply] at h1 hm
      simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_two,
        Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply]
      apply (mul_eq_zero.mp (show C 0 0 *
        (C 0 0 * E 0 j + C 0 1 * E 1 j) = 0 from ?_)).resolve_left ha
      linear_combination C 0 0 * hm - D 0 0 * h1 - B 1 j * hr.1

private theorem leftNull_unindex
    (C D : Matrix (Fin 2) (Fin 2) ℝ) (e f : Fin 2 ≃ Fin 2)
    (w : Fin 2 → ℝ) (hw : w ≠ 0)
    (hC : w ᵥ* C.submatrix e f = 0) (hD : w ᵥ* D.submatrix e f = 0) :
    ∃ v : Fin 2 → ℝ, v ≠ 0 ∧ v ᵥ* C = 0 ∧ v ᵥ* D = 0 := by
  refine ⟨w ∘ e.symm, ?_, ?_, ?_⟩
  · intro hz
    apply hw
    ext i
    simpa using congrFun hz (e i)
  · rw [Matrix.submatrix_vecMul_equiv] at hC
    ext j
    simpa using congrFun hC (f.symm j)
  · rw [Matrix.submatrix_vecMul_equiv] at hD
    ext j
    simpa using congrFun hD (f.symm j)

private theorem pencil_nonzero
    (C D B E : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ y z : ℝ, (y • C + z • D) * (y • B + z • E) = 0)
    (hn : ¬ (B = 0 ∧ E = 0)) (hC : C ≠ 0) :
    (∃ w : Fin 2 → ℝ, w ≠ 0 ∧ w ᵥ* C = 0 ∧ w ᵥ* D = 0) ∨
      (∃ u : Fin 2 → ℝ, u ≠ 0 ∧ u ᵥ* B = 0 ∧ u ᵥ* E = 0) := by
  obtain ⟨i, j, hij⟩ : ∃ i j, C i j ≠ 0 := by
    by_contra hz
    push Not at hz
    exact hC (by ext i j; exact hz i j)
  let e : Fin 2 ≃ Fin 2 := Equiv.swap 0 i
  let f : Fin 2 ≃ Fin 2 := Equiv.swap 0 j
  have hp (y z : ℝ) :
      (y • C.submatrix e f + z • D.submatrix e f) *
        (y • B.submatrix f id + z • E.submatrix f id) = 0 := by
    change (y • C + z • D).submatrix e f *
      (y • B + z • E).submatrix f id = 0
    rw [Matrix.submatrix_mul_equiv, h]
    rfl
  have hn' : ¬ (B.submatrix f id = 0 ∧ E.submatrix f id = 0) := by
    intro hz
    apply hn
    constructor
    · ext i j
      simpa using congrFun (congrFun hz.1 (f.symm i)) j
    · ext i j
      simpa using congrFun (congrFun hz.2 (f.symm i)) j
  rcases pencil_pivot _ _ _ _ hp hn' (by simpa [e, f] using hij) with hw | hu
  · obtain ⟨w, hw, hwC, hwD⟩ := hw
    exact Or.inl (leftNull_unindex C D e f w hw hwC hwD)
  · obtain ⟨u, hu, huB, huE⟩ := hu
    exact Or.inr (leftNull_unindex B E f (Equiv.refl _) u hu huB huE)

/-- A zero product of two real two-dimensional pencils supplies a common
left null vector, unless one of the pencils vanishes. -/
public theorem twoByTwo_pencil_product_zero
    (C₁ C₂ B₁ B₂ : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ y z : ℝ, (y • C₁ + z • C₂) * (y • B₁ + z • B₂) = 0) :
    (B₁ = 0 ∧ B₂ = 0) ∨ (C₁ = 0 ∧ C₂ = 0) ∨
      (∃ w : Fin 2 → ℝ, w ≠ 0 ∧ w ᵥ* C₁ = 0 ∧ w ᵥ* C₂ = 0) ∨
      (∃ u : Fin 2 → ℝ, u ≠ 0 ∧ u ᵥ* B₁ = 0 ∧ u ᵥ* B₂ = 0) := by
  by_cases hB : B₁ = 0 ∧ B₂ = 0
  · exact Or.inl hB
  by_cases hC : C₁ = 0 ∧ C₂ = 0
  · exact Or.inr (Or.inl hC)
  apply Or.inr ∘ Or.inr
  by_cases hc : C₁ = 0
  · have hd : C₂ ≠ 0 := fun hd => hC ⟨hc, hd⟩
    rcases pencil_nonzero C₂ C₁ B₂ B₁
      (fun y z => by simpa [add_comm] using h z y)
      (fun hz => hB ⟨hz.2, hz.1⟩) hd with hw | hu
    · obtain ⟨w, hw, hw₂, hw₁⟩ := hw
      exact Or.inl ⟨w, hw, hw₁, hw₂⟩
    · obtain ⟨u, hu, hu₂, hu₁⟩ := hu
      exact Or.inr ⟨u, hu, hu₁, hu₂⟩
  · exact pencil_nonzero C₁ C₂ B₁ B₂ h hB hc

/-- The normalized upper-rank-two plane bound has no border hypotheses. -/
public theorem normalizedRankTwo_hasRankLe_eight
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (_hs : HasFrontalSingularPlane S) (hG : IsUnit (S 3))
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2) :
    HasRankLe S 8 := by
  have hp (y z : ℝ) :
      (y • completeLowerLeftBlock (S 1) + z • completeLowerLeftBlock (S 2)) *
        (y • completeUpperRightBlock (S 1) + z • completeUpperRightBlock (S 2)) = 0 :=
    (theoremRankTwo_borderIdentities S h0 hb).2 y z
  rcases twoByTwo_pencil_product_zero _ _ _ _ hp with hB | hC | hw | hu
  · exact normalizedRankTwo_of_zeroUpperBlocks S h0 hb hB.1 hB.2
  · exact normalizedRankTwo_of_zeroLowerBlocks S h0 hb hC.1 hC.2
  · obtain ⟨w, hw, h1, h2⟩ := hw
    exact normalizedRankTwo_of_leftNullLowerBlock S h0 hb w hw h1 h2
  · obtain ⟨u, hu, h1, h2⟩ := hu
    exact normalizedRankTwo_of_leftNullUpperBlock S h0 hG hb u hu h1 h2

/-- Only the normalized rank-three problem remains in the frontal bound. -/
public theorem singularPlaneBound_iff_normalizedRankThree :
    SingularPlaneBound ↔
      (∀ S : Tensor3 ℝ 4 4 4, S 0 = singularSliceRankThree →
        HasFrontalSingularPlane S → IsUnit (S 3) → HasRankLe S 8) := by
  constructor
  · intro h S _ hs _
    exact h S hs
  · intro h
    exact singularThreeSpace_hasRankLe_eight_of_normalized
      normalizedRankTwo_hasRankLe_eight h

/-- Mode transport after supplying the remaining rank-three frame bound. -/
public theorem full_mode_invariant_plane_hasRankLe_eight_of_normalizedRankThree
    (hthree : ∀ S : Tensor3 ℝ 4 4 4, S 0 = singularSliceRankThree →
      HasFrontalSingularPlane S → IsUnit (S 3) → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hs : HasSingularPlaneInSomeMode T) : HasRankLe T 8 := by
  exact full_mode_invariant_plane_hasRankLe_eight_of_normalized
    normalizedRankTwo_hasRankLe_eight hthree T hs

/-- The curve theorem needs precisely the same remaining rank-three bound. -/
public theorem rank_le_eight_of_infinite_rankLeTwo_locus_of_normalizedRankThree
    (hthree : ∀ S : Tensor3 ℝ 4 4 4, S 0 = singularSliceRankThree →
      HasFrontalSingularPlane S → IsUnit (S 3) → HasRankLe S 8)
    (T : Tensor3 ℝ 4 4 4) (hinf : HasInfiniteProjectiveRankLeTwoLocus T) :
    HasRankLe T 8 := by
  exact rank_le_eight_of_infinite_rankLeTwo_locus
    (singularPlaneBound_iff_normalizedRankThree.mpr hthree) T hinf

end Maxrank444.Real
