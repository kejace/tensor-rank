module

public import Maxrank444.Real.LeafRSkewCongruenceFinal

/-!
Algebraic support for the full-cokernel closure.

The split-signature coefficient obstruction is unconditional. The final
full-cokernel rank bound and transport are not asserted in this file.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix AxisOvaloid
open scoped BigOperators

/-- The three quadratic coefficients prohibit normalized real factors in
signature `(2,2)`, independently of the left-quaternion parameter. -/
public theorem splitSkew_no_realFactorData
    (a b c d : ℝ) (p v : Fin 3 → ℝ) (α β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ¬ GeneralSkewRealFactorData a b (-c) d p v α β := by
  intro h
  have h0 := h.1 0
  have h1 := h.1 1
  have h2 := h.1 2
  dsimp [generalSkewH] at h0 h1 h2
  have hp1 : 0 < (a + d) * (b + c) := mul_pos (by linarith) (by linarith)
  have hp2 : 0 < (a + c) * (b + d) := mul_pos (by linarith) (by linarith)
  have hv1 : v 1 ≠ 0 := by
    intro hz
    rw [hz] at h1
    nlinarith [sq_nonneg (v 0)]
  have hv2 : v 2 ≠ 0 := by
    intro hz
    rw [hz] at h2
    nlinarith [sq_nonneg (v 0)]
  exact mul_ne_zero hv1 hv2 (h.2.1 1 2 (by decide))

private theorem real_normalized_factor_equations
    (a b c d : ℝ) (p : Fin 3 → ℝ) (u w : Fin 3 → ℝ) (α β : ℝ)
    (heq : ∀ t x y z : ℝ,
      generalSkewExpression (a : ℝ) (b : ℝ) (c : ℝ) (d : ℝ)
        (p 0 : ℝ) (p 1 : ℝ) (p 2 : ℝ) t x y z =
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (u 0 * x + u 1 * y + u 2 * z) + α * t ^ 2) *
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (w 0 * x + w 1 * y + w 2 * z) + β * t ^ 2)) :
    (∀ i, w i = -u i) ∧ (∀ i, (generalSkewH a b c d p i : ℝ) = α + β - u i ^ 2) ∧
    (∀ i j, i ≠ j → u i * u j = 0) ∧
    (∀ i, (generalSkewEll a b c d p i : ℝ) = (β - α) * u i) ∧
    (generalSkewC a b c d p : ℝ) = α * β := by
  have hC : (generalSkewC a b c d p : ℝ) = α * β := by
    have h := heq 1 0 0 0; simp only [generalSkewExpression, generalSkewC, generalSkewNorm] at h ⊢
    linear_combination h
  have axis_ex (H E uᵢ wᵢ : ℝ)
      (haxis : ∀ t : ℝ, 1 + t ^ 2 * H + t ^ 3 * E + (α * β) * t ^ 4 =
        (1 + t * uᵢ + α * t ^ 2) * (1 + t * wᵢ + β * t ^ 2)) :
      wᵢ = -uᵢ ∧ H = α + β - uᵢ ^ 2 ∧ E = (β - α) * uᵢ := by
    have h1 := haxis 1; have hm1 := haxis (-1); have h2 := haxis 2; have hm2 := haxis (-2)
    have hwu : wᵢ = -uᵢ := by
      have : -12 * (uᵢ + wᵢ) = 0 := by linear_combination 8 * (h1 - hm1) - (h2 - hm2)
      linear_combination -this / 12
    exact ⟨hwu, by linear_combination (h1 + hm1) / 2 + uᵢ * hwu,
      by linear_combination (h1 - hm1) / 2 + (1 + α) * hwu⟩
  have hax : ∀ i : Fin 3, w i = -u i ∧ (generalSkewH a b c d p i : ℝ) = α + β - u i ^ 2 ∧
      (generalSkewEll a b c d p i : ℝ) = (β - α) * u i := by
    intro i; refine axis_ex _ _ (u i) (w i) fun t => ?_
    fin_cases i
    · have h := heq t 1 0 0
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; dsimp at hC ⊢; linear_combination h - t ^ 4 * hC
    · have h := heq t 0 1 0
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; dsimp at hC ⊢; linear_combination h - t ^ 4 * hC
    · have h := heq t 0 0 1
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; dsimp at hC ⊢; linear_combination h - t ^ 4 * hC
  have h01 : u 0 * u 1 = 0 := by
    have hpp := heq 1 1 1 0; have hmp := heq (-1) 1 1 0
    have hpm := heq 1 1 (-1) 0; have hmm := heq (-1) 1 (-1) 0
    rw [(hax 0).1, (hax 1).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  have h02 : u 0 * u 2 = 0 := by
    have hpp := heq 1 1 0 1; have hmp := heq (-1) 1 0 1
    have hpm := heq 1 1 0 (-1); have hmm := heq (-1) 1 0 (-1)
    rw [(hax 0).1, (hax 2).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  have h12 : u 1 * u 2 = 0 := by
    have hpp := heq 1 0 1 1; have hmp := heq (-1) 0 1 1
    have hpm := heq 1 0 1 (-1); have hmm := heq (-1) 0 1 (-1)
    rw [(hax 1).1, (hax 2).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  refine ⟨fun i => (hax i).1, fun i => (hax i).2.1, ?_, fun i => (hax i).2.2, hC⟩
  intro i j hij; fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · exact h01
  · exact h02
  · rw [mul_comm]; exact h01
  · exact absurd rfl hij
  · exact h12
  · rw [mul_comm]; exact h02
  · rw [mul_comm]; exact h12
  · exact absurd rfl hij

/-- A normalized real quadratic factorization of the split pencil is impossible. -/
public theorem splitSkew_no_normalized_real_quadratic_factors
    (a b c d : ℝ) (p u w : Fin 3 → ℝ) (α β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ¬ (∀ t x y z : ℝ,
      generalSkewExpression a b (-c) d (p 0) (p 1) (p 2) t x y z =
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (u 0 * x + u 1 * y + u 2 * z) + α * t ^ 2) *
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (w 0 * x + w 1 * y + w 2 * z) + β * t ^ 2)) := by
  intro h
  obtain ⟨_, hH, huv, hEll, hC⟩ :=
    real_normalized_factor_equations a b (-c) d p u w α β h
  exact splitSkew_no_realFactorData a b c d p u α β ha hb hc hd ⟨hH, huv, hEll, hC⟩

private theorem fullCokernel_adjugate_pfaffian (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) :
    let A := generalSkewPencil a b c d p t (y 0) (y 1) (y 2)
    let C := A.adjugate
    (C 0 1 - C 1 0) * (C 2 3 - C 3 2) -
      (C 0 2 - C 2 0) * (C 1 3 - C 3 1) +
      (C 0 3 - C 3 0) * (C 1 2 - C 2 1) =
      4 * A.det * (t ^ 2 * generalSkewNorm p - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) := by
  dsimp only
  rw [generalSkew_det_formula]
  simp [Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three,
    generalSkewPencil, diagonalPart, leftQuat, quaternionRi, quaternionRj,
    quaternionRk, Matrix.submatrix, Fin.succAbove, generalSkewQuartic,
    generalSkewNorm, generalSkewH, generalSkewEll, generalSkewC]
  ring

set_option maxHeartbeats 2000000 in
private theorem fullCokernel_gradient_adjugate (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) :
    let C := (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).adjugate
    generalSkewSpatialGradient a b c d p t y =
      ![C 0 1 - C 1 0 - (C 2 3 - C 3 2),
        C 0 2 - C 2 0 + (C 1 3 - C 3 1),
        C 0 3 - C 3 0 - (C 1 2 - C 2 1)] := by
  dsimp only
  ext i
  fin_cases i <;>
    simp [generalSkewSpatialGradient, Matrix.adjugate_fin_succ_eq_det_submatrix,
      Matrix.det_fin_three, generalSkewPencil, diagonalPart, leftQuat,
      quaternionRi, quaternionRj, quaternionRk, Matrix.submatrix, Fin.succAbove,
      generalSkewH, generalSkewEll, generalSkewNorm] <;> ring

set_option maxHeartbeats 2000000 in
/-- At an affine singular point with invertible diagonal symmetric part,
the entire adjugate vanishes. This also applies to split signature. -/
public theorem invertibleDiagonalSkew_singular_adjugate_zero
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).det = 0)
    (hg : generalSkewSpatialGradient a b c d p t y = 0) :
    (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).adjugate = 0 := by
  let A := generalSkewPencil a b c d p t (y 0) (y 1) (y 2)
  let C := A.adjugate
  have ht := generalSkew_zero_has_nonzero_t a b c d p t y hn hz
  have hpf := fullCokernel_adjugate_pfaffian a b c d p t y
  change (C 0 1 - C 1 0) * (C 2 3 - C 3 2) -
    (C 0 2 - C 2 0) * (C 1 3 - C 3 1) +
    (C 0 3 - C 3 0) * (C 1 2 - C 2 1) = _ at hpf
  rw [hz, mul_zero, zero_mul] at hpf
  have hg0 := congrFun (fullCokernel_gradient_adjugate a b c d p t y) 0
  have hg1 := congrFun (fullCokernel_gradient_adjugate a b c d p t y) 1
  have hg2 := congrFun (fullCokernel_gradient_adjugate a b c d p t y) 2
  rw [hg] at hg0 hg1 hg2
  change 0 = C 0 1 - C 1 0 - (C 2 3 - C 3 2) at hg0
  change 0 = C 0 2 - C 2 0 + (C 1 3 - C 3 1) at hg1
  change 0 = C 0 3 - C 3 0 - (C 1 2 - C 2 1) at hg2
  have hpf' : (C 0 1 - C 1 0) ^ 2 + (C 0 2 - C 2 0) ^ 2 +
      (C 0 3 - C 3 0) ^ 2 = 0 := by
    linear_combination hpf - (C 0 1 - C 1 0) * hg0 -
      (C 0 2 - C 2 0) * hg1 - (C 0 3 - C 3 0) * hg2
  have h03 : C 0 3 = C 3 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 1 - C 1 0), sq_nonneg (C 0 2 - C 2 0)]
  have h02 : C 0 2 = C 2 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 1 - C 1 0), sq_nonneg (C 0 3 - C 3 0)]
  have h01 : C 0 1 = C 1 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 2 - C 2 0), sq_nonneg (C 0 3 - C 3 0)]
  have h13 : C 1 3 = C 3 1 := by linarith only [hg1, h02]
  have h23 : C 2 3 = C 3 2 := by linarith only [hg0, h01]
  have h12 : C 1 2 = C 2 1 := by linarith only [hg2, h03]
  have hsym : Cᵀ = C := by
    ext i j
    simp only [Matrix.transpose_apply]
    fin_cases i <;> fin_cases j
    · rfl
    · exact h01.symm
    · exact h02.symm
    · exact h03.symm
    · exact h01
    · rfl
    · exact h12.symm
    · exact h13.symm
    · exact h02
    · exact h12
    · rfl
    · exact h23.symm
    · exact h03
    · exact h13
    · exact h23
    · rfl
  change A.det = 0 at hz
  have hCA : C * A = 0 := by
    simpa only [hz, zero_smul] using Matrix.adjugate_mul A
  have hAC : A * C = 0 := by
    simpa only [hz, zero_smul] using Matrix.mul_adjugate A
  have hCAt : C * Aᵀ = 0 := by
    have hh := congrArg Matrix.transpose hAC
    simpa only [Matrix.transpose_mul, hsym, Matrix.transpose_zero] using hh
  have hsum : A + Aᵀ = (2 * t) • diagonalPart a b c d := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [A, generalSkewPencil, diagonalPart, leftQuat,
        quaternionRi, quaternionRj, quaternionRk] <;> ring
  have hCD : C * diagonalPart a b c d = 0 := by
    have hh : (2 * t) • (C * diagonalPart a b c d) = 0 := by
      rw [← Matrix.mul_smul, ← hsum, Matrix.mul_add, hCA, hCAt, add_zero]
    exact (smul_eq_zero.mp hh).resolve_left (mul_ne_zero (by norm_num) ht)
  have hdet : IsUnit (diagonalPart a b c d).det := by
    apply isUnit_iff_ne_zero.mpr
    simpa [diagonalPart, Matrix.det_diagonal, Fin.prod_univ_four] using
      mul_ne_zero (mul_ne_zero (mul_ne_zero ha hb) hc) (neg_ne_zero.mpr hd)
  have hh := congrArg (fun M => M * (diagonalPart a b c d)⁻¹) hCD
  simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hdet, Matrix.mul_one,
    Matrix.zero_mul] using hh

private theorem fullCokernel_rank_le_two_of_adjugate_zero (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.adjugate = 0) :
    A.rank ≤ 2 := by
  by_contra hr
  obtain ⟨V, U, e, _, _, hnormal⟩ := Matrix.exists_rank_normal_form A
  have hadj : (V * A * U).adjugate = 0 := by
    rw [Matrix.adjugate_mul_distrib, Matrix.adjugate_mul_distrib, hA, Matrix.zero_mul, Matrix.mul_zero]
  rw [hnormal, Matrix.adjugate_submatrix_equiv_self] at hadj
  have hblock : (Matrix.fromBlocks (1 : Matrix (Fin A.rank) (Fin A.rank) ℝ)
      (0 : Matrix (Fin A.rank) (Fin (4 - A.rank)) ℝ) 0 0).adjugate = 0 :=
    Matrix.submatrix_injective e.surjective e.surjective hadj
  have hle4 : A.rank ≤ 4 := by simpa using Matrix.rank_le_width A
  have h34 : A.rank = 3 ∨ A.rank = 4 := by omega
  rcases h34 with h3 | h4
  · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
    have he := congrFun (congrFun hblock (Sum.inr ⟨0, by omega⟩)) (Sum.inr ⟨0, by omega⟩)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inr (⟨0, by omega⟩ : Fin (4 - A.rank))),
        Sum.elim (fun _ : Fin A.rank => (1 : ℝ)) (fun _ : Fin (4 - A.rank) => 0) j) = 1 := by
      refine Finset.prod_eq_one fun j hj => ?_
      cases j with
      | inl _ => rfl
      | inr j => exfalso; exact (Finset.ne_of_mem_erase hj) (congrArg Sum.inr (Fin.ext (by have := j.isLt; omega)))
    rw [ho] at he; exact one_ne_zero he
  · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
    have he := congrFun (congrFun hblock (Sum.inl ⟨0, by omega⟩)) (Sum.inl ⟨0, by omega⟩)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inl (⟨0, by omega⟩ : Fin A.rank)),
        Sum.elim (fun _ : Fin A.rank => (1 : ℝ)) (fun _ : Fin (4 - A.rank) => 0) j) = 1 := by
      refine Finset.prod_eq_one fun j _ => ?_
      cases j with
      | inl _ => rfl
      | inr j => exact absurd j.isLt (by omega)
    rw [ho] at he; exact one_ne_zero he

/-- Every real singular point of the split pencil has matrix rank at most two. -/
public theorem splitSkew_singular_rank_le_two
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).det = 0)
    (hg : generalSkewSpatialGradient a b (-c) d p t y = 0) :
    (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).rank ≤ 2 := by
  apply fullCokernel_rank_le_two_of_adjugate_zero
  exact invertibleDiagonalSkew_singular_adjugate_zero a b (-c) d p
    (ne_of_gt ha) (ne_of_gt hb) (neg_ne_zero.mpr (ne_of_gt hc))
    (ne_of_gt hd) t y hn hz hg

/-- A division hyperplane rules out every identically singular hyperplane,
without any signature assumption on the distinguished diagonal. -/
public theorem quaternionPencil_no_singular_hyperplane
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hzero : ∀ x : Fin 4 → ℝ, ℓ x = 0 →
      (generalSkewPencil a b c d p (x 0) (x 1) (x 2) (x 3)).det = 0) : False := by
  let inclusion : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) :=
    { toFun := fun y => ![0, y 0, y 1, y 2]
      map_add' := fun y z => by ext i; fin_cases i <;> simp
      map_smul' := fun r y => by ext i; fin_cases i <;> simp }
  let f := ℓ.comp inclusion
  have hnot : ¬ Function.Injective f := by
    intro hi
    have hh := LinearMap.finrank_le_finrank_of_injective hi
    norm_num at hh
  obtain ⟨y, hy, hy0⟩ : ∃ y : Fin 3 → ℝ, f y = 0 ∧ y ≠ 0 := by
    by_contra! hh
    exact hnot (LinearMap.ker_eq_bot.mp (LinearMap.ker_eq_bot'.mpr hh))
  have hz := hzero ![0, y 0, y 1, y 2] hy
  exact (generalSkew_hyperplane_division a b c d p y hy0).ne' hz

/-- Concrete split-signature symmetric part for the nonnegative net example. -/
def splitNetSymmetric : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, 1, -1, -1]

/-- An indefinite symmetric part does not force sign change of the switched
net determinant, even when its top-left block is invertible. -/
public theorem splitNet_nonnegative_det_formula (τ μ ν η : ℝ) :
    (modeSwitchedMat splitNetSymmetric 0 τ μ ν η).det =
      (ν ^ 2 + η ^ 2 - τ ^ 2) ^ 2 + (τ * μ) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [modeSwitchedMat, splitNetSymmetric, skewA, skewB, skewD,
    Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- The switched determinant of the example is nonnegative everywhere. -/
public theorem splitNet_det_nonneg (τ μ ν η : ℝ) :
    0 ≤ (modeSwitchedMat splitNetSymmetric 0 τ μ ν η).det := by
  rw [splitNet_nonnegative_det_formula]
  exact add_nonneg (sq_nonneg _) (sq_nonneg _)

/-- The example belongs to the nonsingular top-left-block branch. -/
public theorem splitNet_topLeft_det :
    (topLeftBlock (splitNetSymmetric + 0)).det = 1 := by
  norm_num [splitNetSymmetric, topLeftBlock, Matrix.det_fin_two]

/-- The symmetric form in the example has precisely signature `(2,2)`. -/
public theorem splitNet_signature22 : IsSignature22 splitNetSymmetric := by
  refine ⟨1, by simp, ?_⟩
  simp [splitNetSymmetric]

/-- Rank-three real zeros of the split pencil have a nonzero spatial gradient.
The symmetric part need not have Lorentz signature for this implication. -/
public theorem splitSkew_rankThree_zero_gradient_ne_zero
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).det = 0)
    (hr : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).rank = 3) :
    generalSkewSpatialGradient a b (-c) d p t y ≠ 0 := by
  intro hg
  have hh := splitSkew_singular_rank_le_two a b c d p ha hb hc hd t y hn hz hg
  omega

/-- The nonzero spatial gradient is also a nonzero formal polynomial partial
at the corresponding real point of the complex determinant surface. -/
public theorem splitSkew_rankThree_zero_smooth
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).det = 0)
    (hr : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).rank = 3) :
    ∃ i : Fin 3,
      MvPolynomial.eval ![(t : ℂ), (y 0 : ℂ), (y 1 : ℂ), (y 2 : ℂ)]
        (MvPolynomial.pderiv i.succ (generalSkewPoly a b (-c) d p)) ≠ 0 := by
  have hne := splitSkew_rankThree_zero_gradient_ne_zero
    a b c d p ha hb hc hd t y hn hz hr
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ⟨i, ?_⟩
  rw [generalSkewPoly_pderiv_eval, ne_eq, Complex.ofReal_eq_zero]
  exact hi

/-- Vanishing of the three spatial polynomial partials suffices for the
rank-two conclusion. No condition on the temporal partial is required. -/
public theorem splitSkew_spatial_partials_zero_rank_le_two
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).det = 0)
    (hs : ∀ i : Fin 3,
      MvPolynomial.eval ![(t : ℂ), (y 0 : ℂ), (y 1 : ℂ), (y 2 : ℂ)]
        (MvPolynomial.pderiv i.succ (generalSkewPoly a b (-c) d p)) = 0) :
    (generalSkewPencil a b (-c) d p t (y 0) (y 1) (y 2)).rank ≤ 2 := by
  apply splitSkew_singular_rank_le_two a b c d p ha hb hc hd t y hn hz
  ext i
  have hi := hs i
  rw [generalSkewPoly_pderiv_eval, Complex.ofReal_eq_zero] at hi
  exact hi

/-- In particular, a real linear form cannot divide the determinant function.
This formulation also covers polynomial linear factors after evaluation. -/
public theorem quaternionPencil_no_real_linear_factor
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (g : (Fin 4 → ℝ) → ℝ)
    (hfactor : ∀ x : Fin 4 → ℝ,
      (generalSkewPencil a b c d p (x 0) (x 1) (x 2) (x 3)).det = ℓ x * g x) :
    False := by
  apply quaternionPencil_no_singular_hyperplane a b c d p ℓ
  intro x hx
  rw [hfactor x, hx, zero_mul]

/-- The split-net example has no negative determinant value. -/
public theorem splitNet_no_negative_det :
    ¬ ∃ τ μ ν η : ℝ, (modeSwitchedMat splitNetSymmetric 0 τ μ ν η).det < 0 := by
  rintro ⟨τ, μ, ν, η, hneg⟩
  exact (splitNet_det_nonneg τ μ ν η).not_gt hneg

end Maxrank444.Real

