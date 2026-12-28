module

public import Maxrank444.Real.FourSliceRealAbsorptionFinal
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.Tactic

/-!
Exact R53 witnesses and elementary real-root certificates.
The conventions are those of `FourSliceRealAbsorptionFinal`.
-/

@[expose] public section
noncomputable section
set_option maxRecDepth 2000
namespace Maxrank444.Real
open Matrix Polynomial Filter Set
open scoped Topology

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

private theorem depressed_cubic_atTop (P Q : ℝ) :
    Tendsto (fun t : ℝ => t^3 + P*t + Q) atTop atTop := by
  let p : ℝ[X] := X^3 + C P * X + C Q
  have hd : p.degree = 3 := by dsimp [p]; compute_degree <;> norm_num
  have hl : p.leadingCoeff = 1 := by
    rw [← coeff_natDegree, natDegree_eq_of_degree_eq_some hd]
    simp [p]
  simpa [p] using p.tendsto_atTop_of_leadingCoeff_nonneg
    (by rw [hd]; norm_num) (by rw [hl]; norm_num)

private theorem depressed_cubic_roots (P Q : ℝ) (h : 4*P^3 + 27*Q^2 < 0) :
    ∃ x y z : ℝ, x < y ∧ y < z ∧
      x^3 + P*x + Q = 0 ∧ y^3 + P*y + Q = 0 ∧ z^3 + P*z + Q = 0 := by
  have hP : P < 0 := by
    by_contra! hn
    have := pow_nonneg hn 3
    nlinarith [sq_nonneg Q]
  let s := Real.sqrt (-P/3)
  have hs : 0 < s := Real.sqrt_pos.mpr (by linarith)
  have hs2 : s^2 = -P/3 := Real.sq_sqrt (by linarith)
  let f := fun t : ℝ => t^3 + P*t + Q
  have hprod : f (-s) * f s < 0 := by
    have he : f (-s) * f s = (4*P^3 + 27*Q^2)/27 := by
      have hPs : P = -3*s^2 := by linarith
      dsimp [f]
      rw [hPs]
      ring
    rw [he]
    linarith
  have horder : f s < f (-s) := by dsimp [f]; nlinarith
  have hl : 0 < f (-s) := by
    rcases mul_neg_iff.mp hprod with hh | hh
    · exact hh.1
    · linarith
  have hr : f s < 0 := by
    rcases mul_neg_iff.mp hprod with hh | hh
    · exact hh.2
    · linarith
  obtain ⟨R, hR, hRs⟩ := (((depressed_cubic_atTop P Q).eventually_gt_atTop 0).and
    (eventually_gt_atTop s)).exists
  obtain ⟨L, hL, hLs⟩ := (((depressed_cubic_atTop P (-Q)).eventually_gt_atTop 0).and
    (eventually_gt_atTop s)).exists
  have hleft : f (-L) < 0 := by dsimp [f]; nlinarith
  have hc : Continuous f := by dsimp [f]; fun_prop
  obtain ⟨x, _, hx, hfx⟩ := root_between hc (show -L < -s by linarith)
    (mul_neg_of_neg_of_pos hleft hl)
  obtain ⟨y, hy, hy', hfy⟩ := root_between hc (show -s < s by linarith)
    (mul_neg_of_pos_of_neg hl hr)
  obtain ⟨z, hz, _, hfz⟩ := root_between hc hRs (mul_neg_of_neg_of_pos hr hR)
  exact ⟨x, y, z, hx.trans hy, hy'.trans hz, hfx, hfy, hfz⟩

/-- A positive discriminant gives three strictly ordered real roots. -/
public theorem real_cubic_three_distinct_roots_of_disc_pos (b c d : ℝ)
    (hdisc : 0 < b^2*c^2 - 4*c^3 - 4*b^3*d - 27*d^2 + 18*b*c*d) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      r₀^3 + b*r₀^2 + c*r₀ + d = 0 ∧
      r₁^3 + b*r₁^2 + c*r₁ + d = 0 ∧
      r₂^3 + b*r₂^2 + c*r₂ + d = 0 := by
  let P := c - b^2/3
  let Q := 2*b^3/27 - b*c/3 + d
  have h : 4*P^3 + 27*Q^2 < 0 := by
    have he : 4*P^3 + 27*Q^2 =
        -(b^2*c^2 - 4*c^3 - 4*b^3*d - 27*d^2 + 18*b*c*d) := by dsimp [P, Q]; ring
    rw [he]; linarith
  obtain ⟨x, y, z, hxy, hyz, hx, hy, hz⟩ := depressed_cubic_roots P Q h
  have shift (t : ℝ) :
      (t-b/3)^3 + b*(t-b/3)^2 + c*(t-b/3) + d = t^3 + P*t + Q := by
    dsimp [P, Q]; ring
  exact ⟨x-b/3, y-b/3, z-b/3, by linarith, by linarith,
    by rw [shift, hx], by rw [shift, hy], by rw [shift, hz]⟩


/-- The fixed second slice in R53, with `J = !![0,-1;1,0]`. -/
public def branchIVX : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0]

/-- The real generator of Branch IV. -/
public def branchIVM (w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,w^2-1/16,-w/2; 0,0,-w/2,1/16-w^2;
     1,0,0,1/2; 0,-1,1/2,0]

/-- The imaginary generator of Branch IV. -/
public def branchIVZ (w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,w/2,w^2-1/16; 0,0,w^2-1/16,-w/2;
     0,1,-1/2,0; 1,0,0,1/2]

/-- Branch IV in the slice order `(I,X,M,Z)`. -/
public def branchIVTensor (w : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, branchIVX, branchIVM w, branchIVZ w]

private def reflectionS : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![1,-1,-1,1]

private theorem branchIV_conjugation (w : ℝ) :
    (fun i => reflectionS * branchIVTensor w i * reflectionS) =
      (fun i => ![1,-branchIVX,-branchIVM (-w),branchIVZ (-w)] i) := by
  ext i j k
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [reflectionS, branchIVTensor, branchIVX, branchIVM, branchIVZ,
      Matrix.diagonal_mul, Matrix.mul_diagonal] <;> ring

private theorem branchIV_reflect_forward (w : ℝ) (h : HasRankLe (branchIVTensor w) 8) :
    HasRankLe (branchIVTensor (-w)) 8 := by
  have hh := hasRankLe_mul_right reflectionS (hasRankLe_mul_left reflectionS h)
  rw [branchIV_conjugation] at hh
  convert hasRankLe_slice_map (diagonal ![1,-1,-1,1] : Matrix (Fin 4) (Fin 4) ℝ) hh using 1
  ext i j k
  fin_cases i <;>
    simp [branchIVTensor, Fin.sum_univ_four, Matrix.diagonal_apply]

/-- Reflection by `diag(1,-1,-1,1)` preserves the Branch IV rank bound. -/
public theorem branchIV_reflection (w : ℝ) :
    HasRankLe (branchIVTensor (-w)) 8 ↔ HasRankLe (branchIVTensor w) 8 := by
  constructor
  · intro h
    simpa using branchIV_reflect_forward (-w) h
  · exact branchIV_reflect_forward w


/-- The universal upper triangular generator in R53 §4. -/
public def triangularM (a b : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,0,a; 0,-1,b,0; 0,0,-1,0; 0,0,0,1]

/-- The second triangular generator, allowing all three free real parameters. -/
public def triangularA (c d e : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,c,d; 1,0,e,c; 0,0,0,-1; 0,0,1,0]

public def triangularOmega : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,-1; 0,0,-1,0; 0,-1,0,0; -1,0,0,1]

public def triangularU : Fin 4 → ℝ := ![0,0,1,1]
public def triangularV : Fin 4 → ℝ := ![-1,0,0,0]
public def triangularK : Fin 4 → ℝ := ![0,1,0,0]

private theorem triangular_symmetrizes (a b : ℝ) :
    (triangularM a b).transpose * triangularOmega = triangularOmega * triangularM a b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [triangularM, triangularOmega, Matrix.mul_apply, Fin.sum_univ_four]

private theorem triangular_skew (c d e : ℝ) :
    triangularOmega * triangularA c d e - (triangularA c d e).transpose * triangularOmega =
      !![0,0,0,0; 0,0,0,0; 0,0,0,-1; 0,0,1,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [triangularA, triangularOmega, Matrix.mul_apply, Fin.sum_univ_four]

private theorem triangular_transverse (D : Matrix (Fin 4) (Fin 4) ℝ) :
    triangularK ⬝ᵥ ((triangularOmega * D - D.transpose * triangularOmega) *ᵥ triangularV) =
      D 2 0 - D 3 1 := by
  simp [triangularK, triangularV, triangularOmega, Matrix.mulVec, Matrix.mul_apply,
    dotProduct, Matrix.vecMul, Fin.sum_univ_four]
  ring

/-- Denominator of the universal rational feedback scale. -/
public def rationalScaleDenom (s z₁ z₂ z₃ : ℝ) : ℝ :=
  3 + s^2 + 2*((1+z₁^2)+(1+z₂^2)+(1+z₃^2))

private theorem abs_le_one_add_square (x : ℝ) : |x| ≤ 1+x^2 := by
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg (x-1), sq_nonneg (x+1)]

/-- The exact rational scale from R53 controls both the quartic and the cubic. -/
public theorem rational_absorption_scale_bounds (s z₁ z₂ z₃ : ℝ) :
    let E := rationalScaleDenom s z₁ z₂ z₃
    let h := (1/E)^2
    0 < 1/E ∧ 0 < h ∧ h < 1 ∧ h*s < 1 ∧
      0 < 1+z₁*h+z₂*h^2+z₃*h^3 := by
  let B := (1+z₁^2)+(1+z₂^2)+(1+z₃^2)
  let E := rationalScaleDenom s z₁ z₂ z₃
  have hB : 0 < B := by dsimp [B]; positivity
  have hE : 3 ≤ E := by
    dsimp [E, rationalScaleDenom]
    nlinarith [sq_nonneg s, sq_nonneg z₁, sq_nonneg z₂, sq_nonneg z₃]
  have hEpos : 0 < E := by linarith
  have hEn : E ≠ 0 := ne_of_gt hEpos
  have hEsq : E ≤ E^2 := by nlinarith
  have hEB : 2*B < E := by dsimp [E, rationalScaleDenom, B]; nlinarith [sq_nonneg s]
  have hsE : s < E := by
    have hs := (le_abs_self s).trans (abs_le_one_add_square s)
    dsimp [E, rationalScaleDenom]
    nlinarith [sq_nonneg z₁, sq_nonneg z₂, sq_nonneg z₃]
  let h := (1/E)^2
  have hh : 0 < h := by dsimp [h]; positivity
  have hhE : h*E^2 = 1 := by dsimp [h]; field_simp
  have hh1 : h < 1 := by nlinarith [sq_nonneg (E-1)]
  have hhs : h*s < 1 := by nlinarith [mul_pos hh (sub_pos.mpr hsE)]
  have hhB : h*B < 1/2 := by nlinarith [mul_pos hh (sub_pos.mpr hEB)]
  have hh2 : 0 ≤ h^2 ∧ h^2 ≤ h := ⟨sq_nonneg h, by nlinarith⟩
  have hh3 : 0 ≤ h^3 ∧ h^3 ≤ h :=
    ⟨pow_nonneg hh.le 3, by nlinarith [mul_nonneg hh.le (sub_nonneg.mpr hh2.2)]⟩
  have bound (z t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ h) :
      -(1+z^2)*h ≤ z*t := by
    have hz := (abs_le.mp (abs_le_one_add_square z)).1
    have hzt := mul_le_mul_of_nonneg_right hz ht
    have hth := mul_le_mul_of_nonneg_left ht' (show 0 ≤ 1+z^2 by positivity)
    nlinarith
  have h₁ := bound z₁ h hh.le le_rfl
  have h₂ := bound z₂ (h^2) hh2.1 hh2.2
  have h₃ := bound z₃ (h^3) hh3.1 hh3.2
  have hg : 0 < 1+z₁*h+z₂*h^2+z₃*h^3 := by dsimp [B] at hhB; nlinarith
  exact ⟨one_div_pos.mpr hEpos, hh, hh1, hhs, hg⟩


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

/-- Feedback matrix before substituting the rational scale. -/
public def triangularFeedback (a b h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  triangularM a b - h • vecMulVec triangularU (triangularOmega *ᵥ triangularU)

private theorem triangular_feedback_matrix (a b h : ℝ) :
    triangularFeedback a b h =
      !![1,0,0,a; 0,-1,b,0; h,h,-1,-h; h,h,0,1-h] := by
  ext i j
  change triangularM a b i j - h * (triangularU i *
    (triangularOmega *ᵥ triangularU) j) = _
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;>
    norm_num [triangularM, triangularU, triangularOmega]

/-- The exact quartic evaluation for the triangular witness. -/
public theorem triangular_feedback_charpoly_eval (a b h x : ℝ) :
    (triangularFeedback a b h).charpoly.eval x =
      (x^2-1)^2+h*((x-1)*(x+1)^2-a*(x+1)^2-b*(x-1)^2) := by
  rw [triangular_feedback_matrix, Matrix.eval_charpoly]
  norm_num [
    Matrix.scalar_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove,
    Matrix.vecMulVec_apply]
  ring

/-- Four real simple eigenvalues follow from the three finite sign tests. -/
public theorem triangular_feedback_four_roots (a b h : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hh : 0 < h) (hsmall : h*(a+b+1) < 1) :
    ∃ μ : Fin 4 → ℝ, Function.Injective μ ∧
      ∀ i, (triangularFeedback a b h).charpoly.eval (μ i) = 0 := by
  obtain ⟨μ, hμ, hr⟩ := quartic_four_roots h (-2+h*(1-a-b))
    (h*(-1-2*a+2*b)) (1-h*(a+b+1)) 1 (by norm_num)
    (by nlinarith [mul_pos hb hh]) (by linarith) (by nlinarith [mul_pos ha hh])
  refine ⟨μ, hμ, fun i => ?_⟩
  rw [triangular_feedback_charpoly_eval]
  nlinarith only [hr i]


/-- Discriminant of the monic cubic with the displayed three coefficients. -/
public def cubicDisc (b c d : ℝ) : ℝ :=
  b^2*c^2-4*c^3-4*b^3*d-27*d^2+18*b*c*d

/-- Compact coefficient-extraction form of R53's normalized discriminant. -/
public def feedbackCubicZ (b A B C D : ℝ) : Fin 3 → ℝ :=
  let L := -1/b
  let k := b^3/4
  ![k*(A^2*L^2-12*L^2*B-27*C^2+18*A*L*C),
    k*(2*A^2*L*B-12*L*B^2-4*A^3*C-54*C*D+18*A*(L*D+B*C)),
    k*(A^2*B^2-4*B^3-4*A^3*D-27*D^2+18*A*B*D)]

/-- The leading normalized coefficient is exactly `4/b^3`. -/
public theorem feedback_cubic_discriminant_identity (b A B C D h : ℝ) (hb : b ≠ 0) :
    cubicDisc (A*h) (-h/b+B*h^2) (C*h^2+D*h^3) =
      h^3*(4/b^3)*(1+feedbackCubicZ b A B C D 0*h+
        feedbackCubicZ b A B C D 1*h^2+feedbackCubicZ b A B C D 2*h^3) := by
  dsimp [cubicDisc, feedbackCubicZ]
  field_simp [hb]
  ring

/-- The rational scale makes every cubic of the triangular feedback form split simply. -/
public theorem feedback_cubic_rational_scale_roots (b A B C D s : ℝ) (hb : 0 < b) :
    let z := feedbackCubicZ b A B C D
    let h := (1/rationalScaleDenom s (z 0) (z 1) (z 2))^2
    h*s < 1 ∧ ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      r₀^3+(A*h)*r₀^2+(-h/b+B*h^2)*r₀+(C*h^2+D*h^3) = 0 ∧
      r₁^3+(A*h)*r₁^2+(-h/b+B*h^2)*r₁+(C*h^2+D*h^3) = 0 ∧
      r₂^3+(A*h)*r₂^2+(-h/b+B*h^2)*r₂+(C*h^2+D*h^3) = 0 := by
  let z := feedbackCubicZ b A B C D
  let h := (1/rationalScaleDenom s (z 0) (z 1) (z 2))^2
  obtain ⟨_, hh, _, hs, hz⟩ := rational_absorption_scale_bounds s (z 0) (z 1) (z 2)
  have hd : 0 < cubicDisc (A*h) (-h/b+B*h^2) (C*h^2+D*h^3) := by
    rw [feedback_cubic_discriminant_identity b A B C D h hb.ne']
    exact mul_pos (mul_pos (pow_pos hh 3) (div_pos (by norm_num) (pow_pos hb 3))) hz
  exact ⟨hs, real_cubic_three_distinct_roots_of_disc_pos _ _ _ hd⟩


/-- The denominator-free symmetrizer on the nonnegative Branch IV chart. -/
public def branchIVOmega (w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,1,-1,1/2-2*w;
     1,-16*w,2*w-1/2,1-16*w^2;
     -1,2*w-1/2,(1-6*w)/4,-(16*w^2+7)/16;
     1/2-2*w,1-16*w^2,-(16*w^2+7)/16,(-64*w^3+2*w+1)/4]

/-- The unscaled normalized-kernel direction from R53 §3. -/
public def branchIVV (w : ℝ) : Fin 4 → ℝ := ![16*w^2-1,1-4*w,-16*w,0]

/-- The second skew-kernel direction from R53 §3. -/
public def branchIVK (w : ℝ) : Fin 4 → ℝ :=
  ![48*w^3-8*w^2-17*w,-(48*w^2-8*w+3)/2,-48*w^2+8*w-1,12*w+1]

/-- Symmetry and intertwining hold on the entire real parameter line. -/
public theorem branchIV_symmetrizer (w : ℝ) :
    (branchIVOmega w).transpose = branchIVOmega w ∧
      (branchIVM w).transpose * branchIVOmega w = branchIVOmega w * branchIVM w := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · ext i j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four]
    fin_cases i <;> fin_cases j <;>
      norm_num [branchIVOmega, branchIVM] <;> ring

/-- The symmetrizer determinant is a positive square with no exceptional chart. -/
public theorem branchIV_symmetrizer_det (w : ℝ) :
    (branchIVOmega w).det = (144*w^2+5)^2/256 := by
  norm_num [branchIVOmega, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- Both displayed vectors lie in the skew kernel for `X`. -/
public theorem branchIV_skew_kernel (w : ℝ) :
    (branchIVOmega w * branchIVX - branchIVX.transpose * branchIVOmega w) *ᵥ
      branchIVV w = 0 ∧
    (branchIVOmega w * branchIVX - branchIVX.transpose * branchIVOmega w) *ᵥ
      branchIVK w = 0 := by
  constructor <;> ext i <;>
    simp only [Matrix.mulVec, dotProduct, Matrix.sub_apply, Matrix.mul_apply,
      Matrix.transpose_apply, Fin.sum_univ_four] <;>
    fin_cases i <;> norm_num [branchIVOmega, branchIVX, branchIVV, branchIVK] <;> ring

/-- The exact transversality numerator has the R53 sign. -/
public theorem branchIV_transverse_numerator (w : ℝ) :
    branchIVK w ⬝ᵥ ((branchIVOmega w * branchIVZ w -
      (branchIVZ w).transpose * branchIVOmega w) *ᵥ branchIVV w) =
        (12*w+1)*(384*w^3-112*w^2+24*w+5)/4 := by
  simp only [Matrix.mulVec, dotProduct, Matrix.sub_apply, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_four]
  norm_num [branchIVOmega, branchIVZ, branchIVV, branchIVK]
  ring

/-- The transversality numerator is strictly positive on the chosen half-line. -/
public theorem branchIV_transverse_positive (w : ℝ) (hw : 0 ≤ w) :
    0 < 384*w^3-112*w^2+24*w+5 := by
  have he : 384*w^3-112*w^2+24*w+5 = w*(384*(w-7/48)^2+95/6)+5 := by ring
  rw [he]
  positivity



private def triangularKrylovU (a b h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, a, ((2 * a) + ((-1) * a * h)), ((3 * a) + (a * (h^2)) + (h * (a^2)) + ((-3) * a * h) + (a * b * h));
    0, b, (((-2) * b) + ((-1) * b * h)), ((3 * b) + (b * h) + (b * (h^2)) + (h * (b^2)) + (a * b * h));
    1, ((-1) + ((-1) * h)), (1 + (h^2) + (a * h) + (b * h)), ((-1) + (h^2) + ((-1) * h) + ((-1) * (h^3)) + (a * h) + ((-3) * b * h) + ((-2) * a * (h^2)) + ((-2) * b * (h^2)));
    1, (1 + ((-1) * h)), (1 + (h^2) + ((-2) * h) + (a * h) + (b * h)), (1 + ((-1) * (h^3)) + ((-3) * h) + (3 * (h^2)) + ((-1) * b * h) + ((-2) * a * (h^2)) + ((-2) * b * (h^2)) + (3 * a * h))]

private theorem triangular_krylov_U (a b h : ℝ) :
    Div443.realKrylov (triangularFeedback a b h) triangularU = triangularKrylovU a b h := by
  rw [triangular_feedback_matrix]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, triangularKrylovU, triangularU, pow_succ,
      Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four] <;> ring

private def triangularKrylovV (a b h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(-1), (-1), ((-1) + ((-1) * a * h)), ((-1) + (a * (h^2)) + ((-3) * a * h));
    0, 0, ((-1) * b * h), ((b * h) + (b * (h^2)));
    0, ((-1) * h), (h^2), ((h^2) + ((-1) * h) + ((-1) * (h^3)) + ((-1) * a * (h^2)) + ((-1) * b * (h^2)));
    0, ((-1) * h), ((h^2) + ((-2) * h)), (((-1) * (h^3)) + ((-3) * h) + (3 * (h^2)) + ((-1) * a * (h^2)) + ((-1) * b * (h^2)))]

private theorem triangular_krylov_V (a b h : ℝ) :
    Div443.realKrylov (triangularFeedback a b h) triangularV = triangularKrylovV a b h := by
  rw [triangular_feedback_matrix]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, triangularKrylovV, triangularV, pow_succ,
      Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four] <;> ring

/-- Both unscaled cyclicity determinants in the universal triangular witness. -/
public theorem triangular_krylov_determinants (a b h : ℝ) :
    (Div443.realKrylov (triangularFeedback a b h) triangularU).det = 16*a*b ∧
    (Div443.realKrylov (triangularFeedback a b h) triangularV).det = -4*b*h^3 := by
  rw [triangular_krylov_U, triangular_krylov_V]
  constructor <;>
    norm_num [triangularKrylovU, triangularKrylovV, Matrix.det_succ_row_zero,
      Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove] <;> ring



private def triangularKrylovInv (a b h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(((-3/4) * h) + ((-1/4) * (1 / (a^1))) + ((1/4) * h * (1 / (a^1))) + ((1/4) * b * h * (1 / (a^1)))), (((1/4) * (1 / (b^1))) + ((3/4) * h) + ((-1/4) * h * (1 / (b^1))) + ((-1/4) * a * h * (1 / (b^1)))), ((1/2) + ((-1/2) * h) + ((1/2) * b * h) + ((-1/2) * a * h)), ((1/2) + ((1/2) * h) + ((1/2) * a * h) + ((-1/2) * b * h));
    (((-1/4) * h) + ((-1/4) * (1 / (a^1))) + ((1/2) * h * (1 / (a^1))) + ((-1/4) * b * h * (1 / (a^1)))), (((-1/4) * h) + ((-1/4) * (1 / (b^1))) + ((-1/4) * a * h * (1 / (b^1)))), ((-3/4) + ((1/4) * h) + ((-1/4) * a * h) + ((-1/4) * b * h)), ((3/4) + ((-1/4) * h) + ((1/4) * a * h) + ((1/4) * b * h));
    (((1/4) * (1 / (a^1))) + ((1/4) * h * (1 / (a^1)))), (((-1/4) * (1 / (b^1))) + ((1/4) * h * (1 / (b^1)))), ((1/4) * h), ((-1/4) * h);
    ((1/4) * (1 / (a^1))), ((1/4) * (1 / (b^1))), (1/4), (-1/4)]

private theorem triangular_krylov_inv (a b h : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (Div443.realKrylov (triangularFeedback a b h) triangularU)⁻¹ =
      triangularKrylovInv a b h := by
  apply Matrix.inv_eq_left_inv
  rw [triangular_krylov_U]
  ext i j
  simp only [Matrix.mul_apply, Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;> norm_num [triangularKrylovInv, triangularKrylovU]
  all_goals field_simp [ha, hb]
  all_goals ring

private def triangularKrylovQ (a b h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, ((-1) * a * h), ((a * (h^2)) + ((-1) * a * h));
    (-1), 1, ((-1) + ((-1) * b * h)), (1 + (b * (h^2)) + (3 * b * h));
    0, ((-1) * h), ((h^2) + (2 * h)), (((-1) * (h^2)) + ((-1) * (h^3)) + ((-3) * h) + ((-1) * a * (h^2)) + ((-1) * b * (h^2)));
    0, ((-1) * h), (h^2), ((h^2) + ((-1) * h) + ((-1) * (h^3)) + ((-1) * a * (h^2)) + ((-1) * b * (h^2)))]

private theorem triangular_krylov_Q (a b h : ℝ) :
    Div443.realKrylov (triangularFeedback a b h) (![0,-1,0,0] : Fin 4 → ℝ) =
      triangularKrylovQ a b h := by
  rw [triangular_feedback_matrix]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, triangularKrylovQ, pow_succ,
      Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four] <;> ring

/-- The unscaled residual operator from the exact triangular certificate. -/
public def triangularResidualC (a b c d e h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, (h * (1 / (a^1))), ((-1) + ((-1/2) * e * h) + ((1/4) * a * h) + ((1/4) * b * h) + ((-1) * c * h * (1 / (a^1)))), (((-1/2) * c * h) + ((-1/4) * a * h) + ((1/4) * b * h) + ((-1) * d * h * (1 / (a^1))));
    0, 0, (1 + ((-1/2) * h) + ((1/2) * e * h) + ((-1/4) * a * h) + ((-1/4) * b * h)), (((1/2) * h) + ((1/2) * c * h) + ((-1/4) * b * h) + ((1/4) * a * h));
    0, (h * (1 / (b^1))), ((-1/2) * h), ((-1/2) * h);
    0, (h * (1 / (a^1))), (((-1/2) * h) + ((-1) * c * h * (1 / (a^1)))), (((1/2) * h) + ((-1) * d * h * (1 / (a^1))))]

set_option maxHeartbeats 1000000 in
/-- The stored residual is the actual Krylov residual with unscaled vectors. -/
public theorem triangular_residual_identity (a b c d e h : ℝ)
    (ha : a ≠ 0) (hb : b ≠ 0) :
    Div443.krylovOperator (triangularFeedback a b h) triangularU triangularV *
        triangularA c d e -
      Div443.krylovOperator (triangularFeedback a b h) triangularU
        (triangularA c d e *ᵥ triangularV) = triangularResidualC a b c d e h := by
  have hu : (Div443.realKrylov (triangularFeedback a b h) triangularU).det ≠ 0 := by
    rw [(triangular_krylov_determinants a b h).1]
    exact mul_ne_zero (mul_ne_zero (by norm_num) ha) hb
  have hAv : triangularA c d e *ᵥ triangularV = ![0,-1,0,0] := by
    ext i
    simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    fin_cases i <;> norm_num [triangularA, triangularV]
  rw [Div443.krylovOperator_eq_quotient _ _ _ hu,
    Div443.krylovOperator_eq_quotient _ _ _ hu, hAv,
    triangular_krylov_V, triangular_krylov_Q, triangular_krylov_inv a b h ha hb]
  ext i j
  simp only [Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_four]
  fin_cases i <;> fin_cases j <;>
    norm_num [triangularKrylovV, triangularKrylovQ, triangularKrylovInv,
      triangularA, triangularResidualC]
  all_goals field_simp [ha, hb]
  all_goals ring


/-- Coefficients of the residual cubic, in descending order after the monic term. -/
public def triangularResidualCoeffs (a b c d e h : ℝ) : Fin 3 → ℝ :=
  let U := (a-b)^2-2*a*e+2*a-4*b*c+2*b*d-2*b
  let V := 2*a+2*b-4*d
  let W := -2*a*b+a*(2*c+d+e)+b*(-2*c+d+e-2)+2*c^2+2*c-2*d*e+2*d
  ![d*h/a,-h/b+h^2*U/(4*a*b),h^2*V/(4*a*b)+h^3*W/(4*a*b)]

set_option maxHeartbeats 1000000 in
/-- Characteristic polynomial of the scaled residual, including its zero eigenvalue. -/
public theorem triangular_residual_charpoly (a b c d e h t : ℝ)
    (ha : a ≠ 0) (hb : b ≠ 0) :
    (t • triangularResidualC a b c d e h).charpoly =
      X * (X^3+C (t*triangularResidualCoeffs a b c d e h 0)*X^2+
        C (t^2*triangularResidualCoeffs a b c d e h 1)*X+
        C (t^3*triangularResidualCoeffs a b c d e h 2)) := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  simp only [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
    Fin.succAbove, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
  norm_num [triangularResidualC, triangularResidualCoeffs, Matrix.scalar_apply]
  field_simp [ha, hb]
  ring_nf
  simp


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

end Maxrank444.Real
