module

public import Maxrank444.Real.DivisionBetaNegativityTheorem

/-!
Final-stage algebraic infrastructure for R26.

This module proves nonvanishing of beta at every cyclic last-coefficient zero,
using normalization and a real cubic root. It also proves projective invariance
of the coefficient map and cyclicity along the real projective line.

Outstanding: the uniform scaling homotopy identifying coefficient winding with
leading-term winding, the two null-component parametrizations, exclusion of
positive beta, and the resulting strict-negative eta existence theorem.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

/-- The monic real cubic used in the normalized projective-line argument has a root. -/
theorem division_monic_cubic_has_root (a b c : ℝ) :
    ∃ t : ℝ, t^3 - (a + b*t + c*t^2) = 0 := by
  let R := 2 + |a| + |b| + |c|
  have hR : 1 < R := by dsimp [R]; linarith [abs_nonneg a, abs_nonneg b, abs_nonneg c]
  have hR2 : 1 ≤ R^2 ∧ R ≤ R^2 := by constructor <;> nlinarith
  have hdom : |a| + |b| *R + |c| *R^2 < R^3 := by
    have h₀ := mul_nonneg (abs_nonneg a) (sub_nonneg.mpr hR2.1)
    have h₁ := mul_nonneg (abs_nonneg b) (sub_nonneg.mpr hR2.2)
    have h₂ : (|a|+|b|+|c|)*R^2 < R^3 := by
      have he : R - (|a|+|b|+|c|) = 2 := by dsimp [R]; ring
      nlinarith [sq_nonneg R]
    nlinarith
  have hplus : 0 ≤ R^3 - (a+b*R+c*R^2) := by
    nlinarith [le_abs_self a, mul_nonneg (sub_nonneg.mpr (le_abs_self b)) (le_of_lt (lt_trans zero_lt_one hR)),
      mul_nonneg (sub_nonneg.mpr (le_abs_self c)) (sq_nonneg R)]
  have hminus : (-R)^3 - (a+b*(-R)+c*(-R)^2) ≤ 0 := by
    nlinarith [neg_abs_le a, mul_nonneg (sub_nonneg.mpr (le_abs_self b)) (le_of_lt (lt_trans zero_lt_one hR)),
      mul_nonneg (show 0 ≤ |c| + c by linarith [neg_abs_le c]) (sq_nonneg R)]
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc (show -R ≤ R by linarith)
    (show ContinuousOn (fun t : ℝ => t^3-(a+b*t+c*t^2)) (Set.Icc (-R) R) from
      (by fun_prop : Continuous (fun t : ℝ => t^3-(a+b*t+c*t^2))).continuousOn)
    (show (0 : ℝ) ∈ Set.Icc _ _ from ⟨hminus, hplus⟩)
  exact ⟨t, ht⟩

/-- A division pencil cannot send a nonzero vector into its first two cyclic columns. -/
theorem division_no_affine_image (M A : Mat) (hdiv : IsDivisionTriple M A)
    (v : Vec) (hv : v ≠ 0) (r s : ℝ) :
    A *ᵥ v ≠ r • v + s • (M *ᵥ v) := by
  intro he
  apply hv
  apply Matrix.mulVec_injective_of_det_ne_zero
    (hdiv (-r) (-s) 1 (Or.inr (Or.inr one_ne_zero)))
  rw [Matrix.mulVec_zero, Matrix.add_mulVec, Matrix.add_mulVec,
    Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
    Matrix.one_mulVec, one_smul, he]
  module

/-- The cubic argument excludes zero for the last coordinate of `AMw`
when the third generator is normalized by `Aw = M²w`. -/
theorem division_normalized_tail_ne_zero (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0)
    (hAw : A *ᵥ w = (M^2) *ᵥ w) :
    ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 ≠ 0 := by
  intro hz
  let q := (realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))
  have hq3 : q 3 = 0 := hz
  have hq : A *ᵥ (M *ᵥ w) =
      q 0 • w + q 1 • (M *ᵥ w) + q 2 • ((M^2) *ᵥ w) := by
    have he : realKrylov M w *ᵥ q = A *ᵥ (M *ᵥ w) := by
      dsimp only [q]
      rw [Matrix.mulVec_mulVec,
        Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]
    rw [← he]
    ext i
    rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    change ((M^0) *ᵥ w) i * q 0 + ((M^1) *ᵥ w) i * q 1 +
      ((M^2) *ᵥ w) i * q 2 + ((M^3) *ᵥ w) i * q 3 = _
    simp [hq3, mul_comm]
  obtain ⟨t, ht⟩ := division_monic_cubic_has_root (q 0) (q 1) (q 2)
  let v := M *ᵥ w - t • w
  have hv : v ≠ 0 := by
    intro hv
    apply division_cyclic_ne_zero M w hc
    apply Matrix.mulVec_injective_of_det_ne_zero
      (hdiv (-t) 1 0 (Or.inr (Or.inl one_ne_zero)))
    rw [Matrix.mulVec_zero, Matrix.add_mulVec, Matrix.add_mulVec,
      Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.one_mulVec, one_smul, zero_smul, add_zero]
    simpa [v, sub_eq_add_neg, add_comm] using hv
  apply division_no_affine_image M A hdiv v hv
    (q 1+t*(q 2-t)) (q 2-t)
  dsimp [v]
  rw [Matrix.mulVec_sub, Matrix.mulVec_smul, hAw, hq,
    Matrix.mulVec_sub, Matrix.mulVec_smul,
    show M *ᵥ (M *ᵥ w) = (M^2) *ᵥ w by rw [pow_two, Matrix.mulVec_mulVec]]
  ext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  linear_combination -(w i)*ht

/-- Normalizing the image of `w` fixes all four cyclic coordinates. -/
theorem divisionCoefficients_eq_single_of_normalized (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hAw : A *ᵥ w = (M^2) *ᵥ w) :
    divisionCoefficients M A w = Pi.single 2 1 := by
  unfold divisionCoefficients
  rw [hAw]
  exact division_inverse_krylov_column M w hc 2

/-- At a normalized point, beta is the last coordinate of `AMw`. -/
theorem divisionBeta_eq_tail_of_normalized (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hAw : A *ᵥ w = (M^2) *ᵥ w) :
    divisionBeta M A w = ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 := by
  simp [divisionBeta, divisionCoefficients_eq_single_of_normalized M A w hc hAw]

/-- At every cyclic last-coefficient zero, beta is nonzero.
The exclusion of positive beta requires the separate winding argument. -/
theorem division_beta_ne_zero_of_f3_zero (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0)
    (h3 : divisionCoefficients M A w 3 = 0) : divisionBeta M A w ≠ 0 := by
  let B := normalizedDivisionGenerator M A w
  have hB := normalizedDivisionGenerator_division M A hdiv w hc h3
  have hBw := normalizedDivisionGenerator_apply M A w hc h3
    (division_p2_ne_zero_of_f3_zero M A hdiv w hc h3)
  have hn := division_normalized_tail_ne_zero M B hB w hc hBw
  rw [← divisionBeta_eq_tail_of_normalized M B w hc hBw] at hn
  rw [normalizedDivisionGenerator_beta M A w hc h3] at hn
  intro hz
  exact hn (by rw [hz, mul_zero])

/-- Krylov matrices scale with their generating vector. -/
theorem division_realKrylov_smul (M : Mat) (w : Vec) (r : ℝ) :
    realKrylov M (r • w) = r • realKrylov M w := by
  ext i j
  exact congrFun (Matrix.mulVec_smul (M^j.val) r w) i

/-- The coefficient map descends to the projective cyclic locus. -/
theorem divisionCoefficients_smul (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (r : ℝ) (hr : r ≠ 0) :
    divisionCoefficients M A (r • w) = divisionCoefficients M A w := by
  have hcr : (realKrylov M (r • w)).det ≠ 0 := by
    rw [division_realKrylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ hr) hc
  apply Matrix.mulVec_injective_of_det_ne_zero hcr
  rw [divisionCoefficients_reconstruct M A (r • w) hcr,
    division_realKrylov_smul, Matrix.smul_mulVec,
    divisionCoefficients_reconstruct M A w hc, Matrix.mulVec_smul]

/-- Every finite point of the real projective line through a cyclic vector is cyclic. -/
theorem division_projective_line_cyclic (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0) (t : ℝ) :
    (realKrylov M (M *ᵥ w - t • w)).det ≠ 0 := by
  have he : realKrylov M (M *ᵥ w - t • w) =
      (M - t • (1 : Mat)) * realKrylov M w := by
    ext i j
    change ((M^j.val) *ᵥ (M *ᵥ w - t • w)) i =
      ((M - t • (1 : Mat)) *ᵥ ((M^j.val) *ᵥ w)) i
    rw [Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.sub_mulVec,
      Matrix.smul_mulVec, Matrix.one_mulVec]
    simp only [Matrix.mulVec_mulVec]
    rw [pow_mul_comm']
  rw [he, Matrix.det_mul]
  apply mul_ne_zero _ hc
  have h := hdiv (-t) 1 0 (Or.inr (Or.inl one_ne_zero))
  convert h using 1
  congr 1
  module

/-- At a cyclic last-coefficient zero, nonzero U forces nonzero eta. -/
theorem division_eta_ne_zero_of_f3_zero_U_ne_zero (M Ω A : Mat)
    (hdiv : IsDivisionTriple M A) (w x : Vec)
    (hc : (realKrylov M w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0) (h3 : divisionCoefficients M A w 3 = 0)
    (hU : uFactor M Ω w x ≠ 0) : etaInfinity M Ω A w x ≠ 0 := by
  rw [division_eta_eq_sq_mul_beta_of_f3_zero M Ω A w x hc h0 h1 hx h3]
  exact mul_ne_zero (pow_ne_zero _ hU) (division_beta_ne_zero_of_f3_zero M A hdiv w hc h3)

end Maxrank444.Real.Div443
