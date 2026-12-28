module

public import Maxrank444.Real.GeneralSkewOvaloidFactorization
public import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
Real smoothness and coefficient comparison for normalized real quadratic
factors of the general skew determinant. The passage from arbitrary complex
factors to these real coefficient equations is a separate obligation.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.AxisOvaloid

/-- The equations obtained from two normalized real quadratic factors. -/
def GeneralSkewRealFactorData (a b c d : ℝ) (p v : Fin 3 → ℝ)
    (α β : ℝ) : Prop :=
  (∀ i, generalSkewH a b c d p i = α + β - v i ^ 2) ∧
  (∀ i j, i ≠ j → v i * v j = 0) ∧
  (∀ i, generalSkewEll a b c d p i = (β - α) * v i) ∧
  generalSkewC a b c d p = α * β

private theorem axis_coefficient_identity (e f d s r α β : ℝ)
    (he : 0 < e) (hd : 0 < f + d)
    (hr : r ^ 2 = (f - e) * (e + d))
    (hsum : α + β = e * f - e * d - 2 * s ^ 2)
    (hprod : α * β = -e ^ 2 * f * d + (e ^ 2 - f * d) * s ^ 2 + s ^ 4)
    (hell : ((β - α) * r) ^ 2 = 4 * (e ^ 2 + f * d) ^ 2 * s ^ 2) :
    4 * s ^ 2 = (f - e) * (e + d) := by
  have hzero : e ^ 2 * (f + d) ^ 2 * ((f - e) * (e + d) - 4 * s ^ 2) = 0 := by
    calc
      _ = (f - e) * (e + d) *
          ((e * f - e * d - 2 * s ^ 2) ^ 2 -
            4 * (-e ^ 2 * f * d + (e ^ 2 - f * d) * s ^ 2 + s ^ 4)) -
          4 * (e ^ 2 + f * d) ^ 2 * s ^ 2 := by ring
      _ = r ^ 2 * ((α + β) ^ 2 - 4 * (α * β)) -
          ((β - α) * r) ^ 2 := by rw [hr, hsum, hprod, hell]
      _ = 0 := by ring
  have hpos : 0 < e ^ 2 * (f + d) ^ 2 := by positivity
  exact (sub_eq_zero.mp ((mul_eq_zero.mp hzero).resolve_left (ne_of_gt hpos))).symm

private theorem zero_coordinate (a b c d : ℝ) (p v : Fin 3 → ℝ) (α β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h : GeneralSkewRealFactorData a b c d p v α β)
    (i : Fin 3) (hv : v i = 0) : p i = 0 := by
  have hz := h.2.2.1 i
  rw [hv, mul_zero] at hz
  fin_cases i
  · exact (mul_eq_zero.mp hz).resolve_left (by
      change -2 * (a * b + c * d) ≠ 0
      have hp : 0 < a * b + c * d := by positivity
      nlinarith)
  · exact (mul_eq_zero.mp hz).resolve_left (by
      change -2 * (a * c + b * d) ≠ 0
      have hp : 0 < a * c + b * d := by positivity
      nlinarith)
  · exact (mul_eq_zero.mp hz).resolve_left (by
      change 2 * (a * d + b * c) ≠ 0
      positivity)

/-- Real coefficient comparison forces one of the four explicit strata. -/
public theorem generalSkew_realFactorData_imp_locus
    (a b c d : ℝ) (p v : Fin 3 → ℝ) (α β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h : GeneralSkewRealFactorData a b c d p v α β) :
    GeneralSkewReducibleLocus a b c d p := by
  have hz := zero_coordinate a b c d p v α β ha hb hc hd h
  have h0 := h.1 0
  have h1 := h.1 1
  have h2 := h.1 2
  by_cases hv0 : v 0 = 0
  · by_cases hv1 : v 1 = 0
    · by_cases hv2 : v 2 = 0
      · have hp : p = 0 := by
          ext i
          fin_cases i
          · exact hz 0 hv0
          · exact hz 1 hv1
          · exact hz 2 hv2
        have hbc : b = c := by
          simp [generalSkewH, generalSkewNorm, hp, hv0, hv1] at h0 h1
          nlinarith
        have hac : a = c := by
          simp [generalSkewH, generalSkewNorm, hp, hv0, hv2] at h0 h2
          nlinarith
        exact Or.inl ⟨hp, hac.trans hbc.symm, hbc⟩
      · have hp0 := hz 0 hv0
        have hp1 := hz 1 hv1
        have hbc : b = c := by
          simp [generalSkewH, generalSkewNorm, hp0, hp1, hv0, hv1] at h0 h1
          nlinarith
        subst c
        have hr : v 2 ^ 2 = (a - b) * (b + d) := by
          simp [generalSkewH, generalSkewNorm, hp0, hp1, hv0] at h0 h2
          nlinarith [h2]
        have hba : b < a := by
          have hp : 0 < v 2 ^ 2 := sq_pos_of_ne_zero hv2
          nlinarith [mul_pos hb hd]
        have hs : α + β = b * a - b * d - 2 * p 2 ^ 2 := by
          simpa [generalSkewH, generalSkewNorm, hp0, hp1, hv0, mul_comm] using h0.symm
        have hcst : α * β = -b ^ 2 * a * d + (b ^ 2 - a * d) * p 2 ^ 2 + p 2 ^ 4 := by
          have hcst := h.2.2.2
          simp [generalSkewC, generalSkewNorm, hp0, hp1] at hcst
          nlinarith only [hcst]
        have hel : ((β - α) * v 2) ^ 2 = 4 * (b ^ 2 + a * d) ^ 2 * p 2 ^ 2 := by
          have hel := congrArg (fun x : ℝ => x ^ 2) (h.2.2.1 2).symm
          dsimp [generalSkewEll] at hel
          linear_combination hel
        have he := axis_coefficient_identity b a d (p 2) (v 2) α β hb
          (by positivity) hr hs hcst hel
        exact Or.inr (Or.inr (Or.inr ⟨hp0, hp1, rfl, hba, he⟩))
    · have hv2 : v 2 = 0 :=
        (mul_eq_zero.mp (h.2.1 1 2 (by decide))).resolve_left hv1
      have hp0 := hz 0 hv0
      have hp2 := hz 2 hv2
      have hac : a = c := by
        simp [generalSkewH, generalSkewNorm, hp0, hp2, hv0, hv2] at h0 h2
        nlinarith
      subst c
      have hr : v 1 ^ 2 = (b - a) * (a + d) := by
        simp [generalSkewH, generalSkewNorm, hp0, hp2, hv0] at h0 h1
        nlinarith
      have hab : a < b := by
        have hp : 0 < v 1 ^ 2 := sq_pos_of_ne_zero hv1
        nlinarith [mul_pos ha hd]
      have hs : α + β = a * b - a * d - 2 * p 1 ^ 2 := by
        simpa [generalSkewH, generalSkewNorm, hp0, hp2, hv0] using h0.symm
      have hcst : α * β = -a ^ 2 * b * d + (a ^ 2 - b * d) * p 1 ^ 2 + p 1 ^ 4 := by
        have hcst := h.2.2.2
        simp [generalSkewC, generalSkewNorm, hp0, hp2] at hcst
        nlinarith only [hcst]
      have hel : ((β - α) * v 1) ^ 2 = 4 * (a ^ 2 + b * d) ^ 2 * p 1 ^ 2 := by
        have hel := congrArg (fun x : ℝ => x ^ 2) (h.2.2.1 1).symm
        dsimp [generalSkewEll] at hel
        linear_combination hel
      have he := axis_coefficient_identity a b d (p 1) (v 1) α β ha
        (by positivity) hr hs hcst hel
      exact Or.inr (Or.inr (Or.inl ⟨hp0, hp2, rfl, hab, he⟩))
  · have hv1 : v 1 = 0 :=
      (mul_eq_zero.mp (h.2.1 0 1 (by decide))).resolve_left hv0
    have hv2 : v 2 = 0 :=
      (mul_eq_zero.mp (h.2.1 0 2 (by decide))).resolve_left hv0
    have hp1 := hz 1 hv1
    have hp2 := hz 2 hv2
    have hab : a = b := by
      simp [generalSkewH, generalSkewNorm, hp1, hp2, hv1, hv2] at h1 h2
      nlinarith
    subst b
    have hr : v 0 ^ 2 = (c - a) * (a + d) := by
      simp [generalSkewH, generalSkewNorm, hp1, hp2, hv1] at h0 h1
      nlinarith
    have hac : a < c := by
      have hp : 0 < v 0 ^ 2 := sq_pos_of_ne_zero hv0
      nlinarith [mul_pos ha hd]
    have hs : α + β = a * c - a * d - 2 * p 0 ^ 2 := by
      simpa [generalSkewH, generalSkewNorm, hp1, hp2, hv1] using h1.symm
    have hcst : α * β = -a ^ 2 * c * d + (a ^ 2 - c * d) * p 0 ^ 2 + p 0 ^ 4 := by
      have hcst := h.2.2.2
      simp [generalSkewC, generalSkewNorm, hp1, hp2] at hcst
      nlinarith only [hcst]
    have hel : ((β - α) * v 0) ^ 2 = 4 * (a ^ 2 + c * d) ^ 2 * p 0 ^ 2 := by
      have hel := congrArg (fun x : ℝ => x ^ 2) (h.2.2.1 0).symm
      dsimp [generalSkewEll] at hel
      linear_combination hel
    have he := axis_coefficient_identity a c d (p 0) (v 0) α β ha
      (by positivity) hr hs hcst hel
    exact Or.inr (Or.inl ⟨hp1, hp2, rfl, hac, he⟩)

/-- The coefficient equations recover the normalized factorization pointwise. -/
public theorem generalSkew_realFactorData_factorization
    (a b c d : ℝ) (p v : Fin 3 → ℝ) (α β : ℝ)
    (h : GeneralSkewRealFactorData a b c d p v α β)
    (t x y z : ℝ) :
    generalSkewQuartic a b c d p t x y z =
      (x ^ 2 + y ^ 2 + z ^ 2 + t * (v 0 * x + v 1 * y + v 2 * z) + α * t ^ 2) *
      (x ^ 2 + y ^ 2 + z ^ 2 - t * (v 0 * x + v 1 * y + v 2 * z) + β * t ^ 2) := by
  unfold generalSkewQuartic
  rw [h.1 0, h.1 1, h.1 2, h.2.2.1 0, h.2.2.1 1, h.2.2.1 2, h.2.2.2]
  linear_combination (2 * t ^ 2 * x * y) * h.2.1 0 1 (by decide) +
    (2 * t ^ 2 * x * z) * h.2.1 0 2 (by decide) +
    (2 * t ^ 2 * y * z) * h.2.1 1 2 (by decide)

/-- Rank eight follows from the real quadratic coefficient equations. -/
public theorem generalSkew_realFactorData_hasRankLe_eight
    (a b c d : ℝ) (p v : Fin 3 → ℝ) (α β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h : GeneralSkewRealFactorData a b c d p v α β) :
    HasRankLe (generalSkewTensor a b c d p) 8 :=
  generalSkew_locus_hasRankLe_eight a b c d p ha hb hc hd
    (generalSkew_realFactorData_imp_locus a b c d p v α β ha hb hc hd h)

/-- The three spatial partial derivatives of the displayed determinant quartic. -/
def generalSkewSpatialGradient (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i => 4 * (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2) * y i +
    2 * t ^ 2 * generalSkewH a b c d p i * y i +
    t ^ 3 * generalSkewEll a b c d p i

set_option maxHeartbeats 2000000 in
private theorem adjugate_pfaffian (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) :
    let A := generalSkewPencil a b c d p t (y 0) (y 1) (y 2)
    let C := A.adjugate
    (C 0 1 - C 1 0) * (C 2 3 - C 3 2) -
      (C 0 2 - C 2 0) * (C 1 3 - C 3 1) +
      (C 0 3 - C 3 0) * (C 1 2 - C 2 1) =
      4 * A.det * (t ^ 2 * generalSkewNorm p - (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) := by
  dsimp only
  rw [generalSkew_det_formula]
  simp [Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three,
    generalSkewPencil, diagonalPart, leftQuat, quaternionRi, quaternionRj,
    quaternionRk, Matrix.submatrix, Fin.succAbove, generalSkewQuartic,
    generalSkewNorm, generalSkewH, generalSkewEll, generalSkewC]
  ring

set_option maxHeartbeats 2000000 in
private theorem gradient_adjugate (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) :
    let C := (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).adjugate
    generalSkewSpatialGradient a b c d p t y =
      ![C 0 1 - C 1 0 - (C 2 3 - C 3 2),
        C 0 2 - C 2 0 + (C 1 3 - C 3 1),
        C 0 3 - C 3 0 - (C 1 2 - C 2 1)] := by
  dsimp only
  ext i
  fin_cases i <;>
    simp [generalSkewSpatialGradient, Matrix.adjugate_fin_succ_eq_det_submatrix,
      Matrix.det_fin_three, generalSkewPencil, diagonalPart, leftQuat,
      quaternionRi, quaternionRj, quaternionRk, Matrix.submatrix, Fin.succAbove,
      generalSkewH, generalSkewEll, generalSkewNorm] <;> ring

/-- The spatial gradient cannot vanish at a nonzero real determinant zero. -/
public theorem generalSkew_real_zero_grad_ne_zero
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).det = 0) :
    generalSkewSpatialGradient a b c d p t y ≠ 0 := by
  intro hg
  let A := generalSkewPencil a b c d p t (y 0) (y 1) (y 2)
  let C := A.adjugate
  have ht := generalSkew_zero_has_nonzero_t a b c d p t y hn hz
  have hpf := adjugate_pfaffian a b c d p t y
  change (C 0 1 - C 1 0) * (C 2 3 - C 3 2) -
    (C 0 2 - C 2 0) * (C 1 3 - C 3 1) +
    (C 0 3 - C 3 0) * (C 1 2 - C 2 1) = _ at hpf
  rw [hz, mul_zero, zero_mul] at hpf
  have hg0 := congrFun (gradient_adjugate a b c d p t y) 0
  have hg1 := congrFun (gradient_adjugate a b c d p t y) 1
  have hg2 := congrFun (gradient_adjugate a b c d p t y) 2
  rw [hg] at hg0 hg1 hg2
  change 0 = C 0 1 - C 1 0 - (C 2 3 - C 3 2) at hg0
  change 0 = C 0 2 - C 2 0 + (C 1 3 - C 3 1) at hg1
  change 0 = C 0 3 - C 3 0 - (C 1 2 - C 2 1) at hg2
  have hpf' : (C 0 1 - C 1 0) ^ 2 + (C 0 2 - C 2 0) ^ 2 +
      (C 0 3 - C 3 0) ^ 2 = 0 := by
    linear_combination hpf - (C 0 1 - C 1 0) * hg0 -
      (C 0 2 - C 2 0) * hg1 - (C 0 3 - C 3 0) * hg2
  have h03 : C 0 3 = C 3 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 1 - C 1 0), sq_nonneg (C 0 2 - C 2 0)]
  have h02 : C 0 2 = C 2 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 1 - C 1 0), sq_nonneg (C 0 3 - C 3 0)]
  have h01 : C 0 1 = C 1 0 := by
    nlinarith only [hpf', sq_nonneg (C 0 2 - C 2 0), sq_nonneg (C 0 3 - C 3 0)]
  have h13 : C 1 3 = C 3 1 := by linarith only [hg1, h02]
  have h23 : C 2 3 = C 3 2 := by linarith only [hg0, h01]
  have hm := congrArg (fun M : Mat => M 3 3) (Matrix.mul_adjugate A)
  have hl := congrArg (fun M : Mat => M 3 3) (Matrix.adjugate_mul A)
  simp only [Matrix.smul_apply, Matrix.one_apply, ite_true, smul_eq_mul, mul_one] at hm hl
  change (A * C) 3 3 = A.det at hm
  change (C * A) 3 3 = A.det at hl
  change A.det = 0 at hz
  rw [hz] at hm hl
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at hm hl
  rw [h03, h13, h23] at hm
  have heq : -2 * t * d * C 3 3 = 0 := by
    have hrow : ∀ i, A 3 i + A i 3 = if i = 3 then -2 * t * d else 0 := by
      intro i
      fin_cases i <;>
        simp [A, generalSkewPencil, diagonalPart, leftQuat, quaternionRi,
          quaternionRj, quaternionRk] <;> ring
    have hr0 := hrow 0
    have hr1 := hrow 1
    have hr2 := hrow 2
    have hr3 := hrow 3
    norm_num at hr0 hr1 hr2 hr3
    linear_combination hm + hl - C 3 0 * hr0 - C 3 1 * hr1 -
      C 3 2 * hr2 - C 3 3 * hr3
  have hminor : C 3 3 = (generalSkewPositiveBlock a b c d p t (y 0) (y 1) (y 2)).det := by
    change A.adjugate 3 3 = _
    rw [Matrix.adjugate_fin_succ_eq_det_submatrix]
    norm_num
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  have hne := generalSkew_positiveBlock_det_ne_zero a b c d p ha hb hc
    t (y 0) (y 1) (y 2) ht
  rw [← hminor] at hne
  exact (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht) (ne_of_gt hd)) hne) heq

/-- Formal polynomial differentiation gives the displayed spatial gradient. -/
public theorem generalSkewPoly_pderiv_eval (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) (i : Fin 3) :
    MvPolynomial.eval ![(t : ℂ), (y 0 : ℂ), (y 1 : ℂ), (y 2 : ℂ)]
      (MvPolynomial.pderiv i.succ (generalSkewPoly a b c d p)) =
      (generalSkewSpatialGradient a b c d p t y i : ℂ) := by
  have htwo (j : Fin 4) : MvPolynomial.pderiv j (2 : MvPolynomial (Fin 4) ℂ) = 0 :=
    (MvPolynomial.pderiv j).map_natCast 2
  fin_cases i <;>
    simp [generalSkewPoly, generalSkewExpression, htwo,
      generalSkewSpatialGradient, generalSkewH,
      generalSkewEll, generalSkewNorm] <;> ring

/-- Every nonzero real zero has a nonzero spatial polynomial partial derivative. -/
public theorem generalSkew_real_smooth (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).det = 0) :
    ∃ i : Fin 3,
      MvPolynomial.eval ![(t : ℂ), (y 0 : ℂ), (y 1 : ℂ), (y 2 : ℂ)]
        (MvPolynomial.pderiv i.succ (generalSkewPoly a b c d p)) ≠ 0 := by
  have hne := generalSkew_real_zero_grad_ne_zero a b c d p ha hb hc hd t y hn hz
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ⟨i, ?_⟩
  rw [generalSkewPoly_pderiv_eval, ne_eq, Complex.ofReal_eq_zero]
  exact hi

end Maxrank444.Real.AxisOvaloid
