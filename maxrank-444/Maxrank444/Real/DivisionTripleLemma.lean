module

public import Maxrank444.Real.DivisionComplexAndTorusC3
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic

/-!
# R34 Lemmas 1–3, Ω-Gauge, and the Triple Lemma (Lemma 7)

Establishes the complex-block Pfaffian theory and the Triple Lemma (§2.1, §2.3, §2.5, §2.6
of R34):
1. **Lemma 1** (`pfaffian_quadricOmega_complex`, `skewForm_quadricOmega_eq_zero_iff`):
   complex coordinate form of `Q_A(u, v) = pfaffian (skewForm (quadricOmega X Y Z T) A)`
   and the exact symmetrizer equations `S_Ω(A) = 0`.
2. **Lemma 2** (`pfaffian_nonpos_imp_eqs`): for `β, δ > 0`, `Q_A ≤ 0` forces `(E1)–(E3)`.
3. **Lemma 3** (`exists_common_symmetrizer_of_pfaffian_nonpos`): for `β, δ > 0` and
   `Q_A ≤ 0`, there exists a nonsingular block symmetrizer `Ω₀ = quadricOmega X Y Z T`
   with `Ω₀ * A = Aᵀ * Ω₀`.
4. **§2.5 Ω-Gauge** (`hForm_semidefinite_of_pfaffian_nonpos`): at any simple slice `M`,
   `Q^M_A ≤ 0` forces `h_{Ω A}` to be semidefinite on `W_-(M) = span_ℂ(f₁, star f₂)`,
   while `h_Ω` and `h_{Ω M}` vanish identically on `W_-(M)`.
5. **Lemma 7 (Triple Lemma)** (`triple_commutes_with_Cminus`): for any 3D division space
   `⟨1, M₀, A₀⟩` with simple `M₀ = spectralBlocks a b c d` where `Q^{M(φ)}_{A(φ)} ≤ 0`
   at every simple slice `M(φ) = cos φ • M₀ + sin φ • A₀`, `A₀` commutes with
   `C_-(M₀) = spectralBlocks 0 1 0 (-1)`.
-/

@[expose] public section
set_option maxHeartbeats 200000

noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex Filter
open scoped Topology

/-! ### Part 1: Complex block coordinates and Lemmas 1–3 -/

/-- Upper-left conformal block coefficient `e` of `A`. -/
def blkE (A : Mat) : ℂ := planarLinear (diagonal11 A)
/-- Upper-left anticonformal block coefficient `e'` of `A`. -/
def blkEp (A : Mat) : ℂ := planarAntilinear (diagonal11 A)
/-- Upper-right conformal block coefficient `b` of `A`. -/
def blkB (A : Mat) : ℂ := planarLinear (cross12 A)
/-- Upper-right anticonformal block coefficient `b'` of `A`. -/
def blkBp (A : Mat) : ℂ := planarAntilinear (cross12 A)
/-- Lower-left conformal block coefficient `d` of `A`. -/
def blkD (A : Mat) : ℂ := planarLinear (cross21 A)
/-- Lower-left anticonformal block coefficient `d'` of `A`. -/
def blkDp (A : Mat) : ℂ := planarAntilinear (cross21 A)
/-- Lower-right conformal block coefficient `g` of `A`. -/
def blkG (A : Mat) : ℂ := planarLinear (diagonal22 A)
/-- Lower-right anticonformal block coefficient `g'` of `A`. -/
def blkGp (A : Mat) : ℂ := planarAntilinear (diagonal22 A)

/-- `β(A) = -det(A₁₂) = |b'|² - |b|²`. -/
def betaVal (A : Mat) : ℝ := -(cross12 A).det
/-- `δ(A) = -det(A₂₁) = |d'|² - |d|²`. -/
def deltaVal (A : Mat) : ℝ := -(cross21 A).det
/-- `p(A) = e' ḡ' - b d̄`. -/
def pVal (A : Mat) : ℂ := blkEp A * star (blkGp A) - blkB A * star (blkD A)
/-- `q(A) = b' d' - e' g'`. -/
def qVal (A : Mat) : ℂ := blkBp A * blkDp A - blkEp A * blkGp A

public theorem betaVal_eq_normSq (A : Mat) :
    betaVal A = Complex.normSq (blkBp A) - Complex.normSq (blkB A) := by
  simp [betaVal, blkBp, blkB, planarAntilinear, planarLinear, cross12,
    Complex.normSq_apply, Matrix.det_fin_two]
  ring

public theorem deltaVal_eq_normSq (A : Mat) :
    deltaVal A = Complex.normSq (blkDp A) - Complex.normSq (blkD A) := by
  simp [deltaVal, blkDp, blkD, planarAntilinear, planarLinear, cross21,
    Complex.normSq_apply, Matrix.det_fin_two]
  ring

/-- **R34 Lemma 1**: complex coordinate formula for `Q_A(u, v) = Pf(S_Ω(A))`. -/
public theorem pfaffian_quadricOmega_complex (A : Mat) (X Y Z T : ℝ) :
    pfaffian (skewForm (quadricOmega X Y Z T) A) =
      -betaVal A * Complex.normSq ((X : ℂ) - (Y : ℂ) * I) -
        deltaVal A * Complex.normSq ((Z : ℂ) - (T : ℂ) * I) +
        2 * (pVal A * ((X : ℂ) - (Y : ℂ) * I) * star ((Z : ℂ) - (T : ℂ) * I)).re +
        2 * (qVal A * ((X : ℂ) - (Y : ℂ) * I) * ((Z : ℂ) - (T : ℂ) * I)).re := by
  rw [pfaffianQuadric_block_form]
  simp [betaVal, deltaVal, pVal, qVal, blkEp, blkGp, blkB, blkBp, blkD, blkDp,
    planarLinear, planarAntilinear, diagonal11, diagonal22, cross12, cross21,
    quadricMixed, Complex.normSq_apply, Matrix.det_fin_two]
  ring

/-- **R34 Lemma 1b**: exact characterization of `Ω A = Aᵀ Ω` in complex block coordinates. -/
public theorem skewForm_quadricOmega_eq_zero_iff (A : Mat) (X Y Z T : ℝ) :
    skewForm (quadricOmega X Y Z T) A = 0 ↔
      (((X : ℂ) - (Y : ℂ) * I) * blkEp A).im = 0 ∧
      (((Z : ℂ) - (T : ℂ) * I) * blkGp A).im = 0 ∧
      ((X : ℂ) - (Y : ℂ) * I) * blkB A = ((Z : ℂ) - (T : ℂ) * I) * blkD A ∧
      ((X : ℂ) - (Y : ℂ) * I) * blkBp A = star (((Z : ℂ) - (T : ℂ) * I) * blkDp A) := by
  constructor
  · intro h
    have he (i j : Fin 4) : skewForm (quadricOmega X Y Z T) A i j = 0 :=
      congrFun (congrFun h i) j
    have h01 := he 0 1
    have h23 := he 2 3
    have h02 := he 0 2
    have h03 := he 0 3
    have h12 := he 1 2
    have h13 := he 1 3
    simp only [skewForm, quadricOmega, Matrix.sub_apply, Matrix.mul_apply,
      Matrix.transpose_apply, Fin.sum_univ_four, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, mul_zero, zero_add, add_zero] at h01 h23 h02 h03 h12 h13
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [blkEp, planarAntilinear, diagonal11]; linarith
    · simp [blkGp, planarAntilinear, diagonal22]; linarith
    · apply Complex.ext <;> simp [blkB, blkD, planarLinear, cross12, cross21] <;> linarith
    · apply Complex.ext <;> simp [blkBp, blkDp, planarAntilinear, cross12, cross21] <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩
    have h3r := congrArg Complex.re h3
    have h3i := congrArg Complex.im h3
    have h4r := congrArg Complex.re h4
    have h4i := congrArg Complex.im h4
    simp only [blkEp, blkGp, blkB, blkD, blkBp, blkDp, planarLinear, planarAntilinear,
      diagonal11, diagonal22, cross12, cross21, Complex.mul_re, Complex.mul_im,
      Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.star_def, Complex.conj_re,
      Complex.conj_im, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one] at h1 h2 h3r h3i h4r h4i
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [skewForm, quadricOmega, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four] <;> linarith

private theorem mul_star_self_eq (z : ℂ) : z * star z = (Complex.normSq z : ℂ) :=
  Complex.mul_conj z

private theorem star_mul_self_eq (z : ℂ) : star z * z = (Complex.normSq z : ℂ) := by
  rw [mul_comm]; exact Complex.mul_conj z

private theorem conj_mul_self_eq (z : ℂ) : (starRingEnd ℂ) z * z = (Complex.normSq z : ℂ) := by
  rw [mul_comm]; exact Complex.mul_conj z

private theorem exists_complex_sqrt_elem (z : ℂ) : ∃ w : ℂ, w ^ 2 = z := by
  let r := Real.sqrt (z.re ^ 2 + z.im ^ 2)
  have hr_sq : r ^ 2 = z.re ^ 2 + z.im ^ 2 := Real.sq_sqrt (by positivity)
  have hr_nonneg : 0 ≤ r := Real.sqrt_nonneg _
  have hre_le : |z.re| ≤ r := by
    have h1 : |z.re| ^ 2 ≤ r ^ 2 := by rw [sq_abs, hr_sq]; nlinarith [sq_nonneg z.im]
    nlinarith [abs_nonneg z.re]
  have hpos1 : 0 ≤ (r + z.re) / 2 := by linarith [neg_abs_le z.re]
  have hpos2 : 0 ≤ (r - z.re) / 2 := by linarith [le_abs_self z.re]
  let a := Real.sqrt ((r + z.re) / 2)
  let sgn : ℝ := if 0 ≤ z.im then 1 else -1
  let b := sgn * Real.sqrt ((r - z.re) / 2)
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  have ha_sq : a ^ 2 = (r + z.re) / 2 := Real.sq_sqrt hpos1
  have hb_sq : b ^ 2 = (r - z.re) / 2 := by
    dsimp [b]; rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hpos2]
  have hab : 2 * a * b = z.im := by
    have hmul : Real.sqrt ((r + z.re) / 2) * Real.sqrt ((r - z.re) / 2) =
        Real.sqrt (((r + z.re) / 2) * ((r - z.re) / 2)) := (Real.sqrt_mul hpos1 _).symm
    have heq : ((r + z.re) / 2) * ((r - z.re) / 2) = (z.im / 2) ^ 2 := by
      linear_combination hr_sq / 4
    have hprod : 2 * a * b = sgn * Real.sqrt (z.im ^ 2) := by
      calc
        2 * a * b = sgn * (2 * (Real.sqrt ((r + z.re) / 2) * Real.sqrt ((r - z.re) / 2))) := by
          dsimp [a, b]; ring
        _ = sgn * (2 * Real.sqrt ((z.im / 2) ^ 2)) := by rw [hmul, heq]
        _ = sgn * Real.sqrt (z.im ^ 2) := by
          rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs, abs_div,
            abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          ring
    rw [hprod, Real.sqrt_sq_eq_abs]
    dsimp [sgn]
    split_ifs with him
    · rw [one_mul, abs_of_nonneg him]
    · rw [abs_of_neg (not_le.mp him)]; ring
  refine ⟨⟨a, b⟩, ?_⟩
  apply Complex.ext
  · simp [pow_two]; linarith
  · simp [pow_two]; linarith

private theorem norm_sub_eq_norm_sub_norm {z w : ℂ} (h : ‖z - w‖ = ‖z‖ - ‖w‖) :
    ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ w = (t : ℂ) * z := by
  by_cases hz : z = 0
  · subst hz
    simp only [zero_sub, norm_neg, norm_zero, zero_sub] at h
    have hw : w = 0 := norm_eq_zero.mp (by linarith [norm_nonneg w])
    exact ⟨0, le_rfl, zero_le_one, by simp [hw]⟩
  · have hnz : 0 < ‖z‖ := norm_pos_iff.mpr hz
    have hle : ‖w‖ ≤ ‖z‖ := by linarith [norm_nonneg (z - w)]
    have hsq : ‖z - w‖ ^ 2 = (‖z‖ - ‖w‖) ^ 2 := by rw [h]
    have hexp : ‖z - w‖ ^ 2 = ‖z‖ ^ 2 + ‖w‖ ^ 2 - 2 * (z * star w).re := by
      simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re,
        Complex.sub_im, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im]
      ring
    have hre : (z * star w).re = ‖z‖ * ‖w‖ := by linarith
    have hns : Complex.normSq (z * star w) = (‖z‖ * ‖w‖) ^ 2 := by
      rw [Complex.normSq_eq_norm_sq, norm_mul, norm_star]
    have him : (z * star w).im = 0 := by
      rw [Complex.normSq_apply, hre] at hns
      nlinarith [sq_nonneg (z * star w).im]
    have hmul : w * star z = ((‖z‖ * ‖w‖ : ℝ) : ℂ) := by
      have hzw : z * star w = ((‖z‖ * ‖w‖ : ℝ) : ℂ) := Complex.ext hre (by simpa using him)
      have hst := congrArg star hzw
      simpa [mul_comm] using hst
    refine ⟨‖w‖ / ‖z‖, div_nonneg (norm_nonneg w) hnz.le, (div_le_one hnz).mpr hle, ?_⟩
    have hsz : star z ≠ 0 := by simpa using hz
    apply mul_right_cancel₀ hsz
    rw [hmul, mul_assoc, mul_star_self_eq, Complex.normSq_eq_norm_sq]
    push_cast
    field_simp [hnz.ne']

/-- **R34 Lemma 2**: when `β > 0` and `δ > 0`, `Q_A ≤ 0` forces the three equality
conditions `(E1)–(E3)`. -/
public theorem pfaffian_nonpos_imp_eqs (A : Mat)
    (hβ : 0 < betaVal A) (hδ : 0 < deltaVal A)
    (hQ : ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T) A) ≤ 0) :
    ‖blkBp A‖ * ‖blkD A‖ = ‖blkB A‖ * ‖blkDp A‖ ∧
    (∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ blkEp A * blkGp A = (t : ℂ) * (blkBp A * blkDp A)) ∧
    (∃ s : ℝ, 0 ≤ s ∧ s ≤ 1 ∧ blkB A * star (blkD A) = (s : ℂ) * (blkEp A * star (blkGp A))) := by
  have hQ_uv (u v : ℂ) :
      -betaVal A * Complex.normSq u - deltaVal A * Complex.normSq v +
        2 * (pVal A * u * star v).re + 2 * (qVal A * u * v).re ≤ 0 := by
    have h := hQ u.re (-u.im) v.re (-v.im)
    rw [pfaffian_quadricOmega_complex] at h
    have hu : (u.re : ℂ) - ((-u.im : ℝ) : ℂ) * I = u := by
      apply Complex.ext <;> simp
    have hv : (v.re : ℂ) - ((-v.im : ℝ) : ℂ) * I = v := by
      apply Complex.ext <;> simp
    simpa [hu, hv] using h
  have hbound (v : ℂ) : ‖pVal A * star v + qVal A * v‖ ^ 2 ≤ betaVal A * deltaVal A * ‖v‖ ^ 2 := by
    let w := pVal A * star v + qVal A * v
    let u := (((betaVal A)⁻¹ : ℝ) : ℂ) * star w
    have h := hQ_uv u v
    have hre_uw : (pVal A * u * star v).re + (qVal A * u * v).re =
        (betaVal A)⁻¹ * Complex.normSq w := by
      have hsum : pVal A * u * star v + qVal A * u * v = u * w := by dsimp [w]; ring
      rw [← Complex.add_re, hsum]
      dsimp [u]; rw [mul_assoc, conj_mul_self_eq]; simp
    have hnu : Complex.normSq u = (betaVal A)⁻¹ ^ 2 * Complex.normSq w := by
      dsimp [u]; rw [map_mul, Complex.normSq_ofReal, Complex.normSq_conj]; ring
    rw [hnu] at h
    rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq]
    have h1 : (betaVal A)⁻¹ * Complex.normSq w - deltaVal A * Complex.normSq v ≤ 0 := by
      have h2 : -betaVal A * ((betaVal A)⁻¹ ^ 2 * Complex.normSq w) +
          2 * ((betaVal A)⁻¹ * Complex.normSq w) = (betaVal A)⁻¹ * Complex.normSq w := by
        field_simp [hβ.ne']; ring
      linarith
    have hmul := mul_nonpos_of_nonneg_of_nonpos hβ.le h1
    have h3 : betaVal A * ((betaVal A)⁻¹ * Complex.normSq w - deltaVal A * Complex.normSq v) =
        Complex.normSq w - betaVal A * deltaVal A * Complex.normSq v := by
      field_simp [hβ.ne']
    linarith
  have hpq_le : (‖pVal A‖ + ‖qVal A‖) ^ 2 ≤ betaVal A * deltaVal A := by
    by_cases hpq : pVal A = 0 ∨ qVal A = 0
    · have h1 := hbound 1
      rcases hpq with hp | hq
      · simpa [hp] using h1
      · simpa [hq] using h1
    · push Not at hpq
      obtain ⟨v₀, hv₀⟩ := exists_complex_sqrt_elem (pVal A * star (qVal A))
      have hv₀_ne : v₀ ≠ 0 := by
        intro h0; rw [h0, zero_pow two_ne_zero] at hv₀
        exact mul_ne_zero hpq.1 (by simpa using hpq.2) hv₀.symm
      let v := ((‖v₀‖⁻¹ : ℝ) : ℂ) * v₀
      have hvn : ‖v‖ = 1 := by
        simp [v, Complex.norm_real, 
          inv_mul_cancel₀ (norm_pos_iff.mpr hv₀_ne).ne']
      have hv2 : v ^ 2 = ((‖v₀‖⁻¹ ^ 2 : ℝ) : ℂ) * (pVal A * star (qVal A)) := by
        dsimp [v]; rw [mul_pow, hv₀]; norm_cast
      have hnv2 : ‖v₀‖ ^ 2 = ‖pVal A‖ * ‖qVal A‖ := by
        have h := congrArg norm hv₀
        simpa [norm_pow, norm_mul, norm_star] using h
      have hcross : ((pVal A * star v) * star (qVal A * v)).re = ‖pVal A‖ * ‖qVal A‖ := by
        have hprod : (pVal A * star v) * star (qVal A * v) =
            (pVal A * star (qVal A)) * star (v ^ 2) := by
          simp [pow_two]; ring
        have hst_v2 : star (v ^ 2) = ((‖v₀‖⁻¹ ^ 2 : ℝ) : ℂ) * star (pVal A * star (qVal A)) := by
          rw [hv2, star_mul, Complex.star_def, Complex.conj_ofReal, mul_comm]
        rw [hprod, hst_v2, ← mul_assoc, mul_comm (pVal A * star (qVal A)), mul_assoc,
          mul_star_self_eq, Complex.normSq_eq_norm_sq]
        simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, norm_mul, norm_star,
          mul_zero, sub_zero]
        rw [← hnv2]
        field_simp [(norm_pos_iff.mpr hv₀_ne).ne']
      have hnorm_sum : ‖pVal A * star v + qVal A * v‖ ^ 2 = (‖pVal A‖ + ‖qVal A‖) ^ 2 := by
        have hexp (x y : ℂ) : ‖x + y‖ ^ 2 = ‖x‖ ^ 2 + ‖y‖ ^ 2 + 2 * (x * star y).re := by
          simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.add_re,
            Complex.add_im, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im]
          ring
        rw [hexp, norm_mul, norm_mul, norm_star, hvn, mul_one, mul_one, hcross]
        ring
      have hb1 := hbound v
      rw [hnorm_sum, hvn, one_pow, mul_one] at hb1
      exact hb1
  have hβ_eq : betaVal A = ‖blkBp A‖ ^ 2 - ‖blkB A‖ ^ 2 := by
    rw [betaVal_eq_normSq, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq]
  have hδ_eq : deltaVal A = ‖blkDp A‖ ^ 2 - ‖blkD A‖ ^ 2 := by
    rw [deltaVal_eq_normSq, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq]
  have hbp_gt : ‖blkB A‖ < ‖blkBp A‖ := by nlinarith [norm_nonneg (blkB A), norm_nonneg (blkBp A)]
  have hdp_gt : ‖blkD A‖ < ‖blkDp A‖ := by nlinarith [norm_nonneg (blkD A), norm_nonneg (blkDp A)]
  have hdiff_pos : 0 < ‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖ := by
    nlinarith [norm_nonneg (blkB A), norm_nonneg (blkD A)]
  have hp_ge : ‖blkEp A * star (blkGp A)‖ - ‖blkB A * star (blkD A)‖ ≤ ‖pVal A‖ :=
    norm_sub_norm_le _ _
  have hq_ge : ‖blkBp A * blkDp A‖ - ‖blkEp A * blkGp A‖ ≤ ‖qVal A‖ :=
    norm_sub_norm_le _ _
  have hnorm_eg : ‖blkEp A * star (blkGp A)‖ = ‖blkEp A * blkGp A‖ := by simp
  have hnorm_bd : ‖blkB A * star (blkD A)‖ = ‖blkB A‖ * ‖blkD A‖ := by simp
  have hnorm_bpd : ‖blkBp A * blkDp A‖ = ‖blkBp A‖ * ‖blkDp A‖ := by simp
  have hsum_ge : ‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖ ≤ ‖pVal A‖ + ‖qVal A‖ := by
    linarith
  have hid : (‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖) ^ 2 - betaVal A * deltaVal A =
      (‖blkBp A‖ * ‖blkD A‖ - ‖blkB A‖ * ‖blkDp A‖) ^ 2 := by
    rw [hβ_eq, hδ_eq]; ring
  have hsq_ge : (‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖) ^ 2 ≤ (‖pVal A‖ + ‖qVal A‖) ^ 2 := by
    nlinarith [norm_nonneg (pVal A), norm_nonneg (qVal A)]
  have hE1 : ‖blkBp A‖ * ‖blkD A‖ = ‖blkB A‖ * ‖blkDp A‖ := by
    nlinarith [sq_nonneg (‖blkBp A‖ * ‖blkD A‖ - ‖blkB A‖ * ‖blkDp A‖)]
  have hsum_eq : ‖pVal A‖ + ‖qVal A‖ = ‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖ := by
    have hsq_eq : (‖pVal A‖ + ‖qVal A‖) ^ 2 = (‖blkBp A‖ * ‖blkDp A‖ - ‖blkB A‖ * ‖blkD A‖) ^ 2 := by
      nlinarith
    nlinarith [norm_nonneg (pVal A), norm_nonneg (qVal A)]
  have hp_eq : ‖blkEp A * star (blkGp A) - blkB A * star (blkD A)‖ =
      ‖blkEp A * star (blkGp A)‖ - ‖blkB A * star (blkD A)‖ := by
    change ‖pVal A‖ = _; linarith
  have hq_eq : ‖blkBp A * blkDp A - blkEp A * blkGp A‖ =
      ‖blkBp A * blkDp A‖ - ‖blkEp A * blkGp A‖ := by
    change ‖qVal A‖ = _; linarith
  exact ⟨hE1, norm_sub_eq_norm_sub_norm hq_eq, norm_sub_eq_norm_sub_norm hp_eq⟩

/-- **R34 Lemma 3**: when `β > 0`, `δ > 0`, and `Q_A ≤ 0`, there is a nonsingular
block symmetrizer `Ω₀ = quadricOmega X Y Z T` satisfying `Ω₀ A = Aᵀ Ω₀`. -/
public theorem exists_common_symmetrizer_of_pfaffian_nonpos (A : Mat)
    (hβ : 0 < betaVal A) (hδ : 0 < deltaVal A)
    (hQ : ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T) A) ≤ 0) :
    ∃ X Y Z T : ℝ, 0 < X ^ 2 + Y ^ 2 ∧ 0 < Z ^ 2 + T ^ 2 ∧
      skewForm (quadricOmega X Y Z T) A = 0 := by
  obtain ⟨hE1, ⟨t, ht0, _, hE2⟩, ⟨s, hs0, _, hE3⟩⟩ :=
    pfaffian_nonpos_imp_eqs A hβ hδ hQ
  have hbp_ne : blkBp A ≠ 0 := by
    intro h0; rw [betaVal_eq_normSq, h0, map_zero] at hβ
    linarith [Complex.normSq_nonneg (blkB A)]
  have hdp_ne : blkDp A ≠ 0 := by
    intro h0; rw [deltaVal_eq_normSq, h0, map_zero] at hδ
    linarith [Complex.normSq_nonneg (blkD A)]
  suffices h : ∃ u v : ℂ, u ≠ 0 ∧ v ≠ 0 ∧
      (u * blkEp A).im = 0 ∧ (v * blkGp A).im = 0 ∧
      u * blkB A = v * blkD A ∧ u * blkBp A = star (v * blkDp A) by
    obtain ⟨u, v, hu, hv, h1, h2, h3, h4⟩ := h
    refine ⟨u.re, -u.im, v.re, -v.im, ?_, ?_, ?_⟩
    · have := Complex.normSq_pos.mpr hu; simp [Complex.normSq_apply] at this; linarith
    · have := Complex.normSq_pos.mpr hv; simp [Complex.normSq_apply] at this; linarith
    · rw [skewForm_quadricOmega_eq_zero_iff]
      have hu' : (u.re : ℂ) - ((-u.im : ℝ) : ℂ) * I = u := by apply Complex.ext <;> simp
      have hv' : (v.re : ℂ) - ((-v.im : ℝ) : ℂ) * I = v := by apply Complex.ext <;> simp
      rw [hu', hv']
      exact ⟨h1, h2, h3, h4⟩
  by_cases heg : blkEp A * blkGp A = 0
  · have hbd0 : blkB A * star (blkD A) = 0 := by
      have h0 : blkEp A * star (blkGp A) = 0 := by
        rcases mul_eq_zero.mp heg with he | hg
        · simp [he]
        · simp [hg]
      rw [hE3, h0, mul_zero]
    have hbd : blkB A = 0 ∧ blkD A = 0 := by
      rcases mul_eq_zero.mp hbd0 with hb | hd
      · have hd' : blkD A = 0 := by
          rw [hb, norm_zero, zero_mul] at hE1
          exact norm_eq_zero.mp ((mul_eq_zero.mp hE1).resolve_left (norm_ne_zero_iff.mpr hbp_ne))
        exact ⟨hb, hd'⟩
      · have hd' : blkD A = 0 := by simpa using hd
        have hb' : blkB A = 0 := by
          rw [hd', norm_zero, mul_zero] at hE1
          exact norm_eq_zero.mp ((mul_eq_zero.mp hE1.symm).resolve_right (norm_ne_zero_iff.mpr hdp_ne))
        exact ⟨hb', hd'⟩
    by_cases hg0 : blkGp A = 0
    · let u : ℂ := if blkEp A = 0 then 1 else star (blkEp A)
      have hu : u ≠ 0 := by
        dsimp [u]; split_ifs with he
        · exact one_ne_zero
        · simpa using he
      have hue : (u * blkEp A).im = 0 := by
        dsimp [u]; split_ifs with he
        · simp [he]
        · rw [conj_mul_self_eq]; simp
      refine ⟨u, star (u * blkBp A) / blkDp A, hu,
        div_ne_zero (by simp [hu, hbp_ne]) hdp_ne, hue, by simp [hg0],
        by simp [hbd.1, hbd.2], ?_⟩
      rw [div_mul_cancel₀ _ hdp_ne, star_star]
    · have he0 : blkEp A = 0 := (mul_eq_zero.mp heg).resolve_right hg0
      refine ⟨star (star (blkGp A) * blkDp A) / blkBp A, star (blkGp A),
        div_ne_zero (by simp [hg0, hdp_ne]) hbp_ne, by simpa using hg0,
        by simp [he0], by rw [star_mul_self_eq]; simp,
        by simp [hbd.1, hbd.2], by rw [div_mul_cancel₀ _ hbp_ne]⟩
  · have he_ne : blkEp A ≠ 0 := left_ne_zero_of_mul heg
    have hg_ne : blkGp A ≠ 0 := right_ne_zero_of_mul heg
    have ht_pos : 0 < t := lt_of_le_of_ne ht0 (fun h0 => heg (by rw [hE2, ← h0]; simp))
    let μ : ℝ := t * Complex.normSq (blkBp A) / Complex.normSq (blkGp A)
    have hμ_pos : 0 < μ := div_pos (mul_pos ht_pos (Complex.normSq_pos.mpr hbp_ne))
      (Complex.normSq_pos.mpr hg_ne)
    let u : ℂ := star (blkEp A)
    let v : ℂ := (μ : ℂ) * star (blkGp A)
    have hu : u ≠ 0 := by simpa [u] using he_ne
    have hv : v ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr hμ_pos.ne') (by simpa using hg_ne)
    have hue : (u * blkEp A).im = 0 := by dsimp [u]; rw [conj_mul_self_eq]; simp
    have hvg : (v * blkGp A).im = 0 := by
      dsimp [v]; rw [mul_assoc, conj_mul_self_eq]; simp
    have hbp_eq : u * blkBp A = star (v * blkDp A) := by
      have hstarE2 : star (blkEp A) * star (blkGp A) =
          (t : ℂ) * (star (blkBp A) * star (blkDp A)) := by
        have h := congrArg star hE2
        simpa [star_mul, Complex.star_def, mul_comm, mul_left_comm, mul_assoc] using h
      have hsg_ne : star (blkGp A) ≠ 0 := by simpa using hg_ne
      apply mul_right_cancel₀ hsg_ne
      calc
        u * blkBp A * star (blkGp A) = (star (blkEp A) * star (blkGp A)) * blkBp A := by
          dsimp [u]; ring
        _ = (t : ℂ) * (blkBp A * star (blkBp A)) * star (blkDp A) := by
          rw [hstarE2]; ring
        _ = (t : ℂ) * (Complex.normSq (blkBp A) : ℂ) * star (blkDp A) := by
          rw [mul_star_self_eq]
        _ = (μ : ℂ) * (Complex.normSq (blkGp A) : ℂ) * star (blkDp A) := by
          dsimp [μ]; push_cast; field_simp [(Complex.normSq_pos.mpr hg_ne).ne']
        _ = (μ : ℂ) * (blkGp A * star (blkGp A)) * star (blkDp A) := by
          rw [mul_star_self_eq]
        _ = star (v * blkDp A) * star (blkGp A) := by
          have hvst : star (v * blkDp A) = (μ : ℂ) * blkGp A * star (blkDp A) := by
            simp only [v, Complex.star_def, map_mul, Complex.conj_ofReal, RingHomCompTriple.comp_apply,
              RingHom.id_apply]
          rw [hvst]; ring
    have hbd_eq : u * blkB A = v * blkD A := by
      by_cases hd0 : blkD A = 0
      · have hb0 : blkB A = 0 := by
          rw [hd0, norm_zero, mul_zero] at hE1
          exact norm_eq_zero.mp ((mul_eq_zero.mp hE1.symm).resolve_right (norm_ne_zero_iff.mpr hdp_ne))
        simp [hb0, hd0]
      · have hsd_ne : star (blkD A) ≠ 0 := by simpa using hd0
        have hnorm_eg : ‖blkEp A‖ * ‖blkGp A‖ = t * (‖blkBp A‖ * ‖blkDp A‖) := by
          have h := congrArg norm hE2
          simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ht0] at h
          linarith
        have hnorm_bd : ‖blkB A‖ * ‖blkD A‖ = s * (‖blkEp A‖ * ‖blkGp A‖) := by
          have h := congrArg norm hE3
          simp only [norm_mul, norm_star, Complex.norm_real, Real.norm_eq_abs,
            abs_of_nonneg hs0] at h
          linarith
        have hnd_sq : Complex.normSq (blkD A) = s * t * Complex.normSq (blkDp A) := by
          have h1 : ‖blkBp A‖ * ‖blkD A‖ ^ 2 = s * t * (‖blkBp A‖ * ‖blkDp A‖ ^ 2) := by
            calc
              ‖blkBp A‖ * ‖blkD A‖ ^ 2 = (‖blkBp A‖ * ‖blkD A‖) * ‖blkD A‖ := by ring
              _ = (‖blkB A‖ * ‖blkDp A‖) * ‖blkD A‖ := by rw [hE1]
              _ = (‖blkB A‖ * ‖blkD A‖) * ‖blkDp A‖ := by ring
              _ = s * (‖blkEp A‖ * ‖blkGp A‖) * ‖blkDp A‖ := by rw [hnorm_bd]
              _ = s * (t * (‖blkBp A‖ * ‖blkDp A‖)) * ‖blkDp A‖ := by rw [hnorm_eg]
              _ = s * t * (‖blkBp A‖ * ‖blkDp A‖ ^ 2) := by ring
          have h2 : ‖blkD A‖ ^ 2 = s * t * ‖blkDp A‖ ^ 2 :=
            mul_left_cancel₀ (norm_ne_zero_iff.mpr hbp_ne) (by linarith)
          simpa only [Complex.normSq_eq_norm_sq] using h2
        have hneg_sq : Complex.normSq (blkEp A) * Complex.normSq (blkGp A) =
            t ^ 2 * (Complex.normSq (blkBp A) * Complex.normSq (blkDp A)) := by
          have h := congrArg Complex.normSq hE2
          simpa [map_mul, Complex.normSq_ofReal, pow_two, mul_assoc, mul_left_comm, mul_comm] using h
        apply mul_right_cancel₀ hsd_ne
        calc
          u * blkB A * star (blkD A) = star (blkEp A) * (blkB A * star (blkD A)) := by
            dsimp [u]; ring
          _ = (s : ℂ) * (star (blkEp A) * blkEp A) * star (blkGp A) := by
            rw [hE3]; ring
          _ = (s : ℂ) * (Complex.normSq (blkEp A) : ℂ) * star (blkGp A) := by
            rw [star_mul_self_eq]
          _ = ((μ * Complex.normSq (blkD A) : ℝ) : ℂ) * star (blkGp A) := by
            congr 1
            have hreal : s * Complex.normSq (blkEp A) = μ * Complex.normSq (blkD A) := by
              dsimp [μ]; rw [hnd_sq]
              field_simp [(Complex.normSq_pos.mpr hg_ne).ne']
              linear_combination s * hneg_sq
            exact_mod_cast hreal
          _ = (μ : ℂ) * star (blkGp A) * (blkD A * star (blkD A)) := by
            rw [mul_star_self_eq]; push_cast; ring
          _ = v * blkD A * star (blkD A) := by dsimp [v]; ring
    exact ⟨u, v, hu, hv, hue, hvg, hbd_eq, hbp_eq⟩

/-! ### Part 2: Simple spectral normal form and §2.5 Ω-gauge -/

/-- Any symmetric matrix symmetrizing a simple `spectralBlocks a b c d` is a `quadricOmega`. -/
public theorem spectral_symmetrizer_eq_quadricOmega (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (Ω : Mat) (hΩ : Ω.IsSymm)
    (hM : Ω * spectralBlocks a b c d = (spectralBlocks a b c d).transpose * Ω) :
    Ω = quadricOmega (Ω 0 0) (Ω 0 1) (Ω 2 2) (Ω 2 3) := by
  have hs (i j : Fin 4) : Ω j i = Ω i j := congrFun (congrFun hΩ.eq i) j
  have hm (i j : Fin 4) : (Ω * spectralBlocks a b c d) i j =
      ((spectralBlocks a b c d).transpose * Ω) i j := congrFun (congrFun hM i) j
  have h00 := hm 0 0
  have h22 := hm 2 2
  have h02 := hm 0 2
  have h03 := hm 0 3
  have h12 := hm 1 2
  have h13 := hm 1 3
  simp only [spectralBlocks, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
    zero_mul, mul_zero, zero_add, add_zero] at h00 h22 h02 h03 h12 h13
  have h11 : Ω 1 1 = -Ω 0 0 := by
    have h01' := hm 0 1
    simp only [spectralBlocks, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, mul_zero, add_zero] at h01'
    have : b * (Ω 0 0 + Ω 1 1) = 0 := by linarith
    exact eq_neg_of_add_eq_zero_right ((mul_eq_zero.mp this).resolve_left hb.ne')
  have h33 : Ω 3 3 = -Ω 2 2 := by
    have h23' := hm 2 3
    simp only [spectralBlocks, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      zero_mul, mul_zero, zero_add, add_zero] at h23'
    have : d * (Ω 2 2 + Ω 3 3) = 0 := by linarith
    exact eq_neg_of_add_eq_zero_right ((mul_eq_zero.mp this).resolve_left hd.ne')
  have hdisc : ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) ≠ 0 := by
    have h1 : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
      rcases hne with h | h
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
    exact (mul_pos h1 (by positivity)).ne'
  have heq02 : (c - a) * Ω 0 2 + d * Ω 0 3 - b * Ω 1 2 = 0 := by linarith
  have heq03 : -d * Ω 0 2 + (c - a) * Ω 0 3 - b * Ω 1 3 = 0 := by linarith
  have heq12 : b * Ω 0 2 + (c - a) * Ω 1 2 + d * Ω 1 3 = 0 := by linarith
  have heq13 : b * Ω 0 3 - d * Ω 1 2 + (c - a) * Ω 1 3 = 0 := by linarith
  have hz02 : Ω 0 2 = 0 := (mul_eq_zero.mp (by
    linear_combination
      ((c - a) * ((a - c) ^ 2 + b ^ 2 + d ^ 2)) * heq02 +
      (-d * ((a - c) ^ 2 - b ^ 2 + d ^ 2)) * heq03 +
      (b * ((a - c) ^ 2 + b ^ 2 - d ^ 2)) * heq12 +
      (-2 * b * d * (c - a)) * heq13 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * Ω 0 2 = 0)).resolve_left hdisc
  have hz03 : Ω 0 3 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (d * ((a - c) ^ 2 - b ^ 2 + d ^ 2)) * heq02 +
      ((c - a) * ((a - c) ^ 2 + b ^ 2 + d ^ 2)) * heq03 +
      (2 * b * d * (c - a)) * heq12 +
      (b * ((a - c) ^ 2 + b ^ 2 - d ^ 2)) * heq13 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * Ω 0 3 = 0)).resolve_left hdisc
  have hz12 : Ω 1 2 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (-b * ((a - c) ^ 2 + b ^ 2 - d ^ 2)) * heq02 +
      (2 * b * d * (c - a)) * heq03 +
      ((c - a) * ((a - c) ^ 2 + b ^ 2 + d ^ 2)) * heq12 +
      (-d * ((a - c) ^ 2 - b ^ 2 + d ^ 2)) * heq13 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * Ω 1 2 = 0)).resolve_left hdisc
  have hz13 : Ω 1 3 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (-2 * b * d * (c - a)) * heq02 +
      (-b * ((a - c) ^ 2 + b ^ 2 - d ^ 2)) * heq03 +
      (d * ((a - c) ^ 2 - b ^ 2 + d ^ 2)) * heq12 +
      ((c - a) * ((a - c) ^ 2 + b ^ 2 + d ^ 2)) * heq13 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * Ω 1 3 = 0)).resolve_left hdisc
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [quadricOmega, h11, h33, hs 0 1, hs 2 3, hs 0 2, hs 0 3, hs 1 2, hs 1 3,
      hz02, hz03, hz12, hz13]

/-- Real basis matrix with columns `(Re f₁, -Im f₁, Re f₂, -Im f₂)`. -/
def realBasisOfEigenpairs (f₁ f₂ : Fin 4 → ℂ) : Mat :=
  Matrix.of fun i j =>
    match j with
    | 0 => (f₁ i).re
    | 1 => -(f₁ i).im
    | 2 => (f₂ i).re
    | 3 => -(f₂ i).im

/-- Complexification of a real 4×4 matrix. -/
abbrev cMat (M : Mat) : Matrix (Fin 4) (Fin 4) ℂ :=
  M.map Complex.ofRealHom

private theorem cMat_mul (A B : Mat) : cMat (A * B) = cMat A * cMat B := by
  exact (RingHom.mapMatrix Complex.ofRealHom).map_mul A B

private theorem cMat_transpose (A : Mat) : (cMat A).transpose = cMat A.transpose := by
  ext i j; rfl

private theorem cMat_mulVec_star (M : Mat) (v : Fin 4 → ℂ) :
    cMat M *ᵥ star v = star (cMat M *ᵥ v) := by
  ext i
  simp [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

private theorem continuous_cMat {f : ℝ → Mat} (hf : Continuous f) :
    Continuous (fun t => cMat (f t)) := by
  apply continuous_pi; intro i; apply continuous_pi; intro j
  exact Complex.continuous_ofReal.comp ((continuous_apply j).comp ((continuous_apply i).comp hf))

private theorem realBasisOfEigenpairs_mulVec_std (f₁ f₂ : Fin 4 → ℂ) :
    cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ (![1, -I, 0, 0] : Fin 4 → ℂ) = f₁ ∧
    cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ (![1, I, 0, 0] : Fin 4 → ℂ) = star f₁ ∧
    cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ (![0, 0, 1, -I] : Fin 4 → ℂ) = f₂ ∧
    cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ (![0, 0, 1, I] : Fin 4 → ℂ) = star f₂ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> apply Complex.ext <;>
    simp [cMat, realBasisOfEigenpairs, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

private theorem eigenvectors_four_linearIndependent {M : Matrix (Fin 4) (Fin 4) ℂ}
    {μ : Fin 4 → ℂ} {v : Fin 4 → Fin 4 → ℂ}
    (hμ : Function.Injective μ) (hv : ∀ k, v k ≠ 0) (heig : ∀ k, M *ᵥ v k = μ k • v k) :
    LinearIndependent ℂ v := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have hact (a : ℂ) (d : Fin 4 → ℂ) :
      (M - a • 1) *ᵥ (∑ i : Fin 4, d i • v i) = ∑ i : Fin 4, ((μ i - a) * d i) • v i := by
    rw [Matrix.mulVec_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Matrix.mulVec_smul, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, heig i,
      ← sub_smul, smul_smul, mul_comm]
  have hkill3 (a b d : ℂ) :
      ∑ i : Fin 4, ((μ i - a) * (μ i - b) * (μ i - d) * c i) • v i = 0 := by
    have h1 := congrArg (fun x => (M - a • 1) *ᵥ ((M - b • 1) *ᵥ ((M - d • 1) *ᵥ x))) hc
    rw [hact d, hact b, hact a, Matrix.mulVec_zero, Matrix.mulVec_zero, Matrix.mulVec_zero] at h1
    simpa [mul_assoc] using h1
  have hsolve (k a b d : Fin 4) (hka : k ≠ a) (hkb : k ≠ b) (hkd : k ≠ d)
      (hcov : ∀ i : Fin 4, i = k ∨ i = a ∨ i = b ∨ i = d) : c k = 0 := by
    have h3 := hkill3 (μ a) (μ b) (μ d)
    have hterm : ∑ i : Fin 4, ((μ i - μ a) * (μ i - μ b) * (μ i - μ d) * c i) • v i =
        ((μ k - μ a) * (μ k - μ b) * (μ k - μ d) * c k) • v k := by
      rw [Finset.sum_eq_single k]
      · intro i _ hik
        rcases hcov i with rfl | rfl | rfl | rfl
        · exact absurd rfl hik
        · simp
        · simp
        · simp
      · intro hk; exact absurd (Finset.mem_univ k) hk
    rw [hterm] at h3
    have hp : (μ k - μ a) * (μ k - μ b) * (μ k - μ d) ≠ 0 :=
      mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr (fun h => hka (hμ h)))
        (sub_ne_zero.mpr (fun h => hkb (hμ h)))) (sub_ne_zero.mpr (fun h => hkd (hμ h)))
    exact (mul_eq_zero.mp ((smul_eq_zero.mp h3).resolve_right (hv k))).resolve_left hp
  intro k
  fin_cases k
  · exact hsolve 0 1 2 3 (by decide) (by decide) (by decide) (fun i => by fin_cases i <;> simp)
  · exact hsolve 1 0 2 3 (by decide) (by decide) (by decide) (fun i => by fin_cases i <;> simp)
  · exact hsolve 2 0 1 3 (by decide) (by decide) (by decide) (fun i => by fin_cases i <;> simp)
  · exact hsolve 3 0 1 2 (by decide) (by decide) (by decide) (fun i => by fin_cases i <;> simp)

/-- Conjugating a real 4×4 matrix with two distinct upper-half-plane eigenpairs
into `spectralBlocks m₁.re m₁.im m₂.re m₂.im`. -/
public theorem realBasisOfEigenpairs_spec (M : Mat) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ)
    (hm₁ : 0 < m₁.im) (hm₂ : 0 < m₂.im) (hne : m₁ ≠ m₂)
    (hf₁ : f₁ ≠ 0) (hf₂ : f₂ ≠ 0)
    (he₁ : cMat M *ᵥ f₁ = m₁ • f₁) (he₂ : cMat M *ᵥ f₂ = m₂ • f₂) :
    let P := realBasisOfEigenpairs f₁ f₂
    P.det ≠ 0 ∧
      P⁻¹ * M * P = spectralBlocks m₁.re m₁.im m₂.re m₂.im := by
  let P := realBasisOfEigenpairs f₁ f₂
  have he₁' : cMat M *ᵥ star f₁ = star m₁ • star f₁ := by
    rw [cMat_mulVec_star, he₁, star_smul]
  have he₂' : cMat M *ᵥ star f₂ = star m₂ • star f₂ := by
    rw [cMat_mulVec_star, he₂, star_smul]
  have hμ_inj : Function.Injective (![m₁, star m₁, m₂, star m₂] : Fin 4 → ℂ) := by
    intro i j hij
    have hne1 : m₁ ≠ star m₁ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hne2 : m₂ ≠ star m₂ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hne12' : m₁ ≠ star m₂ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hne21' : m₂ ≠ star m₁ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hne12s : star m₁ ≠ star m₂ := fun h => hne (by simpa using congrArg star h)
    fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
      first | exact absurd hij hne | exact absurd hij.symm hne
            | exact absurd hij hne1 | exact absurd hij.symm hne1
            | exact absurd hij hne2 | exact absurd hij.symm hne2
            | exact absurd hij hne12' | exact absurd hij.symm hne12'
            | exact absurd hij hne21' | exact absurd hij.symm hne21'
            | exact absurd hij hne12s | exact absurd hij.symm hne12s
  have hli : LinearIndependent ℂ (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) := by
    apply eigenvectors_four_linearIndependent (M := cMat M) hμ_inj
    · intro k; fin_cases k <;> simp [hf₁, hf₂]
    · intro k; fin_cases k <;> simp [he₁, he₁', he₂, he₂']
  have hPdet : P.det ≠ 0 := by
    intro h0
    have hPc0 : (cMat P).det = 0 := by
      change (RingHom.mapMatrix Complex.ofRealHom P).det = 0
      rw [← RingHom.map_det, h0, map_zero]
    obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hPc0
    obtain ⟨h1, h2, h3, h4⟩ := realBasisOfEigenpairs_mulVec_std f₁ f₂
    let c₀ : ℂ := (w 0 + I * w 1) / 2
    let c₁ : ℂ := (w 0 - I * w 1) / 2
    let c₂ : ℂ := (w 2 + I * w 3) / 2
    let c₃ : ℂ := (w 2 - I * w 3) / 2
    have hw_eq : w = c₀ • ![1, -I, 0, 0] + c₁ • ![1, I, 0, 0] +
        c₂ • ![0, 0, 1, -I] + c₃ • ![0, 0, 1, I] := by
      ext i; fin_cases i <;> simp [c₀, c₁, c₂, c₃] <;> ring_nf <;> simp [Complex.I_sq]
    have hcomb : ∑ k : Fin 4, (![c₀, c₁, c₂, c₃] : Fin 4 → ℂ) k •
        (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) k = 0 := by
      have hPw : cMat P *ᵥ w = c₀ • f₁ + c₁ • star f₁ + c₂ • f₂ + c₃ • star f₂ := by
        rw [hw_eq, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_add,
          Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul]
        change c₀ • (cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ ![1, -I, 0, 0]) +
          c₁ • (cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ ![1, I, 0, 0]) +
          c₂ • (cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ ![0, 0, 1, -I]) +
          c₃ • (cMat (realBasisOfEigenpairs f₁ f₂) *ᵥ ![0, 0, 1, I]) = _
        rw [h1, h2, h3, h4]
      rw [Fin.sum_univ_four]
      simpa only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, ← hPw] using hw_ker
    have hc0 := Fintype.linearIndependent_iff.mp hli ![c₀, c₁, c₂, c₃] hcomb
    have h0' : c₀ = 0 := hc0 0
    have h1' : c₁ = 0 := hc0 1
    have h2' : c₂ = 0 := hc0 2
    have h3' : c₃ = 0 := hc0 3
    apply hw_ne
    rw [hw_eq, h0', h1', h2', h3']
    simp
  have hMP : M * P = P * spectralBlocks m₁.re m₁.im m₂.re m₂.im := by
    have hMP_c : cMat (M * P) = cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) := by
      have hbasis_eq (v : Fin 4 → ℂ) (hv : v ∈ ({![1, -I, 0, 0], ![1, I, 0, 0],
          ![0, 0, 1, -I], ![0, 0, 1, I]} : Set (Fin 4 → ℂ))) :
          cMat (M * P) *ᵥ v = cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ v := by
        obtain ⟨h1, h2, h3, h4⟩ := realBasisOfEigenpairs_mulVec_std f₁ f₂
        rw [cMat_mul, cMat_mul, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
        rcases hv with rfl | rfl | rfl | rfl
        · rw [h1, he₁]
          have hs : cMat (spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ ![1, -I, 0, 0] =
              m₁ • ![1, -I, 0, 0] := by
            ext i; fin_cases i <;> apply Complex.ext <;>
              simp [cMat, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
          rw [hs, Matrix.mulVec_smul, h1]
        · rw [h2, he₁']
          have hs : cMat (spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ ![1, I, 0, 0] =
              star m₁ • ![1, I, 0, 0] := by
            ext i; fin_cases i <;> apply Complex.ext <;>
              simp [cMat, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
          rw [hs, Matrix.mulVec_smul, h2]
        · rw [h3, he₂]
          have hs : cMat (spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ ![0, 0, 1, -I] =
              m₂ • ![0, 0, 1, -I] := by
            ext i; fin_cases i <;> apply Complex.ext <;>
              simp [cMat, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
          rw [hs, Matrix.mulVec_smul, h3]
        · rw [h4, he₂']
          have hs : cMat (spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ ![0, 0, 1, I] =
              star m₂ • ![0, 0, 1, I] := by
            ext i; fin_cases i <;> apply Complex.ext <;>
              simp [cMat, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
          rw [hs, Matrix.mulVec_smul, h4]
      have hstd (j : Fin 4) : cMat (M * P) *ᵥ Pi.single j 1 =
          cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ Pi.single j 1 := by
        have h0 := hbasis_eq ![1, -I, 0, 0] (by simp)
        have h1 := hbasis_eq ![1, I, 0, 0] (by simp)
        have h2 := hbasis_eq ![0, 0, 1, -I] (by simp)
        have h3 := hbasis_eq ![0, 0, 1, I] (by simp)
        fin_cases j
        · change cMat (M * P) *ᵥ (Pi.single (0 : Fin 4) 1) =
            cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ (Pi.single (0 : Fin 4) 1)
          have he : (Pi.single (0 : Fin 4) 1 : Fin 4 → ℂ) =
              (1 / 2 : ℂ) • ![1, -I, 0, 0] + (1 / 2 : ℂ) • ![1, I, 0, 0] := by
            ext i; fin_cases i <;> simp ; ring
          rw [he, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
            Matrix.mulVec_smul, Matrix.mulVec_smul, h0, h1]
        · change cMat (M * P) *ᵥ (Pi.single (1 : Fin 4) 1) =
            cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ (Pi.single (1 : Fin 4) 1)
          have he : (Pi.single (1 : Fin 4) 1 : Fin 4 → ℂ) =
              (I / 2 : ℂ) • ![1, -I, 0, 0] + (-I / 2 : ℂ) • ![1, I, 0, 0] := by
            ext i; fin_cases i <;> simp <;> ring_nf ; simp [Complex.I_sq]
          rw [he, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
            Matrix.mulVec_smul, Matrix.mulVec_smul, h0, h1]
        · change cMat (M * P) *ᵥ (Pi.single (2 : Fin 4) 1) =
            cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ (Pi.single (2 : Fin 4) 1)
          have he : (Pi.single (2 : Fin 4) 1 : Fin 4 → ℂ) =
              (1 / 2 : ℂ) • ![0, 0, 1, -I] + (1 / 2 : ℂ) • ![0, 0, 1, I] := by
            ext i; fin_cases i <;> simp ; ring
          rw [he, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
            Matrix.mulVec_smul, Matrix.mulVec_smul, h2, h3]
        · change cMat (M * P) *ᵥ (Pi.single (3 : Fin 4) 1) =
            cMat (P * spectralBlocks m₁.re m₁.im m₂.re m₂.im) *ᵥ (Pi.single (3 : Fin 4) 1)
          have he : (Pi.single (3 : Fin 4) 1 : Fin 4 → ℂ) =
              (I / 2 : ℂ) • ![0, 0, 1, -I] + (-I / 2 : ℂ) • ![0, 0, 1, I] := by
            ext i; fin_cases i <;> simp <;> ring_nf ; simp [Complex.I_sq]
          rw [he, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
            Matrix.mulVec_smul, Matrix.mulVec_smul, h2, h3]
      ext i j
      have h := congrFun (hstd j) i
      simpa only [Matrix.mulVec_single, MulOpposite.op_one, one_smul, Matrix.col_apply] using h
    ext i j
    exact Complex.ofReal_injective (congrFun (congrFun hMP_c i) j)
  refine ⟨hPdet, ?_⟩
  rw [Matrix.mul_assoc, hMP, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mul]

/-- The Hermitian sesquilinear form `h_S(x, y) = xᵀ S ȳ` associated to a real matrix `S`. -/
def hForm (S : Mat) (x y : Fin 4 → ℂ) : ℂ :=
  x ⬝ᵥ (cMat S *ᵥ star y)

public theorem hForm_self_im (S : Mat) (hS : S.IsSymm) (x : Fin 4 → ℂ) :
    (hForm S x x).im = 0 := by
  have hst : star (hForm S x x) = hForm S x x := by
    have h1 : star (hForm S x x) = star x ⬝ᵥ (cMat S *ᵥ x) := by
      simp [hForm, cMat, dotProduct, Matrix.mulVec, Fin.sum_univ_four]
    rw [h1, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose, hS.eq,
      dotProduct_comm]
    rfl
  have := congrArg Complex.im hst
  simp at this
  linarith

public theorem hForm_star (S : Mat) (hS : S.IsSymm) (x : Fin 4 → ℂ) :
    hForm S (star x) (star x) = hForm S x x := by
  simp only [hForm, star_star]
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose, hS.eq, dotProduct_comm]

public theorem hForm_add_left (S : Mat) (x₁ x₂ y : Fin 4 → ℂ) :
    hForm S (x₁ + x₂) y = hForm S x₁ y + hForm S x₂ y := by
  simp [hForm, add_dotProduct]

public theorem hForm_add_right (S : Mat) (x y₁ y₂ : Fin 4 → ℂ) :
    hForm S x (y₁ + y₂) = hForm S x y₁ + hForm S x y₂ := by
  simp [hForm, Matrix.mulVec_add, dotProduct_add]

public theorem hForm_smul_left (S : Mat) (c : ℂ) (x y : Fin 4 → ℂ) :
    hForm S (c • x) y = c * hForm S x y := by
  simp [hForm, smul_dotProduct]

public theorem hForm_smul_right (S : Mat) (c : ℂ) (x y : Fin 4 → ℂ) :
    hForm S x (c • y) = star c * hForm S x y := by
  simp [hForm, star_smul, Matrix.mulVec_smul, dotProduct_smul]

public theorem hForm_symm_swap (S : Mat) (hS : S.IsSymm) (x y : Fin 4 → ℂ) :
    hForm S y x = star (hForm S x y) := by
  have h1 : star (hForm S x y) = star x ⬝ᵥ (cMat S *ᵥ y) := by
    simp [hForm, cMat, dotProduct, Matrix.mulVec, Fin.sum_univ_four]
  rw [h1, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose, hS.eq,
    dotProduct_comm]
  rfl

private theorem hForm_neg (S : Mat) (x y : Fin 4 → ℂ) :
    hForm (-S) x y = -hForm S x y := by
  have hm : cMat (-S) = -cMat S := by ext i j; simp [cMat]
  simp only [hForm, hm, Matrix.neg_mulVec, dotProduct_neg]

/-- §2.5 isotropy: `h_Ω` and `h_{Ω M}` vanish identically on `span_ℂ(f₁, star f₂)`. -/
public theorem hForm_vanish_on_Wminus (M Ω : Mat) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ)
    (_hΩ : Ω.IsSymm) (hΩM : Ω * M = M.transpose * Ω)
    (hm₁ : 0 < m₁.im) (hm₂ : 0 < m₂.im) (hne : m₁ ≠ m₂)
    (he₁ : cMat M *ᵥ f₁ = m₁ • f₁) (he₂ : cMat M *ᵥ f₂ = m₂ • f₂) :
    ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm Ω (α₁ • f₁ + β₁ • star f₂) (α₂ • f₁ + β₂ • star f₂) = 0 ∧
      hForm (Ω * M) (α₁ • f₁ + β₁ • star f₂) (α₂ • f₁ + β₂ • star f₂) = 0 := by
  have hpair (u v : Fin 4 → ℂ) (μ ν : ℂ) (hμν : μ ≠ ν)
      (hu : cMat M *ᵥ u = μ • u) (hv : cMat M *ᵥ v = ν • v) :
      u ⬝ᵥ (cMat Ω *ᵥ v) = 0 ∧ u ⬝ᵥ (cMat (Ω * M) *ᵥ v) = 0 := by
    have h1 : μ * (u ⬝ᵥ (cMat Ω *ᵥ v)) = ν * (u ⬝ᵥ (cMat Ω *ᵥ v)) := by
      calc
        μ * (u ⬝ᵥ (cMat Ω *ᵥ v)) = (μ • u) ⬝ᵥ (cMat Ω *ᵥ v) := by simp [smul_dotProduct]
        _ = (cMat M *ᵥ u) ⬝ᵥ (cMat Ω *ᵥ v) := by rw [hu]
        _ = u ⬝ᵥ ((cMat M).transpose *ᵥ (cMat Ω *ᵥ v)) := by
          rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, dotProduct_comm]
        _ = u ⬝ᵥ (cMat (M.transpose * Ω) *ᵥ v) := by
          rw [cMat_transpose, Matrix.mulVec_mulVec, ← cMat_mul]
        _ = u ⬝ᵥ (cMat (Ω * M) *ᵥ v) := by rw [hΩM]
        _ = u ⬝ᵥ (cMat Ω *ᵥ (cMat M *ᵥ v)) := by rw [cMat_mul, ← Matrix.mulVec_mulVec]
        _ = u ⬝ᵥ (cMat Ω *ᵥ (ν • v)) := by rw [hv]
        _ = ν * (u ⬝ᵥ (cMat Ω *ᵥ v)) := by simp [Matrix.mulVec_smul, dotProduct_smul]
    have h0 : u ⬝ᵥ (cMat Ω *ᵥ v) = 0 := by
      have : (μ - ν) * (u ⬝ᵥ (cMat Ω *ᵥ v)) = 0 := by linear_combination h1
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hμν)
    refine ⟨h0, ?_⟩
    rw [cMat_mul, ← Matrix.mulVec_mulVec, hv, Matrix.mulVec_smul, dotProduct_smul, h0, smul_zero]
  have he₁' : cMat M *ᵥ star f₁ = star m₁ • star f₁ := by
    rw [cMat_mulVec_star, he₁, star_smul]
  have he₂' : cMat M *ᵥ star f₂ = star m₂ • star f₂ := by
    rw [cMat_mulVec_star, he₂, star_smul]
  have h11 := hpair f₁ (star f₁) m₁ (star m₁)
    (fun h => by have := congrArg Complex.im h; simp at this; linarith) he₁ he₁'
  have h12 := hpair f₁ f₂ m₁ m₂ hne he₁ he₂
  have h21 := hpair (star f₂) (star f₁) (star m₂) (star m₁)
    (fun h => hne (by simpa using (congrArg star h).symm)) he₂' he₁'
  have h22 := hpair (star f₂) f₂ (star m₂) m₂
    (fun h => by have := congrArg Complex.im h; simp at this; linarith) he₂' he₂
  intro α₁ β₁ α₂ β₂
  constructor
  · simp only [hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right]
    simp only [hForm, star_star, h11.1, h12.1, h21.1, h22.1, mul_zero, add_zero]
  · simp only [hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right]
    simp only [hForm, star_star, h11.2, h12.2, h21.2, h22.2, mul_zero, add_zero]

private theorem hermitian_semidefinite_of_det_nonneg (g₁₁ g₂₂ : ℝ) (g₁₂ : ℂ)
    (hdet : 0 ≤ g₁₁ * g₂₂ - Complex.normSq g₁₂) :
    (∀ α β : ℂ, 0 ≤ g₁₁ * Complex.normSq α + 2 * (α * star β * g₁₂).re + g₂₂ * Complex.normSq β) ∨
    (∀ α β : ℂ, g₁₁ * Complex.normSq α + 2 * (α * star β * g₁₂).re + g₂₂ * Complex.normSq β ≤ 0) := by
  by_cases h1 : g₁₁ = 0
  · have hg12 : g₁₂ = 0 := by
      rw [h1, zero_mul, zero_sub] at hdet
      exact Complex.normSq_eq_zero.mp (le_antisymm (by linarith) (Complex.normSq_nonneg _))
    by_cases h2 : 0 ≤ g₂₂
    · left; intro α β; simp [h1, hg12]; exact mul_nonneg h2 (Complex.normSq_nonneg β)
    · right; intro α β; simp [h1, hg12]
      exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h2) (Complex.normSq_nonneg β)
  · have hid (α β : ℂ) :
        g₁₁ * (g₁₁ * Complex.normSq α + 2 * (α * star β * g₁₂).re + g₂₂ * Complex.normSq β) =
          Complex.normSq ((g₁₁ : ℂ) * α + star g₁₂ * β) +
            (g₁₁ * g₂₂ - Complex.normSq g₁₂) * Complex.normSq β := by
      simp [Complex.normSq_apply]; ring
    rcases lt_or_gt_of_ne h1 with hneg | hpos
    · right; intro α β
      have hge : 0 ≤ g₁₁ * (g₁₁ * Complex.normSq α + 2 * (α * star β * g₁₂).re +
          g₂₂ * Complex.normSq β) := by
        rw [hid]; exact add_nonneg (Complex.normSq_nonneg _) (mul_nonneg hdet (Complex.normSq_nonneg _))
      nlinarith
    · left; intro α β
      have hge : 0 ≤ g₁₁ * (g₁₁ * Complex.normSq α + 2 * (α * star β * g₁₂).re +
          g₂₂ * Complex.normSq β) := by
        rw [hid]; exact add_nonneg (Complex.normSq_nonneg _) (mul_nonneg hdet (Complex.normSq_nonneg _))
      nlinarith

private theorem exists_diagK_gauge (X Y Z T : ℝ)
    (hXY : 0 < X ^ 2 + Y ^ 2) (hZT : 0 < Z ^ 2 + T ^ 2) :
    ∃ α₁ β₁ α₂ β₂ : ℝ,
      0 < α₁ ^ 2 + β₁ ^ 2 ∧ 0 < α₂ ^ 2 + β₂ ^ 2 ∧
      (spectralBlocks α₁ β₁ α₂ β₂).transpose * quadricOmega X Y Z T *
        spectralBlocks α₁ β₁ α₂ β₂ = quadricOmega 1 0 1 0 := by
  let r₁ := Real.sqrt (X ^ 2 + Y ^ 2)
  let r₂ := Real.sqrt (Z ^ 2 + T ^ 2)
  have hr₁ : 0 < r₁ := Real.sqrt_pos.mpr hXY
  have hr₂ : 0 < r₂ := Real.sqrt_pos.mpr hZT
  have hr₁_sq : r₁ ^ 2 = X ^ 2 + Y ^ 2 := Real.sq_sqrt hXY.le
  have hr₂_sq : r₂ ^ 2 = Z ^ 2 + T ^ 2 := Real.sq_sqrt hZT.le
  obtain ⟨w₁, hw₁⟩ := exists_complex_sqrt_elem ⟨X, Y⟩
  obtain ⟨w₂, hw₂⟩ := exists_complex_sqrt_elem ⟨Z, T⟩
  have hw₁_re : w₁.re ^ 2 - w₁.im ^ 2 = X := by
    have := congrArg Complex.re hw₁; simp [pow_two] at this; linarith
  have hw₁_im : 2 * w₁.re * w₁.im = Y := by
    have := congrArg Complex.im hw₁; simp [pow_two] at this; linarith
  have hw₁_sum : w₁.re ^ 2 + w₁.im ^ 2 = r₁ := by
    have hsq : (w₁.re ^ 2 + w₁.im ^ 2) ^ 2 = r₁ ^ 2 := by
      rw [hr₁_sq, ← hw₁_re, ← hw₁_im]; ring
    nlinarith [sq_nonneg w₁.re, sq_nonneg w₁.im]
  have hw₂_re : w₂.re ^ 2 - w₂.im ^ 2 = Z := by
    have := congrArg Complex.re hw₂; simp [pow_two] at this; linarith
  have hw₂_im : 2 * w₂.re * w₂.im = T := by
    have := congrArg Complex.im hw₂; simp [pow_two] at this; linarith
  have hw₂_sum : w₂.re ^ 2 + w₂.im ^ 2 = r₂ := by
    have hsq : (w₂.re ^ 2 + w₂.im ^ 2) ^ 2 = r₂ ^ 2 := by
      rw [hr₂_sq, ← hw₂_re, ← hw₂_im]; ring
    nlinarith [sq_nonneg w₂.re, sq_nonneg w₂.im]
  refine ⟨w₁.re / r₁, w₁.im / r₁, w₂.re / r₂, w₂.im / r₂, ?_, ?_, ?_⟩
  · have : (w₁.re / r₁) ^ 2 + (w₁.im / r₁) ^ 2 = 1 / r₁ := by
      field_simp [hr₁.ne']; linarith
    rw [this]; positivity
  · have : (w₂.re / r₂) ^ 2 + (w₂.im / r₂) ^ 2 = 1 / r₂ := by
      field_simp [hr₂.ne']; linarith
    rw [this]; positivity
  · have h1_xx : ((w₁.re / r₁) ^ 2 - (w₁.im / r₁) ^ 2) * X + 2 * (w₁.re / r₁) * (w₁.im / r₁) * Y = 1 := by
      field_simp [hr₁.ne']; linear_combination X * hw₁_re + Y * hw₁_im - hr₁_sq
    have h1_xy : -2 * (w₁.re / r₁) * (w₁.im / r₁) * X + ((w₁.re / r₁) ^ 2 - (w₁.im / r₁) ^ 2) * Y = 0 := by
      field_simp [hr₁.ne']; linear_combination Y * hw₁_re - X * hw₁_im
    have h2_zz : ((w₂.re / r₂) ^ 2 - (w₂.im / r₂) ^ 2) * Z + 2 * (w₂.re / r₂) * (w₂.im / r₂) * T = 1 := by
      field_simp [hr₂.ne']; linear_combination Z * hw₂_re + T * hw₂_im - hr₂_sq
    have h2_zt : -2 * (w₂.re / r₂) * (w₂.im / r₂) * Z + ((w₂.re / r₂) ^ 2 - (w₂.im / r₂) ^ 2) * T = 0 := by
      field_simp [hr₂.ne']; linear_combination T * hw₂_re - Z * hw₂_im
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [spectralBlocks, quadricOmega, Matrix.mul_apply, Fin.sum_univ_four] <;>
      first | linear_combination h1_xx | linear_combination -h1_xx
            | linear_combination h1_xy | linear_combination h2_zz
            | linear_combination -h2_zz | linear_combination h2_zt

/-- **R34 §2.5**: at a simple slice `M` with common nonsingular symmetrizer `Ω`,
`Q^M_A ≤ 0` implies `h_{Ω A}` is semidefinite on `W_-(M) = span_ℂ(f₁, star f₂)`. -/
public theorem hForm_semidefinite_of_pfaffian_nonpos (M A Ω : Mat)
    (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ)
    (hm₁ : 0 < m₁.im) (hm₂ : 0 < m₂.im) (hne : m₁ ≠ m₂)
    (hf₁ : f₁ ≠ 0) (hf₂ : f₂ ≠ 0)
    (he₁ : cMat M *ᵥ f₁ = m₁ • f₁) (he₂ : cMat M *ᵥ f₂ = m₂ • f₂)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (hΩM : Ω * M = M.transpose * Ω) (hΩA : Ω * A = A.transpose * Ω)
    (hQ : ∀ X Y Z T : ℝ,
      pfaffian (skewForm (quadricOmega X Y Z T)
        ((realBasisOfEigenpairs f₁ f₂)⁻¹ * A * realBasisOfEigenpairs f₁ f₂)) ≤ 0) :
    (∀ α β : ℂ, 0 ≤ (hForm (Ω * A) (α • f₁ + β • star f₂) (α • f₁ + β • star f₂)).re) ∨
    (∀ α β : ℂ, (hForm (Ω * A) (α • f₁ + β • star f₂) (α • f₁ + β • star f₂)).re ≤ 0) := by
  let P := realBasisOfEigenpairs f₁ f₂
  have hne_ab : m₁.re ≠ m₂.re ∨ m₁.im ≠ m₂.im := by
    by_contra! heq; exact hne (Complex.ext heq.1 heq.2)
  obtain ⟨hPdet, hPMP⟩ := realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  change P.det ≠ 0 at hPdet
  let M₁ := spectralBlocks m₁.re m₁.im m₂.re m₂.im
  let Ω₁ := P.transpose * Ω * P
  let A₁ := P⁻¹ * A * P
  have hΩ₁_symm : Ω₁.IsSymm := by
    simp [Ω₁, Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, Matrix.mul_assoc]
  have hΩ₁_det : Ω₁.det ≠ 0 := by
    simp [Ω₁, Matrix.det_mul, hPdet, hΩdet]
  have hPinvP : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hPdet)
  have hPPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hPdet)
  have hΩ₁M₁ : Ω₁ * M₁ = M₁.transpose * Ω₁ := by
    have h1 : M₁ = P⁻¹ * M * P := hPMP.symm
    rw [h1]
    simp only [Ω₁, Matrix.transpose_mul, Matrix.mul_assoc]
    calc
      P.transpose * (Ω * (P * (P⁻¹ * (M * P))))
          = P.transpose * (Ω * ((P * P⁻¹) * (M * P))) := by simp only [Matrix.mul_assoc]
      _ = P.transpose * ((Ω * M) * P) := by rw [hPPinv, Matrix.one_mul, Matrix.mul_assoc]
      _ = P.transpose * ((M.transpose * Ω) * P) := by rw [hΩM]
      _ = P.transpose * (M.transpose * ((P⁻¹.transpose * P.transpose) * (Ω * P))) := by
        have hPt : P⁻¹.transpose * P.transpose = 1 := by
          rw [← Matrix.transpose_mul, hPPinv, Matrix.transpose_one]
        rw [hPt, Matrix.one_mul, Matrix.mul_assoc]
      _ = P.transpose * (M.transpose * (P⁻¹.transpose * (P.transpose * (Ω * P)))) := by
        simp only [Matrix.mul_assoc]
  have hΩ₁A₁ : Ω₁ * A₁ = A₁.transpose * Ω₁ := by
    simp only [Ω₁, A₁, Matrix.transpose_mul, Matrix.mul_assoc]
    calc
      P.transpose * (Ω * (P * (P⁻¹ * (A * P))))
          = P.transpose * (Ω * ((P * P⁻¹) * (A * P))) := by simp only [Matrix.mul_assoc]
      _ = P.transpose * ((Ω * A) * P) := by rw [hPPinv, Matrix.one_mul, Matrix.mul_assoc]
      _ = P.transpose * ((A.transpose * Ω) * P) := by rw [hΩA]
      _ = P.transpose * (A.transpose * ((P⁻¹.transpose * P.transpose) * (Ω * P))) := by
        have hPt : P⁻¹.transpose * P.transpose = 1 := by
          rw [← Matrix.transpose_mul, hPPinv, Matrix.transpose_one]
        rw [hPt, Matrix.one_mul, Matrix.mul_assoc]
      _ = P.transpose * (A.transpose * (P⁻¹.transpose * (P.transpose * (Ω * P)))) := by
        simp only [Matrix.mul_assoc]
  have hΩ₁_eq : Ω₁ = quadricOmega (Ω₁ 0 0) (Ω₁ 0 1) (Ω₁ 2 2) (Ω₁ 2 3) :=
    spectral_symmetrizer_eq_quadricOmega _ _ _ _ hm₁ hm₂ hne_ab Ω₁ hΩ₁_symm hΩ₁M₁
  have hXY : 0 < (Ω₁ 0 0) ^ 2 + (Ω₁ 0 1) ^ 2 := by
    rw [hΩ₁_eq, quadricOmega_det] at hΩ₁_det
    exact lt_of_le_of_ne (by positivity) (Ne.symm (left_ne_zero_of_mul hΩ₁_det))
  have hZT : 0 < (Ω₁ 2 2) ^ 2 + (Ω₁ 2 3) ^ 2 := by
    rw [hΩ₁_eq, quadricOmega_det] at hΩ₁_det
    exact lt_of_le_of_ne (by positivity) (Ne.symm (right_ne_zero_of_mul hΩ₁_det))
  obtain ⟨α₁, β₁, α₂, β₂, hα₁, hα₂, hGΩ⟩ :=
    exists_diagK_gauge (Ω₁ 0 0) (Ω₁ 0 1) (Ω₁ 2 2) (Ω₁ 2 3) hXY hZT
  let G := spectralBlocks α₁ β₁ α₂ β₂
  have hGdet_pos : 0 < G.det := by
    have hdet : G.det = (α₁ ^ 2 + β₁ ^ 2) * (α₂ ^ 2 + β₂ ^ 2) := by
      rw [Matrix.det_succ_row_zero]
      simp [G, spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
        Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hdet]; exact mul_pos hα₁ hα₂
  have hGdet : G.det ≠ 0 := hGdet_pos.ne'
  have hGinvG : G⁻¹ * G = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hGdet)
  have hGGinv : G * G⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hGdet)
  have hGinv_eq : G⁻¹ = spectralBlocks (α₁ / (α₁ ^ 2 + β₁ ^ 2)) (-β₁ / (α₁ ^ 2 + β₁ ^ 2))
      (α₂ / (α₂ ^ 2 + β₂ ^ 2)) (-β₂ / (α₂ ^ 2 + β₂ ^ 2)) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [G, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] <;>
      field_simp [hα₁.ne', hα₂.ne'] <;> ring
  let A₂ := G⁻¹ * A₁ * G
  have hΩ₂A₂ : skewForm (quadricOmega 1 0 1 0) A₂ = 0 := by
    have hGtΩ₁G : G.transpose * Ω₁ * G = quadricOmega 1 0 1 0 := by rwa [hΩ₁_eq]
    rw [← hGtΩ₁G, skewForm, sub_eq_zero]
    simp only [A₂, Matrix.transpose_mul, Matrix.mul_assoc]
    calc
      G.transpose * (Ω₁ * (G * (G⁻¹ * (A₁ * G))))
          = G.transpose * (Ω₁ * ((G * G⁻¹) * (A₁ * G))) := by simp only [Matrix.mul_assoc]
      _ = G.transpose * ((Ω₁ * A₁) * G) := by rw [hGGinv, Matrix.one_mul]; simp only [Matrix.mul_assoc]
      _ = G.transpose * ((A₁.transpose * Ω₁) * G) := by rw [hΩ₁A₁]
      _ = G.transpose * (A₁.transpose * ((G⁻¹.transpose * G.transpose) * (Ω₁ * G))) := by
        have hGt : G⁻¹.transpose * G.transpose = 1 := by
          rw [← Matrix.transpose_mul, hGGinv, Matrix.transpose_one]
        rw [hGt, Matrix.one_mul, Matrix.mul_assoc]
      _ = G.transpose * (A₁.transpose * (G⁻¹.transpose * (G.transpose * (Ω₁ * G)))) := by
        simp only [Matrix.mul_assoc]
  -- Evaluate Q_{A₂} at (u, v) = (I, -I) i.e. (X, Y, Z, T) = (0, -1, 0, 1)
  have hQ₂_test : pfaffian (skewForm (quadricOmega 0 (-1) 0 1) A₂) ≤ 0 := by
    let Ω_test : Mat := G⁻¹.transpose * quadricOmega 0 (-1) 0 1 * G⁻¹
    have hΩ_test_eq : ∃ X' Y' Z' T' : ℝ, Ω_test = quadricOmega X' Y' Z' T' := by
      refine ⟨(2 * α₁ * β₁) / (α₁ ^ 2 + β₁ ^ 2) ^ 2,
              (-(α₁ ^ 2 - β₁ ^ 2)) / (α₁ ^ 2 + β₁ ^ 2) ^ 2,
              (-(2 * α₂ * β₂)) / (α₂ ^ 2 + β₂ ^ 2) ^ 2,
              (α₂ ^ 2 - β₂ ^ 2) / (α₂ ^ 2 + β₂ ^ 2) ^ 2, ?_⟩
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [Ω_test, hGinv_eq, spectralBlocks, quadricOmega, Matrix.mul_apply,
          Fin.sum_univ_four] <;> field_simp [hα₁.ne', hα₂.ne'] <;> ring
    obtain ⟨X', Y', Z', T', hΩt⟩ := hΩ_test_eq
    have hcong : skewForm (quadricOmega 0 (-1) 0 1) A₂ =
        G.transpose * skewForm Ω_test A₁ * G := by
      have h1 : G.transpose * Ω_test * G = quadricOmega 0 (-1) 0 1 := by
        have hGt : G.transpose * G⁻¹.transpose = 1 := by
          rw [← Matrix.transpose_mul, hGinvG, Matrix.transpose_one]
        calc
          G.transpose * (G⁻¹.transpose * quadricOmega 0 (-1) 0 1 * G⁻¹) * G
              = (G.transpose * G⁻¹.transpose) * quadricOmega 0 (-1) 0 1 * (G⁻¹ * G) := by
            simp only [Matrix.mul_assoc]
          _ = quadricOmega 0 (-1) 0 1 := by rw [hGt, hGinvG, Matrix.one_mul, Matrix.mul_one]
      rw [← h1]
      simp only [skewForm, A₂, Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul,
        Matrix.mul_assoc]
      congr 1
      · calc
          G.transpose * (Ω_test * (G * (G⁻¹ * (A₁ * G))))
              = G.transpose * (Ω_test * ((G * G⁻¹) * (A₁ * G))) := by simp only [Matrix.mul_assoc]
          _ = G.transpose * (Ω_test * (A₁ * G)) := by rw [hGGinv, Matrix.one_mul]
      · have hGt : G⁻¹.transpose * G.transpose = 1 := by
          rw [← Matrix.transpose_mul, hGGinv, Matrix.transpose_one]
        calc
          G.transpose * (A₁.transpose * (G⁻¹.transpose * (G.transpose * (Ω_test * G))))
              = G.transpose * (A₁.transpose * ((G⁻¹.transpose * G.transpose) * (Ω_test * G))) := by
            simp only [Matrix.mul_assoc]
          _ = G.transpose * (A₁.transpose * (Ω_test * G)) := by rw [hGt, Matrix.one_mul]
    have hpf_cong : pfaffian (G.transpose * skewForm Ω_test A₁ * G) =
        G.det * pfaffian (skewForm Ω_test A₁) := by
      have hS := skewForm_transpose Ω_test A₁ (by rw [hΩt]; exact (quadricOmega_symmetrizes 0 0 0 0 _ _ _ _).1)
      have hs (i j : Fin 4) : skewForm Ω_test A₁ j i = -skewForm Ω_test A₁ i j :=
        congrFun (congrFun hS i) j
      have hd (i : Fin 4) : skewForm Ω_test A₁ i i = 0 := by linarith [hs i i]
      have hGdet_eq : G.det = (α₁ ^ 2 + β₁ ^ 2) * (α₂ ^ 2 + β₂ ^ 2) := by
        rw [Matrix.det_succ_row_zero]
        simp [G, spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
          Matrix.submatrix_apply, Fin.succAbove]; ring
      rw [hGdet_eq]
      simp [pfaffian, G, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four,
        hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]
      ring
    rw [hcong, hpf_cong, hΩt]
    exact mul_nonpos_of_nonneg_of_nonpos hGdet_pos.le (hQ X' Y' Z' T')
  have hsym2 := (skewForm_quadricOmega_eq_zero_iff A₂ 1 0 1 0).mp hΩ₂A₂
  simp only [Complex.ofReal_one, Complex.ofReal_zero, zero_mul, sub_zero, one_mul] at hsym2
  obtain ⟨he'im, hg'im, hbd, hbpdp⟩ := hsym2
  have hp_nonneg : 0 ≤ (pVal A₂).re := by
    rw [pfaffian_quadricOmega_complex] at hQ₂_test
    have hdp_eq : blkDp A₂ = star (blkBp A₂) := by simpa using congrArg star hbpdp.symm
    have hEq : -betaVal A₂ * Complex.normSq ((0 : ℂ) - ((-1 : ℝ) : ℂ) * I) -
        deltaVal A₂ * Complex.normSq ((0 : ℂ) - ((1 : ℝ) : ℂ) * I) +
        2 * (pVal A₂ * ((0 : ℂ) - ((-1 : ℝ) : ℂ) * I) * star ((0 : ℂ) - ((1 : ℝ) : ℂ) * I)).re +
        2 * (qVal A₂ * ((0 : ℂ) - ((-1 : ℝ) : ℂ) * I) * ((0 : ℂ) - ((1 : ℝ) : ℂ) * I)).re =
        -4 * (pVal A₂).re := by
      rw [betaVal_eq_normSq, deltaVal_eq_normSq, pVal, qVal, ← hbd, hdp_eq]
      simp [Complex.normSq_apply, he'im, hg'im]
      ring
    simp only [Complex.ofReal_zero, Complex.ofReal_one, Complex.ofReal_neg] at hQ₂_test hEq
    linarith
  -- Compute Gram matrix of hForm (Ω * A) on (f₁, star f₂) via P * G
  let S₂ := quadricOmega 1 0 1 0 * A₂
  have hS₂_eq : S₂ = (P * G).transpose * (Ω * A) * (P * G) := by
    have hGtΩ₁G : G.transpose * Ω₁ * G = quadricOmega 1 0 1 0 := by rwa [hΩ₁_eq]
    dsimp only [S₂, A₂, A₁]
    rw [← hGtΩ₁G]
    dsimp only [Ω₁]
    simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    calc
      G.transpose * (P.transpose * (Ω * (P * (G * (G⁻¹ * (P⁻¹ * (A * (P * G))))))))
          = G.transpose * (P.transpose * (Ω * (P * ((G * G⁻¹) * (P⁻¹ * (A * (P * G))))))) := by
        simp only [Matrix.mul_assoc]
      _ = G.transpose * (P.transpose * (Ω * ((P * P⁻¹) * (A * (P * G))))) := by
        rw [hGGinv, Matrix.one_mul]; simp only [Matrix.mul_assoc]
      _ = G.transpose * (P.transpose * (Ω * (A * (P * G)))) := by
        rw [hPPinv, Matrix.one_mul]
  let c₁ : ℂ := ⟨α₁, β₁⟩
  let c₂ : ℂ := ⟨α₂, -β₂⟩
  have hc₁ : c₁ ≠ 0 := fun h => by
    have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
    simp [c₁] at h1 h2; rw [h1, h2] at hα₁; norm_num at hα₁
  have hc₂ : c₂ ≠ 0 := fun h => by
    have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
    simp [c₂] at h1 h2; rw [h1, show β₂ = 0 by linarith] at hα₂; norm_num at hα₂
  have hPG_f₁ : cMat (P * G) *ᵥ ![1, -I, 0, 0] = c₁ • f₁ := by
    rw [cMat_mul, ← Matrix.mulVec_mulVec]
    have hGf : cMat G *ᵥ ![1, -I, 0, 0] = c₁ • ![1, -I, 0, 0] := by
      ext i; fin_cases i <;> apply Complex.ext <;>
        simp [cMat, G, c₁, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [hGf, Matrix.mulVec_smul, (realBasisOfEigenpairs_mulVec_std f₁ f₂).1]
  have hPG_f₂ : cMat (P * G) *ᵥ ![0, 0, 1, I] = c₂ • star f₂ := by
    rw [cMat_mul, ← Matrix.mulVec_mulVec]
    have hGf : cMat G *ᵥ ![0, 0, 1, I] = c₂ • ![0, 0, 1, I] := by
      ext i; fin_cases i <;> apply Complex.ext <;>
        simp [cMat, G, c₂, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [hGf, Matrix.mulVec_smul, (realBasisOfEigenpairs_mulVec_std f₁ f₂).2.2.2]
  have hS_symm : (Ω * A).IsSymm := by
    simp [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, hΩA]
  have hcong_h (x y : Fin 4 → ℂ) :
      hForm S₂ x y = hForm (Ω * A) (cMat (P * G) *ᵥ x) (cMat (P * G) *ᵥ y) := by
    dsimp [hForm]
    rw [hS₂_eq, cMat_mul, cMat_mul, ← cMat_transpose, ← Matrix.mulVec_mulVec,
      ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
      Matrix.transpose_transpose, dotProduct_comm (cMat (P * G) *ᵥ x)]
    rw [dotProduct_comm, cMat_mulVec_star]
  have he'_sum : A₂ 0 1 + A₂ 1 0 = 0 := by
    simp [blkEp, planarAntilinear, diagonal11] at he'im; linarith
  have hg'_sum : A₂ 2 3 + A₂ 3 2 = 0 := by
    simp [blkGp, planarAntilinear, diagonal22] at hg'im; linarith
  have hg11 : hForm S₂ ![1, -I, 0, 0] ![1, -I, 0, 0] = (2 * (blkEp A₂).re : ℂ) := by
    apply Complex.ext
    · simp [hForm, S₂, cMat, quadricOmega, blkEp, planarAntilinear, diagonal11,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe]; ring
    · simp [hForm, S₂, cMat, quadricOmega, blkEp, planarAntilinear, diagonal11,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe]; linarith
  have hg22 : hForm S₂ ![0, 0, 1, I] ![0, 0, 1, I] = (2 * (blkGp A₂).re : ℂ) := by
    apply Complex.ext
    · simp [hForm, S₂, cMat, quadricOmega, blkGp, planarAntilinear, diagonal22,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe]; ring
    · simp [hForm, S₂, cMat, quadricOmega, blkGp, planarAntilinear, diagonal22,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe]; linarith
  have hg12 : hForm S₂ ![1, -I, 0, 0] ![0, 0, 1, I] = 2 * blkB A₂ := by
    apply Complex.ext <;>
      simp [hForm, S₂, cMat, quadricOmega, blkB, planarLinear, cross12,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe] <;> ring
  have hdet_S₂ : 0 ≤ (hForm S₂ ![1, -I, 0, 0] ![1, -I, 0, 0]).re *
      (hForm S₂ ![0, 0, 1, I] ![0, 0, 1, I]).re -
      Complex.normSq (hForm S₂ ![1, -I, 0, 0] ![0, 0, 1, I]) := by
    rw [hg11, hg22, hg12]
    have hpeq : (pVal A₂).re = (blkEp A₂).re * (blkGp A₂).re - Complex.normSq (blkB A₂) := by
      simp [pVal, ← hbd, Complex.normSq_apply, he'im, hg'im]
    simp [Complex.normSq_apply] at hpeq ⊢; linarith
  have hexpand (α β : ℂ) :
      (hForm S₂ (α • ![1, -I, 0, 0] + β • ![0, 0, 1, I])
        (α • ![1, -I, 0, 0] + β • ![0, 0, 1, I])).re =
      (hForm S₂ ![1, -I, 0, 0] ![1, -I, 0, 0]).re * Complex.normSq α +
        2 * (α * star β * hForm S₂ ![1, -I, 0, 0] ![0, 0, 1, I]).re +
        (hForm S₂ ![0, 0, 1, I] ![0, 0, 1, I]).re * Complex.normSq β := by
    have hS₂_symm : S₂.IsSymm := by
      rw [hS₂_eq]; simp only [Matrix.IsSymm, Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.mul_assoc]
      rw [← Matrix.mul_assoc Aᵀ, ← Matrix.transpose_mul, hS_symm.eq, Matrix.mul_assoc]
    have hswap := hForm_symm_swap S₂ hS₂_symm ![1, -I, 0, 0] ![0, 0, 1, I]
    have him1 := hForm_self_im S₂ hS₂_symm ![1, -I, 0, 0]
    have him2 := hForm_self_im S₂ hS₂_symm ![0, 0, 1, I]
    simp only [hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right, hswap,
      Complex.add_re]
    simp [Complex.mul_re, Complex.mul_im, Complex.normSq_apply, him1, him2]
    ring
  rcases hermitian_semidefinite_of_det_nonneg _ _ _ hdet_S₂ with hpos | hneg
  · left; intro α β
    have h := hpos (α / c₁) (β / c₂)
    rw [← hexpand, hcong_h, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      hPG_f₁, hPG_f₂, smul_smul, smul_smul, div_mul_cancel₀ _ hc₁, div_mul_cancel₀ _ hc₂] at h
    exact h
  · right; intro α β
    have h := hneg (α / c₁) (β / c₂)
    rw [← hexpand, hcong_h, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      hPG_f₁, hPG_f₂, smul_smul, smul_smul, div_mul_cancel₀ _ hc₁, div_mul_cancel₀ _ hc₂] at h
    exact h

/-! ### Part 3: Quartic roots, finiteness of non-simple points, and Lemma 7 (Triple Lemma) -/

/-- Discriminant of the monic quartic `X^4 + c₃ X^3 + c₂ X^2 + c₁ X + c₀`. -/
def quarticDisc {R : Type*} [CommRing R] (c₀ c₁ c₂ c₃ : R) : R :=
  256 * c₀ ^ 3 - 192 * c₀ ^ 2 * c₁ * c₃ - 128 * c₀ ^ 2 * c₂ ^ 2 +
    144 * c₀ ^ 2 * c₂ * c₃ ^ 2 - 27 * c₀ ^ 2 * c₃ ^ 4 + 144 * c₀ * c₁ ^ 2 * c₂ -
    6 * c₀ * c₁ ^ 2 * c₃ ^ 2 - 80 * c₀ * c₁ * c₂ ^ 2 * c₃ + 18 * c₀ * c₁ * c₂ * c₃ ^ 3 +
    16 * c₀ * c₂ ^ 4 - 4 * c₀ * c₂ ^ 3 * c₃ ^ 2 - 27 * c₁ ^ 4 + 18 * c₁ ^ 3 * c₂ * c₃ -
    4 * c₁ ^ 3 * c₃ ^ 3 - 4 * c₁ ^ 2 * c₂ ^ 3 + c₁ ^ 2 * c₂ ^ 2 * c₃ ^ 2

private theorem quarticDisc_of_quadratics {R : Type*} [CommRing R] (p₁ q₁ p₂ q₂ : R) :
    quarticDisc (q₁ * q₂) (p₁ * q₂ + p₂ * q₁) (q₁ + q₂ + p₁ * p₂) (p₁ + p₂) =
      (p₁ ^ 2 - 4 * q₁) * (p₂ ^ 2 - 4 * q₂) *
        ((q₁ - q₂) ^ 2 + (p₁ - p₂) * (p₁ * q₂ - p₂ * q₁)) ^ 2 := by
  unfold quarticDisc; ring

private theorem quarticDisc_of_roots {R : Type*} [CommRing R] (z₁ z₂ z₃ z₄ : R) :
    quarticDisc (z₁ * z₂ * z₃ * z₄)
      (-(z₁ * z₂ * z₃ + z₁ * z₂ * z₄ + z₁ * z₃ * z₄ + z₂ * z₃ * z₄))
      (z₁ * z₂ + z₁ * z₃ + z₁ * z₄ + z₂ * z₃ + z₂ * z₄ + z₃ * z₄)
      (-(z₁ + z₂ + z₃ + z₄)) =
      ((z₁ - z₂) * (z₁ - z₃) * (z₁ - z₄) * (z₂ - z₃) * (z₂ - z₄) * (z₃ - z₄)) ^ 2 := by
  let p₁ := -(z₁ + z₂); let q₁ := z₁ * z₂
  let p₂ := -(z₃ + z₄); let q₂ := z₃ * z₄
  have hc0 : z₁ * z₂ * z₃ * z₄ = q₁ * q₂ := by dsimp [q₁, q₂]; ring
  have hc1 : -(z₁ * z₂ * z₃ + z₁ * z₂ * z₄ + z₁ * z₃ * z₄ + z₂ * z₃ * z₄) = p₁ * q₂ + p₂ * q₁ := by
    dsimp [p₁, q₁, p₂, q₂]; ring
  have hc2 : z₁ * z₂ + z₁ * z₃ + z₁ * z₄ + z₂ * z₃ + z₂ * z₄ + z₃ * z₄ = q₁ + q₂ + p₁ * p₂ := by
    dsimp [p₁, q₁, p₂, q₂]; ring
  have hc3 : -(z₁ + z₂ + z₃ + z₄) = p₁ + p₂ := by dsimp [p₁, p₂]; ring
  rw [hc0, hc1, hc2, hc3, quarticDisc_of_quadratics]
  have hd1 : p₁ ^ 2 - 4 * q₁ = (z₁ - z₂) ^ 2 := by dsimp [p₁, q₁]; ring
  have hd2 : p₂ ^ 2 - 4 * q₂ = (z₃ - z₄) ^ 2 := by dsimp [p₂, q₂]; ring
  have hres : (q₁ - q₂) ^ 2 + (p₁ - p₂) * (p₁ * q₂ - p₂ * q₁) =
      (z₁ - z₃) * (z₁ - z₄) * (z₂ - z₃) * (z₂ - z₄) := by dsimp [p₁, q₁, p₂, q₂]; ring
  rw [hd1, hd2, hres]; ring

private theorem quarticDisc_scale {R : Type*} [CommRing R] (s c₀ c₁ c₂ c₃ : R) :
    quarticDisc (s ^ 4 * c₀) (s ^ 3 * c₁) (s ^ 2 * c₂) (s * c₃) =
      s ^ 12 * quarticDisc c₀ c₁ c₂ c₃ := by
  unfold quarticDisc; ring

private theorem charpoly_eval_eq_det (M : Matrix (Fin 4) (Fin 4) ℂ) (z : ℂ) :
    M.charpoly.eval z = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det := by
  change (Polynomial.evalRingHom z) M.charpoly = _
  rw [Matrix.charpoly, Matrix.charmatrix, RingHom.map_det]
  congr 1
  ext i j
  by_cases h : i = j
  · subst h; simp [Matrix.scalar_apply]
  · simp [Matrix.scalar_apply, h]

private theorem charpoly_real_eval_eq_det (M : Mat) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Mat) - M).det := by
  change (Polynomial.evalRingHom r) M.charpoly = _
  rw [Matrix.charpoly, Matrix.charmatrix, RingHom.map_det]
  congr 1
  ext i j
  by_cases h : i = j
  · subst h; simp [Matrix.scalar_apply]
  · simp [Matrix.scalar_apply, h]

private theorem eval_map_ofReal_star (p : Polynomial ℝ) (z : ℂ) :
    (p.map Complex.ofRealHom).eval (star z) =
      star ((p.map Complex.ofRealHom).eval z) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
  | monomial n a => simp [Polynomial.map_monomial]

private theorem real_charpoly_roots_uhp (M : Mat) (hno : ∀ r : ℝ, (M - r • 1).det ≠ 0) :
    ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧
      (cMat M).charpoly =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hmon : M.charpoly.Monic := Matrix.charpoly_monic M
  have hdeg : M.charpoly.natDegree = 4 := by
    simp
  have hno_real_root (r : ℝ) : M.charpoly.eval r ≠ 0 := by
    rw [charpoly_real_eval_eq_det]
    have h1 : (r • (1 : Mat) - M).det = (M - r • 1).det := by
      have : r • (1 : Mat) - M = (-1 : ℝ) • (M - r • 1) := by ext i j; simp
      rw [this, Matrix.det_smul]; norm_num
    rw [h1]; exact hno r
  have hno_real_croot (z : ℂ) (hz : (cMat M).charpoly.eval z = 0) : z.im ≠ 0 := by
    intro him
    have hzr : z = Complex.ofRealHom z.re := Complex.ext rfl (by simpa using him)
    rw [hzr, hmap, Polynomial.eval_map_apply] at hz
    exact hno_real_root z.re (Complex.ofReal_eq_zero.mp hz)
  have hdeg_c : (cMat M).charpoly.degree ≠ 0 := by
    rw [hmap, Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]
    decide
  obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (cMat M).charpoly hdeg_c
  have hz₁_im : z₁.im ≠ 0 := hno_real_croot z₁ hz₁
  let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
  have hm₁_pos : 0 < m₁.im := by
    dsimp [m₁]; split_ifs with h
    · exact h
    · simp; exact lt_of_le_of_ne (le_of_not_gt h) hz₁_im
  have hm₁_root : (cMat M).charpoly.eval m₁ = 0 := by
    dsimp [m₁]; split_ifs with h
    · exact hz₁
    · rw [hmap]
      change (M.charpoly.map Complex.ofRealHom).eval (star z₁) = 0
      rw [eval_map_ofReal_star, ← hmap, hz₁, star_zero]
  let q₁ : Polynomial ℝ :=
    Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m₁)
  have hq₁_map : q₁.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) := by
    apply Polynomial.funext; intro z
    have hsq : m₁ * star m₁ = (Complex.normSq m₁ : ℂ) := mul_star_self_eq m₁
    have hsum : m₁ + star m₁ = ((2 * m₁.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp ; ring
    simp only [q₁, Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
      Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
      Complex.ofRealHom_eq_coe]
    linear_combination z * hsum - hsq
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁_map
    rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective] at this
    rw [this, Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
  have hq₁_monic : q₁.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]
    have h1 : (q₁.map Complex.ofRealHom).coeff 2 = 1 := by
      rw [hq₁_map]
      have hdeg2 : ((Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁))).natDegree = 2 := by
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
          Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
      rw [← hdeg2]
      exact ((Polynomial.monic_X_sub_C m₁).mul (Polynomial.monic_X_sub_C (star m₁))).coeff_natDegree
    rw [Polynomial.coeff_map] at h1
    exact Complex.ofReal_injective (by simpa using h1)
  have hq₁_dvd : q₁ ∣ M.charpoly := by
    have hdvd_c : q₁.map Complex.ofRealHom ∣ M.charpoly.map Complex.ofRealHom := by
      rw [hq₁_map]
      have h1 : (Polynomial.X - Polynomial.C m₁) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rwa [← hmap])
      have h2 : (Polynomial.X - Polynomial.C (star m₁)) ∣ M.charpoly.map Complex.ofRealHom := by
        apply Polynomial.dvd_iff_isRoot.mpr
        rw [Polynomial.IsRoot, eval_map_ofReal_star, ← hmap, hm₁_root, star_zero]
      have hcop : IsCoprime (Polynomial.X - Polynomial.C m₁)
          (Polynomial.X - Polynomial.C (star m₁)) := by
        have hne_c : m₁ ≠ star m₁ := fun h => by
          have := congrArg Complex.im h; simp at this; linarith
        exact Polynomial.isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))
      exact hcop.mul_dvd h1 h2
    have hmod_c : (M.charpoly %ₘ q₁).map Complex.ofRealHom = 0 := by
      rw [Polynomial.map_modByMonic _ hq₁_monic,
        Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_monic.map _)]
      exact hdvd_c
    have hmod : M.charpoly %ₘ q₁ = 0 :=
      Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa using hmod_c)
    exact (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_monic).mp hmod
  obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
  have hq₂_monic : q₂.Monic := hq₁_monic.of_mul_monic_left (hq₂_eq ▸ hmon)
  have hq₂_deg : q₂.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq₂_eq
    rw [hdeg, Polynomial.natDegree_mul hq₁_monic.ne_zero hq₂_monic.ne_zero, hq₁_deg] at h
    omega
  let b₂ : ℝ := q₂.coeff 1
  let c₂ : ℝ := q₂.coeff 0
  have hq₂_form : q₂ = Polynomial.X ^ 2 + Polynomial.C b₂ * Polynomial.X + Polynomial.C c₂ := by
    apply Polynomial.funext; intro r
    rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hlc : q₂.coeff 2 = 1 := by rw [← hq₂_deg]; exact hq₂_monic.coeff_natDegree
    simp [Finset.sum_range_succ, b₂, c₂, hlc]; ring
  have hdisc_pos : 0 < 4 * c₂ - b₂ ^ 2 := by
    by_contra hle
    have hge : 0 ≤ b₂ ^ 2 - 4 * c₂ := by linarith
    let r : ℝ := (-b₂ + Real.sqrt (b₂ ^ 2 - 4 * c₂)) / 2
    have hqr : q₂.eval r = 0 := by
      rw [hq₂_form]; simp [r]
      have hsq : Real.sqrt (b₂ ^ 2 - 4 * c₂) ^ 2 = b₂ ^ 2 - 4 * c₂ := Real.sq_sqrt hge
      linear_combination hsq / 4
    exact hno_real_root r (by rw [hq₂_eq, Polynomial.eval_mul, hqr, mul_zero])
  let m₂ : ℂ := ⟨-b₂ / 2, Real.sqrt (4 * c₂ - b₂ ^ 2) / 2⟩
  have hm₂_pos : 0 < m₂.im := div_pos (Real.sqrt_pos.mpr hdisc_pos) two_pos
  have hq₂_map : q₂.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    have hsq : Real.sqrt (4 * c₂ - b₂ ^ 2) ^ 2 = 4 * c₂ - b₂ ^ 2 := Real.sq_sqrt hdisc_pos.le
    have hsum : m₂ + star m₂ = ((-b₂ : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [m₂]
    have hprod : m₂ * star m₂ = (c₂ : ℂ) := by
      rw [mul_star_self_eq]; apply Complex.ext
      · simp [m₂, Complex.normSq_apply]; linear_combination hsq / 4
      · simp
    apply Polynomial.funext; intro z
    rw [hq₂_form]
    simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_mul,
      Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
      Complex.ofRealHom_eq_coe]
    push_cast at hsum
    linear_combination z * hsum - hprod
  refine ⟨m₁, m₂, hm₁_pos, hm₂_pos, ?_⟩
  rw [hmap, hq₂_eq, Polynomial.map_mul, hq₁_map, hq₂_map]
  ring

private def charpolyDiscMat (M : Mat) : ℝ :=
  quarticDisc (M.charpoly.coeff 0) (M.charpoly.coeff 1)
    (M.charpoly.coeff 2) (M.charpoly.coeff 3)

private theorem mat_charpoly_disc_of_roots (M : Mat) (m₁ m₂ : ℂ)
    (hcp : (cMat M).charpoly =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂))) :
    (charpolyDiscMat M : ℂ) =
      ((m₁ - star m₁) * (m₁ - m₂) * (m₁ - star m₂) *
       (star m₁ - m₂) * (star m₁ - star m₂) * (m₂ - star m₂)) ^ 2 := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hcoeff (k : ℕ) : (M.charpoly.coeff k : ℂ) = ((cMat M).charpoly).coeff k := by
    rw [hmap, Polynomial.coeff_map]; rfl
  let c₃ : ℂ := -(m₁ + star m₁ + m₂ + star m₂)
  let c₂ : ℂ := m₁ * star m₁ + m₁ * m₂ + m₁ * star m₂ + star m₁ * m₂ +
      star m₁ * star m₂ + m₂ * star m₂
  let c₁ : ℂ := -(m₁ * star m₁ * m₂ + m₁ * star m₁ * star m₂ +
      m₁ * m₂ * star m₂ + star m₁ * m₂ * star m₂)
  let c₀ : ℂ := m₁ * star m₁ * m₂ * star m₂
  have hexp : (cMat M).charpoly =
      Polynomial.X ^ 4 + Polynomial.C c₃ * Polynomial.X ^ 3 +
      Polynomial.C c₂ * Polynomial.X ^ 2 + Polynomial.C c₁ * Polynomial.X +
      Polynomial.C c₀ := by
    rw [hcp]
    apply Polynomial.funext; intro z
    simp [c₀, c₁, c₂, c₃]; ring
  have hc0 : (M.charpoly.coeff 0 : ℂ) = c₀ := by
    rw [hcoeff 0, hexp]; simp [Polynomial.coeff_X_pow]
  have hc1 : (M.charpoly.coeff 1 : ℂ) = c₁ := by
    rw [hcoeff 1, hexp]; simp [Polynomial.coeff_X_pow]
  have hc2 : (M.charpoly.coeff 2 : ℂ) = c₂ := by
    rw [hcoeff 2, hexp]; simp [Polynomial.coeff_X_pow]
  have hc3 : (M.charpoly.coeff 3 : ℂ) = c₃ := by
    rw [hcoeff 3, hexp]; simp [Polynomial.coeff_X_pow]
  have hcast : (charpolyDiscMat M : ℂ) =
      quarticDisc (M.charpoly.coeff 0 : ℂ) (M.charpoly.coeff 1 : ℂ)
        (M.charpoly.coeff 2 : ℂ) (M.charpoly.coeff 3 : ℂ) := by
    simp [charpolyDiscMat, quarticDisc]
  rw [hcast, hc0, hc1, hc2, hc3]
  exact quarticDisc_of_roots m₁ (star m₁) m₂ (star m₂)

private theorem charpoly_smul_coeff (s : ℝ) (M : Mat) (k : ℕ) (hk : k ≤ 4) :
    (s • M).charpoly.coeff k = s ^ (4 - k) * M.charpoly.coeff k := by
  have hdeg : M.charpoly.natDegree = 4 := by simp
  have hlc : M.charpoly.coeff 4 = 1 := by
    have hm := (Matrix.charpoly_monic M).coeff_natDegree
    rwa [hdeg] at hm
  by_cases hs : s = 0
  · subst hs
    have h0 : (0 : Mat).charpoly = Polynomial.X ^ 4 := by
      rw [Matrix.charpoly, Matrix.charmatrix]
      simp [Matrix.det_diagonal, pow_succ]
    rw [zero_smul, h0]
    interval_cases k <;> simp [Polynomial.coeff_X_pow, hlc]
  · have heval (r : ℝ) : (s • M).charpoly.eval r = s ^ 4 * M.charpoly.eval (r / s) := by
      rw [charpoly_real_eval_eq_det, charpoly_real_eval_eq_det]
      have hmat : r • (1 : Mat) - s • M = s • ((r / s) • (1 : Mat) - M) := by
        ext i j; simp [mul_sub]; field_simp [hs]
      rw [hmat, Matrix.det_smul]; simp
    have hpoly : (s • M).charpoly =
        Polynomial.C (s ^ 4) * M.charpoly.comp (Polynomial.C s⁻¹ * Polynomial.X) := by
      apply Polynomial.funext; intro r
      rw [heval, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_comp,
        Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, div_eq_inv_mul]
    rw [hpoly, Polynomial.coeff_C_mul]
    have hcomp (p : Polynomial ℝ) (j : ℕ) :
        (p.comp (Polynomial.C s⁻¹ * Polynomial.X)).coeff j = s⁻¹ ^ j * p.coeff j := by
      induction p using Polynomial.induction_on' with
      | add p q hp hq => simp [Polynomial.add_comp, hp, hq, mul_add]
      | monomial n a =>
        rw [Polynomial.monomial_comp, mul_pow, ← Polynomial.C_pow, ← mul_assoc, ← Polynomial.C_mul,
          Polynomial.coeff_C_mul_X_pow]
        by_cases h : n = j
        · subst h; simp [Polynomial.coeff_monomial]; ring
        · simp [Polynomial.coeff_monomial, Ne.symm h]
    rw [hcomp, ← mul_assoc]
    congr 1
    rw [inv_pow, ← div_eq_mul_inv, div_eq_iff (pow_ne_zero k hs), ← pow_add, Nat.sub_add_cancel hk]

private theorem charpolyDiscMat_smul (s : ℝ) (M : Mat) :
    charpolyDiscMat (s • M) = s ^ 12 * charpolyDiscMat M := by
  unfold charpolyDiscMat
  rw [charpoly_smul_coeff s M 0 (by omega), charpoly_smul_coeff s M 1 (by omega),
    charpoly_smul_coeff s M 2 (by omega), charpoly_smul_coeff s M 3 (by omega)]
  simpa using quarticDisc_scale s (M.charpoly.coeff 0) (M.charpoly.coeff 1)
    (M.charpoly.coeff 2) (M.charpoly.coeff 3)

private theorem charpoly_pencil_poly (M₀ A₀ : Mat) :
    ∃ P : Polynomial ℝ, ∀ t : ℝ, P.eval t = charpolyDiscMat (t • M₀ + A₀) := by
  let L : Matrix (Fin 4) (Fin 4) (Polynomial ℝ) :=
    (Polynomial.X : Polynomial ℝ) • M₀.map (Polynomial.C : ℝ →+* Polynomial ℝ) +
      A₀.map (Polynomial.C : ℝ →+* Polynomial ℝ)
  let χ : Polynomial (Polynomial ℝ) := L.charpoly
  let P : Polynomial ℝ := quarticDisc (χ.coeff 0) (χ.coeff 1) (χ.coeff 2) (χ.coeff 3)
  refine ⟨P, fun t => ?_⟩
  have hev : L.map (Polynomial.evalRingHom t) = t • M₀ + A₀ := by
    ext i j; simp [L]; ring
  have hχ : χ.map (Polynomial.evalRingHom t) = (t • M₀ + A₀).charpoly := by
    rw [← hev]; exact (Matrix.charpoly_map L (Polynomial.evalRingHom t)).symm
  have hck (k : ℕ) : (χ.coeff k).eval t = (t • M₀ + A₀).charpoly.coeff k := by
    rw [← hχ, Polynomial.coeff_map]; rfl
  simp only [P, charpolyDiscMat, quarticDisc, Polynomial.eval_add, Polynomial.eval_sub,
    Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_ofNat, hck]

private theorem charpolyDiscMat_spectralBlocks_pos (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) :
    0 < charpolyDiscMat (spectralBlocks a b c d) := by
  let m₁ : ℂ := ⟨a, b⟩
  let m₂ : ℂ := ⟨c, d⟩
  have hcp : (cMat (spectralBlocks a b c d)).charpoly =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    apply Polynomial.funext; intro z
    rw [charpoly_eval_eq_det]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
    rw [Matrix.det_succ_row_zero]
    simp [cMat, spectralBlocks, m₁, m₂, Matrix.one_apply, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove, Complex.ofRealHom_eq_coe]
    apply Complex.ext <;> simp <;> ring
  have hdisc := mat_charpoly_disc_of_roots (spectralBlocks a b c d) m₁ m₂ hcp
  have hval : ((m₁ - star m₁) * (m₁ - m₂) * (m₁ - star m₂) *
      (star m₁ - m₂) * (star m₁ - star m₂) * (m₂ - star m₂)) ^ 2 =
      (((4 * b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2)) ^ 2 : ℝ) : ℂ) := by
    have h1 : (m₁ - star m₁) * (m₂ - star m₂) = (((-(4 * b * d) : ℝ) : ℂ)) := by
      apply Complex.ext <;>
        simp only [m₁, m₂, Complex.star_def, Complex.sub_re, Complex.sub_im,
          Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
          Complex.ofReal_re, Complex.ofReal_im] <;> ring
    have h2 : (m₁ - m₂) * (star m₁ - star m₂) = ((((a - c) ^ 2 + (b - d) ^ 2 : ℝ) : ℂ)) := by
      apply Complex.ext <;>
        simp only [m₁, m₂, Complex.star_def, Complex.sub_re, Complex.sub_im,
          Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
          Complex.ofReal_re, Complex.ofReal_im] <;> ring
    have h3 : (m₁ - star m₂) * (star m₁ - m₂) = ((((a - c) ^ 2 + (b + d) ^ 2 : ℝ) : ℂ)) := by
      apply Complex.ext <;>
        simp only [m₁, m₂, Complex.star_def, Complex.sub_re, Complex.sub_im,
          Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
          Complex.ofReal_re, Complex.ofReal_im] <;> ring
    have hprod : (m₁ - star m₁) * (m₁ - m₂) * (m₁ - star m₂) *
        (star m₁ - m₂) * (star m₁ - star m₂) * (m₂ - star m₂) =
        ((m₁ - star m₁) * (m₂ - star m₂)) *
        ((m₁ - m₂) * (star m₁ - star m₂)) *
        ((m₁ - star m₂) * (star m₁ - m₂)) := by ring
    rw [hprod, h1, h2, h3]
    push_cast; ring
  rw [hval] at hdisc
  have hreal : charpolyDiscMat (spectralBlocks a b c d) =
      (4 * b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2)) ^ 2 :=
    Complex.ofReal_injective hdisc
  rw [hreal]
  have hpos : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
    rcases hne with h | h
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
  positivity

private theorem charpoly_coeff_continuous {f : ℝ → Mat} (hf : Continuous f) (k : ℕ) :
    Continuous (fun φ : ℝ => (f φ).charpoly.coeff k) := by
  have hdet_c (r : ℝ) : Continuous (fun φ : ℝ => (f φ).charpoly.eval r - r ^ 4) := by
    have h1 : Continuous (fun φ : ℝ => (f φ).charpoly.eval r) := by
      simp_rw [charpoly_real_eval_eq_det]
      exact Continuous.matrix_det (by fun_prop)
    exact h1.sub continuous_const
  have hdeg (φ : ℝ) : (f φ).charpoly.natDegree = 4 := by simp
  have hlc (φ : ℝ) : (f φ).charpoly.coeff 4 = 1 := by
    have hm := (Matrix.charpoly_monic (f φ)).coeff_natDegree
    rwa [hdeg φ] at hm
  have hpoly (φ : ℝ) (r : ℝ) : (f φ).charpoly.eval r - r ^ 4 =
      (f φ).charpoly.coeff 0 + r * (f φ).charpoly.coeff 1 +
      r ^ 2 * (f φ).charpoly.coeff 2 + r ^ 3 * (f φ).charpoly.coeff 3 := by
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by rw [hdeg φ]; omega)]
    simp [Finset.sum_range_succ, hlc φ]; ring
  by_cases hk4 : k ≤ 4
  · interval_cases k
    · have heq : (fun φ => (f φ).charpoly.coeff 0) = fun φ => (f φ).charpoly.eval 0 - 0 ^ 4 := by
        ext φ; rw [hpoly φ 0]; ring
      rw [heq]; exact hdet_c 0
    · have heq : (fun φ => (f φ).charpoly.coeff 1) = fun φ =>
          (-11 * ((f φ).charpoly.eval 0 - 0 ^ 4) + 18 * ((f φ).charpoly.eval 1 - 1 ^ 4) -
            9 * ((f φ).charpoly.eval 2 - 2 ^ 4) + 2 * ((f φ).charpoly.eval 3 - 3 ^ 4)) / 6 := by
        ext φ; rw [hpoly φ 0, hpoly φ 1, hpoly φ 2, hpoly φ 3]; ring
      rw [heq]
      exact (((((hdet_c 0).const_mul (-11)).add ((hdet_c 1).const_mul 18)).sub
        ((hdet_c 2).const_mul 9)).add ((hdet_c 3).const_mul 2)).div_const 6
    · have heq : (fun φ => (f φ).charpoly.coeff 2) = fun φ =>
          (6 * ((f φ).charpoly.eval 0 - 0 ^ 4) - 15 * ((f φ).charpoly.eval 1 - 1 ^ 4) +
            12 * ((f φ).charpoly.eval 2 - 2 ^ 4) - 3 * ((f φ).charpoly.eval 3 - 3 ^ 4)) / 6 := by
        ext φ; rw [hpoly φ 0, hpoly φ 1, hpoly φ 2, hpoly φ 3]; ring
      rw [heq]
      exact (((((hdet_c 0).const_mul 6).sub ((hdet_c 1).const_mul 15)).add
        ((hdet_c 2).const_mul 12)).sub ((hdet_c 3).const_mul 3)).div_const 6
    · have heq : (fun φ => (f φ).charpoly.coeff 3) = fun φ =>
          (-((f φ).charpoly.eval 0 - 0 ^ 4) + 3 * ((f φ).charpoly.eval 1 - 1 ^ 4) -
            3 * ((f φ).charpoly.eval 2 - 2 ^ 4) + ((f φ).charpoly.eval 3 - 3 ^ 4)) / 6 := by
        ext φ; rw [hpoly φ 0, hpoly φ 1, hpoly φ 2, hpoly φ 3]; ring
      rw [heq]
      exact (((((hdet_c 0).neg).add ((hdet_c 1).const_mul 3)).sub
        ((hdet_c 2).const_mul 3)).add (hdet_c 3)).div_const 6
    · simp_rw [hlc]; exact continuous_const
  · have hzero : (fun φ => (f φ).charpoly.coeff k) = fun _ => 0 := by
      ext φ; exact Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [hdeg φ]; omega)
    rw [hzero]; exact continuous_const

private theorem charpolyDiscMat_continuous {f : ℝ → Mat} (hf : Continuous f) :
    Continuous (fun φ : ℝ => charpolyDiscMat (f φ)) := by
  have h0 := charpoly_coeff_continuous hf 0
  have h1 := charpoly_coeff_continuous hf 1
  have h2 := charpoly_coeff_continuous hf 2
  have h3 := charpoly_coeff_continuous hf 3
  unfold charpolyDiscMat quarticDisc
  have p02 := h0.pow 2; have p03 := h0.pow 3
  have p12 := h1.pow 2; have p13 := h1.pow 3; have p14 := h1.pow 4
  have p22 := h2.pow 2; have p23 := h2.pow 3; have p24 := h2.pow 4
  have p32 := h3.pow 2; have p33 := h3.pow 3; have p34 := h3.pow 4
  exact (((((((((((((((p03.const_mul 256).sub (((p02.const_mul 192).mul h1).mul h3)).sub
    ((p02.const_mul 128).mul p22)).add (((p02.const_mul 144).mul h2).mul p32)).sub
    ((p02.const_mul 27).mul p34)).add (((h0.const_mul 144).mul p12).mul h2)).sub
    (((h0.const_mul 6).mul p12).mul p32)).sub ((((h0.const_mul 80).mul h1).mul p22).mul h3)).add
    ((((h0.const_mul 18).mul h1).mul h2).mul p33)).add ((h0.const_mul 16).mul p24)).sub
    (((h0.const_mul 4).mul p23).mul p32)).sub (p14.const_mul 27)).add
    (((p13.const_mul 18).mul h2).mul h3)).sub ((p13.const_mul 4).mul p33)).sub
    ((p12.const_mul 4).mul p23)).add ((p12.mul p22).mul p32)

private theorem finite_nonsimple_circle (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (A₀ : Mat) :
    {φ : ℝ | φ ∈ Set.Ioo (0 : ℝ) Real.pi ∧
      charpolyDiscMat (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀) = 0}.Finite := by
  let M₀ := spectralBlocks a b c d
  obtain ⟨P, hP⟩ := charpoly_pencil_poly M₀ A₀
  have hP_ne : P ≠ 0 := by
    intro h0
    have hzero (s : ℝ) (hs : s ≠ 0) : charpolyDiscMat (M₀ + s • A₀) = 0 := by
      have ht := hP s⁻¹
      rw [h0, Polynomial.eval_zero] at ht
      have hsc : s⁻¹ • M₀ + A₀ = s⁻¹ • (M₀ + s • A₀) := by
        rw [smul_add, smul_smul, inv_mul_cancel₀ hs, one_smul]
      rw [hsc, charpolyDiscMat_smul] at ht
      exact (mul_eq_zero.mp ht.symm).resolve_left (pow_ne_zero 12 (inv_ne_zero hs))
    have hcont : Continuous (fun s : ℝ => charpolyDiscMat (M₀ + s • A₀)) :=
      charpolyDiscMat_continuous (by fun_prop)
    have hlim : Tendsto (fun n : ℕ => charpolyDiscMat (M₀ + (1 / ((n : ℝ) + 1)) • A₀))
        atTop (𝓝 (charpolyDiscMat (M₀ + (0 : ℝ) • A₀))) :=
      hcont.continuousAt.tendsto.comp tendsto_one_div_add_atTop_nhds_zero_nat
    have hlim0 : Tendsto (fun n : ℕ => charpolyDiscMat (M₀ + (1 / ((n : ℝ) + 1)) • A₀))
        atTop (𝓝 0) := by
      refine tendsto_const_nhds.congr fun n => ?_
      exact (hzero (1 / ((n : ℝ) + 1)) (by positivity)).symm
    have hM0 : charpolyDiscMat M₀ = 0 := by
      simpa using tendsto_nhds_unique hlim hlim0
    linarith [charpolyDiscMat_spectralBlocks_pos a b c d hb hd hne]
  have hroots_fin : {t : ℝ | P.eval t = 0}.Finite := Polynomial.finite_setOfPred_isRoot hP_ne
  have hinj : Set.InjOn (fun φ : ℝ => Real.cos φ / Real.sin φ) (Set.Ioo (0 : ℝ) Real.pi) := by
    intro φ₁ h₁ φ₂ h₂ heq
    have hs1 : 0 < Real.sin φ₁ := Real.sin_pos_of_pos_of_lt_pi h₁.1 h₁.2
    have hs2 : 0 < Real.sin φ₂ := Real.sin_pos_of_pos_of_lt_pi h₂.1 h₂.2
    have hdiff : Real.sin (φ₂ - φ₁) = 0 := by
      rw [Real.sin_sub]
      have hcross : Real.cos φ₁ * Real.sin φ₂ = Real.cos φ₂ * Real.sin φ₁ := by
        rwa [div_eq_div_iff hs1.ne' hs2.ne'] at heq
      linarith
    have hlt1 : -Real.pi < φ₂ - φ₁ := by linarith [h₁.2, h₂.1]
    have hlt2 : φ₂ - φ₁ < Real.pi := by linarith [h₁.1, h₂.2]
    rcases lt_trichotomy (φ₂ - φ₁) 0 with hneg | hzero | hpos
    · have : Real.sin (φ₁ - φ₂) = 0 := by
        rw [show φ₁ - φ₂ = -(φ₂ - φ₁) by ring, Real.sin_neg, hdiff, neg_zero]
      linarith [Real.sin_pos_of_pos_of_lt_pi (by linarith : 0 < φ₁ - φ₂) (by linarith : φ₁ - φ₂ < Real.pi)]
    · linarith
    · linarith [Real.sin_pos_of_pos_of_lt_pi hpos hlt2]
  have hsub : {φ : ℝ | φ ∈ Set.Ioo (0 : ℝ) Real.pi ∧
      charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) = 0} ⊆
      Set.Ioo (0 : ℝ) Real.pi ∩ (fun φ => Real.cos φ / Real.sin φ) ⁻¹' {t : ℝ | P.eval t = 0} := by
    rintro φ ⟨hmem, hdisc⟩
    refine ⟨hmem, ?_⟩
    have hs : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hmem.1 hmem.2
    have hmat : Real.cos φ • M₀ + Real.sin φ • A₀ =
        Real.sin φ • ((Real.cos φ / Real.sin φ) • M₀ + A₀) := by
      rw [smul_add, smul_smul, mul_div_cancel₀ _ hs.ne']
    rw [hmat, charpolyDiscMat_smul] at hdisc
    have h0 := (mul_eq_zero.mp hdisc).resolve_left (pow_ne_zero 12 hs.ne')
    simpa [hP] using h0
  exact (Set.Finite.of_finite_image
    (hroots_fin.subset (by rintro _ ⟨φ, ⟨_, hφ⟩, rfl⟩; exact hφ))
    (hinj.mono Set.inter_subset_left)).subset hsub

private theorem real_vec_of_complex_span_two (r₁ r₂ x : Vec)
    (hx : (fun i => (x i : ℂ)) ∈ Submodule.span ℂ ({(fun i => (r₁ i : ℂ)), (fun i => (r₂ i : ℂ))} : Set (Fin 4 → ℂ))) :
    x ∈ Submodule.span ℝ ({r₁, r₂} : Set Vec) := by
  rw [Submodule.mem_span_pair] at hx ⊢
  obtain ⟨α, β, hαβ⟩ := hx
  refine ⟨α.re, β.re, ?_⟩
  ext i
  have hi := congrArg Complex.re (congrFun hαβ i)
  simpa using hi

private theorem false_of_real_isotropic_plane (M₀ A₀ Ω : Mat)
    (hdiv : IsDivisionTriple M₀ A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (φ : ℝ) (m₀ : ℂ) (hm₀ : 0 < m₀.im) (e₀ : Fin 4 → ℂ) (he₀ : e₀ ≠ 0)
    (heig : cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ e₀ = m₀ • e₀)
    (hΩ0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm Ω (α₁ • e₀ + β₁ • star e₀) (α₂ • e₀ + β₂ • star e₀) = 0)
    (hM0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * (Real.cos φ • M₀ + Real.sin φ • A₀))
        (α₁ • e₀ + β₁ • star e₀) (α₂ • e₀ + β₂ • star e₀) = 0)
    (hA0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * (-Real.sin φ • M₀ + Real.cos φ • A₀))
        (α₁ • e₀ + β₁ • star e₀) (α₂ • e₀ + β₂ • star e₀) = 0) :
    False := by
  let Mφ := Real.cos φ • M₀ + Real.sin φ • A₀
  let Aφ := -Real.sin φ • M₀ + Real.cos φ • A₀
  have hM₀_eq : M₀ = Real.cos φ • Mφ - Real.sin φ • Aφ := by
    dsimp only [Mφ, Aφ]; ext i j; simp; linear_combination M₀ i j * (Real.cos_sq_add_sin_sq φ).symm
  have hA₀_eq : A₀ = Real.sin φ • Mφ + Real.cos φ • Aφ := by
    dsimp only [Mφ, Aφ]; ext i j; simp; linear_combination A₀ i j * (Real.cos_sq_add_sin_sq φ).symm
  have hli : LinearIndependent ℂ (![e₀, star e₀] : Fin 2 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have h1 : c 0 • e₀ + c 1 • star e₀ = 0 := by simpa [Fin.sum_univ_two] using hc
    have heig' : cMat Mφ *ᵥ star e₀ = star m₀ • star e₀ := by
      rw [cMat_mulVec_star, heig, star_smul]
    have h2 : (c 0 * m₀) • e₀ + (c 1 * star m₀) • star e₀ = 0 := by
      have h := congrArg (fun v => cMat Mφ *ᵥ v) h1
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, heig, heig',
        Matrix.mulVec_zero, smul_smul, smul_smul] at h
      exact h
    have hne : m₀ ≠ star m₀ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hc1 : (c 1 * (star m₀ - m₀)) • star e₀ = 0 := by
      ext i; have a1 := congrFun h1 i; have a2 := congrFun h2 i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at a1 a2 ⊢
      linear_combination a2 - m₀ * a1
    have hc1' : c 1 = 0 := by
      have hne' : star e₀ ≠ 0 := by simpa using he₀
      have h0 := (smul_eq_zero.mp hc1).resolve_right hne'
      exact (mul_eq_zero.mp h0).resolve_right (sub_ne_zero.mpr hne.symm)
    have hc0' : c 0 = 0 := by
      rw [hc1', zero_smul, add_zero] at h1
      exact (smul_eq_zero.mp h1).resolve_right he₀
    intro i; fin_cases i <;> assumption
  let PiSub : Submodule ℂ (Fin 4 → ℂ) := Submodule.span ℂ ({e₀, star e₀} : Set (Fin 4 → ℂ))
  have hPi_dim : Module.finrank ℂ PiSub = 2 := by
    have hrange : PiSub = Submodule.span ℂ (Set.range (![e₀, star e₀] : Fin 2 → Fin 4 → ℂ)) := by
      dsimp only [PiSub]; congr 1; ext x; simp [or_comm]
    rw [hrange, finrank_span_eq_card hli]; simp
  let L : (Fin 4 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ) :=
    { toFun := fun z => ![e₀ ⬝ᵥ (cMat Ω *ᵥ z), star e₀ ⬝ᵥ (cMat Ω *ᵥ z)]
      map_add' := fun z₁ z₂ => by ext i; fin_cases i <;> simp [Matrix.mulVec_add, dotProduct_add]
      map_smul' := fun c z => by ext i; fin_cases i <;> simp [Matrix.mulVec_smul, dotProduct_smul] }
  have hker_dim : Module.finrank ℂ (LinearMap.ker L) = 2 := by
    have hsurj : Function.Surjective L := by
      rw [← LinearMap.range_eq_top]
      by_contra hlt
      obtain ⟨φL, hφL_ne, hφL_ker⟩ := (LinearMap.range L).exists_le_ker_of_lt_top
        (lt_top_iff_ne_top.mpr hlt)
      let c₀ : ℂ := φL ![1, 0]
      let c₁ : ℂ := φL ![0, 1]
      have hφL_eval (w : Fin 2 → ℂ) : φL w = c₀ * w 0 + c₁ * w 1 := by
        have hw : w = w 0 • ![1, 0] + w 1 • ![0, 1] := by ext i; fin_cases i <;> simp
        conv_lhs => rw [hw, map_add, map_smul, map_smul]
        simp [c₀, c₁, mul_comm]
      have hne_c : c₀ ≠ 0 ∨ c₁ ≠ 0 := by
        by_contra! h
        apply hφL_ne; apply LinearMap.ext; intro w; rw [hφL_eval w, h.1, h.2]; simp
      have horth (z : Fin 4 → ℂ) : (c₀ • e₀ + c₁ • star e₀) ⬝ᵥ (cMat Ω *ᵥ z) = 0 := by
        have hmem : L z ∈ LinearMap.range L := ⟨z, rfl⟩
        have h0 := hφL_ker hmem
        rw [LinearMap.mem_ker, hφL_eval] at h0
        simpa [L, add_dotProduct, smul_dotProduct] using h0
      have hzero_v : cMat Ω *ᵥ (c₀ • e₀ + c₁ • star e₀) = 0 := by
        ext j
        have hj := horth (Pi.single j 1)
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose, hΩ.eq,
          dotProduct_comm] at hj
        simpa using hj
      have hΩc_det : (cMat Ω).det ≠ 0 := by
        change (RingHom.mapMatrix Complex.ofRealHom Ω).det ≠ 0
        rw [← RingHom.map_det]; exact Complex.ofReal_ne_zero.mpr hΩdet
      have hlin0 : c₀ • e₀ + c₁ • star e₀ = 0 :=
        Matrix.mulVec_injective_of_det_ne_zero hΩc_det (by simpa using hzero_v)
      have hc01 := Fintype.linearIndependent_iff.mp hli ![c₀, c₁] (by simpa [Fin.sum_univ_two] using hlin0)
      rcases hne_c with h | h
      · exact h (hc01 0)
      · exact h (hc01 1)
    have hrn := LinearMap.finrank_range_add_finrank_ker L
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at hrn
    simp only [Module.finrank_pi, Fintype.card_fin] at hrn
    omega
  have hle : PiSub ≤ LinearMap.ker L := by
    intro z hz
    rw [Submodule.mem_span_pair] at hz
    obtain ⟨α, β, rfl⟩ := hz
    rw [LinearMap.mem_ker]
    ext i; fin_cases i
    · have := hΩ0 1 0 (star β) (star α)
      simp only [hForm, one_smul, zero_smul, add_zero, star_add, star_smul, star_star] at this
      simpa [L, add_comm] using this
    · have := hΩ0 0 1 (star β) (star α)
      simp only [hForm, one_smul, zero_smul, zero_add, star_add, star_smul, star_star] at this
      simpa [L, add_comm] using this
  have heq_ker : PiSub = LinearMap.ker L := Submodule.eq_of_le_of_finrank_le hle (by omega)
  have hinv_X (X : Mat) (hX : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * X) (α₁ • e₀ + β₁ • star e₀) (α₂ • e₀ + β₂ • star e₀) = 0) :
      ∀ z ∈ PiSub, cMat X *ᵥ z ∈ PiSub := by
    intro z hz
    rw [heq_ker, LinearMap.mem_ker]
    rw [Submodule.mem_span_pair] at hz
    obtain ⟨α, β, rfl⟩ := hz
    ext i; fin_cases i
    · have := hX 1 0 (star β) (star α)
      simp only [hForm, one_smul, zero_smul, add_zero, star_add, star_smul, star_star,
        cMat_mul, ← Matrix.mulVec_mulVec] at this
      simpa [L, add_comm] using this
    · have := hX 0 1 (star β) (star α)
      simp only [hForm, one_smul, zero_smul, zero_add, star_add, star_smul, star_star,
        cMat_mul, ← Matrix.mulVec_mulVec] at this
      simpa [L, add_comm] using this
  have hinv_Mφ := hinv_X Mφ hM0
  have hinv_Aφ := hinv_X Aφ hA0
  have hinv_M₀ : ∀ z ∈ PiSub, cMat M₀ *ᵥ z ∈ PiSub := by
    intro z hz
    rw [hM₀_eq]
    have hmap : cMat (Real.cos φ • Mφ - Real.sin φ • Aφ) =
        (Real.cos φ : ℂ) • cMat Mφ - (Real.sin φ : ℂ) • cMat Aφ := by
      ext i j; simp [cMat]
    rw [hmap, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec]
    exact PiSub.sub_mem (PiSub.smul_mem _ (hinv_Mφ z hz)) (PiSub.smul_mem _ (hinv_Aφ z hz))
  have hinv_A₀ : ∀ z ∈ PiSub, cMat A₀ *ᵥ z ∈ PiSub := by
    intro z hz
    rw [hA₀_eq]
    have hmap : cMat (Real.sin φ • Mφ + Real.cos φ • Aφ) =
        (Real.sin φ : ℂ) • cMat Mφ + (Real.cos φ : ℂ) • cMat Aφ := by
      ext i j; simp [cMat]
    rw [hmap, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec]
    exact PiSub.add_mem (PiSub.smul_mem _ (hinv_Mφ z hz)) (PiSub.smul_mem _ (hinv_Aφ z hz))
  let r₁ : Vec := fun i => (e₀ i).re
  let r₂ : Vec := fun i => (e₀ i).im
  have hr_eq : PiSub = Submodule.span ℂ ({(fun i => (r₁ i : ℂ)), (fun i => (r₂ i : ℂ))} : Set (Fin 4 → ℂ)) := by
    apply le_antisymm
    · rw [Submodule.span_le]; rintro x (hx | hx)
      · rw [hx]; exact Submodule.mem_span_pair.mpr ⟨1, I, by ext i; apply Complex.ext <;> simp [r₁, r₂]⟩
      · rw [hx]; exact Submodule.mem_span_pair.mpr ⟨1, -I, by ext i; apply Complex.ext <;> simp [r₁, r₂]⟩
    · rw [Submodule.span_le]; rintro x (hx | hx)
      · rw [hx]; exact Submodule.mem_span_pair.mpr ⟨1 / 2, 1 / 2, by ext i; apply Complex.ext <;> simp [r₁] ; ring⟩
      · rw [hx]; exact Submodule.mem_span_pair.mpr ⟨-I / 2, I / 2, by ext i; apply Complex.ext <;> simp [r₂] <;> ring⟩
  have hx₀_ex : ∃ x₀ : Vec, x₀ ≠ 0 ∧ (fun i => (x₀ i : ℂ)) ∈ PiSub := by
    by_cases h1 : r₁ = 0
    · refine ⟨r₂, ?_, ?_⟩
      · intro h2; apply he₀; ext i; apply Complex.ext
        · exact congrFun h1 i
        · exact congrFun h2 i
      · rw [hr_eq]; exact Submodule.subset_span (by simp)
    · exact ⟨r₁, h1, by rw [hr_eq]; exact Submodule.subset_span (by simp)⟩
  obtain ⟨x₀, hx₀_ne, hx₀_mem⟩ := hx₀_ex
  let P : Submodule ℝ Vec := Submodule.span ℝ ({r₁, r₂} : Set Vec)
  have hP_dim : Module.finrank ℝ P ≤ 2 := by
    classical
    have hcard : ({r₁, r₂} : Finset Vec).card ≤ 2 := Finset.card_le_two
    have hspan : P = Submodule.span ℝ (({r₁, r₂} : Finset Vec) : Set Vec) := by simp [P]
    rw [hspan]
    exact (finrank_span_le_card _).trans (by simpa using hcard)
  have hmem_x₀ : x₀ ∈ P := real_vec_of_complex_span_two r₁ r₂ x₀ (hr_eq ▸ hx₀_mem)
  have hmem_Mx₀ : M₀ *ᵥ x₀ ∈ P := by
    apply real_vec_of_complex_span_two r₁ r₂
    have heq : (fun i => ((M₀ *ᵥ x₀) i : ℂ)) = cMat M₀ *ᵥ (fun i => (x₀ i : ℂ)) := by
      ext i; simp [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [heq, ← hr_eq]; exact hinv_M₀ _ hx₀_mem
  have hmem_Ax₀ : A₀ *ᵥ x₀ ∈ P := by
    apply real_vec_of_complex_span_two r₁ r₂
    have heq : (fun i => ((A₀ *ᵥ x₀) i : ℂ)) = cMat A₀ *ᵥ (fun i => (x₀ i : ℂ)) := by
      ext i; simp [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [heq, ← hr_eq]; exact hinv_A₀ _ hx₀_mem
  have hli3 : LinearIndependent ℝ (![x₀, M₀ *ᵥ x₀, A₀ *ᵥ x₀] : Fin 3 → Vec) :=
    division_vector_independent M₀ A₀ hdiv x₀ hx₀_ne
  have hle_P : Submodule.span ℝ (Set.range (![x₀, M₀ *ᵥ x₀, A₀ *ᵥ x₀] : Fin 3 → Vec)) ≤ P := by
    rw [Submodule.span_le]; rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption
  have h3_le : 3 ≤ Module.finrank ℝ P := by
    have h1 := Submodule.finrank_mono hle_P
    rw [finrank_span_eq_card hli3] at h1
    simpa using h1
  omega

private theorem commutes_Cminus_of_isotropic_plane
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A₀ Ω : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (φ : ℝ) (u v : Fin 4 → ℂ)
    (hli4 : LinearIndependent ℂ (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ))
    (hΩ0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm Ω (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0)
    (hM0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀))
        (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0)
    (hA0 : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * (-Real.sin φ • spectralBlocks a b c d + Real.cos φ • A₀))
        (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0) :
    A₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A₀ := by
  let M₀ := spectralBlocks a b c d
  let Mφ := Real.cos φ • M₀ + Real.sin φ • A₀
  let Aφ := -Real.sin φ • M₀ + Real.cos φ • A₀
  have hM₀_eq : M₀ = Real.cos φ • Mφ - Real.sin φ • Aφ := by
    dsimp only [Mφ, Aφ]; ext i j; simp; linear_combination M₀ i j * (Real.cos_sq_add_sin_sq φ).symm
  have hA₀_eq : A₀ = Real.sin φ • Mφ + Real.cos φ • Aφ := by
    dsimp only [Mφ, Aφ]; ext i j; simp; linear_combination A₀ i j * (Real.cos_sq_add_sin_sq φ).symm
  have hli_top : LinearIndependent ℂ (![u, star v] : Fin 2 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have h4 := Fintype.linearIndependent_iff.mp hli4 ![c 0, c 1, 0, 0] (by
      simpa [Fin.sum_univ_four, Fin.sum_univ_two] using hc)
    intro i; fin_cases i
    · exact h4 0
    · exact h4 1
  have hli_bot : LinearIndependent ℂ (![star u, v] : Fin 2 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have h4 := Fintype.linearIndependent_iff.mp hli4 ![0, 0, c 0, c 1] (by
      simpa [Fin.sum_univ_four, Fin.sum_univ_two] using hc)
    intro i; fin_cases i
    · exact h4 2
    · exact h4 3
  let PiSub : Submodule ℂ (Fin 4 → ℂ) := Submodule.span ℂ ({u, star v} : Set (Fin 4 → ℂ))
  let PiBar : Submodule ℂ (Fin 4 → ℂ) := Submodule.span ℂ ({star u, v} : Set (Fin 4 → ℂ))
  have hPiBar_dim : Module.finrank ℂ PiBar = 2 := by
    have hrange : PiBar = Submodule.span ℂ (Set.range (![star u, v] : Fin 2 → Fin 4 → ℂ)) := by
      dsimp only [PiBar]; congr 1; ext x; simp [or_comm]
    rw [hrange, finrank_span_eq_card hli_bot]; simp
  let L : (Fin 4 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ) :=
    { toFun := fun z => ![u ⬝ᵥ (cMat Ω *ᵥ z), star v ⬝ᵥ (cMat Ω *ᵥ z)]
      map_add' := fun z₁ z₂ => by ext i; fin_cases i <;> simp [Matrix.mulVec_add, dotProduct_add]
      map_smul' := fun c z => by ext i; fin_cases i <;> simp [Matrix.mulVec_smul, dotProduct_smul] }
  have hker_dim : Module.finrank ℂ (LinearMap.ker L) = 2 := by
    have hsurj : Function.Surjective L := by
      rw [← LinearMap.range_eq_top]
      by_contra hlt
      obtain ⟨φL, hφL_ne, hφL_ker⟩ := (LinearMap.range L).exists_le_ker_of_lt_top
        (lt_top_iff_ne_top.mpr hlt)
      let c₀ : ℂ := φL ![1, 0]
      let c₁ : ℂ := φL ![0, 1]
      have hφL_eval (w : Fin 2 → ℂ) : φL w = c₀ * w 0 + c₁ * w 1 := by
        have hw : w = w 0 • ![1, 0] + w 1 • ![0, 1] := by ext i; fin_cases i <;> simp
        conv_lhs => rw [hw, map_add, map_smul, map_smul]
        simp [c₀, c₁, mul_comm]
      have hne_c : c₀ ≠ 0 ∨ c₁ ≠ 0 := by
        by_contra! h
        apply hφL_ne; apply LinearMap.ext; intro w; rw [hφL_eval w, h.1, h.2]; simp
      have horth (z : Fin 4 → ℂ) : (c₀ • u + c₁ • star v) ⬝ᵥ (cMat Ω *ᵥ z) = 0 := by
        have h0 := hφL_ker ⟨z, rfl⟩
        rw [LinearMap.mem_ker, hφL_eval] at h0
        simpa [L, add_dotProduct, smul_dotProduct] using h0
      have hzero_v : cMat Ω *ᵥ (c₀ • u + c₁ • star v) = 0 := by
        ext j
        have hj := horth (Pi.single j 1)
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose, hΩ.eq,
          dotProduct_comm] at hj
        simpa using hj
      have hΩc_det : (cMat Ω).det ≠ 0 := by
        change (RingHom.mapMatrix Complex.ofRealHom Ω).det ≠ 0
        rw [← RingHom.map_det]; exact Complex.ofReal_ne_zero.mpr hΩdet
      have hlin0 : c₀ • u + c₁ • star v = 0 :=
        Matrix.mulVec_injective_of_det_ne_zero hΩc_det (by simpa using hzero_v)
      have hc01 := Fintype.linearIndependent_iff.mp hli_top ![c₀, c₁] (by simpa [Fin.sum_univ_two] using hlin0)
      rcases hne_c with h | h
      · exact h (hc01 0)
      · exact h (hc01 1)
    have hrn := LinearMap.finrank_range_add_finrank_ker L
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at hrn
    simp only [Module.finrank_pi, Fintype.card_fin] at hrn
    omega
  have hle : PiBar ≤ LinearMap.ker L := by
    intro z hz
    rw [Submodule.mem_span_pair] at hz
    obtain ⟨α, β, rfl⟩ := hz
    rw [LinearMap.mem_ker]
    ext i; fin_cases i
    · have := hΩ0 1 0 (star α) (star β)
      simp only [hForm, one_smul, zero_smul, add_zero, star_add, star_smul, star_star] at this
      simpa [L] using this
    · have := hΩ0 0 1 (star α) (star β)
      simp only [hForm, one_smul, zero_smul, zero_add, star_add, star_smul, star_star] at this
      simpa [L] using this
  have heq_ker : PiBar = LinearMap.ker L := Submodule.eq_of_le_of_finrank_le hle (by omega)
  have hinv_bar (X : Mat) (hX : ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm (Ω * X) (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0) :
      ∀ z ∈ PiBar, cMat X *ᵥ z ∈ PiBar := by
    intro z hz
    rw [heq_ker, LinearMap.mem_ker]
    rw [Submodule.mem_span_pair] at hz
    obtain ⟨α, β, rfl⟩ := hz
    ext i; fin_cases i
    · have := hX 1 0 (star α) (star β)
      simp only [hForm, one_smul, zero_smul, add_zero, star_add, star_smul, star_star,
        cMat_mul, ← Matrix.mulVec_mulVec] at this
      simpa [L] using this
    · have := hX 0 1 (star α) (star β)
      simp only [hForm, one_smul, zero_smul, zero_add, star_add, star_smul, star_star,
        cMat_mul, ← Matrix.mulVec_mulVec] at this
      simpa [L] using this
  have hinv_bar_M₀ : ∀ z ∈ PiBar, cMat M₀ *ᵥ z ∈ PiBar := by
    intro z hz; rw [hM₀_eq]
    have hmap : cMat (Real.cos φ • Mφ - Real.sin φ • Aφ) =
        (Real.cos φ : ℂ) • cMat Mφ - (Real.sin φ : ℂ) • cMat Aφ := by ext i j; simp [cMat]
    rw [hmap, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec]
    exact PiBar.sub_mem (PiBar.smul_mem _ (hinv_bar Mφ hM0 z hz))
      (PiBar.smul_mem _ (hinv_bar Aφ hA0 z hz))
  have hinv_bar_A₀ : ∀ z ∈ PiBar, cMat A₀ *ᵥ z ∈ PiBar := by
    intro z hz; rw [hA₀_eq]
    have hmap : cMat (Real.sin φ • Mφ + Real.cos φ • Aφ) =
        (Real.sin φ : ℂ) • cMat Mφ + (Real.cos φ : ℂ) • cMat Aφ := by ext i j; simp [cMat]
    rw [hmap, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec]
    exact PiBar.add_mem (PiBar.smul_mem _ (hinv_bar Mφ hM0 z hz))
      (PiBar.smul_mem _ (hinv_bar Aφ hA0 z hz))
  have hinv_top (X : Mat) (hX : ∀ z ∈ PiBar, cMat X *ᵥ z ∈ PiBar) :
      ∀ x ∈ PiSub, cMat X *ᵥ x ∈ PiSub := by
    intro x hx
    rw [Submodule.mem_span_pair] at hx
    obtain ⟨α, β, rfl⟩ := hx
    have hst : star (α • u + β • star v) ∈ PiBar := by
      rw [Submodule.mem_span_pair]
      exact ⟨star α, star β, by simp [star_add, star_smul]⟩
    have hres := hX _ hst
    rw [cMat_mulVec_star] at hres
    rw [Submodule.mem_span_pair] at hres ⊢
    obtain ⟨γ, δ, hγδ⟩ := hres
    refine ⟨star γ, star δ, ?_⟩
    have h := congrArg star hγδ
    simpa [star_add, star_smul] using h
  let B : Matrix (Fin 4) (Fin 4) ℂ := Matrix.of fun i j => (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) j i
  have hBdet : B.det ≠ 0 := by
    intro h0
    obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hsum : ∑ j : Fin 4, w j • (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) j = 0 := by
      ext i; have := congrFun hw_ker i
      simpa [B, Matrix.mulVec, dotProduct, mul_comm] using this
    exact hw_ne (funext (Fintype.linearIndependent_iff.mp hli4 w hsum))
  let D_I : Matrix (Fin 4) (Fin 4) ℂ := Matrix.diagonal ![I, I, -I, -I]
  let C_c : Matrix (Fin 4) (Fin 4) ℂ := B * D_I * B⁻¹
  have hBcol (j : Fin 4) : B *ᵥ Pi.single j 1 = (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) j := by
    ext i; simp [B, Matrix.mulVec_single]
  have hC_on_col (j : Fin 4) : C_c *ᵥ (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) j =
      (![I, I, -I, -I] : Fin 4 → ℂ) j • (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) j := by
    rw [← hBcol j, Matrix.mulVec_mulVec]
    have hinv : B⁻¹ * B = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hBdet)
    calc
      (C_c * B) *ᵥ Pi.single j 1 = (B * D_I * (B⁻¹ * B)) *ᵥ Pi.single j 1 := by
        simp only [C_c, Matrix.mul_assoc]
      _ = B *ᵥ (D_I *ᵥ Pi.single j 1) := by rw [hinv, Matrix.mul_one, Matrix.mulVec_mulVec]
      _ = B *ᵥ ((![I, I, -I, -I] : Fin 4 → ℂ) j • Pi.single j 1) := by
        congr 1; ext i; by_cases h : i = j
        · subst h; simp [D_I, Matrix.mulVec_diagonal]
        · simp [D_I, Matrix.mulVec_diagonal, h]
      _ = _ := by rw [Matrix.mulVec_smul, hBcol j]
  have hC_on_Pi : ∀ x ∈ PiSub, C_c *ᵥ x = I • x := by
    intro x hx; rw [Submodule.mem_span_pair] at hx; obtain ⟨α, β, rfl⟩ := hx
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      show u = (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) 0 from rfl, hC_on_col 0,
      show star v = (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) 1 from rfl, hC_on_col 1]
    simp [smul_add, smul_smul, mul_comm]
  have hC_on_PiBar : ∀ z ∈ PiBar, C_c *ᵥ z = (-I) • z := by
    intro z hz; rw [Submodule.mem_span_pair] at hz; obtain ⟨α, β, rfl⟩ := hz
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      show star u = (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) 2 from rfl, hC_on_col 2,
      show v = (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) 3 from rfl, hC_on_col 3]
    simp [smul_add, smul_smul, mul_comm]
  have hC_real_action (w : Fin 4 → ℂ) : C_c *ᵥ star w = star (C_c *ᵥ w) := by
    have hsplit : ∃ x ∈ PiSub, ∃ z ∈ PiBar, w = x + z := by
      let c := B⁻¹ *ᵥ w
      have hw : w = B *ᵥ c := by
        dsimp [c]; rw [Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hBdet), Matrix.one_mulVec]
      have hBc : B *ᵥ c = c 0 • u + c 1 • star v + (c 2 • star u + c 3 • v) := by
        ext i; simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]; ring
      exact ⟨c 0 • u + c 1 • star v, Submodule.mem_span_pair.mpr ⟨c 0, c 1, rfl⟩,
        c 2 • star u + c 3 • v, Submodule.mem_span_pair.mpr ⟨c 2, c 3, rfl⟩, hw.trans hBc⟩
    obtain ⟨x, hx, z, hz, rfl⟩ := hsplit
    have hsx : star x ∈ PiBar := by
      rw [Submodule.mem_span_pair] at hx ⊢; obtain ⟨α, β, rfl⟩ := hx
      exact ⟨star α, star β, by simp [star_add, star_smul]⟩
    have hsz : star z ∈ PiSub := by
      rw [Submodule.mem_span_pair] at hz ⊢; obtain ⟨α, β, rfl⟩ := hz
      exact ⟨star α, star β, by simp [star_add, star_smul]⟩
    rw [star_add, Matrix.mulVec_add, Matrix.mulVec_add, hC_on_Pi x hx, hC_on_PiBar z hz,
      hC_on_PiBar (star x) hsx, hC_on_Pi (star z) hsz]
    simp [star_add, star_smul]
  let C : Mat := Matrix.of fun i j => (C_c i j).re
  have hC_eq : cMat C = C_c := by
    ext i j
    have hcol := congrFun (hC_real_action (Pi.single j 1)) i
    have hst : star (Pi.single j 1 : Fin 4 → ℂ) = Pi.single j 1 := by
      ext k; by_cases hk : k = j <;> simp [hk]
    rw [hst] at hcol
    simp only [Matrix.mulVec_single, Pi.star_apply] at hcol
    have him := congrArg Complex.im hcol
    simp at him
    apply Complex.ext
    · simp [cMat, C]
    · simp [cMat, C]; linarith
  have hC_sq : C ^ 2 = -1 := by
    have hCc_sq : C_c * C_c = -1 := by
      have hinv : B⁻¹ * B = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hBdet)
      have hDsq : D_I * D_I = -1 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [D_I, Matrix.mul_apply, Fin.sum_univ_four]
      calc
        C_c * C_c = B * D_I * (B⁻¹ * B) * D_I * B⁻¹ := by simp only [C_c, Matrix.mul_assoc]
        _ = B * (D_I * D_I) * B⁻¹ := by rw [hinv, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = -(B * B⁻¹) := by rw [hDsq]; simp
        _ = -1 := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hBdet)]
    have h1 : cMat (C * C) = cMat (-1 : Mat) := by
      rw [cMat_mul, hC_eq, hCc_sq]; ext i j; by_cases h : i = j <;> simp [cMat, h]
    rw [pow_two]
    ext i j; exact Complex.ofReal_injective (congrFun (congrFun h1 i) j)
  have hC_comm (X : Mat) (hXbar : ∀ z ∈ PiBar, cMat X *ᵥ z ∈ PiBar) : C * X = X * C := by
    have hXtop := hinv_top X hXbar
    have hCc : C_c * cMat X = cMat X * C_c := by
      have hB_eq : (C_c * cMat X) * B = (cMat X * C_c) * B := by
        ext i j
        have hcol (k : Fin 4) : (C_c * cMat X) *ᵥ (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) k =
            (cMat X * C_c) *ᵥ (![u, star v, star u, v] : Fin 4 → Fin 4 → ℂ) k := by
          fin_cases k
          · have hm : u ∈ PiSub := Submodule.subset_span (by simp)
            change (C_c * cMat X) *ᵥ u = (cMat X * C_c) *ᵥ u
            rw [← Matrix.mulVec_mulVec u C_c (cMat X), ← Matrix.mulVec_mulVec u (cMat X) C_c,
              hC_on_Pi u hm, hC_on_Pi _ (hXtop u hm), Matrix.mulVec_smul]
          · have hm : star v ∈ PiSub := Submodule.subset_span (by simp)
            change (C_c * cMat X) *ᵥ star v = (cMat X * C_c) *ᵥ star v
            rw [← Matrix.mulVec_mulVec (star v) C_c (cMat X), ← Matrix.mulVec_mulVec (star v) (cMat X) C_c,
              hC_on_Pi (star v) hm, hC_on_Pi _ (hXtop (star v) hm), Matrix.mulVec_smul]
          · have hm : star u ∈ PiBar := Submodule.subset_span (by simp)
            change (C_c * cMat X) *ᵥ star u = (cMat X * C_c) *ᵥ star u
            rw [← Matrix.mulVec_mulVec (star u) C_c (cMat X), ← Matrix.mulVec_mulVec (star u) (cMat X) C_c,
              hC_on_PiBar (star u) hm, hC_on_PiBar _ (hXbar (star u) hm), Matrix.mulVec_smul]
          · have hm : v ∈ PiBar := Submodule.subset_span (by simp)
            change (C_c * cMat X) *ᵥ v = (cMat X * C_c) *ᵥ v
            rw [← Matrix.mulVec_mulVec v C_c (cMat X), ← Matrix.mulVec_mulVec v (cMat X) C_c,
              hC_on_PiBar v hm, hC_on_PiBar _ (hXbar v hm), Matrix.mulVec_smul]
        have h := congrFun (hcol j) i
        rw [← hBcol j, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec] at h
        simpa [Matrix.mulVec_single] using h
      have h := congrArg (fun M => M * B⁻¹) hB_eq
      simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hBdet)] using h
    have h1 : cMat (C * X) = cMat (X * C) := by rw [cMat_mul, cMat_mul, hC_eq, hCc]
    ext i j; exact Complex.ofReal_injective (congrFun (congrFun h1 i) j)
  have hCM : C * M₀ = M₀ * C := hC_comm M₀ hinv_bar_M₀
  have hCA : C * A₀ = A₀ * C := hC_comm A₀ hinv_bar_A₀
  obtain ⟨α, β, γ, δ, hC_blk⟩ := spectral_commutant_block_diagonal a b c d hb hd hne C hCM
  rw [hC_blk] at hC_sq
  have h00 := congrFun (congrFun hC_sq 0) 0
  have h10 := congrFun (congrFun hC_sq 1) 0
  have h22 := congrFun (congrFun hC_sq 2) 2
  have h32 := congrFun (congrFun hC_sq 3) 2
  simp [pow_two, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] at h00 h10 h22 h32
  have hβ_ne : β ≠ 0 := by intro h0; rw [h0] at h00; nlinarith [sq_nonneg α]
  have hδ_ne : δ ≠ 0 := by intro h0; rw [h0] at h22; nlinarith [sq_nonneg γ]
  have hα0 : α = 0 := (mul_eq_zero.mp (by linear_combination h10 : 2 * α * β = 0)).resolve_right hβ_ne |>
    fun h => by linarith
  have hγ0 : γ = 0 := (mul_eq_zero.mp (by linear_combination h32 : 2 * γ * δ = 0)).resolve_right hδ_ne |>
    fun h => by linarith
  have hβsq : β ^ 2 = 1 := by rw [hα0] at h00; linarith
  have hδsq : δ ^ 2 = 1 := by rw [hγ0] at h22; linarith
  have hβδ : β = -δ := by
    have hpm : β = δ ∨ β = -δ := by
      have : (β - δ) * (β + δ) = 0 := by linear_combination hβsq - hδsq
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases hpm with hsame | hopp
    · exfalso
      rw [hC_blk, hα0, hγ0, hsame] at hCA
      have h02 := congrFun (congrFun hCA 0) 2
      have h03 := congrFun (congrFun hCA 0) 3
      simp [spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] at h02 h03
      have he1 : A₀ 0 3 = -A₀ 1 2 := by
        have : δ * (A₀ 0 3 + A₀ 1 2) = 0 := by linear_combination -h02
        linarith [(mul_eq_zero.mp this).resolve_left hδ_ne]
      have he2 : A₀ 1 3 = A₀ 0 2 := by
        have : δ * (A₀ 0 2 - A₀ 1 3) = 0 := by linear_combination -h03
        linarith [(mul_eq_zero.mp this).resolve_left hδ_ne]
      have hneg := (division_crossBlocks_det_neg a b c d hb hd A₀ hdiv).1
      have hdet : (cross12 A₀).det = A₀ 0 2 ^ 2 + A₀ 1 2 ^ 2 := by
        simp [cross12, Matrix.det_fin_two, he1, he2]; ring
      nlinarith [sq_nonneg (A₀ 0 2), sq_nonneg (A₀ 1 2)]
    · exact hopp
  have hC_sc : C = β • spectralBlocks 0 1 0 (-1) := by
    rw [hC_blk, hα0, hγ0, show δ = -β by linarith]
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  rw [hC_sc, Matrix.smul_mul, Matrix.mul_smul] at hCA
  have hinv := congrArg (fun X => β⁻¹ • X) hCA
  simp only [smul_smul, inv_mul_cancel₀ hβ_ne, one_smul] at hinv
  exact hinv.symm

private theorem exists_unit_eigenvector (M : Matrix (Fin 4) (Fin 4) ℂ) (m : ℂ)
    (hm : (m • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det = 0) :
    ∃ v : Fin 4 → ℂ, ‖v‖ = 1 ∧ M *ᵥ v = m • v := by
  obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hm
  have hwn : ‖w‖ ≠ 0 := norm_ne_zero_iff.mpr hw_ne
  refine ⟨((‖w‖⁻¹ : ℝ) : ℂ) • w, ?_, ?_⟩
  · rw [norm_smul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg w)),
      inv_mul_cancel₀ hwn]
  · rw [Matrix.mulVec_smul, smul_comm]
    congr 1
    simp only [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hw_ker
    exact hw_ker.symm

private theorem tendsto_mulVec_c {Ms : ℕ → Matrix (Fin 4) (Fin 4) ℂ} {M : Matrix (Fin 4) (Fin 4) ℂ}
    {xs : ℕ → Fin 4 → ℂ} {x : Fin 4 → ℂ}
    (hM : Tendsto Ms atTop (𝓝 M)) (hx : Tendsto xs atTop (𝓝 x)) :
    Tendsto (fun n => Ms n *ᵥ xs n) atTop (𝓝 (M *ᵥ x)) := by
  rw [tendsto_pi_nhds]; intro i
  simp_rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have h (j : Fin 4) := (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hM i) j).mul (tendsto_pi_nhds.mp hx j)
  exact (((h 0).add (h 1)).add (h 2)).add (h 3)

private theorem eigenpairs_tendsto_subseq (M₀ A₀ : Mat)
    (hdiv : IsDivisionTriple M₀ A₀)
    (φs : ℕ → ℝ) (φ₀ : ℝ) (hφ : Tendsto φs atTop (𝓝 φ₀))
    (m₁s m₂s : ℕ → ℂ) (us vs : ℕ → Fin 4 → ℂ)
    (hm₁_pos : ∀ n, 0 < (m₁s n).im) (hm₂_pos : ∀ n, 0 < (m₂s n).im)
    (hcp : ∀ n, (cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀)).charpoly =
      (Polynomial.X - Polynomial.C (m₁s n)) * (Polynomial.X - Polynomial.C (star (m₁s n))) *
      (Polynomial.X - Polynomial.C (m₂s n)) * (Polynomial.X - Polynomial.C (star (m₂s n))))
    (hu_norm : ∀ n, ‖us n‖ = 1) (hv_norm : ∀ n, ‖vs n‖ = 1)
    (hu_eig : ∀ n, cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀) *ᵥ us n = m₁s n • us n)
    (hv_eig : ∀ n, cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀) *ᵥ vs n = m₂s n • vs n) :
    ∃ (σ : ℕ → ℕ) (m₁ m₂ : ℂ) (u v : Fin 4 → ℂ),
      StrictMono σ ∧ 0 < m₁.im ∧ 0 < m₂.im ∧ ‖u‖ = 1 ∧ ‖v‖ = 1 ∧
      Tendsto (m₁s ∘ σ) atTop (𝓝 m₁) ∧ Tendsto (m₂s ∘ σ) atTop (𝓝 m₂) ∧
      Tendsto (us ∘ σ) atTop (𝓝 u) ∧ Tendsto (vs ∘ σ) atTop (𝓝 v) ∧
      cMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀) *ᵥ u = m₁ • u ∧
      cMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀) *ᵥ v = m₂ • v ∧
      (cMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀)).charpoly =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  let Mf : ℝ → Mat := fun φ => Real.cos φ • M₀ + Real.sin φ • A₀
  -- Uniform bound on eigenvalues |m_k(n)| ≤ 4 * (max entry of M₀ + max entry of A₀)
  let B : ℝ := 4 * (∑ i : Fin 4, ∑ j : Fin 4, (|M₀ i j| + |A₀ i j|)) + 1
  have hbound_eig (φ : ℝ) (m : ℂ) (w : Fin 4 → ℂ) (hwn : ‖w‖ = 1)
      (he : cMat (Mf φ) *ᵥ w = m • w) : ‖m‖ ≤ B := by
    have hnorm : ‖m‖ = ‖cMat (Mf φ) *ᵥ w‖ := by
      have := congrArg norm he; rw [norm_smul, hwn, mul_one] at this; exact this.symm
    rw [hnorm, pi_norm_le_iff_of_nonneg (by
      have hnn : 0 ≤ ∑ i' : Fin 4, ∑ j : Fin 4, (|M₀ i' j| + |A₀ i' j|) :=
        Finset.sum_nonneg fun i' _ => Finset.sum_nonneg fun j _ => by positivity
      dsimp [B]; linarith)]
    intro i
    calc
      ‖(cMat (Mf φ) *ᵥ w) i‖ = ‖∑ j : Fin 4, (Mf φ i j : ℂ) * w j‖ := rfl
      _ ≤ ∑ j : Fin 4, ‖(Mf φ i j : ℂ) * w j‖ := norm_sum_le _ _
      _ ≤ ∑ j : Fin 4, (|M₀ i j| + |A₀ i j|) := by
        refine Finset.sum_le_sum fun j _ => ?_
        rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
        have hwj : ‖w j‖ ≤ 1 := by
          calc ‖w j‖ ≤ ‖w‖ := norm_le_pi_norm w j
            _ = 1 := hwn
        have habs : |Mf φ i j| ≤ |M₀ i j| + |A₀ i j| := by
          dsimp [Mf]
          calc
            |Real.cos φ * M₀ i j + Real.sin φ * A₀ i j|
                ≤ |Real.cos φ * M₀ i j| + |Real.sin φ * A₀ i j| := abs_add_le _ _
            _ = |Real.cos φ| * |M₀ i j| + |Real.sin φ| * |A₀ i j| := by rw [abs_mul, abs_mul]
            _ ≤ 1 * |M₀ i j| + 1 * |A₀ i j| := by
              gcongr
              · exact Real.abs_cos_le_one φ
              · exact Real.abs_sin_le_one φ
            _ = |M₀ i j| + |A₀ i j| := by ring
        calc
          |Mf φ i j| * ‖w j‖ ≤ (|M₀ i j| + |A₀ i j|) * 1 :=
            mul_le_mul habs hwj (norm_nonneg _) (by positivity)
          _ = |M₀ i j| + |A₀ i j| := mul_one _
      _ ≤ ∑ i' : Fin 4, ∑ j : Fin 4, (|M₀ i' j| + |A₀ i' j|) :=
        Finset.single_le_sum (f := fun i' => ∑ j : Fin 4, (|M₀ i' j| + |A₀ i' j|))
          (fun i' _ => Finset.sum_nonneg fun j _ => by positivity) (Finset.mem_univ i)
      _ ≤ B := by
        have hnn : 0 ≤ ∑ i' : Fin 4, ∑ j : Fin 4, (|M₀ i' j| + |A₀ i' j|) :=
          Finset.sum_nonneg fun i' _ => Finset.sum_nonneg fun j _ => by positivity
        dsimp [B]; linarith
  let K : Set (ℂ × ℂ × (Fin 4 → ℂ) × (Fin 4 → ℂ)) :=
    Metric.closedBall 0 B ×ˢ Metric.closedBall 0 B ×ˢ Metric.sphere 0 1 ×ˢ Metric.sphere 0 1
  have hK_compact : IsCompact K :=
    (isCompact_closedBall (0 : ℂ) B).prod <| (isCompact_closedBall (0 : ℂ) B).prod <|
      (isCompact_sphere (0 : Fin 4 → ℂ) 1).prod (isCompact_sphere (0 : Fin 4 → ℂ) 1)
  have hmem (n : ℕ) : (m₁s n, m₂s n, us n, vs n) ∈ K := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [Metric.mem_closedBall, dist_zero_right]; exact hbound_eig _ _ _ (hu_norm n) (hu_eig n)
    · simp [Metric.mem_closedBall, dist_zero_right]; exact hbound_eig _ _ _ (hv_norm n) (hv_eig n)
    · simp [hu_norm n]
    · simp [hv_norm n]
  obtain ⟨⟨m₁, m₂, u, v⟩, hlim_mem, σ, hσ, hlim⟩ := hK_compact.tendsto_subseq hmem
  have hm₁_lim : Tendsto (m₁s ∘ σ) atTop (𝓝 m₁) := (continuous_fst.tendsto _).comp hlim
  have hm₂_lim : Tendsto (m₂s ∘ σ) atTop (𝓝 m₂) :=
    ((continuous_fst.comp continuous_snd).tendsto _).comp hlim
  have hu_lim : Tendsto (us ∘ σ) atTop (𝓝 u) :=
    ((continuous_fst.comp (continuous_snd.comp continuous_snd)).tendsto _).comp hlim
  have hv_lim : Tendsto (vs ∘ σ) atTop (𝓝 v) :=
    ((continuous_snd.comp (continuous_snd.comp continuous_snd)).tendsto _).comp hlim
  have hφ_sub : Tendsto (φs ∘ σ) atTop (𝓝 φ₀) := hφ.comp hσ.tendsto_atTop
  have hMf_lim : Tendsto (fun n => cMat (Mf (φs (σ n)))) atTop (𝓝 (cMat (Mf φ₀))) :=
    (continuous_cMat (show Continuous Mf by dsimp [Mf]; fun_prop)).continuousAt.tendsto.comp hφ_sub
  have hu_eig0 : cMat (Mf φ₀) *ᵥ u = m₁ • u :=
    tendsto_nhds_unique ((tendsto_mulVec_c hMf_lim hu_lim).congr fun n => hu_eig (σ n))
      (hm₁_lim.smul hu_lim)
  have hv_eig0 : cMat (Mf φ₀) *ᵥ v = m₂ • v :=
    tendsto_nhds_unique ((tendsto_mulVec_c hMf_lim hv_lim).congr fun n => hv_eig (σ n))
      (hm₂_lim.smul hv_lim)
  have hcp0 : (cMat (Mf φ₀)).charpoly =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    apply Polynomial.funext; intro z
    have hL : Tendsto (fun n => (cMat (Mf (φs (σ n)))).charpoly.eval z) atTop
        (𝓝 ((cMat (Mf φ₀)).charpoly.eval z)) := by
      simp_rw [charpoly_eval_eq_det]
      have hsub : Continuous (fun A : Matrix (Fin 4) (Fin 4) ℂ =>
          z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - A) := continuous_const.sub continuous_id
      exact hsub.matrix_det.tendsto _ |>.comp hMf_lim
    have hR : Tendsto (fun n => (z - m₁s (σ n)) * (z - star (m₁s (σ n))) *
        (z - m₂s (σ n)) * (z - star (m₂s (σ n)))) atTop
        (𝓝 ((z - m₁) * (z - star m₁) * (z - m₂) * (z - star m₂))) := by
      have hm1s : Tendsto (fun n => star (m₁s (σ n))) atTop (𝓝 (star m₁)) :=
        (continuous_star.tendsto _).comp hm₁_lim
      have hm2s : Tendsto (fun n => star (m₂s (σ n))) atTop (𝓝 (star m₂)) :=
        (continuous_star.tendsto _).comp hm₂_lim
      exact (((tendsto_const_nhds.sub hm₁_lim).mul (tendsto_const_nhds.sub hm1s)).mul
        (tendsto_const_nhds.sub hm₂_lim)).mul (tendsto_const_nhds.sub hm2s)
    have hagree (n : ℕ) : (cMat (Mf (φs (σ n)))).charpoly.eval z =
        (z - m₁s (σ n)) * (z - star (m₁s (σ n))) * (z - m₂s (σ n)) * (z - star (m₂s (σ n))) := by
      rw [hcp (σ n)]; simp
    simpa [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] using
      tendsto_nhds_unique (hL.congr hagree) hR
  have hm₁_nn : 0 ≤ m₁.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hm₁_lim)
    (Eventually.of_forall fun n => (hm₁_pos (σ n)).le)
  have hm₂_nn : 0 ≤ m₂.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hm₂_lim)
    (Eventually.of_forall fun n => (hm₂_pos (σ n)).le)
  have hno_real (r : ℝ) : (Mf φ₀ - r • 1).det ≠ 0 := by
    have hcomb : Mf φ₀ - r • 1 = (-r) • (1 : Mat) + Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀ := by
      dsimp [Mf]; module
    rw [hcomb]; apply hdiv
    by_contra! hz
    have h1 := Real.cos_sq_add_sin_sq φ₀
    rw [hz.2.1, hz.2.2] at h1; norm_num at h1
  have hm_im_ne (m : ℂ) (hmr : (cMat (Mf φ₀)).charpoly.eval m = 0) : m.im ≠ 0 := by
    intro him
    have hzr : m = (m.re : ℂ) := Complex.ext rfl (by simpa using him)
    rw [hzr, charpoly_eval_eq_det] at hmr
    have hdet : ((m.re • (1 : Mat) - Mf φ₀).det : ℂ) = 0 := by
      have : (m.re : ℂ) • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat (Mf φ₀) =
          RingHom.mapMatrix Complex.ofRealHom (m.re • (1 : Mat) - Mf φ₀) := by
        ext i j; by_cases h : i = j <;> simp [cMat, h]
      rw [this, ← RingHom.map_det] at hmr
      simpa using hmr
    have hdet0 : (m.re • (1 : Mat) - Mf φ₀).det = 0 := Complex.ofReal_eq_zero.mp hdet
    have hneg : m.re • (1 : Mat) - Mf φ₀ = (-1 : ℝ) • (Mf φ₀ - m.re • 1) := by
      ext i j; simp
    rw [hneg, Matrix.det_smul] at hdet0
    exact hno_real m.re (by norm_num at hdet0; exact hdet0)
  have hm₁_im_pos : 0 < m₁.im := lt_of_le_of_ne hm₁_nn (Ne.symm (hm_im_ne m₁ (by rw [hcp0]; simp)))
  have hm₂_im_pos : 0 < m₂.im := lt_of_le_of_ne hm₂_nn (Ne.symm (hm_im_ne m₂ (by rw [hcp0]; simp)))
  have hun : ‖u‖ = 1 := by simpa [K, Metric.mem_sphere, dist_zero_right] using hlim_mem.2.2.1
  have hvn : ‖v‖ = 1 := by simpa [K, Metric.mem_sphere, dist_zero_right] using hlim_mem.2.2.2
  exact ⟨σ, m₁, m₂, u, v, hσ, hm₁_im_pos, hm₂_im_pos, hun, hvn,
    hm₁_lim, hm₂_lim, hu_lim, hv_lim, hu_eig0, hv_eig0, hcp0⟩

/-- Predicate: at simple `φ`, `h_{Ω A(φ)}` is positive (resp. negative) semidefinite on `W_-(M(φ))`. -/
private def circleSimplePSD (M₀ A₀ Ω : Mat) (φ : ℝ) : Prop :=
  ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
    0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
    cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₁ = m₁ • f₁ →
    cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₂ = m₂ • f₂ →
    ∀ α β : ℂ, 0 ≤ (hForm (Ω * (-Real.sin φ • M₀ + Real.cos φ • A₀))
      (α • f₁ + β • star f₂) (α • f₁ + β • star f₂)).re

private def circleSimpleNSD (M₀ A₀ Ω : Mat) (φ : ℝ) : Prop :=
  ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
    0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
    cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₁ = m₁ • f₁ →
    cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₂ = m₂ • f₂ →
    ∀ α β : ℂ, (hForm (Ω * (-Real.sin φ • M₀ + Real.cos φ • A₀))
      (α • f₁ + β • star f₂) (α • f₁ + β • star f₂)).re ≤ 0

private theorem simple_eigenlines_unique (M : Mat) (m₁ m₂ m₁' m₂' : ℂ)
    (f₁ f₂ f₁' f₂' : Fin 4 → ℂ)
    (hm₁ : 0 < m₁.im) (hm₂ : 0 < m₂.im) (hne : m₁ ≠ m₂)
    (hm₁' : 0 < m₁'.im) (hm₂' : 0 < m₂'.im) (hne' : m₁' ≠ m₂')
    (hf₁ : f₁ ≠ 0) (hf₂ : f₂ ≠ 0) (hf₁' : f₁' ≠ 0) (hf₂' : f₂' ≠ 0)
    (he₁ : cMat M *ᵥ f₁ = m₁ • f₁) (he₂ : cMat M *ᵥ f₂ = m₂ • f₂)
    (he₁' : cMat M *ᵥ f₁' = m₁' • f₁') (he₂' : cMat M *ᵥ f₂' = m₂' • f₂') :
    (∃ c₁ c₂ : ℂ, f₁' = c₁ • f₁ ∧ f₂' = c₂ • f₂) ∨
    (∃ c₁ c₂ : ℂ, f₁' = c₁ • f₂ ∧ f₂' = c₂ • f₁) := by
  have he₁s : cMat M *ᵥ star f₁ = star m₁ • star f₁ := by rw [cMat_mulVec_star, he₁, star_smul]
  have he₂s : cMat M *ᵥ star f₂ = star m₂ • star f₂ := by rw [cMat_mulVec_star, he₂, star_smul]
  have hμ_inj : Function.Injective (![m₁, star m₁, m₂, star m₂] : Fin 4 → ℂ) := by
    intro i j hij
    have h1 : m₁ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
    have h2 : m₂ ≠ star m₂ := fun h => by have := congrArg Complex.im h; simp at this; linarith
    have h12' : m₁ ≠ star m₂ := fun h => by have := congrArg Complex.im h; simp at this; linarith
    have h21' : m₂ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
    have h12s : star m₁ ≠ star m₂ := fun h => hne (by simpa using congrArg star h)
    fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
      first | exact absurd hij hne | exact absurd hij.symm hne
            | exact absurd hij h1 | exact absurd hij.symm h1
            | exact absurd hij h2 | exact absurd hij.symm h2
            | exact absurd hij h12' | exact absurd hij.symm h12'
            | exact absurd hij h21' | exact absurd hij.symm h21'
            | exact absurd hij h12s | exact absurd hij.symm h12s
  have hli : LinearIndependent ℂ (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) := by
    apply eigenvectors_four_linearIndependent (M := cMat M) hμ_inj
    · intro k; fin_cases k <;> simp [hf₁, hf₂]
    · intro k; fin_cases k <;> simp [he₁, he₁s, he₂, he₂s]
  have hspan : Submodule.span ℂ (Set.range (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ)) = ⊤ :=
    Submodule.eq_top_of_finrank_eq (by rw [finrank_span_eq_card hli]; simp)
  have hmem (w : Fin 4 → ℂ) (m : ℂ) (hm : 0 < m.im) (hw : w ≠ 0) (he : cMat M *ᵥ w = m • w) :
      (m = m₁ ∧ ∃ c : ℂ, w = c • f₁) ∨ (m = m₂ ∧ ∃ c : ℂ, w = c • f₂) := by
    have htop : w ∈ Submodule.span ℂ (Set.range (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ)) := by
      rw [hspan]; trivial
    rw [Submodule.mem_span_range_iff_exists_fun] at htop
    obtain ⟨c, hc⟩ := htop
    have hM := congrArg (fun x => cMat M *ᵥ x) hc
    rw [he, ← hc, Matrix.mulVec_sum, Finset.smul_sum] at hM
    have hdiff : ∑ i : Fin 4, (c i * ((![m₁, star m₁, m₂, star m₂] : Fin 4 → ℂ) i - m)) •
        (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) i = 0 := by
      have h1 : ∑ i : Fin 4, (c i * (![m₁, star m₁, m₂, star m₂] : Fin 4 → ℂ) i) •
          (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) i =
          ∑ i : Fin 4, (c i * m) • (![f₁, star f₁, f₂, star f₂] : Fin 4 → Fin 4 → ℂ) i := by
        convert hM using 2 with i
        · fin_cases i <;> simp [Matrix.mulVec_smul, he₁, he₁s, he₂, he₂s, smul_smul]
        · rw [smul_smul]; ring_nf
      rw [← sub_eq_zero, ← Finset.sum_sub_distrib] at h1
      convert h1 using 2 with i; rw [← sub_smul]; ring_nf
    have hcoef := Fintype.linearIndependent_iff.mp hli _ hdiff
    have hc1 : c 1 = 0 := by
      have h := hcoef 1; simp at h
      exact h.resolve_right (sub_ne_zero.mpr fun heq => by
        have := congrArg Complex.im heq; simp at this; linarith)
    have hc3 : c 3 = 0 := by
      have h := hcoef 3; simp at h
      exact h.resolve_right (sub_ne_zero.mpr fun heq => by
        have := congrArg Complex.im heq; simp at this; linarith)
    by_cases h0 : c 0 = 0
    · have h2 : c 2 ≠ 0 := by
        intro hc2; apply hw; rw [← hc, Fin.sum_univ_four]
        simp [h0, hc1, hc2, hc3]
      have hm2 : m = m₂ := by
        have h := hcoef 2; simp at h
        exact (sub_eq_zero.mp (h.resolve_left h2)).symm
      right; refine ⟨hm2, c 2, ?_⟩
      rw [← hc, Fin.sum_univ_four]; simp [h0, hc1, hc3]
    · have hm1 : m = m₁ := by
        have h := hcoef 0; simp at h
        exact (sub_eq_zero.mp (h.resolve_left h0)).symm
      have hc2 : c 2 = 0 := by
        have h := hcoef 2; simp at h
        exact h.resolve_right (sub_ne_zero.mpr (by rw [hm1]; exact hne.symm))
      left; refine ⟨hm1, c 0, ?_⟩
      rw [← hc, Fin.sum_univ_four]; simp [hc1, hc2, hc3]
  rcases hmem f₁' m₁' hm₁' hf₁' he₁' with ⟨h1, c₁, hf1⟩ | ⟨h1, c₁, hf1⟩ <;>
    rcases hmem f₂' m₂' hm₂' hf₂' he₂' with ⟨h2, c₂, hf2⟩ | ⟨h2, c₂, hf2⟩
  · exact absurd (h1.trans h2.symm) hne'
  · left; exact ⟨c₁, c₂, hf1, hf2⟩
  · right; exact ⟨c₁, c₂, hf1, hf2⟩
  · exact absurd (h1.trans h2.symm) hne'

private theorem simple_circle_exists_eigenpairs (M₀ A₀ : Mat)
    (hdiv : IsDivisionTriple M₀ A₀) (φ : ℝ)
    (hdisc : charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0) :
    ∃ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
      0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧ ‖f₁‖ = 1 ∧ ‖f₂‖ = 1 ∧
      cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₁ = m₁ • f₁ ∧
      cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ f₂ = m₂ • f₂ ∧
      (cMat (Real.cos φ • M₀ + Real.sin φ • A₀)).charpoly =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  let M := Real.cos φ • M₀ + Real.sin φ • A₀
  have hno : ∀ r : ℝ, (M - r • 1).det ≠ 0 := by
    intro r
    have hcomb : M - r • 1 = (-r) • (1 : Mat) + Real.cos φ • M₀ + Real.sin φ • A₀ := by
      dsimp [M]; module
    rw [hcomb]; apply hdiv
    by_contra! hz
    have h1 := Real.cos_sq_add_sin_sq φ
    rw [hz.2.1, hz.2.2] at h1; norm_num at h1
  obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ := real_charpoly_roots_uhp M hno
  have hne : m₁ ≠ m₂ := by
    intro heq
    have hd := mat_charpoly_disc_of_roots M m₁ m₂ hcp
    rw [heq] at hd
    have h0 : (charpolyDiscMat M : ℂ) = 0 := by
      simpa [charpolyDiscMat] using hd
    exact hdisc (Complex.ofReal_injective h0)
  have hd1 : (m₁ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 := by
    rw [← charpoly_eval_eq_det, hcp]; simp
  have hd2 : (m₂ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 := by
    rw [← charpoly_eval_eq_det, hcp]; simp
  obtain ⟨f₁, hf₁, he₁⟩ := exists_unit_eigenvector (cMat M) m₁ hd1
  obtain ⟨f₂, hf₂, he₂⟩ := exists_unit_eigenvector (cMat M) m₂ hd2
  exact ⟨m₁, m₂, f₁, f₂, hm₁, hm₂, hne, hf₁, hf₂, he₁, he₂, hcp⟩

private theorem circleSimple_psd_or_nsd (M₀ A₀ Ω : Mat)
    (hdiv : IsDivisionTriple M₀ A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (hΩM₀ : Ω * M₀ = M₀.transpose * Ω) (hΩA₀ : Ω * A₀ = A₀.transpose * Ω)
    (hQ : ∀ (φ : ℝ) (P : Mat) (a' b' c' d' : ℝ),
      0 < b' → 0 < d' → (a' ≠ c' ∨ b' ≠ d') → P.det ≠ 0 →
      P⁻¹ * (Real.cos φ • M₀ + Real.sin φ • A₀) * P = spectralBlocks a' b' c' d' →
      ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T)
        (P⁻¹ * (-Real.sin φ • M₀ + Real.cos φ • A₀) * P)) ≤ 0)
    (φ : ℝ) (hdisc : charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0) :
    circleSimplePSD M₀ A₀ Ω φ ∨ circleSimpleNSD M₀ A₀ Ω φ := by
  let Mφ := Real.cos φ • M₀ + Real.sin φ • A₀
  let Aφ := -Real.sin φ • M₀ + Real.cos φ • A₀
  have hΩMφ : Ω * Mφ = Mφ.transpose * Ω := by
    simp only [Mφ, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
      Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
  have hΩAφ : Ω * Aφ = Aφ.transpose * Ω := by
    simp only [Aφ, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
      Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
  have hS_symm : (Ω * Aφ).IsSymm := by
    simp [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, hΩAφ]
  obtain ⟨m₁, m₂, f₁, f₂, hm₁, hm₂, hne, hf₁n, hf₂n, he₁, he₂, _⟩ :=
    simple_circle_exists_eigenpairs M₀ A₀ hdiv φ hdisc
  have hf₁ : f₁ ≠ 0 := by intro h; rw [h, norm_zero] at hf₁n; norm_num at hf₁n
  have hf₂ : f₂ ≠ 0 := by intro h; rw [h, norm_zero] at hf₂n; norm_num at hf₂n
  obtain ⟨hPdet, hPMP⟩ := realBasisOfEigenpairs_spec Mφ m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  have hne_ab : m₁.re ≠ m₂.re ∨ m₁.im ≠ m₂.im := by
    by_contra! h; exact hne (Complex.ext h.1 h.2)
  have hQφ := hQ φ (realBasisOfEigenpairs f₁ f₂) m₁.re m₁.im m₂.re m₂.im hm₁ hm₂ hne_ab hPdet hPMP
  have hsd := hForm_semidefinite_of_pfaffian_nonpos Mφ Aφ Ω m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂
    he₁ he₂ hΩ hΩdet hΩMφ hΩAφ hQφ
  rcases hsd with hpos | hneg
  · left
    intro m₁' m₂' f₁' f₂' hm₁' hm₂' hne' hf₁' hf₂' he₁' he₂' α β
    rcases simple_eigenlines_unique Mφ m₁ m₂ m₁' m₂' f₁ f₂ f₁' f₂'
        hm₁ hm₂ hne hm₁' hm₂' hne' hf₁ hf₂ hf₁' hf₂' he₁ he₂ he₁' he₂' with
      ⟨c₁, c₂, rfl, rfl⟩ | ⟨c₁, c₂, rfl, rfl⟩
    · simpa only [smul_smul, star_smul] using hpos (α * c₁) (β * star c₂)
    · have hst := hForm_star (Ω * Aφ) hS_symm (α • (c₁ • f₂) + β • star (c₂ • f₁))
      rw [← hst]
      have hrew : star (α • (c₁ • f₂) + β • star (c₂ • f₁)) =
          (star β * c₂) • f₁ + (star α * star c₁) • star f₂ := by
        simp [star_add, star_smul, smul_smul, add_comm]
      rw [hrew]; exact hpos (star β * c₂) (star α * star c₁)
  · right
    intro m₁' m₂' f₁' f₂' hm₁' hm₂' hne' hf₁' hf₂' he₁' he₂' α β
    rcases simple_eigenlines_unique Mφ m₁ m₂ m₁' m₂' f₁ f₂ f₁' f₂'
        hm₁ hm₂ hne hm₁' hm₂' hne' hf₁ hf₂ hf₁' hf₂' he₁ he₂ he₁' he₂' with
      ⟨c₁, c₂, rfl, rfl⟩ | ⟨c₁, c₂, rfl, rfl⟩
    · simpa only [smul_smul, star_smul] using hneg (α * c₁) (β * star c₂)
    · have hst := hForm_star (Ω * Aφ) hS_symm (α • (c₁ • f₂) + β • star (c₂ • f₁))
      rw [← hst]
      have hrew : star (α • (c₁ • f₂) + β • star (c₂ • f₁)) =
          (star β * c₂) • f₁ + (star α * star c₁) • star f₂ := by
        simp [star_add, star_smul, smul_smul, add_comm]
      rw [hrew]; exact hneg (star β * c₂) (star α * star c₁)

private theorem hermitian_zero_of_psd_nsd (S : Mat) (hS : S.IsSymm) (u v : Fin 4 → ℂ)
    (h0 : ∀ α β : ℂ, (hForm S (α • u + β • star v) (α • u + β • star v)).re = 0) :
    ∀ α₁ β₁ α₂ β₂ : ℂ, hForm S (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0 := by
  have hdiag (α β : ℂ) : hForm S (α • u + β • star v) (α • u + β • star v) = 0 :=
    Complex.ext (h0 α β) (hForm_self_im S hS _)
  have h11 : hForm S u u = 0 := by simpa using hdiag 1 0
  have h22 : hForm S (star v) (star v) = 0 := by simpa using hdiag 0 1
  have h12_re : (hForm S u (star v)).re = 0 := by
    have h := hdiag 1 1
    simp only [one_smul, hForm_add_left, hForm_add_right, h11, h22, zero_add, add_zero,
      hForm_symm_swap S hS u (star v)] at h
    have hr := congrArg Complex.re h
    simp at hr; linarith
  have h12_im : (hForm S u (star v)).im = 0 := by
    have h := hdiag I 1
    simp only [one_smul, hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right,
      h11, h22, mul_zero, zero_add, add_zero, hForm_symm_swap S hS u (star v)] at h
    have hr := congrArg Complex.re h
    simp at hr; linarith
  have h12 : hForm S u (star v) = 0 := Complex.ext h12_re h12_im
  have h21 : hForm S (star v) u = 0 := by rw [hForm_symm_swap S hS, h12, star_zero]
  intro α₁ β₁ α₂ β₂
  simp only [hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right,
    h11, h22, h12, h21, mul_zero, add_zero]

private theorem sign_constant_on_simple_interval (M₀ A₀ Ω : Mat)
    (hdiv : IsDivisionTriple M₀ A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (hΩM₀ : Ω * M₀ = M₀.transpose * Ω) (hΩA₀ : Ω * A₀ = A₀.transpose * Ω)
    (hQ : ∀ (φ : ℝ) (P : Mat) (a' b' c' d' : ℝ),
      0 < b' → 0 < d' → (a' ≠ c' ∨ b' ≠ d') → P.det ≠ 0 →
      P⁻¹ * (Real.cos φ • M₀ + Real.sin φ • A₀) * P = spectralBlocks a' b' c' d' →
      ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T)
        (P⁻¹ * (-Real.sin φ • M₀ + Real.cos φ • A₀) * P)) ≤ 0)
    (s : Set ℝ) (hconn : IsPreconnected s)
    (hsimple : ∀ φ ∈ s, charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0) :
    (∃ φ ∈ s, circleSimplePSD M₀ A₀ Ω φ ∧ circleSimpleNSD M₀ A₀ Ω φ) ∨
    (∀ φ ∈ s, circleSimplePSD M₀ A₀ Ω φ) ∨
    (∀ φ ∈ s, circleSimpleNSD M₀ A₀ Ω φ) := by
  let P : Set ℝ := {φ | φ ∈ s → circleSimplePSD M₀ A₀ Ω φ}
  let N : Set ℝ := {φ | φ ∈ s → circleSimpleNSD M₀ A₀ Ω φ}
  have hclosed_P : IsClosed {φ : s | circleSimplePSD M₀ A₀ Ω φ.1} := by
    rw [← isSeqClosed_iff_isClosed]
    intro φs φ hmem hlim
    have hdisc_n (n : ℕ) : charpolyDiscMat (Real.cos (φs n).1 • M₀ + Real.sin (φs n).1 • A₀) ≠ 0 :=
      hsimple _ (φs n).2
    choose m₁s m₂s us vs hm₁ hm₂ hne_s hun hvn he1s he2s hcps using
      fun n => simple_circle_exists_eigenpairs M₀ A₀ hdiv (φs n).1 (hdisc_n n)
    have hlim_r : Tendsto (fun n => (φs n).1) atTop (𝓝 φ.1) :=
      (continuous_subtype_val.tendsto _).comp hlim
    obtain ⟨σ, m₁, m₂, u, v, hσ, hm₁_pos, hm₂_pos, hu_n, hv_n, hm₁_l, hm₂_l, hu_l, hv_l,
      hu_e, hv_e, hcp0⟩ :=
      eigenpairs_tendsto_subseq M₀ A₀ hdiv (fun n => (φs n).1) φ.1 hlim_r m₁s m₂s us vs
        hm₁ hm₂ hcps hun hvn he1s he2s
    have hne0 : m₁ ≠ m₂ := by
      intro heq
      have hd := mat_charpoly_disc_of_roots (Real.cos φ.1 • M₀ + Real.sin φ.1 • A₀) m₁ m₂ hcp0
      rw [heq] at hd
      exact hsimple φ.1 φ.2 (Complex.ofReal_injective (by simpa [charpolyDiscMat] using hd))
    have hu_ne : u ≠ 0 := by intro h; rw [h, norm_zero] at hu_n; norm_num at hu_n
    have hv_ne : v ≠ 0 := by intro h; rw [h, norm_zero] at hv_n; norm_num at hv_n
    have hpos_uv (α β : ℂ) : 0 ≤ (hForm (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀))
        (α • u + β • star v) (α • u + β • star v)).re := by
      have htend : Tendsto (fun n =>
          (hForm (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀))
            (α • us (σ n) + β • star (vs (σ n))) (α • us (σ n) + β • star (vs (σ n)))).re)
          atTop (𝓝 ((hForm (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀))
            (α • u + β • star v) (α • u + β • star v)).re)) := by
        have hS_lim : Tendsto (fun n => cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)))
            atTop (𝓝 (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)))) := by
          have hc : Continuous (fun t : ℝ => cMat (Ω * (-Real.sin t • M₀ + Real.cos t • A₀))) :=
            continuous_cMat (continuous_const.matrix_mul (by fun_prop))
          exact hc.continuousAt.tendsto.comp (hlim_r.comp hσ.tendsto_atTop)
        have hw_lim : Tendsto (fun n => α • us (σ n) + β • star (vs (σ n)))
            atTop (𝓝 (α • u + β • star v)) :=
          (tendsto_const_nhds.smul hu_l).add (tendsto_const_nhds.smul ((continuous_star.tendsto _).comp hv_l))
        have hsw_lim : Tendsto (fun n => star (α • us (σ n) + β • star (vs (σ n))))
            atTop (𝓝 (star (α • u + β • star v))) := (continuous_star.tendsto _).comp hw_lim
        have hmv : Tendsto (fun n => cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)) *ᵥ
            star (α • us (σ n) + β • star (vs (σ n)))) atTop
            (𝓝 (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)) *ᵥ star (α • u + β • star v))) :=
          (Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
            (hS_lim.prodMk_nhds hsw_lim)
        have hdp : Tendsto (fun n => (α • us (σ n) + β • star (vs (σ n))) ⬝ᵥ
            (cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)) *ᵥ
              star (α • us (σ n) + β • star (vs (σ n))))) atTop
            (𝓝 ((α • u + β • star v) ⬝ᵥ
              (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)) *ᵥ star (α • u + β • star v)))) := by
          simp_rw [dotProduct, Fin.sum_univ_four]
          have ht (i : Fin 4) := ((continuous_apply i).tendsto _ |>.comp hw_lim).mul
            ((continuous_apply i).tendsto _ |>.comp hmv)
          exact (((ht 0).add (ht 1)).add (ht 2)).add (ht 3)
        exact (Complex.continuous_re.tendsto _).comp hdp
      exact ge_of_tendsto htend (Eventually.of_forall fun n =>
        hmem (σ n) _ _ _ _ (hm₁ _) (hm₂ _) (hne_s _)
          (fun h => by have := hun (σ n); rw [h, norm_zero] at this; norm_num at this)
          (fun h => by have := hvn (σ n); rw [h, norm_zero] at this; norm_num at this)
          (he1s _) (he2s _) α β)
    intro m₁' m₂' f₁' f₂' hm₁' hm₂' hne' hf₁' hf₂' he₁' he₂' α β
    have hS_symm : (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)).IsSymm := by
      have hΩAφ : Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀) =
          (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀).transpose * Ω := by
        simp only [Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
          Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
      rw [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, ← hΩAφ]
    rcases simple_eigenlines_unique (Real.cos φ.1 • M₀ + Real.sin φ.1 • A₀)
        m₁ m₂ m₁' m₂' u v f₁' f₂' hm₁_pos hm₂_pos hne0 hm₁' hm₂' hne'
        hu_ne hv_ne hf₁' hf₂' hu_e hv_e he₁' he₂' with
      ⟨c₁, c₂, rfl, rfl⟩ | ⟨c₁, c₂, rfl, rfl⟩
    · simpa [smul_smul, star_smul] using hpos_uv (α * c₁) (β * star c₂)
    · rw [← hForm_star _ hS_symm]
      simpa [star_add, star_smul, smul_smul, add_comm] using hpos_uv (star β * c₂) (star α * star c₁)
  have hclosed_N : IsClosed {φ : s | circleSimpleNSD M₀ A₀ Ω φ.1} := by
    rw [← isSeqClosed_iff_isClosed]
    intro φs φ hmem hlim
    have hdisc_n (n : ℕ) : charpolyDiscMat (Real.cos (φs n).1 • M₀ + Real.sin (φs n).1 • A₀) ≠ 0 :=
      hsimple _ (φs n).2
    choose m₁s m₂s us vs hm₁ hm₂ hne_s hun hvn he1s he2s hcps using
      fun n => simple_circle_exists_eigenpairs M₀ A₀ hdiv (φs n).1 (hdisc_n n)
    have hlim_r : Tendsto (fun n => (φs n).1) atTop (𝓝 φ.1) :=
      (continuous_subtype_val.tendsto _).comp hlim
    obtain ⟨σ, m₁, m₂, u, v, hσ, hm₁_pos, hm₂_pos, hu_n, hv_n, hm₁_l, hm₂_l, hu_l, hv_l,
      hu_e, hv_e, hcp0⟩ :=
      eigenpairs_tendsto_subseq M₀ A₀ hdiv (fun n => (φs n).1) φ.1 hlim_r m₁s m₂s us vs
        hm₁ hm₂ hcps hun hvn he1s he2s
    have hne0 : m₁ ≠ m₂ := by
      intro heq
      have hd := mat_charpoly_disc_of_roots (Real.cos φ.1 • M₀ + Real.sin φ.1 • A₀) m₁ m₂ hcp0
      rw [heq] at hd
      exact hsimple φ.1 φ.2 (Complex.ofReal_injective (by simpa [charpolyDiscMat] using hd))
    have hu_ne : u ≠ 0 := by intro h; rw [h, norm_zero] at hu_n; norm_num at hu_n
    have hv_ne : v ≠ 0 := by intro h; rw [h, norm_zero] at hv_n; norm_num at hv_n
    have hneg_uv (α β : ℂ) : (hForm (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀))
        (α • u + β • star v) (α • u + β • star v)).re ≤ 0 := by
      have htend : Tendsto (fun n =>
          (hForm (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀))
            (α • us (σ n) + β • star (vs (σ n))) (α • us (σ n) + β • star (vs (σ n)))).re)
          atTop (𝓝 ((hForm (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀))
            (α • u + β • star v) (α • u + β • star v)).re)) := by
        have hS_lim : Tendsto (fun n => cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)))
            atTop (𝓝 (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)))) := by
          have hc : Continuous (fun t : ℝ => cMat (Ω * (-Real.sin t • M₀ + Real.cos t • A₀))) :=
            continuous_cMat (continuous_const.matrix_mul (by fun_prop))
          exact hc.continuousAt.tendsto.comp (hlim_r.comp hσ.tendsto_atTop)
        have hw_lim : Tendsto (fun n => α • us (σ n) + β • star (vs (σ n)))
            atTop (𝓝 (α • u + β • star v)) :=
          (tendsto_const_nhds.smul hu_l).add (tendsto_const_nhds.smul ((continuous_star.tendsto _).comp hv_l))
        have hsw_lim : Tendsto (fun n => star (α • us (σ n) + β • star (vs (σ n))))
            atTop (𝓝 (star (α • u + β • star v))) := (continuous_star.tendsto _).comp hw_lim
        have hmv : Tendsto (fun n => cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)) *ᵥ
            star (α • us (σ n) + β • star (vs (σ n)))) atTop
            (𝓝 (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)) *ᵥ star (α • u + β • star v))) :=
          (Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
            (hS_lim.prodMk_nhds hsw_lim)
        have hdp : Tendsto (fun n => (α • us (σ n) + β • star (vs (σ n))) ⬝ᵥ
            (cMat (Ω * (-Real.sin (φs (σ n)).1 • M₀ + Real.cos (φs (σ n)).1 • A₀)) *ᵥ
              star (α • us (σ n) + β • star (vs (σ n))))) atTop
            (𝓝 ((α • u + β • star v) ⬝ᵥ
              (cMat (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)) *ᵥ star (α • u + β • star v)))) := by
          simp_rw [dotProduct, Fin.sum_univ_four]
          have ht (i : Fin 4) := ((continuous_apply i).tendsto _ |>.comp hw_lim).mul
            ((continuous_apply i).tendsto _ |>.comp hmv)
          exact (((ht 0).add (ht 1)).add (ht 2)).add (ht 3)
        exact (Complex.continuous_re.tendsto _).comp hdp
      exact le_of_tendsto htend (Eventually.of_forall fun n =>
        hmem (σ n) _ _ _ _ (hm₁ _) (hm₂ _) (hne_s _)
          (fun h => by have := hun (σ n); rw [h, norm_zero] at this; norm_num at this)
          (fun h => by have := hvn (σ n); rw [h, norm_zero] at this; norm_num at this)
          (he1s _) (he2s _) α β)
    intro m₁' m₂' f₁' f₂' hm₁' hm₂' hne' hf₁' hf₂' he₁' he₂' α β
    have hS_symm : (Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀)).IsSymm := by
      have hΩAφ : Ω * (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀) =
          (-Real.sin φ.1 • M₀ + Real.cos φ.1 • A₀).transpose * Ω := by
        simp only [Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
          Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
      rw [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, ← hΩAφ]
    rcases simple_eigenlines_unique (Real.cos φ.1 • M₀ + Real.sin φ.1 • A₀)
        m₁ m₂ m₁' m₂' u v f₁' f₂' hm₁_pos hm₂_pos hne0 hm₁' hm₂' hne'
        hu_ne hv_ne hf₁' hf₂' hu_e hv_e he₁' he₂' with
      ⟨c₁, c₂, rfl, rfl⟩ | ⟨c₁, c₂, rfl, rfl⟩
    · simpa [smul_smul, star_smul] using hneg_uv (α * c₁) (β * star c₂)
    · rw [← hForm_star _ hS_symm]
      simpa [star_add, star_smul, smul_smul, add_comm] using hneg_uv (star β * c₂) (star α * star c₁)
  by_cases hboth : ∃ φ ∈ s, circleSimplePSD M₀ A₀ Ω φ ∧ circleSimpleNSD M₀ A₀ Ω φ
  · exact Or.inl hboth
  · push Not at hboth
    have hcover : {φ : s | circleSimplePSD M₀ A₀ Ω φ.1} ∪ {φ : s | circleSimpleNSD M₀ A₀ Ω φ.1} =
        Set.univ := by
      ext φ; simp only [Set.mem_union, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
      exact circleSimple_psd_or_nsd M₀ A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ φ.1 (hsimple φ.1 φ.2)
    have hdisj : Disjoint {φ : s | circleSimplePSD M₀ A₀ Ω φ.1}
        {φ : s | circleSimpleNSD M₀ A₀ Ω φ.1} := by
      rw [Set.disjoint_left]; intro φ hp hn; exact hboth φ.1 φ.2 hp hn
    have hclopen : IsClopen {φ : s | circleSimplePSD M₀ A₀ Ω φ.1} := by
      refine ⟨hclosed_P, ?_⟩
      have hcompl : ({φ : s | circleSimplePSD M₀ A₀ Ω φ.1})ᶜ =
          {φ : s | circleSimpleNSD M₀ A₀ Ω φ.1} := by
        ext φ; constructor
        · intro h; rcases (Set.ext_iff.mp hcover φ).mpr trivial with hp | hn
          · exact absurd hp h
          · exact hn
        · intro hn hp; exact hboth φ.1 φ.2 hp hn
      rw [← isClosed_compl_iff, hcompl]; exact hclosed_N
    have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.mp hconn
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · right; right; intro φ hφ
      have hnot : (⟨φ, hφ⟩ : s) ∉ {x : s | circleSimplePSD M₀ A₀ Ω x.1} := by rw [hemp]; simp
      exact (circleSimple_psd_or_nsd M₀ A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ φ (hsimple φ hφ)).resolve_left hnot
    · right; left; intro φ hφ
      have : (⟨φ, hφ⟩ : s) ∈ Set.univ := trivial
      rw [← huniv] at this; exact this

private theorem limit_iso_and_sign
    (M₀ A₀ Ω : Mat) (φ₀ : ℝ) (φs : ℕ → ℝ) (hφs : Tendsto φs atTop (𝓝 φ₀))
    (us vs : ℕ → Fin 4 → ℂ) (u v : Fin 4 → ℂ)
    (hu : Tendsto us atTop (𝓝 u)) (hv : Tendsto vs atTop (𝓝 v))
    (hiso : ∀ (n : ℕ) (α₁ β₁ α₂ β₂ : ℂ),
      hForm Ω (α₁ • us n + β₁ • star (vs n)) (α₂ • us n + β₂ • star (vs n)) = 0 ∧
      hForm (Ω * (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀))
        (α₁ • us n + β₁ • star (vs n)) (α₂ • us n + β₂ • star (vs n)) = 0)
    (s : ℝ)
    (hsign : ∀ (n : ℕ) (α β : ℂ), 0 ≤ s * (hForm (Ω * (-Real.sin (φs n) • M₀ + Real.cos (φs n) • A₀))
      (α • us n + β • star (vs n)) (α • us n + β • star (vs n))).re) :
    (∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm Ω (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0 ∧
      hForm (Ω * (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀))
        (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v) = 0) ∧
    (∀ α β : ℂ, 0 ≤ s * (hForm (Ω * (-Real.sin φ₀ • M₀ + Real.cos φ₀ • A₀))
      (α • u + β • star v) (α • u + β • star v)).re) := by
  let Mf : ℝ → Mat := fun φ => Real.cos φ • M₀ + Real.sin φ • A₀
  let Af : ℝ → Mat := fun φ => -Real.sin φ • M₀ + Real.cos φ • A₀
  constructor
  · intro α₁ β₁ α₂ β₂
    have hw1 : Tendsto (fun n => α₁ • us n + β₁ • star (vs n)) atTop (𝓝 (α₁ • u + β₁ • star v)) :=
      (tendsto_const_nhds.smul hu).add (tendsto_const_nhds.smul ((continuous_star.tendsto _).comp hv))
    have hw2 : Tendsto (fun n => star (α₂ • us n + β₂ • star (vs n))) atTop
        (𝓝 (star (α₂ • u + β₂ • star v))) :=
      (continuous_star.tendsto _).comp
        ((tendsto_const_nhds.smul hu).add (tendsto_const_nhds.smul ((continuous_star.tendsto _).comp hv)))
    have hMlim : Tendsto (fun n => cMat (Ω * Mf (φs n))) atTop (𝓝 (cMat (Ω * Mf φ₀))) :=
      (continuous_cMat (continuous_const.matrix_mul (by dsimp [Mf]; fun_prop))).continuousAt.tendsto.comp hφs
    constructor
    · have ht : Tendsto (fun n => hForm Ω (α₁ • us n + β₁ • star (vs n))
          (α₂ • us n + β₂ • star (vs n))) atTop
          (𝓝 (hForm Ω (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v))) := by
        simp_rw [hForm, dotProduct, Fin.sum_univ_four]
        have hmv := (Continuous.matrix_mulVec (continuous_const (y := cMat Ω)) continuous_id).tendsto _ |>.comp hw2
        have hi (i : Fin 4) := ((continuous_apply i).tendsto _ |>.comp hw1).mul
          ((continuous_apply i).tendsto _ |>.comp hmv)
        exact (((hi 0).add (hi 1)).add (hi 2)).add (hi 3)
      exact tendsto_nhds_unique ht (tendsto_const_nhds.congr fun n => (hiso n α₁ β₁ α₂ β₂).1.symm)
    · have ht : Tendsto (fun n => hForm (Ω * Mf (φs n)) (α₁ • us n + β₁ • star (vs n))
          (α₂ • us n + β₂ • star (vs n))) atTop
          (𝓝 (hForm (Ω * Mf φ₀) (α₁ • u + β₁ • star v) (α₂ • u + β₂ • star v))) := by
        simp_rw [hForm, dotProduct, Fin.sum_univ_four]
        have hmv := (Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
          (hMlim.prodMk_nhds hw2)
        have hi (i : Fin 4) := ((continuous_apply i).tendsto _ |>.comp hw1).mul
          ((continuous_apply i).tendsto _ |>.comp hmv)
        exact (((hi 0).add (hi 1)).add (hi 2)).add (hi 3)
      exact tendsto_nhds_unique ht (tendsto_const_nhds.congr fun n => (hiso n α₁ β₁ α₂ β₂).2.symm)
  · intro α β
    have hw : Tendsto (fun n => α • us n + β • star (vs n)) atTop (𝓝 (α • u + β • star v)) :=
      (tendsto_const_nhds.smul hu).add (tendsto_const_nhds.smul ((continuous_star.tendsto _).comp hv))
    have hsw : Tendsto (fun n => star (α • us n + β • star (vs n))) atTop
        (𝓝 (star (α • u + β • star v))) := (continuous_star.tendsto _).comp hw
    have hAlim : Tendsto (fun n => cMat (Ω * Af (φs n))) atTop (𝓝 (cMat (Ω * Af φ₀))) :=
      (continuous_cMat (continuous_const.matrix_mul (by dsimp [Af]; fun_prop))).continuousAt.tendsto.comp hφs
    have ht : Tendsto (fun n => s * (hForm (Ω * Af (φs n))
        (α • us n + β • star (vs n)) (α • us n + β • star (vs n))).re) atTop
        (𝓝 (s * (hForm (Ω * Af φ₀) (α • u + β • star v) (α • u + β • star v)).re)) := by
      refine tendsto_const_nhds.mul ((Complex.continuous_re.tendsto _).comp ?_)
      simp_rw [hForm, dotProduct, Fin.sum_univ_four]
      have hmv := (Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
        (hAlim.prodMk_nhds hsw)
      have hi (i : Fin 4) := ((continuous_apply i).tendsto _ |>.comp hw).mul
        ((continuous_apply i).tendsto _ |>.comp hmv)
      exact (((hi 0).add (hi 1)).add (hi 2)).add (hi 3)
    exact ge_of_tendsto ht (Eventually.of_forall fun n => hsign n α β)

private theorem conclude_hForm_zero_of_same_plane
    (S : Mat) (hS : S.IsSymm) (uL vL uR vR : Fin 4 → ℂ)
    (hLP : ∀ α β : ℂ, 0 ≤ (hForm S (α • uL + β • star vL) (α • uL + β • star vL)).re)
    (hRN : ∀ α β : ℂ, (hForm S (α • uR + β • star vR) (α • uR + β • star vR)).re ≤ 0)
    (hsame : (∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL = c₁ • uR ∧ vL = c₂ • vR) ∨
             (∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL = c₁ • vR ∧ vL = c₂ • uR)) :
    ∀ α₁ β₁ α₂ β₂ : ℂ,
      hForm S (α₁ • uL + β₁ • star vL) (α₂ • uL + β₂ • star vL) = 0 := by
  apply hermitian_zero_of_psd_nsd S hS uL vL
  intro α β
  have h1 := hLP α β
  have h2 : (hForm S (α • uL + β • star vL) (α • uL + β • star vL)).re ≤ 0 := by
    rcases hsame with ⟨c₁, c₂, _, _, rfl, rfl⟩ | ⟨c₁, c₂, _, _, rfl, rfl⟩
    · simpa [smul_smul, star_smul] using hRN (α * c₁) (β * star c₂)
    · rw [← hForm_star _ hS]
      simpa [star_add, star_smul, smul_smul, add_comm] using
        hRN (star β * c₂) (star α * star c₁)
  linarith

private theorem span2_closed_of_det_zero (z d : Fin 2 → ℂ) (hd : d ≠ 0)
    (hdet0 : z 0 * d 1 - z 1 * d 0 = 0) : ∃ c : ℂ, z = c • d := by
  by_cases hd0 : d 0 = 0
  · have hd1 : d 1 ≠ 0 := fun h => hd (by ext i; fin_cases i <;> assumption)
    rw [hd0, mul_zero, sub_zero] at hdet0
    have hz0 : z 0 = 0 := (mul_eq_zero.mp hdet0).resolve_right hd1
    exact ⟨z 1 / d 1, by ext i; fin_cases i <;> simp [hd0, hz0, div_mul_cancel₀ _ hd1]⟩
  · refine ⟨z 0 / d 0, ?_⟩
    ext i; fin_cases i
    · simp [div_mul_cancel₀ _ hd0]
    · simp; field_simp [hd0]; linear_combination -hdet0

private theorem eig2_distinct_lines (M2 : Matrix (Fin 2) (Fin 2) ℂ) (lam1 lam2 : ℂ)
    (hlam : lam1 ≠ lam2) (x y : Fin 2 → ℂ) (hx : x ≠ 0) (hy : y ≠ 0)
    (hMx : M2 *ᵥ x = lam1 • x) (hMy : M2 *ᵥ y = lam2 • y) :
    (x 0 * y 1 - x 1 * y 0 ≠ 0) ∧
    (∀ z : Fin 2 → ℂ, M2 *ᵥ z = lam1 • z → ∃ c : ℂ, z = c • x) ∧
    (∀ z : Fin 2 → ℂ, M2 *ᵥ z = lam2 • z → ∃ c : ℂ, z = c • y) ∧
    (∀ η : ℂ, ∀ z : Fin 2 → ℂ, z ≠ 0 → M2 *ᵥ z = η • z → η = lam1 ∨ η = lam2) := by
  have hdet : x 0 * y 1 - x 1 * y 0 ≠ 0 := by
    intro h0
    obtain ⟨c, rfl⟩ := span2_closed_of_det_zero y x hx (by linear_combination -h0)
    have hc : c ≠ 0 := fun h => hy (by simp [h])
    rw [Matrix.mulVec_smul, hMx, smul_smul, smul_smul] at hMy
    have hdiff : (c * (lam1 - lam2)) • x = 0 := by
      ext i; have := congrFun hMy i
      simp only [Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at this ⊢
      linear_combination this
    exact hlam (sub_eq_zero.mp ((mul_eq_zero.mp ((smul_eq_zero.mp hdiff).resolve_right hx)).resolve_left hc))
  have hdecomp (z : Fin 2 → ℂ) : ∃ c₁ c₂ : ℂ, z = c₁ • x + c₂ • y := by
    have hdet' : y 1 * x 0 - y 0 * x 1 ≠ 0 := by convert hdet using 1; ring
    refine ⟨(z 0 * y 1 - z 1 * y 0) / (x 0 * y 1 - x 1 * y 0),
            (-z 0 * x 1 + z 1 * x 0) / (x 0 * y 1 - x 1 * y 0), ?_⟩
    ext i; fin_cases i <;> simp <;> field_simp [hdet, hdet'] <;> ring
  refine ⟨hdet, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨c₁, c₂, hz_eq⟩ := hdecomp z
    have hM := congrArg (fun v => M2 *ᵥ v) hz_eq
    rw [hz, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hMx, hMy, hz_eq] at hM
    have hc2 : (c₂ * (lam1 - lam2)) • y = 0 := by
      ext i; have := congrFun hM i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at this ⊢
      linear_combination this
    have hc20 : c₂ = 0 :=
      (mul_eq_zero.mp ((smul_eq_zero.mp hc2).resolve_right hy)).resolve_right (sub_ne_zero.mpr hlam)
    exact ⟨c₁, by simpa [hc20] using hz_eq⟩
  · intro z hz
    obtain ⟨c₁, c₂, hz_eq⟩ := hdecomp z
    have hM := congrArg (fun v => M2 *ᵥ v) hz_eq
    rw [hz, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hMx, hMy, hz_eq] at hM
    have hc1 : (c₁ * (lam2 - lam1)) • x = 0 := by
      ext i; have := congrFun hM i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at this ⊢
      linear_combination this
    have hc10 : c₁ = 0 :=
      (mul_eq_zero.mp ((smul_eq_zero.mp hc1).resolve_right hx)).resolve_right (sub_ne_zero.mpr hlam.symm)
    exact ⟨c₂, by simpa [hc10] using hz_eq⟩
  · intro η z hz hMz
    obtain ⟨c₁, c₂, hz_eq⟩ := hdecomp z
    have hM := congrArg (fun v => M2 *ᵥ v) hz_eq
    rw [hMz, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hMx, hMy, hz_eq] at hM
    have h1 : (c₁ * (lam1 - η)) • x + (c₂ * (lam2 - η)) • y = 0 := by
      ext i; have := congrFun hM i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at this ⊢
      linear_combination -this
    have h0 := congrFun h1 0; have h1' := congrFun h1 1; simp at h0 h1'
    have hc1_eq : c₁ * (lam1 - η) = 0 :=
      (mul_eq_zero.mp (by linear_combination y 1 * h0 - y 0 * h1' :
        (x 0 * y 1 - x 1 * y 0) * (c₁ * (lam1 - η)) = 0)).resolve_left hdet
    have hc2_eq : c₂ * (lam2 - η) = 0 :=
      (mul_eq_zero.mp (by linear_combination -x 1 * h0 + x 0 * h1' :
        (x 0 * y 1 - x 1 * y 0) * (c₂ * (lam2 - η)) = 0)).resolve_left hdet
    by_cases hc1 : c₁ = 0
    · have hc2 : c₂ ≠ 0 := fun h => hz (by simp [hz_eq, hc1, h])
      right; exact (sub_eq_zero.mp ((mul_eq_zero.mp hc2_eq).resolve_left hc2)).symm
    · left; exact (sub_eq_zero.mp ((mul_eq_zero.mp hc1_eq).resolve_left hc1)).symm

private theorem semisimple_eigenbasis_spec (M : Mat) (m₀ : ℂ) (hm₀ : 0 < m₀.im)
    (e₁ e₂ : Fin 4 → ℂ) (he₁ : cMat M *ᵥ e₁ = m₀ • e₁) (he₂ : cMat M *ᵥ e₂ = m₀ • e₂)
    (he₁_ne : e₁ ≠ 0) (he₂_not : ∀ c : ℂ, e₂ ≠ c • e₁) :
    let E : Matrix (Fin 4) (Fin 4) ℂ :=
      Matrix.of fun i j => (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) j i
    LinearIndependent ℂ (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) ∧
    E.det ≠ 0 ∧ E⁻¹ * E = 1 ∧ E * E⁻¹ = 1 ∧
    E⁻¹ * cMat M * E = Matrix.diagonal ![m₀, m₀, star m₀, star m₀] := by
  intro E
  have hli_K : LinearIndependent ℂ (![e₁, e₂] : Fin 2 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have h1 : c 0 • e₁ + c 1 • e₂ = 0 := by simpa [Fin.sum_univ_two] using hc
    have hc1 : c 1 = 0 := by
      by_contra hne1
      apply he₂_not (-(c 1)⁻¹ * c 0)
      have : c 1 • e₂ = (-c 0) • e₁ := by
        ext i; have := congrFun h1 i; simp at this ⊢; linear_combination this
      have := congrArg (fun x => (c 1)⁻¹ • x) this
      simp only [smul_smul, inv_mul_cancel₀ hne1, one_smul] at this
      simpa [mul_neg, neg_mul] using this
    have hc0 : c 0 = 0 := by
      rw [hc1, zero_smul, add_zero] at h1
      exact (smul_eq_zero.mp h1).resolve_right he₁_ne
    intro i; fin_cases i <;> assumption
  have hli_E : LinearIndependent ℂ (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hsum : (c 0 • e₁ + c 1 • e₂) + (c 2 • star e₁ + c 3 • star e₂) = 0 := by
      simpa [Fin.sum_univ_four, add_assoc] using hc
    let x := c 0 • e₁ + c 1 • e₂
    let y := c 2 • star e₁ + c 3 • star e₂
    have hx : cMat M *ᵥ x = m₀ • x := by
      simp [x, Matrix.mulVec_add, Matrix.mulVec_smul, he₁, he₂, smul_add, smul_smul, mul_comm]
    have hy : cMat M *ᵥ y = star m₀ • y := by
      have h1 : cMat M *ᵥ star e₁ = star m₀ • star e₁ := by rw [cMat_mulVec_star, he₁, star_smul]
      have h2 : cMat M *ᵥ star e₂ = star m₀ • star e₂ := by rw [cMat_mulVec_star, he₂, star_smul]
      simp [y, Matrix.mulVec_add, Matrix.mulVec_smul, h1, h2, smul_add, smul_smul, mul_comm]
    have hMxy : m₀ • x + star m₀ • y = 0 := by
      have := congrArg (fun v => cMat M *ᵥ v) hsum
      simpa [x, y, Matrix.mulVec_add, hx, hy] using this
    have hne_ms : m₀ ≠ star m₀ := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hy0 : y = 0 := by
      have h1 : (star m₀ - m₀) • y = 0 := by
        ext i; have a1 := congrFun hsum i; have a2 := congrFun hMxy i
        simp only [x, y, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at a1 a2 ⊢
        linear_combination a2 - m₀ * a1
      exact (smul_eq_zero.mp h1).resolve_left (sub_ne_zero.mpr hne_ms.symm)
    have hx0 : x = 0 := by change x + y = 0 at hsum; rw [hy0, add_zero] at hsum; exact hsum
    have hc01 := Fintype.linearIndependent_iff.mp hli_K ![c 0, c 1]
      (by simpa [Fin.sum_univ_two] using hx0)
    have hst_y : star (c 2) • e₁ + star (c 3) • e₂ = 0 := by
      have := congrArg star hy0; simpa [y, star_add, star_smul] using this
    have hc23 := Fintype.linearIndependent_iff.mp hli_K ![star (c 2), star (c 3)]
      (by simpa [Fin.sum_univ_two] using hst_y)
    intro i; fin_cases i
    · exact hc01 0
    · exact hc01 1
    · exact by simpa using congrArg star (hc23 0)
    · exact by simpa using congrArg star (hc23 1)
  have hEdet : E.det ≠ 0 := by
    intro h0
    obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hsum : ∑ j : Fin 4, w j • (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) j = 0 := by
      ext i; have := congrFun hw_ker i
      simpa [E, Matrix.mulVec, dotProduct, mul_comm] using this
    exact hw_ne (funext (Fintype.linearIndependent_iff.mp hli_E w hsum))
  have hEinvE : E⁻¹ * E = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hEdet)
  have hEEinv : E * E⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hEdet)
  have hEcol (j : Fin 4) : E *ᵥ Pi.single j 1 =
      (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) j := by
    ext i; simp [E, Matrix.mulVec_single]
  have hEM : E⁻¹ * cMat M * E = Matrix.diagonal ![m₀, m₀, star m₀, star m₀] := by
    have h1 : cMat M * E = E * Matrix.diagonal ![m₀, m₀, star m₀, star m₀] := by
      have hcol (j : Fin 4) : (cMat M * E) *ᵥ Pi.single j 1 =
          (E * Matrix.diagonal ![m₀, m₀, star m₀, star m₀]) *ᵥ Pi.single j 1 := by
        rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hEcol j]
        have hdj : Matrix.diagonal ![m₀, m₀, star m₀, star m₀] *ᵥ Pi.single j 1 =
            (![m₀, m₀, star m₀, star m₀] : Fin 4 → ℂ) j • Pi.single j 1 := by
          ext i; by_cases h : i = j
          · subst h; simp [Matrix.mulVec_diagonal]
          · simp [Matrix.mulVec_diagonal, h]
        rw [hdj, Matrix.mulVec_smul, hEcol j]
        have h1' : cMat M *ᵥ star e₁ = star m₀ • star e₁ := by rw [cMat_mulVec_star, he₁, star_smul]
        have h2' : cMat M *ᵥ star e₂ = star m₀ • star e₂ := by rw [cMat_mulVec_star, he₂, star_smul]
        fin_cases j <;> simp [he₁, he₂, h1', h2']
      ext i j; have := congrFun (hcol j) i; simpa [Matrix.mulVec_single] using this
    rw [Matrix.mul_assoc, h1, ← Matrix.mul_assoc, hEinvE, Matrix.one_mul]
  exact ⟨hli_E, hEdet, hEinvE, hEEinv, hEM⟩

private theorem semisimple_first_order_perturbation
    (M₀ A₀ : Mat) (φ₀ : ℝ) (m₀ : ℂ) (hm₀_pos : 0 < m₀.im)
    (E : Matrix (Fin 4) (Fin 4) ℂ) (hEdet : E.det ≠ 0)
    (hEinvE : E⁻¹ * E = 1) (hEEinv : E * E⁻¹ = 1)
    (hEM : E⁻¹ * cMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀) * E =
      Matrix.diagonal ![m₀, m₀, star m₀, star m₀])
    (φs : ℕ → ℝ) (hφs_lim : Tendsto φs atTop (𝓝 φ₀))
    (hφs_ne : ∀ n, Real.sin (φs n - φ₀) ≠ 0)
    (m1s m2s : ℕ → ℂ) (us vs : ℕ → Fin 4 → ℂ) (u0 v0 : Fin 4 → ℂ)
    (hm1_lim : Tendsto m1s atTop (𝓝 m₀)) (hm2_lim : Tendsto m2s atTop (𝓝 m₀))
    (hu_lim : Tendsto us atTop (𝓝 u0)) (hv_lim : Tendsto vs atTop (𝓝 v0))
    (hu0_ne : u0 ≠ 0) (hv0_ne : v0 ≠ 0)
    (hu_eig : ∀ n, cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀) *ᵥ us n = m1s n • us n)
    (hv_eig : ∀ n, cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀) *ᵥ vs n = m2s n • vs n)
    (hcp : ∀ n, (cMat (Real.cos (φs n) • M₀ + Real.sin (φs n) • A₀)).charpoly =
      (Polynomial.X - Polynomial.C (m1s n)) * (Polynomial.X - Polynomial.C (star (m1s n))) *
      (Polynomial.X - Polynomial.C (m2s n)) * (Polynomial.X - Polynomial.C (star (m2s n)))) :
    let Atil : Matrix (Fin 4) (Fin 4) ℂ := E⁻¹ * cMat (-Real.sin φ₀ • M₀ + Real.cos φ₀ • A₀) * E
    let B : Matrix (Fin 2) (Fin 2) ℂ := !![Atil 0 0, Atil 0 1; Atil 1 0, Atil 1 1]
    ∃ μ₁ μ₂ : ℂ,
      let x₁ : Fin 2 → ℂ := ![(E⁻¹ *ᵥ u0) 0, (E⁻¹ *ᵥ u0) 1]
      let x₂ : Fin 2 → ℂ := ![(E⁻¹ *ᵥ v0) 0, (E⁻¹ *ᵥ v0) 1]
      x₁ ≠ 0 ∧ x₂ ≠ 0 ∧
      (E⁻¹ *ᵥ u0) 2 = 0 ∧ (E⁻¹ *ᵥ u0) 3 = 0 ∧
      (E⁻¹ *ᵥ v0) 2 = 0 ∧ (E⁻¹ *ᵥ v0) 3 = 0 ∧
      B *ᵥ x₁ = μ₁ • x₁ ∧ B *ᵥ x₂ = μ₂ • x₂ ∧
      (∀ μ : ℂ, (μ - μ₁) * (μ - μ₂) = (μ • (1 : Matrix (Fin 2) (Fin 2) ℂ) - B).det) := by
  intro Atil B
  let Mf : ℝ → Mat := fun φ => Real.cos φ • M₀ + Real.sin φ • A₀
  let Af : ℝ → Mat := fun φ => -Real.sin φ • M₀ + Real.cos φ • A₀
  let ts : ℕ → ℝ := fun n => φs n - φ₀
  have hts_lim : Tendsto ts atTop (𝓝 0) := by
    have h := hφs_lim.sub (tendsto_const_nhds (x := φ₀))
    rwa [sub_self] at h
  have hsin_lim : Tendsto (fun n => (Real.sin (ts n) : ℂ)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun n => Real.sin (ts n)) atTop (𝓝 (Real.sin 0)) :=
      Real.continuous_sin.continuousAt.tendsto.comp hts_lim
    rw [Real.sin_zero] at h1
    have h2 := (Complex.continuous_ofReal.tendsto 0).comp h1
    rwa [Complex.ofReal_zero] at h2
  have hcos_lim : Tendsto (fun n => (Real.cos (ts n) : ℂ)) atTop (𝓝 1) := by
    have h1 : Tendsto (fun n => Real.cos (ts n)) atTop (𝓝 (Real.cos 0)) :=
      Real.continuous_cos.continuousAt.tendsto.comp hts_lim
    rw [Real.cos_zero] at h1
    have h2 := (Complex.continuous_ofReal.tendsto 1).comp h1
    rwa [Complex.ofReal_one] at h2
  have hMf_shift (t : ℝ) : Mf (φ₀ + t) = Real.cos t • Mf φ₀ + Real.sin t • Af φ₀ := by
    dsimp [Mf, Af]; ext i j; simp [Real.cos_add, Real.sin_add]; ring
  let w1s : ℕ → Fin 4 → ℂ := fun n => E⁻¹ *ᵥ us n
  let w2s : ℕ → Fin 4 → ℂ := fun n => E⁻¹ *ᵥ vs n
  let w10 : Fin 4 → ℂ := E⁻¹ *ᵥ u0
  let w20 : Fin 4 → ℂ := E⁻¹ *ᵥ v0
  have hw1_lim : Tendsto w1s atTop (𝓝 w10) :=
    (Continuous.matrix_mulVec continuous_const continuous_id).tendsto _ |>.comp hu_lim
  have hw2_lim : Tendsto w2s atTop (𝓝 w20) :=
    (Continuous.matrix_mulVec continuous_const continuous_id).tendsto _ |>.comp hv_lim
  have hconj_M (n : ℕ) : E⁻¹ * cMat (Mf (φs n)) * E =
      (Real.cos (ts n) : ℂ) • Matrix.diagonal ![m₀, m₀, star m₀, star m₀] +
        (Real.sin (ts n) : ℂ) • Atil := by
    have hφeq : φs n = φ₀ + ts n := by dsimp [ts]; ring
    rw [hφeq, hMf_shift (ts n)]
    have hmap : cMat (Real.cos (ts n) • Mf φ₀ + Real.sin (ts n) • Af φ₀) =
        (Real.cos (ts n) : ℂ) • cMat (Mf φ₀) + (Real.sin (ts n) : ℂ) • cMat (Af φ₀) := by
      ext i j; simp [cMat]
    rw [hmap, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.smul_mul, hEM]
  have hw_eig (ms : ℕ → ℂ) (ws : ℕ → Fin 4 → ℂ) (us' : ℕ → Fin 4 → ℂ)
      (hws : ∀ n, ws n = E⁻¹ *ᵥ us' n)
      (he : ∀ n, cMat (Mf (φs n)) *ᵥ us' n = ms n • us' n) (n : ℕ) :
      ((Real.cos (ts n) : ℂ) • Matrix.diagonal ![m₀, m₀, star m₀, star m₀] +
        (Real.sin (ts n) : ℂ) • Atil) *ᵥ ws n = ms n • ws n := by
    rw [← hconj_M n, hws n]
    simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc, hEEinv, Matrix.mul_one]
    rw [← Matrix.mulVec_mulVec, he n, Matrix.mulVec_smul]
  have hbot_zero (w0 u0' : Fin 4 → ℂ) (hw0 : w0 = E⁻¹ *ᵥ u0')
      (he0 : cMat (Mf φ₀) *ᵥ u0' = m₀ • u0') : w0 2 = 0 ∧ w0 3 = 0 := by
    have h1 : Matrix.diagonal ![m₀, m₀, star m₀, star m₀] *ᵥ w0 = m₀ • w0 := by
      rw [← hEM, hw0]
      simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc, hEEinv, Matrix.mul_one]
      rw [← Matrix.mulVec_mulVec, he0, Matrix.mulVec_smul]
    have hne_ms : star m₀ - m₀ ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    constructor
    · have h2 := congrFun h1 2
      simp only [Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons] at h2
      exact (mul_eq_zero.mp (by linear_combination h2 : (star m₀ - m₀) * w0 2 = 0)).resolve_left hne_ms
    · have h3 := congrFun h1 3
      simp only [Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_three, Matrix.tail_cons, Matrix.head_cons] at h3
      exact (mul_eq_zero.mp (by linear_combination h3 : (star m₀ - m₀) * w0 3 = 0)).resolve_left hne_ms
  have hu0_eig : cMat (Mf φ₀) *ᵥ u0 = m₀ • u0 := by
    have hMlim : Tendsto (fun n => cMat (Mf (φs n))) atTop (𝓝 (cMat (Mf φ₀))) :=
      (continuous_cMat (by dsimp [Mf]; fun_prop)).continuousAt.tendsto.comp hφs_lim
    exact tendsto_nhds_unique
      (((Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
        (hMlim.prodMk_nhds hu_lim)).congr hu_eig)
      (hm1_lim.smul hu_lim)
  have hv0_eig : cMat (Mf φ₀) *ᵥ v0 = m₀ • v0 := by
    have hMlim : Tendsto (fun n => cMat (Mf (φs n))) atTop (𝓝 (cMat (Mf φ₀))) :=
      (continuous_cMat (by dsimp [Mf]; fun_prop)).continuousAt.tendsto.comp hφs_lim
    exact tendsto_nhds_unique
      (((Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
        (hMlim.prodMk_nhds hv_lim)).congr hv_eig)
      (hm2_lim.smul hv_lim)
  obtain ⟨hw10_2, hw10_3⟩ := hbot_zero w10 u0 rfl hu0_eig
  obtain ⟨hw20_2, hw20_3⟩ := hbot_zero w20 v0 rfl hv0_eig
  have hw10_ne : w10 ≠ 0 := fun h => hu0_ne (by
    have := congrArg (fun x => E *ᵥ x) h
    simpa [w10, Matrix.mulVec_mulVec, hEEinv] using this)
  have hw20_ne : w20 ≠ 0 := fun h => hv0_ne (by
    have := congrArg (fun x => E *ᵥ x) h
    simpa [w20, Matrix.mulVec_mulVec, hEEinv] using this)
  let x₁ : Fin 2 → ℂ := ![w10 0, w10 1]
  let x₂ : Fin 2 → ℂ := ![w20 0, w20 1]
  have hx₁_ne : x₁ ≠ 0 := fun h => hw10_ne (by
    ext i; fin_cases i
    · exact congrFun h 0
    · exact congrFun h 1
    · exact hw10_2
    · exact hw10_3)
  have hx₂_ne : x₂ ≠ 0 := fun h => hw20_ne (by
    ext i; fin_cases i
    · exact congrFun h 0
    · exact congrFun h 1
    · exact hw20_2
    · exact hw20_3)
  let μ1s : ℕ → ℂ := fun n => (m1s n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ)
  let μ2s : ℕ → ℂ := fun n => (m2s n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ)
  have hμ_tendsto (ms : ℕ → ℂ) (ws : ℕ → Fin 4 → ℂ) (w0 : Fin 4 → ℂ)
      (us' : ℕ → Fin 4 → ℂ) (hws : ∀ n, ws n = E⁻¹ *ᵥ us' n)
      (he : ∀ n, cMat (Mf (φs n)) *ᵥ us' n = ms n • us' n)
      (hw_l : Tendsto ws atTop (𝓝 w0)) (hw0_2 : w0 2 = 0) (hw0_3 : w0 3 = 0)
      (hx_ne : (![w0 0, w0 1] : Fin 2 → ℂ) ≠ 0) :
      ∃ μ : ℂ, Tendsto (fun n => (ms n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ))
          atTop (𝓝 μ) ∧
        B *ᵥ ![w0 0, w0 1] = μ • ![w0 0, w0 1] := by
    have htop (n : ℕ) (i : Fin 2) :
        (Atil *ᵥ ws n) (Fin.castAdd 2 i) =
          ((ms n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ)) * ws n (Fin.castAdd 2 i) := by
      have heq := congrFun (hw_eig ms ws us' hws he n) (Fin.castAdd 2 i)
      have hs_ne : (Real.sin (ts n) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (hφs_ne n)
      have hdiag : (Matrix.diagonal ![m₀, m₀, star m₀, star m₀] *ᵥ ws n) (Fin.castAdd 2 i) =
          m₀ * ws n (Fin.castAdd 2 i) := by
        fin_cases i <;> simp [Matrix.mulVec_diagonal]
      simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul, hdiag] at heq
      field_simp [hs_ne]
      linear_combination heq
    have hAw_lim : Tendsto (fun n => Atil *ᵥ ws n) atTop (𝓝 (Atil *ᵥ w0)) :=
      (Continuous.matrix_mulVec continuous_const continuous_id).tendsto _ |>.comp hw_l
    have hex_i : ∃ i : Fin 2, w0 (Fin.castAdd 2 i) ≠ 0 := by
      by_contra! h0; apply hx_ne; ext i; fin_cases i
      · exact h0 0
      · exact h0 1
    obtain ⟨i₀, hi₀⟩ := hex_i
    let μ : ℂ := (Atil *ᵥ w0) (Fin.castAdd 2 i₀) / w0 (Fin.castAdd 2 i₀)
    have hμ_l : Tendsto (fun n => (ms n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ))
        atTop (𝓝 μ) := by
      have hdiv : Tendsto (fun n => (Atil *ᵥ ws n) (Fin.castAdd 2 i₀) / ws n (Fin.castAdd 2 i₀))
          atTop (𝓝 μ) :=
        ((continuous_apply (Fin.castAdd 2 i₀)).tendsto _ |>.comp hAw_lim).div
          ((continuous_apply (Fin.castAdd 2 i₀)).tendsto _ |>.comp hw_l) hi₀
      have hev : ∀ᶠ n in atTop, ws n (Fin.castAdd 2 i₀) ≠ 0 :=
        ((continuous_apply (Fin.castAdd 2 i₀)).tendsto _ |>.comp hw_l).eventually_ne hi₀
      exact hdiv.congr' (hev.mono fun n hn => by rw [htop n i₀, mul_div_cancel_right₀ _ hn])
    refine ⟨μ, hμ_l, ?_⟩
    ext i
    have hL : Tendsto (fun n => (Atil *ᵥ ws n) (Fin.castAdd 2 i)) atTop
        (𝓝 ((Atil *ᵥ w0) (Fin.castAdd 2 i))) :=
      (continuous_apply (Fin.castAdd 2 i)).tendsto _ |>.comp hAw_lim
    have hR : Tendsto (fun n => ((ms n - m₀ * (Real.cos (ts n) : ℂ)) / (Real.sin (ts n) : ℂ)) *
        ws n (Fin.castAdd 2 i)) atTop (𝓝 (μ * w0 (Fin.castAdd 2 i))) :=
      hμ_l.mul ((continuous_apply (Fin.castAdd 2 i)).tendsto _ |>.comp hw_l)
    have heq := tendsto_nhds_unique (hL.congr fun n => htop n i) hR
    fin_cases i <;>
      simpa [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two,
        hw0_2, hw0_3] using heq
  obtain ⟨μ₁, hμ1_l, hB1⟩ := hμ_tendsto m1s w1s w10 us (fun _ => rfl) hu_eig hw1_lim hw10_2 hw10_3 hx₁_ne
  obtain ⟨μ₂, hμ2_l, hB2⟩ := hμ_tendsto m2s w2s w20 vs (fun _ => rfl) hv_eig hw2_lim hw20_2 hw20_3 hx₂_ne
  have hchar (μ : ℂ) : (μ - μ₁) * (μ - μ₂) = (μ • (1 : Matrix (Fin 2) (Fin 2) ℂ) - B).det := by
    let R : ℕ → Matrix (Fin 4) (Fin 4) ℂ := fun n =>
      Matrix.of fun i j =>
        if i = 0 ∨ i = 1 then
          (if i = j then μ else 0) - Atil i j
        else
          (if i = j then (m₀ - star m₀) * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ) else 0) -
            (Real.sin (ts n) : ℂ) * Atil i j
    have hdet_eq (n : ℕ) : (R n).det =
        (μ - μ1s n) * (μ - μ2s n) *
          (m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ) - star (m1s n)) *
          (m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ) - star (m2s n)) := by
      let z := m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ)
      let Q := E⁻¹ * (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat (Mf (φs n))) * E
      have hQ_det : Q.det = (z - m1s n) * (z - star (m1s n)) * (z - m2s n) * (z - star (m2s n)) := by
        have h1 : Q.det = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat (Mf (φs n))).det := by
          dsimp [Q]; rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv,
            Ring.inverse_eq_inv', mul_comm ((E.det)⁻¹), mul_assoc, inv_mul_cancel₀ hEdet, mul_one]
        rw [h1, ← charpoly_eval_eq_det, hcp n]; simp
      have hQ_eq : Q = Matrix.diagonal ![(Real.sin (ts n) : ℂ), (Real.sin (ts n) : ℂ), 1, 1] * R n := by
        have hQ_form : Q = z • (1 : Matrix (Fin 4) (Fin 4) ℂ) -
            ((Real.cos (ts n) : ℂ) • Matrix.diagonal ![m₀, m₀, star m₀, star m₀] +
              (Real.sin (ts n) : ℂ) • Atil) := by
          rw [← hconj_M n]
          simp only [Q, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
            Matrix.mul_one, hEinvE]
        rw [hQ_form]
        ext i j
        fin_cases i <;> fin_cases j <;>
          simp [R, z, Matrix.diagonal_mul] <;> ring
      rw [hQ_eq, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four] at hQ_det
      have hs_ne : (Real.sin (ts n) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (hφs_ne n)
      have hs2_ne : (Real.sin (ts n) : ℂ) * (Real.sin (ts n) : ℂ) ≠ 0 := mul_ne_zero hs_ne hs_ne
      apply mul_left_cancel₀ hs2_ne
      have hzm1 : z - m1s n = (Real.sin (ts n) : ℂ) * (μ - μ1s n) := by
        dsimp [z, μ1s]; field_simp [hs_ne]; ring
      have hzm2 : z - m2s n = (Real.sin (ts n) : ℂ) * (μ - μ2s n) := by
        dsimp [z, μ2s]; field_simp [hs_ne]; ring
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, mul_one] at hQ_det
      rw [hzm1, hzm2] at hQ_det
      linear_combination hQ_det
    let R0 : Matrix (Fin 4) (Fin 4) ℂ :=
      Matrix.of fun i j =>
        if i = 0 ∨ i = 1 then
          (if i = j then μ else 0) - Atil i j
        else
          if i = j then (m₀ - star m₀) else 0
    have hR_lim : Tendsto (fun n => (R n).det) atTop (𝓝 R0.det) := by
      have hMlim : Tendsto R atTop (𝓝 R0) := by
        refine tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_
        by_cases h1 : i = 0 ∨ i = 1
        · simp only [R, R0, Matrix.of_apply, ite_eq_left h1]
          exact tendsto_const_nhds
        · by_cases h2 : i = j
          · simp only [R, R0, Matrix.of_apply, ite_eq_right h1, ite_eq_left h2]
            have ha := ((tendsto_const_nhds (x := m₀ - star m₀)).mul hcos_lim).add
              ((tendsto_const_nhds (x := μ)).mul hsin_lim)
            have hb := hsin_lim.mul (tendsto_const_nhds (x := Atil i j))
            have h := ha.sub hb
            simpa using h
          · simp only [R, R0, Matrix.of_apply, ite_eq_right h1, ite_eq_right h2]
            have hb := (tendsto_const_nhds (x := (0 : ℂ))).sub
              (hsin_lim.mul (tendsto_const_nhds (x := Atil i j)))
            simpa using hb
      exact (Continuous.matrix_det continuous_id).tendsto _ |>.comp hMlim
    have hR0_det : R0.det = (m₀ - star m₀) ^ 2 * (μ • (1 : Matrix (Fin 2) (Fin 2) ℂ) - B).det := by
      rw [Matrix.det_succ_row_zero]
      simp [R0, B, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.det_fin_two,
        Matrix.submatrix_apply, Fin.succAbove]
      ring
    have hRHS_lim : Tendsto (fun n => (μ - μ1s n) * (μ - μ2s n) *
        (m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ) - star (m1s n)) *
        (m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ) - star (m2s n))) atTop
        (𝓝 ((μ - μ₁) * (μ - μ₂) * (m₀ - star m₀) * (m₀ - star m₀))) := by
      have hz_lim : Tendsto (fun n => m₀ * (Real.cos (ts n) : ℂ) + μ * (Real.sin (ts n) : ℂ))
          atTop (𝓝 m₀) := by
        simpa using (tendsto_const_nhds.mul hcos_lim).add (tendsto_const_nhds.mul hsin_lim)
      have hs1 := (continuous_star.tendsto _).comp hm1_lim
      have hs2 := (continuous_star.tendsto _).comp hm2_lim
      exact (((tendsto_const_nhds.sub hμ1_l).mul (tendsto_const_nhds.sub hμ2_l)).mul
        (hz_lim.sub hs1)).mul (hz_lim.sub hs2)
    have heq := tendsto_nhds_unique (hR_lim.congr hdet_eq) hRHS_lim
    rw [hR0_det] at heq
    have hms_ne : (m₀ - star m₀) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith)
    apply mul_left_cancel₀ hms_ne
    linear_combination heq.symm
  exact ⟨μ₁, μ₂, hx₁_ne, hx₂_ne, hw10_2, hw10_3, hw20_2, hw20_3, hB1, hB2, hchar⟩

private theorem semisimple_scalar_B_same_plane
    (M₀ A₀ : Mat) (φ₀ : ℝ) (m₀ lam0 : ℂ) (hm₀_pos : 0 < m₀.im)
    (e₁ e₂ : Fin 4 → ℂ)
    (E : Matrix (Fin 4) (Fin 4) ℂ)
    (hE_def : E = Matrix.of fun i j => (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) j i)
    (hEinvE : E⁻¹ * E = 1) (hEEinv : E * E⁻¹ = 1)
    (hEM : E⁻¹ * cMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀) * E =
      Matrix.diagonal ![m₀, m₀, star m₀, star m₀])
    (hB_scalar :
      let Atil := E⁻¹ * cMat (-Real.sin φ₀ • M₀ + Real.cos φ₀ • A₀) * E
      (!![Atil 0 0, Atil 0 1; Atil 1 0, Atil 1 1] : Matrix (Fin 2) (Fin 2) ℂ) = lam0 • 1)
    (φsL φsR : ℕ → ℝ) (hφL_lim : Tendsto φsL atTop (𝓝 φ₀)) (hφR_lim : Tendsto φsR atTop (𝓝 φ₀))
    (hφL_sin : ∀ n, Real.sin (φsL n - φ₀) ≠ 0) (hφR_sin : ∀ n, Real.sin (φsR n - φ₀) ≠ 0)
    (m1L m2L m1R m2R : ℕ → ℂ)
    (hm1L_lim : Tendsto m1L atTop (𝓝 m₀)) (hm2L_lim : Tendsto m2L atTop (𝓝 m₀))
    (hm1R_lim : Tendsto m1R atTop (𝓝 m₀)) (hm2R_lim : Tendsto m2R atTop (𝓝 m₀))
    (hneL : ∀ n, m1L n ≠ m2L n) (hneR : ∀ n, m1R n ≠ m2R n)
    (uL vL uR vR : ℕ → Fin 4 → ℂ) (uL0 vL0 uR0 vR0 : Fin 4 → ℂ)
    (huLl : Tendsto uL atTop (𝓝 uL0)) (hvLl : Tendsto vL atTop (𝓝 vL0))
    (huRl : Tendsto uR atTop (𝓝 uR0)) (hvRl : Tendsto vR atTop (𝓝 vR0))
    (hxL1_ne : ![(E⁻¹ *ᵥ uL0) 0, (E⁻¹ *ᵥ uL0) 1] ≠ 0)
    (hxL2_ne : ![(E⁻¹ *ᵥ vL0) 0, (E⁻¹ *ᵥ vL0) 1] ≠ 0)
    (hxR1_ne : ![(E⁻¹ *ᵥ uR0) 0, (E⁻¹ *ᵥ uR0) 1] ≠ 0)
    (hxR2_ne : ![(E⁻¹ *ᵥ vR0) 0, (E⁻¹ *ᵥ vR0) 1] ≠ 0)
    (hwL1_2 : (E⁻¹ *ᵥ uL0) 2 = 0) (hwL1_3 : (E⁻¹ *ᵥ uL0) 3 = 0)
    (hwL2_2 : (E⁻¹ *ᵥ vL0) 2 = 0) (hwL2_3 : (E⁻¹ *ᵥ vL0) 3 = 0)
    (hwR1_2 : (E⁻¹ *ᵥ uR0) 2 = 0) (hwR1_3 : (E⁻¹ *ᵥ uR0) 3 = 0)
    (hwR2_2 : (E⁻¹ *ᵥ vR0) 2 = 0) (hwR2_3 : (E⁻¹ *ᵥ vR0) 3 = 0)
    (he1L : ∀ n, cMat (Real.cos (φsL n) • M₀ + Real.sin (φsL n) • A₀) *ᵥ uL n = m1L n • uL n)
    (he2L : ∀ n, cMat (Real.cos (φsL n) • M₀ + Real.sin (φsL n) • A₀) *ᵥ vL n = m2L n • vL n)
    (he1R : ∀ n, cMat (Real.cos (φsR n) • M₀ + Real.sin (φsR n) • A₀) *ᵥ uR n = m1R n • uR n)
    (he2R : ∀ n, cMat (Real.cos (φsR n) • M₀ + Real.sin (φsR n) • A₀) *ᵥ vR n = m2R n • vR n) :
    ((∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL0 = c₁ • uR0 ∧ vL0 = c₂ • vR0) ∨
     (∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL0 = c₁ • vR0 ∧ vL0 = c₂ • uR0)) ∧
    ((E⁻¹ *ᵥ uL0) 0 * (E⁻¹ *ᵥ vL0) 1 - (E⁻¹ *ᵥ uL0) 1 * (E⁻¹ *ᵥ vL0) 0 ≠ 0) := by
  let Mf : ℝ → Mat := fun φ => Real.cos φ • M₀ + Real.sin φ • A₀
  let Af : ℝ → Mat := fun φ => -Real.sin φ • M₀ + Real.cos φ • A₀
  let Atil : Matrix (Fin 4) (Fin 4) ℂ := E⁻¹ * cMat (Af φ₀) * E
  let s : ℝ := lam0.im / m₀.im
  let r : ℝ := lam0.re - m₀.re * s
  have hrs : (r : ℂ) + (s : ℂ) * m₀ = lam0 := by
    apply Complex.ext
    · simp [r, s]; ring
    · simp [r, s]; field_simp [hm₀_pos.ne']
  let J₀ : Mat := m₀.im⁻¹ • (Mf φ₀ - m₀.re • 1)
  let A₁ : Mat := Af φ₀ - r • 1 - s • Mf φ₀
  have hEJ₀ : E⁻¹ * cMat J₀ * E = Matrix.diagonal ![I, I, -I, -I] := by
    have hmap : cMat J₀ = (m₀.im⁻¹ : ℂ) • (cMat (Mf φ₀) - (m₀.re : ℂ) • 1) := by
      ext i j; by_cases h : i = j <;> simp [cMat, J₀, h]
    rw [hmap, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_sub, Matrix.sub_mul,
      Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, hEinvE, hEM]
    have h1 : (m₀.im⁻¹ : ℂ) * (m₀ - (m₀.re : ℂ)) = I := by
      apply Complex.ext <;> simp ; field_simp [hm₀_pos.ne']
    have h2 : (m₀.im⁻¹ : ℂ) * ((starRingEnd ℂ) m₀ - (m₀.re : ℂ)) = -I := by
      apply Complex.ext <;> simp ; field_simp [hm₀_pos.ne']
    ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2]
  have hEA₁_top : ∀ i j : Fin 2,
      (E⁻¹ * cMat A₁ * E) (Fin.castAdd 2 i) (Fin.castAdd 2 j) = 0 := by
    have hmap : cMat A₁ = cMat (Af φ₀) - (r : ℂ) • 1 - (s : ℂ) • cMat (Mf φ₀) := by
      ext i j; by_cases h : i = j <;> simp [cMat, A₁, h]
    have hEq : E⁻¹ * cMat A₁ * E =
        Atil - (r : ℂ) • 1 - (s : ℂ) • Matrix.diagonal ![m₀, m₀, star m₀, star m₀] := by
      rw [hmap, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_sub, Matrix.sub_mul,
        Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul,
        Matrix.mul_one, hEinvE, hEM]
    rw [hEq]
    intro i j
    have hBij : (!![Atil 0 0, Atil 0 1; Atil 1 0, Atil 1 1] : Matrix (Fin 2) (Fin 2) ℂ) i j =
        (lam0 • (1 : Matrix (Fin 2) (Fin 2) ℂ)) i j :=
      congrFun (congrFun hB_scalar i) j
    fin_cases i <;> fin_cases j <;> simp at hBij ⊢
    · linear_combination hBij - hrs
    · exact hBij
    · exact hBij
    · linear_combination hBij - hrs
  have hEA₁_bot : ∀ i j : Fin 2,
      (E⁻¹ * cMat A₁ * E) (Fin.natAdd 2 i) (Fin.natAdd 2 j) = 0 := by
    let Ssw : Matrix (Fin 4) (Fin 4) ℂ := !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]
    have hSsw_sq : Ssw * Ssw = 1 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Ssw, Matrix.mul_apply, Fin.sum_univ_four]
    have hE_star : E.map (starRingEnd ℂ) = E * Ssw := by
      ext i j; fin_cases j <;> simp [hE_def, Ssw, Matrix.mul_apply, Fin.sum_univ_four]
    have hEinv_star : (E⁻¹).map (starRingEnd ℂ) = Ssw * E⁻¹ := by
      have h1 : (E * Ssw) * (Ssw * E⁻¹) = 1 := by
        rw [Matrix.mul_assoc, ← Matrix.mul_assoc Ssw, hSsw_sq, Matrix.one_mul, hEEinv]
      have h2 : (E.map (starRingEnd ℂ)) * ((E⁻¹).map (starRingEnd ℂ)) = 1 := by
        rw [← Matrix.map_mul, hEEinv]; ext i j; by_cases h : i = j <;> simp [Matrix.one_apply, h]
      have h3 : (E * Ssw) * ((E⁻¹).map (starRingEnd ℂ)) = (E * Ssw) * (Ssw * E⁻¹) := by
        rw [← hE_star, h2, hE_star, h1]
      have h4 := congrArg (fun M => (Ssw * E⁻¹) * M) h3
      have h5 : (Ssw * E⁻¹) * (E * Ssw) = 1 := by
        rw [Matrix.mul_assoc, ← Matrix.mul_assoc E⁻¹, hEinvE, Matrix.one_mul, hSsw_sq]
      simpa [← Matrix.mul_assoc, h5] using h4
    have hconj_A₁ : (E⁻¹ * cMat A₁ * E).map (starRingEnd ℂ) =
        Ssw * (E⁻¹ * cMat A₁ * E) * Ssw := by
      have hA1_star : (cMat A₁).map (starRingEnd ℂ) = cMat A₁ := by ext i j; simp [cMat]
      rw [Matrix.map_mul, Matrix.map_mul, hEinv_star, hA1_star, hE_star]
      simp only [Matrix.mul_assoc]
    intro i j
    have h0 := hEA₁_top i j
    have h1 := congrFun (congrFun hconj_A₁ (Fin.castAdd 2 i)) (Fin.castAdd 2 j)
    simp only [Matrix.map_apply, h0, map_zero] at h1
    generalize hX : (E⁻¹ * cMat A₁ * E) = X at h1 ⊢
    fin_cases i <;> fin_cases j <;>
      (simp [Ssw, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] at h1 ⊢; exact h1.symm)
  have hJ₀_sq : cMat J₀ * cMat J₀ = -1 := by
    have h1 : E⁻¹ * (cMat J₀ * cMat J₀) * E = -1 := by
      have hD : Matrix.diagonal ![I, I, -I, -I] * Matrix.diagonal ![I, I, -I, -I] =
          (-1 : Matrix (Fin 4) (Fin 4) ℂ) := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [Matrix.mul_apply, Fin.sum_univ_four]
      calc
        E⁻¹ * (cMat J₀ * cMat J₀) * E
            = (E⁻¹ * cMat J₀ * E) * (E⁻¹ * cMat J₀ * E) := by
          simp only [Matrix.mul_assoc, ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul]
        _ = -1 := by rw [hEJ₀, hD]
    have h2 := congrArg (fun M => E * M * E⁻¹) h1
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul,
      Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_one] at h2
    simpa [Matrix.mul_assoc, hEEinv] using h2
  have hanti : cMat J₀ * cMat A₁ + cMat A₁ * cMat J₀ = 0 := by
    have h1 : E⁻¹ * (cMat J₀ * cMat A₁ + cMat A₁ * cMat J₀) * E = 0 := by
      have hrew : E⁻¹ * (cMat J₀ * cMat A₁ + cMat A₁ * cMat J₀) * E =
          (E⁻¹ * cMat J₀ * E) * (E⁻¹ * cMat A₁ * E) +
            (E⁻¹ * cMat A₁ * E) * (E⁻¹ * cMat J₀ * E) := by
        simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc,
          ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul]
      have ht00 : (E⁻¹ * cMat A₁ * E) 0 0 = 0 := hEA₁_top 0 0
      have ht01 : (E⁻¹ * cMat A₁ * E) 0 1 = 0 := hEA₁_top 0 1
      have ht10 : (E⁻¹ * cMat A₁ * E) 1 0 = 0 := hEA₁_top 1 0
      have ht11 : (E⁻¹ * cMat A₁ * E) 1 1 = 0 := hEA₁_top 1 1
      have hb00 : (E⁻¹ * cMat A₁ * E) 2 2 = 0 := hEA₁_bot 0 0
      have hb01 : (E⁻¹ * cMat A₁ * E) 2 3 = 0 := hEA₁_bot 0 1
      have hb10 : (E⁻¹ * cMat A₁ * E) 3 2 = 0 := hEA₁_bot 1 0
      have hb11 : (E⁻¹ * cMat A₁ * E) 3 3 = 0 := hEA₁_bot 1 1
      rw [hrew, hEJ₀]
      generalize hX : (E⁻¹ * cMat A₁ * E) = X at ht00 ht01 ht10 ht11 hb00 hb01 hb10 hb11
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_four, ht00, ht01, ht10, ht11, hb00, hb01, hb10, hb11] <;> ring
    have h2 := congrArg (fun M => E * M * E⁻¹) h1
    simp only [Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_assoc,
      ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul] at h2
    simpa [Matrix.mul_assoc, hEEinv] using h2
  let A1sqE : Matrix (Fin 4) (Fin 4) ℂ := E⁻¹ * (cMat A₁ * cMat A₁) * E
  let D : Matrix (Fin 2) (Fin 2) ℂ := !![A1sqE 0 0, A1sqE 0 1; A1sqE 1 0, A1sqE 1 1]
  have hA1sq_tr : ∀ i j : Fin 2, A1sqE (Fin.castAdd 2 i) (Fin.natAdd 2 j) = 0 := by
    have hcomm : Matrix.diagonal ![I, I, -I, -I] * A1sqE = A1sqE * Matrix.diagonal ![I, I, -I, -I] := by
      have hc1 : cMat J₀ * (cMat A₁ * cMat A₁) = (cMat A₁ * cMat A₁) * cMat J₀ := by
        have h1 : cMat J₀ * cMat A₁ = -(cMat A₁ * cMat J₀) := eq_neg_of_add_eq_zero_left hanti
        calc
          cMat J₀ * (cMat A₁ * cMat A₁) = (cMat J₀ * cMat A₁) * cMat A₁ := by simp only [Matrix.mul_assoc]
          _ = -(cMat A₁ * (cMat J₀ * cMat A₁)) := by
            conv_lhs => rw [h1]
            rw [Matrix.neg_mul, Matrix.mul_assoc]
          _ = (cMat A₁ * cMat A₁) * cMat J₀ := by
            rw [h1, Matrix.mul_neg, neg_neg, Matrix.mul_assoc]
      rw [← hEJ₀]
      calc
        (E⁻¹ * cMat J₀ * E) * A1sqE
            = E⁻¹ * (cMat J₀ * (cMat A₁ * cMat A₁)) * E := by
          simp only [A1sqE, Matrix.mul_assoc, ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul]
        _ = E⁻¹ * ((cMat A₁ * cMat A₁) * cMat J₀) * E := by rw [hc1]
        _ = A1sqE * (E⁻¹ * cMat J₀ * E) := by
          simp only [A1sqE, Matrix.mul_assoc, ← Matrix.mul_assoc E, hEEinv, Matrix.one_mul]
    have h2I : (2 * I : ℂ) ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
    intro i j
    fin_cases i <;> fin_cases j
    · change A1sqE 0 2 = 0
      have hij := congrFun (congrFun hcomm 0) 2
      simp [Matrix.diagonal_mul, Matrix.mul_diagonal] at hij
      exact (mul_eq_zero.mp (by linear_combination hij : (2 * I) * A1sqE 0 2 = 0)).resolve_left h2I
    · change A1sqE 0 3 = 0
      have hij := congrFun (congrFun hcomm 0) 3
      simp [Matrix.diagonal_mul, Matrix.mul_diagonal] at hij
      exact (mul_eq_zero.mp (by linear_combination hij : (2 * I) * A1sqE 0 3 = 0)).resolve_left h2I
    · change A1sqE 1 2 = 0
      have hij := congrFun (congrFun hcomm 1) 2
      simp [Matrix.diagonal_mul, Matrix.mul_diagonal] at hij
      exact (mul_eq_zero.mp (by linear_combination hij : (2 * I) * A1sqE 1 2 = 0)).resolve_left h2I
    · change A1sqE 1 3 = 0
      have hij := congrFun (congrFun hcomm 1) 3
      simp [Matrix.diagonal_mul, Matrix.mul_diagonal] at hij
      exact (mul_eq_zero.mp (by linear_combination hij : (2 * I) * A1sqE 1 3 = 0)).resolve_left h2I
  have htr00 : A1sqE 0 2 = 0 := hA1sq_tr 0 0
  have htr01 : A1sqE 0 3 = 0 := hA1sq_tr 0 1
  have htr10 : A1sqE 1 2 = 0 := hA1sq_tr 1 0
  have htr11 : A1sqE 1 3 = 0 := hA1sq_tr 1 1
  let αt : ℝ → ℝ := fun t => m₀.re * Real.cos t + (r + s * m₀.re) * Real.sin t
  let βt : ℝ → ℝ := fun t => m₀.im * (Real.cos t + s * Real.sin t)
  have hMf_decomp (t : ℝ) :
      cMat (Mf (φ₀ + t)) =
        (αt t : ℂ) • (1 : Matrix (Fin 4) (Fin 4) ℂ) +
        (βt t : ℂ) • cMat J₀ + (Real.sin t : ℂ) • cMat A₁ := by
    have hreal : Mf (φ₀ + t) = αt t • 1 + βt t • J₀ + Real.sin t • A₁ := by
      have hJ_real : Mf φ₀ = m₀.re • 1 + m₀.im • J₀ := by
        ext i j; simp [J₀, mul_inv_cancel_left₀ hm₀_pos.ne']
      have hA_real : Af φ₀ = r • 1 + s • Mf φ₀ + A₁ := by
        ext i j; simp [A₁]
      have hshift : Mf (φ₀ + t) = Real.cos t • Mf φ₀ + Real.sin t • Af φ₀ := by
        dsimp [Mf, Af]; ext i j; simp [Real.cos_add, Real.sin_add]; ring
      rw [hshift, hA_real, hJ_real]
      ext i j; simp [αt, βt]; ring
    rw [hreal]; ext i j; by_cases h : i = j <;> simp [cMat, h]
  have hD_eig (t : ℝ) (hs_ne : Real.sin t ≠ 0) (m : ℂ) (w : Fin 4 → ℂ)
      (hw : cMat (Mf (φ₀ + t)) *ᵥ w = m • w) :
      D *ᵥ ![(E⁻¹ *ᵥ w) 0, (E⁻¹ *ᵥ w) 1] =
        (((m - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) / (Real.sin t : ℂ) ^ 2) •
          ![(E⁻¹ *ᵥ w) 0, (E⁻¹ *ᵥ w) 1] := by
    let L : Matrix (Fin 4) (Fin 4) ℂ :=
      cMat (Mf (φ₀ + t)) - (αt t : ℂ) • (1 : Matrix (Fin 4) (Fin 4) ℂ)
    have hL_eq : L = (βt t : ℂ) • cMat J₀ + (Real.sin t : ℂ) • cMat A₁ := by
      dsimp [L]; rw [hMf_decomp t]; ext i j; simp; ring
    have hL_sq : L * L = (-((βt t : ℂ) ^ 2)) • 1 + ((Real.sin t : ℂ) ^ 2) • (cMat A₁ * cMat A₁) := by
      rw [hL_eq, Matrix.add_mul, Matrix.mul_add, Matrix.mul_add,
        Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul,
        hJ₀_sq, smul_smul, smul_smul, smul_smul, smul_smul]
      have hmid : ((βt t : ℂ) * (Real.sin t : ℂ)) • (cMat J₀ * cMat A₁) +
          ((Real.sin t : ℂ) * (βt t : ℂ)) • (cMat A₁ * cMat J₀) = 0 := by
        rw [mul_comm (Real.sin t : ℂ), ← smul_add, hanti, smul_zero]
      calc
        ((βt t : ℂ) * (βt t : ℂ)) • (-1 : Matrix (Fin 4) (Fin 4) ℂ) +
            ((βt t : ℂ) * (Real.sin t : ℂ)) • (cMat J₀ * cMat A₁) +
          (((Real.sin t : ℂ) * (βt t : ℂ)) • (cMat A₁ * cMat J₀) +
            ((Real.sin t : ℂ) * (Real.sin t : ℂ)) • (cMat A₁ * cMat A₁))
            = ((βt t : ℂ) * (βt t : ℂ)) • (-1) +
              (((βt t : ℂ) * (Real.sin t : ℂ)) • (cMat J₀ * cMat A₁) +
                ((Real.sin t : ℂ) * (βt t : ℂ)) • (cMat A₁ * cMat J₀)) +
              ((Real.sin t : ℂ) * (Real.sin t : ℂ)) • (cMat A₁ * cMat A₁) := by abel
        _ = (-((βt t : ℂ) ^ 2)) • 1 + ((Real.sin t : ℂ) ^ 2) • (cMat A₁ * cMat A₁) := by
          rw [hmid, add_zero, smul_neg, ← neg_smul, pow_two, pow_two]
    have hLw : L *ᵥ w = (m - (αt t : ℂ)) • w := by
      dsimp [L]
      rw [Matrix.sub_mulVec, hw, Matrix.smul_mulVec, Matrix.one_mulVec, sub_smul]
      simp
    have hL2w : (L * L) *ᵥ w = ((m - (αt t : ℂ)) ^ 2) • w := by
      rw [← Matrix.mulVec_mulVec, hLw, Matrix.mulVec_smul, hLw, smul_smul, pow_two]
    rw [hL_sq, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] at hL2w
    have hA1sq_w : ((Real.sin t : ℂ) ^ 2) • (A1sqE *ᵥ (E⁻¹ *ᵥ w)) =
        ((m - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) • (E⁻¹ *ᵥ w) := by
      have h1 := congrArg (fun x => E⁻¹ *ᵥ x) hL2w
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul] at h1
      have h2 : A1sqE *ᵥ (E⁻¹ *ᵥ w) = E⁻¹ *ᵥ ((cMat A₁ * cMat A₁) *ᵥ w) := by
        simp only [A1sqE, Matrix.mulVec_mulVec, Matrix.mul_assoc, hEEinv, Matrix.mul_one]
      rw [h2]
      ext i; have hi := congrFun h1 i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hi ⊢
      linear_combination hi
    have hs2 : (Real.sin t : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr hs_ne)
    generalize hew : E⁻¹ *ᵥ w = ew at hA1sq_w ⊢
    ext i
    fin_cases i
    · have hi := congrFun hA1sq_w 0
      change (D *ᵥ ![ew 0, ew 1]) 0 = _
      simp only [D, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Pi.smul_apply, smul_eq_mul, htr00, htr01, zero_mul, add_zero] at hi ⊢
      rw [div_mul_eq_mul_div, eq_div_iff hs2, mul_comm]
      exact hi
    · have hi := congrFun hA1sq_w 1
      change (D *ᵥ ![ew 0, ew 1]) 1 = _
      simp only [D, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Pi.smul_apply, smul_eq_mul, htr10, htr11, zero_mul, add_zero] at hi ⊢
      rw [div_mul_eq_mul_div, eq_div_iff hs2, mul_comm]
      exact hi
  -- Find distinct eigenvalues η₁ ≠ η₂ of D along φsL
  have hex_D : ∃ (η₁ η₂ : ℂ) (d₁ d₂ : Fin 2 → ℂ), η₁ ≠ η₂ ∧ d₁ ≠ 0 ∧ d₂ ≠ 0 ∧
      D *ᵥ d₁ = η₁ • d₁ ∧ D *ᵥ d₂ = η₂ • d₂ := by
    have hα_lim : Tendsto (fun n => (αt (φsL n - φ₀) : ℂ)) atTop (𝓝 (m₀.re : ℂ)) := by
      have hc : Continuous αt := by dsimp [αt]; fun_prop
      have h0 : Tendsto (fun n => φsL n - φ₀) atTop (𝓝 0) := by
        have h := hφL_lim.sub (tendsto_const_nhds (x := φ₀)); rwa [sub_self] at h
      have h1 := hc.continuousAt.tendsto.comp h0
      have hα0 : αt 0 = m₀.re := by simp [αt]
      rw [hα0] at h1
      exact (Complex.continuous_ofReal.tendsto _).comp h1
    have hsum_ne : (m₀ - (m₀.re : ℂ)) + (m₀ - (m₀.re : ℂ)) ≠ 0 := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hev_sum : ∀ᶠ n in atTop,
        (m1L n - (αt (φsL n - φ₀) : ℂ)) + (m2L n - (αt (φsL n - φ₀) : ℂ)) ≠ 0 :=
      ((hm1L_lim.sub hα_lim).add (hm2L_lim.sub hα_lim)).eventually_ne hsum_ne
    have hx1_lim : Tendsto (fun n => ![(E⁻¹ *ᵥ uL n) 0, (E⁻¹ *ᵥ uL n) 1])
        atTop (𝓝 ![(E⁻¹ *ᵥ uL0) 0, (E⁻¹ *ᵥ uL0) 1]) := by
      have h1 := tendsto_mulVec_c (tendsto_const_nhds (x := E⁻¹)) huLl
      rw [tendsto_pi_nhds]; intro i; fin_cases i
      · exact tendsto_pi_nhds.mp h1 0
      · exact tendsto_pi_nhds.mp h1 1
    have hx2_lim : Tendsto (fun n => ![(E⁻¹ *ᵥ vL n) 0, (E⁻¹ *ᵥ vL n) 1])
        atTop (𝓝 ![(E⁻¹ *ᵥ vL0) 0, (E⁻¹ *ᵥ vL0) 1]) := by
      have h1 := tendsto_mulVec_c (tendsto_const_nhds (x := E⁻¹)) hvLl
      rw [tendsto_pi_nhds]; intro i; fin_cases i
      · exact tendsto_pi_nhds.mp h1 0
      · exact tendsto_pi_nhds.mp h1 1
    obtain ⟨n₀, ⟨hn₀_sum, hn₀_x1⟩, hn₀_x2⟩ :=
      ((hev_sum.and (hx1_lim.eventually_ne hxL1_ne)).and (hx2_lim.eventually_ne hxL2_ne)).exists
    let t := φsL n₀ - φ₀
    have hφeq : φ₀ + t = φsL n₀ := by dsimp [t]; ring
    refine ⟨((m1L n₀ - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) / (Real.sin t : ℂ) ^ 2,
            ((m2L n₀ - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) / (Real.sin t : ℂ) ^ 2,
            ![(E⁻¹ *ᵥ uL n₀) 0, (E⁻¹ *ᵥ uL n₀) 1], ![(E⁻¹ *ᵥ vL n₀) 0, (E⁻¹ *ᵥ vL n₀) 1],
            ?_, hn₀_x1, hn₀_x2,
            hD_eig t (hφL_sin n₀) (m1L n₀) (uL n₀) (by rw [hφeq]; exact he1L n₀),
            hD_eig t (hφL_sin n₀) (m2L n₀) (vL n₀) (by rw [hφeq]; exact he2L n₀)⟩
    intro heq
    have hs2 : (Real.sin t : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr (hφL_sin n₀))
    have hsq : (m1L n₀ - (αt t : ℂ)) ^ 2 = (m2L n₀ - (αt t : ℂ)) ^ 2 := by
      have h1 := congrArg (fun x => x * (Real.sin t : ℂ) ^ 2) heq
      rw [div_mul_cancel₀ _ hs2, div_mul_cancel₀ _ hs2] at h1
      linear_combination h1
    have hfac : (m1L n₀ - m2L n₀) * ((m1L n₀ - (αt t : ℂ)) + (m2L n₀ - (αt t : ℂ))) = 0 := by
      linear_combination hsq
    rcases mul_eq_zero.mp hfac with h1 | h2
    · exact hneL n₀ (sub_eq_zero.mp h1)
    · exact hn₀_sum h2
  obtain ⟨η₁, η₂, d₁, d₂, hη_ne, hd₁_ne, hd₂_ne, hDd₁, hDd₂⟩ := hex_D
  obtain ⟨hdetD, hDeig1, hDeig2, hDspec⟩ := eig2_distinct_lines D η₁ η₂ hη_ne d₁ d₂ hd₁_ne hd₂_ne hDd₁ hDd₂
  have hD_limit_pair (φs : ℕ → ℝ) (hφs_lim : Tendsto φs atTop (𝓝 φ₀))
      (hφs_sin : ∀ n, Real.sin (φs n - φ₀) ≠ 0)
      (m1s m2s : ℕ → ℂ) (us vs : ℕ → Fin 4 → ℂ) (u0 v0 : Fin 4 → ℂ)
      (hm1_l : Tendsto m1s atTop (𝓝 m₀)) (hm2_l : Tendsto m2s atTop (𝓝 m₀))
      (hm_ne : ∀ n, m1s n ≠ m2s n)
      (hu_l : Tendsto us atTop (𝓝 u0)) (hv_l : Tendsto vs atTop (𝓝 v0))
      (hx1_ne : ![(E⁻¹ *ᵥ u0) 0, (E⁻¹ *ᵥ u0) 1] ≠ 0)
      (hx2_ne : ![(E⁻¹ *ᵥ v0) 0, (E⁻¹ *ᵥ v0) 1] ≠ 0)
      (he1 : ∀ n, cMat (Mf (φs n)) *ᵥ us n = m1s n • us n)
      (he2 : ∀ n, cMat (Mf (φs n)) *ᵥ vs n = m2s n • vs n) :
      (∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ u0) 0, (E⁻¹ *ᵥ u0) 1] = c₁ • d₁ ∧
                    ![(E⁻¹ *ᵥ v0) 0, (E⁻¹ *ᵥ v0) 1] = c₂ • d₂) ∨
      (∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ u0) 0, (E⁻¹ *ᵥ u0) 1] = c₁ • d₂ ∧
                    ![(E⁻¹ *ᵥ v0) 0, (E⁻¹ *ᵥ v0) 1] = c₂ • d₁) := by
    have hα_lim : Tendsto (fun n => (αt (φs n - φ₀) : ℂ)) atTop (𝓝 (m₀.re : ℂ)) := by
      have hc : Continuous αt := by dsimp [αt]; fun_prop
      have h0 : Tendsto (fun n => φs n - φ₀) atTop (𝓝 0) := by
        have h := hφs_lim.sub (tendsto_const_nhds (x := φ₀)); rwa [sub_self] at h
      have h1 := hc.continuousAt.tendsto.comp h0
      have hα0 : αt 0 = m₀.re := by simp [αt]
      rw [hα0] at h1
      exact (Complex.continuous_ofReal.tendsto _).comp h1
    have hsum_ne : (m₀ - (m₀.re : ℂ)) + (m₀ - (m₀.re : ℂ)) ≠ 0 := fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have hev_sum : ∀ᶠ n in atTop,
        (m1s n - (αt (φs n - φ₀) : ℂ)) + (m2s n - (αt (φs n - φ₀) : ℂ)) ≠ 0 :=
      ((hm1_l.sub hα_lim).add (hm2_l.sub hα_lim)).eventually_ne hsum_ne
    have hx1_l : Tendsto (fun n => ![(E⁻¹ *ᵥ us n) 0, (E⁻¹ *ᵥ us n) 1])
        atTop (𝓝 ![(E⁻¹ *ᵥ u0) 0, (E⁻¹ *ᵥ u0) 1]) := by
      have h1 := tendsto_mulVec_c (tendsto_const_nhds (x := E⁻¹)) hu_l
      rw [tendsto_pi_nhds]; intro i; fin_cases i
      · exact tendsto_pi_nhds.mp h1 0
      · exact tendsto_pi_nhds.mp h1 1
    have hx2_l : Tendsto (fun n => ![(E⁻¹ *ᵥ vs n) 0, (E⁻¹ *ᵥ vs n) 1])
        atTop (𝓝 ![(E⁻¹ *ᵥ v0) 0, (E⁻¹ *ᵥ v0) 1]) := by
      have h1 := tendsto_mulVec_c (tendsto_const_nhds (x := E⁻¹)) hv_l
      rw [tendsto_pi_nhds]; intro i; fin_cases i
      · exact tendsto_pi_nhds.mp h1 0
      · exact tendsto_pi_nhds.mp h1 1
    have hev_pair : ∀ᶠ n in atTop,
        ((∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ us n) 0, (E⁻¹ *ᵥ us n) 1] = c₁ • d₁ ∧
                       ![(E⁻¹ *ᵥ vs n) 0, (E⁻¹ *ᵥ vs n) 1] = c₂ • d₂) ∨
         (∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ us n) 0, (E⁻¹ *ᵥ us n) 1] = c₁ • d₂ ∧
                       ![(E⁻¹ *ᵥ vs n) 0, (E⁻¹ *ᵥ vs n) 1] = c₂ • d₁)) := by
      filter_upwards [hev_sum, hx1_l.eventually_ne hx1_ne, hx2_l.eventually_ne hx2_ne] with n hsum hx1n hx2n
      let t := φs n - φ₀
      have hφeq : φ₀ + t = φs n := by dsimp [t]; ring
      let η1n := ((m1s n - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) / (Real.sin t : ℂ) ^ 2
      let η2n := ((m2s n - (αt t : ℂ)) ^ 2 + (βt t : ℂ) ^ 2) / (Real.sin t : ℂ) ^ 2
      have he1n := hD_eig t (hφs_sin n) (m1s n) (us n) (by rw [hφeq]; exact he1 n)
      have he2n := hD_eig t (hφs_sin n) (m2s n) (vs n) (by rw [hφeq]; exact he2 n)
      have hη_n_ne : η1n ≠ η2n := by
        intro heq
        have hs2 : (Real.sin t : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr (hφs_sin n))
        have h1 := congrArg (fun x => x * (Real.sin t : ℂ) ^ 2) heq
        rw [div_mul_cancel₀ _ hs2, div_mul_cancel₀ _ hs2] at h1
        have hfac : (m1s n - m2s n) * ((m1s n - (αt t : ℂ)) + (m2s n - (αt t : ℂ))) = 0 := by
          linear_combination h1
        rcases mul_eq_zero.mp hfac with h1' | h2'
        · exact hm_ne n (sub_eq_zero.mp h1')
        · exact hsum h2'
      rcases hDspec η1n _ hx1n he1n with h1 | h1 <;> rcases hDspec η2n _ hx2n he2n with h2 | h2
      · exact absurd (h1.trans h2.symm) hη_n_ne
      · left; obtain ⟨c₁, hc₁⟩ := hDeig1 _ (by rw [← h1]; exact he1n)
        obtain ⟨c₂, hc₂⟩ := hDeig2 _ (by rw [← h2]; exact he2n)
        exact ⟨c₁, c₂, hc₁, hc₂⟩
      · right; obtain ⟨c₁, hc₁⟩ := hDeig2 _ (by rw [← h1]; exact he1n)
        obtain ⟨c₂, hc₂⟩ := hDeig1 _ (by rw [← h2]; exact he2n)
        exact ⟨c₁, c₂, hc₁, hc₂⟩
      · exact absurd (h1.trans h2.symm) hη_n_ne
    have hinf : (∃ᶠ n in atTop,
        ∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ us n) 0, (E⁻¹ *ᵥ us n) 1] = c₁ • d₁ ∧
                     ![(E⁻¹ *ᵥ vs n) 0, (E⁻¹ *ᵥ vs n) 1] = c₂ • d₂) ∨
      (∃ᶠ n in atTop,
        ∃ c₁ c₂ : ℂ, ![(E⁻¹ *ᵥ us n) 0, (E⁻¹ *ᵥ us n) 1] = c₁ • d₂ ∧
                     ![(E⁻¹ *ᵥ vs n) 0, (E⁻¹ *ᵥ vs n) 1] = c₂ • d₁) := by
      by_contra hnot
      push Not at hnot
      have hboth : ∀ᶠ n : ℕ in atTop, False := by
        filter_upwards [hev_pair, hnot.1, hnot.2] with n hp h1 h2
        rcases hp with ⟨c₁, c₂, ha, hb⟩ | ⟨c₁, c₂, ha, hb⟩
        · exact h1 c₁ c₂ ha hb
        · exact h2 c₁ c₂ ha hb
      obtain ⟨_, hf⟩ := hboth.exists; exact hf
    have hfreq_closed (xs : ℕ → Fin 2 → ℂ) (x0 d : Fin 2 → ℂ)
        (hx_l : Tendsto xs atTop (𝓝 x0)) (hd_ne : d ≠ 0)
        (hfreq : ∃ᶠ n in atTop, ∃ c : ℂ, xs n = c • d) : ∃ c : ℂ, x0 = c • d := by
      apply span2_closed_of_det_zero x0 d hd_ne
      by_contra hne0
      have ht : Tendsto (fun n => xs n 0 * d 1 - xs n 1 * d 0) atTop
          (𝓝 (x0 0 * d 1 - x0 1 * d 0)) :=
        (((continuous_apply 0).tendsto _ |>.comp hx_l).mul tendsto_const_nhds).sub
          (((continuous_apply 1).tendsto _ |>.comp hx_l).mul tendsto_const_nhds)
      obtain ⟨n, ⟨c, hc⟩, hne_n⟩ := (hfreq.and_eventually (ht.eventually_ne hne0)).exists
      apply hne_n; rw [hc]; simp; ring
    rcases hinf with h1 | h2
    · left
      obtain ⟨c₁, hc₁⟩ := hfreq_closed _ _ d₁ hx1_l hd₁_ne (h1.mono fun _ ⟨c₁, _, h, _⟩ => ⟨c₁, h⟩)
      obtain ⟨c₂, hc₂⟩ := hfreq_closed _ _ d₂ hx2_l hd₂_ne (h1.mono fun _ ⟨_, c₂, _, h⟩ => ⟨c₂, h⟩)
      exact ⟨c₁, c₂, hc₁, hc₂⟩
    · right
      obtain ⟨c₁, hc₁⟩ := hfreq_closed _ _ d₂ hx1_l hd₂_ne (h2.mono fun _ ⟨c₁, _, h, _⟩ => ⟨c₁, h⟩)
      obtain ⟨c₂, hc₂⟩ := hfreq_closed _ _ d₁ hx2_l hd₁_ne (h2.mono fun _ ⟨_, c₂, _, h⟩ => ⟨c₂, h⟩)
      exact ⟨c₁, c₂, hc₁, hc₂⟩
  have hDL := hD_limit_pair φsL hφL_lim hφL_sin m1L m2L uL vL uL0 vL0 hm1L_lim hm2L_lim hneL
    huLl hvLl hxL1_ne hxL2_ne he1L he2L
  have hDR := hD_limit_pair φsR hφR_lim hφR_sin m1R m2R uR vR uR0 vR0 hm1R_lim hm2R_lim hneR
    huRl hvRl hxR1_ne hxR2_ne he1R he2R
  have hlift_eq (w₁ w₂ : Fin 4 → ℂ) (hw12 : (E⁻¹ *ᵥ w₁) 2 = 0) (hw13 : (E⁻¹ *ᵥ w₁) 3 = 0)
      (hw22 : (E⁻¹ *ᵥ w₂) 2 = 0) (hw23 : (E⁻¹ *ᵥ w₂) 3 = 0)
      (c : ℂ) (hc : ![(E⁻¹ *ᵥ w₁) 0, (E⁻¹ *ᵥ w₁) 1] = c • ![(E⁻¹ *ᵥ w₂) 0, (E⁻¹ *ᵥ w₂) 1]) :
      w₁ = c • w₂ := by
    have h0 := congrFun hc 0; have h1 := congrFun hc 1; simp at h0 h1
    have hv : E⁻¹ *ᵥ w₁ = c • (E⁻¹ *ᵥ w₂) := by
      ext i; fin_cases i <;> simp [h0, h1, hw12, hw13, hw22, hw23]
    have hmul := congrArg (fun x => E *ᵥ x) hv
    simpa [Matrix.mulVec_mulVec, hEEinv, Matrix.mulVec_smul] using hmul
  rcases hDL with ⟨a₁, a₂, ha₁, ha₂⟩ | ⟨a₁, a₂, ha₁, ha₂⟩
  · have ha₁_ne : a₁ ≠ 0 := fun h => hxL1_ne (by simpa [h] using ha₁)
    have ha₂_ne : a₂ ≠ 0 := fun h => hxL2_ne (by simpa [h] using ha₂)
    have hdetL : (E⁻¹ *ᵥ uL0) 0 * (E⁻¹ *ᵥ vL0) 1 - (E⁻¹ *ᵥ uL0) 1 * (E⁻¹ *ᵥ vL0) 0 ≠ 0 := by
      have h0 := congrFun ha₁ 0; have h1 := congrFun ha₁ 1
      have h2 := congrFun ha₂ 0; have h3 := congrFun ha₂ 1
      simp at h0 h1 h2 h3; rw [h0, h1, h2, h3]
      have : a₁ * d₁ 0 * (a₂ * d₂ 1) - a₁ * d₁ 1 * (a₂ * d₂ 0) =
          (a₁ * a₂) * (d₁ 0 * d₂ 1 - d₁ 1 * d₂ 0) := by ring
      rw [this]; exact mul_ne_zero (mul_ne_zero ha₁_ne ha₂_ne) hdetD
    refine ⟨?_, hdetL⟩
    rcases hDR with ⟨b₁, b₂, hb₁, hb₂⟩ | ⟨b₁, b₂, hb₁, hb₂⟩
    · have hb₁_ne : b₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hb₁)
      have hb₂_ne : b₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hb₂)
      left; refine ⟨a₁ / b₁, a₂ / b₂, div_ne_zero ha₁_ne hb₁_ne, div_ne_zero ha₂_ne hb₂_ne, ?_, ?_⟩
      · exact hlift_eq uL0 uR0 hwL1_2 hwL1_3 hwR1_2 hwR1_3 _
          (by rw [ha₁, hb₁, smul_smul, div_mul_cancel₀ _ hb₁_ne])
      · exact hlift_eq vL0 vR0 hwL2_2 hwL2_3 hwR2_2 hwR2_3 _
          (by rw [ha₂, hb₂, smul_smul, div_mul_cancel₀ _ hb₂_ne])
    · have hb₁_ne : b₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hb₁)
      have hb₂_ne : b₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hb₂)
      right; refine ⟨a₁ / b₂, a₂ / b₁, div_ne_zero ha₁_ne hb₂_ne, div_ne_zero ha₂_ne hb₁_ne, ?_, ?_⟩
      · exact hlift_eq uL0 vR0 hwL1_2 hwL1_3 hwR2_2 hwR2_3 _
          (by rw [ha₁, hb₂, smul_smul, div_mul_cancel₀ _ hb₂_ne])
      · exact hlift_eq vL0 uR0 hwL2_2 hwL2_3 hwR1_2 hwR1_3 _
          (by rw [ha₂, hb₁, smul_smul, div_mul_cancel₀ _ hb₁_ne])
  · have ha₁_ne : a₁ ≠ 0 := fun h => hxL1_ne (by simpa [h] using ha₁)
    have ha₂_ne : a₂ ≠ 0 := fun h => hxL2_ne (by simpa [h] using ha₂)
    have hdetL : (E⁻¹ *ᵥ uL0) 0 * (E⁻¹ *ᵥ vL0) 1 - (E⁻¹ *ᵥ uL0) 1 * (E⁻¹ *ᵥ vL0) 0 ≠ 0 := by
      have h0 := congrFun ha₁ 0; have h1 := congrFun ha₁ 1
      have h2 := congrFun ha₂ 0; have h3 := congrFun ha₂ 1
      simp at h0 h1 h2 h3; rw [h0, h1, h2, h3]
      have : a₁ * d₂ 0 * (a₂ * d₁ 1) - a₁ * d₂ 1 * (a₂ * d₁ 0) =
          -(a₁ * a₂) * (d₁ 0 * d₂ 1 - d₁ 1 * d₂ 0) := by ring
      rw [this]; exact mul_ne_zero (neg_ne_zero.mpr (mul_ne_zero ha₁_ne ha₂_ne)) hdetD
    refine ⟨?_, hdetL⟩
    rcases hDR with ⟨b₁, b₂, hb₁, hb₂⟩ | ⟨b₁, b₂, hb₁, hb₂⟩
    · have hb₁_ne : b₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hb₁)
      have hb₂_ne : b₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hb₂)
      right; refine ⟨a₁ / b₂, a₂ / b₁, div_ne_zero ha₁_ne hb₂_ne, div_ne_zero ha₂_ne hb₁_ne, ?_, ?_⟩
      · exact hlift_eq uL0 vR0 hwL1_2 hwL1_3 hwR2_2 hwR2_3 _
          (by rw [ha₁, hb₂, smul_smul, div_mul_cancel₀ _ hb₂_ne])
      · exact hlift_eq vL0 uR0 hwL2_2 hwL2_3 hwR1_2 hwR1_3 _
          (by rw [ha₂, hb₁, smul_smul, div_mul_cancel₀ _ hb₁_ne])
    · have hb₁_ne : b₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hb₁)
      have hb₂_ne : b₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hb₂)
      left; refine ⟨a₁ / b₁, a₂ / b₂, div_ne_zero ha₁_ne hb₁_ne, div_ne_zero ha₂_ne hb₂_ne, ?_, ?_⟩
      · exact hlift_eq uL0 uR0 hwL1_2 hwL1_3 hwR1_2 hwR1_3 _
          (by rw [ha₁, hb₁, smul_smul, div_mul_cancel₀ _ hb₁_ne])
      · exact hlift_eq vL0 vR0 hwL2_2 hwL2_3 hwR2_2 hwR2_3 _
          (by rw [ha₂, hb₂, smul_smul, div_mul_cancel₀ _ hb₂_ne])

private theorem cross_sign_flip_point_PN
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A₀ Ω : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (hΩM₀ : Ω * spectralBlocks a b c d = (spectralBlocks a b c d).transpose * Ω)
    (hΩA₀ : Ω * A₀ = A₀.transpose * Ω)
    (φ₀ ε : ℝ) (hε : 0 < ε)
    (hsimple_L : ∀ φ ∈ Set.Ioo (φ₀ - ε) φ₀,
      charpolyDiscMat (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀) ≠ 0)
    (hsimple_R : ∀ φ ∈ Set.Ioo φ₀ (φ₀ + ε),
      charpolyDiscMat (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀) ≠ 0)
    (hdisc0 : charpolyDiscMat (Real.cos φ₀ • spectralBlocks a b c d + Real.sin φ₀ • A₀) = 0)
    (hLP : ∀ φ ∈ Set.Ioo (φ₀ - ε) φ₀, circleSimplePSD (spectralBlocks a b c d) A₀ Ω φ)
    (hRN : ∀ φ ∈ Set.Ioo φ₀ (φ₀ + ε), circleSimpleNSD (spectralBlocks a b c d) A₀ Ω φ) :
    A₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A₀ := by
  let M₀ := spectralBlocks a b c d
  let Mf : ℝ → Mat := fun φ => Real.cos φ • M₀ + Real.sin φ • A₀
  let Af : ℝ → Mat := fun φ => -Real.sin φ • M₀ + Real.cos φ • A₀
  have hΩMφ (φ : ℝ) : Ω * Mf φ = (Mf φ).transpose * Ω := by
    simp only [Mf, M₀, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
      Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
  have hΩAφ (φ : ℝ) : Ω * Af φ = (Af φ).transpose * Ω := by
    simp only [Af, M₀, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
      Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
  have hS0_symm : (Ω * Af φ₀).IsSymm := by
    rw [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, ← hΩAφ φ₀]
  let φL : ℕ → ℝ := fun n => φ₀ - ε / (n + 2 : ℝ)
  let φR : ℕ → ℝ := fun n => φ₀ + ε / (n + 2 : ℝ)
  have hφL_mem (n : ℕ) : φL n ∈ Set.Ioo (φ₀ - ε) φ₀ := by
    have hpos : 0 < ε / (n + 2 : ℝ) := div_pos hε (by positivity)
    have hlt : ε / (n + 2 : ℝ) < ε := div_lt_self hε (by linarith)
    exact ⟨by dsimp [φL]; linarith, by dsimp [φL]; linarith⟩
  have hφR_mem (n : ℕ) : φR n ∈ Set.Ioo φ₀ (φ₀ + ε) := by
    have hpos : 0 < ε / (n + 2 : ℝ) := div_pos hε (by positivity)
    have hlt : ε / (n + 2 : ℝ) < ε := div_lt_self hε (by linarith)
    exact ⟨by dsimp [φR]; linarith, by dsimp [φR]; linarith⟩
  have hφL_lim : Tendsto φL atTop (𝓝 φ₀) := by
    have h1 : Tendsto (fun n : ℕ => ε / ((n + 1 : ℝ) + 1)) atTop (𝓝 0) := by
      have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      simpa [div_eq_mul_inv, mul_comm, Nat.cast_add, add_assoc] using this.const_mul ε
    simpa [φL, add_assoc, one_add_one_eq_two] using (tendsto_const_nhds (x := φ₀)).sub h1
  have hφR_lim : Tendsto φR atTop (𝓝 φ₀) := by
    have h1 : Tendsto (fun n : ℕ => ε / ((n + 1 : ℝ) + 1)) atTop (𝓝 0) := by
      have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      simpa [div_eq_mul_inv, mul_comm, Nat.cast_add, add_assoc] using this.const_mul ε
    simpa [φR, add_assoc, one_add_one_eq_two] using (tendsto_const_nhds (x := φ₀)).add h1
  choose m1L m2L uL vL hm1L hm2L hneL huLn hvLn he1L he2L hcpL using
    fun n => simple_circle_exists_eigenpairs M₀ A₀ hdiv (φL n) (hsimple_L _ (hφL_mem n))
  choose m1R m2R uR vR hm1R hm2R hneR huRn hvRn he1R he2R hcpR using
    fun n => simple_circle_exists_eigenpairs M₀ A₀ hdiv (φR n) (hsimple_R _ (hφR_mem n))
  obtain ⟨σL, m1L0, m2L0, uL0, vL0, hσL, hm1L0, hm2L0, huL0n, hvL0n, hm1Ll, hm2Ll, huLl, hvLl,
    huL0e, hvL0e, hcp0L⟩ :=
    eigenpairs_tendsto_subseq M₀ A₀ hdiv φL φ₀ hφL_lim m1L m2L uL vL hm1L hm2L hcpL huLn hvLn he1L he2L
  obtain ⟨σR, m1R0, m2R0, uR0, vR0, hσR, hm1R0, hm2R0, huR0n, hvR0n, hm1Rl, hm2Rl, huRl, hvRl,
    huR0e, hvR0e, hcp0R⟩ :=
    eigenpairs_tendsto_subseq M₀ A₀ hdiv φR φ₀ hφR_lim m1R m2R uR vR hm1R hm2R hcpR huRn hvRn he1R he2R
  have hm_eq_L : m1L0 = m2L0 := by
    have hd := mat_charpoly_disc_of_roots (Mf φ₀) m1L0 m2L0 hcp0L
    rw [hdisc0] at hd; simp only [Complex.ofReal_zero] at hd
    have hprod0 := eq_zero_of_pow_eq_zero hd.symm
    have h1 : m1L0 - star m1L0 ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have h2 : m2L0 - star m2L0 ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have h3 : m1L0 - star m2L0 ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    have h4 : star m1L0 - m2L0 ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    rcases mul_eq_zero.mp hprod0 with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · rcases mul_eq_zero.mp h with h | h
          · rcases mul_eq_zero.mp h with h | h
            · exact absurd h h1
            · exact sub_eq_zero.mp h
          · exact absurd h h3
        · exact absurd h h4
      · exact by simpa using congrArg star (sub_eq_zero.mp h)
    · exact absurd h h2
  let m₀ : ℂ := m1L0
  have hm₀_pos : 0 < m₀.im := hm1L0
  have hroot_m₀ (z : ℂ) (hz_pos : 0 < z.im) (hroot : (cMat (Mf φ₀)).charpoly.eval z = 0) : z = m₀ := by
    rw [hcp0L, ← hm_eq_L] at hroot
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at hroot
    have hns : z - star m₀ ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp [m₀] at this; linarith
    rcases mul_eq_zero.mp hroot with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact sub_eq_zero.mp h
        · exact absurd h hns
      · exact sub_eq_zero.mp h
    · exact absurd h hns
  have hm_eq_R1 : m1R0 = m₀ := hroot_m₀ m1R0 hm1R0 (by rw [hcp0R]; simp)
  have hm_eq_R2 : m2R0 = m₀ := hroot_m₀ m2R0 hm2R0 (by rw [hcp0R]; simp)
  obtain ⟨hisoL0, hL0_psd'⟩ := limit_iso_and_sign M₀ A₀ Ω φ₀ (φL ∘ σL)
    (hφL_lim.comp hσL.tendsto_atTop) (uL ∘ σL) (vL ∘ σL) uL0 vL0 huLl hvLl
    (fun n => hForm_vanish_on_Wminus _ Ω _ _ _ _ hΩ (hΩMφ _) (hm1L _) (hm2L _) (hneL _) (he1L _) (he2L _))
    1 (fun n α β => by
      simpa using hLP _ (hφL_mem (σL n)) _ _ _ _ (hm1L _) (hm2L _) (hneL _)
        (fun h => by have := huLn (σL n); rw [h, norm_zero] at this; norm_num at this)
        (fun h => by have := hvLn (σL n); rw [h, norm_zero] at this; norm_num at this)
        (he1L _) (he2L _) α β)
  obtain ⟨_, hR0_nsd'⟩ := limit_iso_and_sign M₀ A₀ Ω φ₀ (φR ∘ σR)
    (hφR_lim.comp hσR.tendsto_atTop) (uR ∘ σR) (vR ∘ σR) uR0 vR0 huRl hvRl
    (fun n => hForm_vanish_on_Wminus _ Ω _ _ _ _ hΩ (hΩMφ _) (hm1R _) (hm2R _) (hneR _) (he1R _) (he2R _))
    (-1) (fun n α β => by
      have hle := hRN _ (hφR_mem (σR n)) _ _ _ _ (hm1R _) (hm2R _) (hneR _)
        (fun h => by have := huRn (σR n); rw [h, norm_zero] at this; norm_num at this)
        (fun h => by have := hvRn (σR n); rw [h, norm_zero] at this; norm_num at this)
        (he1R _) (he2R _) α β
      dsimp only [M₀, Function.comp_apply] at hle ⊢
      linarith)
  have hL0_psd (α β : ℂ) : 0 ≤ (hForm (Ω * Af φ₀) (α • uL0 + β • star vL0) (α • uL0 + β • star vL0)).re := by
    have h := hL0_psd' α β
    dsimp only [Af, M₀] at h ⊢
    linarith
  have hR0_nsd (α β : ℂ) : (hForm (Ω * Af φ₀) (α • uR0 + β • star vR0) (α • uR0 + β • star vR0)).re ≤ 0 := by
    have h := hR0_nsd' α β
    dsimp only [Af, M₀] at h ⊢
    linarith
  have huL0_ne : uL0 ≠ 0 := by intro h; rw [h, norm_zero] at huL0n; norm_num at huL0n
  have hvL0_ne : vL0 ≠ 0 := by intro h; rw [h, norm_zero] at hvL0n; norm_num at hvL0n
  have huR0_ne : uR0 ≠ 0 := by intro h; rw [h, norm_zero] at huR0n; norm_num at huR0n
  have hvR0_ne : vR0 ≠ 0 := by intro h; rw [h, norm_zero] at hvR0n; norm_num at hvR0n
  have hvL0e' : cMat (Mf φ₀) *ᵥ vL0 = m₀ • vL0 := by rwa [← hm_eq_L] at hvL0e
  have huR0e' : cMat (Mf φ₀) *ᵥ uR0 = m₀ • uR0 := by rwa [hm_eq_R1] at huR0e
  have hvR0e' : cMat (Mf φ₀) *ᵥ vR0 = m₀ • vR0 := by rwa [hm_eq_R2] at hvR0e
  by_cases hdef : ∀ x y : Fin 4 → ℂ, cMat (Mf φ₀) *ᵥ x = m₀ • x →
      cMat (Mf φ₀) *ᵥ y = m₀ • y → x ≠ 0 → ∃ c : ℂ, y = c • x
  · obtain ⟨c₁, hc₁⟩ := hdef uL0 vL0 huL0e hvL0e' huL0_ne
    obtain ⟨c₂, hc₂⟩ := hdef uL0 uR0 huL0e huR0e' huL0_ne
    obtain ⟨c₃, hc₃⟩ := hdef uL0 vR0 huL0e hvR0e' huL0_ne
    have hc₁_ne : c₁ ≠ 0 := fun h => hvL0_ne (by simp [hc₁, h])
    have hc₂_ne : c₂ ≠ 0 := fun h => huR0_ne (by simp [hc₂, h])
    have hc₃_ne : c₃ ≠ 0 := fun h => hvR0_ne (by simp [hc₃, h])
    have hA0 := conclude_hForm_zero_of_same_plane (Ω * Af φ₀) hS0_symm uL0 vL0 uR0 vR0 hL0_psd hR0_nsd
      (Or.inl ⟨c₂⁻¹, c₁ * c₃⁻¹, inv_ne_zero hc₂_ne, mul_ne_zero hc₁_ne (inv_ne_zero hc₃_ne),
        by rw [hc₂, smul_smul, inv_mul_cancel₀ hc₂_ne, one_smul],
        by rw [hc₃, smul_smul, mul_assoc, inv_mul_cancel₀ hc₃_ne, mul_one, hc₁]⟩)
    exfalso
    have hst : star c₁ ≠ 0 := by simpa using hc₁_ne
    have hsub (α β : ℂ) : α • uL0 + (β * (star c₁)⁻¹) • star vL0 = α • uL0 + β • star uL0 := by
      rw [hc₁, star_smul, smul_smul, mul_assoc, inv_mul_cancel₀ hst, mul_one]
    apply false_of_real_isotropic_plane M₀ A₀ Ω hdiv hΩ hΩdet φ₀ m₀ hm₀_pos uL0 huL0_ne huL0e
    · intro α₁ β₁ α₂ β₂
      have h := (hisoL0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)).1
      rwa [hsub, hsub] at h
    · intro α₁ β₁ α₂ β₂
      have h := (hisoL0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)).2
      rwa [hsub, hsub] at h
    · intro α₁ β₁ α₂ β₂
      have h := hA0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)
      rwa [hsub, hsub] at h
  · push Not at hdef
    obtain ⟨e₁, e₂, he₁, he₂, he₁_ne, he₂_not⟩ := hdef
    let E : Matrix (Fin 4) (Fin 4) ℂ :=
      Matrix.of fun i j => (![e₁, e₂, star e₁, star e₂] : Fin 4 → Fin 4 → ℂ) j i
    obtain ⟨hli_E, hEdet, hEinvE, hEEinv, hEM⟩ :=
      semisimple_eigenbasis_spec (Mf φ₀) m₀ hm₀_pos e₁ e₂ he₁ he₂ he₁_ne he₂_not
    let Atil : Matrix (Fin 4) (Fin 4) ℂ := E⁻¹ * cMat (Af φ₀) * E
    let B : Matrix (Fin 2) (Fin 2) ℂ := !![Atil 0 0, Atil 0 1; Atil 1 0, Atil 1 1]
    have hsinL_ne : ∃ N, ∀ n ≥ N, Real.sin (φL (σL n) - φ₀) ≠ 0 := by
      have hlim : Tendsto (fun n => φL (σL n) - φ₀) atTop (𝓝 0) := by
        have h := (hφL_lim.comp hσL.tendsto_atTop).sub (tendsto_const_nhds (x := φ₀))
        rwa [sub_self] at h
      have hev : ∀ᶠ n in atTop, |φL (σL n) - φ₀| < Real.pi :=
        (hlim.eventually (Metric.ball_mem_nhds 0 Real.pi_pos)).mono fun n hn => by
          simpa [Real.dist_eq] using hn
      rw [Filter.eventually_atTop] at hev; obtain ⟨N, hN⟩ := hev
      refine ⟨N, fun n hn => ?_⟩
      have hneg : φL (σL n) - φ₀ < 0 := by linarith [(hφL_mem (σL n)).2]
      have hgt : -Real.pi < φL (σL n) - φ₀ := by linarith [(abs_lt.mp (hN n hn)).1]
      have hpos := Real.sin_pos_of_pos_of_lt_pi (by linarith : 0 < -(φL (σL n) - φ₀)) (by linarith)
      rw [Real.sin_neg] at hpos; linarith
    have hsinR_ne : ∃ N, ∀ n ≥ N, Real.sin (φR (σR n) - φ₀) ≠ 0 := by
      have hlim : Tendsto (fun n => φR (σR n) - φ₀) atTop (𝓝 0) := by
        have h := (hφR_lim.comp hσR.tendsto_atTop).sub (tendsto_const_nhds (x := φ₀))
        rwa [sub_self] at h
      have hev : ∀ᶠ n in atTop, |φR (σR n) - φ₀| < Real.pi :=
        (hlim.eventually (Metric.ball_mem_nhds 0 Real.pi_pos)).mono fun n hn => by
          simpa [Real.dist_eq] using hn
      rw [Filter.eventually_atTop] at hev; obtain ⟨N, hN⟩ := hev
      refine ⟨N, fun n hn => ?_⟩
      exact (Real.sin_pos_of_pos_of_lt_pi (by linarith [(hφR_mem (σR n)).1])
        (abs_lt.mp (hN n hn)).2).ne'
    obtain ⟨NL, hNL⟩ := hsinL_ne
    obtain ⟨NR, hNR⟩ := hsinR_ne
    obtain ⟨μL1, μL2, hxL1_ne, hxL2_ne, hwL1_2, hwL1_3, hwL2_2, hwL2_3, hBL1, hBL2, hcharL⟩ :=
      semisimple_first_order_perturbation M₀ A₀ φ₀ m₀ hm₀_pos E hEdet hEinvE hEEinv hEM
        (fun n => φL (σL (n + NL)))
        ((hφL_lim.comp hσL.tendsto_atTop).comp (tendsto_add_atTop_nat NL))
        (fun n => hNL (n + NL) (Nat.le_add_left NL n))
        (fun n => m1L (σL (n + NL))) (fun n => m2L (σL (n + NL)))
        (fun n => uL (σL (n + NL))) (fun n => vL (σL (n + NL))) uL0 vL0
        (hm1Ll.comp (tendsto_add_atTop_nat NL))
        ((by rwa [← hm_eq_L] at hm2Ll : Tendsto (m2L ∘ σL) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NL))
        (huLl.comp (tendsto_add_atTop_nat NL)) (hvLl.comp (tendsto_add_atTop_nat NL))
        huL0_ne hvL0_ne (fun n => he1L _) (fun n => he2L _) (fun n => hcpL _)
    obtain ⟨μR1, μR2, hxR1_ne, hxR2_ne, hwR1_2, hwR1_3, hwR2_2, hwR2_3, hBR1, hBR2, hcharR⟩ :=
      semisimple_first_order_perturbation M₀ A₀ φ₀ m₀ hm₀_pos E hEdet hEinvE hEEinv hEM
        (fun n => φR (σR (n + NR)))
        ((hφR_lim.comp hσR.tendsto_atTop).comp (tendsto_add_atTop_nat NR))
        (fun n => hNR (n + NR) (Nat.le_add_left NR n))
        (fun n => m1R (σR (n + NR))) (fun n => m2R (σR (n + NR)))
        (fun n => uR (σR (n + NR))) (fun n => vR (σR (n + NR))) uR0 vR0
        ((by rwa [hm_eq_R1] at hm1Rl : Tendsto (m1R ∘ σR) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NR))
        ((by rwa [hm_eq_R2] at hm2Rl : Tendsto (m2R ∘ σR) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NR))
        (huRl.comp (tendsto_add_atTop_nat NR)) (hvRl.comp (tendsto_add_atTop_nat NR))
        huR0_ne hvR0_ne (fun n => he1R _) (fun n => he2R _) (fun n => hcpR _)
    have hlift_eq (w₁ w₂ : Fin 4 → ℂ) (hw12 : (E⁻¹ *ᵥ w₁) 2 = 0) (hw13 : (E⁻¹ *ᵥ w₁) 3 = 0)
        (hw22 : (E⁻¹ *ᵥ w₂) 2 = 0) (hw23 : (E⁻¹ *ᵥ w₂) 3 = 0)
        (c : ℂ) (hc : ![(E⁻¹ *ᵥ w₁) 0, (E⁻¹ *ᵥ w₁) 1] = c • ![(E⁻¹ *ᵥ w₂) 0, (E⁻¹ *ᵥ w₂) 1]) :
        w₁ = c • w₂ := by
      have h0 := congrFun hc 0; have h1 := congrFun hc 1; simp at h0 h1
      have hv : E⁻¹ *ᵥ w₁ = c • (E⁻¹ *ᵥ w₂) := by
        ext i; fin_cases i <;> simp [h0, h1, hw12, hw13, hw22, hw23]
      have hmul := congrArg (fun x => E *ᵥ x) hv
      rw [Matrix.mulVec_mulVec, hEEinv, Matrix.one_mulVec, Matrix.mulVec_smul,
        Matrix.mulVec_mulVec, hEEinv, Matrix.one_mulVec] at hmul
      exact hmul
    have hlift_li (hdet2 : (E⁻¹ *ᵥ uL0) 0 * (E⁻¹ *ᵥ vL0) 1 - (E⁻¹ *ᵥ uL0) 1 * (E⁻¹ *ᵥ vL0) 0 ≠ 0) :
        LinearIndependent ℂ (![uL0, star vL0, star uL0, vL0] : Fin 4 → Fin 4 → ℂ) := by
      have hvec (w : Fin 4 → ℂ) (hw2 : (E⁻¹ *ᵥ w) 2 = 0) (hw3 : (E⁻¹ *ᵥ w) 3 = 0) :
          w = (E⁻¹ *ᵥ w) 0 • e₁ + (E⁻¹ *ᵥ w) 1 • e₂ := by
        have h1 : w = E *ᵥ (E⁻¹ *ᵥ w) := by rw [Matrix.mulVec_mulVec, hEEinv, Matrix.one_mulVec]
        generalize hv : E⁻¹ *ᵥ w = v at h1 hw2 hw3 ⊢
        ext i; rw [h1]
        simp only [E, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
          hw2, hw3, mul_zero, add_zero]
        ring
      have hu' := hvec uL0 hwL1_2 hwL1_3
      have hv' := hvec vL0 hwL2_2 hwL2_3
      rw [Fintype.linearIndependent_iff]; intro c hc
      generalize hx1 : (E⁻¹ *ᵥ uL0) = x₁ at hu' hdet2
      generalize hx2 : (E⁻¹ *ᵥ vL0) = x₂ at hv' hdet2
      have hsum : (c 0 * x₁ 0 + c 3 * x₂ 0) • e₁ + (c 0 * x₁ 1 + c 3 * x₂ 1) • e₂ +
          (c 2 * star (x₁ 0) + c 1 * star (x₂ 0)) • star e₁ +
          (c 2 * star (x₁ 1) + c 1 * star (x₂ 1)) • star e₂ = 0 := by
        rw [Fin.sum_univ_four] at hc
        simp only [hu', hv', star_add, star_smul, smul_add, smul_smul,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hc
        ext i; have := congrFun hc i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at this ⊢
        linear_combination this
      have hc4 := Fintype.linearIndependent_iff.mp hli_E
        ![c 0 * x₁ 0 + c 3 * x₂ 0, c 0 * x₁ 1 + c 3 * x₂ 1,
          c 2 * star (x₁ 0) + c 1 * star (x₂ 0), c 2 * star (x₁ 1) + c 1 * star (x₂ 1)]
        (by simpa [Fin.sum_univ_four, add_assoc] using hsum)
      have h0 : c 0 * x₁ 0 + c 3 * x₂ 0 = 0 := hc4 0
      have h1 : c 0 * x₁ 1 + c 3 * x₂ 1 = 0 := hc4 1
      have h2 : c 2 * star (x₁ 0) + c 1 * star (x₂ 0) = 0 := hc4 2
      have h3 : c 2 * star (x₁ 1) + c 1 * star (x₂ 1) = 0 := hc4 3
      have hdet2s : star (x₁ 0) * star (x₂ 1) - star (x₁ 1) * star (x₂ 0) ≠ 0 := by
        have : star (x₁ 0 * x₂ 1 - x₁ 1 * x₂ 0) ≠ 0 := star_ne_zero.mpr hdet2
        simpa only [star_sub, star_mul, mul_comm] using this
      have hc0 : c 0 = 0 := (mul_eq_zero.mp (by linear_combination x₂ 1 * h0 - x₂ 0 * h1 :
        (x₁ 0 * x₂ 1 - x₁ 1 * x₂ 0) * c 0 = 0)).resolve_left hdet2
      have hc3 : c 3 = 0 := (mul_eq_zero.mp (by linear_combination -x₁ 1 * h0 + x₁ 0 * h1 :
        (x₁ 0 * x₂ 1 - x₁ 1 * x₂ 0) * c 3 = 0)).resolve_left hdet2
      have hc2 : c 2 = 0 := (mul_eq_zero.mp (by linear_combination star (x₂ 1) * h2 - star (x₂ 0) * h3 :
        (star (x₁ 0) * star (x₂ 1) - star (x₁ 1) * star (x₂ 0)) * c 2 = 0)).resolve_left hdet2s
      have hc1 : c 1 = 0 := (mul_eq_zero.mp (by linear_combination -star (x₁ 1) * h2 + star (x₁ 0) * h3 :
        (star (x₁ 0) * star (x₂ 1) - star (x₁ 1) * star (x₂ 0)) * c 1 = 0)).resolve_left hdet2s
      intro i; fin_cases i <;> assumption
    by_cases hμ_ne : μL1 ≠ μL2
    · have hsetR : (μR1 = μL1 ∧ μR2 = μL2) ∨ (μR1 = μL2 ∧ μR2 = μL1) := by
        have h1 : (μR1 - μL1) * (μR1 - μL2) = 0 := by rw [hcharL μR1, ← hcharR μR1]; ring
        have hsum : μR1 + μR2 = μL1 + μL2 := by
          have ha := (hcharL 0).trans (hcharR 0).symm
          have hb' := (hcharL 1).trans (hcharR 1).symm
          linear_combination hb' - ha
        rcases mul_eq_zero.mp h1 with h1a | h1b
        · left; exact ⟨sub_eq_zero.mp h1a, by linear_combination hsum - sub_eq_zero.mp h1a⟩
        · right; exact ⟨sub_eq_zero.mp h1b, by linear_combination hsum - sub_eq_zero.mp h1b⟩
      obtain ⟨hdet2, heig1, heig2, _⟩ := eig2_distinct_lines B μL1 μL2 hμ_ne
        ![(E⁻¹ *ᵥ uL0) 0, (E⁻¹ *ᵥ uL0) 1] ![(E⁻¹ *ᵥ vL0) 0, (E⁻¹ *ᵥ vL0) 1]
        hxL1_ne hxL2_ne hBL1 hBL2
      have hsame : (∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL0 = c₁ • uR0 ∧ vL0 = c₂ • vR0) ∨
          (∃ c₁ c₂ : ℂ, c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ uL0 = c₁ • vR0 ∧ vL0 = c₂ • uR0) := by
        rcases hsetR with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · obtain ⟨d₁, hd₁⟩ := heig1 _ hBR1; obtain ⟨d₂, hd₂⟩ := heig2 _ hBR2
          have hd₁_ne : d₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hd₁)
          have hd₂_ne : d₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hd₂)
          left; refine ⟨d₁⁻¹, d₂⁻¹, inv_ne_zero hd₁_ne, inv_ne_zero hd₂_ne,
            hlift_eq uL0 uR0 hwL1_2 hwL1_3 hwR1_2 hwR1_3 _ (by rw [hd₁, smul_smul, inv_mul_cancel₀ hd₁_ne, one_smul]),
            hlift_eq vL0 vR0 hwL2_2 hwL2_3 hwR2_2 hwR2_3 _ (by rw [hd₂, smul_smul, inv_mul_cancel₀ hd₂_ne, one_smul])⟩
        · obtain ⟨d₁, hd₁⟩ := heig2 _ hBR1; obtain ⟨d₂, hd₂⟩ := heig1 _ hBR2
          have hd₁_ne : d₁ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hd₁)
          have hd₂_ne : d₂ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hd₂)
          right; refine ⟨d₂⁻¹, d₁⁻¹, inv_ne_zero hd₂_ne, inv_ne_zero hd₁_ne,
            hlift_eq uL0 vR0 hwL1_2 hwL1_3 hwR2_2 hwR2_3 _ (by rw [hd₂, smul_smul, inv_mul_cancel₀ hd₂_ne, one_smul]),
            hlift_eq vL0 uR0 hwL2_2 hwL2_3 hwR1_2 hwR1_3 _ (by rw [hd₁, smul_smul, inv_mul_cancel₀ hd₁_ne, one_smul])⟩
      have hA0 := conclude_hForm_zero_of_same_plane (Ω * Af φ₀) hS0_symm uL0 vL0 uR0 vR0 hL0_psd hR0_nsd hsame
      exact commutes_Cminus_of_isotropic_plane a b c d hb hd hne A₀ Ω hdiv hΩ hΩdet φ₀ uL0 vL0
        (hlift_li hdet2) (fun α₁ β₁ α₂ β₂ => (hisoL0 α₁ β₁ α₂ β₂).1)
        (fun α₁ β₁ α₂ β₂ => (hisoL0 α₁ β₁ α₂ β₂).2) hA0
    · push Not at hμ_ne
      let lam0 : ℂ := μL1
      have hμR_eq : μR1 = lam0 ∧ μR2 = lam0 := by
        have h1 : (μR1 - lam0) * (μR1 - lam0) = 0 := by
          have h := (hcharL μR1).trans (hcharR μR1).symm
          rw [← hμ_ne] at h; dsimp only [lam0]; linear_combination h
        have h2 : (μR2 - lam0) * (μR2 - lam0) = 0 := by
          have h := (hcharL μR2).trans (hcharR μR2).symm
          rw [← hμ_ne] at h; dsimp only [lam0]; linear_combination h
        exact ⟨sub_eq_zero.mp (mul_self_eq_zero.mp h1), sub_eq_zero.mp (mul_self_eq_zero.mp h2)⟩
      by_cases hB_scalar : B = lam0 • (1 : Matrix (Fin 2) (Fin 2) ℂ)
      · obtain ⟨hsame, hdet2⟩ := semisimple_scalar_B_same_plane M₀ A₀ φ₀ m₀ lam0 hm₀_pos e₁ e₂ E rfl
          hEinvE hEEinv hEM hB_scalar
          (fun n => φL (σL (n + NL))) (fun n => φR (σR (n + NR)))
          ((hφL_lim.comp hσL.tendsto_atTop).comp (tendsto_add_atTop_nat NL))
          ((hφR_lim.comp hσR.tendsto_atTop).comp (tendsto_add_atTop_nat NR))
          (fun n => hNL (n + NL) (Nat.le_add_left NL n))
          (fun n => hNR (n + NR) (Nat.le_add_left NR n))
          (fun n => m1L (σL (n + NL))) (fun n => m2L (σL (n + NL)))
          (fun n => m1R (σR (n + NR))) (fun n => m2R (σR (n + NR)))
          (hm1Ll.comp (tendsto_add_atTop_nat NL))
          ((by rwa [← hm_eq_L] at hm2Ll : Tendsto (m2L ∘ σL) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NL))
          ((by rwa [hm_eq_R1] at hm1Rl : Tendsto (m1R ∘ σR) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NR))
          ((by rwa [hm_eq_R2] at hm2Rl : Tendsto (m2R ∘ σR) atTop (𝓝 m₀)).comp (tendsto_add_atTop_nat NR))
          (fun n => hneL _) (fun n => hneR _)
          (fun n => uL (σL (n + NL))) (fun n => vL (σL (n + NL)))
          (fun n => uR (σR (n + NR))) (fun n => vR (σR (n + NR)))
          uL0 vL0 uR0 vR0
          (huLl.comp (tendsto_add_atTop_nat NL)) (hvLl.comp (tendsto_add_atTop_nat NL))
          (huRl.comp (tendsto_add_atTop_nat NR)) (hvRl.comp (tendsto_add_atTop_nat NR))
          hxL1_ne hxL2_ne hxR1_ne hxR2_ne
          hwL1_2 hwL1_3 hwL2_2 hwL2_3 hwR1_2 hwR1_3 hwR2_2 hwR2_3
          (fun n => he1L _) (fun n => he2L _) (fun n => he1R _) (fun n => he2R _)
        have hA0 := conclude_hForm_zero_of_same_plane (Ω * Af φ₀) hS0_symm uL0 vL0 uR0 vR0 hL0_psd hR0_nsd hsame
        exact commutes_Cminus_of_isotropic_plane a b c d hb hd hne A₀ Ω hdiv hΩ hΩdet φ₀ uL0 vL0
          (hlift_li hdet2) (fun α₁ β₁ α₂ β₂ => (hisoL0 α₁ β₁ α₂ β₂).1)
          (fun α₁ β₁ α₂ β₂ => (hisoL0 α₁ β₁ α₂ β₂).2) hA0
      · have h1d (x y : Fin 2 → ℂ) (hx : x ≠ 0) (hBx : B *ᵥ x = lam0 • x) (hBy : B *ᵥ y = lam0 • y) :
            ∃ c : ℂ, y = c • x := by
          by_contra hnot
          have hdet : x 0 * y 1 - x 1 * y 0 ≠ 0 := fun h0 =>
            hnot (span2_closed_of_det_zero y x hx (by linear_combination -h0))
          apply hB_scalar
          have hact (z : Fin 2 → ℂ) : B *ᵥ z = lam0 • z := by
            have hdet' : y 1 * x 0 - y 0 * x 1 ≠ 0 := by convert hdet using 1; ring
            let c₁ : ℂ := (z 0 * y 1 - z 1 * y 0) / (x 0 * y 1 - x 1 * y 0)
            let c₂ : ℂ := (-z 0 * x 1 + z 1 * x 0) / (x 0 * y 1 - x 1 * y 0)
            have hz : z = c₁ • x + c₂ • y := by
              ext i; fin_cases i <;> simp [c₁, c₂] <;> field_simp [hdet, hdet'] <;> ring
            rw [hz, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hBx, hBy,
              smul_add, smul_smul, smul_smul, mul_comm c₁, mul_comm c₂, ← smul_smul, ← smul_smul]
          ext i j
          have := congrFun (hact (Pi.single j 1)) i
          by_cases h : i = j
          · subst h; simpa [Matrix.mulVec_single, Matrix.one_apply, Pi.single_apply] using this
          · simpa [Matrix.mulVec_single, Matrix.one_apply, Pi.single_apply, h] using this
        obtain ⟨c₁, hc₁⟩ := h1d _ _ hxL1_ne hBL1 (hμ_ne ▸ hBL2)
        obtain ⟨c₂, hc₂⟩ := h1d _ _ hxL1_ne hBL1 (hμR_eq.1 ▸ hBR1)
        obtain ⟨c₃, hc₃⟩ := h1d _ _ hxL1_ne hBL1 (hμR_eq.2 ▸ hBR2)
        have hc₁_ne : c₁ ≠ 0 := fun h => hxL2_ne (by simpa [h] using hc₁)
        have hc₂_ne : c₂ ≠ 0 := fun h => hxR1_ne (by simpa [h] using hc₂)
        have hc₃_ne : c₃ ≠ 0 := fun h => hxR2_ne (by simpa [h] using hc₃)
        have hvL_eq : vL0 = c₁ • uL0 := hlift_eq vL0 uL0 hwL2_2 hwL2_3 hwL1_2 hwL1_3 c₁ hc₁
        have huR_eq : uR0 = c₂ • uL0 := hlift_eq uR0 uL0 hwR1_2 hwR1_3 hwL1_2 hwL1_3 c₂ hc₂
        have hvR_eq : vR0 = c₃ • uL0 := hlift_eq vR0 uL0 hwR2_2 hwR2_3 hwL1_2 hwL1_3 c₃ hc₃
        have hA0 := conclude_hForm_zero_of_same_plane (Ω * Af φ₀) hS0_symm uL0 vL0 uR0 vR0 hL0_psd hR0_nsd
          (Or.inl ⟨c₂⁻¹, c₁ * c₃⁻¹, inv_ne_zero hc₂_ne, mul_ne_zero hc₁_ne (inv_ne_zero hc₃_ne),
            by rw [huR_eq, smul_smul, inv_mul_cancel₀ hc₂_ne, one_smul],
            by rw [hvR_eq, smul_smul, mul_assoc, inv_mul_cancel₀ hc₃_ne, mul_one, hvL_eq]⟩)
        exfalso
        have hst : star c₁ ≠ 0 := by simpa using hc₁_ne
        have hsub (α β : ℂ) : α • uL0 + (β * (star c₁)⁻¹) • star vL0 = α • uL0 + β • star uL0 := by
          rw [hvL_eq, star_smul, smul_smul, mul_assoc, inv_mul_cancel₀ hst, mul_one]
        apply false_of_real_isotropic_plane M₀ A₀ Ω hdiv hΩ hΩdet φ₀ m₀ hm₀_pos uL0 huL0_ne huL0e
        · intro α₁ β₁ α₂ β₂
          have h := (hisoL0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)).1
          rwa [hsub, hsub] at h
        · intro α₁ β₁ α₂ β₂
          have h := (hisoL0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)).2
          rwa [hsub, hsub] at h
        · intro α₁ β₁ α₂ β₂
          have h := hA0 α₁ (β₁ * (star c₁)⁻¹) α₂ (β₂ * (star c₁)⁻¹)
          rwa [hsub, hsub] at h

private theorem triple_commutes_with_Cminus_of_psd0
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A₀ Ω : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A₀)
    (hΩ : Ω.IsSymm) (hΩdet : Ω.det ≠ 0)
    (hΩM₀ : Ω * spectralBlocks a b c d = (spectralBlocks a b c d).transpose * Ω)
    (hΩA₀ : Ω * A₀ = A₀.transpose * Ω)
    (hQ : ∀ (φ : ℝ) (P : Mat) (a' b' c' d' : ℝ),
      0 < b' → 0 < d' → (a' ≠ c' ∨ b' ≠ d') → P.det ≠ 0 →
      P⁻¹ * (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀) * P =
        spectralBlocks a' b' c' d' →
      ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T)
        (P⁻¹ * (-Real.sin φ • spectralBlocks a b c d + Real.cos φ • A₀) * P)) ≤ 0)
    (h0P : circleSimplePSD (spectralBlocks a b c d) A₀ Ω 0) :
    A₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A₀ := by
  let M₀ := spectralBlocks a b c d
  have hzero_done (φ : ℝ) (hdisc : charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0)
      (hP : circleSimplePSD M₀ A₀ Ω φ) (hN : circleSimpleNSD M₀ A₀ Ω φ) :
      A₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A₀ := by
    obtain ⟨m₁, m₂, f₁, f₂, hm₁, hm₂, hne_m, hf₁n, hf₂n, he₁, he₂, _⟩ :=
      simple_circle_exists_eigenpairs M₀ A₀ hdiv φ hdisc
    have hf₁ : f₁ ≠ 0 := by intro h; rw [h, norm_zero] at hf₁n; norm_num at hf₁n
    have hf₂ : f₂ ≠ 0 := by intro h; rw [h, norm_zero] at hf₂n; norm_num at hf₂n
    have hΩMφ : Ω * (Real.cos φ • M₀ + Real.sin φ • A₀) =
        (Real.cos φ • M₀ + Real.sin φ • A₀).transpose * Ω := by
      simp only [M₀, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
        Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
    have hΩAφ : Ω * (-Real.sin φ • M₀ + Real.cos φ • A₀) =
        (-Real.sin φ • M₀ + Real.cos φ • A₀).transpose * Ω := by
      simp only [M₀, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
        Matrix.add_mul, Matrix.smul_mul, hΩM₀, hΩA₀]
    have hS_symm : (Ω * (-Real.sin φ • M₀ + Real.cos φ • A₀)).IsSymm := by
      rw [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, ← hΩAφ]
    have hA0 := hermitian_zero_of_psd_nsd _ hS_symm f₁ f₂ fun α β =>
      le_antisymm (hN m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂ α β)
        (hP m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂ α β)
    have hiso := hForm_vanish_on_Wminus _ Ω m₁ m₂ f₁ f₂ hΩ hΩMφ hm₁ hm₂ hne_m he₁ he₂
    have he₁s : cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ star f₁ = star m₁ • star f₁ := by
      rw [cMat_mulVec_star, he₁, star_smul]
    have he₂s : cMat (Real.cos φ • M₀ + Real.sin φ • A₀) *ᵥ star f₂ = star m₂ • star f₂ := by
      rw [cMat_mulVec_star, he₂, star_smul]
    have hμ_inj : Function.Injective (![m₁, star m₂, star m₁, m₂] : Fin 4 → ℂ) := by
      intro i j hij
      have h1 : m₁ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      have h2 : m₂ ≠ star m₂ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      have h12' : m₁ ≠ star m₂ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      have h21' : m₂ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      have h12s : star m₁ ≠ star m₂ := fun h => hne_m (by simpa using congrArg star h)
      fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
        first | exact absurd hij hne_m | exact absurd hij.symm hne_m
              | exact absurd hij h1 | exact absurd hij.symm h1
              | exact absurd hij h2 | exact absurd hij.symm h2
              | exact absurd hij h12' | exact absurd hij.symm h12'
              | exact absurd hij h21' | exact absurd hij.symm h21'
              | exact absurd hij h12s | exact absurd hij.symm h12s
    have hli4 : LinearIndependent ℂ (![f₁, star f₂, star f₁, f₂] : Fin 4 → Fin 4 → ℂ) := by
      apply eigenvectors_four_linearIndependent (M := cMat (Real.cos φ • M₀ + Real.sin φ • A₀)) hμ_inj
      · intro k; fin_cases k <;> simp [hf₁, hf₂]
      · intro k; fin_cases k <;> simp [he₁, he₁s, he₂, he₂s]
    exact commutes_Cminus_of_isotropic_plane a b c d hb hd hne A₀ Ω hdiv hΩ hΩdet φ f₁ f₂ hli4
      (fun α₁ β₁ α₂ β₂ => (hiso α₁ β₁ α₂ β₂).1) (fun α₁ β₁ α₂ β₂ => (hiso α₁ β₁ α₂ β₂).2) hA0
  have hdisc0 : charpolyDiscMat (Real.cos 0 • M₀ + Real.sin 0 • A₀) ≠ 0 := by
    simpa [M₀] using (charpolyDiscMat_spectralBlocks_pos a b c d hb hd hne).ne'
  have hdisc_pi : charpolyDiscMat (Real.cos Real.pi • M₀ + Real.sin Real.pi • A₀) ≠ 0 := by
    have h1 : Real.cos Real.pi • M₀ + Real.sin Real.pi • A₀ = (-1 : ℝ) • M₀ := by simp
    rw [h1, charpolyDiscMat_smul]; norm_num
    exact (charpolyDiscMat_spectralBlocks_pos a b c d hb hd hne).ne'
  have hpiN : circleSimpleNSD M₀ A₀ Ω Real.pi := by
    intro m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂ α β
    have hconv (m : ℂ) (f : Fin 4 → ℂ)
        (he : cMat (Real.cos Real.pi • M₀ + Real.sin Real.pi • A₀) *ᵥ f = m • f) :
        cMat (Real.cos 0 • M₀ + Real.sin 0 • A₀) *ᵥ star f = (-star m) • star f := by
      have h1 : Real.cos Real.pi • M₀ + Real.sin Real.pi • A₀ = -M₀ := by simp
      have h2 : cMat (-M₀) = -cMat M₀ := by ext i j; simp [cMat]
      rw [h1, h2, Matrix.neg_mulVec] at he
      have h3 : cMat M₀ *ᵥ f = (-m) • f := by have := congrArg Neg.neg he; simpa using this
      have h4 := congrArg star h3
      rw [← cMat_mulVec_star, star_smul] at h4
      simpa using h4
    have h0 := h0P (-star m₁) (-star m₂) (star f₁) (star f₂)
      (by simp; linarith) (by simp; linarith)
      (fun h => hne_m (by simpa using congrArg star (neg_inj.mp h)))
      (by simpa using hf₁) (by simpa using hf₂) (hconv m₁ f₁ he₁) (hconv m₂ f₂ he₂) (star α) (star β)
    have hA_pi : Ω * (-Real.sin Real.pi • M₀ + Real.cos Real.pi • A₀) =
        -(Ω * (-Real.sin 0 • M₀ + Real.cos 0 • A₀)) := by simp
    have hS0 : (Ω * (-Real.sin 0 • M₀ + Real.cos 0 • A₀)).IsSymm := by
      simp [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, hΩA₀]
    rw [hA_pi, hForm_neg, Complex.neg_re]
    rw [← hForm_star _ hS0] at h0
    simpa [star_add, star_smul] using neg_nonpos.mpr h0
  let Sbad : Set ℝ := {φ : ℝ | φ ∈ Set.Ioo (0 : ℝ) Real.pi ∧
    charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) = 0}
  have hSfin : Sbad.Finite := finite_nonsimple_circle a b c d hb hd hne A₀
  by_cases hsimple_zero : ∃ φ ∈ Set.Icc (0 : ℝ) Real.pi,
      charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0 ∧
      circleSimplePSD M₀ A₀ Ω φ ∧ circleSimpleNSD M₀ A₀ Ω φ
  · obtain ⟨φ, _, hdisc, hP, hN⟩ := hsimple_zero
    exact hzero_done φ hdisc hP hN
  · push Not at hsimple_zero
    have hpi_notP : ¬ circleSimplePSD M₀ A₀ Ω Real.pi := fun hP =>
      hsimple_zero Real.pi ⟨Real.pi_pos.le, le_rfl⟩ hdisc_pi hP hpiN
    let Eset : Set ℝ := {t ∈ Set.Icc (0 : ℝ) Real.pi |
      ∀ φ ∈ Set.Icc (0 : ℝ) t,
        charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0 →
        circleSimplePSD M₀ A₀ Ω φ}
    have h0E : 0 ∈ Eset := ⟨⟨le_rfl, Real.pi_pos.le⟩, fun φ hφ _ => by
      have : φ = 0 := le_antisymm hφ.2 hφ.1; rwa [this]⟩
    have hE_bdd : BddAbove Eset := ⟨Real.pi, fun t ht => ht.1.2⟩
    let φ₀ := sSup Eset
    have hφ₀_ge : 0 ≤ φ₀ := le_csSup hE_bdd h0E
    have hφ₀_le : φ₀ ≤ Real.pi := csSup_le ⟨0, h0E⟩ (fun t ht => ht.1.2)
    have hex_ε : ∃ ε : ℝ, 0 < ε ∧
        (∀ φ ∈ Set.Ioo (φ₀ - ε) φ₀, φ ∈ Set.Icc (0 : ℝ) Real.pi →
          charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0) ∧
        (∀ φ ∈ Set.Ioo φ₀ (φ₀ + ε), φ ∈ Set.Icc (0 : ℝ) Real.pi →
          charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0) := by
      let Sfin : Finset ℝ := hSfin.toFinset.erase φ₀
      by_cases hemp : Sfin.Nonempty
      · let δ := Sfin.inf' hemp (fun x => |x - φ₀|)
        have hδ_pos : 0 < δ := by
          rw [Finset.lt_inf'_iff]; intro x hx
          exact abs_pos.mpr (sub_ne_zero.mpr (Finset.mem_erase.mp hx).1)
        refine ⟨δ, hδ_pos, ?_, ?_⟩
        · intro φ hφ hIcc h0
          have hmem : φ ∈ Sfin := by
            rw [Finset.mem_erase]
            refine ⟨hφ.2.ne, hSfin.mem_toFinset.mpr ⟨⟨?_, ?_⟩, h0⟩⟩
            · exact lt_of_le_of_ne hIcc.1 (fun he => by rw [← he] at h0; exact hdisc0 h0)
            · exact lt_of_le_of_ne hIcc.2 (fun he => by rw [he] at h0; exact hdisc_pi h0)
          have hle := Finset.inf'_le (f := fun x => |x - φ₀|) hmem
          have habs : |φ - φ₀| < δ := by rw [abs_of_neg (by linarith [hφ.2])]; linarith [hφ.1]
          linarith
        · intro φ hφ hIcc h0
          have hmem : φ ∈ Sfin := by
            rw [Finset.mem_erase]
            refine ⟨hφ.1.ne', hSfin.mem_toFinset.mpr ⟨⟨?_, ?_⟩, h0⟩⟩
            · exact lt_of_le_of_ne hIcc.1 (fun he => by rw [← he] at h0; exact hdisc0 h0)
            · exact lt_of_le_of_ne hIcc.2 (fun he => by rw [he] at h0; exact hdisc_pi h0)
          have hle := Finset.inf'_le (f := fun x => |x - φ₀|) hmem
          have habs : |φ - φ₀| < δ := by rw [abs_of_pos (by linarith [hφ.1])]; linarith [hφ.2]
          linarith
      · refine ⟨1, one_pos, ?_, ?_⟩
        · intro φ hφ hIcc h0
          exact hemp ⟨φ, Finset.mem_erase.mpr ⟨hφ.2.ne, hSfin.mem_toFinset.mpr ⟨⟨
            lt_of_le_of_ne hIcc.1 (fun he => by rw [← he] at h0; exact hdisc0 h0),
            lt_of_le_of_ne hIcc.2 (fun he => by rw [he] at h0; exact hdisc_pi h0)⟩, h0⟩⟩⟩
        · intro φ hφ hIcc h0
          exact hemp ⟨φ, Finset.mem_erase.mpr ⟨hφ.1.ne', hSfin.mem_toFinset.mpr ⟨⟨
            lt_of_le_of_ne hIcc.1 (fun he => by rw [← he] at h0; exact hdisc0 h0),
            lt_of_le_of_ne hIcc.2 (fun he => by rw [he] at h0; exact hdisc_pi h0)⟩, h0⟩⟩⟩
    obtain ⟨ε₀, hε₀_pos, hsimp_L0, hsimp_R0⟩ := hex_ε
    have hdisc_φ₀ : charpolyDiscMat (Real.cos φ₀ • M₀ + Real.sin φ₀ • A₀) = 0 := by
      by_contra hne0
      let I := Set.Ioo (φ₀ - ε₀) (φ₀ + ε₀) ∩ Set.Icc (0 : ℝ) Real.pi
      have hI_conn : IsPreconnected I := (convex_Ioo _ _).inter (convex_Icc _ _) |>.isPreconnected
      have hI_simp : ∀ φ ∈ I, charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0 := by
        intro φ hφ
        rcases lt_trichotomy φ φ₀ with hlt | rfl | hgt
        · exact hsimp_L0 φ ⟨hφ.1.1, hlt⟩ hφ.2
        · exact hne0
        · exact hsimp_R0 φ ⟨hgt, hφ.1.2⟩ hφ.2
      rcases sign_constant_on_simple_interval M₀ A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ I hI_conn hI_simp with
        ⟨φ, hφ, hP, hN⟩ | hIP | hIN
      · exact hsimple_zero φ hφ.2 (hI_simp φ hφ) hP hN
      · by_cases hpi_eq : φ₀ = Real.pi
        · exact hpi_notP (hIP Real.pi ⟨⟨by linarith, by linarith⟩, ⟨Real.pi_pos.le, le_rfl⟩⟩)
        · have hlt_pi : φ₀ < Real.pi := lt_of_le_of_ne hφ₀_le hpi_eq
          let t₁ := min Real.pi (φ₀ + ε₀ / 2)
          have ht₁_gt : φ₀ < t₁ := lt_min hlt_pi (by linarith)
          have ht₁_E : t₁ ∈ Eset := by
            refine ⟨⟨by linarith, min_le_left _ _⟩, fun φ hφ hdisc => ?_⟩
            by_cases hle : φ < φ₀
            · obtain ⟨t, htE, hlt_t⟩ := exists_lt_of_lt_csSup ⟨0, h0E⟩ hle
              exact htE.2 φ ⟨hφ.1, hlt_t.le⟩ hdisc
            · exact hIP φ ⟨⟨by linarith, by linarith [hφ.2, min_le_right Real.pi (φ₀ + ε₀ / 2)]⟩,
                ⟨hφ.1, hφ.2.trans (min_le_left _ _)⟩⟩
          linarith [le_csSup hE_bdd ht₁_E]
      · by_cases h0_eq : φ₀ = 0
        · exact hsimple_zero 0 ⟨le_rfl, Real.pi_pos.le⟩ hdisc0 h0P
            (hIN 0 ⟨⟨by linarith, by linarith⟩, ⟨le_rfl, Real.pi_pos.le⟩⟩)
        · have hpos_φ₀ : 0 < φ₀ := lt_of_le_of_ne hφ₀_ge (Ne.symm h0_eq)
          let t₀ := max 0 (φ₀ - ε₀ / 2)
          have ht₀_lt : t₀ < φ₀ := max_lt hpos_φ₀ (by linarith)
          obtain ⟨t, htE, hlt_t⟩ := exists_lt_of_lt_csSup ⟨0, h0E⟩ ht₀_lt
          have ht_in_I : t ∈ I := ⟨⟨by linarith [le_max_right (0 : ℝ) (φ₀ - ε₀ / 2)],
            by linarith [le_csSup hE_bdd htE]⟩, htE.1⟩
          exact hsimple_zero t htE.1 (hI_simp t ht_in_I)
            (htE.2 t ⟨htE.1.1, le_rfl⟩ (hI_simp t ht_in_I)) (hIN t ht_in_I)
    have hφ₀_pos : 0 < φ₀ := lt_of_le_of_ne hφ₀_ge (fun h => hdisc0 (by rw [← h] at hdisc_φ₀; exact hdisc_φ₀))
    have hφ₀_lt : φ₀ < Real.pi := lt_of_le_of_ne hφ₀_le (fun h => hdisc_pi (by rw [h] at hdisc_φ₀; exact hdisc_φ₀))
    let ε := min ε₀ (min φ₀ (Real.pi - φ₀))
    have hε_pos : 0 < ε := lt_min hε₀_pos (lt_min hφ₀_pos (by linarith))
    have hL_Icc (φ : ℝ) (hφ : φ ∈ Set.Ioo (φ₀ - ε) φ₀) : φ ∈ Set.Icc (0 : ℝ) Real.pi :=
      ⟨by linarith [hφ.1, min_le_right ε₀ (min φ₀ (Real.pi - φ₀)), min_le_left φ₀ (Real.pi - φ₀)],
       by linarith [hφ.2]⟩
    have hR_Icc (φ : ℝ) (hφ : φ ∈ Set.Ioo φ₀ (φ₀ + ε)) : φ ∈ Set.Icc (0 : ℝ) Real.pi :=
      ⟨by linarith [hφ.1],
       by linarith [hφ.2, min_le_right ε₀ (min φ₀ (Real.pi - φ₀)), min_le_right φ₀ (Real.pi - φ₀)]⟩
    have hL_simp (φ : ℝ) (hφ : φ ∈ Set.Ioo (φ₀ - ε) φ₀) :
        charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0 :=
      hsimp_L0 φ ⟨by linarith [hφ.1, min_le_left ε₀ (min φ₀ (Real.pi - φ₀))], hφ.2⟩ (hL_Icc φ hφ)
    have hR_simp (φ : ℝ) (hφ : φ ∈ Set.Ioo φ₀ (φ₀ + ε)) :
        charpolyDiscMat (Real.cos φ • M₀ + Real.sin φ • A₀) ≠ 0 :=
      hsimp_R0 φ ⟨hφ.1, by linarith [hφ.2, min_le_left ε₀ (min φ₀ (Real.pi - φ₀))]⟩ (hR_Icc φ hφ)
    have hL_PSD : ∀ φ ∈ Set.Ioo (φ₀ - ε) φ₀, circleSimplePSD M₀ A₀ Ω φ := by
      intro φ hφ
      obtain ⟨t, htE, hlt_t⟩ := exists_lt_of_lt_csSup ⟨0, h0E⟩ hφ.2
      exact htE.2 φ ⟨(hL_Icc φ hφ).1, hlt_t.le⟩ (hL_simp φ hφ)
    have hR_NSD : ∀ φ ∈ Set.Ioo φ₀ (φ₀ + ε), circleSimpleNSD M₀ A₀ Ω φ := by
      rcases sign_constant_on_simple_interval M₀ A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ
          (Set.Ioo φ₀ (φ₀ + ε)) isPreconnected_Ioo hR_simp with
        ⟨φ, hφ, hP, hN⟩ | hRP | hRN
      · exact absurd hN (hsimple_zero φ (hR_Icc φ hφ) (hR_simp φ hφ) hP)
      · exfalso
        let t₁ := φ₀ + ε / 2
        have ht₁_E : t₁ ∈ Eset := by
          refine ⟨⟨by dsimp only [t₁]; linarith,
              by have h := (hR_Icc t₁ ⟨by dsimp only [t₁]; linarith, by dsimp only [t₁]; linarith⟩).2
                 dsimp only [t₁] at h ⊢; linarith⟩,
            fun φ hφ hdisc => ?_⟩
          rcases lt_trichotomy φ φ₀ with hlt | rfl | hgt
          · obtain ⟨t, htE, hlt_t⟩ := exists_lt_of_lt_csSup ⟨0, h0E⟩ hlt
            exact htE.2 φ ⟨hφ.1, hlt_t.le⟩ hdisc
          · exact absurd hdisc_φ₀ hdisc
          · exact hRP φ ⟨hgt, by dsimp only [t₁] at hφ; linarith [hφ.2]⟩
        have hle := le_csSup hE_bdd ht₁_E
        dsimp only [t₁] at hle; linarith
      · exact hRN
    exact cross_sign_flip_point_PN a b c d hb hd hne A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀
      φ₀ ε hε_pos hL_simp hR_simp hdisc_φ₀ hL_PSD hR_NSD

/-- **R34 Lemma 7 (Triple Lemma)**: if `⟨1, M₀, A₀⟩` is a 3D real division space with simple
`M₀ = spectralBlocks a b c d` (`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`) and `Q^{M(φ)}_{A(φ)} ≤ 0`
at every simple slice `M(φ) = cos φ • M₀ + sin φ • A₀`, then `A₀` commutes with
`C_-(M₀) = spectralBlocks 0 1 0 (-1)`. -/
public theorem triple_commutes_with_Cminus
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A₀ : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A₀)
    (hQ : ∀ (φ : ℝ) (P : Mat) (a' b' c' d' : ℝ),
      0 < b' → 0 < d' → (a' ≠ c' ∨ b' ≠ d') → P.det ≠ 0 →
      P⁻¹ * (Real.cos φ • spectralBlocks a b c d + Real.sin φ • A₀) * P =
        spectralBlocks a' b' c' d' →
      ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T)
        (P⁻¹ * (-Real.sin φ • spectralBlocks a b c d + Real.cos φ • A₀) * P)) ≤ 0) :
    A₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A₀ := by
  let M₀ := spectralBlocks a b c d
  have hQ0 : ∀ X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T) A₀) ≤ 0 := by
    have h := hQ 0 1 a b c d hb hd hne (by simp) (by simp)
    simpa using h
  obtain ⟨hc12, hc21⟩ := division_crossBlocks_det_neg a b c d hb hd A₀ hdiv
  obtain ⟨X₀, Y₀, Z₀, T₀, hXY, hZT, hS0⟩ :=
    exists_common_symmetrizer_of_pfaffian_nonpos A₀ (by unfold betaVal; linarith)
      (by unfold deltaVal; linarith) hQ0
  let Ω := quadricOmega X₀ Y₀ Z₀ T₀
  have hΩ : Ω.IsSymm := (quadricOmega_symmetrizes a b c d X₀ Y₀ Z₀ T₀).1
  have hΩM₀ : Ω * M₀ = M₀.transpose * Ω := (quadricOmega_symmetrizes a b c d X₀ Y₀ Z₀ T₀).2
  have hΩA₀ : Ω * A₀ = A₀.transpose * Ω := sub_eq_zero.mp hS0
  have hΩdet : Ω.det ≠ 0 := by rw [quadricOmega_det]; exact (mul_pos hXY hZT).ne'
  have hdisc0 : charpolyDiscMat (Real.cos 0 • M₀ + Real.sin 0 • A₀) ≠ 0 := by
    simpa [M₀] using (charpolyDiscMat_spectralBlocks_pos a b c d hb hd hne).ne'
  rcases circleSimple_psd_or_nsd M₀ A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ 0 hdisc0 with h0P | h0N
  · exact triple_commutes_with_Cminus_of_psd0 a b c d hb hd hne A₀ Ω hdiv hΩ hΩdet hΩM₀ hΩA₀ hQ h0P
  · have hΩ' : (-Ω).IsSymm := by simp [Matrix.IsSymm, hΩ.eq]
    have hΩ'det : (-Ω).det ≠ 0 := by
      rw [Matrix.det_neg, Fintype.card_fin]; norm_num; exact hΩdet
    have hΩ'M₀ : (-Ω) * M₀ = M₀.transpose * (-Ω) := by simp [hΩM₀]
    have hΩ'A₀ : (-Ω) * A₀ = A₀.transpose * (-Ω) := by simp [hΩA₀]
    have h0P' : circleSimplePSD M₀ A₀ (-Ω) 0 := by
      intro m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂ α β
      rw [Matrix.neg_mul, hForm_neg, Complex.neg_re]
      exact neg_nonneg.mpr (h0N m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂ α β)
    exact triple_commutes_with_Cminus_of_psd0 a b c d hb hd hne A₀ (-Ω) hdiv hΩ' hΩ'det hΩ'M₀ hΩ'A₀ hQ h0P'

end Maxrank444.Real.Div443
