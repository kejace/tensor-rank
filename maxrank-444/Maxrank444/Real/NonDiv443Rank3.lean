module

public import Maxrank444.Real.NonDiv443Complete
import Maxrank444.Real.Div443CubicAbsorption
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# The real nondivision 443 bound

A rank-three contraction is normalized to the standard projection. Supported
real diagonal corrections leave a four-term pencil, using persistence of four
simple real determinant roots. The common-linear-form boundary case reduces
via a real cubic root to the previously established rank-two bound.
-/

@[expose] public section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology

private theorem lastCases_three (d : Fin 3 → ℝ) :
    Fin.lastCases (0 : ℝ) d = ![d 0, d 1, d 2, 0] := by
  ext i
  fin_cases i <;> rfl

/-- Four distinct real roots of a regular pencil give four simple terms. -/
theorem real_pencil_four_of_distinct_roots
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (hB : IsUnit B.det)
    (d : Fin 4 → ℝ) (hd : Function.Injective d)
    (hz : ∀ i, (d i • B - C).det = 0) :
    HasRankLe (![B, C] : Tensor3 ℝ 4 4 2) 4 := by
  classical
  have he (i : Fin 4) : Module.End.HasEigenvalue (B⁻¹ * C).toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    have hm : scalar (Fin 4) (d i) - B⁻¹ * C = B⁻¹ * (d i • B - C) := by
      simp [Matrix.mul_sub, Matrix.nonsing_inv_mul B hB,
        Matrix.scalar, Matrix.smul_one_eq_diagonal]
    rw [hm, Matrix.det_mul, hz i, mul_zero]
  choose v hv using fun i ↦ (he i).exists_hasEigenvector
  let b := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' (B⁻¹ * C).toLin' d hd v hv)
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hS (i j : Fin 4) : S i j = v j i := by
    simp [S, b₀, b, Module.Basis.toMatrix_apply]
  have hAS : (B⁻¹ * C) * S = S * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    simp only [Matrix.mul_apply, hS]
    have hij := congrFun ((hv j).apply_eq_smul) i
    change (∑ k, (B⁻¹ * C) i k * v j k) = v j i * d j
    change (∑ k, (B⁻¹ * C) i k * v j k) = d j * v j i at hij
    simpa only [mul_comm] using hij
  have hr := hasRankLe_mul_left B
    (real_identity_pencil_rank_of_diagonalization (B⁻¹ * C) S V d hSV hAS)
  convert hr using 1
  funext k
  fin_cases k
  · simp
  · exact (B.mul_nonsing_inv_cancel_left C hB).symm

/-- A pencil near one with four equally spaced simple real roots still has
four real roots. Only continuity at five test points is used. -/
theorem real_pencil_four_near_split
    (B C : ℝ → Matrix (Fin 4) (Fin 4) ℝ)
    (hB : Continuous B) (hC : Continuous C)
    (hu : (B 0).det ≠ 0) (r κ : ℝ) (hκ : κ ≠ 0)
    (hbase : ∀ x : ℝ, (x • B 0 - C 0).det =
      κ * ∏ j : Fin 4, (x - (r + j.val))) :
    ∃ t : ℝ, t ≠ 0 ∧ HasRankLe (![B t, C t] : Tensor3 ℝ 4 4 2) 4 := by
  let F (t x : ℝ) := (x • B t - C t).det
  let a (j : Fin 5) : ℝ := r + j.val - 1 / 2
  let weights : Fin 5 → ℝ := ![105 / 16, -15 / 16, 9 / 16, -15 / 16, 105 / 16]
  have hpoints (j : Fin 5) : F 0 (a j) = κ * weights j := by
    rw [show F 0 (a j) = (a j • B 0 - C 0).det from rfl, hbase]
    fin_cases j <;> norm_num [a, weights, Fin.prod_univ_four] <;> ring_nf <;> simp
  have hnonzero (j : Fin 5) : F 0 (a j) ≠ 0 := by
    rw [hpoints]
    apply mul_ne_zero hκ
    fin_cases j <;> norm_num [weights]
  have hF (j : Fin 5) : Continuous (fun t ↦ F t (a j)) := by
    unfold F
    fun_prop
  have hs : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ j, 0 < F t (a j) * F 0 (a j) := by
    rw [Filter.eventually_all]
    intro j
    exact ((hF j).mul_const (F 0 (a j))).continuousAt.eventually
      (isOpen_Ioi.mem_nhds (mul_self_pos.mpr (hnonzero j)))
  have hunit : ∀ᶠ t in 𝓝 (0 : ℝ), (B t).det ≠ 0 := by
    have hc : Continuous (fun t ↦ (B t).det) := by fun_prop
    exact hc.continuousAt.eventually_ne hu
  obtain ⟨ε, hε, heps⟩ := Metric.eventually_nhds_iff.mp (hs.and hunit)
  let t := ε / 2
  have ht : t ≠ 0 := by dsimp [t]; positivity
  have hnear : dist t 0 < ε := by
    rw [Real.dist_eq, sub_zero, abs_of_pos (by dsimp [t]; positivity)]
    dsimp [t]
    linarith
  obtain ⟨hst, hut⟩ := heps hnear
  have hroot (i : Fin 4) : ∃ x ∈ Ioo (r + i.val - 1 / 2)
      (r + i.val + 1 / 2), F t x = 0 := by
    have hl := hst i.castSucc
    have hr := hst i.succ
    have hneg₀ : F 0 (a i.castSucc) * F 0 (a i.succ) < 0 := by
      rw [hpoints, hpoints]
      have hk : 0 < κ ^ 2 := sq_pos_of_ne_zero hκ
      fin_cases i <;> norm_num [weights] <;> nlinarith
    have hneg : F t (a i.castSucc) * F t (a i.succ) < 0 := by
      have hp := mul_pos hl hr
      have hh : 0 < (F t (a i.castSucc) * F t (a i.succ)) *
          (F 0 (a i.castSucc) * F 0 (a i.succ)) := by nlinarith [hp]
      exact (mul_pos_iff.mp hh).resolve_left (fun h => (not_lt_of_gt hneg₀) h.2) |>.1
    have ha₁ : a i.castSucc = r + i.val - 1 / 2 := by simp [a]
    have ha₂ : a i.succ = r + i.val + 1 / 2 := by simp [a]; ring
    rw [ha₁, ha₂] at hneg
    have hc : Continuous (F t) := by unfold F; fun_prop
    have hab : r + i.val - 1 / 2 ≤ r + i.val + 1 / 2 := by linarith
    obtain ⟨x, hx, hfx⟩ : ∃ x ∈ Icc (r + i.val - 1 / 2)
        (r + i.val + 1 / 2), F t x = 0 := by
      rcases mul_neg_iff.mp hneg with h | h
      · exact intermediate_value_Icc' hab hc.continuousOn ⟨h.2.le, h.1.le⟩
      · exact intermediate_value_Icc hab hc.continuousOn ⟨h.1.le, h.2.le⟩
    refine ⟨x, ⟨lt_of_le_of_ne hx.1 ?_, lt_of_le_of_ne hx.2 ?_⟩, hfx⟩
    · intro heq
      rw [heq, hfx, zero_mul] at hneg
      exact lt_irrefl _ hneg
    · intro heq
      rw [← heq, hfx, mul_zero] at hneg
      exact lt_irrefl _ hneg
  choose d hd hz using hroot
  refine ⟨t, ht, real_pencil_four_of_distinct_roots (B t) (C t)
    (isUnit_iff_ne_zero.mpr hut) d ?_ hz⟩
  intro i j hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have hv : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast hlt
    linarith [(hd i).2, (hd j).1]
  · have hv : (j.val : ℝ) + 1 ≤ i.val := by exact_mod_cast hlt
    linarith [(hd i).1, (hd j).2]

/-- Three supported diagonal corrections suffice when the first pencil slice
has nonzero bottom-right entry. -/
theorem real_supported_perturbation_of_bottom_right
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (hB : B 3 3 ≠ 0) :
    ∃ d e : Fin 3 → ℝ,
      HasRankLe (![B - diagonal (Fin.lastCases 0 d),
        C - diagonal (Fin.lastCases 0 e)] : Tensor3 ℝ 4 4 2) 4 := by
  let r := C 3 3 / B 3 3
  let D (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![t, t, t, 1]
  let N (t : ℝ) := D t * B + diagonal ![1, 1, 1, 0]
  let M (t : ℝ) := D t * C + diagonal ![r + 1, r + 2, r + 3, 0]
  have hN : Continuous N := by dsimp [N, D]; fun_prop
  have hM : Continuous M := by dsimp [M, D]; fun_prop
  have hdet : (N 0).det = B 3 3 := by
    rw [Matrix.det_succ_row_zero]
    norm_num [N, D, Matrix.diagonal_mul, Matrix.det_fin_three,
      Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  have hbase (x : ℝ) : (x • N 0 - M 0).det =
      B 3 3 * ∏ j : Fin 4, (x - (r + j.val)) := by
    rw [Matrix.det_succ_row_zero]
    norm_num [N, M, D, Matrix.diagonal_mul, Matrix.det_fin_three,
      Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove, Fin.prod_univ_four]
    dsimp [r]
    field_simp
  obtain ⟨t, ht, hp⟩ := real_pencil_four_near_split N M hN hM
    (by rwa [hdet]) r (B 3 3) hB hbase
  let E : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![t⁻¹, t⁻¹, t⁻¹, 1]
  refine ⟨fun _ ↦ -t⁻¹, ![-t⁻¹ * (r + 1), -t⁻¹ * (r + 2),
    -t⁻¹ * (r + 3)], ?_⟩
  convert hasRankLe_mul_left E hp using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [E, N, M, D, Matrix.diagonal_mul, lastCases_three, ht] <;> field_simp

/-- The second pencil slice can supply the nonzero bottom-right entry. -/
theorem real_supported_perturbation_of_bottom_right_ne_zero
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (h : B 3 3 ≠ 0 ∨ C 3 3 ≠ 0) :
    ∃ d e : Fin 3 → ℝ,
      HasRankLe (![B - diagonal (Fin.lastCases 0 d),
        C - diagonal (Fin.lastCases 0 e)] : Tensor3 ℝ 4 4 2) 4 := by
  rcases h with h | h
  · exact real_supported_perturbation_of_bottom_right B C h
  · obtain ⟨e, d, hp⟩ := real_supported_perturbation_of_bottom_right C B h
    refine ⟨d, e, ?_⟩
    convert hasRankLe_slice_map (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℝ) hp using 1
    ext k i j
    fin_cases k <;> simp [Fin.sum_univ_two]

/-- The two-correction construction with normalized independent crossing
forms. The limiting roots are exactly `1, 2, 3, 4`. -/
theorem real_supported_perturbation_of_crossing_normalized
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (hB : B 3 3 = 0) (hC : C 3 3 = 0)
    (hpB : B 2 3 = 1) (hpC : C 2 3 = 3)
    (hqB : B 3 2 = 1) (hqC : C 3 2 = 4) :
    ∃ d e : Fin 3 → ℝ,
      HasRankLe (![B - diagonal (Fin.lastCases 0 d),
        C - diagonal (Fin.lastCases 0 e)] : Tensor3 ℝ 4 4 2) 4 := by
  let D (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![t, t, 1, 1]
  let N (t : ℝ) := D t * B + diagonal ![1, 1, -B 2 2, 0]
  let M (t : ℝ) := D t * C + diagonal ![1, 2, -C 2 2, 0]
  have hN : Continuous N := by dsimp [N, D]; fun_prop
  have hM : Continuous M := by dsimp [M, D]; fun_prop
  have hdet : (N 0).det = -1 := by
    rw [Matrix.det_succ_row_zero]
    norm_num [N, D, Matrix.diagonal_mul, Matrix.det_fin_three,
      Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove, hB, hpB, hqB]
  have hbase (x : ℝ) : (x • N 0 - M 0).det =
      -1 * ∏ j : Fin 4, (x - (1 + j.val)) := by
    rw [Matrix.det_succ_row_zero]
    norm_num [N, M, D, Matrix.diagonal_mul, Matrix.det_fin_three,
      Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove, Fin.prod_univ_four,
      hB, hC, hpB, hpC, hqB, hqC]
    ring
  obtain ⟨t, ht, hp⟩ := real_pencil_four_near_split N M hN hM
    (by rw [hdet]; norm_num) 1 (-1) (by norm_num) hbase
  let E : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![t⁻¹, t⁻¹, 1, 1]
  refine ⟨![-t⁻¹, -t⁻¹, B 2 2], ![-t⁻¹, -2 * t⁻¹, C 2 2], ?_⟩
  convert hasRankLe_mul_left E hp using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [E, N, M, D, Matrix.diagonal_mul, lastCases_three, ht] <;> field_simp

/-- The supported corrections use three terms shared with the rank-three
slice; the residual pencil uses four. -/
theorem real_rankThree_seven_of_supported_perturbation
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (d e : Fin 3 → ℝ)
    (hp : HasRankLe (![T 1 - diagonal (Fin.lastCases 0 d),
      T 2 - diagonal (Fin.lastCases 0 e)] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe T 7 := by
  let D : Fin 3 → Fin 3 → ℝ := ![fun _ ↦ 1, d, e]
  let R : Tensor3 ℝ 4 4 3 := fun k ↦
    if k = 0 then 0 else if k = 1 then T 1 - diagonal (Fin.lastCases 0 d)
    else T 2 - diagonal (Fin.lastCases 0 e)
  have hR : HasRankLe R 4 := by
    obtain ⟨a, b, c, hc⟩ := hp
    refine ⟨a, b, fun l k ↦ if k = 0 then 0 else if k = 1 then c l 0 else c l 1, ?_⟩
    intro k i j
    fin_cases k
    · simp [R]
    · simpa [R] using hc 0 i j
    · simpa [R] using hc 1 i j
  have he : T = (fun k ↦ diagonal (Fin.lastCases 0 (D k))) + R := by
    funext k
    fin_cases k <;> simp [D, R, h₀]
  rw [he]
  exact hasRankLe_add (hasRankLe_diagonal_last_zero D) hR

/-- The nonzero bottom-right Schur branch, with no minimum-rank premise. -/
theorem real_rankThree_seven_of_bottom_right
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (h : T 1 3 3 ≠ 0 ∨ T 2 3 3 ≠ 0) : HasRankLe T 7 := by
  obtain ⟨d, e, hp⟩ := real_supported_perturbation_of_bottom_right_ne_zero (T 1) (T 2) h
  exact real_rankThree_seven_of_supported_perturbation T h₀ d e hp

/-- A common zero last row is handled by completing that row and projecting
it away after applying the nonzero bottom-right construction. -/
theorem real_rankThree_seven_of_last_row_zero
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (hB : ∀ j, T 1 3 j = 0) (hC : ∀ j, T 2 3 j = 0) : HasRankLe T 7 := by
  let U : Tensor3 ℝ 4 4 3 := ![T 0, T 1 + diagonal ![0, 0, 0, 1], T 2]
  have hu : HasRankLe U 7 := real_rankThree_seven_of_bottom_right U h₀
    (Or.inl (by simp [U, hB]))
  let P : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![1, 1, 1, 0]
  convert hasRankLe_mul_left P hu using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [P, U, Matrix.diagonal_mul, h₀, hB, hC, lastCases_three]

/-- Transposition gives the common zero last-column branch. -/
theorem real_rankThree_seven_of_last_column_zero
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (hB : ∀ i, T 1 i 3 = 0) (hC : ∀ i, T 2 i 3 = 0) : HasRankLe T 7 := by
  have h := real_rankThree_seven_of_last_row_zero (fun k ↦ (T k)ᵀ)
    (by simp [h₀]) hB hC
  simpa only [transpose_transpose] using hasRankLe_transpose h

/-- Arbitrary independent crossing forms are normalized by an invertible
change of the two pencil coordinates. -/
theorem real_rankThree_seven_of_crossing_minor
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (hB : T 1 3 3 = 0) (hC : T 2 3 3 = 0)
    (h : T 1 2 3 * T 2 3 2 - T 2 2 3 * T 1 3 2 ≠ 0) : HasRankLe T 7 := by
  let p := T 1 2 3
  let p' := T 2 2 3
  let q := T 1 3 2
  let q' := T 2 3 2
  let Δ := p * q' - p' * q
  have hΔ : Δ ≠ 0 := h
  let B := ((q' - p') / Δ) • T 1 + ((p - q) / Δ) • T 2
  let C := ((3*q' - 4*p') / Δ) • T 1 + ((4*p - 3*q) / Δ) • T 2
  have hB₃₃ : B 3 3 = 0 := by simp [B, hB, hC]
  have hC₃₃ : C 3 3 = 0 := by simp [C, hB, hC]
  have hBp : B 2 3 = 1 := by
    change (q' - p') / Δ * p + (p - q) / Δ * p' = 1
    field_simp
    dsimp [Δ]
    ring
  have hBq : B 3 2 = 1 := by
    change (q' - p') / Δ * q + (p - q) / Δ * q' = 1
    field_simp
    dsimp [Δ]
    ring
  have hCp : C 2 3 = 3 := by
    change (3*q' - 4*p') / Δ * p + (4*p - 3*q) / Δ * p' = 3
    field_simp
    dsimp [Δ]
    ring
  have hCq : C 3 2 = 4 := by
    change (3*q' - 4*p') / Δ * q + (4*p - 3*q) / Δ * q' = 4
    field_simp
    dsimp [Δ]
    ring
  obtain ⟨d, e, hp⟩ := real_supported_perturbation_of_crossing_normalized B C
    hB₃₃ hC₃₃ hBp hCp hBq hCq
  let U : Tensor3 ℝ 4 4 3 := ![T 0, B, C]
  have hu : HasRankLe U 7 := real_rankThree_seven_of_supported_perturbation U h₀ d e hp
  let R : Matrix (Fin 3) (Fin 3) ℝ :=
    !![1, 0, 0; 0, 4*p - 3*q, q - p; 0, 4*p' - 3*q', q' - p']
  have hrec (a b : ℝ) :
      (4*a - 3*b) • B + (b - a) • C =
        (((a*q' - b*p') / Δ) • T 1 + ((b*p - a*q) / Δ) • T 2) := by
    ext i j
    simp only [B, C, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  have hrecB : (4*p - 3*q) • B + (q - p) • C = T 1 := by
    rw [hrec]
    have hn : p*q' - q*p' = Δ := by dsimp [Δ]; ring
    rw [hn, div_self hΔ]
    simp [mul_comm]
  have hrecC : (4*p' - 3*q') • B + (q' - p') • C = T 2 := by
    rw [hrec]
    have hnum : q'*p - p'*q = Δ := by dsimp [Δ]; ring
    rw [hnum, div_self hΔ]
    simp [mul_comm]
  convert hasRankLe_slice_map R hu using 1
  funext k
  fin_cases k
  · simp [R, U, Fin.sum_univ_three]
  · simpa [R, U, Fin.sum_univ_three] using hrecB.symm
  · simpa [R, U, Fin.sum_univ_three] using hrecC.symm

/-- If every contraction from one nonzero pair of coefficient vectors is
dependent on every contraction from the other, both pairs have a common
nonzero annihilating pencil coordinate. -/
theorem common_annihilator_of_no_crossing
    (p p' q q' : Fin 3 → ℝ)
    (hp : ∃ i, p i ≠ 0 ∨ p' i ≠ 0)
    (hq : ∃ j, q j ≠ 0 ∨ q' j ≠ 0)
    (hcross : ∀ i j, p i * q' j - p' i * q j = 0) :
    ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧
      (∀ i, s * p i + t * p' i = 0) ∧
      (∀ j, s * q j + t * q' j = 0) := by
  obtain ⟨i, hi⟩ := hp
  by_cases hpi : p i = 0
  · have hpi' : p' i ≠ 0 := hi.resolve_left (not_not.mpr hpi)
    have hqz (j) : q j = 0 := by
      have hh := hcross i j
      rw [hpi, zero_mul, zero_sub, neg_eq_zero] at hh
      exact (mul_eq_zero.mp hh).resolve_left hpi'
    obtain ⟨j, hj⟩ := hq
    have hqj : q' j ≠ 0 := hj.resolve_left (not_not.mpr (hqz j))
    refine ⟨1, 0, Or.inl one_ne_zero, ?_, ?_⟩
    · intro l
      have hh := hcross l j
      rw [hqz j, mul_zero, sub_zero] at hh
      simpa using (mul_eq_zero.mp hh).resolve_right hqj
    · intro l
      simp [hqz]
  · have hqrel (j) : -p' i * q j + p i * q' j = 0 := by
      linear_combination hcross i j
    obtain ⟨j, hj⟩ := hq
    have hqj : q j ≠ 0 := by
      rcases hj with hj | hj
      · exact hj
      · intro hz
        have hh := hqrel j
        rw [hz, mul_zero, zero_add] at hh
        exact hj ((mul_eq_zero.mp hh).resolve_left hpi)
    refine ⟨-p' i, p i, Or.inr hpi, ?_, hqrel⟩
    intro l
    apply (mul_eq_zero.mp (show (-p' i * p l + p i * p' l) * q j = 0 from ?_)).resolve_right hqj
    linear_combination p l * hcross i j - p i * hcross l j

/-- A crossing minor at any one of the first three coordinates suffices. -/
theorem real_rankThree_seven_of_crossing_at
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (hB : T 1 3 3 = 0) (hC : T 2 3 3 = 0) (j : Fin 3)
    (h : T 1 j.castSucc 3 * T 2 3 j.castSucc -
      T 2 j.castSucc 3 * T 1 3 j.castSucc ≠ 0) : HasRankLe T 7 := by
  classical
  let p := Equiv.swap j.castSucc (2 : Fin 4)
  let U : Tensor3 ℝ 4 4 3 := fun k ↦ (T k).submatrix p p
  have hp3 : p 3 = 3 := by fin_cases j <;> decide
  have hp2 : p 2 = j.castSucc := by simp [p]
  have hu₀ : U 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)) := by
    fin_cases j <;> ext a b <;> fin_cases a <;> fin_cases b <;>
      norm_num [U, p, h₀, lastCases_three, Equiv.swap_apply_def]
  have hu := real_rankThree_seven_of_crossing_minor U hu₀
    (by simpa [U, Matrix.submatrix_apply, hp3] using hB)
    (by simpa [U, Matrix.submatrix_apply, hp3] using hC)
    (by simpa [U, Matrix.submatrix_apply, hp3, hp2] using h)
  obtain ⟨a, b, c, hc⟩ := hu
  refine ⟨fun l i ↦ a l (p i), fun l i ↦ b l (p i), c, ?_⟩
  intro k i j
  simpa [U, Matrix.submatrix_apply, p] using hc k (p i) (p j)

/-- A shear within the three-dimensional support turns a crossing between
different coordinates into a crossing at a single coordinate. -/
theorem real_rankThree_seven_of_crossing_pair
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (hB : T 1 3 3 = 0) (hC : T 2 3 3 = 0) (i j : Fin 3)
    (h : T 1 i.castSucc 3 * T 2 3 j.castSucc -
      T 2 i.castSucc 3 * T 1 3 j.castSucc ≠ 0) : HasRankLe T 7 := by
  classical
  by_cases hd : T 1 j.castSucc 3 * T 2 3 j.castSucc -
      T 2 j.castSucc 3 * T 1 3 j.castSucc ≠ 0
  · exact real_rankThree_seven_of_crossing_at T h₀ hB hC j hd
  have hd₀ : T 1 j.castSucc 3 * T 2 3 j.castSucc -
      T 2 j.castSucc 3 * T 1 3 j.castSucc = 0 := not_ne_iff.mp hd
  have hij : i ≠ j := by intro he; subst i; exact h hd₀
  let E : Matrix (Fin 4) (Fin 4) ℝ := single j.castSucc i.castSucc 1
  let L := 1 + E
  let R := 1 - E
  have hE : E * E = 0 := by
    apply Matrix.single_mul_single_of_ne
    exact fun he ↦ hij (Fin.castSucc_injective _ he)
  have hLR : L * R = 1 := by
    calc
      L * R = 1 - E * E := by dsimp [L, R]; noncomm_ring
      _ = 1 := by rw [hE]; simp
  have hRL : R * L = 1 := by
    calc
      R * L = 1 - E * E := by dsimp [L, R]; noncomm_ring
      _ = 1 := by rw [hE]; simp
  let S : Matrix (Fin 4) (Fin 4) ℝ := diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1))
  have hES : E * S = E := by
    ext a b
    by_cases hb : b = i.castSucc
    · subst b; simp [S, Matrix.mul_diagonal]
    · simp [S, Matrix.mul_diagonal, E, Matrix.single, Ne.symm hb]
  have hSE : S * E = E := by
    ext a b
    by_cases ha : a = j.castSucc
    · subst a; simp [S, Matrix.diagonal_mul]
    · simp [S, Matrix.diagonal_mul, E, Matrix.single, Ne.symm ha]
  let U : Tensor3 ℝ 4 4 3 := fun k ↦ L * T k * R
  have hu₀ : U 0 = S := by
    change L * T 0 * R = S
    rw [h₀]
    change (1 + E) * S * (1 - E) = S
    rw [add_mul, one_mul, hES, mul_sub, mul_one, add_mul, hSE, hE]
    simp
  have hentries (A : Matrix (Fin 4) (Fin 4) ℝ) :
      (L*A*R) 3 3 = A 3 3 ∧
      (L*A*R) j.castSucc 3 = A j.castSucc 3 + A i.castSucc 3 ∧
      (L*A*R) 3 j.castSucc = A 3 j.castSucc := by
    fin_cases i <;> fin_cases j <;> norm_num at hij <;>
      simp [L, R, E, Matrix.mul_apply, Fin.sum_univ_four, Matrix.single] <;> ring
  have hu := real_rankThree_seven_of_crossing_at U hu₀
    (by exact (hentries (T 1)).1.trans hB)
    (by exact (hentries (T 2)).1.trans hC) j (by
      change (L*T 1*R) j.castSucc 3 * (L*T 2*R) 3 j.castSucc -
        (L*T 2*R) j.castSucc 3 * (L*T 1*R) 3 j.castSucc ≠ 0
      rw [(hentries (T 1)).2.1, (hentries (T 2)).2.1,
        (hentries (T 1)).2.2, (hentries (T 2)).2.2]
      intro hz
      apply h
      linear_combination hz - hd₀)
  convert hasRankLe_mul_right L (hasRankLe_mul_left R hu) using 1
  funext k
  change T k = R * (L * T k * R) * L
  symm
  calc
    R * (L * T k * R) * L = (R * L) * T k * (R * L) := by simp only [Matrix.mul_assoc]
    _ = T k := by rw [hRL]; simp

/-- A nonzero pencil coordinate supported on the leading three-by-three
block reduces to the already proved rank-two branch by a real cubic root. -/
theorem real_rankThree_seven_of_supported_combination
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)))
    (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0)
    (hrow : ∀ i, (s • T 1 + t • T 2) 3 i = 0)
    (hcol : ∀ i, (s • T 1 + t • T 2) i 3 = 0) : HasRankLe T 7 := by
  let A := s • T 1 + t • T 2
  let M := A.submatrix Fin.castSucc Fin.castSucc
  obtain ⟨τ, hτ⟩ := Div443.real_three_operator_shift_rank_le_two M
  let c : Fin 3 → ℝ := ![-τ, s, t]
  have hc : c ≠ 0 := by
    intro hz
    rcases hst with hs | ht
    · exact hs (by simpa [c] using congrFun hz 1)
    · exact ht (by simpa [c] using congrFun hz 2)
  apply real_443_hasRankLe_seven_of_rankTwo_combination T c hc
  let E : Matrix (Fin 4) (Fin 3) ℝ := (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix id Fin.castSucc
  have hsum : ∑ k, c k • T k = A - τ • T 0 := by
    simp [c, A, Fin.sum_univ_three]
    abel
  have he : A - τ • T 0 = E * (M - τ • 1) * Eᵀ := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [E, M, Matrix.mul_apply, Matrix.submatrix_apply,
        Matrix.one_apply,
        Fin.sum_univ_three, h₀, lastCases_three,
        show ∀ i, A 3 i = 0 from hrow, show ∀ i, A i 3 = 0 from hcol]
  rw [hsum, he]
  exact (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_mul_le_right _ _).trans hτ)

/-- Every triple containing the standard rank-three projection has rank at
most seven over the reals. -/
theorem real_rankThree_normalized_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 3)
    (h₀ : T 0 = diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1))) : HasRankLe T 7 := by
  classical
  by_cases hd : T 1 3 3 ≠ 0 ∨ T 2 3 3 ≠ 0
  · exact real_rankThree_seven_of_bottom_right T h₀ hd
  push Not at hd
  obtain ⟨hB, hC⟩ := hd
  by_cases hp : ∀ i : Fin 3, T 1 i.castSucc 3 = 0 ∧ T 2 i.castSucc 3 = 0
  · apply real_rankThree_seven_of_last_column_zero T h₀
    · intro i
      cases i using Fin.lastCases
      · exact hB
      · exact (hp _).1
    · intro i
      cases i using Fin.lastCases
      · exact hC
      · exact (hp _).2
  by_cases hq : ∀ i : Fin 3, T 1 3 i.castSucc = 0 ∧ T 2 3 i.castSucc = 0
  · apply real_rankThree_seven_of_last_row_zero T h₀
    · intro i
      cases i using Fin.lastCases
      · exact hB
      · exact (hq _).1
    · intro i
      cases i using Fin.lastCases
      · exact hC
      · exact (hq _).2
  by_cases hx : ∃ i j : Fin 3, T 1 i.castSucc 3 * T 2 3 j.castSucc -
      T 2 i.castSucc 3 * T 1 3 j.castSucc ≠ 0
  · obtain ⟨i, j, hij⟩ := hx
    exact real_rankThree_seven_of_crossing_pair T h₀ hB hC i j hij
  push Not at hp hq hx
  have hp' : ∃ i : Fin 3, T 1 i.castSucc 3 ≠ 0 ∨ T 2 i.castSucc 3 ≠ 0 := by
    obtain ⟨i, hi⟩ := hp
    by_cases h : T 1 i.castSucc 3 = 0
    · exact ⟨i, Or.inr (hi h)⟩
    · exact ⟨i, Or.inl h⟩
  have hq' : ∃ i : Fin 3, T 1 3 i.castSucc ≠ 0 ∨ T 2 3 i.castSucc ≠ 0 := by
    obtain ⟨i, hi⟩ := hq
    by_cases h : T 1 3 i.castSucc = 0
    · exact ⟨i, Or.inr (hi h)⟩
    · exact ⟨i, Or.inl h⟩
  obtain ⟨s, t, hst, hpz, hqz⟩ := common_annihilator_of_no_crossing
    (fun i : Fin 3 ↦ T 1 i.castSucc 3) (fun i : Fin 3 ↦ T 2 i.castSucc 3)
    (fun i : Fin 3 ↦ T 1 3 i.castSucc) (fun i : Fin 3 ↦ T 2 3 i.castSucc) hp' hq' hx
  apply real_rankThree_seven_of_supported_combination T h₀ s t hst
  · intro i
    cases i using Fin.lastCases
    · simp [hB, hC]
    · exact hqz _
  · intro i
    cases i using Fin.lastCases
    · simp [hB, hC]
    · exact hpz _


/-- Real rank-three matrix normalization by independent row and column changes. -/
theorem real_rankThree_normal_form (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hM : M.rank = 3) :
    ∃ L W : Matrix (Fin 4) (Fin 4) ℝ, IsUnit L ∧ IsUnit W ∧
      L * M * W = Matrix.diagonal (Fin.lastCases 0 (fun _ : Fin 3 ↦ 1)) := by
  classical
  have hn : ∃ (L W : Matrix (Fin 4) (Fin 4) ℝ) (e : Fin 4 ≃ Fin 3 ⊕ Fin 1),
      IsUnit L ∧ IsUnit W ∧
      L * M * W = (Matrix.fromBlocks 1 0 0 0).submatrix e e := by
    have hn := Matrix.exists_rank_normal_form M
    rw [hM] at hn
    obtain ⟨L, W, e, hL, hW, hn⟩ := hn
    exact ⟨L, W, e, hL, hW, hn⟩
  obtain ⟨L, W, e, hL, hW, hn⟩ := hn
  let f : Fin 3 ⊕ Fin 1 ≃ Fin 4 := finSumFinEquiv
  let s := e.trans f
  let E : Matrix (Fin 4) (Fin 4) ℝ := (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix s.symm id
  let F : Matrix (Fin 4) (Fin 4) ℝ := (1 : Matrix (Fin 4) (Fin 4) ℝ).submatrix id s.symm
  have hE : IsUnit E := (Matrix.isUnit_submatrix_equiv s.symm (Equiv.refl _)).mpr isUnit_one
  have hF : IsUnit F := (Matrix.isUnit_submatrix_equiv (Equiv.refl _) s.symm).mpr isUnit_one
  refine ⟨E * L, W * F, hE.mul hL, hW.mul hF, ?_⟩
  have he : e ∘ s.symm = f.symm := by
    funext i
    simp [s]
  calc
    (E * L) * M * (W * F) = E * (L * M * W) * F := by simp only [Matrix.mul_assoc]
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
    _ = _ := by
      ext i j
      fin_cases i <;> fin_cases j <;> rfl

/-- Any nonzero slice coefficient vector can be the first vector of a coefficient basis. -/
theorem real_exists_basis_first443 (c : Fin 3 → ℝ) (hc : c ≠ 0) :
    ∃ b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ), b 0 = c := by
  classical
  have hs : LinearIndepOn ℝ id ({c} : Set (Fin 3 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hc
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 3))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨c, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton c)⟩
  refine ⟨(b.reindex e).reindex (Equiv.swap (e j) 0), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j


/-- A specified rank-three first slice suffices, before any normalization. -/
theorem real_443_hasRankLe_seven_of_rankThree_first
    (T : Tensor3 ℝ 4 4 3) (hT : (T 0).rank = 3) : HasRankLe T 7 := by
  obtain ⟨L, W, hL, hW, hn⟩ := real_rankThree_normal_form (T 0) hT
  have hLd := (Matrix.isUnit_iff_isUnit_det L).mp hL
  have hWd := (Matrix.isUnit_iff_isUnit_det W).mp hW
  have hu := real_rankThree_normalized_hasRankLe_seven (fun k ↦ L * T k * W) hn
  convert hasRankLe_mul_right W⁻¹ (hasRankLe_mul_left L⁻¹ hu) using 1
  funext k
  symm
  calc
    L⁻¹ * (L * T k * W) * W⁻¹ = (L⁻¹ * L) * T k * (W * W⁻¹) := by
      simp only [Matrix.mul_assoc]
    _ = T k := by
      rw [Matrix.nonsing_inv_mul L hLd, Matrix.mul_nonsing_inv W hWd]
      simp

/-- Any nonzero coefficient vector giving a rank-three matrix gives the
seven-term bound, without additional minimum-rank hypotheses. -/
theorem real_443_hasRankLe_seven_of_rankThree_combination
    (T : Tensor3 ℝ 4 4 3) (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hr : (∑ k, c k • T k).rank = 3) : HasRankLe T 7 := by
  classical
  obtain ⟨b, hb⟩ := real_exists_basis_first443 c hc
  let F := Fintype.linearCombination ℝ T
  let S : Tensor3 ℝ 4 4 3 := fun k ↦ F (b k)
  have hs : HasRankLe S 7 := real_443_hasRankLe_seven_of_rankThree_first S
    (by simpa only [S, F, hb, Fintype.linearCombination_apply] using hr)
  have hrec (k : Fin 3) : T k = ∑ l, b.repr (Pi.single k 1) l • S l := by
    calc
      T k = F (Pi.single k 1) := by simp [F]
      _ = F (∑ l, b.repr (Pi.single k 1) l • b l) :=
        congrArg F (b.sum_repr (Pi.single k 1)).symm
      _ = _ := by simp only [map_sum, map_smul, S]
  convert hasRankLe_slice_map (fun k l ↦ b.repr (Pi.single k 1) l) hs using 1
  funext k
  exact hrec k

/-- Every real nondivision four-by-four-by-three tensor has rank at most
seven. The rank-at-most-two and minimum-rank-three branches are both closed. -/
public theorem nondivision_443_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 3) (hT : ¬ IsDivision443 T) : HasRankLe T 7 := by
  apply nondivision_443_hasRankLe_seven_of_minRankThree ?_ T hT
  intro U _ _ hU
  obtain ⟨c, hc, hr, _⟩ := hU
  exact real_443_hasRankLe_seven_of_rankThree_combination U c hc hr


end Maxrank444.Real
