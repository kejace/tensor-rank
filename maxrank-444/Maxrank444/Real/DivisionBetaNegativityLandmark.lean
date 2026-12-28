module

public import Maxrank444.Real.DivisionBetaNegativityFinal
import Mathlib.Topology.Instances.Matrix

/-!
The global quadratic scaling homotopy for the actual inverse-Krylov coefficient map.
Its zero endpoint is the leading interpolation map; every scale is nonvanishing.
The winding formula includes simultaneous antipodal endpoints. Nonzero winding
therefore supplies last-coefficient zeros with opposite penultimate signs.

The projective-line tail identity is also proved in arbitrary cyclic coordinates.
The null-component parametrizations and strict beta/eta sign conclusions remain open.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

/-- Real coordinates of two complex spectral blocks. -/
def divisionVector (z₁ z₂ : ℂ) : Vec := ![z₁.re, z₁.im, z₂.re, z₂.im]

/-- Scale the second spectral block, including scale zero. -/
def divisionScale (ε : ℝ) : Mat := Matrix.diagonal ![1,1,ε,ε]

/-- Scaling a spectral block commutes with every Krylov column. -/
theorem division_krylov_scale (a b c d : ℝ) (z₁ z₂ : ℂ) (ε : ℝ) :
    realKrylov (spectralBlocks a b c d) (divisionVector z₁ ((ε : ℂ)*z₂)) =
      divisionScale ε * realKrylov (spectralBlocks a b c d) (divisionVector z₁ z₂) := by
  have hcomm : Commute (spectralBlocks a b c d) (divisionScale ε) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [spectralBlocks, divisionScale, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring
  have hv : divisionVector z₁ ((ε : ℂ)*z₂) = divisionScale ε *ᵥ divisionVector z₁ z₂ := by
    ext i
    fin_cases i <;> simp [divisionVector, divisionScale, Matrix.mulVec, dotProduct,
      Fin.sum_univ_succ]
  ext i j
  change ((spectralBlocks a b c d)^j.val *ᵥ divisionVector z₁ ((ε : ℂ)*z₂)) i = _
  rw [hv, Matrix.mulVec_mulVec, (hcomm.pow_left j.val).eq]
  rw [← Matrix.mulVec_mulVec]
  rfl

/-- The polynomial numerator after clearing the second-block scale. -/
def divisionHomotopyRhs (A : Mat) (z₁ z₂ : ℂ) (ε : ℝ) : Vec :=
  divisionVector
    ((ε : ℂ)*planarAction (diagonal11 A) z₁ +
      (ε : ℂ)^2*planarAction (cross12 A) z₂)
    (planarAction (cross21 A) z₁ + (ε : ℂ)*planarAction (diagonal22 A) z₂)

/-- Clearing the scale in the image under A is an exact quadratic identity. -/
theorem division_homotopy_rhs (A : Mat) (z₁ z₂ : ℂ) (ε : ℝ) :
    divisionScale ε *ᵥ divisionHomotopyRhs A z₁ z₂ ε =
      ε • (A *ᵥ divisionVector z₁ ((ε : ℂ)*z₂)) := by
  ext i
  fin_cases i <;>
    simp [divisionScale, divisionHomotopyRhs, divisionVector, planarAction,
      diagonal11, diagonal22, cross12, cross21, Matrix.mulVec, dotProduct,
      Fin.sum_univ_succ, pow_two] <;> ring_nf <;> simp

/-- Nonzero complex blocks give an invertible real Krylov matrix. -/
theorem divisionVector_cyclic (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (z₁ z₂ : ℂ) (h₁ : z₁ ≠ 0) (h₂ : z₂ ≠ 0) :
    (realKrylov (spectralBlocks a b c d) (divisionVector z₁ z₂)).det ≠ 0 := by
  apply ne_of_gt
  apply spectral_cyclic_of_blocks_ne_zero a b c d hb hd hne
  · by_contra! h
    exact h₁ (Complex.ext h.1 h.2)
  · by_contra! h
    exact h₂ (Complex.ext h.1 h.2)

/-- The polynomial continuation of the scaled coefficient vector. -/
def divisionHomotopyCoefficients (a b c d : ℝ) (A : Mat) (z₁ z₂ : ℂ) (ε : ℝ) : Vec :=
  (realKrylov (spectralBlocks a b c d) (divisionVector z₁ z₂))⁻¹ *ᵥ
    divisionHomotopyRhs A z₁ z₂ ε

/-- At every nonzero scale the polynomial continuation is the scaled coefficient vector. -/
theorem division_homotopy_coefficients_eq (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A : Mat) (z₁ z₂ : ℂ) (h₁ : z₁ ≠ 0) (h₂ : z₂ ≠ 0)
    (ε : ℝ) (hε : ε ≠ 0) :
    divisionHomotopyCoefficients a b c d A z₁ z₂ ε =
      ε • divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector z₁ ((ε : ℂ)*z₂)) := by
  have hc := divisionVector_cyclic a b c d hb hd hne z₁ z₂ h₁ h₂
  have hcε := divisionVector_cyclic a b c d hb hd hne z₁ ((ε : ℂ)*z₂) h₁
    (mul_ne_zero (Complex.ofReal_ne_zero.mpr hε) h₂)
  apply Matrix.mulVec_injective_of_det_ne_zero hcε
  rw [Matrix.mulVec_smul, divisionCoefficients_reconstruct _ _ _ hcε]
  rw [division_krylov_scale, ← Matrix.mulVec_mulVec]
  simp only [divisionHomotopyCoefficients, Matrix.mulVec_mulVec,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]
  exact division_homotopy_rhs A z₁ z₂ ε

private theorem landmark_planar_mul (P Q : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction (P*Q) z = planarAction P (planarAction Q z) := by
  apply Complex.ext <;>
    simp [planarAction, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

private theorem landmark_planar_one (z : ℂ) : planarAction 1 z = z := by
  apply Complex.ext <;> simp [planarAction]

/-- Coefficients of the first quadratic spectral factor times a real linear polynomial. -/
def divisionInterpolationPolynomial (a b : ℝ) (u : ℂ) : Vec :=
  ![(a^2+b^2)*u.re, -2*a*u.re+(a^2+b^2)*u.im, u.re-2*a*u.im, u.im]

/-- Exact interpolation of a polynomial divisible by the first spectral factor. -/
theorem division_interpolation_polynomial (a b c d : ℝ) (z₁ z₂ u : ℂ) :
    realKrylov (spectralBlocks a b c d) (divisionVector z₁ z₂) *ᵥ
      divisionInterpolationPolynomial a b u =
    divisionVector 0 (z₂ * planarAction
      (interpolationEvaluation c d ((c-a)^2-d^2+b^2) (2*(c-a)*d)) u) := by
  ext i
  fin_cases i <;>
    simp [realKrylov, spectralBlocks, divisionVector, divisionInterpolationPolynomial,
      interpolationEvaluation, planarAction, Matrix.mulVec, dotProduct,
      Fin.sum_univ_succ, pow_succ, Matrix.one_apply, Matrix.mul_apply] <;> ring

/-- The zero-scale endpoint is exactly the leading interpolation loop. -/
theorem division_homotopy_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A : Mat) (z₁ z₂ : ℂ) (h₁ : z₁ ≠ 0) (h₂ : z₂ ≠ 0) :
    let q := divisionHomotopyCoefficients a b c d A z₁ z₂ 0
    (q 2 : ℂ) + (q 3 : ℂ)*I =
      planarAction (interpolationL2 a c d ((c-a)^2-d^2+b^2) (2*(c-a)*d))
        (planarAction (cross21 A) z₁ / z₂) := by
  let E := interpolationEvaluation c d ((c-a)^2-d^2+b^2) (2*(c-a)*d)
  let v := planarAction (cross21 A) z₁ / z₂
  let u := planarAction E⁻¹ v
  have hE : E.det ≠ 0 := by
    dsimp [E]
    rw [interpolationEvaluation_det, spectralDiscriminant_eq]
    exact ne_of_gt (mul_pos hd (spectralDiscriminant_pos a b c d hb hd hne))
  have hu : planarAction E u = v := by
    dsimp [u]
    rw [← landmark_planar_mul, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hE),
      landmark_planar_one]
  have hq : divisionHomotopyCoefficients a b c d A z₁ z₂ 0 =
      divisionInterpolationPolynomial a b u := by
    apply Matrix.mulVec_injective_of_det_ne_zero
      (divisionVector_cyclic a b c d hb hd hne z₁ z₂ h₁ h₂)
    rw [division_interpolation_polynomial]
    simp only [divisionHomotopyCoefficients, Matrix.mulVec_mulVec,
      Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr
        (divisionVector_cyclic a b c d hb hd hne z₁ z₂ h₁ h₂)), Matrix.one_mulVec]
    rw [show interpolationEvaluation c d ((c-a)^2-d^2+b^2) (2*(c-a)*d) = E from rfl,
      hu]
    simp [divisionHomotopyRhs, v, h₂, mul_comm z₂]
  dsimp only
  rw [hq]
  change ((u.re-2*a*u.im : ℝ) : ℂ)+(u.im : ℂ)*I = _
  rw [interpolationL2, landmark_planar_mul]
  change _ = planarAction !![1,-2*a;0,1] u
  apply Complex.ext <;> simp [planarAction]; ring

private theorem landmark_planar_ne_zero (P : Matrix (Fin 2) (Fin 2) ℝ)
    (hP : P.det ≠ 0) (z : ℂ) (hz : z ≠ 0) : planarAction P z ≠ 0 := by
  intro he
  have h := congrArg (planarAction P⁻¹) he
  rw [← landmark_planar_mul, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP),
    landmark_planar_one] at h
  exact hz (by simpa [planarAction] using h)

/-- The two coefficient coordinates as one complex number. -/
def divisionTail (p : Vec) : ℂ := (p 2 : ℂ)+(p 3 : ℂ)*I

/-- The global quadratic homotopy never vanishes, including at scale zero. -/
theorem division_homotopy_ne_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (z₁ z₂ : ℂ) (h₁ : z₁ ≠ 0) (h₂ : z₂ ≠ 0) (ε : ℝ) :
    divisionTail (divisionHomotopyCoefficients a b c d A z₁ z₂ ε) ≠ 0 := by
  by_cases hε : ε = 0
  · subst ε
    rw [divisionTail, division_homotopy_zero a b c d hb hd hne A z₁ z₂ h₁ h₂]
    apply landmark_planar_ne_zero _
      (ne_of_gt (interpolationL2_orientation a b c d hb hd hne))
    exact div_ne_zero (landmark_planar_ne_zero _
      (ne_of_lt (division_crossBlocks_det_neg a b c d hb hd A hdiv).2) z₁ h₁) h₂
  · rw [division_homotopy_coefficients_eq a b c d hb hd hne A z₁ z₂ h₁ h₂ ε hε]
    intro hz
    have hr := congrArg Complex.re hz
    have hi := congrArg Complex.im hz
    simp [divisionTail] at hr hi
    have hc := divisionVector_cyclic a b c d hb hd hne z₁ ((ε : ℂ)*z₂) h₁
      (mul_ne_zero (Complex.ofReal_ne_zero.mpr hε) h₂)
    rcases division_p2_p3_ne_zero _ A hdiv _ hc with h | h
    · exact h (hr.resolve_left hε)
    · exact h (hi.resolve_left hε)

/-- Continuity of the polynomial homotopy on the whole closed parameter square. -/
theorem division_homotopy_continuous (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A : Mat) (z₁ z₂ : unitInterval → ℂ) (hc₁ : Continuous z₁) (hc₂ : Continuous z₂)
    (h₁ : ∀ t, z₁ t ≠ 0) (h₂ : ∀ t, z₂ t ≠ 0) :
    Continuous (fun x : unitInterval × unitInterval =>
      divisionTail (divisionHomotopyCoefficients a b c d A (z₁ x.2) (z₂ x.2) x.1)) := by
  have hK : Continuous (fun t => realKrylov (spectralBlocks a b c d)
      (divisionVector (z₁ t) (z₂ t))) := by
    apply continuous_matrix
    intro i j
    change Continuous (fun t => (((spectralBlocks a b c d)^j.val) *ᵥ
      divisionVector (z₁ t) (z₂ t)) i)
    dsimp [Matrix.mulVec, dotProduct, divisionVector]
    fun_prop
  have hKi : Continuous (fun t => (realKrylov (spectralBlocks a b c d)
      (divisionVector (z₁ t) (z₂ t)))⁻¹) := by
    apply continuous_iff_continuousAt.mpr
    intro t
    apply (continuousAt_matrix_inv _ ?_).comp hK.continuousAt
    simpa only [Ring.inverse_eq_inv'] using continuousAt_inv₀
      (divisionVector_cyclic a b c d hb hd hne (z₁ t) (z₂ t) (h₁ t) (h₂ t))
  have hq : Continuous (fun x : unitInterval × unitInterval =>
      divisionHomotopyCoefficients a b c d A (z₁ x.2) (z₂ x.2) x.1) := by
    apply (hKi.comp continuous_snd).matrix_mulVec
    dsimp [divisionHomotopyRhs, divisionVector, planarAction]
    fun_prop
  dsimp [divisionTail]
  fun_prop

/-- The polynomial continuation is projectively invariant at every scale. -/
theorem division_homotopy_smul (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A : Mat) (z₁ z₂ : ℂ) (h₁ : z₁ ≠ 0) (h₂ : z₂ ≠ 0)
    (r ε : ℝ) (hr : r ≠ 0) :
    divisionHomotopyCoefficients a b c d A ((r : ℂ)*z₁) ((r : ℂ)*z₂) ε =
      divisionHomotopyCoefficients a b c d A z₁ z₂ ε := by
  have hv : divisionVector ((r : ℂ)*z₁) ((r : ℂ)*z₂) =
      r • divisionVector z₁ z₂ := by
    ext i
    fin_cases i <;> simp [divisionVector]
  have hy : divisionHomotopyRhs A ((r : ℂ)*z₁) ((r : ℂ)*z₂) ε =
      r • divisionHomotopyRhs A z₁ z₂ ε := by
    ext i
    fin_cases i <;> simp [divisionHomotopyRhs, divisionVector, planarAction,
      pow_two] <;> ring
  have hc := divisionVector_cyclic a b c d hb hd hne z₁ z₂ h₁ h₂
  have hcr := divisionVector_cyclic a b c d hb hd hne ((r : ℂ)*z₁) ((r : ℂ)*z₂)
    (mul_ne_zero (Complex.ofReal_ne_zero.mpr hr) h₁)
    (mul_ne_zero (Complex.ofReal_ne_zero.mpr hr) h₂)
  apply Matrix.mulVec_injective_of_det_ne_zero hcr
  unfold divisionHomotopyCoefficients
  rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hcr),
    Matrix.one_mulVec, hy, hv, division_realKrylov_smul, Matrix.smul_mulVec,
    Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),
    Matrix.one_mulVec]

/-- Winding transfer through the global nonvanishing quadratic homotopy. -/
theorem winding_division_p2_p3_eq (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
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
    let γ := fun t => divisionTail (divisionCoefficients (spectralBlocks a b c d) A
      (divisionVector (z₁ t) (z₂ t)))
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, γ t = (‖γ t‖ : ℂ)*Complex.exp ((θ t : ℂ)*I)) ∧
      (θ 1-θ 0)/(2*Real.pi) = -(k : ℝ) := by
  let H : unitInterval × unitInterval → ℂ := fun x =>
    divisionTail (divisionHomotopyCoefficients a b c d A (z₁ x.2) (z₂ x.2) x.1)
  have hH : Continuous H :=
    division_homotopy_continuous a b c d hb hd hne A z₁ z₂ hc₁ hc₂ hn₁ hn₂
  have hHn : ∀ x, H x ≠ 0 := fun x =>
    division_homotopy_ne_zero a b c d hb hd hne A hdiv _ _ (hn₁ x.2) (hn₂ x.2) _
  have hσn : σ ≠ 0 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  have hHl : ∀ s, H (s, 0) = H (s, 1) := by
    intro s
    dsimp [H]
    rw [hl₁, hl₂, division_homotopy_smul a b c d hb hd hne A _ _
      (hn₁ 0) (hn₂ 0) σ s hσn]
  have hzero (t : unitInterval) : H (0,t) =
      planarAction (interpolationL2 a c d ((c-a)^2-d^2+b^2) (2*(c-a)*d))
        (planarAction (cross21 A) (z₁ t) / z₂ t) :=
    division_homotopy_zero a b c d hb hd hne A _ _ (hn₁ t) (hn₂ t)
  have hone (t : unitInterval) : H (1,t) =
      divisionTail (divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector (z₁ t) (z₂ t))) := by
    dsimp [H]
    rw [division_homotopy_coefficients_eq a b c d hb hd hne A _ _
      (hn₁ t) (hn₂ t) 1 one_ne_zero]
    simp
  obtain ⟨θ, hc, hθ, hw⟩ := winding_division_leading_eq a b c d hb hd hne A hdiv
    z₁ z₂ hc₁ hc₂ hn₁ hn₂ σ hσ hl₁ hl₂ θ₁ θ₂ hθc₁ hθc₂ hθ₁ hθ₂ k hk
  obtain ⟨ψ, hψc, hψ⟩ := continuous_angle_lift_of_nonvanishing (fun t => H (1,t))
    (hH.comp (continuous_const.prodMk continuous_id)) (fun t => hHn (1,t))
  have hi := winding_eq_of_homotopy H hH hHn hHl θ ψ hc hψc
    (by intro t; rw [hzero]; exact hθ t) hψ
  refine ⟨ψ, hψc, ?_, hi.symm.trans hw⟩
  intro t
  simpa only [hone] using hψ t

private theorem landmark_krylov_shift (M : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (j : Fin 3) :
    ((realKrylov M w)⁻¹ * M * realKrylov M w) *ᵥ Pi.single j.castSucc 1 =
      Pi.single j.succ 1 := by
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.mulVec_single_one]
  change (realKrylov M w)⁻¹ *ᵥ (M *ᵥ ((M^j.val) *ᵥ w)) = _
  rw [Matrix.mulVec_mulVec w M (M^j.val), ← pow_succ']
  exact division_inverse_krylov_column M w hc j.succ

/-- The last Krylov coordinate of multiplication by M is the companion last row. -/
theorem division_krylov_last_row (M : Mat) (w p : Vec)
    (hc : (realKrylov M w).det ≠ 0) :
    ((realKrylov M w)⁻¹ *ᵥ (M *ᵥ (realKrylov M w *ᵥ p))) 3 =
      p 2 + M.trace * p 3 := by
  let C := (realKrylov M w)⁻¹ * M * realKrylov M w
  have h0 := landmark_krylov_shift M w hc 0
  have h1 := landmark_krylov_shift M w hc 1
  have h2 := landmark_krylov_shift M w hc 2
  have hcol0 (i : Fin 4) : C i 0 = (Pi.single 1 1 : Vec) i := by
    have hh := congrFun h0 i
    norm_num [Matrix.mulVec_single_one, Matrix.col_apply, Fin.ext_iff] at hh
    exact hh
  have hcol1 (i : Fin 4) : C i 1 = (Pi.single 2 1 : Vec) i := by
    have hh := congrFun h1 i
    norm_num [Matrix.mulVec_single_one, Matrix.col_apply, Fin.ext_iff] at hh
    exact hh
  have hcol2 (i : Fin 4) : C i 2 = (Pi.single 3 1 : Vec) i := by
    have hh := congrFun h2 i
    norm_num [Matrix.mulVec_single_one, Matrix.col_apply, Fin.ext_iff] at hh
    exact hh
  have ht : C.trace = M.trace := by
    dsimp [C]
    rw [Matrix.trace_mul_cycle, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),
      Matrix.one_mul]
  have h33 : C 3 3 = M.trace := by
    simpa [Matrix.trace, Fin.sum_univ_four, hcol0, hcol1, hcol2] using ht
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
  change (C *ᵥ p) 3 = _
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, hcol0, hcol1, hcol2, h33]

/-- The projective-line tail identity in arbitrary real cyclic coordinates. -/
theorem division_projective_line_tail_identity (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hAw : A *ᵥ w = (M^2) *ᵥ w)
    (t : ℝ) (hct : (realKrylov M (M *ᵥ w-t • w)).det ≠ 0) :
    divisionCoefficients M A (M *ᵥ w-t • w) 2 =
      ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 +
      (t-M.trace)*divisionCoefficients M A (M *ᵥ w-t • w) 3 := by
  let p := divisionCoefficients M A (M *ᵥ w-t • w)
  have hK : realKrylov M (M *ᵥ w-t • w) =
      (M-t • (1 : Mat))*realKrylov M w := by
    have hcomm : (M-t • (1 : Mat))*M = M*(M-t • (1 : Mat)) := by
      noncomm_ring
    have hh := realKrylov_intertwine M (M-t • (1 : Mat)) w hcomm
    simpa [Matrix.sub_mulVec, Matrix.smul_mulVec] using hh.symm
  have he := divisionCoefficients_reconstruct M A (M *ᵥ w-t • w) hct
  change realKrylov M (M *ᵥ w-t • w) *ᵥ p = _ at he
  rw [hK, ← Matrix.mulVec_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec,
    Matrix.one_mulVec, Matrix.mulVec_sub, Matrix.mulVec_smul, hAw] at he
  have hi := congrArg (fun v => ((realKrylov M w)⁻¹ *ᵥ v) 3) he
  simp only [Matrix.mulVec_sub, Matrix.mulVec_smul, Pi.sub_apply, Pi.smul_apply,
    smul_eq_mul] at hi
  rw [division_krylov_last_row M w p hc] at hi
  have hinv : (realKrylov M w)⁻¹ *ᵥ (realKrylov M w *ᵥ p) = p := by
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hc),
      Matrix.one_mulVec]
  have h2 : (realKrylov M w)⁻¹ *ᵥ ((M^2) *ᵥ w) = Pi.single 2 1 :=
    division_inverse_krylov_column M w hc 2
  rw [hinv, h2] at hi
  simp only [Pi.single_eq_of_ne (by decide : (3 : Fin 4) ≠ 2), mul_zero, sub_zero] at hi
  change p 2 = ((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 + (t-M.trace)*p 3
  linarith

/-- Opposite-sign zeros on every cyclic projective loop with nonzero input winding. -/
theorem exists_f3_zeros_of_nonzero_winding (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (z₁ z₂ : unitInterval → ℂ) (hc₁ : Continuous z₁) (hc₂ : Continuous z₂)
    (hn₁ : ∀ t, z₁ t ≠ 0) (hn₂ : ∀ t, z₂ t ≠ 0)
    (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (hl₁ : z₁ 1 = (σ : ℂ) * z₁ 0) (hl₂ : z₂ 1 = (σ : ℂ) * z₂ 0)
    (θ₁ θ₂ : unitInterval → ℝ) (hθc₁ : Continuous θ₁) (hθc₂ : Continuous θ₂)
    (hθ₁ : ∀ t, z₁ t = (‖z₁ t‖ : ℂ) * Complex.exp ((θ₁ t : ℂ) * I))
    (hθ₂ : ∀ t, z₂ t = (‖z₂ t‖ : ℂ) * Complex.exp ((θ₂ t : ℂ) * I))
    (k : ℤ) (hk : (θ₁ 1-θ₁ 0)+(θ₂ 1-θ₂ 0) = 2*Real.pi*k) (hk0 : k ≠ 0) :
    ∃ s t : unitInterval, s ≠ t ∧
      divisionCoefficients (spectralBlocks a b c d) A (divisionVector (z₁ s) (z₂ s)) 3 = 0 ∧
      0 < divisionCoefficients (spectralBlocks a b c d) A (divisionVector (z₁ s) (z₂ s)) 2 ∧
      divisionCoefficients (spectralBlocks a b c d) A (divisionVector (z₁ t) (z₂ t)) 3 = 0 ∧
      divisionCoefficients (spectralBlocks a b c d) A (divisionVector (z₁ t) (z₂ t)) 2 < 0 := by
  let γ := fun t => divisionTail (divisionCoefficients (spectralBlocks a b c d) A
    (divisionVector (z₁ t) (z₂ t)))
  have he (t : unitInterval) :
      divisionHomotopyCoefficients a b c d A (z₁ t) (z₂ t) 1 =
      divisionCoefficients (spectralBlocks a b c d) A (divisionVector (z₁ t) (z₂ t)) := by
    simpa using division_homotopy_coefficients_eq a b c d hb hd hne A _ _
      (hn₁ t) (hn₂ t) 1 one_ne_zero
  have hγc : Continuous γ :=
    ((division_homotopy_continuous a b c d hb hd hne A z₁ z₂ hc₁ hc₂ hn₁ hn₂).comp
      ((continuous_const : Continuous (fun _ : unitInterval => (1 : unitInterval))).prodMk
        continuous_id)).congr (fun t => congrArg divisionTail (he t))
  have hγn : ∀ t, γ t ≠ 0 := by
    intro t
    rw [show γ t = divisionTail (divisionHomotopyCoefficients a b c d A (z₁ t) (z₂ t) 1)
      from (congrArg divisionTail (he t)).symm]
    exact division_homotopy_ne_zero a b c d hb hd hne A hdiv _ _ (hn₁ t) (hn₂ t) 1
  have hσn : σ ≠ 0 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  have hv : divisionVector (z₁ 1) (z₂ 1) = σ • divisionVector (z₁ 0) (z₂ 0) := by
    ext i
    fin_cases i <;> simp [divisionVector, hl₁, hl₂]
  have hγl : γ 0 = γ 1 := by
    dsimp [γ]
    rw [hv, divisionCoefficients_smul _ A _
      (divisionVector_cyclic a b c d hb hd hne _ _ (hn₁ 0) (hn₂ 0)) σ hσn]
  obtain ⟨θ, hc, hθ, hw⟩ := winding_division_p2_p3_eq a b c d hb hd hne A hdiv
    z₁ z₂ hc₁ hc₂ hn₁ hn₂ σ hσ hl₁ hl₂ θ₁ θ₂ hθc₁ hθc₂ hθ₁ hθ₂ k hk
  have hθn : θ 1-θ 0 ≠ 0 := by
    intro hz
    rw [hz, zero_div] at hw
    exact hk0 (Int.cast_eq_zero.mp (show (k : ℝ) = 0 by linarith))
  obtain ⟨s, t, hst, hs, hsp, ht, htn⟩ :=
    exists_both_rays_of_angle_increment_ne_zero γ hγc hγn hγl θ hc hθ hθn
  exact ⟨s, t, hst, by simpa [γ, divisionTail] using hs,
    by simpa [γ, divisionTail] using hsp, by simpa [γ, divisionTail] using ht,
    by simpa [γ, divisionTail] using htn⟩

/-- A positive spectral ellipse has one positive turn, also after complex scaling. -/
theorem division_spectralEllipse_angle (a b : ℝ) (hb : 0 < b) (z : ℂ) :
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, spectralEllipse a b t*z = (‖spectralEllipse a b t*z‖ : ℂ)*
        Complex.exp ((θ t : ℂ)*I)) ∧ θ 1-θ 0 = 2*Real.pi := by
  let e : unitInterval → ℂ := fun t => Complex.exp (((2*Real.pi*(t : ℝ) : ℝ) : ℂ)*I)
  have hec : Continuous e := by dsimp [e]; fun_prop
  have hen : ∀ t, e t ≠ 0 := fun t => Complex.exp_ne_zero _
  have hel : e 0 = e 1 := by simp [e]
  have heθ : ∀ t, e t = (‖e t‖ : ℂ)*Complex.exp (((2*Real.pi*(t : ℝ) : ℝ) : ℂ)*I) := by
    intro t
    simp [e, Complex.norm_exp]
  let P : Matrix (Fin 2) (Fin 2) ℝ := !![1,a;0,b]
  have hP : 0 < P.det := by simpa [P, Matrix.det_fin_two] using hb
  obtain ⟨ψ, hψc, hψ, hw⟩ := winding_positive_planar P hP e hec hen hel
    (fun t => 2*Real.pi*(t : ℝ)) (by fun_prop) heθ
  have he (t : unitInterval) : planarAction P (e t) = spectralEllipse a b t := by
    dsimp only [planarAction, P, e]
    rw [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    apply Complex.ext <;>
      simp only [spectralEllipse, Complex.add_re, Complex.add_im, Complex.mul_re,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im] <;> norm_num <;> ring
  have hψ' : ∀ t, spectralEllipse a b t = (‖spectralEllipse a b t‖ : ℂ)*
      Complex.exp ((ψ t : ℂ)*I) := by simpa only [he] using hψ
  refine ⟨fun t => z.arg+ψ t, by fun_prop, ?_, ?_⟩
  · intro t
    simpa only [mul_comm z] using angle_lift_mul_const _ ψ hψ' z t
  · simpa using hw

end Maxrank444.Real.Div443
