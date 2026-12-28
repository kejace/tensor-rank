module

public import Maxrank444.Real.DivisionOrientationTheorem
public import Maxrank444.Real.UniversalUFactorC3

/-!
Algebraic and angle-lift infrastructure for R26 §2–§3.
Coefficients below are computed with the actual inverse Krylov matrix.

This module currently establishes nonvanishing, normalization, the leading
interpolation winding formula, ray intersection, and the exact eta identity.
The transfer from the leading loop to the coefficient loop, the null-component
parametrization, and unconditional beta negativity are not established here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex
open scoped ComplexConjugate

/-- Every nonzero member of the real pencil is invertible. -/
def IsDivisionTriple (M A : Mat) : Prop :=
  ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
    (r • (1 : Mat) + s • M + t • A).det ≠ 0

/-- Coordinates of `Aw` in the cyclic basis of `M` at `w`. -/
def divisionCoefficients (M A : Mat) (w : Vec) : Vec :=
  (realKrylov M w)⁻¹ *ᵥ (A *ᵥ w)

/-- The two-column minor defining β in cyclic coordinates. -/
def divisionBeta (M A : Mat) (w : Vec) : ℝ :=
  divisionCoefficients M A w 2 * ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 -
    divisionCoefficients M A w 3 * ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 2

/-- Cyclic vectors are nonzero. -/
theorem division_cyclic_ne_zero (M : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) : w ≠ 0 := by
  intro hw
  apply hc
  exact Matrix.det_eq_zero_of_column_eq_zero 0 (by simp [realKrylov, hw])

/-- Reconstruction in the actual Krylov basis. -/
theorem divisionCoefficients_reconstruct (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) :
    realKrylov M w *ᵥ divisionCoefficients M A w = A *ᵥ w := by
  rw [divisionCoefficients, Matrix.mulVec_mulVec,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]

/-- R26 (4): division excludes simultaneous vanishing of the last two coefficients. -/
theorem division_p2_p3_ne_zero (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0) :
    divisionCoefficients M A w 2 ≠ 0 ∨ divisionCoefficients M A w 3 ≠ 0 := by
  by_contra! hz
  have he := divisionCoefficients_reconstruct M A w hc
  have he' : A *ᵥ w = divisionCoefficients M A w 0 • w +
      divisionCoefficients M A w 1 • (M *ᵥ w) := by
    rw [← he]
    ext i
    rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    change ((M^0) *ᵥ w) i * divisionCoefficients M A w 0 +
      ((M^1) *ᵥ w) i * divisionCoefficients M A w 1 +
      ((M^2) *ᵥ w) i * divisionCoefficients M A w 2 +
      ((M^3) *ᵥ w) i * divisionCoefficients M A w 3 = _
    simp [hz.1, hz.2, mul_comm]
  have hk : ((-divisionCoefficients M A w 0) • (1 : Mat) +
      (-divisionCoefficients M A w 1) • M + (1 : ℝ) • A) *ᵥ w = 0 := by
    rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec,
      Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, one_smul, he']
    module
  exact division_cyclic_ne_zero M w hc
    (Matrix.mulVec_injective_of_det_ne_zero
      (hdiv _ _ _ (Or.inr (Or.inr one_ne_zero)))
      (hk.trans (Matrix.mulVec_zero _).symm))

/-- In particular, a cyclic zero of the last coefficient has nonzero penultimate coefficient. -/
theorem division_p2_ne_zero_of_f3_zero (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0)
    (h3 : divisionCoefficients M A w 3 = 0) : divisionCoefficients M A w 2 ≠ 0 := by
  exact (division_p2_p3_ne_zero M A hdiv w hc).resolve_right (not_not.mpr h3)

/-- Inverse Krylov coordinates of a Krylov column are the corresponding basis vector. -/
theorem division_inverse_krylov_column (M : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (j : Fin 4) :
    (realKrylov M w)⁻¹ *ᵥ ((M^j.val) *ᵥ w) = Pi.single j 1 := by
  have he : (M^j.val) *ᵥ w = realKrylov M w *ᵥ Pi.single j 1 := by
    rw [Matrix.mulVec_single_one]
    rfl
  rw [he, Matrix.mulVec_mulVec,
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]

/-- Affine changes of the third generator preserve the division property. -/
theorem division_affine_generator (M A : Mat) (hdiv : IsDivisionTriple M A)
    (r s t : ℝ) (hr : r ≠ 0) : IsDivisionTriple M (r • A + s • 1 + t • M) := by
  intro x y z hn
  have he : x • (1 : Mat) + y • M + z • (r • A + s • 1 + t • M) =
      (x+z*s) • (1 : Mat) + (y+z*t) • M + (z*r) • A := by module
  rw [he]
  apply hdiv
  by_contra! hh
  have hz : z = 0 := (mul_eq_zero.mp hh.2.2).resolve_right hr
  simp only [hz, zero_mul, add_zero] at hh
  rcases hn with h | h | h
  · exact h hh.1
  · exact h hh.2.1
  · exact h hz

/-- The last two coordinates transform by the scalar multiplying A. -/
theorem divisionCoefficients_affine_tail (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (r s t : ℝ) (i : Fin 4)
    (hi0 : i ≠ 0) (hi1 : i ≠ 1) :
    divisionCoefficients M (r • A + s • 1 + t • M) w i =
      r * divisionCoefficients M A w i := by
  have h0 := division_inverse_krylov_column M w hc 0
  have h1 := division_inverse_krylov_column M w hc 1
  simp only [Fin.val_zero, pow_zero, Matrix.one_mulVec] at h0
  simp only [Fin.val_one, pow_one] at h1
  simp [divisionCoefficients, Matrix.add_mulVec, Matrix.smul_mulVec,
    Matrix.mulVec_add, Matrix.mulVec_smul, h0, h1, Ne.symm hi0,
    Ne.symm hi1]

/-- At a last-coefficient zero, β transforms quadratically under affine changes of A. -/
theorem divisionBeta_affine_of_f3_zero (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (h3 : divisionCoefficients M A w 3 = 0)
    (r s t : ℝ) : divisionBeta M (r • A + s • 1 + t • M) w =
      r^2 * divisionBeta M A w := by
  have h1 := division_inverse_krylov_column M w hc 1
  have h2 := division_inverse_krylov_column M w hc 2
  simp only [Fin.val_one, pow_one] at h1
  change (realKrylov M w)⁻¹ *ᵥ ((M^2) *ᵥ w) = Pi.single 2 1 at h2
  have he : M *ᵥ (M *ᵥ w) = (M^2) *ᵥ w := by
    rw [Matrix.mulVec_mulVec, pow_two]
  have hp2 := divisionCoefficients_affine_tail M A w hc r s t 2 (by decide) (by decide)
  have hp3 := divisionCoefficients_affine_tail M A w hc r s t 3 (by decide) (by decide)
  simp only [divisionBeta, hp2, hp3, h3, mul_zero, zero_mul, sub_zero]
  simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    Matrix.mulVec_add, Matrix.mulVec_smul, he, h1, h2]
  simp
  ring

/-- R26's normalization of A at the chosen cyclic vector. -/
def normalizedDivisionGenerator (M A : Mat) (w : Vec) : Mat :=
  (divisionCoefficients M A w 2)⁻¹ • A +
    (-(divisionCoefficients M A w 0) / divisionCoefficients M A w 2) • 1 +
    (-(divisionCoefficients M A w 1) / divisionCoefficients M A w 2) • M

/-- Normalization leaves a division pencil. -/
theorem normalizedDivisionGenerator_division (M A : Mat) (hdiv : IsDivisionTriple M A)
    (w : Vec) (hc : (realKrylov M w).det ≠ 0)
    (h3 : divisionCoefficients M A w 3 = 0) :
    IsDivisionTriple M (normalizedDivisionGenerator M A w) := by
  exact division_affine_generator M A hdiv _ _ _
    (inv_ne_zero (division_p2_ne_zero_of_f3_zero M A hdiv w hc h3))

/-- At the normalization point, the new generator sends w to M²w. -/
theorem normalizedDivisionGenerator_apply (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (h3 : divisionCoefficients M A w 3 = 0)
    (h2 : divisionCoefficients M A w 2 ≠ 0) :
    normalizedDivisionGenerator M A w *ᵥ w = (M^2) *ᵥ w := by
  have he := divisionCoefficients_reconstruct M A w hc
  have he' : A *ᵥ w = divisionCoefficients M A w 0 • w +
      divisionCoefficients M A w 1 • (M *ᵥ w) +
      divisionCoefficients M A w 2 • ((M^2) *ᵥ w) := by
    rw [← he]
    ext i
    rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    change ((M^0) *ᵥ w) i * divisionCoefficients M A w 0 +
      ((M^1) *ᵥ w) i * divisionCoefficients M A w 1 +
      ((M^2) *ᵥ w) i * divisionCoefficients M A w 2 +
      ((M^3) *ᵥ w) i * divisionCoefficients M A w 3 = _
    simp [h3, mul_comm]
  simp only [normalizedDivisionGenerator, Matrix.add_mulVec, Matrix.smul_mulVec,
    Matrix.one_mulVec, he']
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  field_simp
  ring

/-- β changes by the positive inverse square appearing in R26 §3. -/
theorem normalizedDivisionGenerator_beta (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (h3 : divisionCoefficients M A w 3 = 0) :
    divisionBeta M (normalizedDivisionGenerator M A w) w =
      (divisionCoefficients M A w 2)⁻¹ ^ 2 * divisionBeta M A w := by
  exact divisionBeta_affine_of_f3_zero M A w hc h3 _ _ _

/-- In positive-frequency coordinates every vector with both blocks nonzero is cyclic. -/
theorem spectral_cyclic_of_blocks_ne_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (w : Vec)
    (hu : w 0 ≠ 0 ∨ w 1 ≠ 0) (hv : w 2 ≠ 0 ∨ w 3 ≠ 0) :
    0 < (realKrylov (spectralBlocks a b c d) w).det := by
  rw [spectral_realKrylov_det]
  have hR : 0 < (w 0)^2 + (w 1)^2 := by
    rcases hu with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (w 0), sq_nonneg (w 1)]
  have hT : 0 < (w 2)^2 + (w 3)^2 := by
    rcases hv with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (w 2), sq_nonneg (w 3)]
  exact mul_pos (mul_pos (mul_pos (mul_pos hb hd) hR) hT)
    (spectralDiscriminant_pos a b c d hb hd hne)

/-- The factorization at a last-coefficient zero is exactly `U² β`. -/
theorem division_eta_eq_sq_mul_beta_of_f3_zero (M Ω A : Mat) (w x : Vec)
    (hc : (realKrylov M w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0) (h3 : divisionCoefficients M A w 3 = 0) :
    etaInfinity M Ω A w x = (uFactor M Ω w x)^2 * divisionBeta M A w := by
  have hf := universal_eta_factor M Ω A w x hc h0 h1 hx
  unfold divisionCoefficients at h3
  simpa [qFactor, divisionBeta, divisionCoefficients, ← Matrix.mulVec_mulVec,
    h3, pow_two, mul_assoc] using hf

/-- Negativity of β transfers to η at a last-coefficient zero when U is nonzero. -/
theorem division_eta_neg_of_beta_neg (M Ω A : Mat) (w x : Vec)
    (hc : (realKrylov M w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0) (h3 : divisionCoefficients M A w 3 = 0)
    (hU : uFactor M Ω w x ≠ 0) (hβ : divisionBeta M A w < 0) :
    etaInfinity M Ω A w x < 0 := by
  rw [division_eta_eq_sq_mul_beta_of_f3_zero M Ω A w x hc h0 h1 hx h3]
  exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hU) hβ

/-- Avoiding the negative ray forces zero endpoint angle increment. -/
theorem angle_increment_eq_zero_of_avoids_negative_ray (γ : unitInterval → ℂ)
    (hγ : Continuous γ) (hne : ∀ t, γ t ≠ 0) (hl : γ 0 = γ 1)
    (θ : unitInterval → ℝ) (hc : Continuous θ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I))
    (havoid : ∀ t, (γ t).im = 0 → 0 < (γ t).re) : θ 1 - θ 0 = 0 := by
  have hs (t) : γ t ∈ Complex.slitPlane := by
    rw [Complex.mem_slitPlane_iff]
    by_cases h : (γ t).im = 0
    · exact Or.inl (havoid t h)
    · exact Or.inr h
  have harg : Continuous (fun t => (γ t).arg) := by
    exact continuous_iff_continuousAt.mpr (fun t =>
      (Complex.continuousAt_arg (hs t)).comp (hγ.continuousAt))
  have he := angle_increment_unique γ hne θ (fun t => (γ t).arg) hc harg hθ
    (fun t => (Complex.norm_mul_exp_arg_mul_I (γ t)).symm)
  rw [he, hl, sub_self]

/-- A loop with nonzero angle increment meets the negative real ray. -/
theorem exists_negative_ray_of_angle_increment_ne_zero (γ : unitInterval → ℂ)
    (hγ : Continuous γ) (hne : ∀ t, γ t ≠ 0) (hl : γ 0 = γ 1)
    (θ : unitInterval → ℝ) (hc : Continuous θ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I))
    (hw : θ 1 - θ 0 ≠ 0) : ∃ t, (γ t).im = 0 ∧ (γ t).re < 0 := by
  by_contra! hn
  apply hw
  apply angle_increment_eq_zero_of_avoids_negative_ray γ hγ hne hl θ hc hθ
  intro t ht
  have hnz : (γ t).re ≠ 0 := by
    intro hr
    exact hne t (Complex.ext hr ht)
  exact lt_of_le_of_ne (hn t ht) (Ne.symm hnz)

/-- Conjugation negates an angle lift. -/
theorem angle_lift_star (γ : unitInterval → ℂ) (θ : unitInterval → ℝ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) :
    ∀ t, star (γ t) = (‖star (γ t)‖ : ℂ) * Complex.exp (((-θ t : ℝ) : ℂ) * I) := by
  intro t
  calc
    star (γ t) = star ((‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) := congrArg star (hθ t)
    _ = _ := by
      change conj ((‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) = _
      rw [map_mul, ← Complex.exp_conj]
      simp

/-- Division subtracts angle lifts. -/
theorem angle_lift_div (γ δ : unitInterval → ℂ) (θ ψ : unitInterval → ℝ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I))
    (hψ : ∀ t, δ t = (‖δ t‖ : ℂ) * Complex.exp ((ψ t : ℂ) * I)) :
    ∀ t, γ t / δ t = (‖γ t / δ t‖ : ℂ) *
      Complex.exp (((θ t - ψ t : ℝ) : ℂ) * I) := by
  intro t
  rw [norm_div, Complex.ofReal_div, Complex.ofReal_sub, sub_mul, Complex.exp_sub]
  calc
    γ t / δ t = ((‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) /
        ((‖δ t‖ : ℂ) * Complex.exp ((ψ t : ℂ) * I)) := by rw [← hθ t, ← hψ t]
    _ = _ := (div_mul_div_comm _ _ _ _).symm

/-- Reflection changes the sign of the determinant and conjugates the input. -/
theorem planar_reflection (P : Matrix (Fin 2) (Fin 2) ℝ) :
    let Q := P * !![1,0;0,-1]
    Q.det = -P.det ∧ ∀ z : ℂ, planarAction Q (star z) = planarAction P z := by
  dsimp only
  constructor
  · simp [Matrix.det_mul, Matrix.det_fin_two]
  · intro z
    apply Complex.ext <;>
      simp [planarAction, Matrix.mul_apply, Fin.sum_univ_two]

/-- A negative-determinant planar map reverses the first angle; division subtracts
    the second angle. Simultaneous antipodal endpoints are allowed. -/
theorem winding_negative_planar_quotient (P : Matrix (Fin 2) (Fin 2) ℝ)
    (hP : P.det < 0) (z₁ z₂ : unitInterval → ℂ)
    (hc₁ : Continuous z₁) (hc₂ : Continuous z₂)
    (hn₁ : ∀ t, z₁ t ≠ 0) (hn₂ : ∀ t, z₂ t ≠ 0)
    (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (hl₁ : z₁ 1 = (σ : ℂ) * z₁ 0) (hl₂ : z₂ 1 = (σ : ℂ) * z₂ 0)
    (θ₁ θ₂ : unitInterval → ℝ) (hθc₁ : Continuous θ₁) (hθc₂ : Continuous θ₂)
    (hθ₁ : ∀ t, z₁ t = (‖z₁ t‖ : ℂ) * Complex.exp ((θ₁ t : ℂ) * I))
    (hθ₂ : ∀ t, z₂ t = (‖z₂ t‖ : ℂ) * Complex.exp ((θ₂ t : ℂ) * I)) :
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, planarAction P (z₁ t) / z₂ t =
        (‖planarAction P (z₁ t) / z₂ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) ∧
      θ 1 - θ 0 = -((θ₁ 1 - θ₁ 0) + (θ₂ 1 - θ₂ 0)) := by
  let Q := P * !![1,0;0,-1]
  have hQ : 0 < Q.det := by rw [(planar_reflection P).1]; linarith
  have hact : ∀ z : ℂ, planarAction Q (star z) = planarAction P z :=
    (planar_reflection P).2
  let H : unitInterval × unitInterval → ℂ := fun x =>
    (planarLinear Q * star (z₁ x.2) +
      (1-(x.1 : ℝ) : ℂ) * planarAntilinear Q * star (star (z₁ x.2))) / z₂ x.2
  have hH : Continuous H := by
    dsimp [H]
    exact Continuous.div (by fun_prop) (hc₂.comp continuous_snd) (fun x => hn₂ x.2)
  have hn : ∀ x, H x ≠ 0 := by
    intro x
    exact div_ne_zero (planar_deformation_ne_zero Q hQ x.1 _
      (star_ne_zero.mpr (hn₁ x.2))) (hn₂ x.2)
  have hl : ∀ s, H (s, 0) = H (s, 1) := by
    intro s
    rcases hσ with hσ | hσ
    · subst σ
      simp [H, hl₁, hl₂]
    · subst σ
      simp [H, hl₁, hl₂]
      ring
  obtain ⟨θ, hc, hθ⟩ := continuous_angle_lift_of_nonvanishing
    (fun t => H (0,t)) (by fun_prop) (fun t => hn _)
  have hb := angle_lift_div (fun t => star (z₁ t)) z₂ (fun t => -θ₁ t) θ₂
    (angle_lift_star z₁ θ₁ hθ₁) hθ₂
  let ψ : unitInterval → ℝ := fun t => (planarLinear Q).arg + (-θ₁ t - θ₂ t)
  have hψ : ∀ t, H (1,t) = (‖H (1,t)‖ : ℂ) * Complex.exp ((ψ t : ℂ) * I) := by
    intro t
    have he : H (1,t) = planarLinear Q * (star (z₁ t) / z₂ t) := by
      simp [H, mul_div_assoc]
    rw [he]
    exact angle_lift_mul_const _ _ hb (planarLinear Q) t
  have hw := winding_eq_of_homotopy H hH hn hl θ ψ hc (by dsimp [ψ]; fun_prop) hθ hψ
  refine ⟨θ, hc, ?_, ?_⟩
  · intro t
    have he : H (0,t) = planarAction P (z₁ t) / z₂ t := by
      change (planarLinear Q * star (z₁ t) +
        (1-(0 : ℝ) : ℂ) * planarAntilinear Q * star (star (z₁ t))) / z₂ t = _
      simp only [Complex.ofReal_zero, sub_zero, one_mul]
      rw [← planarAction_decomposition, hact]
    simpa only [he] using hθ t
  · have he := (div_left_inj₀ (show 2 * Real.pi ≠ 0 by positivity)).mp hw
    dsimp [ψ] at he
    linarith

/-- Positive determinant preserves the angle increment of every closed loop. -/
theorem winding_positive_planar (P : Matrix (Fin 2) (Fin 2) ℝ) (hP : 0 < P.det)
    (γ : unitInterval → ℂ) (hγ : Continuous γ) (hne : ∀ t, γ t ≠ 0)
    (hl : γ 0 = γ 1) (θ : unitInterval → ℝ) (hc : Continuous θ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) :
    ∃ ψ : unitInterval → ℝ, Continuous ψ ∧
      (∀ t, planarAction P (γ t) = (‖planarAction P (γ t)‖ : ℂ) *
        Complex.exp ((ψ t : ℂ) * I)) ∧ ψ 1 - ψ 0 = θ 1 - θ 0 := by
  let Q := P * !![1,0;0,-1]
  have hQ : Q.det < 0 := by rw [(planar_reflection P).1]; linarith
  have hact : ∀ z : ℂ, planarAction Q (star z) = planarAction P z :=
    (planar_reflection P).2
  obtain ⟨ψ, hψc, hψ, hw⟩ := winding_negative_planar_quotient Q hQ
    (fun t => star (γ t)) (fun _ => 1) (by fun_prop) continuous_const
    (fun t => star_ne_zero.mpr (hne t)) (fun _ => one_ne_zero) 1 (Or.inl rfl)
    (by simp [hl]) (by simp) (fun t => -θ t) (fun _ => 0) (by fun_prop) continuous_const
    (angle_lift_star γ θ hθ) (by intro t; simp)
  refine ⟨ψ, hψc, ?_, ?_⟩
  · intro t
    simpa only [hact, div_one] using hψ t
  · linarith

/-- A nonzero winding meets both horizontal rays at distinct parameters. -/
theorem exists_both_rays_of_angle_increment_ne_zero (γ : unitInterval → ℂ)
    (hγ : Continuous γ) (hne : ∀ t, γ t ≠ 0) (hl : γ 0 = γ 1)
    (θ : unitInterval → ℝ) (hc : Continuous θ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I))
    (hw : θ 1 - θ 0 ≠ 0) :
    ∃ s t, s ≠ t ∧ (γ s).im = 0 ∧ 0 < (γ s).re ∧
      (γ t).im = 0 ∧ (γ t).re < 0 := by
  obtain ⟨t, ht, htr⟩ := exists_negative_ray_of_angle_increment_ne_zero γ hγ hne hl θ hc hθ hw
  have hm := angle_lift_mul_const γ θ hθ (-1)
  obtain ⟨s, hs, hsr⟩ := exists_negative_ray_of_angle_increment_ne_zero
    (fun t => (-1 : ℂ) * γ t) (by fun_prop)
    (fun t => mul_ne_zero (by simp) (hne t)) (by rw [hl])
    (fun t => (-1 : ℂ).arg + θ t) (by fun_prop) hm (by simpa using hw)
  have hsi : (γ s).im = 0 := by simpa using hs
  have hsp : 0 < (γ s).re := by simpa using hsr
  refine ⟨s, t, ?_, hsi, hsp, ht, htr⟩
  intro he
  subst t
  linarith

/-- R26's leading interpolation loop has winding minus the sum of the input
angles. This theorem concerns the leading term of the scaling homotopy. -/
theorem winding_division_leading_eq (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (z₁ z₂ : unitInterval → ℂ) (hc₁ : Continuous z₁) (hc₂ : Continuous z₂)
    (hn₁ : ∀ t, z₁ t ≠ 0) (hn₂ : ∀ t, z₂ t ≠ 0)
    (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (hl₁ : z₁ 1 = (σ : ℂ) * z₁ 0) (hl₂ : z₂ 1 = (σ : ℂ) * z₂ 0)
    (θ₁ θ₂ : unitInterval → ℝ) (hθc₁ : Continuous θ₁) (hθc₂ : Continuous θ₂)
    (hθ₁ : ∀ t, z₁ t = (‖z₁ t‖ : ℂ) * Complex.exp ((θ₁ t : ℂ) * I))
    (hθ₂ : ∀ t, z₂ t = (‖z₂ t‖ : ℂ) * Complex.exp ((θ₂ t : ℂ) * I))
    (k : ℤ) (hk : (θ₁ 1-θ₁ 0)+(θ₂ 1-θ₂ 0) = 2*Real.pi*k) :
    let L := interpolationL2 a c d ((c-a)^2-d^2+b^2) (2*(c-a)*d)
    let γ := fun t => planarAction L (planarAction (cross21 A) (z₁ t) / z₂ t)
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) ∧
      (θ 1-θ 0)/(2*Real.pi) = -(k : ℝ) := by
  let D := cross21 A
  have hD : D.det < 0 := (division_crossBlocks_det_neg a b c d hb hd A hdiv).2
  obtain ⟨θ, hθc, hθ, hw⟩ := winding_negative_planar_quotient D hD z₁ z₂
    hc₁ hc₂ hn₁ hn₂ σ hσ hl₁ hl₂ θ₁ θ₂ hθc₁ hθc₂ hθ₁ hθ₂
  let γ : unitInterval → ℂ := fun t => planarAction D (z₁ t) / z₂ t
  have hγ : Continuous γ := by
    apply Continuous.div _ hc₂ hn₂
    dsimp [planarAction]
    fun_prop
  have hγn : ∀ t, γ t ≠ 0 := by
    intro t
    apply div_ne_zero _ (hn₂ t)
    let Q := D * !![1,0;0,-1]
    have hQ : 0 < Q.det := by rw [(planar_reflection D).1]; linarith
    rw [← (planar_reflection D).2 (z₁ t), planarAction_decomposition]
    simpa using planar_deformation_ne_zero Q hQ 0 (star (z₁ t))
      (star_ne_zero.mpr (hn₁ t))
  have hγl : γ 0 = γ 1 := by
    rcases hσ with hσ | hσ
    · subst σ
      simp [γ, hl₁, hl₂]
    · subst σ
      simp [γ, hl₁, hl₂, planarAction_decomposition]
      ring
  obtain ⟨ψ, hψc, hψ, he⟩ := winding_positive_planar _
    (interpolationL2_orientation a b c d hb hd hne) γ hγ hγn hγl θ hθc hθ
  refine ⟨ψ, hψc, hψ, ?_⟩
  rw [he, hw, hk, neg_div]
  congr 1
  exact mul_div_cancel_left₀ (k : ℝ) (show 2*Real.pi ≠ 0 by positivity)

end Maxrank444.Real.Div443
