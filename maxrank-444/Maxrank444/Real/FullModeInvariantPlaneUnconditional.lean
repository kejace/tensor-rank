module

public import Maxrank444.Real.UniversalSingularPlaneRank8
import Mathlib.Tactic

/-!
# Rank-two extraction for the singular-plane classification

The rank-two reduction below uses three evaluations of a three-by-three
minor. It concerns the singular space only; it makes no assertion about
the fourth slice. The general singular-three-space classification remains
an additional obligation.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The prescribed rank-two matrix frame. -/
public def singularPlaneRankTwoFrame : Matrix (Fin 4) (Fin 4) ℝ :=
  diagonal (fun i ↦ if i.val < 2 then 1 else 0)

/-- Upper rank two forces every three-by-three minor to vanish. -/
public theorem singularPlane_rankTwo_minor_zero
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.rank ≤ 2)
    (r c : Fin 3 → Fin 4) : (M.submatrix r c).det = 0 := by
  by_contra hn
  have he := Matrix.rank_of_det_ne_zero hn
  have hb := Matrix.rank_submatrix_le M r c
  simp only [Fintype.card_fin] at he
  omega

/-- The null-to-null block of a bounded-rank pencil vanishes.
No asymptotic argument or independence hypothesis is needed. -/
public theorem singularPlane_rankTwo_pencil_corner_zero
    (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ x : ℝ, (x • singularPlaneRankTwoFrame + B).rank ≤ 2)
    (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) : B i j = 0 := by
  have hi0 : i ≠ 0 := by intro he; subst i; norm_num at hi
  have hi1 : i ≠ 1 := by intro he; subst i; norm_num at hi
  have hj0 : j ≠ 0 := by intro he; subst j; norm_num at hj
  have hj1 : j ≠ 1 := by intro he; subst j; norm_num at hj
  have hi2 : ¬ i.val ≤ 1 := by omega
  have he (x : ℝ) :
      (x • singularPlaneRankTwoFrame + B).submatrix ![0, 1, i] ![0, 1, j] =
        !![x + B 0 0, B 0 1, B 0 j;
           B 1 0, x + B 1 1, B 1 j;
           B i 0, B i 1, B i j] := by
    ext a b
    fin_cases a <;> fin_cases b <;>
      simp [Matrix.submatrix, singularPlaneRankTwoFrame, Matrix.diagonal_apply,
        hi0, hi1, Ne.symm hj0, Ne.symm hj1, hi2]
  have hd (x : ℝ) := singularPlane_rankTwo_minor_zero _ (h x) ![0, 1, i] ![0, 1, j]
  simp only [he, Matrix.det_fin_three] at hd
  have h0 := hd 0
  have h1 := hd 1
  have hm := hd (-1)
  norm_num at h0 h1 hm
  linear_combination (h1 + hm - 2 * h0) / 2

/-- Every member of a bounded-rank space has a zero null-to-null block
in coordinates adapted to one rank-two member. -/
public theorem singularPlane_rankTwo_space_corner_zero
    (U : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ))
    (hU : ∀ M ∈ U, M.rank ≤ 2) (hD : singularPlaneRankTwoFrame ∈ U)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (hB : B ∈ U)
    (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) : B i j = 0 := by
  exact singularPlane_rankTwo_pencil_corner_zero B
    (fun x ↦ hU _ (U.add_mem (U.smul_mem x hD) hB)) i j hi hj

/-- The next coefficient of the same minor annihilates the product of
the two off-diagonal blocks. -/
public theorem singularPlane_rankTwo_pencil_pairing_zero
    (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ x : ℝ, (x • singularPlaneRankTwoFrame + B).rank ≤ 2)
    (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) :
    B i 0 * B 0 j + B i 1 * B 1 j = 0 := by
  have hz := singularPlane_rankTwo_pencil_corner_zero B h i j hi hj
  have hi0 : i ≠ 0 := by intro he; subst i; norm_num at hi
  have hi1 : i ≠ 1 := by intro he; subst i; norm_num at hi
  have hj0 : j ≠ 0 := by intro he; subst j; norm_num at hj
  have hj1 : j ≠ 1 := by intro he; subst j; norm_num at hj
  have hi2 : ¬ i.val ≤ 1 := by omega
  have hd (x : ℝ) := singularPlane_rankTwo_minor_zero _ (h x) ![0, 1, i] ![0, 1, j]
  have h0 := hd 0
  have h1 := hd 1
  simp [Matrix.det_fin_three, Matrix.submatrix, singularPlaneRankTwoFrame,
    Matrix.diagonal_apply, hi0, hi1, Ne.symm hj0, Ne.symm hj1, hi2, hz] at h0 h1
  linear_combination h0 - h1

/-- Polarization gives the mixed off-diagonal-block identity throughout
an upper-rank-two matrix space. -/
public theorem singularPlane_rankTwo_space_mixed_pairing_zero
    (U : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ))
    (hU : ∀ M ∈ U, M.rank ≤ 2) (hD : singularPlaneRankTwoFrame ∈ U)
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (hB : B ∈ U) (hC : C ∈ U)
    (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) :
    B i 0 * C 0 j + B i 1 * C 1 j + C i 0 * B 0 j + C i 1 * B 1 j = 0 := by
  have hp (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M ∈ U) :=
    singularPlane_rankTwo_pencil_pairing_zero M
      (fun x ↦ hU _ (U.add_mem (U.smul_mem x hD) hM)) i j hi hj
  have hB' := hp B hB
  have hC' := hp C hC
  have hBC := hp (B + C) (U.add_mem hB hC)
  simp only [Matrix.add_apply] at hBC
  linear_combination hBC - hB' - hC'

/-- Rank-two matrix normalization with a prescribed ordering of coordinates. -/
public theorem singularPlane_rankTwo_matrix_frame
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hr : M.rank = 2) :
    ∃ L W : Matrix (Fin 4) (Fin 4) ℝ, IsUnit L ∧ IsUnit W ∧
      L * M * W = singularPlaneRankTwoFrame := by
  classical
  have hn : ∃ (L W : Matrix (Fin 4) (Fin 4) ℝ)
      (e : Fin 4 ≃ Fin 2 ⊕ Fin 2), IsUnit L ∧ IsUnit W ∧
      L * M * W = (Matrix.fromBlocks 1 0 0 0).submatrix e e := by
    have hn := Matrix.exists_rank_normal_form M
    rw [hr] at hn
    exact hn
  obtain ⟨L, W, e, hL, hW, hn⟩ := hn
  let f : Fin 2 ⊕ Fin 2 ≃ Fin 4 := finSumFinEquiv
  let s := e.trans f
  let E : Matrix (Fin 4) (Fin 4) ℝ := (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix s.symm id
  let F : Matrix (Fin 4) (Fin 4) ℝ := (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix id s.symm
  have hE : IsUnit E :=
    (Matrix.isUnit_submatrix_equiv s.symm (Equiv.refl _)).mpr isUnit_one
  have hF : IsUnit F :=
    (Matrix.isUnit_submatrix_equiv (Equiv.refl _) s.symm).mpr isUnit_one
  refine ⟨E * L, W * F, hE.mul hL, hW.mul hF, ?_⟩
  have he : e ∘ s.symm = f.symm := by funext i; simp [s]
  calc
    (E * L) * M * (W * F) = E * (L * M * W) * F := by
      simp only [Matrix.mul_assoc]
    _ = ((Matrix.fromBlocks 1 0 0 0).submatrix e e).submatrix s.symm s.symm := by
      rw [hn]
      change (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix s.symm (Equiv.refl _) *
        (Matrix.fromBlocks 1 0 0 0).submatrix e e *
        (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix (Equiv.refl _) s.symm = _
      rw [Matrix.one_submatrix_mul s.symm (Equiv.refl _),
        Matrix.mul_submatrix_one (Equiv.refl _) s.symm]
      rfl
    _ = (Matrix.fromBlocks 1 0 0 0).submatrix f.symm f.symm := by
      rw [Matrix.submatrix_submatrix, he]
    _ = singularPlaneRankTwoFrame := by
      ext i j
      fin_cases i <;> fin_cases j <;> rfl

/-- Coordinate-free extraction: a bounded-rank space containing a rank-two
matrix admits a simultaneous zero two-by-two corner. The corner conclusion
quantifies over this space, rather than over an arbitrary fourth matrix. -/
public theorem singularPlane_rankTwo_space_matrix_frame
    (U : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ))
    (hU : ∀ B ∈ U, B.rank ≤ 2)
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M ∈ U) (hr : M.rank = 2) :
    ∃ L W : Matrix (Fin 4) (Fin 4) ℝ, IsUnit L ∧ IsUnit W ∧
      L * M * W = singularPlaneRankTwoFrame ∧
      ∀ B ∈ U, ∀ i j : Fin 4, 2 ≤ i.val → 2 ≤ j.val → (L * B * W) i j = 0 := by
  obtain ⟨L, W, hL, hW, hn⟩ := singularPlane_rankTwo_matrix_frame M hr
  refine ⟨L, W, hL, hW, hn, ?_⟩
  intro B hB i j hi hj
  apply singularPlane_rankTwo_pencil_corner_zero _ ?_ i j hi hj
  intro x
  have he : x • singularPlaneRankTwoFrame + L * B * W = L * (x • M + B) * W := by
    simp [Matrix.mul_add, Matrix.add_mul, hn]
  rw [he, Matrix.rank_mul_eq_left_of_isUnit_det W _
    ((Matrix.isUnit_iff_isUnit_det W).mp hW),
    Matrix.rank_mul_eq_right_of_isUnit_det L _ ((Matrix.isUnit_iff_isUnit_det L).mp hL)]
  exact hU _ (U.add_mem (U.smul_mem x hM) hB)

/-- The minor reduction applies to all three generators in an already
normalized singular plane. -/
public theorem singularPlane_rankTwo_normalized_generators_corner_zero
    (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = singularPlaneRankTwoFrame)
    (h : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2)
    (k : Fin 3) (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) :
    T k.castSucc i j = 0 := by
  apply singularPlane_rankTwo_pencil_corner_zero _ ?_ i j hi hj
  intro x
  rw [← h0]
  fin_cases k
  · simpa [add_smul] using h (x + 1) 0 0
  · simpa using h x 1 0
  · simpa using h x 0 1

end Maxrank444.Real
