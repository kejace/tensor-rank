module

public import Maxrank444.Real.S3SplitCoreRank8
import Mathlib.LinearAlgebra.Eigenspace.Charpoly

/-!
# Semisimple spectral completion for S3 pencils

The repeated-root criterion below allows a two-dimensional zero eigenspace.
The existence of diagonal completions for arbitrary independent borders is
not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
set_option maxRecDepth 4096

/-- An eigenbasis, including repeated eigenvalues, supplies four rank-one terms. -/
public theorem s3_pencil_rank_le_four_of_eigenbasis
    (G M : Matrix (Fin 4) (Fin 4) ℝ) (hg : G.det ≠ 0)
    (d : Fin 4 → ℝ) (v : Fin 4 → Fin 4 → ℝ)
    (hv : LinearIndependent ℝ v)
    (he : ∀ j, (G⁻¹ * M).mulVec (v j) = d j • v j) :
    HasRankLe (![G, M] : Tensor3 ℝ 4 4 2) 4 := by
  classical
  have hu : IsUnit G.det := isUnit_iff_ne_zero.mpr hg
  let β := basisOfPiSpaceOfLinearIndependent hv
  let β₀ := Pi.basisFun ℝ (Fin 4)
  let P := β₀.toMatrix β
  let V := β.toMatrix β₀
  have hPV : P * V = 1 := β₀.toMatrix_mul_toMatrix_flip β
  have hMP : (G⁻¹ * M) * P = P * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hP (i j : Fin 4) : P i j = v j i := by
      simp [P, β, β₀, Module.Basis.toMatrix_apply]
    simp only [Matrix.mul_apply, hP]
    have hij := congrFun (he j) i
    change (∑ k, (G⁻¹ * M) i k * v j k) = v j i * d j
    change (∑ k, (G⁻¹ * M) i k * v j k) = d j * v j i at hij
    simpa only [mul_comm] using hij
  have hG : G = (G * P) * diagonal (fun _ ↦ 1) * V := by
    simp [Matrix.diagonal_one, Matrix.mul_assoc, hPV]
  have hM : M = (G * P) * diagonal d * V := by
    rw [Matrix.mul_assoc G P, ← hMP]
    simp [Matrix.mul_assoc, hPV, Matrix.mul_nonsing_inv_cancel_left G M hu]
  have h := hasRankLe_mul_right V (hasRankLe_mul_left (G * P)
    (hasRankLe_of_diag (![fun _ ↦ 1, d] : Fin 2 → Fin 4 → ℝ)))
  convert h using 1
  funext k
  fin_cases k
  · exact hG
  · exact hM

private theorem semisimple_eigenvectors_independent
    (f : Module.End ℝ (Fin 4 → ℝ)) (k w : Fin 2 → Fin 4 → ℝ)
    (hk : LinearIndependent ℝ k) (hw : LinearIndependent ℝ w)
    (d : Fin 2 → ℝ) (hd : ∀ i, d i ≠ 0)
    (hkf : ∀ i, f (k i) = 0) (hwf : ∀ i, f (w i) = d i • w i) :
    LinearIndependent ℝ (![k 0, k 1, w 0, w 1] : Fin 4 → Fin 4 → ℝ) := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc
  have hf := congrArg f hc
  simp only [Fin.sum_univ_four, Fin.isValue, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val, map_add, map_smul,
    hkf, hwf, smul_zero, zero_add, map_zero, smul_smul] at hf
  have hwc : ∀ i, (![c 2 * d 0, c 3 * d 1] : Fin 2 → ℝ) i = 0 :=
    Fintype.linearIndependent_iff.mp hw _ (by simpa [Fin.sum_univ_two] using hf)
  have hc2 : c 2 = 0 := (mul_eq_zero.mp (hwc 0)).resolve_right (hd 0)
  have hc3 : c 3 = 0 := (mul_eq_zero.mp (hwc 1)).resolve_right (hd 1)
  have hkc : ∀ i, (![c 0, c 1] : Fin 2 → ℝ) i = 0 :=
    Fintype.linearIndependent_iff.mp hk _ (by
      simpa [Fin.sum_univ_four, Fin.sum_univ_two, hc2, hc3] using hc)
  intro i
  fin_cases i
  · exact hkc 0
  · exact hkc 1
  · exact hc2
  · exact hc3

/-- A two-dimensional kernel and two distinct nonzero real determinant roots
give a four-term decomposition. No assumption on algebraic multiplicity or on
diagonalizability is needed: both follow from the supplied kernel vectors. -/
public theorem s3_pencil_rank_le_four_of_semisimple_double_zero
    (X Y : Matrix (Fin 4) (Fin 4) ℝ) (hY : Y.det ≠ 0)
    (k : Fin 2 → Fin 4 → ℝ) (hk : LinearIndependent ℝ k)
    (hXk : ∀ i, X.mulVec (k i) = 0)
    (r : Fin 2 → ℝ) (hr : Function.Injective r) (hr0 : ∀ i, r i ≠ 0)
    (hz : ∀ i, (X + r i • Y).det = 0) :
    HasRankLe (![Y, X] : Tensor3 ℝ 4 4 2) 4 := by
  classical
  have hu : IsUnit Y.det := isUnit_iff_ne_zero.mpr hY
  let f : Module.End ℝ (Fin 4 → ℝ) := (Y⁻¹ * X).toLin'
  have he (i : Fin 2) : Module.End.HasEigenvalue f (-r i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    have hm : scalar (Fin 4) (-r i) - Y⁻¹ * X =
        -(Y⁻¹ * (X + r i • Y)) := by
      simp [Matrix.mul_add, Matrix.nonsing_inv_mul Y hu,
        Matrix.scalar, Matrix.smul_one_eq_diagonal, sub_eq_add_neg, add_comm]
    rw [hm, Matrix.det_neg, Matrix.det_mul, hz i, mul_zero, mul_zero]
  choose w hw using fun i ↦ (he i).exists_hasEigenvector
  have hneg : Function.Injective (fun i ↦ -r i) := fun i j hij ↦
    hr (neg_injective hij)
  have hwi := Module.End.eigenvectors_linearIndependent' f _ hneg w hw
  have hkf (i : Fin 2) : f (k i) = 0 := by
    change (Y⁻¹ * X).mulVec (k i) = 0
    rw [← Matrix.mulVec_mulVec, hXk i, Matrix.mulVec_zero]
  have hwf (i : Fin 2) : f (w i) = (-r i) • w i := (hw i).apply_eq_smul
  have hv := semisimple_eigenvectors_independent f k w hk hwi
    (fun i ↦ -r i) (fun i ↦ neg_ne_zero.mpr (hr0 i)) hkf hwf
  apply s3_pencil_rank_le_four_of_eigenbasis Y X hY
    ![0, 0, -r 0, -r 1] ![k 0, k 1, w 0, w 1] hv
  intro i
  fin_cases i
  · simpa [f] using hkf 0
  · simpa [f] using hkf 1
  · exact hwf 0
  · exact hwf 1

/-- The same criterion with an arbitrary invertible affine pencil member.
The conclusion uses the original two slices. -/
public theorem s3_pencil_rank_le_four_of_semisimple_double_zero_of_regular
    (X Y : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ)
    (hreg : (X + t • Y).det ≠ 0)
    (k : Fin 2 → Fin 4 → ℝ) (hk : LinearIndependent ℝ k)
    (hXk : ∀ i, X.mulVec (k i) = 0)
    (r : Fin 2 → ℝ) (hr : Function.Injective r) (hr0 : ∀ i, r i ≠ 0)
    (hz : ∀ i, (X + r i • Y).det = 0) :
    HasRankLe (![X, Y] : Tensor3 ℝ 4 4 2) 4 := by
  classical
  have ht : t ≠ 0 := by
    intro ht
    have hX : X.det ≠ 0 := by simpa [ht] using hreg
    have hinj := Matrix.mulVec_injective_iff_isUnit.mpr
      (X.isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr hX))
    exact hk.ne_zero 0 (hinj (by simpa using hXk 0))
  have htr (i : Fin 2) : t - r i ≠ 0 := by
    intro h
    have hrt : r i = t := (sub_eq_zero.mp h).symm
    exact hreg (hrt ▸ hz i)
  let q : Fin 2 → ℝ := fun i ↦ r i / (t - r i)
  have hq : Function.Injective q := by
    intro i j hij
    apply hr
    have h := (div_eq_div_iff (htr i) (htr j)).mp hij
    have hh : (r i - r j) * t = 0 := by nlinarith [h]
    exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right ht)
  have hq0 (i : Fin 2) : q i ≠ 0 := div_ne_zero (hr0 i) (htr i)
  have hqz (i : Fin 2) : (X + q i • (X + t • Y)).det = 0 := by
    have hm : X + q i • (X + t • Y) =
        (t / (t - r i)) • (X + r i • Y) := by
      ext a b
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, q]
      field_simp [htr i]
      ring
    rw [hm, Matrix.det_smul, hz i, mul_zero]
  have h := s3_pencil_rank_le_four_of_semisimple_double_zero X (X + t • Y)
    hreg k hk hXk q hq hq0 hqz
  have hmap := hasRankLe_slice_map (!![0, 1; t⁻¹, -t⁻¹]) h
  convert hmap using 1
  funext i
  fin_cases i
  · simp [Fin.sum_univ_two]
  · simp only [Fin.sum_univ_two]
    change Y = t⁻¹ • (X + t • Y) + (-t⁻¹) • X
    ext a b
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    field_simp [ht]
    ring

/-- Apply the repeated-root criterion to the explicit crossed-support boundary
kernel already certified in `S3SplitCoreRank8`. The two remaining real roots
and regular member are the only spectral hypotheses. -/
public theorem s3_crossed_original_pencil_rank_le_four_of_two_roots
    (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ) (M N l₁ l₂ : ℝ → ℝ)
    (α ρ : ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.det ≠ 0)
    (h00 : B 0 0 0 = 0) (h01 : B 0 0 1 = 0)
    (h20 : B 0 2 0 = 0) (h21 : B 0 2 1 = 0) (hm : M 0 ≠ 0)
    (r : Fin 2 → ℝ) (hr : Function.Injective r) (hr0 : ∀ i, r i ≠ 0)
    (hz : ∀ i, (s3CrossedOriginal B M N l₁ l₂ α 0 ρ + r i • G).det = 0) :
    HasRankLe (![G, s3CrossedOriginal B M N l₁ l₂ α 0 ρ] :
      Tensor3 ℝ 4 4 2) 4 := by
  let K := s3CrossedBoundaryKernel (B 0 1 0) (ρ⁻¹ * l₁ 0) (M 0)
  have hk : LinearIndependent ℝ K.col :=
    s3_crossed_boundary_kernel_independent _ _ _ hm
  have hprod := s3_crossed_original_kernel_at_zero B M N l₁ l₂ α ρ
    h00 h01 h20 h21
  have hker (j : Fin 2) :
      (s3CrossedOriginal B M N l₁ l₂ α 0 ρ).mulVec (K.col j) = 0 := by
    ext i
    have hij := congrFun (congrFun hprod i) j
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.col, K] using hij
  exact s3_pencil_rank_le_four_of_semisimple_double_zero _ G hG K.col hk hker
    r hr hr0 hz


end Maxrank444.Real
