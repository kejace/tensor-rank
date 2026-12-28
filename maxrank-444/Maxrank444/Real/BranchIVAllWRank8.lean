module

public import Maxrank444.Real.BranchIVAndTriangularAbsorptionRank8
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.LinearAlgebra.Eigenspace.Charpoly

/-! Exact half-line certificates for the universal Branch IV witness. -/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Filter Set
open scoped Topology
set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

public def branchIVE : Fin 4 → ℝ := ![1,0,0,0]
public def branchIVScale (w : ℝ) : ℝ := 1 / (4*(w+1)^2)
public def branchIVFeedback (w h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-h,w^2-1/16+h,-w/2-h*(1/2-2*w); 0,0,-w/2,1/16-w^2;
     1,0,0,1/2; 0,-1,1/2,0]

private theorem root_between {f : ℝ → ℝ} (hf : Continuous f)
    {x y : ℝ} (hxy : x < y) (hs : f x * f y < 0) :
    ∃ r, x < r ∧ r < y ∧ f r = 0 := by
  have hn : f x ≠ 0 ∧ f y ≠ 0 := ⟨by intro h; simp [h] at hs,
    by intro h; simp [h] at hs⟩
  obtain ⟨r, hr, hz⟩ : ∃ r ∈ Icc x y, f r = 0 := by
    rcases mul_neg_iff.mp hs with h | h
    · exact intermediate_value_Icc' hxy.le hf.continuousOn ⟨h.2.le, h.1.le⟩
    · exact intermediate_value_Icc hxy.le hf.continuousOn ⟨h.1.le, h.2.le⟩
  exact ⟨r, lt_of_le_of_ne hr.1 (fun h ↦ hn.1 (h ▸ hz)),
    lt_of_le_of_ne hr.2 (fun h ↦ hn.2 (h ▸ hz)), hz⟩

private theorem quartic_atTop (b c d e : ℝ) :
    Tendsto (fun t : ℝ => t^4+b*t^3+c*t^2+d*t+e) atTop atTop := by
  let p : ℝ[X] := X^4+C b*X^3+C c*X^2+C d*X+C e
  have hd : p.degree = 4 := by dsimp [p]; compute_degree <;> norm_num
  have hl : p.leadingCoeff = 1 := by
    rw [← coeff_natDegree, natDegree_eq_of_degree_eq_some hd]
    simp [p]
  simpa [p] using p.tendsto_atTop_of_leadingCoeff_nonneg
    (by rw [hd]; norm_num) (by rw [hl]; norm_num)

private theorem quartic_four_roots (b c d e s : ℝ) (hs : 0 < s)
    (hl : (-s)^4+b*(-s)^3+c*(-s)^2+d*(-s)+e < 0)
    (hm : 0 < e) (hr : s^4+b*s^3+c*s^2+d*s+e < 0) :
    ∃ μ : Fin 4 → ℝ, Function.Injective μ ∧
      ∀ i, (μ i)^4+b*(μ i)^3+c*(μ i)^2+d*(μ i)+e = 0 := by
  let f := fun t : ℝ => t^4+b*t^3+c*t^2+d*t+e
  have hc : Continuous f := by dsimp [f]; fun_prop
  obtain ⟨R, hR, hRs⟩ := (((quartic_atTop b c d e).eventually_gt_atTop 0).and
    (eventually_gt_atTop s)).exists
  obtain ⟨L, hL, hLs⟩ := (((quartic_atTop (-b) c (-d) e).eventually_gt_atTop 0).and
    (eventually_gt_atTop s)).exists
  have hfL : 0 < f (-L) := by dsimp [f]; nlinarith only [hL]
  have hf0 : 0 < f 0 := by simpa [f] using hm
  obtain ⟨r₀, _, h₀, hz₀⟩ := root_between hc (show -L < -s by linarith)
    (mul_neg_of_pos_of_neg hfL hl)
  obtain ⟨r₁, h₁, h₁', hz₁⟩ := root_between hc (show -s < 0 by linarith)
    (mul_neg_of_neg_of_pos hl hf0)
  obtain ⟨r₂, h₂, h₂', hz₂⟩ := root_between hc hs
    (mul_neg_of_pos_of_neg hf0 hr)
  obtain ⟨r₃, h₃, _, hz₃⟩ := root_between hc hRs
    (mul_neg_of_neg_of_pos hr hR)
  refine ⟨![r₀,r₁,r₂,r₃], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all <;> linarith
  · intro i
    fin_cases i <;> simp_all [f]

private theorem iv_eval (w h x : ℝ) :
    (branchIVFeedback w h).charpoly.eval x = (x^2-(w^2+1/16))^2 +
      h*(-x^2+(1/4-3*w/2)*x-w^2/2+w/4-1/32) := by
  rw [Matrix.eval_charpoly]
  norm_num [branchIVFeedback, branchIVE, branchIVM, branchIVOmega, Matrix.scalar_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

/-- The feedback has four distinct real characteristic roots on the nonnegative chart. -/
public theorem branchIV_feedback_four_roots (w : ℝ) (hw : 0 ≤ w) :
    ∃ μ : Fin 4 → ℝ, Function.Injective μ ∧
      ∀ i, (branchIVFeedback w ((branchIVScale w)^2)).charpoly.eval (μ i) = 0 := by
  let d := w^2+1/16
  let A := -3*d/2+w/4
  let B := 1/4-3*w/2
  let h := ((branchIVScale w)^2)
  have hd : 0 < d := by dsimp [d]; positivity
  have hh : 0 < h := by dsimp [h, branchIVScale]; positivity
  have hn : w+1 ≠ 0 := by positivity
  have hA : A < 0 := by
    have he : A = -((3/2)*(w-1/12)^2+1/12) := by dsimp [A, d]; ring
    rw [he]
    nlinarith [sq_nonneg (w-1/12)]
  have hAB : 0 < A^2-d*B^2 := by
    have he : A^2-d*B^2 = (144*w^2+5)/1024 := by dsimp [A, B, d]; ring
    rw [he]
    positivity
  have hs : 0 < Real.sqrt d := Real.sqrt_pos.mpr hd
  have hs2 : (Real.sqrt d)^2 = d := Real.sq_sqrt hd.le
  have sign (x : ℝ) (hx : x^2 = d) : A+B*x < 0 := by
    have he : (B*x)^2 = d*B^2 := by rw [mul_pow, hx]; ring
    nlinarith
  have hz : 0 < d^2+h*(-w^2/2+w/4-1/32) := by
    have he : d^2+h*(-w^2/2+w/4-1/32) =
        (1+16*w+60*w^2+264*w^3+898*w^4+2304*w^5+
          3136*w^6+2048*w^7+512*w^8)/(512*(w+1)^4) := by
      dsimp [d, h, branchIVScale]
      field_simp [hn]
      ring
    rw [he]
    positivity
  have qsign (x : ℝ) (hx : x^2 = d) :
      x^4+0*x^3+(-2*d-h)*x^2+h*B*x+
        (d^2+h*(-w^2/2+w/4-1/32)) < 0 := by
    have he : x^4+0*x^3+(-2*d-h)*x^2+h*B*x+
        (d^2+h*(-w^2/2+w/4-1/32)) = h*(A+B*x) := by
      rw [show x^4 = (x^2)^2 by ring, hx]
      dsimp [A, d, B]
      ring
    rw [he]
    exact mul_neg_of_pos_of_neg hh (sign x hx)
  obtain ⟨μ, hμ, hr⟩ := quartic_four_roots 0 (-2*d-h) (h*B)
    (d^2+h*(-w^2/2+w/4-1/32)) (Real.sqrt d) hs
    (qsign (-Real.sqrt d) (by nlinarith))
    hz (qsign (Real.sqrt d) hs2)
  refine ⟨μ, hμ, fun i => ?_⟩
  rw [iv_eval]
  dsimp [B, d, h] at hr
  nlinarith only [hr i]



private def ivInv (w h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1, ((6 * w) + (8 * h) + (32 * (w^3)) + (-16 * h * w)), 0, ((1/8) + (-2 * h) + (4 * (w^2)) + (32 * (w^4)) + (-16 * h * (w^2)) + (8 * h * w));
    0, (-6 + (-32 * h) + (-32 * (w^2))), 1, ((-32 * (w^3)) + (-6 * w) + (-32 * h * w));
    0, (-32 * w), 0, (2 + (-32 * (w^2)));
    0, 32, 0, (32 * w)]

private theorem iv_inv (w h : ℝ) : (Div443.realKrylov (branchIVFeedback w h) branchIVE)⁻¹ = ivInv w h := by
  apply Matrix.inv_eq_right_inv
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, branchIVFeedback, branchIVE, ivInv, branchIVM, branchIVOmega,
      pow_succ, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Matrix.one_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul] <;> ring

private theorem iv_det_e (w h : ℝ) : (Div443.realKrylov (branchIVFeedback w h) branchIVE).det = 1/64 := by
  norm_num [Div443.realKrylov, branchIVFeedback, branchIVE, branchIVM, branchIVOmega,
    pow_succ, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.one_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]
  ring

private def ivC (w h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(2 + (-32 * (w^2)) + (-6 * h) + (8 * w) + (128 * (w^3)) + (-128 * h * (w^3)) + (24 * h * w) + (96 * h * (w^2))), (2 + (-32 * (w^2)) + (-6 * h) + (-32 * h * (w^2))), ((1 + (-4 * w)) * (-1 + (-32 * (w^3)) + (-2 * w) + (-16 * h * (w^2)) + (-14 * h * w) + (32 * h * (w^3)))), (1 + (-32 * (w^2)) + (-4 * h) + (-4 * w) + (128 * (w^3)) + (-64 * h * (w^3)) + (40 * h * w) + (80 * h * (w^2)));
    ((-1 + (4 * w)) * ((-16 * w) + (-8 * h))), ((8 * h) + (32 * w) + (-32 * h * w)), ((1 + (-4 * w)) * (1 + (-2 * h) + (16 * (w^2)) + (8 * h * w))), ((1 + (-4 * w)) * (-1 + (6 * h) + (12 * w)));
    ((-16 + (64 * w)) * ((-1 * h) + (-2 * w) + (2 * h * w))), ((16 * h) + (32 * w) + (-64 * h * w)), ((-2 + (8 * w)) * (h + (-16 * (w^2)) + (-8 * h * w) + (16 * h * (w^2)))), ((-2 + (8 * w)) * ((-16 * w) + (-7 * h) + (20 * h * w)));
    ((16 * h) + (32 * w) + (-64 * h * w)), (16 * h), ((2 + (-8 * w)) * (-1 + (-4 * w) + (8 * h * w))), (2 + (16 * h) + (40 * w) + (-80 * h * w))]

public def branchIVResidualCoeffs (w h : ℝ) : Fin 3 → ℝ :=
  ![(-4 + (-80 * w) + (-16 * h) + (64 * h * w)),
    (4 + (-4 * (h^2)) + (56 * h) + (224 * w) + (1856 * (w^2)) + (-6144 * h * (w^4)) + (-2816 * h * (w^2)) + (-2048 * (h^2) * (w^3)) + (-384 * w * (h^2)) + (320 * h * w) + (1024 * h * (w^3)) + (1664 * (h^2) * (w^2)) + (3072 * (h^2) * (w^4))),
    ((-12288 * (w^3)) + (-2560 * (w^2)) + (-128 * w) + (-64 * (h^3)) + (-48 * h) + (16 * (h^2)) + (-294912 * (h^2) * (w^5)) + (-122880 * (h^3) * (w^4)) + (-26624 * (h^2) * (w^3)) + (-12288 * h * (w^4)) + (-1088 * w * (h^3)) + (-704 * h * w) + (512 * (h^3) * (w^2)) + (640 * w * (h^2)) + (1024 * h * (w^2)) + (2048 * (h^2) * (w^2)) + (28672 * h * (w^3)) + (40960 * (h^3) * (w^3)) + (135168 * (h^2) * (w^4)) + (147456 * h * (w^5)) + (147456 * (h^3) * (w^5)))]

private theorem iv_residual (w h : ℝ) :
    Div443.krylovOperator (branchIVFeedback w h) branchIVE (branchIVV w) * branchIVX -
      Div443.krylovOperator (branchIVFeedback w h) branchIVE (branchIVX *ᵥ branchIVV w) = ivC w h := by
  have hu : (Div443.realKrylov (branchIVFeedback w h) branchIVE).det ≠ 0 := by rw [iv_det_e]; norm_num
  rw [Div443.krylovOperator_eq_quotient _ _ _ hu,
    Div443.krylovOperator_eq_quotient _ _ _ hu, iv_inv]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, branchIVFeedback, branchIVE, ivInv, ivC, branchIVM, branchIVOmega,
      branchIVX, branchIVV, pow_succ, Matrix.mul_apply, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Matrix.one_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul] <;> ring

private theorem iv_charpoly (w h t : ℝ) :
    (t • ivC w h).charpoly = X * (X^3+C (t*branchIVResidualCoeffs w h 0)*X^2+
      C (t^2*branchIVResidualCoeffs w h 1)*X+C (t^3*branchIVResidualCoeffs w h 2)) := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  norm_num [ivC, branchIVResidualCoeffs, Matrix.scalar_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

private theorem iv_disc_pos (w : ℝ) (hw : 0 ≤ w) :
    0 < cubicDisc (branchIVResidualCoeffs w ((branchIVScale w)^2) 0) (branchIVResidualCoeffs w ((branchIVScale w)^2) 1) (branchIVResidualCoeffs w ((branchIVScale w)^2) 2) := by
  have hn : w+1 ≠ 0 := by positivity
  have he : cubicDisc (branchIVResidualCoeffs w ((branchIVScale w)^2) 0) (branchIVResidualCoeffs w ((branchIVScale w)^2) 1) (branchIVResidualCoeffs w ((branchIVScale w)^2) 2) =
      (39329 + 4995104*w + 232942384*w^2 + 6671229568*w^3 + 137399190624*w^4 + 2131003197952*w^5 + 25768849959424*w^6 + 246026419673088*w^7 + 1856832393224448*w^8 + 11118071414894592*w^9 + 53292791473455104*w^10 + 206924592171843584*w^11 + 658440595339935744*w^12 + 1734061661439787008*w^13 + 3808461394066014208*w^14 + 7013486032832692224*w^15 + 10869333944996724736*w^16 + 14207339271677804544*w^17 + 15677841017228230656*w^18 + 14603081666495774720*w^19 + 11465047133980196864*w^20 + 7565600329492856832*w^21 + 4176600463774318592*w^22 + 1915340655987523584*w^23 + 722097392815439872*w^24 + 220418202667057152*w^25 + 53250396105211904*w^26 + 9828946757550080*w^27 + 1307061627387904*w^28 + 112012747079680*w^29 + 4672924418048*w^30) / (65536*(w + 1)^24) := by
    dsimp [cubicDisc, branchIVResidualCoeffs, branchIVScale]
    field_simp [hn]
    ring
  rw [he]
  positivity

private theorem iv_det_v_pos (w : ℝ) (hw : 0 ≤ w) :
    0 < (Div443.realKrylov (branchIVFeedback w ((branchIVScale w)^2)) (branchIVV w)).det := by
  have hn : w+1 ≠ 0 := by positivity
  have he : (Div443.realKrylov (branchIVFeedback w ((branchIVScale w)^2)) (branchIVV w)).det =
      (1 + 232*w + 13772*w^2 + 127016*w^3 + 544770*w^4 + 1454448*w^5 + 2743776*w^6 + 3960320*w^7 + 4470272*w^8 + 3952896*w^9 + 2722816*w^10 + 1404928*w^11 + 491520*w^12 + 98304*w^13 + 8192*w^14) / (8192*(w + 1)^12) := by
    norm_num [Div443.realKrylov, branchIVFeedback, branchIVE, branchIVM, branchIVOmega,
      branchIVV, pow_succ, Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.one_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul, Matrix.det_succ_row_zero,
      Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    dsimp [branchIVScale]
    field_simp [hn]
    ring
  rw [he]
  positivity

/-- The exact unscaled Krylov residual has three distinct real cubic roots. -/
public theorem branchIV_residual_cubic_three_roots (w : ℝ) (hw : 0 ≤ w) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      r₀^3+branchIVResidualCoeffs w ((branchIVScale w)^2) 0*r₀^2+branchIVResidualCoeffs w ((branchIVScale w)^2) 1*r₀+
        branchIVResidualCoeffs w ((branchIVScale w)^2) 2 = 0 ∧
      r₁^3+branchIVResidualCoeffs w ((branchIVScale w)^2) 0*r₁^2+branchIVResidualCoeffs w ((branchIVScale w)^2) 1*r₁+
        branchIVResidualCoeffs w ((branchIVScale w)^2) 2 = 0 ∧
      r₂^3+branchIVResidualCoeffs w ((branchIVScale w)^2) 0*r₂^2+branchIVResidualCoeffs w ((branchIVScale w)^2) 1*r₂+
        branchIVResidualCoeffs w ((branchIVScale w)^2) 2 = 0 := by
  exact real_cubic_three_distinct_roots_of_disc_pos _ _ _ (iv_disc_pos w hw)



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


private theorem iv_krylov_smul (F : Matrix (Fin 4) (Fin 4) ℝ)
    (y : Fin 4 → ℝ) (a : ℝ) : Div443.realKrylov F (a • y) = a • Div443.realKrylov F y := by
  ext i j
  simp [Div443.realKrylov, Matrix.mulVec_smul]

private theorem iv_scaled_operator (w h a b : ℝ) (ha : a ≠ 0) (y : Fin 4 → ℝ) :
    Div443.krylovOperator (branchIVFeedback w h) (a • branchIVE) (b • y) =
      (b/a) • Div443.krylovOperator (branchIVFeedback w h) branchIVE y := by
  have hu : (Div443.realKrylov (branchIVFeedback w h) branchIVE).det ≠ 0 := by
    rw [iv_det_e]; norm_num
  have hau : (Div443.realKrylov (branchIVFeedback w h) (a • branchIVE)).det ≠ 0 := by
    rw [iv_krylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ ha) hu
  have hi : (a • Div443.realKrylov (branchIVFeedback w h) branchIVE)⁻¹ =
      a⁻¹ • (Div443.realKrylov (branchIVFeedback w h) branchIVE)⁻¹ := by
    apply Matrix.inv_eq_right_inv
    simp [smul_smul,
      Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hu), ha]
  rw [Div443.krylovOperator_eq_quotient _ _ _ hau,
    Div443.krylovOperator_eq_quotient _ _ _ hu,
    iv_krylov_smul, iv_krylov_smul, hi]
  simp [smul_smul, div_eq_mul_inv, mul_comm]

private theorem iv_scaled_cubic (w h t : ℝ) (ht : 0 < t)
    (hr : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      r₀^3+branchIVResidualCoeffs w h 0*r₀^2+branchIVResidualCoeffs w h 1*r₀+
        branchIVResidualCoeffs w h 2 = 0 ∧
      r₁^3+branchIVResidualCoeffs w h 0*r₁^2+branchIVResidualCoeffs w h 1*r₁+
        branchIVResidualCoeffs w h 2 = 0 ∧
      r₂^3+branchIVResidualCoeffs w h 0*r₂^2+branchIVResidualCoeffs w h 1*r₂+
        branchIVResidualCoeffs w h 2 = 0) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (t • ivC w h).charpoly / X = (X-C r₀)*(X-C r₁)*(X-C r₂) := by
  obtain ⟨r,s,z,hrs,hsz,hr,hs,hz⟩ := hr
  rw [iv_charpoly, mul_div_cancel_left₀ _ Polynomial.X_ne_zero]
  refine ⟨t*r,t*s,t*z,mul_lt_mul_of_pos_left hrs ht,
    mul_lt_mul_of_pos_left hsz ht, ?_⟩
  apply monic_cubic_eq_prod_of_three_roots
  · monicity!
  · compute_degree <;> norm_num
  · exact mul_lt_mul_of_pos_left hrs ht
  · exact mul_lt_mul_of_pos_left hsz ht
  all_goals simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_X, Polynomial.eval_C]
  · nlinarith only [show t^3*(r^3+branchIVResidualCoeffs w h 0*r^2+
        branchIVResidualCoeffs w h 1*r+branchIVResidualCoeffs w h 2)=0 by rw [hr]; ring]
  · nlinarith only [show t^3*(s^3+branchIVResidualCoeffs w h 0*s^2+
        branchIVResidualCoeffs w h 1*s+branchIVResidualCoeffs w h 2)=0 by rw [hs]; ring]
  · nlinarith only [show t^3*(z^3+branchIVResidualCoeffs w h 0*z^2+
        branchIVResidualCoeffs w h 1*z+branchIVResidualCoeffs w h 2)=0 by rw [hz]; ring]



/-- The universal rational feedback witness proves the rank bound on the half-line. -/
public theorem branchIV_nonneg_hasRankLe_eight (w : ℝ) (hw : 0 ≤ w) :
    HasRankLe (branchIVTensor w) 8 := by
  let ε := branchIVScale w
  let ℓ := 12*w+1
  let u := ε • branchIVE
  let v₀ := (1/(ε*ℓ)) • branchIVV w
  have hε : 0 < ε := by dsimp [ε, branchIVScale]; positivity
  have hℓ : 0 < ℓ := by dsimp [ℓ]; positivity
  have hF : branchIVM w - vecMulVec u (branchIVOmega w *ᵥ u) =
      branchIVFeedback w (ε^2) := by
    ext i j
    change branchIVM w i j - u i * (branchIVOmega w *ᵥ u) j = _
    simp only [u, Matrix.mulVec_smul, Pi.smul_apply, smul_eq_mul]
    fin_cases i <;> fin_cases j <;>
      norm_num [branchIVFeedback, branchIVE, branchIVM, branchIVOmega,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
  obtain ⟨μ,hμ,hr⟩ := branchIV_feedback_four_roots w hw
  have he (i : Fin 4) : Module.End.HasEigenvalue
      (branchIVFeedback w (ε^2)).toLin' (μ i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    exact hr i
  choose v hv using fun i => (he i).exists_hasEigenvector
  have hv' (i : Fin 4) : (branchIVFeedback w (ε^2)) *ᵥ v i = μ i • v i :=
    (hv i).apply_eq_smul
  have hv0 (i : Fin 4) : v i ≠ 0 := (hv i).2
  have hu : (Div443.realKrylov (branchIVFeedback w (ε^2)) u).det ≠ 0 := by
    rw [show u = ε • branchIVE from rfl, iv_krylov_smul, Matrix.det_smul,
      iv_det_e]
    exact mul_ne_zero (pow_ne_zero _ hε.ne') (by norm_num)
  have hv₀ : (Div443.realKrylov (branchIVFeedback w (ε^2)) v₀).det ≠ 0 := by
    rw [show v₀ = (1/(ε*ℓ)) • branchIVV w from rfl,
      iv_krylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ (by positivity)) (iv_det_v_pos w hw).ne'
  have hc : Div443.krylovOperator (branchIVFeedback w (ε^2)) u v₀ * branchIVX -
      Div443.krylovOperator (branchIVFeedback w (ε^2)) u (branchIVX *ᵥ v₀) =
      ((1/(ε*ℓ))/ε) • ivC w (ε^2) := by
    simp only [u, v₀, Matrix.mulVec_smul, iv_scaled_operator w (ε^2) ε _ hε.ne',
      Matrix.smul_mul, ← smul_sub, iv_residual]
  have hn : (branchIVOmega w *ᵥ u) ⬝ᵥ v₀ = 1 := by
    norm_num [u, v₀, branchIVE, branchIVOmega, branchIVV, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Pi.smul_apply, smul_eq_mul]
    dsimp [ℓ] at hℓ ⊢
    field_simp [hε.ne', hℓ.ne']
    ring
  have hcomp : ∃ a b : FourSlice.SliceVector,
      (branchIVOmega w *ᵥ u) ⬝ᵥ a = 0 ∧
      (branchIVOmega w *ᵥ u) ⬝ᵥ b = 0 ∧
      Matrix.det (![v₀,branchIVK w,a,b] : FourSlice.SliceMatrix) ≠ 0 ∧
      a ⬝ᵥ ((branchIVOmega w * branchIVX - branchIVX.transpose * branchIVOmega w) *ᵥ b) ≠ 0 := by
    refine ⟨branchIVE, ![0,1,1,0], ?_, ?_, ?_, ?_⟩
    · simp [u, branchIVE, branchIVOmega, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · simp [u, branchIVE, branchIVOmega, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · have hd : Matrix.det (![v₀,branchIVK w,branchIVE,![0,1,1,0]] : FourSlice.SliceMatrix) =
          -ℓ^2/(ε*ℓ) := by
        change (Matrix.of ![v₀,branchIVK w,branchIVE,![0,1,1,0]] : FourSlice.SliceMatrix).det = _
        rw [Matrix.det_succ_row_zero]
        norm_num [v₀, branchIVV, branchIVK, branchIVE, Matrix.det_succ_row_zero,
          Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove, Pi.smul_apply, smul_eq_mul]
        simp only [div_eq_mul_inv, _root_.mul_inv_rev]
        dsimp [ℓ]
        ring
      rw [hd]
      exact div_ne_zero (neg_ne_zero.mpr (pow_ne_zero _ hℓ.ne')) (mul_ne_zero hε.ne' hℓ.ne')
    · convert hℓ.ne' using 1
      norm_num [branchIVE, branchIVOmega, branchIVX, Matrix.mulVec, dotProduct,
        Matrix.mul_apply, Fin.sum_univ_four, ℓ]
      ring
  have hΩ0 : (branchIVOmega w).det ≠ 0 := by
    rw [branchIV_symmetrizer_det]
    positivity
  have hbound : HasRankLe (fun i : Fin 4 => ![1,branchIVM w,branchIVX,branchIVZ w] i) 8 := by
    apply FourSlice.fourSlice_real_absorption_hasRankLe_eight
      (branchIVOmega w) (branchIVM w) branchIVX (branchIVZ w) u v₀ (branchIVK w) μ v
      (branchIV_symmetrizer w).1 hΩ0 (branchIV_symmetrizer w).2 hμ
    · simpa only [hF] using hv'
    · exact hv0
    · simpa only [hF] using hu
    · simpa only [hF] using hv₀
    · exact hn
    · simp [v₀, Matrix.mulVec_smul, (branchIV_skew_kernel w).1]
    · exact (branchIV_skew_kernel w).2
    · simp only [v₀, Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul,
        branchIV_transverse_numerator]
      exact mul_ne_zero (by positivity)
        (mul_ne_zero (mul_ne_zero hℓ.ne' (branchIV_transverse_positive w hw).ne') (by norm_num))
    · exact hcomp
    · rw [hF, hc]
      exact iv_scaled_cubic w (ε^2) ((1/(ε*ℓ))/ε) (by positivity)
        (branchIV_residual_cubic_three_roots w hw)
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hbound using 1
  ext i j k
  fin_cases i <;> simp [branchIVTensor, Fin.sum_univ_four]


/-- Reflection completes the rank-eight bound for every real Branch IV parameter. -/
public theorem branchIV_all_w_hasRankLe_eight (w : ℝ) : HasRankLe (branchIVTensor w) 8 := by
  rcases le_total 0 w with hw | hw
  · exact branchIV_nonneg_hasRankLe_eight w hw
  · exact (branchIV_reflection w).mp (branchIV_nonneg_hasRankLe_eight (-w) (by linarith))


end Maxrank444.Real
