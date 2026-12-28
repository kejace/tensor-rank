module

public import Maxrank444.Real.DefectiveDivisionRank8Final
import Mathlib.Tactic

/-!
# Diagonal SPD cross-product spaces: exact algebraic certificates

The slice convention is R21 (3). This file proves division, the quaternion
specialization, and the perturbed Pfaffian identities (7), (8), (11).
The negative-null-curve to four-slice absorption implication is not established
here; in particular the full anisotropic rank bound is not asserted.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

/-- R21's `N_P(v)` for diagonal `P`. -/
def spdCrossProductN (α β γ x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, -x, -y, -z; x, 0, -α*z, α*y;
     y, β*z, 0, -β*x; z, -γ*y, γ*x, 0]

/-- The ordered slices `I, N_P(e₁), N_P(e₂), N_P(e₃)`. -/
def spdCrossProductTensor (α β γ : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, spdCrossProductN α β γ 1 0 0,
    spdCrossProductN α β γ 0 1 0, spdCrossProductN α β γ 0 0 1]

/-- Scalar plus cross-product multiplication. -/
def spdCrossProductCombination (α β γ r x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  r • 1 + spdCrossProductN α β γ x y z

public theorem spdCrossProduct_linear_combination (α β γ : ℝ) (t : Fin 4 → ℝ) :
    ∑ k, t k • spdCrossProductTensor α β γ k =
      spdCrossProductCombination α β γ (t 0) (t 1) (t 2) (t 3) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spdCrossProductTensor, spdCrossProductCombination, spdCrossProductN,
      Fin.sum_univ_four] <;> ring

/-- Exact norm factorization, valid without positivity assumptions. -/
public theorem spdCrossProduct_det (α β γ r x y z : ℝ) :
    (spdCrossProductCombination α β γ r x y z).det =
      (r^2 + x^2 + y^2 + z^2) *
        (r^2 + β*γ*x^2 + α*γ*y^2 + α*β*z^2) := by
  norm_num [spdCrossProductCombination, spdCrossProductN,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
    Fin.succAbove, Matrix.one_apply]
  ring

private theorem weighted_norm_pos (a b c r x y z : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hne : r ≠ 0 ∨ x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    0 < r^2 + a*x^2 + b*y^2 + c*z^2 := by
  have h0 := sq_nonneg r
  have h1 := mul_nonneg ha.le (sq_nonneg x)
  have h2 := mul_nonneg hb.le (sq_nonneg y)
  have h3 := mul_nonneg hc.le (sq_nonneg z)
  rcases hne with h | h | h | h
  · linarith [sq_pos_of_ne_zero h]
  · linarith [mul_pos ha (sq_pos_of_ne_zero h)]
  · linarith [mul_pos hb (sq_pos_of_ne_zero h)]
  · linarith [mul_pos hc (sq_pos_of_ne_zero h)]

/-- Every nonzero scalar-plus-vector combination has strictly positive determinant. -/
public theorem spdCrossProduct_det_pos (α β γ r x y z : ℝ)
    (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (hne : r ≠ 0 ∨ x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    0 < (spdCrossProductCombination α β γ r x y z).det := by
  rw [spdCrossProduct_det]
  apply mul_pos
  · simpa using weighted_norm_pos 1 1 1 r x y z (by norm_num)
      (by norm_num) (by norm_num) hne
  · exact weighted_norm_pos _ _ _ r x y z
      (mul_pos hβ hγ) (mul_pos hα hγ) (mul_pos hα hβ) hne

/-- Division for all positive diagonal parameters, stated directly on the slices. -/
public theorem spdCrossProduct_isDivision (α β γ : ℝ)
    (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (t : Fin 4 → ℝ) (ht : t ≠ 0) :
    (∑ k, t k • spdCrossProductTensor α β γ k).det ≠ 0 := by
  rw [spdCrossProduct_linear_combination]
  apply ne_of_gt
  apply spdCrossProduct_det_pos α β γ _ _ _ _ hα hβ hγ
  by_contra! h
  apply ht
  ext i
  fin_cases i <;> simp_all

public theorem spdCrossProduct_quaternion :
    spdCrossProductTensor 1 1 1 = fun k => qL (e k) := by
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [spdCrossProductTensor, spdCrossProductN, qL, quatLeft, e,
      Matrix.one_apply]

public theorem spdCrossProduct_quaternion_hasRankLe_eight :
    HasRankLe (spdCrossProductTensor 1 1 1) 8 := by
  rw [spdCrossProduct_quaternion]
  exact hamilton_quaternions_hasRankLe_eight

/-- Generic perturbed symmetrizer `diag((1+ε)L, αL)`. -/
def spdGenericOmega (α ε : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 1+ε, 0, 0; 1+ε, 0, 0, 0; 0, 0, 0, α; 0, 0, α, 0]

/-- Reciprocal perturbed symmetrizer `diag((1+ε)K,-K)`. -/
def spdReciprocalOmega (ε : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  diagonal ![1+ε, -(1+ε), -1, 1]

public theorem spdGenericOmega_symmetrizes (α β γ ε : ℝ) :
    spdGenericOmega α ε * spdCrossProductN α β γ 1 0 0 =
      (spdCrossProductN α β γ 1 0 0)ᵀ * spdGenericOmega α ε := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spdGenericOmega, spdCrossProductN, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Equation (8), before any root selection. -/
public theorem spdGeneric_pfaffian (α β γ ε t : ℝ) :
    Div443.pfaffian (Div443.skewForm (spdGenericOmega α ε)
      (spdCrossProductN α β γ 0 1 t)) =
      α*ε*(α*γ-1-ε) - α*(2+ε)*(1+ε+α*β)*t^2 := by
  simp [Div443.pfaffian, Div443.skewForm, spdGenericOmega, spdCrossProductN,
    Matrix.mul_apply, Fin.sum_univ_four]
  ring

/-- Equation (7): the unperturbed root is double. -/
public theorem spdGeneric_pfaffian_unperturbed (α β γ t : ℝ) :
    Div443.pfaffian (Div443.skewForm (spdGenericOmega α 0)
      (spdCrossProductN α β γ 0 1 t)) = -2*α*(1+α*β)*t^2 := by
  rw [spdGeneric_pfaffian]
  ring

public theorem spdReciprocalOmega_symmetrizes (q ε : ℝ) :
    spdReciprocalOmega ε * spdCrossProductN (1/q) q q 1 0 0 =
      (spdCrossProductN (1/q) q q 1 0 0)ᵀ * spdReciprocalOmega ε := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spdReciprocalOmega, spdCrossProductN, Matrix.mul_apply,
      Matrix.diagonal_apply]

/-- Equation (11). -/
public theorem spdReciprocal_pfaffian (q ε t : ℝ) (hq : q ≠ 0) :
    Div443.pfaffian (Div443.skewForm (spdReciprocalOmega ε)
      (spdCrossProductN (1/q) q q 0 1 t)) =
      (ε*(q^2-1-ε) - (2+ε)*(q^2+1+ε)*t^2)/q := by
  simp [Div443.pfaffian, Div443.skewForm, spdReciprocalOmega, spdCrossProductN,
    Matrix.mul_apply, Matrix.diagonal_apply]
  field_simp
  ring

/-- A positive constant and a negative quadratic coefficient give two simple roots. -/
private theorem quadratic_split (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    ∃ s : ℝ, 0 < s ∧ a-b*s^2 = 0 ∧ a-b*(-s)^2 = 0 ∧
      -2*b*s ≠ 0 ∧ -2*b*(-s) ≠ 0 := by
  let s := Real.sqrt (a/b)
  have hs : 0 < s := Real.sqrt_pos.mpr (div_pos ha hb)
  have hs2 : s^2 = a/b := Real.sq_sqrt (div_pos ha hb).le
  have he : a-b*s^2 = 0 := by rw [hs2]; field_simp; ring
  refine ⟨s, hs, he, ?_, ?_, ?_⟩
  · nlinarith [he]
  · exact mul_ne_zero (mul_ne_zero (by norm_num) hb.ne') hs.ne'
  · exact mul_ne_zero (mul_ne_zero (by norm_num) hb.ne') (neg_ne_zero.mpr hs.ne')

/-- Perturbations of either sign can be chosen arbitrarily small. -/
private theorem small_signed_perturbation (d δ : ℝ) (hd : d ≠ 0) (hδ : 0 < δ) :
    ∃ ε : ℝ, |ε| < δ ∧ 0 < ε*(d-ε) ∧ 0 < 1+ε := by
  have hm : 0 < min |d| (min 1 δ) :=
    lt_min (abs_pos.mpr hd) (lt_min (by norm_num) hδ)
  obtain ⟨e, he, hem⟩ := exists_between hm
  have hed : e < |d| := lt_of_lt_of_le hem (min_le_left _ _)
  have he1 : e < 1 := lt_of_lt_of_le hem
    (le_trans (min_le_right _ _) (min_le_left _ _))
  have heδ : e < δ := lt_of_lt_of_le hem
    (le_trans (min_le_right _ _) (min_le_right _ _))
  rcases lt_or_gt_of_ne hd with hn | hp
  · rw [abs_of_neg hn] at hed
    refine ⟨-e, ?_, mul_pos_of_neg_of_neg (by linarith) (by linarith), by linarith⟩
    simpa [abs_of_pos he] using heδ
  · rw [abs_of_pos hp] at hed
    exact ⟨e, by simpa [abs_of_pos he] using heδ, mul_pos he (by linarith),
      by linarith⟩

/-- Equation (8) has two nonzero simple real roots for arbitrarily small
symmetrizer perturbations. The last two inequalities are its derivatives. -/
public theorem spdGeneric_pfaffian_splits (α β γ δ : ℝ)
    (hα : 0 < α) (hβ : 0 < β) (hδ : 0 < δ) (hαγ : α*γ ≠ 1) :
    ∃ ε s : ℝ, |ε| < δ ∧ 0 < 1+ε ∧ 0 < s ∧
      Div443.pfaffian (Div443.skewForm (spdGenericOmega α ε)
        (spdCrossProductN α β γ 0 1 s)) = 0 ∧
      Div443.pfaffian (Div443.skewForm (spdGenericOmega α ε)
        (spdCrossProductN α β γ 0 1 (-s))) = 0 ∧
      -2*(α*(2+ε)*(1+ε+α*β))*s ≠ 0 ∧
      -2*(α*(2+ε)*(1+ε+α*β))*(-s) ≠ 0 := by
  obtain ⟨ε, heδ, he, he1⟩ := small_signed_perturbation (α*γ-1) δ
    (sub_ne_zero.mpr hαγ) hδ
  have ha : 0 < α*ε*(α*γ-1-ε) := by
    simpa only [mul_assoc] using mul_pos hα he
  have hb : 0 < α*(2+ε)*(1+ε+α*β) :=
    mul_pos (mul_pos hα (by linarith)) (by linarith [mul_pos hα hβ])
  obtain ⟨s, hs, hp, hn, hsp, hsn⟩ := quadratic_split _ _ ha hb
  exact ⟨ε, s, heδ, he1, hs, by rwa [spdGeneric_pfaffian],
    by rwa [spdGeneric_pfaffian], hsp, hsn⟩

/-- The reciprocal pencil (11) also has two simple real roots after arbitrarily
small perturbations. This is a Pfaffian certificate, not feedback data. -/
public theorem spdReciprocal_pfaffian_splits (q δ : ℝ)
    (hq : 0 < q) (hq1 : q ≠ 1) (hδ : 0 < δ) :
    ∃ ε s : ℝ, |ε| < δ ∧ 0 < 1+ε ∧ 0 < s ∧
      Div443.pfaffian (Div443.skewForm (spdReciprocalOmega ε)
        (spdCrossProductN (1/q) q q 0 1 s)) = 0 ∧
      Div443.pfaffian (Div443.skewForm (spdReciprocalOmega ε)
        (spdCrossProductN (1/q) q q 0 1 (-s))) = 0 ∧
      -2*((2+ε)*(q^2+1+ε)/q)*s ≠ 0 ∧
      -2*((2+ε)*(q^2+1+ε)/q)*(-s) ≠ 0 := by
  have hd : q^2-1 ≠ 0 := by
    intro h
    have hh : q = 1 := by nlinarith
    exact hq1 hh
  obtain ⟨ε, heδ, he, he1⟩ := small_signed_perturbation (q^2-1) δ hd hδ
  have ha : 0 < ε*(q^2-1-ε)/q := div_pos he hq
  have hb : 0 < (2+ε)*(q^2+1+ε)/q :=
    div_pos (mul_pos (by linarith) (by nlinarith [sq_nonneg q])) hq
  obtain ⟨s, hs, hp, hn, hsp, hsn⟩ := quadratic_split _ _ ha hb
  refine ⟨ε, s, heδ, he1, hs, ?_, ?_, hsp, hsn⟩
  · rw [spdReciprocal_pfaffian q ε s hq.ne']
    convert hp using 1; ring
  · rw [spdReciprocal_pfaffian q ε (-s) hq.ne']
    convert hn using 1; ring

/-- The generic witness has both null moments, with the normalization of (6). -/
public theorem spdGeneric_null_moments (r u v : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) :
    let α := r^2/(u*v)
    let w : Fin 4 → ℝ := ![r, -r, u, v]
    w ⬝ᵥ (spdGenericOmega α 0 *ᵥ w) = 0 ∧
      w ⬝ᵥ (spdGenericOmega α 0 *ᵥ
        (spdCrossProductN α (u^2) (v^2) 1 0 0 *ᵥ w)) = 0 := by
  dsimp
  constructor <;>
    simp [spdGenericOmega, spdCrossProductN, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four] <;> field_simp <;> ring

/-- At the reciprocal witness the second even moment is also zero.
This is the degeneracy requiring the additional curve perturbation in Audit #20. -/
public theorem spdReciprocal_even_moments (q ε a : ℝ) :
    let w : Fin 4 → ℝ := ![a, a, 1, 1]
    let M := spdCrossProductN (1/q) q q 1 0 0
    w ⬝ᵥ (spdReciprocalOmega ε *ᵥ w) = 0 ∧
      w ⬝ᵥ (spdReciprocalOmega ε *ᵥ ((M^2) *ᵥ w)) = 0 := by
  dsimp
  constructor <;>
    simp [spdReciprocalOmega, spdCrossProductN, Matrix.mulVec,
      Matrix.mul_apply, pow_two, dotProduct, Fin.sum_univ_four,
      Matrix.diagonal_apply] <;> ring

/-- The reciprocal witness is on the perturbed null curve when its scale
satisfies `(1+ε)a²=q`. This includes the square-root scale in (11). -/
public theorem spdReciprocal_odd_moment (q ε a : ℝ)
    (ha : (1+ε)*a^2 = q) :
    let w : Fin 4 → ℝ := ![a, a, 1, 1]
    w ⬝ᵥ (spdReciprocalOmega ε *ᵥ
      (spdCrossProductN (1/q) q q 1 0 0 *ᵥ w)) = 0 := by
  dsimp
  simp [spdReciprocalOmega, spdCrossProductN, Matrix.mulVec,
    dotProduct, Fin.sum_univ_four, Matrix.diagonal_apply]
  nlinarith [ha]

/-- The exact three-edge exhaustion used to select the generic or reciprocal chart.
The three alternatives in the middle are the possible degree-two vertices. -/
public theorem spdCrossProduct_parameter_coverage (α β γ : ℝ)
    (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ) :
    (α = 1 ∧ β = 1 ∧ γ = 1) ∨
    ((α*β ≠ 1 ∧ α*γ ≠ 1) ∨ (α*β ≠ 1 ∧ β*γ ≠ 1) ∨
      (α*γ ≠ 1 ∧ β*γ ≠ 1)) ∨
    (∃ q : ℝ, 0 < q ∧ q ≠ 1 ∧
      ((α = 1/q ∧ β = q ∧ γ = q) ∨
       (β = 1/q ∧ α = q ∧ γ = q) ∨
       (γ = 1/q ∧ α = q ∧ β = q))) := by
  have cancel (a b c : ℝ) (ha : 0 < a) (hab : a*b = 1) (hac : a*c = 1) :
      b = c := mul_left_cancel₀ ha.ne' (hab.trans hac.symm)
  by_cases hab : α*β = 1
  · by_cases hac : α*γ = 1
    · have hbc : β = γ := cancel α β γ hα hab hac
      by_cases h : β = 1
      · left
        subst β
        simp_all
      · right; right
        refine ⟨β, hβ, h, Or.inl ⟨?_, rfl, hbc.symm⟩⟩
        apply (eq_div_iff hβ.ne').mpr
        simpa using hab
    · by_cases hbc : β*γ = 1
      · have h : α = γ := cancel β α γ hβ (by nlinarith [hab]) hbc
        by_cases h1 : α = 1
        · subst α
          simp_all
        · right; right
          refine ⟨α, hα, h1, Or.inr (Or.inl ⟨?_, rfl, h.symm⟩)⟩
          apply (eq_div_iff hα.ne').mpr
          nlinarith [hab]
      · exact Or.inr (Or.inl (Or.inr (Or.inr ⟨hac, hbc⟩)))
  · by_cases hac : α*γ = 1
    · by_cases hbc : β*γ = 1
      · have h : α = β := cancel γ α β hγ (by nlinarith [hac])
          (by nlinarith [hbc])
        have h1 : α ≠ 1 := by intro he; subst α; simp_all
        right; right
        refine ⟨α, hα, h1, Or.inr (Or.inr ⟨?_, rfl, h.symm⟩)⟩
        apply (eq_div_iff hα.ne').mpr
        nlinarith [hac]
      · exact Or.inr (Or.inl (Or.inr (Or.inl ⟨hab, hbc⟩)))
    · exact Or.inr (Or.inl (Or.inl ⟨hab, hac⟩))

/-- Exact cyclicity determinant at the generic null witness. It vanishes at
`uv=1`, so cancellation at that parameter cannot justify using the chart. -/
public theorem spdGeneric_krylov_det (r u v : ℝ) :
    (Div443.realKrylov (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      ![r, -r, u, v]).det =
        4*r^2*u^2*v^2*(u*v-1)^2*(u*v+1)^2 := by
  norm_num [Div443.realKrylov, spdCrossProductN, pow_succ,
    Matrix.mulVec, Matrix.mul_apply, dotProduct, Fin.sum_univ_four,
    Matrix.one_apply, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- Exact cyclicity determinant in the reciprocal chart, before choosing `a=√q`. -/
public theorem spdReciprocal_krylov_det (q a : ℝ) :
    (Div443.realKrylov (spdCrossProductN (1/q) q q 1 0 0)
      ![a, a, 1, 1]).det = 4*a^2*q*(q-1)^2*(q+1)^2 := by
  norm_num [Div443.realKrylov, spdCrossProductN, pow_succ,
    Matrix.mulVec, Matrix.mul_apply, dotProduct, Fin.sum_univ_four,
    Matrix.one_apply, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]
  ring





end Maxrank444.Real
