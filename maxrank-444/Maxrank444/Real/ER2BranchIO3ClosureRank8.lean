module

public import Maxrank444.Real.DoubleJordanTheoremT
public import Maxrank444.Real.ER2BranchIO2ClosureRank8

/-!
Scalar and explicit continuation ingredients for Astra R56, Theorem O3.
The matrix transport and the unconditional rank conclusion are not yet established here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O3
open Matrix Polynomial Filter
open scoped Topology

public def chartN (t : ℝ) : ℝ := t^2 + 1
public def e (t : ℝ) : ℝ := t / chartN t
public def g (t : ℝ) : ℝ := (t^2 - 1) / (4 * chartN t)
public def beta (t : ℝ) : ℝ := -(t^2 - 1)^2 / (chartN t)^2
public def h (t : ℝ) : ℝ := beta t * (t^2 - 1) / (8 * t)
public def w (t : ℝ) : ℝ := -(t^2 - 1) / (8 * t)
public def lam (t : ℝ) : ℝ := beta t * chartN t / (8 * t)
public def s0 (t : ℝ) : ℝ := -4 * t * (beta t)^3 * (chartN t)^2
public def u11 (t : ℝ) : ℝ := 1 / (16 * t * beta t * chartN t)
public def x21 (t : ℝ) : ℝ := 64 * t^2 * (t^2 - 1)^2 / (chartN t)^2

public theorem chartN_pos (t : ℝ) : 0 < chartN t := by
  unfold chartN
  positivity

public theorem sq_sub_one_ne (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : t^2 - 1 ≠ 0 := by
  intro hz
  have : (t - 1) * (t + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp this with he | he
  · exact ht1 (by linarith)
  · linarith

public theorem e_pos (t : ℝ) (ht : 0 < t) : 0 < e t := by
  exact div_pos ht (chartN_pos t)

public theorem beta_neg (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : beta t < 0 := by
  exact div_neg_of_neg_of_pos (neg_neg_of_pos (sq_pos_of_ne_zero (sq_sub_one_ne t ht ht1)))
    (sq_pos_of_pos (chartN_pos t))

public theorem h_ne (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : h t ≠ 0 := by
  exact div_ne_zero (mul_ne_zero (beta_neg t ht ht1).ne (sq_sub_one_ne t ht ht1))
    (mul_ne_zero (by norm_num) ht.ne')

public theorem lam_ne (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : lam t ≠ 0 := by
  exact div_ne_zero (mul_ne_zero (beta_neg t ht ht1).ne (chartN_pos t).ne')
    (mul_ne_zero (by norm_num) ht.ne')

public theorem x21_pos (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : 0 < x21 t := by
  exact div_pos (mul_pos (mul_pos (by norm_num) (sq_pos_of_pos ht))
    (sq_pos_of_ne_zero (sq_sub_one_ne t ht ht1))) (sq_pos_of_pos (chartN_pos t))

public theorem s0_pos (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : 0 < s0 t := by
  have hb := beta_neg t ht ht1
  have hb3 : (beta t)^3 < 0 := by nlinarith [sq_pos_of_neg hb]
  exact mul_pos (mul_pos_of_neg_of_neg (by linarith) hb3) (sq_pos_of_pos (chartN_pos t))

public theorem w_identity (t : ℝ) (ht : 0 < t) : h t - 2 * g t * e t = w t := by
  dsimp [h, g, e, w, beta]
  field_simp [ht.ne', (chartN_pos t).ne']
  dsimp [chartN]
  ring

public theorem u11_weight (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    u11 t * (mu * s0 t) = -mu * (beta t)^2 * chartN t / 4 := by
  dsimp [u11, s0]
  field_simp [ht.ne', (beta_neg t ht ht1).ne, (chartN_pos t).ne']
  ring

public def positiveCoefficient (t x : ℝ) : ℝ :=
  (t^2 - 1)^2 * (48 * t^2 * (2 * chartN t * x - t)^2 + (chartN t)^4)

public def constantCoefficient (t x : ℝ) : ℝ :=
  -t^12 + 64*t^10*x^2 + 14*t^10 - 64*t^9*x - 1024*t^8*x^2 + 81*t^8 +
    1088*t^7*x - 2176*t^6*x^2 - 188*t^6 + 1088*t^5*x - 1024*t^4*x^2 +
    81*t^4 - 64*t^3*x + 64*t^2*x^2 + 14*t^2 - 1

public theorem positiveCoefficient_pos (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    0 < positiveCoefficient t x := by
  unfold positiveCoefficient
  have hn : 0 < (chartN t)^4 := pow_pos (chartN_pos t) 4
  have hs : 0 ≤ 48 * t^2 * (2 * chartN t * x - t)^2 := by positivity
  exact mul_pos (sq_pos_of_ne_zero (sq_sub_one_ne t ht ht1)) (by linarith)

public theorem exists_transverse_weight (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    ∃ mu : ℝ, (mu = 1 ∨ mu = 2) ∧
      mu * positiveCoefficient t x + constantCoefficient t x ≠ 0 := by
  by_cases hz : positiveCoefficient t x + constantCoefficient t x = 0
  · refine ⟨2, Or.inr rfl, ?_⟩
    have hp := positiveCoefficient_pos t x ht ht1
    intro he
    linarith
  · exact ⟨1, Or.inl rfl, by simpa using hz⟩

public theorem slope_ne (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu = 1 ∨ mu = 2) : beta t * (2 - mu/2) ≠ 0 := by
  apply mul_ne_zero (beta_neg t ht ht1).ne
  rcases hmu with rfl | rfl <;> norm_num

/-- A point on the required side of zero, with strictly negative shifted coefficient. -/
public theorem exists_good_shift (t eps : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (heps : 0 < eps) :
    ∃ z : ℝ, z ≠ 0 ∧ |z| < eps ∧ z * h t < 0 ∧
      0 < (lam t)^2 - z^2 ∧ 16 * e t * h t * z - 4*z^2 < 0 := by
  let a := min (eps / 2) (|lam t| / 2)
  have ha : 0 < a := lt_min (by linarith) (by
    exact div_pos (abs_pos.mpr (lam_ne t ht ht1)) (by norm_num))
  have hae : a < eps := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hal : a < |lam t| := lt_of_le_of_lt (min_le_right _ _)
    (by have := abs_pos.mpr (lam_ne t ht ht1); linarith)
  have hsq : 0 < (lam t)^2 - a^2 := by
    nlinarith [sq_abs (lam t)]
  have hh := h_ne t ht ht1
  have hep := e_pos t ht
  rcases lt_or_gt_of_ne hh with hh | hh
  · refine ⟨a, ha.ne', by simpa [abs_of_pos ha] using hae, mul_neg_of_pos_of_neg ha hh,
      hsq, ?_⟩
    have : e t * (h t * a) < 0 := mul_neg_of_pos_of_neg hep (mul_neg_of_neg_of_pos hh ha)
    nlinarith [sq_nonneg a]
  · refine ⟨-a, neg_ne_zero.mpr ha.ne', by simpa [abs_neg, abs_of_pos ha] using hae,
      mul_neg_of_neg_of_pos (neg_neg_of_pos ha) hh, by nlinarith, ?_⟩
    have : e t * (h t * (-a)) < 0 := mul_neg_of_pos_of_neg hep
      (mul_neg_of_pos_of_neg hh (neg_neg_of_pos ha))
    nlinarith [sq_nonneg a]

/-- The branch sign is fixed at the original slice. -/
public def rootSign (b : ℝ) : ℝ := if 0 < b then 1 else -1

public theorem rootSign_sq (b : ℝ) : (rootSign b)^2 = 1 := by
  unfold rootSign
  split <;> norm_num

public theorem rootSign_mul_abs (b : ℝ) : rootSign b * |b| = b := by
  unfold rootSign
  split_ifs with hb
  · simp [abs_of_pos hb]
  · simp [abs_of_nonpos (le_of_not_gt hb)]

/-- A quadratic root that remains regular when its leading coefficient vanishes. -/
public def citardauq (a b c s : ℝ) : ℝ :=
  -2*c / (b + s * Real.sqrt (b^2 - 4*a*c))

public theorem citardauq_eq_zero (a b s : ℝ) : citardauq a b 0 s = 0 := by
  simp [citardauq]

public theorem citardauq_solves (a b c s : ℝ) (hs : s^2 = 1)
    (hd : 0 ≤ b^2 - 4*a*c) (hn : b + s * Real.sqrt (b^2 - 4*a*c) ≠ 0) :
    a * (citardauq a b c s)^2 + b * citardauq a b c s + c = 0 := by
  have hr := Real.sq_sqrt hd
  dsimp [citardauq]
  generalize Real.sqrt (b^2 - 4*a*c) = r at *
  have hprod : (s*r)^2 = b^2 - 4*a*c := by
    rw [mul_pow, hs, one_mul, hr]
  field_simp [hn]
  linear_combination c * hprod

public theorem citardauq_denominator_zero (a b s : ℝ) (hb : b ≠ 0)
    (hs : s = rootSign b) : b + s * Real.sqrt (b^2 - 4*a*0) ≠ 0 := by
  rw [hs]
  simp only [mul_zero, sub_zero, Real.sqrt_sq_eq_abs, rootSign_mul_abs]
  intro hz
  apply hb
  linarith

public theorem continuousAt_citardauq {a b c : ℝ → ℝ} {s : ℝ}
    (ha : ContinuousAt a 0) (hb : ContinuousAt b 0) (hc : ContinuousAt c 0)
    (hc0 : c 0 = 0) (hb0 : b 0 ≠ 0) (hs : s = rootSign (b 0)) :
    ContinuousAt (fun z => citardauq (a z) (b z) (c z) s) 0 := by
  apply ContinuousAt.div (continuousAt_const.mul hc)
    (hb.add (continuousAt_const.mul (Real.continuous_sqrt.continuousAt.comp
      ((hb.pow 2).sub ((continuousAt_const.mul ha).mul hc)))))
  change b 0 + s * Real.sqrt ((b 0)^2 - 4*a 0*c 0) ≠ 0
  rw [hc0]
  exact citardauq_denominator_zero _ _ _ hb0 hs

public theorem eventually_citardauq_solves {a b c : ℝ → ℝ}
    (ha : ContinuousAt a 0) (hb : ContinuousAt b 0) (hc : ContinuousAt c 0)
    (hc0 : c 0 = 0) (hb0 : b 0 ≠ 0) :
    ∀ᶠ z in 𝓝 (0 : ℝ),
      a z * (citardauq (a z) (b z) (c z) (rootSign (b 0)))^2 +
        b z * citardauq (a z) (b z) (c z) (rootSign (b 0)) + c z = 0 := by
  have hdisc : ContinuousAt (fun z => (b z)^2 - 4*a z*c z) 0 :=
    (hb.pow 2).sub (((continuousAt_const (y := (4 : ℝ))).mul ha).mul hc)
  have hd0 : 0 < (b 0)^2 - 4*a 0*c 0 := by
    simpa [hc0] using sq_pos_of_ne_zero hb0
  have hd := hdisc.eventually (isOpen_Ioi.mem_nhds hd0)
  have hden : ContinuousAt (fun z => b z + rootSign (b 0) *
      Real.sqrt ((b z)^2 - 4*a z*c z)) 0 :=
    hb.add (continuousAt_const.mul (Real.continuous_sqrt.continuousAt.comp hdisc))
  have hn0 : b 0 + rootSign (b 0) * Real.sqrt ((b 0)^2 - 4*a 0*c 0) ≠ 0 := by
    rw [hc0]
    exact citardauq_denominator_zero _ _ _ hb0 rfl
  have hn := hden.eventually_ne hn0
  filter_upwards [hd, hn] with z hdz hnz
  exact citardauq_solves _ _ _ _ (rootSign_sq _) hdz.le hnz

/-- Companion matrix of `(X^2-d)^2`, in ascending-power coordinates. -/
public def companion (d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,-d^2; 1,0,0,0; 0,1,0,2*d; 0,0,1,0]

/-- Seven moments, extending four prescribed initial values by the recurrence. -/
public def moments (d : ℝ) (m : Fin 4 → ℝ) : Fin 7 → ℝ :=
  ![m 0, m 1, m 2, m 3, 2*d*m 2-d^2*m 0,
    2*d*m 3-d^2*m 1, 2*d*(2*d*m 2-d^2*m 0)-d^2*m 2]

public def hankel (d : ℝ) (m : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => moments d m ⟨i.val+j.val, by omega⟩

public theorem hankel_transpose (d : ℝ) (m : Fin 4 → ℝ) :
    (hankel d m).transpose = hankel d m := by
  ext i j
  simp only [hankel, transpose_apply, Nat.add_comm]

public theorem hankel_symmetrizes (d : ℝ) (m : Fin 4 → ℝ) :
    hankel d m * companion d = (companion d).transpose * hankel d m := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hankel, companion, moments, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Any finite collection of open conditions at zero can be combined with the
one-sided strict shifted inequality. -/
public theorem exists_good_shift_of_eventually (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    {P : ℝ → Prop} (hP : ∀ᶠ z in 𝓝 (0 : ℝ), P z) :
    ∃ z : ℝ, P z ∧ z ≠ 0 ∧ z * h t < 0 ∧
      0 < (lam t)^2-z^2 ∧ 16*e t*h t*z-4*z^2 < 0 := by
  obtain ⟨eps, heps, hball⟩ := Metric.mem_nhds_iff.mp hP
  obtain ⟨z, hz, habs, hside, hd, hc⟩ := exists_good_shift t eps ht ht1 heps
  refine ⟨z, hball ?_, hz, hside, hd, hc⟩
  simpa [Metric.mem_ball, Real.dist_eq] using habs

/-- An explicit local root, including the degenerate linear case at zero. -/
public theorem explicit_quadratic_continuation {a b c : ℝ → ℝ}
    (ha : ContinuousAt a 0) (hb : ContinuousAt b 0) (hc : ContinuousAt c 0)
    (hc0 : c 0 = 0) (hb0 : b 0 ≠ 0) :
    ∃ rho : ℝ → ℝ, ContinuousAt rho 0 ∧ rho 0 = 0 ∧
      ∀ᶠ z in 𝓝 (0 : ℝ), a z*(rho z)^2+b z*rho z+c z = 0 := by
  refine ⟨fun z => citardauq (a z) (b z) (c z) (rootSign (b 0)),
    continuousAt_citardauq ha hb hc hc0 hb0 rfl, ?_,
    eventually_citardauq_solves ha hb hc hc0 hb0⟩
  change citardauq (a 0) (b 0) (c 0) (rootSign (b 0)) = 0
  rw [hc0, citardauq_eq_zero]

public theorem pfaffian_affine (K L : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ) :
    Div443.pfaffian (K+r • L) = Div443.pfaffian L*r^2 +
      (Div443.pfaffian (K+L)-Div443.pfaffian K-Div443.pfaffian L)*r +
      Div443.pfaffian K := by
  simp only [Div443.pfaffian, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

public theorem continuousAt_pfaffian {K : ℝ → Matrix (Fin 4) (Fin 4) ℝ}
    (hK : ContinuousAt K 0) : ContinuousAt (fun z => Div443.pfaffian (K z)) 0 := by
  have hk (i j : Fin 4) : ContinuousAt (fun z => K z i j) 0 :=
    (continuous_apply j).continuousAt.comp ((continuous_apply i).continuousAt.comp hK)
  exact ((hk 0 1).mul (hk 2 3)).sub ((hk 0 2).mul (hk 1 3)) |>.add
    ((hk 0 3).mul (hk 1 2))

/-- The Pfaffian constraint has an explicit continuous solution along an affine
family when the constant coefficient vanishes and the linear coefficient is nonzero. -/
public theorem pfaffian_continuation
    {K L : ℝ → Matrix (Fin 4) (Fin 4) ℝ}
    (hK : ContinuousAt K 0) (hL : ContinuousAt L 0)
    (hzero : Div443.pfaffian (K 0) = 0)
    (hlinear : Div443.pfaffian (K 0+L 0)-Div443.pfaffian (K 0)-
      Div443.pfaffian (L 0) ≠ 0) :
    ∃ rho : ℝ → ℝ, ContinuousAt rho 0 ∧ rho 0 = 0 ∧
      ∀ᶠ z in 𝓝 (0 : ℝ), Div443.pfaffian (K z+rho z • L z) = 0 := by
  obtain ⟨rho, hr, hr0, he⟩ := explicit_quadratic_continuation
    (continuousAt_pfaffian hL)
    (((continuousAt_pfaffian (hK.add hL)).sub (continuousAt_pfaffian hK)).sub
      (continuousAt_pfaffian hL)) (continuousAt_pfaffian hK) hzero hlinear
  refine ⟨rho, hr, hr0, ?_⟩
  filter_upwards [he] with z hz
  rw [pfaffian_affine]
  exact hz

/-- The fixed lower coordinates `(1,2)` make the kernel chart continuous
whenever the first skew pivot is nonzero. -/
public theorem continuousAt_kernel_chart {p q r s t : ℝ → ℝ}
    (hp : ContinuousAt p 0) (hq : ContinuousAt q 0) (hr : ContinuousAt r 0)
    (hs : ContinuousAt s 0) (ht : ContinuousAt t 0) (hp0 : p 0 ≠ 0) :
    ContinuousAt (fun z => DoubleJordan.kernelChart (p z) (q z) (r z) (s z) (t z) 1 2) 0 := by
  apply continuousAt_pi.mpr
  intro i
  fin_cases i
  · exact ((hs.mul continuousAt_const).add (ht.mul continuousAt_const)).div hp hp0
  · exact (((hq.mul continuousAt_const).add (hr.mul continuousAt_const)).neg).div hp hp0
  · exact continuousAt_const
  · exact continuousAt_const

/-- An affine combination of two symmetrizers is again a symmetrizer. -/
public theorem affine_symmetrizes (M U V : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ)
    (hU : U*M = M.transpose*U) (hV : V*M = M.transpose*V) :
    (U+r • V)*M = M.transpose*(U+r • V) := by
  simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, hU, hV]

/-- The transported moments depend affinely on their initial values. -/
public theorem hankel_affine (d r : ℝ) (m n : Fin 4 → ℝ) :
    hankel d (m+r • n) = hankel d m+r • hankel d n := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hankel, moments, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> ring

/-- Kernel membership in the skew chart, with the prescribed lower coordinates. -/
public theorem kernel_chart_apply (p q r s t u : ℝ) (hp : p ≠ 0)
    (hpf : Div443.pfaffian (DoubleJordan.skewCoordinates p q r s t u) = 0) :
    DoubleJordan.skewCoordinates p q r s t u *ᵥ
      DoubleJordan.kernelChart p q r s t 1 2 = 0 := by
  apply DoubleJordan.kernelChart_apply _ _ _ _ _ _ _ _ hp
  simpa [Div443.pfaffian, DoubleJordan.skewCoordinates] using hpf

end Maxrank444.Real.ER2.O3
