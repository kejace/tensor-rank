module

public import Maxrank444.Real.BranchIVAndTriangularAbsorptionRank8
import Mathlib.Tactic

/-!
Universal triangular absorption and beta closure.
The beta proof uses three rational charts: the original angular normal form
and the two opposite Lorentz boosts. One chart has both couplings nonzero.
Thus the triangular theorem also covers the positive-discriminant region directly.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial
set_option maxRecDepth 4000
set_option maxHeartbeats 800000

private theorem monic_cubic_eq_prod_of_three_roots (q : Polynomial ℝ)
    (hmon : q.Monic) (hdeg : q.natDegree = 3)
    (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hr₀ : q.eval r₀ = 0) (hr₁ : q.eval r₁ = 0) (hr₂ : q.eval r₂ = 0) :
    q = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  have hdvd₀ : X - C r₀ ∣ q := Polynomial.dvd_iff_isRoot.mpr hr₀
  obtain ⟨q₁, hq₁⟩ := hdvd₀
  have hq₁_ne : q₁ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₁; exact hmon.ne_zero hq₁
  have hq₁_mon : q₁.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₁
    rw [hmon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₀).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁
    rw [hdeg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₀).ne_zero hq₁_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₁' : q₁.eval r₁ = 0 := by
    have := congrArg (fun p => p.eval r₁) hq₁
    simp only [hr₁, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h01.ne')
  have hr₂' : q₁.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₁
    simp only [hr₂, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr (lt_trans h01 h12).ne')
  obtain ⟨q₂, hq₂⟩ := Polynomial.dvd_iff_isRoot.mpr hr₁'
  have hq₂_ne : q₂ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₂; exact hq₁_mon.ne_zero hq₂
  have hq₂_mon : q₂.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₂
    rw [hq₁_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₁).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₂_deg : q₂.natDegree = 1 := by
    have := congrArg Polynomial.natDegree hq₂
    rw [hq₁_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₁).ne_zero hq₂_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₂'' : q₂.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₂
    simp only [hr₂', Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h12.ne')
  obtain ⟨q₃, hq₃⟩ := Polynomial.dvd_iff_isRoot.mpr hr₂''
  have hq₃_ne : q₃ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₃; exact hq₂_mon.ne_zero hq₃
  have hq₃_mon : q₃.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₃
    rw [hq₂_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₂).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₃_deg : q₃.natDegree = 0 := by
    have := congrArg Polynomial.natDegree hq₃
    rw [hq₂_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₂).ne_zero hq₃_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hq₃_one : q₃ = 1 := Polynomial.eq_one_of_monic_natDegree_zero hq₃_mon hq₃_deg
  rw [hq₁, hq₂, hq₃, hq₃_one, mul_one, mul_assoc]


private theorem krylov_scale (F : Matrix (Fin 4) (Fin 4) ℝ)
    (s : ℝ) (u : Fin 4 → ℝ) :
    Div443.realKrylov F (s • u) = s • Div443.realKrylov F u := by
  ext i j
  simp [Div443.realKrylov, Matrix.mulVec_smul]

private theorem operator_scale (F : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (s t : ℝ) (hs : s ≠ 0)
    (hu : (Div443.realKrylov F u).det ≠ 0) :
    Div443.krylovOperator F (s • u) (t • y) =
      (s⁻¹*t) • Div443.krylovOperator F u y := by
  have hsu : (Div443.realKrylov F (s • u)).det ≠ 0 := by
    rw [krylov_scale, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ hs) hu
  symm
  apply Div443.krylovOperator_unique F _ (s • u) (t • y) hsu
  · simp only [Matrix.smul_mul, Matrix.mul_smul]
    rw [Div443.krylovOperator_commutes F F u y rfl]
  · simp [Matrix.smul_mulVec, Matrix.mulVec_smul,
      Div443.krylovOperator_apply F u y hu, smul_smul, hs]

/-- Universal absorption for the positive triangular chart, with arbitrary transverse fourth slice. -/
public theorem universal_triangular_absorption_hasRankLe_eight
    (a b c d e : ℝ) (ha : 0 < a) (hb : 0 < b) (D : Matrix (Fin 4) (Fin 4) ℝ)
    (hD : D 2 0 - D 3 1 ≠ 0) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ),
      triangularM a b, triangularA c d e, D] i) 8 := by
  let U := (a-b)^2-2*a*e+2*a-4*b*c+2*b*d-2*b
  let V := 2*a+2*b-4*d
  let W := -2*a*b+a*(2*c+d+e)+b*(-2*c+d+e-2)+2*c^2+2*c-2*d*e+2*d
  let z := feedbackCubicZ b (d/a) (U/(4*a*b)) (V/(4*a*b)) (W/(4*a*b))
  let ε := 1/rationalScaleDenom (a+b+1) (z 0) (z 1) (z 2)
  let h := ε^2
  obtain ⟨hε, hh, _, hsmall, _⟩ := rational_absorption_scale_bounds (a+b+1) (z 0) (z 1) (z 2)
  have hε0 : ε ≠ 0 := ne_of_gt hε
  have hh0 : h ≠ 0 := ne_of_gt hh
  have hu : (Div443.realKrylov (triangularFeedback a b h) triangularU).det ≠ 0 := by
    rw [(triangular_krylov_determinants a b h).1]
    positivity
  have hw : (Div443.realKrylov (triangularFeedback a b h) triangularV).det ≠ 0 := by
    rw [(triangular_krylov_determinants a b h).2]
    exact mul_ne_zero (mul_ne_zero (by norm_num) hb.ne') (pow_ne_zero _ hh0)
  have hF : triangularM a b - vecMulVec (ε • triangularU)
      (triangularOmega *ᵥ (ε • triangularU)) = triangularFeedback a b h := by
    ext i j
    simp [triangularFeedback, Matrix.mulVec_smul, vecMulVec, h, pow_two]
    ring
  obtain ⟨μ, hμ, hr⟩ := triangular_feedback_four_roots a b h ha hb hh hsmall
  have he (i : Fin 4) : ∃ v : Fin 4 → ℝ, v ≠ 0 ∧
      triangularFeedback a b h *ᵥ v = μ i • v := by
    have hd : ((diagonal (fun _ : Fin 4 => μ i) : Matrix (Fin 4) (Fin 4) ℝ) -
        triangularFeedback a b h).det = 0 := by
      simpa only [Matrix.eval_charpoly, Matrix.scalar_apply] using hr i
    obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
    exact ⟨v, hv0, (sub_eq_zero.mp (by
      simpa [Matrix.sub_mulVec, Matrix.mulVec_diagonal] using hv)).symm⟩
  choose v hv0 hv using he
  apply FourSlice.fourSlice_real_absorption_hasRankLe_eight
    triangularOmega (triangularM a b) (triangularA c d e) D
    (ε • triangularU) (ε⁻¹ • triangularV) triangularK μ v
  · ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · norm_num [triangularOmega, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [triangularM, triangularOmega, Matrix.mul_apply, Fin.sum_univ_four]
  · exact hμ
  · simpa only [hF] using hv
  · exact hv0
  · rw [hF, krylov_scale, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ hε0) hu
  · rw [hF, krylov_scale, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero hε0)) hw
  · simp [hε0,
      triangularOmega, triangularU, triangularV, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four]
  · ext i
    fin_cases i <;> simp [triangularOmega, triangularA, triangularV,
      Matrix.mulVec, Matrix.mul_apply, dotProduct, Fin.sum_univ_four]
  · ext i
    fin_cases i <;> simp [triangularOmega, triangularA, triangularK,
      Matrix.mulVec, Matrix.mul_apply, dotProduct, Fin.sum_univ_four]
  · have ht : triangularK ⬝ᵥ ((triangularOmega * D - D.transpose * triangularOmega) *ᵥ
        (ε⁻¹ • triangularV)) = ε⁻¹ * (D 2 0 - D 3 1) := by
      simp [triangularK, triangularV, triangularOmega, Matrix.mulVec,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
      ring
    rw [ht]
    exact mul_ne_zero (inv_ne_zero hε0) hD
  · refine ⟨![0,0,1,0], ![1,0,0,1], ?_, ?_, ?_, ?_⟩
    · simp [triangularOmega, triangularU, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · simp [triangularOmega, triangularU, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · have he : (ε⁻¹ • triangularV : Fin 4 → ℝ) = ![-ε⁻¹,0,0,0] := by
        ext i
        fin_cases i <;> simp [triangularV]
      rw [he]
      change (Matrix.of ![![-ε⁻¹,0,0,0], ![0,1,0,0], ![0,0,1,0], ![1,0,0,1]]).det ≠ 0
      rw [Matrix.det_succ_row_zero]
      simpa [Matrix.det_succ_row_zero, Fin.sum_univ_succ,
        Matrix.submatrix, Fin.succAbove] using inv_ne_zero hε0
    · norm_num [triangularOmega, triangularA, Matrix.mulVec, Matrix.mul_apply,
        dotProduct, Fin.sum_univ_four]
  · rw [hF]
    have hop : Div443.krylovOperator (triangularFeedback a b h) (ε • triangularU)
          (ε⁻¹ • triangularV) * triangularA c d e -
        Div443.krylovOperator (triangularFeedback a b h) (ε • triangularU)
          (triangularA c d e *ᵥ (ε⁻¹ • triangularV)) =
        h⁻¹ • triangularResidualC a b c d e h := by
      rw [Matrix.mulVec_smul, operator_scale _ _ _ _ _ hε0 hu,
        operator_scale _ _ _ _ _ hε0 hu, Matrix.smul_mul, ← smul_sub,
        triangular_residual_identity a b c d e h ha.ne' hb.ne']
      congr 1
      simp [h, pow_two, _root_.mul_inv_rev]
    rw [hop, triangular_residual_charpoly a b c d e h h⁻¹ ha.ne' hb.ne',
      mul_div_cancel_left₀ _ Polynomial.X_ne_zero]
    obtain ⟨_, r, s, t, hrs, hst, hr, hs, ht⟩ :=
      feedback_cubic_rational_scale_roots b (d/a) (U/(4*a*b))
        (V/(4*a*b)) (W/(4*a*b)) (a+b+1) hb
    refine ⟨h⁻¹*r, h⁻¹*s, h⁻¹*t,
      mul_lt_mul_of_pos_left hrs (inv_pos.mpr hh),
      mul_lt_mul_of_pos_left hst (inv_pos.mpr hh), ?_⟩
    let q : ℝ[X] := X^3+C (h⁻¹*triangularResidualCoeffs a b c d e h 0)*X^2+
      C (h⁻¹^2*triangularResidualCoeffs a b c d e h 1)*X+
      C (h⁻¹^3*triangularResidualCoeffs a b c d e h 2)
    have hdeg : q.degree = 3 := by dsimp [q]; compute_degree <;> norm_num
    have hmon : q.Monic := by
      rw [Monic, ← coeff_natDegree, natDegree_eq_of_degree_eq_some hdeg]
      simp only [q, coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C]
      norm_num
    have root (x : ℝ)
        (hx : x^3+(d/a*h)*x^2+(-h/b+U/(4*a*b)*h^2)*x+
          (V/(4*a*b)*h^2+W/(4*a*b)*h^3) = 0) : q.eval (h⁻¹*x) = 0 := by
      simp only [q, Polynomial.eval_add, Polynomial.eval_mul,
        Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C]
      norm_num [triangularResidualCoeffs]
      calc
        _ = h⁻¹^3 * (x^3+(d/a*h)*x^2+(-h/b+U/(4*a*b)*h^2)*x+
          (V/(4*a*b)*h^2+W/(4*a*b)*h^3)) := by
          dsimp only [U, V, W]
          field_simp [hh0, ha.ne', hb.ne']
        _ = 0 := by rw [hx, mul_zero]
    exact monic_cubic_eq_prod_of_three_roots q hmon
      (natDegree_eq_of_degree_eq_some hdeg) _ _ _
      (mul_lt_mul_of_pos_left hrs (inv_pos.mpr hh))
      (mul_lt_mul_of_pos_left hst (inv_pos.mpr hh))
      (root r hr) (root s hs) (root t ht)


private def canonicalM (x l s : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  triangularM ((l+x)^2/s) ((l-x)^2/s)

private def canonicalA (x y l s : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  triangularA ((x^2-y^2)/s) (2*y*(l+x)/s) (2*y*(l-x)/s)

private def boostB (r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![3,r,0,0; r,3,0,0; 0,0,3,-r; 0,0,-r,3]

private def boostInv (r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![3/8,-r/8,0,0; -r/8,3/8,0,0; 0,0,3/8,r/8; 0,0,r/8,3/8]

private def upperShear (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,t,0; 0,1,0,-t; 0,0,1,0; 0,0,0,1]

private theorem shear_cancel (t : ℝ) : upperShear t * upperShear (-t) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [upperShear, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

private theorem shear_lower (B : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ)
    (i j : Fin 4) (hi : i = 2 ∨ i = 3) (hj : j = 0 ∨ j = 1) :
    (upperShear (-t) * B * upperShear t) i j = B i j := by
  rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;>
    norm_num [upperShear, Matrix.mul_apply, Fin.sum_univ_four, Matrix.vecMul, dotProduct]

private theorem boost_cancel (r : ℝ) (hr : r = 1 ∨ r = -1) :
    boostB r * boostInv r = 1 := by
  rcases hr with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [boostB, boostInv, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

set_option maxHeartbeats 1200000 in
private theorem canonical_boost (x y l s r τ : ℝ) (hs : 0 < s)
    (hr : r = 1 ∨ r = -1) (hτ : τ ≠ 0)
    (ha : 5*l+4*x+3*r*y ≠ 0) (hb : 5*l-4*x+3*r*y ≠ 0)
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = τ) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -τ) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ),
      canonicalM x l s, canonicalA x y l s, Y] i) 8 := by
  let t := 3*r*(5*l^2+6*r*l*y+5*y^2)/(32*s)
  let G := boostB r * upperShear t
  let Q := upperShear (-t) * boostInv r
  let a := (5*l+4*x+3*r*y)^2/(16*s)
  let b := (5*l-4*x+3*r*y)^2/(16*s)
  let c := (16*x^2-(3*r*l+5*y)^2)/(16*s)
  let d := (3*r*l+5*y)*(5*l+4*x+3*r*y)/(8*s)
  let e := (3*r*l+5*y)*(5*l-4*x+3*r*y)/(8*s)
  have hGQ : G * Q = 1 := by
    calc
      G*Q = boostB r * (upperShear t * upperShear (-t)) * boostInv r := by
        dsimp only [G, Q]
        noncomm_ring
      _ = 1 := by rw [shear_cancel, Matrix.mul_one]; exact boost_cancel r hr
  have hGe : G = !![3,r,3*t,-r*t; r,3,r*t,-3*t; 0,0,3,-r; 0,0,-r,3] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [G, boostB, upperShear, Matrix.mul_apply, Fin.sum_univ_four]
  have hQe : Q = !![3/8,-r/8,-3*t/8,-r*t/8; -r/8,3/8,r*t/8,3*t/8;
      0,0,3/8,r/8; 0,0,r/8,3/8] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Q, boostInv, upperShear, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have hY : (Q*Y*G) 2 0 - (Q*Y*G) 3 1 = 2*τ := by
    have regroup : Q*Y*G = upperShear (-t) *
        (boostInv r * Y * boostB r) * upperShear t := by
      dsimp only [Q, G]
      noncomm_ring
    rw [regroup, shear_lower _ _ _ _ (Or.inl rfl) (Or.inl rfl),
      shear_lower _ _ _ _ (Or.inr rfl) (Or.inr rfl)]
    rcases hr with rfl | rfl <;>
      simp only [boostB, boostInv, Matrix.mul_apply, Fin.sum_univ_four] <;>
      norm_num [h20, h21, h30, h31] <;> ring
  have h := universal_triangular_absorption_hasRankLe_eight a b c d e
    (div_pos (sq_pos_of_ne_zero ha) (mul_pos (by norm_num) hs))
    (div_pos (sq_pos_of_ne_zero hb) (mul_pos (by norm_num) hs))
    (Q*Y*G) (by rw [hY]; exact mul_ne_zero (by norm_num) hτ)
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,0,0; 0,5/4,-3*r/4,0; 0,-3*r/4,5/4,0; 0,0,0,1]
  have hh := hasRankLe_mul_right Q (hasRankLe_mul_left G (hasRankLe_slice_map C h))
  convert hh using 1
  funext i
  fin_cases i
  · simpa [C, Fin.sum_univ_four] using hGQ.symm
  · simp [C, Fin.sum_univ_four]
    ext j k
    rcases hr with rfl | rfl <;> fin_cases j <;> fin_cases k <;>
      norm_num [C, hGe, hQe, canonicalM, triangularM, triangularA, boostB, boostInv, upperShear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.smul_apply, Matrix.add_apply, Matrix.sub_apply, Pi.smul_apply, smul_eq_mul, zero_mul, mul_zero, one_mul, mul_one, zero_add, add_zero] <;> (dsimp only [a, b, c, d, e, t]) <;> field_simp [hs.ne'] <;> ring
  · simp [C, Fin.sum_univ_four]
    ext j k
    rcases hr with rfl | rfl <;> fin_cases j <;> fin_cases k <;>
      norm_num [C, hGe, hQe, canonicalA, triangularM, triangularA, boostB, boostInv, upperShear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.smul_apply, Matrix.add_apply, Matrix.sub_apply, Pi.smul_apply, smul_eq_mul, zero_mul, mul_zero, one_mul, mul_one, zero_add, add_zero] <;> (dsimp only [a, b, c, d, e, t]) <;> field_simp [hs.ne'] <;> ring
  · have back : G*(Q*Y*G)*Q = Y := by
      calc
        _ = (G*Q)*Y*(G*Q) := by noncomm_ring
        _ = Y := by rw [hGQ]; simp
    simpa [C, Fin.sum_univ_four] using back.symm

private theorem canonical_all (x y l s τ : ℝ) (hs : 0 < s)
    (hxy : x ≠ 0 ∨ y ≠ 0) (hτ : τ ≠ 0)
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = τ) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -τ) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ),
      canonicalM x l s, canonicalA x y l s, Y] i) 8 := by
  by_cases hc : l+x ≠ 0 ∧ l-x ≠ 0
  · exact universal_triangular_absorption_hasRankLe_eight _ _ _ _ _
      (div_pos (sq_pos_of_ne_zero hc.1) hs) (div_pos (sq_pos_of_ne_zero hc.2) hs)
      Y (by rw [h20, h31]; intro h; apply hτ; linarith)
  by_cases hp : 5*l+4*x+3*y ≠ 0 ∧ 5*l-4*x+3*y ≠ 0
  · exact canonical_boost x y l s 1 τ hs (Or.inl rfl) hτ
      (by simpa using hp.1) (by simpa using hp.2) Y h20 h21 h30 h31
  have hm : 5*l+4*x-3*y ≠ 0 ∧ 5*l-4*x-3*y ≠ 0 := by
    simp only [not_and_or, ne_eq, not_not] at hc hp
    constructor <;> intro hz
    all_goals rcases hc with hc | hc <;> rcases hp with hp | hp
    all_goals have hx : x = 0 := by linarith
    all_goals have hy : y = 0 := by linarith
    all_goals rcases hxy with hn | hn <;> contradiction
  exact canonical_boost x y l s (-1) τ hs (Or.inr rfl) hτ
    (by simpa [sub_eq_add_neg] using hm.1) (by simpa [sub_eq_add_neg] using hm.2) Y h20 h21 h30 h31

/-- The explicit positive rational Lorentz boost closes the boundary `(0,4)`. -/
public theorem beta_boundary_04_hasRankLe_eight
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ),
      branchIVX, triangularM 0 4, Y] i) 8 := by
  have h := canonical_boost 1 0 (-1) 1 1 1 (by norm_num)
    (Or.inl rfl) (by norm_num) (by norm_num) (by norm_num) Y h20 h21 h30 h31
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1]
  convert hasRankLe_slice_map C h using 1
  ext i j k
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [C, Fin.sum_univ_four, canonicalM, canonicalA, triangularM,
      triangularA, branchIVX]


/-- The explicit positive rational Lorentz boost closes the boundary `(4,0)`. -/
public theorem beta_boundary_40_hasRankLe_eight
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ),
      branchIVX, triangularM 4 0, Y] i) 8 := by
  have h := canonical_boost 1 0 1 1 1 1 (by norm_num)
    (Or.inl rfl) (by norm_num) (by norm_num) (by norm_num) Y h20 h21 h30 h31
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1]
  convert hasRankLe_slice_map C h using 1
  ext i j k
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [C, Fin.sum_univ_four, canonicalM, canonicalA, triangularM,
      triangularA, branchIVX]


/-- The triangular beta generator in the original R52 coordinates. -/
public def betaD (σ p q ct st : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let mr := -2*(ct*p-st*q-σ*p)
  let mi := -2*(ct*q+st*p+σ*q)
  let μ := (ct*(4*q^2-4*p^2+1)+8*p*q*st+σ*(4*p^2+4*q^2+1))/2
  !![ct,st,mr,μ-mi; st,-ct,μ+mi,mr; 0,0,-ct,st; 0,0,st,ct]

/-- Beta slice order is `(I,X,D,Y)`. -/
public def betaTensor (σ p q ct st : ℝ) (Y : Matrix (Fin 4) (Fin 4) ℝ) :
    Tensor3 ℝ 4 4 4 := ![1,branchIVX,betaD σ p q ct st,Y]

private def angularP (H Z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![H,-Z,0,0; Z,H,0,0; 0,0,H,Z; 0,0,-Z,H]

private def angularInv (H Z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (H^2+Z^2)⁻¹ • !![H,Z,0,0; -Z,H,0,0; 0,0,H,-Z; 0,0,Z,H]

private def betaSwap (σ : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  if σ = 1 then 1 else !![0,1,0,0; 1,0,0,0; 0,0,0,1; 0,0,1,0]

private theorem angular_cancel (H Z : ℝ) (hS : H^2+Z^2 ≠ 0) :
    angularP H Z * angularInv H Z = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [angularP, angularInv, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.one_apply] <;> field_simp [hS] <;> ring

private theorem swap_cancel (σ : ℝ) (hσ : σ = 1 ∨ σ = -1) :
    betaSwap σ * betaSwap σ = 1 := by
  rcases hσ with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [betaSwap, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

private theorem swap_lower (B : Matrix (Fin 4) (Fin 4) ℝ) (σ : ℝ)
    (hσ : σ = 1 ∨ σ = -1) (h20 : B 2 0 = 1) (h21 : B 2 1 = 0)
    (h30 : B 3 0 = 0) (h31 : B 3 1 = -1) :
    (betaSwap σ*B*betaSwap σ) 2 0 = σ ∧ (betaSwap σ*B*betaSwap σ) 2 1 = 0 ∧
    (betaSwap σ*B*betaSwap σ) 3 0 = 0 ∧ (betaSwap σ*B*betaSwap σ) 3 1 = -σ := by
  rcases hσ with rfl | rfl
  all_goals refine ⟨?_,?_,?_,?_⟩
  all_goals norm_num [betaSwap, Matrix.mul_apply, Matrix.vecMul, dotProduct,
    Fin.sum_univ_four, h20, h21, h30, h31]

set_option maxHeartbeats 1000000 in
private theorem beta_angular_rank (σ p q H Z : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (hS : 0 < H^2+Z^2) (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
    HasRankLe (betaTensor σ p q ((H^2-Z^2)/(H^2+Z^2))
      (2*H*Z/(H^2+Z^2)) Y) 8 := by
  let S := H^2+Z^2
  let η := if σ = 1 then H*q+Z*p else H*p-Z*q
  let x := if σ = 1 then H else -Z
  let y := if σ = 1 then Z else -H
  let t := 2*y*η/S
  let G := angularP H Z * betaSwap σ * upperShear t
  let Q := upperShear (-t) * betaSwap σ * angularInv H Z
  have hGQ : G*Q = 1 := by
    calc
      G*Q = angularP H Z * (betaSwap σ *
          (upperShear t * upperShear (-t)) * betaSwap σ) * angularInv H Z := by
        dsimp only [G, Q]
        noncomm_ring
      _ = 1 := by
        rw [shear_cancel, Matrix.mul_one, swap_cancel σ hσ, Matrix.mul_one]
        exact angular_cancel H Z hS.ne'
  have regroup (B : Matrix (Fin 4) (Fin 4) ℝ) :
      Q*B*G = upperShear (-t) * betaSwap σ *
        (angularInv H Z * B * angularP H Z) * betaSwap σ * upperShear t := by
    dsimp only [Q, G]
    noncomm_ring
  let z₀ := if σ = 1 then Z else H
  let ell := if σ = 1 then H else Z
  have hd : angularInv H Z * betaD σ p q ((H^2-Z^2)/S) (2*H*Z/S) * angularP H Z =
      !![1,0,-4*z₀*η/S,σ*(2*η+ell)^2/S;
         0,-1,σ*(2*η-ell)^2/S,-4*z₀*η/S; 0,0,-1,0; 0,0,0,1] := by
    rcases hσ with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [angularInv, angularP, betaD, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct] <;>
      (dsimp only [t, x, y, η, S, z₀, ell]) <;> norm_num <;> field_simp [hS.ne'] <;> ring
  have hx : angularInv H Z * branchIVX * angularP H Z =
      !![0,-1,(H^2-Z^2)/S,2*H*Z/S; 1,0,-2*H*Z/S,(H^2-Z^2)/S;
         0,0,0,-1; 0,0,1,0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [angularInv, angularP, branchIVX, Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct] <;>
      (try dsimp only [t, x, y, η, S, z₀, ell]) <;> field_simp [hS.ne'] <;> ring
  have hM : canonicalM x (2*η) S = σ • (Q * betaD σ p q
      ((H^2-Z^2)/S) (2*H*Z/S) * G) := by
    rw [regroup, hd]
    rcases hσ with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [canonicalM, triangularM, betaSwap, upperShear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.smul_apply, Matrix.add_apply, Matrix.sub_apply, Pi.smul_apply, smul_eq_mul, zero_mul, mul_zero, one_mul, mul_one, zero_add, add_zero] <;>
      (dsimp only [t, x, y, η, S, z₀, ell]) <;> norm_num <;> field_simp [hS.ne'] <;> ring
  have hA : canonicalA x y (2*η) S = σ • (Q * branchIVX * G) := by
    rw [regroup, hx]
    rcases hσ with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [canonicalA, triangularA, betaSwap, upperShear, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.smul_apply, Matrix.add_apply, Matrix.sub_apply, Pi.smul_apply, smul_eq_mul, zero_mul, mul_zero, one_mul, mul_one, zero_add, add_zero] <;>
      (dsimp only [t, x, y, η, S, z₀, ell]) <;> norm_num <;> field_simp [hS.ne'] <;> ring
  have hP : (angularInv H Z*Y*angularP H Z) 2 0 = 1 ∧
      (angularInv H Z*Y*angularP H Z) 2 1 = 0 ∧
      (angularInv H Z*Y*angularP H Z) 3 0 = 0 ∧
      (angularInv H Z*Y*angularP H Z) 3 1 = -1 := by
    refine ⟨?_,?_,?_,?_⟩
    all_goals norm_num [angularInv, angularP, Matrix.mul_apply, Matrix.vecMul,
      dotProduct, Fin.sum_univ_four, h20, h21, h30, h31]
    all_goals field_simp [hS.ne']
    all_goals ring
  have hY : (Q*Y*G) 2 0 = σ ∧ (Q*Y*G) 2 1 = 0 ∧
      (Q*Y*G) 3 0 = 0 ∧ (Q*Y*G) 3 1 = -σ := by
    have he : Q*Y*G = upperShear (-t) *
        (betaSwap σ*(angularInv H Z*Y*angularP H Z)*betaSwap σ) * upperShear t := by
      dsimp only [Q, G]
      noncomm_ring
    rw [he, shear_lower _ _ _ _ (Or.inl rfl) (Or.inl rfl),
      shear_lower _ _ _ _ (Or.inl rfl) (Or.inr rfl),
      shear_lower _ _ _ _ (Or.inr rfl) (Or.inl rfl),
      shear_lower _ _ _ _ (Or.inr rfl) (Or.inr rfl)]
    exact swap_lower _ σ hσ hP.1 hP.2.1 hP.2.2.1 hP.2.2.2
  have hxy : x ≠ 0 ∨ y ≠ 0 := by
    have hn : H ≠ 0 ∨ Z ≠ 0 := by
      by_contra! hz
      rcases hz with ⟨hH,hZ⟩
      rw [hH,hZ] at hS
      norm_num at hS
    rcases hσ with rfl | rfl
    · simpa [x,y] using hn
    · have hm : (-1 : ℝ) ≠ 1 := by norm_num
      simpa [x,y,hm] using hn.symm
  have hσ0 : σ ≠ 0 := by rcases hσ with rfl | rfl <;> norm_num
  have h := canonical_all x y (2*η) S σ hS hxy hσ0 (Q*Y*G)
    hY.1 hY.2.1 hY.2.2.1 hY.2.2.2
  have back (B : Matrix (Fin 4) (Fin 4) ℝ) : G*(Q*B*G)*Q = B := by
    calc
      _ = (G*Q)*B*(G*Q) := by noncomm_ring
      _ = B := by rw [hGQ]; simp
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,0,0; 0,0,σ,0; 0,σ,0,0; 0,0,0,1]
  have hh := hasRankLe_slice_map C (hasRankLe_mul_right Q (hasRankLe_mul_left G h))
  convert hh using 1
  funext i
  fin_cases i <;> rcases hσ with rfl | rfl <;>
    simp [betaTensor, C, Fin.sum_univ_four, hM, hA, back, hGQ, S]

/-- Every beta parameter on the unit angular circle satisfies the rank-eight bound. -/
public theorem beta_all_hasRankLe_eight (σ p q ct st : ℝ)
    (hσ : σ = 1 ∨ σ = -1)
    (hc : ct^2+st^2 = 1) (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
    HasRankLe (betaTensor σ p q ct st Y) 8 := by
  by_cases ht : ct = -1
  · have hz : st = 0 := by nlinarith [sq_nonneg st]
    simpa [ht, hz] using beta_angular_rank σ p q 0 1 hσ (by norm_num) Y h20 h21 h30 h31
  · have hS : 0 < (1+ct)^2+st^2 := by
      have hp : (1+ct)^2 > 0 := sq_pos_of_ne_zero (by intro h; apply ht; linarith)
      nlinarith [sq_nonneg st]
    have hct : ((1+ct)^2-st^2)/((1+ct)^2+st^2) = ct := by
      apply (div_eq_iff hS.ne').mpr
      nlinarith [congrArg (fun z : ℝ => ct*z) hc]
    have hst : 2*(1+ct)*st/((1+ct)^2+st^2) = st := by
      apply (div_eq_iff hS.ne').mpr
      nlinarith [congrArg (fun z : ℝ => st*z) hc]
    simpa only [hct, hst] using beta_angular_rank σ p q (1+ct) st hσ hS Y h20 h21 h30 h31


/-- The cyclic beta stratum, as a direct specialization of the universal result. -/
public theorem beta_cyclic_hasRankLe_eight (σ p q ct st : ℝ)
    (hσ : σ = 1 ∨ σ = -1) (_he : p^2+q^2 ≠ 1/4)
    (hc : ct^2+st^2 = 1) (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (_hcyclic : ∃ v, (Div443.realKrylov (betaD σ p q ct st) v).det ≠ 0)
    (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0)
    (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
    HasRankLe (betaTensor σ p q ct st Y) 8 :=
  beta_all_hasRankLe_eight σ p q ct st hσ hc Y h20 h21 h30 h31


end Maxrank444.Real

