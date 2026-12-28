module

public import Maxrank444.Real.FullPlaneAndRank2CurveRank8
public import Maxrank444.Real.UniversalSingularPlaneRank8
public import Maxrank444.Real.RankTwoLineComplete
import Mathlib.LinearAlgebra.Matrix.Polynomial

/-!
Polynomial saturation of a rank-two pencil and the available closure interfaces.
The line closure below explicitly retains the singular-plane hypothesis required
by the existing universal line theorem. Projective infinitude is expressed on
matrices, consistently with `rankLeTwoSliceLocus`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial
open scoped BigOperators
set_option backward.isDefEq.respectTransparency false

/-- Infinitely many distinct projective points in the matrix slice space. -/
def HasInfiniteProjectiveRankLeTwoLocus (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ S : Set (Matrix (Fin 4) (Fin 4) ℝ), S.Infinite ∧
    S ⊆ rankLeTwoSliceLocus T ∧
    ∀ A ∈ S, ∀ B ∈ S, A ≠ B → ¬ ∃ t : ℝ, B = t • A

/-- Every third minor vanishes at a rank-at-most-two matrix. -/
public theorem rankTwoCurve_minor_zero (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A.rank ≤ 2) (r c : Fin 3 → Fin 4) :
    (A.submatrix r c).det = 0 := by
  by_contra h
  have hr := Matrix.rank_of_det_ne_zero h
  have hl := Matrix.rank_submatrix_le A r c
  simp only [Fintype.card_fin] at hr
  omega

private theorem rankTwoCurve_adjugate_zero (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A.rank ≤ 2) : A.adjugate = 0 := by
  ext i j
  rw [Matrix.adjugate_fin_succ_eq_det_submatrix,
    rankTwoCurve_minor_zero A hA, mul_zero]
  rfl

private theorem block_adjugate_ne_zero (r : ℕ) (hr : 3 ≤ r) (hr4 : r ≤ 4) :
    (Matrix.fromBlocks (1 : Matrix (Fin r) (Fin r) ℝ)
      (0 : Matrix (Fin r) (Fin (4-r)) ℝ) 0 0).adjugate ≠ 0 := by
  have hc : r = 3 ∨ r = 4 := by omega
  rcases hc with rfl | rfl
  · intro h
    rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal,
      Matrix.adjugate_diagonal] at h
    have he := congrFun (congrFun h (Sum.inr 0)) (Sum.inr 0)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inr (0 : Fin (4-3))),
        Sum.elim (fun _ : Fin 3 => (1 : ℝ)) (fun _ : Fin (4-3) => 0) j) = 1 := by
      apply Finset.prod_eq_one
      intro j hj
      cases j with
      | inl j => rfl
      | inr j => fin_cases j; simp at hj
    rw [ho] at he
    exact one_ne_zero he
  · intro h
    rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal,
      Matrix.adjugate_diagonal] at h
    have he := congrFun (congrFun h (Sum.inl 0)) (Sum.inl 0)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inl (0 : Fin 4)),
        Sum.elim (fun _ : Fin 4 => (1 : ℝ)) (fun _ : Fin (4-4) => 0) j) = 1 := by
      apply Finset.prod_eq_one
      intro j _
      cases j with
      | inl j => rfl
      | inr j => exact Fin.elim0 j
    rw [ho] at he
    exact one_ne_zero he

private theorem rankTwoCurve_rank_le_two_of_adjugate_zero
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.adjugate = 0) : A.rank ≤ 2 := by
  by_contra hr
  obtain ⟨V, U, e, _, _, hnormal⟩ := Matrix.exists_rank_normal_form A
  have hadj : (V*A*U).adjugate = 0 := by
    rw [Matrix.adjugate_mul_distrib, Matrix.adjugate_mul_distrib, hA,
      Matrix.zero_mul, Matrix.mul_zero]
  rw [hnormal, Matrix.adjugate_submatrix_equiv_self] at hadj
  apply block_adjugate_ne_zero A.rank (by omega)
    (by simpa using Matrix.rank_le_width A)
  apply Matrix.submatrix_injective e.surjective e.surjective
  exact hadj

/-- An affine pencil containing infinitely many low-rank points has all its
third minors identically zero, including the leading coefficient. -/
public theorem rankTwoCurve_pencil_minor_polynomial_zero
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hinf : Set.Infinite {t : ℝ | (t • A+B).rank ≤ 2})
    (r c : Fin 3 → Fin 4) :
    Matrix.det (fun i j => (X : ℝ[X])*C (A (r i) (c j))+C (B (r i) (c j))) = 0 := by
  let P : Matrix (Fin 3) (Fin 3) ℝ[X] :=
    fun i j => X*C (A (r i) (c j))+C (B (r i) (c j))
  apply Polynomial.eq_zero_of_infinite_isRoot
  apply hinf.mono
  intro t ht
  change Polynomial.eval t P.det = 0
  change Polynomial.evalRingHom t P.det = 0
  rw [RingHom.map_det]
  convert rankTwoCurve_minor_zero (t • A+B) ht r c using 1
  congr 1
  ext i j
  change Polynomial.eval t (X*C (A (r i) (c j))+C (B (r i) (c j))) =
    t*A (r i) (c j)+B (r i) (c j)
  simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]

private theorem rank_smul_le (A : Matrix (Fin 4) (Fin 4) ℝ) (a : ℝ) :
    (a • A).rank ≤ A.rank := by
  by_cases ha : a = 0
  · simp [ha]
  · exact le_of_eq (Matrix.rank_smul_of_mem_nonZeroDivisors A
      (mem_nonZeroDivisors_of_ne_zero ha))

/-- Infinite affine ratios saturate the entire projective rank-two line. -/
public theorem rankTwoCurve_infinite_pencil_is_rankLeTwo_line
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hinf : Set.Infinite {t : ℝ | (t • A+B).rank ≤ 2}) :
    ∀ a b : ℝ, (a • A+b • B).rank ≤ 2 := by
  have hminor (t : ℝ) (r c : Fin 3 → Fin 4) :
      ((t • A+B).submatrix r c).det = 0 := by
    have he := congrArg (Polynomial.eval t)
      (rankTwoCurve_pencil_minor_polynomial_zero A B hinf r c)
    simp only [Polynomial.eval_zero] at he
    change Polynomial.evalRingHom t (Matrix.det
      (fun i j => X*C (A (r i) (c j))+C (B (r i) (c j)))) = 0 at he
    rw [RingHom.map_det] at he
    convert he using 1
    congr 1
    ext i j
    change t*A (r i) (c j)+B (r i) (c j) =
      Polynomial.eval t (X*C (A (r i) (c j))+C (B (r i) (c j)))
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
  have hAminor (r c : Fin 3 → Fin 4) : (A.submatrix r c).det = 0 := by
    have hp := rankTwoCurve_pencil_minor_polynomial_zero A B hinf r c
    have he := congrArg (fun p : ℝ[X] => p.coeff 3) hp
    have hh := Polynomial.coeff_det_X_add_C_card (A.submatrix r c) (B.submatrix r c)
    convert he using 1
    · exact hh.symm
    · simp
  have hlow (t : ℝ) : (t • A+B).rank ≤ 2 := by
    apply rankTwoCurve_rank_le_two_of_adjugate_zero
    ext i j
    rw [Matrix.adjugate_fin_succ_eq_det_submatrix, hminor, mul_zero]
    rfl
  have hA : A.rank ≤ 2 := by
    apply rankTwoCurve_rank_le_two_of_adjugate_zero
    ext i j
    rw [Matrix.adjugate_fin_succ_eq_det_submatrix, hAminor, mul_zero]
    rfl
  intro a b
  by_cases hb : b = 0
  · simpa [hb] using (rank_smul_le A a).trans hA
  · have he : a • A+b • B = b • ((a/b) • A+B) := by
      rw [smul_add, smul_smul, show b*(a/b) = a by field_simp]
    rw [he]
    exact (rank_smul_le _ b).trans (hlow (a/b))

/-- Close the saturated line using the existing plane-dependent line theorem. -/
public theorem rank_le_eight_of_infinite_displayed_rankLeTwo_pencil
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hinf : Set.Infinite {t : ℝ | (t • T 0+T 1).rank ≤ 2}) :
    HasRankLe T 8 := by
  apply rankTwoLine_hasRankLe_eight_of_planeTheorem
    (rankTwoLinePlaneTheorem_of_singularPlaneBound hPlane)
  exact rankTwoCurve_infinite_pencil_is_rankLeTwo_line (T 0) (T 1) hinf

/-- A complementary pair in the low-rank locus closes without geometry. -/
public theorem rank_le_eight_of_rankLeTwo_locus_complementary_pair
    (T : Tensor3 ℝ 4 4 4)
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ rankLeTwoSliceLocus T) (hB : B ∈ rankLeTwoSliceLocus T)
    (hsum : (A+B).det ≠ 0) : HasRankLe T 8 := by
  exact complementary_rank_le_two_slices_hasRankLe_eight T A B
    hA.1 hB.1 hA.2 hB.2 hsum

/-- Failure of the bound makes every low-rank secant singular. -/
public theorem rankLeTwo_locus_secants_singular_of_not_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h : ¬ HasRankLe T 8)
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ rankLeTwoSliceLocus T) (hB : B ∈ rankLeTwoSliceLocus T)
    (a b : ℝ) : (a • A+b • B).det = 0 := by
  have hs : (A+B).det = 0 := by
    by_contra hn
    exact h (rank_le_eight_of_rankLeTwo_locus_complementary_pair T A B hA hB hn)
  exact det_add_smul_eq_zero_of_rank_le_two A B hA.2 hB.2 hs a b

/-- The singular alternative for a three-dimensional low-rank span closes
in arbitrary frontal coordinates, using only the supplied plane bound. -/
public theorem rank_le_eight_of_singular_rankLeTwo_span_finrank_three
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hd : Module.finrank ℝ (Submodule.span ℝ (rankLeTwoSliceLocus T)) = 3)
    (hsing : ∀ A ∈ Submodule.span ℝ (rankLeTwoSliceLocus T), A.det = 0) :
    HasRankLe T 8 := by
  classical
  let W := Submodule.span ℝ (rankLeTwoSliceLocus T)
  let F := Fintype.linearCombination ℝ T
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (show 3 ≤ Module.finrank ℝ W by simpa only [W, hd] using (le_refl 3))
  have hmem (i : Fin 3) : (v i : Matrix (Fin 4) (Fin 4) ℝ) ∈
      Submodule.span ℝ (Set.range T) := rankLeTwoSliceLocus_span_le T (v i).property
  have hc (i : Fin 3) : ∃ c : Fin 4 → ℝ, F c = (v i : Matrix (Fin 4) (Fin 4) ℝ) := by
    simpa [F, Fintype.linearCombination_apply] using
      (Submodule.mem_span_range_iff_exists_fun ℝ).mp (hmem i)
  choose c hc using hc
  have hv' : LinearIndependent ℝ (fun i : Fin 3 =>
      (v i : Matrix (Fin 4) (Fin 4) ℝ)) := hv.map' W.subtype (Submodule.ker_subtype W)
  have hci : LinearIndependent ℝ c := by
    apply LinearIndependent.of_comp F
    simpa only [Function.comp_def, hc] using hv'
  obtain ⟨a, ha⟩ := exists_linearIndependent_cons_of_lt_finrank hci (by simp)
  let γ := basisOfPiSpaceOfLinearIndependent ha
  let β := γ.reindex (Equiv.swap 0 3)
  let U : Tensor3 ℝ 4 4 4 := fun i => F (β i)
  have hU (i : Fin 3) : U i.castSucc ∈ W := by
    fin_cases i <;>
      simp [U, β, γ, Module.Basis.reindex_apply, Equiv.swap_apply_def,
        coe_basisOfPiSpaceOfLinearIndependent]
    · change F (Fin.cons (α := fun _ : Fin 4 => Fin 4 → ℝ) a c (Fin.succ 2)) ∈ W
      rw [Fin.cons_succ, hc]
      exact (v 2).property
    · change F (Fin.cons (α := fun _ : Fin 4 => Fin 4 → ℝ) a c (Fin.succ 0)) ∈ W
      rw [Fin.cons_succ, hc]
      exact (v 0).property
    · change F (Fin.cons (α := fun _ : Fin 4 => Fin 4 → ℝ) a c (Fin.succ 1)) ∈ W
      rw [Fin.cons_succ, hc]
      exact (v 1).property
  have hu : HasRankLe U 8 := by
    apply hPlane U
    intro x y z
    apply hsing
    exact W.add_mem (W.add_mem (W.smul_mem x (hU 0)) (W.smul_mem y (hU 1)))
      (W.smul_mem z (hU 2))
  convert hasRankLe_slice_map (fun k j => β.repr (Pi.single k 1) j) hu using 1
  funext k
  have he := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [F]
  simpa only [map_sum, map_smul, hs] using he.symm

end Maxrank444.Real
