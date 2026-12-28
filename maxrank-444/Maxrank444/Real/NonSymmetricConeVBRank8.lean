module

public import Maxrank444.Real.ComplementaryRank2AndQuaternionRank8
public import Maxrank444.Real.FactorLemma4RRank8
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.Tactic

/-!
# Arbitrary quaternion models and nonsymmetric cones

Coordinates are `(1,i,j,k)`. The Hodge star uses the orientation `(0,1,2,3)`.
The cone vertex is `k`, and its mode-two parameter is `(p₁,p₂,-p₃)`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Set
set_option autoImplicit false

/-- The model with mode-two slices `B,R_i,R_j,R_k`. -/
def quatModelGeneral (B : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  quaternionModel B

/-- Left multiplication by a purely imaginary quaternion. -/
def leftQuat (p q r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-p,-q,-r; p,0,-r,q; q,r,0,-p; r,-q,p,0]

/-- Right multiplication by a purely imaginary quaternion. -/
def rightQuat (u v w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  u • quaternionRi + v • quaternionRj + w • quaternionRk

/-- Left imaginary multiplication is skew-symmetric. -/
theorem leftQuat_skew (p q r : ℝ) : (leftQuat p q r)ᵀ = -leftQuat p q r := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [leftQuat]

/-- Right imaginary multiplication also lies in `so(4)`. -/
theorem rightQuat_skew (u v w : ℝ) : (rightQuat u v w)ᵀ = -rightQuat u v w := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rightQuat, quaternionRi, quaternionRj, quaternionRk]

/-- The left and right imaginary quaternion spaces have trivial intersection. -/
theorem leftQuat_eq_rightQuat_iff_zero (p q r u v w : ℝ) :
    leftQuat p q r = rightQuat u v w ↔
      p = 0 ∧ q = 0 ∧ r = 0 ∧ u = 0 ∧ v = 0 ∧ w = 0 := by
  constructor
  · intro h
    have h01 := congrFun (congrFun h 0) 1
    have h02 := congrFun (congrFun h 0) 2
    have h03 := congrFun (congrFun h 0) 3
    have h23 := congrFun (congrFun h 2) 3
    have h13 := congrFun (congrFun h 1) 3
    have h12 := congrFun (congrFun h 1) 2
    simp [leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk] at *
    exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith,
      by linarith⟩
  · rintro ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk]

/-- Canonical six-coordinate skew matrix. -/
def skewFour (a b c d e f : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,a,b,c; -a,0,d,e; -b,-d,0,f; -c,-e,-f,0]

private theorem skewFour_repr (K : Matrix (Fin 4) (Fin 4) ℝ) (h : Kᵀ = -K) :
    K = skewFour (K 0 1) (K 0 2) (K 0 3) (K 1 2) (K 1 3) (K 2 3) := by
  have hh (i j : Fin 4) : K j i = -K i j := congrFun (congrFun h i) j
  ext i j
  fin_cases i <;> fin_cases j <;> simp [skewFour] <;> linarith [hh 0 0, hh 1 1,
    hh 2 2, hh 3 3, hh 0 1, hh 0 2, hh 0 3, hh 1 2, hh 1 3, hh 2 3]

/-- Every element of `so(4)` is the sum of left and right imaginary multiplication. -/
theorem skew_eq_rightQuat_add_leftQuat (K : Matrix (Fin 4) (Fin 4) ℝ)
    (h : Kᵀ = -K) :
    ∃ u v w p q r : ℝ, K = rightQuat u v w + leftQuat p q r := by
  rw [skewFour_repr K h]
  refine ⟨(-K 0 1 + K 2 3)/2, (-K 0 2-K 1 3)/2, (-K 0 3+K 1 2)/2,
    (-K 0 1-K 2 3)/2, (-K 0 2+K 1 3)/2, (-K 0 3-K 1 2)/2, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [skewFour, rightQuat, leftQuat, quaternionRi, quaternionRj, quaternionRk] <;> ring

/-- Hodge dual on skew matrices, in the orientation `(0,1,2,3)`. -/
def hodgeStar (K : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  skewFour (K 2 3) (-K 1 3) (K 1 2) (K 0 3) (-K 0 2) (K 0 1)

/-- A matrix specified by its columns. -/
def fourColumns (a b c d : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (Matrix.of ![a,b,c,d])ᵀ

/-- Audit 70 (N2), for completely arbitrary skew matrices. -/
theorem skew_hodge_det_identity (K₁ K₂ K₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (h₁ : K₁ᵀ = -K₁) (h₂ : K₂ᵀ = -K₂) (h₃ : K₃ᵀ = -K₃)
    (x v : Fin 4 → ℝ) :
    (fourColumns v (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)).det =
      (v ⬝ᵥ x) * (-(x ⬝ᵥ ((K₁ * hodgeStar K₂ * K₃) *ᵥ x))) := by
  rw [skewFour_repr K₁ h₁, skewFour_repr K₂ h₂, skewFour_repr K₃ h₃]
  rw [Matrix.det_succ_row_zero]
  simp [fourColumns, skewFour, hodgeStar, Matrix.det_fin_three, Matrix.mulVec,
    dotProduct, Matrix.mul_apply, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- Audit 70 (N1), with its positive Euclidean norm factor. -/
theorem skew_hodge_norm_det_identity (K₁ K₂ K₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (h₁ : K₁ᵀ = -K₁) (h₂ : K₂ᵀ = -K₂) (h₃ : K₃ᵀ = -K₃)
    (x : Fin 4 → ℝ) :
    (fourColumns x (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)).det =
      (x 0^2+x 1^2+x 2^2+x 3^2) *
        (-(x ⬝ᵥ ((K₁ * hodgeStar K₂ * K₃) *ᵥ x))) := by
  simpa only [dotProduct, Fin.sum_univ_four, pow_two] using
    skew_hodge_det_identity K₁ K₂ K₃ h₁ h₂ h₃ x x

/-- Mode-one determinant identity; no symmetry assumption on `B` is used. -/
theorem quatModel_arbitraryB_det1 (B : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ) :
    (∑ k, x k • quatModelGeneral B k).det =
      (x 0^2+x 1^2+x 2^2+x 3^2) * (x ⬝ᵥ (B *ᵥ x)) := by
  rw [Matrix.det_succ_row_zero]
  simp [quatModelGeneral, quaternionModel, quaternionRi, quaternionRj, quaternionRk,
    mode2, modeB, Matrix.det_fin_three, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- The highest homogeneous part in mode two is the square of the Euclidean norm. -/
theorem rightQuat_det (u v w : ℝ) :
    (rightQuat u v w).det = (u^2+v^2+w^2)^2 := by
  rw [Matrix.det_succ_row_zero]
  simp [rightQuat, quaternionRi, quaternionRj, quaternionRk, Matrix.det_fin_three,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- For every `B`, the quartic coefficient of its mode-two determinant is
`|y|⁴`, independently of all sixteen entries of `B`. -/
theorem quatModel_mode2_leading (B : Matrix (Fin 4) (Fin 4) ℝ) (u v w : ℝ) :
    (((Polynomial.X : Polynomial ℝ) • (rightQuat u v w).map Polynomial.C +
      B.map Polynomial.C).det).coeff 4 = (u^2+v^2+w^2)^2 := by
  simpa only [Fintype.card_fin, rightQuat_det] using
    Polynomial.coeff_det_X_add_C_card (rightQuat u v w) B

/-- The nonsymmetric cone's distinguished slice. -/
def coneSkewB (a b c p q r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  diagonal ![a,b,-c,0] + leftQuat p q r

/-- Squared length of an imaginary quaternion. -/
def imagNormSq (w : Fin 3 → ℝ) : ℝ := w 0^2+w 1^2+w 2^2

/-- Quadratic part at the cone vertex. -/
def coneH (a b c p q r : ℝ) (w : Fin 3 → ℝ) : ℝ :=
  a*b*w 0^2-a*c*w 1^2-b*c*w 2^2 + 4*(p*w 0+q*w 1-r*w 2)^2

/-- Cubic part at the cone vertex. -/
def coneCubic (p q r : ℝ) (w : Fin 3 → ℝ) : ℝ :=
  4 * imagNormSq w * (p*w 0+q*w 1-r*w 2)

/-- The mode-two determinant polynomial. -/
def coneDet (a b c p q r : ℝ) (y : Fin 3 → ℝ) : ℝ :=
  (coneSkewB a b c p q r + rightQuat (y 0) (y 1) (y 2)).det

/-- Exact expansion, including the cubic and quartic remainders. -/
theorem cone_vertex_expansion (a b c p q r t : ℝ) (w : Fin 3 → ℝ) :
    coneDet a b c p q r (![p,q,-r] + t • w) =
      t^2 * coneH a b c p q r w + t^3 * coneCubic p q r w +
        t^4 * (imagNormSq w)^2 := by
  rw [coneDet, Matrix.det_succ_row_zero]
  simp [coneSkewB, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
    coneH, coneCubic, imagNormSq, Matrix.det_fin_three,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- A concrete negative direction, including the zero-skew boundary. -/
def coneNegativeDirection (q r : ℝ) : Fin 3 → ℝ :=
  if q = 0 ∧ r = 0 then ![0,1,0] else ![0,r,q]

/-- The quadratic vertex term is indefinite for all skew parts. -/
theorem coneH_indefinite (a b c p q r : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    0 < coneH a b c p q r ![1,0,0] ∧
      coneH a b c p q r (coneNegativeDirection q r) < 0 := by
  constructor
  · simp [coneH]
    positivity
  · by_cases h : q = 0 ∧ r = 0
    · rcases h with ⟨rfl,rfl⟩
      simp [coneNegativeDirection, coneH]
      positivity
    · have hs : 0 < a*r^2+b*q^2 := by
        rcases eq_or_ne r 0 with hr | hr
        · have hq : q ≠ 0 := fun hq => h ⟨hq,hr⟩
          nlinarith [mul_pos hb (sq_pos_of_ne_zero hq)]
        · exact add_pos_of_pos_of_nonneg (mul_pos ha (sq_pos_of_ne_zero hr))
            (mul_nonneg hb.le (sq_nonneg q))
      have he : coneH a b c p q r (coneNegativeDirection q r) =
          -c*(a*r^2+b*q^2) := by simp [coneNegativeDirection, h, coneH]; ring
      rw [he]
      exact mul_neg_of_neg_of_pos (neg_neg_of_pos hc) hs

private theorem sign_near_zero (f : ℝ → ℝ) (hf : Continuous f) (h : 0 < f 0) :
    ∃ ε > 0, ∀ t : ℝ, |t| < ε → 0 < f t := by
  obtain ⟨ε,hε,hball⟩ := Metric.isOpen_iff.mp
    (isOpen_lt continuous_const hf) 0 h
  exact ⟨ε,hε,fun t ht => hball (by simpa [Metric.mem_ball, Real.dist_eq] using ht)⟩

private theorem five_point_roots (f : ℝ → ℝ) (hf : Continuous f)
    (R t : ℝ) (ht : 0 < t) (htR : t < R)
    (h₀ : 0 < f (-R)) (h₁ : f (-t) < 0) (h₂ : 0 < f 0)
    (h₃ : f t < 0) (h₄ : 0 < f R) :
    ∃ z : Fin 4 → ℝ, Function.Injective z ∧ ∀ i, f (z i) = 0 := by
  obtain ⟨z₀,hz₀,hf₀⟩ := intermediate_value_Ioo' (by linarith : -R ≤ -t)
    hf.continuousOn ⟨h₁,h₀⟩
  obtain ⟨z₁,hz₁,hf₁⟩ := intermediate_value_Ioo (by linarith : -t ≤ 0)
    hf.continuousOn ⟨h₁,h₂⟩
  obtain ⟨z₂,hz₂,hf₂⟩ := intermediate_value_Ioo' ht.le hf.continuousOn ⟨h₃,h₂⟩
  obtain ⟨z₃,hz₃,hf₃⟩ := intermediate_value_Ioo htR.le hf.continuousOn ⟨h₃,h₄⟩
  refine ⟨![z₀,z₁,z₂,z₃], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
      rcases hz₀ with ⟨_,_⟩ <;> rcases hz₁ with ⟨_,_⟩ <;>
      rcases hz₂ with ⟨_,_⟩ <;> rcases hz₃ with ⟨_,_⟩ <;> linarith
  · intro i
    fin_cases i <;> assumption

/-- A quartic perturbation with a positive transverse direction has four
real roots for every sufficiently small positive perturbation. The five
signs are preserved at fixed outer and inner endpoints; the central sign
is controlled by the normalized quadratic expansion. -/
private theorem quartic_perturbation_roots
    (F : ℝ → ℝ → ℝ) (h c Q H C U : ℝ)
    (hd : ∀ t, Continuous (fun d => F d t))
    (ht : ∀ d, Continuous (F d))
    (hzero : ∀ t, F 0 t = t^2*(h+t*c+t^2*Q))
    (hcenter : ∀ d, F d 0 = d^2*(H+d*C+d^2*U))
    (hh : h < 0) (hQ : 0 < Q) (hH : 0 < H) :
    ∃ ε > 0, ∀ d, 0 < d → d < ε →
      0 < F d 0 ∧ ∃ z : Fin 4 → ℝ, Function.Injective z ∧ ∀ i, F d (z i) = 0 := by
  obtain ⟨η,hη,hsmall⟩ := sign_near_zero (fun t => -(h+t*c+t^2*Q))
    (by fun_prop) (by simpa using neg_pos.mpr hh)
  let t := min η 1 / 2
  have htpos : 0 < t := by dsimp [t]; positivity
  have htη : t < η := by dsimp [t]; have := min_le_left η 1; linarith
  have htone : t < 1 := by dsimp [t]; have := min_le_right η 1; linarith
  have hn : F 0 (-t) < 0 := by
    rw [hzero]
    exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero (neg_ne_zero.mpr htpos.ne')) (by have := hsmall (-t) (by simpa [abs_of_pos htpos] using htη); linarith)
  have hp : F 0 t < 0 := by
    rw [hzero]
    exact mul_neg_of_pos_of_neg (sq_pos_of_pos htpos)
      (by have := hsmall t (by simpa [abs_of_pos htpos] using htη); linarith)
  let R := 1 + (|h|+|c|+1)/Q
  have hR : 1 < R := by
    dsimp [R]
    have : 0 < (|h|+|c|+1)/Q := by positivity
    linarith
  have he : Q*(R-1) = |h|+|c|+1 := by dsimp [R]; field_simp; ring
  have htail (s : ℝ) (hs : s = R ∨ s = -R) : 0 < F 0 s := by
    rw [hzero]
    have hbound : |h|+|c| *R < Q*R^2 := by
      have hx : 0 < R*(Q*R-(|h|+|c|)) := mul_pos (by linarith) (by linarith)
      have hy : 0 ≤ |h| *(R-1) := mul_nonneg (abs_nonneg h) (by linarith)
      nlinarith
    rcases hs with rfl | rfl
    · exact mul_pos (sq_pos_of_pos (by linarith)) (by
        nlinarith [neg_abs_le h, neg_abs_le c, mul_nonneg (by linarith : 0 ≤ R) (by linarith [neg_abs_le c] : 0 ≤ c+|c|)])
    · exact mul_pos (sq_pos_of_ne_zero (by linarith)) (by
        nlinarith [neg_abs_le h, le_abs_self c, mul_nonneg (by linarith : 0 ≤ R) (by linarith [le_abs_self c] : 0 ≤ |c|-c)])
  obtain ⟨ε₀,hε₀,hs₀⟩ := sign_near_zero (fun d => F d (-R)) (hd _) (htail _ (Or.inr rfl))
  obtain ⟨ε₁,hε₁,hs₁⟩ := sign_near_zero (fun d => -F d (-t)) ((hd _).neg) (neg_pos.mpr hn)
  obtain ⟨ε₂,hε₂,hs₂⟩ := sign_near_zero (fun d => H+d*C+d^2*U) (by fun_prop) (by simpa using hH)
  obtain ⟨ε₃,hε₃,hs₃⟩ := sign_near_zero (fun d => -F d t) ((hd _).neg) (neg_pos.mpr hp)
  obtain ⟨ε₄,hε₄,hs₄⟩ := sign_near_zero (fun d => F d R) (hd _) (htail _ (Or.inl rfl))
  refine ⟨min ε₀ (min ε₁ (min ε₂ (min ε₃ ε₄))), by positivity, ?_⟩
  intro d hdpos hdsmall
  simp only [lt_min_iff] at hdsmall
  have habs : |d| = d := abs_of_pos hdpos
  have hcpos : 0 < F d 0 := by
    rw [hcenter]
    exact mul_pos (sq_pos_of_pos hdpos) (hs₂ d (by rw [habs]; exact hdsmall.2.2.1))
  refine ⟨hcpos, five_point_roots (F d) (ht d) R t htpos (htone.trans hR) ?_ ?_ hcpos ?_ ?_⟩
  · exact hs₀ d (by rw [habs]; exact hdsmall.1)
  · have := hs₁ d (by rw [habs]; exact hdsmall.2.1); linarith
  · have := hs₃ d (by rw [habs]; exact hdsmall.2.2.2.1); linarith
  · exact hs₄ d (by rw [habs]; exact hdsmall.2.2.2.2)

/-- Audit 70's five-sign argument supplies four distinct roots for every
sufficiently small positive transverse displacement, uniformly for all skew parts. -/
theorem cone_four_roots_for_small_displacement (a b c p q r : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ d : ℝ, 0 < d → d < ε →
      0 < coneDet a b c p q r (![p,q,-r] + d • ![1,0,0]) ∧
      ∃ z : Fin 4 → ℝ, Function.Injective z ∧ ∀ i,
        coneDet a b c p q r
          (![p,q,-r] + d • ![1,0,0] + z i • coneNegativeDirection q r) = 0 := by
  let w := coneNegativeDirection q r
  obtain ⟨hu,hw⟩ := coneH_indefinite a b c p q r ha hb hc
  have hn : 0 < imagNormSq w := by
    by_contra h
    have hs : w 0^2+w 1^2+w 2^2 ≤ 0 := le_of_not_gt h
    have h₀ : w 0 = 0 := by nlinarith [sq_nonneg (w 1), sq_nonneg (w 2)]
    have h₁ : w 1 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 2)]
    have h₂ : w 2 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
    change coneH a b c p q r w < 0 at hw
    simp [coneH, h₀, h₁, h₂] at hw
  let F := fun d t : ℝ => coneDet a b c p q r
    (![p,q,-r] + d • ![1,0,0] + t • w)
  have hd : ∀ t, Continuous (fun d => F d t) := by
    intro t
    dsimp [F, coneDet, rightQuat]
    fun_prop
  have ht : ∀ d, Continuous (F d) := by
    intro d
    dsimp [F, coneDet, rightQuat]
    fun_prop
  have hz (t : ℝ) : F 0 t = t^2 * (coneH a b c p q r w +
      t * coneCubic p q r w + t^2 * (imagNormSq w)^2) := by
    dsimp only [F]
    simp only [zero_smul, add_zero]
    rw [cone_vertex_expansion]
    ring
  have hcenter (d : ℝ) : F d 0 = d^2 * (coneH a b c p q r ![1,0,0] +
      d * coneCubic p q r ![1,0,0] + d^2 * 1) := by
    dsimp only [F]
    simp only [zero_smul, add_zero]
    rw [cone_vertex_expansion]
    norm_num [imagNormSq]
    ring
  simpa only [F, w, zero_smul, add_zero] using
    quartic_perturbation_roots F (coneH a b c p q r w) (coneCubic p q r w)
      ((imagNormSq w)^2) (coneH a b c p q r ![1,0,0])
      (coneCubic p q r ![1,0,0]) 1 hd ht hz hcenter hw (sq_pos_of_pos hn) hu

/-- Every nonsymmetric quaternion cone of signature `(2,1,0)` has real
rank at most eight, with no restriction on its left skew part. -/
theorem nonSymmetric_cone_VB_hasRankLe_eight
    (g₁ g₂ g₃ p₁ p₂ p₃ : ℝ) (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (hg₃ : 0 < g₃) :
    HasRankLe (quatModelGeneral (coneSkewB g₁ g₂ g₃ p₁ p₂ p₃)) 8 := by
  obtain ⟨ε,hε,hsmall⟩ := cone_four_roots_for_small_displacement
    g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃
  obtain ⟨hpos,z,hz,hroots⟩ := hsmall (ε/2) (by positivity) (by linarith)
  let w := coneNegativeDirection p₂ p₃
  let T : Tensor3 ℝ 4 4 4 :=
    ![coneSkewB g₁ g₂ g₃ p₁ p₂ p₃, quaternionRi, quaternionRj, quaternionRk]
  let u : Fin 4 → ℝ := ![1,p₁+ε/2,p₂,-p₃]
  let v : Fin 4 → ℝ := ![0,w 0,w 1,w 2]
  have he (t : ℝ) : (∑ k, (u k+t*v k) • T k).det =
      coneDet g₁ g₂ g₃ p₁ p₂ p₃
        (![p₁,p₂,-p₃] + (ε/2) • ![1,0,0] + t • w) := by
    congr 1
    ext i j
    simp [u, v, T, rightQuat, Fin.sum_univ_four]
    ring
  change HasRankLe (mode2 T) 8
  apply hasRankLe_mode2
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T u v 0 ?_ z hz ?_
  · rw [he]
    simpa only [zero_smul, add_zero] using hpos.ne'
  · intro i
    rw [he]
    exact hroots i

end Maxrank444.Real
