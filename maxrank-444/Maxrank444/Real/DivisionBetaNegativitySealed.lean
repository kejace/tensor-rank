module

public import Maxrank444.Real.DivisionBetaNegativityLandmark

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

private theorem sealed_ellipse_ne (a b : ℝ) (hb : 0 < b) (t : unitInterval) :
    spectralEllipse a b t ≠ 0 := by
  intro h
  have hi := congrArg Complex.im h
  have hr := congrArg Complex.re h
  simp only [spectralEllipse, Complex.add_im, Complex.add_re, Complex.mul_im,
    Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    zero_add, add_zero, mul_one, mul_zero, zero_mul, sub_zero] at hi hr
  have hs : Real.sin (2*Real.pi*(t : ℝ)) = 0 := (mul_eq_zero.mp hi).resolve_right hb.ne'
  rw [hs] at hr
  have hh := Real.sin_sq_add_cos_sq (2*Real.pi*(t : ℝ))
  simp_all

private theorem sealed_line (a b c d : ℝ) (u v : ℂ) (t : unitInterval) :
    divisionVector (spectralEllipse a b t*u) (spectralEllipse c d t*v) =
      Real.cos (2*Real.pi*(t : ℝ)) • divisionVector u v +
      Real.sin (2*Real.pi*(t : ℝ)) •
        (spectralBlocks a b c d *ᵥ divisionVector u v) := by
  ext i
  fin_cases i <;>
    simp only [divisionVector, spectralEllipse, spectralBlocks, Matrix.mulVec,
      dotProduct, Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im, Complex.add_re,
      Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Matrix.cons_val_zero, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul] <;> norm_num <;> ring

private theorem sealed_normalized_beta (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (u v : ℂ) (hu : u ≠ 0) (hv : v ≠ 0)
    (hAw : A *ᵥ divisionVector u v = (spectralBlocks a b c d)^2 *ᵥ divisionVector u v) :
    divisionBeta (spectralBlocks a b c d) A (divisionVector u v) < 0 := by
  let M := spectralBlocks a b c d
  let w := divisionVector u v
  have hc := divisionVector_cyclic a b c d hb hd hne u v hu hv
  obtain ⟨θ, hθc, hθ, hθw⟩ := division_spectralEllipse_angle a b hb u
  obtain ⟨ψ, hψc, hψ, hψw⟩ := division_spectralEllipse_angle c d hd v
  obtain ⟨s, t, _, _, _, ht3, ht2⟩ := exists_f3_zeros_of_nonzero_winding
    a b c d hb hd hne A hdiv
    (fun t => spectralEllipse a b t*u) (fun t => spectralEllipse c d t*v)
    (by dsimp [spectralEllipse]; fun_prop) (by dsimp [spectralEllipse]; fun_prop)
    (fun t => mul_ne_zero (sealed_ellipse_ne a b hb t) hu)
    (fun t => mul_ne_zero (sealed_ellipse_ne c d hd t) hv)
    1 (Or.inl rfl) (by simp [spectralEllipse]) (by simp [spectralEllipse])
    θ ψ hθc hψc hθ hψ 2 (by norm_num; linarith) (by norm_num)
  let S := Real.sin (2*Real.pi*(t : ℝ))
  let C := Real.cos (2*Real.pi*(t : ℝ))
  have hline := sealed_line a b c d u v t
  change divisionVector _ _ = C • w + S • (M *ᵥ w) at hline
  rw [hline] at ht3 ht2
  have hcoeff := divisionCoefficients_eq_single_of_normalized M A w hc hAw
  by_cases hS : S = 0
  · have hC : C ≠ 0 := by
      have hh := Real.sin_sq_add_cos_sq (2*Real.pi*(t : ℝ))
      change S^2+C^2 = 1 at hh
      intro hz
      rw [hS, hz] at hh
      norm_num at hh
    simp only [hS, zero_smul, add_zero] at ht2
    rw [divisionCoefficients_smul M A w hc C hC, hcoeff] at ht2
    norm_num at ht2
  · have he : C • w + S • (M *ᵥ w) = S • (M *ᵥ w - (-C/S) • w) := by
      ext i
      simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      field_simp
      ring
    have hct := division_projective_line_cyclic M A hdiv w hc (-C/S)
    rw [he, divisionCoefficients_smul M A _ hct S hS] at ht3 ht2
    have hi := division_projective_line_tail_identity M A w hc hAw (-C/S) hct
    rw [ht3, mul_zero, add_zero] at hi
    rw [divisionBeta_eq_tail_of_normalized M A w hc hAw]
    linarith

private theorem sealed_sqrt_loop (γ : unitInterval → ℂ) (hc : Continuous γ)
    (hn : ∀ t, γ t ≠ 0) (hl : γ 1 = γ 0)
    (θ : unitInterval → ℝ) (hθc : Continuous θ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ)*Complex.exp ((θ t : ℂ)*I))
    (hw : θ 1-θ 0 = 2*Real.pi) :
    ∃ z : unitInterval → ℂ, Continuous z ∧ (∀ t, z t ≠ 0) ∧
      (∀ t, (z t)^2 = γ t) ∧ z 1 = -z 0 ∧
      (∀ t, z t = (‖z t‖ : ℂ)*Complex.exp (((θ t/2 : ℝ) : ℂ)*I)) := by
  let z : unitInterval → ℂ := fun t =>
    (Real.sqrt ‖γ t‖ : ℂ)*Complex.exp (((θ t/2 : ℝ) : ℂ)*I)
  have hzc : Continuous z := by dsimp [z]; fun_prop
  have hzn : ∀ t, z t ≠ 0 := fun t => mul_ne_zero
    (Complex.ofReal_ne_zero.mpr (ne_of_gt (Real.sqrt_pos.mpr (norm_pos_iff.mpr (hn t)))))
    (Complex.exp_ne_zero _)
  have hzsq (t) : (z t)^2 = γ t := by
    rw [hθ t]
    dsimp [z]
    rw [mul_pow, ← Complex.ofReal_pow, Real.sq_sqrt (norm_nonneg _),
      ← Complex.exp_nat_mul]
    congr 2
    push_cast
    ring
  have hzl : z 1 = -z 0 := by
    have he : θ 1/2 = θ 0/2 + Real.pi := by linarith
    dsimp [z]
    rw [hl, he]
    push_cast
    rw [add_mul, Complex.exp_add, Complex.exp_pi_mul_I]
    ring
  refine ⟨z, hzc, hzn, hzsq, hzl, ?_⟩
  intro t
  have hh : ‖z t‖ = Real.sqrt ‖γ t‖ := by
    simp [z, Complex.norm_exp, abs_of_nonneg (Real.sqrt_nonneg _)]
  rw [hh]

private theorem sealed_null (a b c d X Y Z T : ℝ) (hd : d ≠ 0) (u v : ℂ)
    (h : ((Z : ℂ)-(T : ℂ)*I)*v^2 =
      planarAction !![-1,0;(a-c)/d,-b/d] (((X : ℂ)-(Y : ℂ)*I)*u^2)) :
    let w := divisionVector u v
    (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 := by
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp [planarAction, pow_two, Complex.mul_re, Complex.mul_im] at hr hi
  field_simp [hd] at hi
  dsimp
  simp [quadricOmega, spectralBlocks, divisionVector, Matrix.mulVec, dotProduct,
    Fin.sum_univ_succ]
  constructor
  · linear_combination hr
  · linear_combination c*hr - hi

private theorem sealed_circle (t : unitInterval) : spectralEllipse 0 1 t =
    Complex.exp (((2*Real.pi*(t : ℝ) : ℝ) : ℂ)*I) := by
  apply Complex.ext <;>
    simp only [spectralEllipse, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im,
      Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im] <;> ring

private theorem sealed_null_loop (a b c d X Y Z T : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hω₁ : (X : ℂ)-(Y : ℂ)*I ≠ 0) (hω₂ : (Z : ℂ)-(T : ℂ)*I ≠ 0) :
    ∃ z : unitInterval → ℂ, ∃ θ : unitInterval → ℝ,
      Continuous z ∧ Continuous θ ∧ (∀ t, z t ≠ 0) ∧ z 1 = -z 0 ∧
      (∀ t, z t = (‖z t‖ : ℂ)*Complex.exp ((θ t : ℂ)*I)) ∧
      θ 1-θ 0 = Real.pi ∧
      ∀ t : unitInterval, let u := Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I)
        let w := divisionVector u (z t)
        (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 ∧
          (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 := by
  let ω₁ : ℂ := (X : ℂ)-(Y : ℂ)*I
  let ω₂ : ℂ := (Z : ℂ)-(T : ℂ)*I
  let P : Matrix (Fin 2) (Fin 2) ℝ := !![-1,0;(a-c)/d,-b/d]
  let e := fun t => spectralEllipse 0 1 t*ω₁
  have hec : Continuous e := by dsimp [e, spectralEllipse]; fun_prop
  have hen : ∀ t, e t ≠ 0 := fun t =>
    mul_ne_zero (sealed_ellipse_ne 0 1 zero_lt_one t) hω₁
  have hel : e 0 = e 1 := by simp [e, spectralEllipse]
  have hP : 0 < P.det := by
    have he : P.det = b/d := by simp [P, Matrix.det_fin_two]; ring
    rw [he]
    exact div_pos hb hd
  have hPn (t) : planarAction P (e t) ≠ 0 := by
    intro h
    have hr := congrArg Complex.re h
    have hi := congrArg Complex.im h
    simp [P, planarAction] at hr hi
    exact hen t (Complex.ext hr (by rw [hr] at hi; simpa [hd.ne', hb.ne'] using hi))
  obtain ⟨α, hαc, hα, hαw⟩ := division_spectralEllipse_angle 0 1 zero_lt_one ω₁
  obtain ⟨β, hβc, hβ, hβw⟩ := winding_positive_planar P hP e hec hen hel α hαc hα
  let γ := fun t => planarAction P (e t)*ω₂⁻¹
  let ψ := fun t => (ω₂⁻¹).arg+β t
  have hγc : Continuous γ := by dsimp [γ, planarAction]; fun_prop
  have hγn : ∀ t, γ t ≠ 0 := fun t => mul_ne_zero (hPn t) (inv_ne_zero hω₂)
  have hγl : γ 1 = γ 0 := by dsimp [γ]; rw [← hel]
  have hψc : Continuous ψ := by dsimp [ψ]; fun_prop
  have hψ : ∀ t, γ t = (‖γ t‖ : ℂ)*Complex.exp ((ψ t : ℂ)*I) := by
    intro t
    simpa only [mul_comm (ω₂⁻¹)] using
      angle_lift_mul_const (fun t => planarAction P (e t)) β hβ (ω₂⁻¹) t
  have hψw : ψ 1-ψ 0 = 2*Real.pi := by dsimp [ψ]; linarith
  obtain ⟨z, hzc, hzn, hzsq, hzl, hzθ⟩ :=
    sealed_sqrt_loop γ hγc hγn hγl ψ hψc hψ hψw
  refine ⟨z, (fun t => ψ t/2), hzc, by fun_prop, hzn, hzl, hzθ, ?_, ?_⟩
  · dsimp; linarith
  · intro t
    apply sealed_null a b c d X Y Z T hd.ne'
    have heu : (Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I))^2 =
        spectralEllipse 0 1 t := by
      rw [sealed_circle, ← Complex.exp_nat_mul]
      congr 1
      push_cast
      ring
    rw [heu, hzsq]
    change ω₂*(planarAction P (e t)*ω₂⁻¹) = planarAction P (ω₁*spectralEllipse 0 1 t)
    rw [mul_left_comm, mul_inv_cancel₀ hω₂, mul_one, mul_comm ω₁]

private theorem sealed_branches_disjoint (z : unitInterval → ℂ)
    (hn : ∀ t, z t ≠ 0) (hl : z 1 = -z 0) (s t : unitInterval) (r : ℝ) :
    divisionVector (Complex.exp (((Real.pi*(s : ℝ) : ℝ) : ℂ)*I)) (z s) ≠
      r • divisionVector (Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I)) (-z t) := by
  let u := fun q : unitInterval => Complex.exp (((Real.pi*(q : ℝ) : ℝ) : ℂ)*I)
  have huc (q : unitInterval) : ‖u q‖ = 1 := by simp [u, Complex.norm_exp]
  have hui : Function.Injective u := by
    intro p q he
    have him (v : unitInterval) :
        (((Real.pi*(v : ℝ) : ℝ) : ℂ)*I).im = Real.pi*(v : ℝ) := by simp
    have heq := Complex.exp_inj_of_neg_pi_lt_of_le_pi
      (x := (((Real.pi*(p : ℝ) : ℝ) : ℂ)*I))
      (y := (((Real.pi*(q : ℝ) : ℝ) : ℂ)*I))
      (by rw [him]; nlinarith [p.property.1, Real.pi_pos])
      (by rw [him]; nlinarith [p.property.2, Real.pi_pos])
      (by rw [him]; nlinarith [q.property.1, Real.pi_pos])
      (by rw [him]; nlinarith [q.property.2, Real.pi_pos]) he
    have hi := congrArg Complex.im heq
    rw [him, him] at hi
    exact Subtype.ext (mul_left_cancel₀ Real.pi_ne_zero hi)
  intro he
  have hu : u s = (r : ℂ)*u t := by
    apply Complex.ext
    · simpa [divisionVector, u] using congrFun he 0
    · simpa [divisionVector, u] using congrFun he 1
  have hz : z s = -(r : ℂ)*z t := by
    apply Complex.ext
    · simpa [divisionVector] using congrFun he 2
    · simpa [divisionVector] using congrFun he 3
  have hr : |r| = 1 := by
    have hh := congrArg norm hu
    simpa [norm_mul, huc] using hh.symm
  have hr2 : r^2 = (1 : ℝ)^2 := by nlinarith [sq_abs r]
  rcases (sq_eq_sq_iff_eq_or_eq_neg).mp hr2 with hr | hr
  · subst r
    simp only [Complex.ofReal_one, one_mul] at hu
    have hst := hui hu
    subst t
    simp only [Complex.ofReal_one, neg_one_mul] at hz
    exact hn s (by linear_combination (1/2 : ℂ)*hz)
  · subst r
    simp only [Complex.ofReal_neg, Complex.ofReal_one, neg_one_mul] at hu
    simp only [Complex.ofReal_neg, Complex.ofReal_one, neg_neg, one_mul] at hz
    have hs : s = 0 ∨ s = 1 := by
      by_cases hs0 : s = 0
      · exact Or.inl hs0
      by_cases hs1 : s = 1
      · exact Or.inr hs1
      have hs0' : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1
        (Ne.symm (fun h => hs0 (Subtype.ext h)))
      have hs1' : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2
        (fun h => hs1 (Subtype.ext h))
      have hi := congrArg Complex.im hu
      simp only [u, Complex.neg_im, Complex.exp_ofReal_mul_I_im] at hi
      have hp := Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hs0')
        (by nlinarith [Real.pi_pos] : Real.pi*(s : ℝ) < Real.pi)
      have hq := Real.sin_nonneg_of_nonneg_of_le_pi
        (mul_nonneg Real.pi_pos.le t.property.1)
        (by nlinarith [Real.pi_pos, t.property.2] : Real.pi*(t : ℝ) ≤ Real.pi)
      linarith
    rcases hs with hs | hs
    · subst s
      have ht : t = 1 := hui (by
        have hh := congrArg Neg.neg hu
        simpa [u, Complex.exp_pi_mul_I] using hh.symm)
      subst t
      rw [hl] at hz
      exact hn 0 (by linear_combination (1/2 : ℂ)*hz)
    · subst s
      have ht : t = 0 := hui (by
        have hh := congrArg Neg.neg hu
        simpa [u, Complex.exp_pi_mul_I] using hh.symm)
      subst t
      rw [hl] at hz
      exact hn 0 (by linear_combination -(1/2 : ℂ)*hz)

/-- R26 Theorem 2: beta is strictly negative at every cyclic last-coefficient zero. -/
public theorem division_beta_neg_of_f3_zero (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0) :
    divisionBeta (spectralBlocks a b c d) A w < 0 := by
  let M := spectralBlocks a b c d
  let u : ℂ := ⟨w 0, w 1⟩
  let v : ℂ := ⟨w 2, w 3⟩
  have hw : divisionVector u v = w := by ext i; fin_cases i <;> rfl
  have hu : u ≠ 0 := by
    intro h
    have hr := congrArg Complex.re h
    have hi := congrArg Complex.im h
    simp only [u, Complex.zero_re, Complex.zero_im] at hr hi
    apply hc
    simp [spectral_realKrylov_det, hr, hi]
  have hv : v ≠ 0 := by
    intro h
    have hr := congrArg Complex.re h
    have hi := congrArg Complex.im h
    simp only [v, Complex.zero_re, Complex.zero_im] at hr hi
    apply hc
    simp [spectral_realKrylov_det, hr, hi]
  have h2 := division_p2_ne_zero_of_f3_zero M A hdiv w hc h3
  have hB := normalizedDivisionGenerator_division M A hdiv w hc h3
  have hBw := normalizedDivisionGenerator_apply M A w hc h3 h2
  have hn := sealed_normalized_beta a b c d hb hd hne
    (normalizedDivisionGenerator M A w) hB u v hu hv (by simpa only [hw] using hBw)
  rw [hw, normalizedDivisionGenerator_beta M A w hc h3] at hn
  exact neg_of_mul_neg_right hn (sq_nonneg _)

/-- At a cyclic f3 zero, nonzero U gives strictly negative eta. -/
public theorem division_eta_neg_of_f3_zero_U_ne_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (Ω A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) (w x : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (hU : uFactor (spectralBlocks a b c d) Ω w x ≠ 0) :
    etaInfinity (spectralBlocks a b c d) Ω A w x < 0 := by
  exact division_eta_neg_of_beta_neg _ Ω A w x hc h0 h1 hx h3 hU
    (division_beta_neg_of_f3_zero a b c d hb hd hne A hdiv w hc h3)

/-- R26 Theorem 1.5: each square-root branch of the real null curve
has two projectively distinct last-coefficient zeros, with opposite p2 signs. -/
public theorem exists_f3_zeros_on_null_curve (a b c d X Y Z T : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (hω₁ : (X : ℂ)-(Y : ℂ)*I ≠ 0) (hω₂ : (Z : ℂ)-(T : ℂ)*I ≠ 0)
    (A : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) :
    ∃ z : unitInterval → ℂ, Continuous z ∧ (∀ t, z t ≠ 0) ∧ z 1 = -z 0 ∧
      (∀ s t : unitInterval, ∀ r : ℝ,
        divisionVector (Complex.exp (((Real.pi*(s : ℝ) : ℝ) : ℂ)*I)) (z s) ≠
          r • divisionVector (Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I)) (-z t)) ∧
      ∀ σ : ℝ, σ = 1 ∨ σ = -1 →
        let w := fun t : unitInterval => divisionVector
          (Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I)) ((σ : ℂ)*z t)
        (∀ t, (realKrylov (spectralBlocks a b c d) (w t)).det ≠ 0 ∧
          (quadricOmega X Y Z T *ᵥ w t) ⬝ᵥ w t = 0 ∧
          (quadricOmega X Y Z T *ᵥ w t) ⬝ᵥ (spectralBlocks a b c d *ᵥ w t) = 0) ∧
        ∃ s t : unitInterval,
          (∀ r : ℝ, r ≠ 0 → w s ≠ r • w t) ∧
          divisionCoefficients (spectralBlocks a b c d) A (w s) 3 = 0 ∧
          0 < divisionCoefficients (spectralBlocks a b c d) A (w s) 2 ∧
          divisionCoefficients (spectralBlocks a b c d) A (w t) 3 = 0 ∧
          divisionCoefficients (spectralBlocks a b c d) A (w t) 2 < 0 := by
  obtain ⟨z, θ, hzc, hθc, hzn, hzl, hzθ, hθw, hnul⟩ :=
    sealed_null_loop a b c d X Y Z T hb hd hω₁ hω₂
  refine ⟨z, hzc, hzn, hzl, sealed_branches_disjoint z hzn hzl, ?_⟩
  intro σ hσ
  have hσn : σ ≠ 0 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  let u := fun t : unitInterval => Complex.exp (((Real.pi*(t : ℝ) : ℝ) : ℂ)*I)
  let v := fun t : unitInterval => (σ : ℂ)*z t
  let w := fun t => divisionVector (u t) (v t)
  have hcn (t) : (realKrylov (spectralBlocks a b c d) (w t)).det ≠ 0 :=
    divisionVector_cyclic a b c d hb hd hne _ _ (Complex.exp_ne_zero _)
      (mul_ne_zero (Complex.ofReal_ne_zero.mpr hσn) (hzn t))
  refine ⟨?_, ?_⟩
  · intro t
    refine ⟨hcn t, ?_⟩
    rcases hσ with h | h <;> subst σ
    · simpa using hnul t
    · have hh := hnul t
      simp [divisionVector, quadricOmega, spectralBlocks, Matrix.mulVec, dotProduct,
        Fin.sum_univ_succ] at hh ⊢
      ring_nf at hh ⊢
      exact hh
  · obtain ⟨s, t, _, hs3, hs2, ht3, ht2⟩ := exists_f3_zeros_of_nonzero_winding
      a b c d hb hd hne A hdiv u v (by dsimp [u]; fun_prop) (by dsimp [v]; fun_prop)
      (fun t => Complex.exp_ne_zero _) (fun t => mul_ne_zero
        (Complex.ofReal_ne_zero.mpr hσn) (hzn t))
      (-1) (Or.inr rfl) (by simp [u, Complex.exp_pi_mul_I])
      (by simp [v, hzl]) (fun t => Real.pi*(t : ℝ))
      (fun t => (σ : ℂ).arg+θ t) (by fun_prop) (by fun_prop)
      (by intro t; simp [u, Complex.norm_exp])
      (angle_lift_mul_const z θ hzθ (σ : ℂ))
      1 (by norm_num; linarith) one_ne_zero
    refine ⟨s, t, ?_, hs3, hs2, ht3, ht2⟩
    intro r hr he
    have hh := congrArg (fun q => divisionCoefficients (spectralBlocks a b c d) A q 2) he
    rw [divisionCoefficients_smul _ A _ (hcn t) r hr] at hh
    change divisionCoefficients _ A (w s) 2 = divisionCoefficients _ A (w t) 2 at hh
    linarith

/-- A nowhere-zero U field on the null curve supplies a strict negative eta witness. -/
public theorem exists_neg_eta_of_nowhere_zero_U (a b c d X Y Z T : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (hω₁ : (X : ℂ)-(Y : ℂ)*I ≠ 0) (hω₂ : (Z : ℂ)-(T : ℂ)*I ≠ 0)
    (A : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (x : Vec → Vec)
    (hx : ∀ w, (realKrylov (spectralBlocks a b c d) w).det ≠ 0 →
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 →
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 →
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ x w = 0 ∧
        uFactor (spectralBlocks a b c d) (quadricOmega X Y Z T) w (x w) ≠ 0) :
    ∃ w : Vec, (realKrylov (spectralBlocks a b c d) w).det ≠ 0 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      etaInfinity (spectralBlocks a b c d) (quadricOmega X Y Z T) A w (x w) < 0 := by
  obtain ⟨z, _, _, _, _, hz⟩ := exists_f3_zeros_on_null_curve
    a b c d X Y Z T hb hd hne hω₁ hω₂ A hdiv
  obtain ⟨hn, s, _, _, hs3, _, _, _⟩ := hz 1 (Or.inl rfl)
  obtain ⟨hc, h0, h1⟩ := hn s
  obtain ⟨hxx, hU⟩ := hx _ hc h0 h1
  exact ⟨_, hc, h0, h1, division_eta_neg_of_f3_zero_U_ne_zero
    a b c d hb hd hne _ A hdiv _ _ hc h0 h1 hxx hs3 hU⟩

end Maxrank444.Real.Div443
