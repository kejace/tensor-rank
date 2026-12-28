module

public import Maxrank444.Real.DoubleJordanTheoremTFinal
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

/-!
Large-parameter and normalization bridges for the double-Jordan residual.
The affine constant coefficient is essential: it controls normalization
even when the original cyclic vector is isotropic.
The coordinate transport and final rank assembly are not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter
open scoped Topology

/-- The discriminant after the substitution `s = 1/t` has a regular
limit at zero, despite the singular change of parameter. -/
public theorem discriminant_inverse_parameter
    (b₀ b₁ c₀ c₁ c₂ e₀ e₁ t : ℝ) (ht : t ≠ 0) :
    cubicDiscriminant (b₀ + t⁻¹ * b₁)
        (c₀ + t⁻¹ * c₁ + t⁻¹ ^ 2 * c₂) (e₀ + t⁻¹ * e₁) =
      t⁻¹ ^ 6 * cubicDiscriminant (b₁ + t * b₀)
        (c₂ + t * c₁ + t ^ 2 * c₀) (t ^ 2 * e₁ + t ^ 3 * e₀) := by
  unfold cubicDiscriminant
  field_simp
  ring

/-- Positive leading discriminant and a nonzero affine constant coefficient
give simultaneous good parameters arbitrarily far along the positive ray. -/
public theorem exists_good_s_of_affine_coefficients
    (b₀ b₁ c₀ c₁ c₂ e₀ e₁ : ℝ)
    (hc₂ : c₂ ≠ 0) (hgap : 0 < b₁ ^ 2 - 4 * c₂)
    (he : ∃ s : ℝ, e₀ + s * e₁ ≠ 0) (S : ℝ) :
    ∃ s : ℝ, S < s ∧
      0 < cubicDiscriminant (b₀ + s * b₁)
        (c₀ + s * c₁ + s ^ 2 * c₂) (e₀ + s * e₁) ∧
      e₀ + s * e₁ ≠ 0 := by
  let f : ℝ → ℝ := fun t => cubicDiscriminant (b₁ + t * b₀)
    (c₂ + t * c₁ + t ^ 2 * c₀) (t ^ 2 * e₁ + t ^ 3 * e₀)
  have hf : ContinuousAt f 0 := by
    unfold f cubicDiscriminant
    fun_prop
  have hf₀ : 0 < f 0 := by
    have hh := mul_pos (sq_pos_of_ne_zero hc₂) hgap
    simpa only [f, cubicDiscriminant, zero_mul, zero_add, zero_pow (by decide : 2 ≠ 0),
      zero_pow (by decide : 3 ≠ 0), add_zero, mul_zero, sub_zero] using
      (show 0 < b₁ ^ 2 * c₂ ^ 2 - 4 * c₂ ^ 3 by nlinarith [hh])
  have hfe : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < f t :=
    hf.eventually (isOpen_Ioi.mem_nhds hf₀)
  have hne : ∀ᶠ t in 𝓝[>] (0 : ℝ), e₀ + t⁻¹ * e₁ ≠ 0 := by
    by_cases h₁ : e₁ = 0
    · obtain ⟨s, hs⟩ := he
      have h₀ : e₀ ≠ 0 := by simpa [h₁] using hs
      exact Filter.Eventually.of_forall (by intro t; simpa [h₁] using h₀)
    · have hg : ContinuousAt (fun t : ℝ => e₁ + t * e₀) 0 := by fun_prop
      have hg₀ : e₁ + (0 : ℝ) * e₀ ≠ 0 := by simpa using h₁
      filter_upwards [(hg.eventually_ne hg₀).filter_mono nhdsWithin_le_nhds,
        self_mem_nhdsWithin] with t ht hpos
      intro hz
      apply ht
      have hh := congrArg (t * ·) hz
      rw [mul_add, ← mul_assoc, mul_inv_cancel₀ (ne_of_gt hpos), one_mul,
        mul_zero] at hh
      nlinarith
  have hsmall : ∀ᶠ t in 𝓝 (0 : ℝ), t < (max S 0 + 1)⁻¹ :=
    eventually_lt_nhds (show (0 : ℝ) < (max S 0 + 1)⁻¹ by positivity)
  obtain ⟨t, hf', he', ht', hpos⟩ :=
    ((hfe.filter_mono nhdsWithin_le_nhds).and
      (hne.and ((hsmall.filter_mono nhdsWithin_le_nhds).and
        self_mem_nhdsWithin))).exists
  have ht : 0 < t := hpos
  refine ⟨t⁻¹, ?_, ?_, he'⟩
  · have hbound : max S 0 + 1 < t⁻¹ :=
      (lt_inv_comm₀ (by positivity) ht).mpr ht'
    exact lt_of_le_of_lt (le_max_left S 0) (by linarith)
  · rw [discriminant_inverse_parameter _ _ _ _ _ _ _ _ ht.ne']
    exact mul_pos (pow_pos (inv_pos.mpr ht) 6) hf'

set_option backward.isDefEq.respectTransparency false in
/-- Both free coordinates of the kernel chart may be arbitrary. -/
public theorem kernelChart_frame_det_general (p q r s t x y u w : ℝ) :
    Matrix.det (![kernelChart p q r s t x y, kernelChart p q r s t u w,
      ![1,0,0,0], ![0,1,0,0]] : Matrix (Fin 4) (Fin 4) ℝ) = x*w-y*u := by
  rw [Matrix.det_succ_row_zero (n := 3)]
  simp [kernelChart, Matrix.det_fin_three, Matrix.submatrix_apply,
    Fin.sum_univ_succ, Fin.succAbove]
  ring

/-- Polarization scales by the determinant of the two kernel coordinates. -/
public theorem kernelChart_polarization_general
    (p q r s t z x y u w P Q R S T Z : ℝ)
    (hp : p ≠ 0) (hpf : p*z-q*t+r*s = 0) :
    kernelChart p q r s t u w ⬝ᵥ
        (skewCoordinates P Q R S T Z *ᵥ kernelChart p q r s t x y) =
      -(x*w-y*u) *
        (Div443.pfaffian (skewCoordinates p q r s t z+skewCoordinates P Q R S T Z) -
          Div443.pfaffian (skewCoordinates p q r s t z) -
          Div443.pfaffian (skewCoordinates P Q R S T Z))/p := by
  have hz : z = (q*t-r*s)/p := (eq_div_iff hp).mpr (by linarith)
  rw [hz]
  simp [kernelChart, skewCoordinates, Div443.pfaffian, Matrix.mulVec,
    dotProduct, Fin.sum_univ_four]
  field_simp
  ring

set_option backward.isDefEq.respectTransparency false in
/-- A transverse frame for every nonzero vector on the first-pivot chart.
No normalization of either free coordinate is required. -/
public theorem kernelChart_transverse_frame_general
    (p q r s t z x y P Q R S T Z : ℝ) (ell : Fin 4 → ℝ)
    (hp : p ≠ 0) (hpf : p*z-q*t+r*s = 0)
    (hs : ell ⬝ᵥ kernelChart p q r s t x y ≠ 0)
    (hpol : Div443.pfaffian (skewCoordinates p q r s t z + skewCoordinates P Q R S T Z) -
      Div443.pfaffian (skewCoordinates p q r s t z) -
      Div443.pfaffian (skewCoordinates P Q R S T Z) ≠ 0) :
    let K := skewCoordinates p q r s t z
    let L := skewCoordinates P Q R S T Z
    let v := kernelChart p q r s t x y
    ∃ k a b : Fin 4 → ℝ,
      K *ᵥ k = 0 ∧ ell ⬝ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
      a ⬝ᵥ (K *ᵥ b) ≠ 0 ∧ k ⬝ᵥ (L *ᵥ v) ≠ 0 := by
  obtain ⟨u, w, huw⟩ : ∃ u w : ℝ, x*w-y*u ≠ 0 := by
    by_cases hx : x = 0
    · have hy : y ≠ 0 := by
        intro hy
        apply hs
        simp [hx, hy, kernelChart]
      exact ⟨1, 0, by simpa [hx] using neg_ne_zero.mpr hy⟩
    · exact ⟨0, 1, by simpa using hx⟩
  let K := skewCoordinates p q r s t z
  let L := skewCoordinates P Q R S T Z
  let v := kernelChart p q r s t x y
  let k0 := kernelChart p q r s t u w
  let a0 : Fin 4 → ℝ := ![1,0,0,0]
  let b0 : Fin 4 → ℝ := ![0,1,0,0]
  have hv : K *ᵥ v = 0 := kernelChart_apply p q r s t z x y hp hpf
  have hk : K *ᵥ k0 = 0 := kernelChart_apply p q r s t z u w hp hpf
  have hK : K.transpose = -K := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [K, skewCoordinates]
  have hL : L.transpose = -L := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [L, skewCoordinates]
  refine ⟨projectToHyperplane ell v k0, projectToHyperplane ell v a0,
    projectToHyperplane ell v b0, projectToHyperplane_kernel K ell v k0 hv hk,
    projectToHyperplane_pairing ell v k0 hs, projectToHyperplane_pairing ell v a0 hs,
    projectToHyperplane_pairing ell v b0 hs, ?_, ?_, ?_⟩
  · rw [projected_frame_det, kernelChart_frame_det_general]
    exact huw
  · rw [projected_skew_pairing K ell v a0 b0 hK hv]
    simpa [a0, b0, K, skewCoordinates, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hp
  · have hz := skew_self_pairing_zero L hL v
    change projectToHyperplane ell v k0 ⬝ᵥ (L *ᵥ v) ≠ 0
    simp only [projectToHyperplane, sub_dotProduct, smul_dotProduct, hz,
      smul_zero, sub_zero]
    rw [show k0 ⬝ᵥ (L *ᵥ v) = _ from
      kernelChart_polarization_general p q r s t z x y u w P Q R S T Z hp hpf]
    exact div_ne_zero (mul_ne_zero (neg_ne_zero.mpr huw) hpol) hp

set_option backward.isDefEq.respectTransparency false in
/-- The cubic constant coefficient is minus the third elementary
symmetric function, expressed as the trace of the adjugate. -/
public theorem charpoly_coeff_one_eq_neg_trace_adjugate
    (B : Matrix (Fin 4) (Fin 4) ℝ) :
    B.charpoly.coeff 1 = -B.adjugate.trace := by
  have h (a b c d e f g h i j k l m n o p : ℝ) :
      (!![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] : Matrix (Fin 4) (Fin 4) ℝ).charpoly.coeff 1 =
      -(!![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] : Matrix (Fin 4) (Fin 4) ℝ).adjugate.trace := by
    simp [Matrix.charpoly, Matrix.det_succ_row_zero, Matrix.charmatrix_apply,
      Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.trace, Matrix.submatrix_apply,
      Fin.sum_univ_succ, Fin.succAbove, Polynomial.mul_coeff_one]
    norm_num [pow_succ, Polynomial.coeff_one]
    ring
  have hB : B = !![B 0 0,B 0 1,B 0 2,B 0 3; B 1 0,B 1 1,B 1 2,B 1 3;
      B 2 0,B 2 1,B 2 2,B 2 3; B 3 0,B 3 1,B 3 2,B 3 3] := by
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  rw [hB]
  exact h _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

/-- The inverse cyclic change is also its partner's adjugate. -/
public theorem adjugate_cyclicChange_neg
    (L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L*L = 0) (s : ℝ) :
    (cyclicChange L (-s)).adjugate = cyclicChange L s := by
  have hh := congrArg (cyclicChange L s * ·)
    (Matrix.mul_adjugate (cyclicChange L (-s)))
  rw [cyclicChange_det L hL, one_smul, ← Matrix.mul_assoc,
    cyclicChange_inverse L hL s, Matrix.one_mul, Matrix.mul_one] at hh
  exact hh

/-- The third elementary symmetric function is affine along the actual
square-zero residual, rather than merely polynomial of degree at most three. -/
public theorem trace_adjugate_residual_affine
    (B L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L*L = 0) (s : ℝ) :
    (B-s • (L*B)).adjugate.trace =
      B.adjugate.trace + s*(B.adjugate*L).trace := by
  rw [← cyclicChange_residual L B s, Matrix.adjugate_mul_distrib,
    adjugate_cyclicChange_neg L hL s, adjugate_trace_cyclicChange]

/-- The constant residual coefficient has exactly the affine form used
in the large-parameter argument. -/
public theorem residual_coeff_one_affine
    (B L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L*L = 0) (s : ℝ) :
    (B-s • (L*B)).charpoly.coeff 1 =
      -B.adjugate.trace + s * (-(B.adjugate*L).trace) := by
  rw [charpoly_coeff_one_eq_neg_trace_adjugate,
    trace_adjugate_residual_affine B L hL s]
  ring

/-- The trace hypothesis in the constant polynomial specialization implies
H6, including when the original cubic constant coefficient vanishes. -/
public theorem exists_residual_coeff_one_ne_zero_of_trace
    (B L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L*L = 0)
    (htrace : (B.adjugate*L).trace ≠ 0) :
    ∃ s : ℝ, (B-s • (L*B)).charpoly.coeff 1 ≠ 0 := by
  obtain ⟨s, hs⟩ := exists_adjugate_trace_cyclicChange_ne_zero B L htrace
  refine ⟨s, ?_⟩
  rw [charpoly_coeff_one_eq_neg_trace_adjugate,
    ← cyclicChange_residual L B s, Matrix.adjugate_mul_distrib,
    adjugate_cyclicChange_neg L hL s]
  exact neg_ne_zero.mpr hs

/-- A nonzero adjugate gives a nonzero three-by-three minor; hence every
kernel vector is proportional to any prescribed nonzero kernel vector. -/
public theorem kernel_span_of_adjugate_ne_zero
    (B : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (ha : B.adjugate ≠ 0) (hv : v ≠ 0) (hBv : B *ᵥ v = 0) :
    ∀ x, B *ᵥ x = 0 → ∃ a : ℝ, x = a • v := by
  classical
  obtain ⟨i, j, hij⟩ : ∃ i j, B.adjugate i j ≠ 0 := by
    by_contra hn
    push Not at hn
    exact ha (Matrix.ext hn)
  have hminor : (B.submatrix j.succAbove i.succAbove).det ≠ 0 := by
    rw [Matrix.adjugate_fin_succ_eq_det_submatrix] at hij
    exact (mul_ne_zero_iff.mp hij).2
  have hr : 3 ≤ B.rank := by
    have hh := Matrix.rank_submatrix_le B j.succAbove i.succAbove
    rw [Matrix.rank_of_det_ne_zero hminor] at hh
    exact hh
  have hd := B.mulVecLin.finrank_range_add_finrank_ker
  change B.rank + Module.finrank ℝ B.mulVecLin.ker =
    Module.finrank ℝ (Fin 4 → ℝ) at hd
  simp only [Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hd
  have hspan : Submodule.span ℝ {v} = B.mulVecLin.ker := by
    apply Submodule.eq_of_le_of_finrank_le
    · exact Submodule.span_le.mpr (by simpa using hBv)
    · rw [finrank_span_singleton hv]
      omega
  intro x hx
  have hx' : x ∈ Submodule.span ℝ {v} := hspan.symm ▸ hx
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hx'
  exact ⟨a, ha.symm⟩

/-- Step 5 of R55: both null lines determine the complete adjugate.
The argument does not require a nonzero quadratic pairing of `v` with itself. -/
public theorem adjugate_factorization_of_null_lines
    (B Om : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (ha : B.adjugate ≠ 0) (hOm : Om.det ≠ 0) (hv : v ≠ 0)
    (hright : B *ᵥ v = 0) (hleft : (Om *ᵥ v) ᵥ* B = 0) :
    ∃ κ : ℝ, κ ≠ 0 ∧ B.adjugate = κ • vecMulVec v (Om *ᵥ v) := by
  have hd : B.det = 0 := by
    by_contra hd
    exact hv (Matrix.eq_zero_of_mulVec_eq_zero hd hright)
  have hv' : Om *ᵥ v ≠ 0 := fun hz =>
    hv (Matrix.eq_zero_of_mulVec_eq_zero hOm hz)
  have ha' : B.transpose.adjugate ≠ 0 := by
    rw [← Matrix.adjugate_transpose]
    exact fun hz => ha (Matrix.transpose_injective (by simpa using hz))
  obtain ⟨κ, hκ⟩ := adjugate_eq_of_one_dimensional_kernels B Om v hv hd
    (kernel_span_of_adjugate_ne_zero B v ha hv hright)
    (by
      intro x hx
      exact kernel_span_of_adjugate_ne_zero B.transpose (Om *ᵥ v) ha' hv'
        (by simpa only [Matrix.mulVec_transpose] using hleft) x
        (by simpa only [Matrix.mulVec_transpose] using hx))
  exact ⟨κ, adjugate_scalar_ne_zero B Om v κ hκ ha, hκ⟩

/-- Homogeneity of every characteristic coefficient in dimension four. -/
public theorem charpoly_smul_coeff_ne_zero
    (B : Matrix (Fin 4) (Fin 4) ℝ) (a : ℝ) (ha : a ≠ 0)
    (k : ℕ) (hk : k ≤ 4) :
    (a • B).charpoly.coeff k = a ^ (4-k) * B.charpoly.coeff k := by
  have hp : (a • B).charpoly = C (a^4) * B.charpoly.comp (C a⁻¹ * X) := by
    apply Polynomial.funext
    intro x
    have hh := eval_charpoly_smul_four B a (x/a)
    rw [mul_div_cancel₀ x ha] at hh
    simp only [eval_mul, eval_C, eval_comp, eval_X]
    simpa only [div_eq_mul_inv, mul_comm] using hh
  rw [hp, coeff_C_mul, comp_C_mul_X_coeff]
  have hpow : a^4 * a⁻¹^k = a^(4-k) := by
    rw [inv_pow, ← div_eq_mul_inv, div_eq_iff (pow_ne_zero k ha),
      ← pow_add, Nat.sub_add_cancel hk]
  calc
    _ = (a^4*a⁻¹^k)*B.charpoly.coeff k := by ring
    _ = _ := by rw [hpow]

/-- Rank at most two kills the cubic minors of a four-by-four matrix. -/
public theorem adjugate_zero_of_rank_le_two_real
    (B : Matrix (Fin 4) (Fin 4) ℝ) (hr : B.rank ≤ 2) : B.adjugate = 0 := by
  ext i j
  have hm : (B.submatrix j.succAbove i.succAbove).det = 0 := by
    by_contra hn
    have hh := Matrix.rank_submatrix_le B j.succAbove i.succAbove
    rw [Matrix.rank_of_det_ne_zero hn] at hh
    norm_num at hh
    omega
  rw [Matrix.adjugate_fin_succ_eq_det_submatrix, hm, mul_zero]
  rfl

/-- The large-parameter choice for the actual square-zero matrix residual.
The third symmetric function is represented by the adjugate trace. -/
public theorem exists_good_s
    (B L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L*L = 0)
    (hc : (L*B).charpoly.coeff 2 ≠ 0)
    (hgap : 0 < (L*B).trace^2 - 4*(L*B).charpoly.coeff 2)
    (he : ∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0) (S : ℝ) :
    ∃ s : ℝ, S < s ∧
      0 < cubicDiscriminant ((B-s • (L*B)).charpoly.coeff 3)
        ((B-s • (L*B)).charpoly.coeff 2) ((B-s • (L*B)).charpoly.coeff 1) ∧
      (B-s • (L*B)).adjugate.trace ≠ 0 := by
  let W := L*B
  have hWr : W.rank ≤ 2 := by
    have hh := Matrix.rank_add_rank_le_card_of_mul_eq_zero hL
    have hm := Matrix.rank_mul_le_left L B
    change W.rank ≤ L.rank at hm
    norm_num at hh
    omega
  have heW : (-W).charpoly.coeff 1 = 0 := by
    rw [charpoly_coeff_one_eq_neg_trace_adjugate,
      adjugate_zero_of_rank_le_two_real (-W) (by
        rw [← neg_one_smul ℝ W, Matrix.rank_smul_of_mem_nonZeroDivisors W
          (mem_nonZeroDivisors_of_ne_zero (by norm_num : (-1 : ℝ) ≠ 0))]
        exact hWr)]
    simp
  have hcW : (-W).charpoly.coeff 2 = W.charpoly.coeff 2 := by
    simpa using charpoly_smul_coeff_ne_zero W (-1) (by norm_num) 2 (by omega)
  have hbW : (-W).charpoly.coeff 3 = W.trace := by
    have hh := Matrix.trace_eq_neg_charpoly_coeff (-W)
    simp only [Matrix.trace_neg, Fintype.card_fin] at hh
    linarith
  let f := fun C : Matrix (Fin 4) (Fin 4) ℝ =>
    cubicDiscriminant (C.charpoly.coeff 3) (C.charpoly.coeff 2) (C.charpoly.coeff 1)
  have hf : Continuous f := by
    have h₁ := continuous_charpoly_coeff_four 1 (by omega)
    have h₂ := continuous_charpoly_coeff_four 2 (by omega)
    have h₃ := continuous_charpoly_coeff_four 3 (by omega)
    unfold f cubicDiscriminant
    fun_prop
  have hfW : 0 < f (-W) := by
    dsimp [f]
    rw [heW, hcW, hbW]
    have hh := mul_pos (sq_pos_of_ne_zero hc) hgap
    simp only [cubicDiscriminant, mul_zero, zero_pow (by decide : 2 ≠ 0), sub_zero,
      add_zero]
    nlinarith [hh]
  have ht : Tendsto (fun s : ℝ => s⁻¹ • B-W) atTop (𝓝 (-W)) := by
    have hi : Tendsto (fun s : ℝ => s⁻¹) atTop (𝓝 (0 : ℝ)) := tendsto_inv_atTop_zero
    have hh := (hi.smul (tendsto_const_nhds (x := B))).sub (tendsto_const_nhds (x := W))
    simpa only [zero_smul, zero_sub] using hh
  have hpos : ∀ᶠ s : ℝ in atTop, 0 < f (s⁻¹ • B-W) :=
    (hf.continuousAt.tendsto.comp ht).eventually (isOpen_Ioi.mem_nhds hfW)
  let p : ℝ[X] := C B.adjugate.trace + X*C (B.adjugate*L).trace
  have hp : p ≠ 0 := by
    obtain ⟨s, hs⟩ := he
    intro hz
    have hh := congrArg (fun p : ℝ[X] => p.eval s) hz
    apply hs
    rw [trace_adjugate_residual_affine B L hL s]
    simp only [p, eval_add, eval_C, eval_mul, eval_X, eval_zero] at hh
    linarith
  have hne : ∀ᶠ s : ℝ in atTop, (B-s • W).adjugate.trace ≠ 0 := by
    have hh := (Polynomial.eventually_eval_ne_zero_cofinite hp).filter_mono atTop_le_cofinite
    filter_upwards [hh] with s hs
    simpa only [W, trace_adjugate_residual_affine B L hL, p, eval_add, eval_C,
      eval_mul, eval_X, mul_comm] using hs
  obtain ⟨s, hpos, hne, hs⟩ := (hpos.and (hne.and (eventually_gt_atTop (max S 0)))).exists
  have hs0 : 0 < s := lt_of_le_of_lt (le_max_right S 0) hs
  refine ⟨s, lt_of_le_of_lt (le_max_left S 0) hs, ?_, hne⟩
  have hm : s⁻¹ • B-W = s⁻¹ • (B-s • W) := by
    rw [smul_sub, smul_smul, inv_mul_cancel₀ hs0.ne', one_smul]
  rw [hm] at hpos
  dsimp [f] at hpos
  rw [charpoly_smul_coeff_ne_zero _ _ (inv_ne_zero hs0.ne') 3 (by omega),
    charpoly_smul_coeff_ne_zero _ _ (inv_ne_zero hs0.ne') 2 (by omega),
    charpoly_smul_coeff_ne_zero _ _ (inv_ne_zero hs0.ne') 1 (by omega)] at hpos
  have hid (a b c e : ℝ) : cubicDiscriminant (a*b) (a^2*c) (a^3*e) =
      a^6*cubicDiscriminant b c e := by unfold cubicDiscriminant; ring
  norm_num only [show 4-3=1 from rfl, show 4-2=2 from rfl, show 4-1=3 from rfl,
    pow_one] at hpos
  rw [hid] at hpos
  exact (mul_pos_iff.mp hpos).resolve_right (by
    intro hh
    have hn : 0 ≤ s⁻¹ ^ 6 := by positivity
    linarith) |>.2

/-- The same large parameter makes the normalization nonzero, by R55
Step 5, including when `v` is isotropic for the symmetrizer. -/
public theorem exists_good_s_with_sigma
    (B L Om : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (hL : L*L = 0) (hOm : Om.det ≠ 0) (hv : v ≠ 0)
    (hright : B *ᵥ v = 0) (hleft : (Om *ᵥ v) ᵥ* B = 0)
    (hc : (L*B).charpoly.coeff 2 ≠ 0)
    (hgap : 0 < (L*B).trace^2 - 4*(L*B).charpoly.coeff 2)
    (he : ∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0) (S : ℝ) :
    ∃ s : ℝ, S < s ∧
      0 < cubicDiscriminant ((B-s • (L*B)).charpoly.coeff 3)
        ((B-s • (L*B)).charpoly.coeff 2) ((B-s • (L*B)).charpoly.coeff 1) ∧
      (B-s • (L*B)).adjugate.trace ≠ 0 ∧
      (Om *ᵥ v) ⬝ᵥ (cyclicChange L s *ᵥ v) ≠ 0 := by
  have ha : B.adjugate ≠ 0 := by
    obtain ⟨s, hs⟩ := he
    intro hz
    apply hs
    simp [trace_adjugate_residual_affine B L hL, hz]
  obtain ⟨κ, _, hκ⟩ := adjugate_factorization_of_null_lines B Om v ha hOm hv hright hleft
  obtain ⟨s, hs, hd, he⟩ := exists_good_s B L hL hc hgap he S
  refine ⟨s, hs, hd, he, ?_⟩
  apply sigma_ne_zero_of_adjugate_trace B (cyclicChange L s) Om v κ hκ
  rwa [← cyclicChange_residual L B s, Matrix.adjugate_mul_distrib,
    adjugate_cyclicChange_neg L hL s] at he

/-- H6 for the constant polynomial direction follows from the advertised
adjugate-trace slope hypothesis. -/
public theorem exists_e3_ne_zero_q1
    (M B : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ)
    (hchi : M.charpoly = (X^2-C d)^2)
    (hslope : (B.adjugate * nilpotentPart M d).trace ≠ 0) :
    ∃ s : ℝ, (B-s • (nilpotentPart M d*B)).adjugate.trace ≠ 0 := by
  obtain ⟨s, hs⟩ := exists_residual_coeff_one_ne_zero_of_trace B (nilpotentPart M d)
    (nilpotentPart_sq_zero M d hchi) hslope
  refine ⟨s, ?_⟩
  rw [charpoly_coeff_one_eq_neg_trace_adjugate] at hs
  exact neg_ne_zero.mp hs

end Maxrank444.Real.DoubleJordan
