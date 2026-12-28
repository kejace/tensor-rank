module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# The real Pfaffian null-vector step

This module proves the signature identity and its nonzero null-vector consequence
on a four-dimensional real parameter space. No cyclicity or spectral simplicity
is assumed. Identifying the parameter space with the symmetrizers of a cyclic
matrix, and excluding singular symmetrizers by division, are separate obligations.
-/

@[expose] public section

namespace Maxrank444.Real.Div443

open Matrix

/-- The four-dimensional Pfaffian, in upper-triangular row order. -/
def pfaffian (S : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2

/-- The signature-(3,3) identity, valid without a skew-symmetry hypothesis. -/
theorem pfaffian_signature_identity (a b c d e f : ℝ) :
    4 * (a*f-b*e+c*d) =
      ((a+f)^2+(b-e)^2+(c+d)^2) -
      ((a-f)^2+(b+e)^2+(c-d)^2) := by
  ring

/-- Quadratic homogeneity is the reason opposite-sign vectors cannot be collinear. -/
theorem pfaffian_smul (S : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    pfaffian (t • S) = t ^ 2 * pfaffian S := by
  simp only [pfaffian, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem nonzero_kernel (f : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) :
    ∃ x, x ≠ 0 ∧ f x = 0 := by
  by_contra! h
  have hinj : Function.Injective f := by
    apply (LinearMap.ker_eq_bot).mp
    ext x
    simp only [LinearMap.mem_ker, Submodule.mem_bot]
    exact ⟨fun hf => by_contra fun hx => h x hx hf, fun hx => hx ▸ f.map_zero⟩
  have hd := f.finrank_le_finrank_of_injective hinj
  norm_num at hd

/-- Three positive coordinates of the signature decomposition. -/
def positiveCoordinates : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun S := ![S 0 1 + S 2 3, S 0 2 - S 1 3, S 0 3 + S 1 2]
  map_add' S T := by ext i; fin_cases i <;> simp <;> ring
  map_smul' t S := by ext i; fin_cases i <;> simp <;> ring

/-- Three negative coordinates of the signature decomposition. -/
def negativeCoordinates : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun S := ![S 0 1 - S 2 3, S 0 2 + S 1 3, S 0 3 - S 1 2]
  map_add' S T := by ext i; fin_cases i <;> simp <;> ring
  map_smul' t S := by ext i; fin_cases i <;> simp <;> ring

private theorem pfaffian_nonpos (S : Matrix (Fin 4) (Fin 4) ℝ)
    (h : positiveCoordinates S = 0) : pfaffian S ≤ 0 := by
  have h₀ := congrFun h 0
  have h₁ := congrFun h 1
  have h₂ := congrFun h 2
  change S 0 1 + S 2 3 = 0 at h₀
  change S 0 2 - S 1 3 = 0 at h₁
  change S 0 3 + S 1 2 = 0 at h₂
  have hs := pfaffian_signature_identity (S 0 1) (S 0 2) (S 0 3)
    (S 1 2) (S 1 3) (S 2 3)
  rw [h₀, h₁, h₂] at hs
  change S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2 ≤ 0
  nlinarith [sq_nonneg (S 0 1 - S 2 3), sq_nonneg (S 0 2 + S 1 3),
    sq_nonneg (S 0 3 - S 1 2)]

private theorem pfaffian_nonneg (S : Matrix (Fin 4) (Fin 4) ℝ)
    (h : negativeCoordinates S = 0) : 0 ≤ pfaffian S := by
  have h₀ := congrFun h 0
  have h₁ := congrFun h 1
  have h₂ := congrFun h 2
  change S 0 1 - S 2 3 = 0 at h₀
  change S 0 2 + S 1 3 = 0 at h₁
  change S 0 3 - S 1 2 = 0 at h₂
  have hs := pfaffian_signature_identity (S 0 1) (S 0 2) (S 0 3)
    (S 1 2) (S 1 3) (S 2 3)
  rw [h₀, h₁, h₂] at hs
  change 0 ≤ S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2
  nlinarith [sq_nonneg (S 0 1 + S 2 3), sq_nonneg (S 0 2 - S 1 3),
    sq_nonneg (S 0 3 + S 1 2)]

/-- Every linear pullback of the four-dimensional Pfaffian to four real
parameters has a nonzero real zero. This includes degenerate semidefinite forms. -/
theorem pfaffian_has_real_zero_on_four_space
    (L : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ) :
    ∃ x, x ≠ 0 ∧ pfaffian (L x) = 0 := by
  obtain ⟨x, hx, hpx⟩ := nonzero_kernel (positiveCoordinates.comp L)
  obtain ⟨y, hy, hny⟩ := nonzero_kernel (negativeCoordinates.comp L)
  have hqx : pfaffian (L x) ≤ 0 := pfaffian_nonpos _ hpx
  have hqy : 0 ≤ pfaffian (L y) := pfaffian_nonneg _ hny
  by_cases hzero : pfaffian (L x) = 0
  · exact ⟨x, hx, hzero⟩
  by_cases hzero' : pfaffian (L y) = 0
  · exact ⟨y, hy, hzero'⟩
  have hneg : pfaffian (L x) < 0 := lt_of_le_of_ne hqx hzero
  have hpos : 0 < pfaffian (L y) := lt_of_le_of_ne hqy (Ne.symm hzero')
  let z : ℝ → Fin 4 → ℝ := fun t => (1-t) • x + t • y
  have hcont : Continuous (fun t => pfaffian (L (z t))) := by
    unfold pfaffian z
    fun_prop
  obtain ⟨t, ht, hroot⟩ := intermediate_value_Icc (show (0 : ℝ) ≤ 1 by norm_num)
    hcont.continuousOn (show (0 : ℝ) ∈ Set.Icc
      (pfaffian (L (z 0))) (pfaffian (L (z 1))) by simpa [z] using ⟨hqx, hqy⟩)
  refine ⟨z t, ?_, hroot⟩
  intro hz
  have ht1 : t ≠ 1 := by
    intro heq
    exact hy (by simpa [z, heq] using hz)
  have heq : (1-t) • L x = (-t) • L y := by
    have hh : (1-t) • L x + t • L y = 0 := by
      simpa only [z, map_add, map_smul, map_zero] using congrArg L hz
    calc
      (1-t) • L x = -(t • L y) := eq_neg_of_add_eq_zero_left hh
      _ = (-t) • L y := (neg_smul t (L y)).symm
  have hh := congrArg pfaffian heq
  rw [pfaffian_smul, pfaffian_smul] at hh
  have hp : 0 < (1-t)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr (Ne.symm ht1))
  have hn : (1-t)^2 * pfaffian (L x) < 0 := mul_neg_of_pos_of_neg hp hneg
  have hnn : 0 ≤ (-t)^2 * pfaffian (L y) := mul_nonneg (sq_nonneg _) hpos.le
  linarith

/-- A skew four-by-four determinant is the square of the Pfaffian. -/
theorem det_eq_pfaffian_sq (S : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S.transpose = -S) : S.det = pfaffian S ^ 2 := by
  have h (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [h i i]
  rw [Matrix.det_succ_row_zero]
  simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
    hd, h 0 1, h 0 2, h 0 3, h 1 2, h 1 3, h 2 3, pfaffian]
  ring

/-- The skew form arising from a symmetric symmetrizer. -/
def skewForm (Ω B : Matrix (Fin 4) (Fin 4) ℝ) := Ω * B - B.transpose * Ω

theorem skewForm_transpose (Ω B : Matrix (Fin 4) (Fin 4) ℝ)
    (hΩ : Ω.transpose = Ω) : (skewForm Ω B).transpose = -skewForm Ω B := by
  simp [skewForm, Matrix.transpose_sub, Matrix.transpose_mul, hΩ]

/-- Kernel invariance, used before the invariant-plane dimension argument. -/
theorem symmetrizer_kernel_invariant (Ω A : Matrix (Fin 4) (Fin 4) ℝ)
    (h : Ω * A = A.transpose * Ω) (v : Fin 4 → ℝ) (hv : Ω *ᵥ v = 0) :
    Ω *ᵥ (A *ᵥ v) = 0 := by
  rw [Matrix.mulVec_mulVec, h, ← Matrix.mulVec_mulVec, hv, Matrix.mulVec_zero]

/-- Exact block sign for the singular-symmetrizer exclusion. The bottom-right
skew block is arbitrary and does not enter the answer. -/
theorem block_pfaffian (a b c d e f g h k : ℝ) :
    pfaffian (!![0, 0, -(a*e+b*g), -(a*f+b*h);
      0, 0, -(c*e+d*g), -(c*f+d*h);
      a*e+b*g, c*e+d*g, 0, k;
      a*f+b*h, c*f+d*h, -k, 0]) = -(a*d-b*c)*(e*h-f*g) := by
  simp only [pfaffian, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val]
  ring

/-- A Pfaffian zero gives a singular skew form, including the zero-skew case. -/
theorem det_skewForm_eq_zero (Ω B : Matrix (Fin 4) (Fin 4) ℝ)
    (hΩ : Ω.transpose = Ω) (hpf : pfaffian (skewForm Ω B) = 0) :
    (skewForm Ω B).det = 0 := by
  rw [det_eq_pfaffian_sq _ (skewForm_transpose Ω B hΩ), hpf, zero_pow two_ne_zero]

/-- Once the singular-symmetrizer exclusion is supplied, the null-vector
argument selects a nonsingular symmetrizer. The exclusion remains explicit. -/
theorem nonsingular_zero_of_exclusion
    (L : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ)
    (Ω : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ)
    (hexclude : ∀ x, x ≠ 0 → (Ω x).det = 0 → pfaffian (L x) ≠ 0) :
    ∃ x, x ≠ 0 ∧ (Ω x).det ≠ 0 ∧ pfaffian (L x) = 0 := by
  obtain ⟨x, hx, hpf⟩ := pfaffian_has_real_zero_on_four_space L
  exact ⟨x, hx, fun hd => hexclude x hx hd hpf, hpf⟩

/-- A normalized division triple has no singular real affine shift of `A`. -/
theorem division_shift_det_ne_zero (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (t : ℝ) : (A - t • 1).det ≠ 0 := by
  have h := hdiv (-t) 1 0 (Or.inr (Or.inl one_ne_zero))
  simpa only [one_smul, zero_smul, add_zero, neg_smul, sub_eq_neg_add] using h

/-- The block expression is nonzero when both two-by-two determinants are. -/
theorem block_pfaffian_ne_zero (a b c d e f g h : ℝ)
    (h₁ : a*d-b*c ≠ 0) (h₂ : e*h-f*g ≠ 0) :
    -(a*d-b*c)*(e*h-f*g) ≠ 0 :=
  mul_ne_zero (neg_ne_zero.mpr h₁) h₂


end Maxrank444.Real.Div443
