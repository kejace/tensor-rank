module

public import Maxrank444.Real.DoubleJordanAbsorptionRank8
import Maxrank444.Real.FourSliceRealAbsorptionFinal
import Mathlib.Tactic

/-!
Additional assembly lemmas for double-Jordan absorption. These results establish
polynomial factorization and the cyclic interpolation identities at zero
feedback. The implication from H1--H6 to the required frame is not asserted.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter
open scoped Topology

public theorem residual_cubic_monic_degree (T : Matrix (Fin 4) (Fin 4) ℝ) (hdet : T.det = 0) :
    (T.charpoly / X).Monic ∧ (T.charpoly / X).natDegree = 3 := by
  have h0 : T.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hz : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by
      ext i j
      simp [Matrix.scalar_apply]
    rw [hz, Matrix.det_neg, hdet, mul_zero]
  have he : T.charpoly = X * (T.charpoly / X) :=
    (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero
      (Polynomial.X_dvd_iff.mpr h0)).symm
  have hn : T.charpoly / X ≠ 0 := by
    intro hz
    rw [hz, mul_zero] at he
    exact (Matrix.charpoly_monic T).ne_zero he
  constructor
  · have hc := congrArg Polynomial.leadingCoeff he
    rw [(Matrix.charpoly_monic T).leadingCoeff, Polynomial.leadingCoeff_mul,
      Polynomial.leadingCoeff_X, one_mul] at hc
    exact hc.symm
  · have hd := congrArg Polynomial.natDegree he
    rw [Matrix.charpoly_natDegree_eq_dim, Polynomial.natDegree_mul
      Polynomial.X_ne_zero hn, Polynomial.natDegree_X] at hd
    simp only [Fintype.card_fin] at hd
    omega

public theorem residual_cubic_eval (T : Matrix (Fin 4) (Fin 4) ℝ) (hdet : T.det = 0)
    (x : ℝ) (hx : x ≠ 0) :
    (T.charpoly / X).eval x = (Matrix.scalar (Fin 4) x - T).det / x := by
  have h0 : T.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hz : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by
      ext i j
      simp [Matrix.scalar_apply]
    rw [hz, Matrix.det_neg, hdet, mul_zero]
  have he : T.charpoly = X * (T.charpoly / X) :=
    (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero
      (Polynomial.X_dvd_iff.mpr h0)).symm
  have hh := congrArg (fun p : Polynomial ℝ => p.eval x) he
  simp only [Polynomial.eval_mul, Polynomial.eval_X, Matrix.eval_charpoly] at hh
  exact (eq_div_iff hx).mpr (by linarith)

public theorem cubic_factor_of_roots (p : Polynomial ℝ) (hm : p.Monic)
    (hd : p.natDegree = 3) (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (h₀ : p.eval r₀ = 0) (h₁ : p.eval r₁ = 0) (h₂ : p.eval r₂ = 0) :
    p = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  classical
  let r : Fin 3 → ℝ := ![r₀, r₁, r₂]
  have hi : Function.Injective r := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [r] <;> linarith
  have he : ∀ i, p.eval (r i) = 0 := by
    intro i
    fin_cases i <;> assumption
  have hs := (FourSlice.cubic_split_separable_of_three_roots p hd hm.ne_zero r hi he).1
  have hr : p.roots = (Finset.univ.image r).val := by
    apply Polynomial.roots_eq_of_natDegree_le_card_of_ne_zero _ _ hm.ne_zero
    · intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
      exact he i
    · simp [Finset.card_image_of_injective _ hi, hd]
  rw [hs.eq_prod_roots_of_monic hm, hr]
  simp [r, Fin.univ_succ, Finset.image_insert, Finset.image_singleton,
    h01.ne, h12.ne, (h01.trans h12).ne, mul_assoc]


/-- The scalar root-opening result yields the exact factorization required by
absorption when the coefficients describe the actual residual cubic. -/
public theorem eventually_residual_factorization
    (T : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (b c e : ℝ → ℝ)
    (hdet : ∀ h, (T h).det = 0)
    (hpoly : ∀ h, (T h).charpoly / X = X^3 + C (b h)*X^2 + C (c h)*X + C (e h))
    (hb : ContinuousAt b 0) (hc : ContinuousAt c 0) (he : ContinuousAt e 0)
    (hdisc : 0 < cubicDiscriminant (b 0) (c 0) (e 0)) (he0 : e 0 ≠ 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), ∃ x y z : ℝ, x < y ∧ y < z ∧
      (T h).charpoly / X = (X-C x)*(X-C y)*(X-C z) := by
  filter_upwards [eventually_three_residual_roots b c e hb hc he hdisc he0] with h hh
  obtain ⟨_, x, y, z, hxy, hyz, hx, hy, hz⟩ := hh
  have hm := residual_cubic_monic_degree (T h) (hdet h)
  refine ⟨x, y, z, hxy, hyz, cubic_factor_of_roots _ hm.1 hm.2 x y z hxy hyz ?_ ?_ ?_⟩
  all_goals simp only [hpoly, eval_add, eval_pow, eval_mul, eval_C, eval_X]
  · exact hx
  · exact hy
  · exact hz

/-- Ordered feedback roots provide the injective four-tuple used in the
spectral bridge. -/
public theorem eventually_injective_feedback_roots (d : ℝ) (hd : 0 < d) (q : ℝ[X])
    (hm : q.eval (-Real.sqrt d) < 0) (hp : q.eval (Real.sqrt d) < 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), 0 < h → ∃ mu : Fin 4 → ℝ,
      Function.Injective mu ∧ ∀ i, (feedbackPolynomial d h q).eval (mu i) = 0 := by
  filter_upwards [eventually_four_feedback_roots d hd q hm hp] with h hh
  intro hhpos
  obtain ⟨a, b, c, f, ha, hb, hb0, hc0, hc, hf, hza, hzb, hzc, hzf⟩ := hh hhpos
  refine ⟨![a,b,c,f], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all <;> linarith
  · intro i
    fin_cases i <;> assumption

/-- A square-zero cyclic change has determinant one. -/
public theorem cyclicChange_det (L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L * L = 0) (s : ℝ) : (cyclicChange L s).det = 1 := by
  have hn : IsNilpotent ((-s) • L) := ⟨2, by
    simp [pow_two, hL]⟩
  have hh := Matrix.isNilpotent_charpoly_sub_pow_of_isNilpotent hn
  rw [isNilpotent_iff_eq_zero, sub_eq_zero] at hh
  have he := congrArg (fun p : ℝ[X] => p.eval 1) hh
  simpa [Matrix.eval_charpoly, cyclicChange, Matrix.scalar, sub_eq_add_neg] using he

/-- Cyclicity is unchanged by the unipotent commuting change. -/
public theorem cyclicChange_krylov_det (M L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L * L = 0) (hcomm : L*M = M*L) (v : Fin 4 → ℝ) (s : ℝ) :
    (Div443.realKrylov M (cyclicChange L s *ᵥ v)).det =
      (Div443.realKrylov M v).det := by
  have hc : cyclicChange L s * M = M * cyclicChange L s := by
    simp [cyclicChange, Matrix.add_mul, Matrix.mul_add, hcomm]
  rw [← Div443.realKrylov_intertwine M _ v hc, Matrix.det_mul,
    cyclicChange_det L hL s, one_mul]

/-- The zero-feedback interpolant from the changed generator to v is the
inverse cyclic change. -/
public theorem cyclicChange_interpolant (M L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L*L = 0) (hc : L*M = M*L) (v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) (s : ℝ) :
    Div443.krylovOperator M (cyclicChange L s *ᵥ v) v = cyclicChange L (-s) := by
  apply (Div443.krylovOperator_unique M _ _ _
    (by rw [cyclicChange_krylov_det M L hL hc v s]; exact hv) ?_ ?_).symm
  · simp [cyclicChange, Matrix.add_mul, Matrix.mul_add, hc]
  · rw [Matrix.mulVec_mulVec]
    have hi := cyclicChange_inverse L hL (-s)
    simpa using congrArg (fun C => C *ᵥ v) hi

/-- At zero feedback the interpolant for Av is p(M)c_s inverse. -/
public theorem cyclicChange_interpolant_image (M A L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L*L = 0) (hc : L*M = M*L) (v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) (s : ℝ) :
    Div443.krylovOperator M (cyclicChange L s *ᵥ v) (A *ᵥ v) =
      cyclicChange L (-s) * Div443.krylovOperator M v (A *ᵥ v) := by
  have hcs : cyclicChange L (-s)*M = M*cyclicChange L (-s) := by
    simp [cyclicChange, Matrix.add_mul, Matrix.mul_add, hc]
  have hpc := (Div443.krylovOperator_commutes M M v (A *ᵥ v) rfl).symm
  apply (Div443.krylovOperator_unique M _ _ _
    (by rw [cyclicChange_krylov_det M L hL hc v s]; exact hv) ?_ ?_).symm
  · calc
      _ = cyclicChange L (-s) * (M * Div443.krylovOperator M v (A *ᵥ v)) := by
        rw [Matrix.mul_assoc, hpc]
      _ = _ := by rw [← Matrix.mul_assoc, hcs, Matrix.mul_assoc]
  · have hcp := Div443.krylovOperator_commutes M (cyclicChange L (-s)) v (A *ᵥ v) hcs
    rw [hcp, ← Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
    have hi : cyclicChange L (-s) * cyclicChange L s = 1 := by
      simpa using cyclicChange_inverse L hL (-s)
    simp only [Matrix.mulVec_mulVec]
    rw [Matrix.mul_assoc, hi, Matrix.mul_one]
    exact Div443.krylovOperator_apply M v (A *ᵥ v) hv

/-- The actual polynomial-sum residual at zero feedback equals B-sLB. -/
public theorem zero_feedback_residual (M A L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L*L = 0) (hc : L*M = M*L) (v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) (s : ℝ) :
    Div443.krylovOperator M (cyclicChange L s *ᵥ v) v * A -
      Div443.krylovOperator M (cyclicChange L s *ᵥ v) (A *ᵥ v) =
    interpolationResidual M A v - s • (L * interpolationResidual M A v) := by
  rw [cyclicChange_interpolant M L hL hc v hv s,
    cyclicChange_interpolant_image M A L hL hc v hv s,
    ← Matrix.mul_sub, ← interpolationResidual, cyclicChange_residual]

/-- Six upper entries of a skew form. -/
public def skewCoordinates (p q r s t z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,p,q,r; -p,0,s,t; -q,-s,0,z; -r,-t,-z,0]

/-- A kernel chart using the nonzero pivot K01. -/
public def kernelChart (p q r s t y z : ℝ) : Fin 4 → ℝ :=
  ![(s*y+t*z)/p, -(q*y+r*z)/p, y, z]

public theorem kernelChart_apply (p q r s t z y1 y2 : ℝ) (hp : p ≠ 0)
    (hpf : p*z-q*t+r*s = 0) :
    skewCoordinates p q r s t z *ᵥ kernelChart p q r s t y1 y2 = 0 := by
  ext i
  fin_cases i <;>
    simp [skewCoordinates, kernelChart, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  all_goals field_simp [hp]
  all_goals first | (solve | ring) | (solve | linear_combination y2*hpf) |
    (solve | linear_combination (-y1)*hpf)

/-- Subtracting a multiple of the normalized kernel vector places any
vector in the prescribed hyperplane. -/
public def projectToHyperplane (ell v x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  x - ((ell ⬝ᵥ x)/(ell ⬝ᵥ v)) • v

public theorem projectToHyperplane_pairing (ell v x : Fin 4 → ℝ)
    (hs : ell ⬝ᵥ v ≠ 0) : ell ⬝ᵥ projectToHyperplane ell v x = 0 := by
  simp [projectToHyperplane, dotProduct_sub, dotProduct_smul, hs]

public theorem projectToHyperplane_kernel (K : Matrix (Fin 4) (Fin 4) ℝ)
    (ell v x : Fin 4 → ℝ) (hv : K *ᵥ v = 0) (hx : K *ᵥ x = 0) :
    K *ᵥ projectToHyperplane ell v x = 0 := by
  simp only [projectToHyperplane, Matrix.mulVec_sub, Matrix.mulVec_smul, hx, hv,
    smul_zero, sub_self]

set_option backward.isDefEq.respectTransparency false in
/-- Kernel-chart vectors complete the fixed first two coordinate vectors
to a frame of determinant one. -/
public theorem kernelChart_frame_det (p q r s t y : ℝ) :
    Matrix.det (![kernelChart p q r s t 1 y, kernelChart p q r s t 0 1,
      ![1,0,0,0], ![0,1,0,0]] : Matrix (Fin 4) (Fin 4) ℝ) = 1 := by
  rw [Matrix.det_succ_row_zero (n := 3)]
  simp [kernelChart, Matrix.det_fin_three, Matrix.submatrix_apply,
    Fin.sum_univ_succ, Fin.succAbove]

set_option backward.isDefEq.respectTransparency false in
/-- Projection along the first frame vector does not alter the determinant. -/
public theorem projected_frame_det (ell v k a b : Fin 4 → ℝ) :
    Matrix.det (![v, projectToHyperplane ell v k, projectToHyperplane ell v a,
      projectToHyperplane ell v b] : Matrix (Fin 4) (Fin 4) ℝ) =
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) := by
  simp only [Matrix.det_succ_row_zero (n := 3)]
  simp [projectToHyperplane, Matrix.det_fin_three, Fin.sum_univ_succ,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- Skewness and a kernel vector make projection invisible to pairings. -/
public theorem projected_skew_pairing (K : Matrix (Fin 4) (Fin 4) ℝ)
    (ell v a b : Fin 4 → ℝ) (hK : K.transpose = -K) (hv : K *ᵥ v = 0) :
    projectToHyperplane ell v a ⬝ᵥ (K *ᵥ projectToHyperplane ell v b) =
      a ⬝ᵥ (K *ᵥ b) := by
  have hl : v ᵥ* K = 0 := by
    rw [← Matrix.mulVec_transpose, hK, Matrix.neg_mulVec, hv, neg_zero]
  simp only [projectToHyperplane, Matrix.mulVec_sub, Matrix.mulVec_smul, hv,
    smul_zero, sub_zero, sub_dotProduct, smul_dotProduct]
  have hz : v ⬝ᵥ (K *ᵥ b) = 0 := by
    rw [Matrix.dotProduct_mulVec, hl, zero_dotProduct]
  rw [hz, smul_zero, sub_zero]

/-- Explicit complementary frame for a rank-two skew form on its K01 chart.
The hyperplane functional may be isotropic on other vectors. -/
public theorem kernelChart_complement (p q r s t z y : ℝ) (ell : Fin 4 → ℝ)
    (hp : p ≠ 0) (hpf : p*z-q*t+r*s = 0)
    (hs : ell ⬝ᵥ kernelChart p q r s t 1 y ≠ 0) :
    let K := skewCoordinates p q r s t z
    let v := kernelChart p q r s t 1 y
    ∃ k a b : Fin 4 → ℝ,
      K *ᵥ k = 0 ∧ ell ⬝ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) = 1 ∧
      a ⬝ᵥ (K *ᵥ b) ≠ 0 := by
  let K := skewCoordinates p q r s t z
  let v := kernelChart p q r s t 1 y
  let k0 := kernelChart p q r s t 0 1
  let a0 : Fin 4 → ℝ := ![1,0,0,0]
  let b0 : Fin 4 → ℝ := ![0,1,0,0]
  have hv : K *ᵥ v = 0 := kernelChart_apply p q r s t z 1 y hp hpf
  have hk : K *ᵥ k0 = 0 := kernelChart_apply p q r s t z 0 1 hp hpf
  have hK : K.transpose = -K := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [K, skewCoordinates]
  refine ⟨projectToHyperplane ell v k0, projectToHyperplane ell v a0,
    projectToHyperplane ell v b0,
    projectToHyperplane_kernel K ell v k0 hv hk,
    projectToHyperplane_pairing ell v k0 hs,
    projectToHyperplane_pairing ell v a0 hs,
    projectToHyperplane_pairing ell v b0 hs, ?_, ?_⟩
  · rw [projected_frame_det]
    exact kernelChart_frame_det p q r s t y
  · rw [projected_skew_pairing K ell v a0 b0 hK hv]
    simpa [a0, b0, K, skewCoordinates, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hp

/-- The explicit Pfaffian polarization scalar on the kernel chart.
This is the transverse pairing used to construct the second kernel vector. -/
public theorem kernelChart_polarization (p q r s t z y P Q R S T Z : ℝ)
    (hp : p ≠ 0) (hpf : p*z-q*t+r*s = 0) :
    kernelChart p q r s t 0 1 ⬝ᵥ
        (skewCoordinates P Q R S T Z *ᵥ kernelChart p q r s t 1 y) =
      -(Div443.pfaffian (skewCoordinates p q r s t z+skewCoordinates P Q R S T Z) -
        Div443.pfaffian (skewCoordinates p q r s t z) -
        Div443.pfaffian (skewCoordinates P Q R S T Z))/p := by
  have hz : z = (q*t-r*s)/p := (eq_div_iff hp).mpr (by linarith)
  rw [hz]
  simp [kernelChart, skewCoordinates, Div443.pfaffian, Matrix.mulVec,
    dotProduct, Fin.sum_univ_four]
  field_simp
  ring

/-- Assembly from eventual matrix data and continuous residual coefficients.
The remaining task for H1--H6 is to construct these matrix and frame data. -/
public theorem hasRankLe_eight_of_eventual_absorption_data
    (M A D Om : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) (hd : 0 < d)
    (q : ℝ[X]) (hm : q.eval (-Real.sqrt d) < 0) (hp : q.eval (Real.sqrt d) < 0)
    (u w k : ℝ → (Fin 4 → ℝ)) (b c e : ℝ → ℝ)
    (hOm : Om.transpose = Om) (hOm0 : Om.det ≠ 0)
    (hM : M.transpose*Om = Om*M)
    (hb : ContinuousAt b 0) (hc : ContinuousAt c 0) (he : ContinuousAt e 0)
    (hdisc : 0 < cubicDiscriminant (b 0) (c 0) (e 0)) (he0 : e 0 ≠ 0)
    (hF : ∀ᶠ h in 𝓝 (0 : ℝ),
      (M-vecMulVec (u h) (Om *ᵥ u h)).charpoly = feedbackPolynomial d h q)
    (hTdet : ∀ h,
      (Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (w h)*A -
       Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (A *ᵥ w h)).det = 0)
    (hTpoly : ∀ h,
      (Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (w h)*A -
       Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (A *ᵥ w h)).charpoly / X =
        X^3+C (b h)*X^2+C (c h)*X+C (e h))
    (hdata : ∀ᶠ h in 𝓝 (0 : ℝ), 0 < h →
      (Div443.realKrylov (M-vecMulVec (u h) (Om *ᵥ u h)) (u h)).det ≠ 0 ∧
      (Div443.realKrylov (M-vecMulVec (u h) (Om *ᵥ u h)) (w h)).det ≠ 0 ∧
      (Om *ᵥ u h) ⬝ᵥ w h = 1 ∧
      (Om*A-A.transpose*Om) *ᵥ w h = 0 ∧
      (Om*A-A.transpose*Om) *ᵥ k h = 0 ∧
      k h ⬝ᵥ ((Om*D-D.transpose*Om) *ᵥ w h) ≠ 0 ∧
      ∃ a b0 : Fin 4 → ℝ, (Om *ᵥ u h) ⬝ᵥ a = 0 ∧
        (Om *ᵥ u h) ⬝ᵥ b0 = 0 ∧
        Matrix.det (![w h,k h,a,b0] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
        a ⬝ᵥ ((Om*A-A.transpose*Om) *ᵥ b0) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
  let T := fun h =>
    Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (w h)*A -
      Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (A *ᵥ w h)
  have hroots := eventually_injective_feedback_roots d hd q hm hp
  have hres := eventually_residual_factorization T b c e hTdet hTpoly hb hc he hdisc he0
  have hall : ∀ᶠ h in 𝓝 (0 : ℝ), 0 < h →
      HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
    filter_upwards [hroots, hres, hF, hdata] with h hr hs hf hdata0
    intro hpos
    obtain ⟨mu, hmu, hmuRoots⟩ := hr hpos
    obtain ⟨hu, hw, hn, hker, hk, ht, hcomp⟩ := hdata0 hpos
    exact hasRankLe_eight_of_root_and_frame_data Om M A D (u h) (w h) (k h) mu
      hOm hOm0 hM hmu (by rw [hf]; exact hmuRoots) hu hw hn hker hk ht hcomp hs
  have hright := hall.filter_mono (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))
  obtain ⟨h, hh, hpos⟩ := (hright.and self_mem_nhdsWithin).exists
  exact hh hpos

end Maxrank444.Real.DoubleJordan
