module

public import Maxrank444.Real.SymmetricAndAxisSkewOvaloidsSealed

/-!
Exact determinant, division hyperplane, sign change, and real-zero matrix rank.
The four displayed strata have explicit complex quadratic factors and rank eight.
The converse classification and the nonvanishing-gradient theorem are not
established here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.AxisOvaloid
open Matrix
open scoped BigOperators

/-- The squared norm of the imaginary left multiplier. -/
def generalSkewNorm (p : Fin 3 → ℝ) : ℝ := p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2

/-- The three diagonal coefficients in the quadratic part of the quartic. -/
def generalSkewH (a b c d : ℝ) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![a*b-c*d-2*generalSkewNorm p,
    a*c-b*d-2*generalSkewNorm p, b*c-a*d-2*generalSkewNorm p]

/-- The signs record right multiplication in the existing quaternion basis. -/
def generalSkewEll (a b c d : ℝ) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![-2*(a*b+c*d)*p 0, -2*(a*c+b*d)*p 1, 2*(a*d+b*c)*p 2]

/-- The determinant of the distinguished generator. -/
def generalSkewC (a b c d : ℝ) (p : Fin 3 → ℝ) : ℝ :=
  -a*b*c*d + (a*b-c*d)*p 0^2 + (a*c-b*d)*p 1^2 +
    (b*c-a*d)*p 2^2 + generalSkewNorm p^2

/-- The tensor uses the sealed theorem's mode order. -/
def generalSkewTensor (a b c d : ℝ) (p : Fin 3 → ℝ) : Tensor3 ℝ 4 4 4 :=
  quaternionModel (diagonalPart a b c d + leftQuat (p 0) (p 1) (p 2))

/-- The frontal matrix pencil, before the tensor's mode permutation. -/
def generalSkewPencil (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) : Mat :=
  t • (diagonalPart a b c d + leftQuat (p 0) (p 1) (p 2)) +
    y₁ • quaternionRi + y₂ • quaternionRj + y₃ • quaternionRk

/-- The quartic expression in R62 (3.1). -/
def generalSkewQuartic (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) : ℝ :=
  (y₁^2+y₂^2+y₃^2)^2 +
    t^2*(generalSkewH a b c d p 0*y₁^2 +
      generalSkewH a b c d p 1*y₂^2 + generalSkewH a b c d p 2*y₃^2) +
    t^3*(generalSkewEll a b c d p 0*y₁ +
      generalSkewEll a b c d p 1*y₂ + generalSkewEll a b c d p 2*y₃) +
    generalSkewC a b c d p*t^4

set_option maxHeartbeats 2000000 in
/-- Exact determinant expansion, with no mixed quadratic or cubic spatial terms. -/
public theorem generalSkew_det_formula (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) :
    (generalSkewPencil a b c d p t y₁ y₂ y₃).det =
      generalSkewQuartic a b c d p t y₁ y₂ y₃ := by
  rw [generalSkewPencil, Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, diagonalPart, leftQuat,
    quaternionRi, quaternionRj, quaternionRk, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove, generalSkewQuartic,
    generalSkewH, generalSkewEll, generalSkewC, generalSkewNorm]
  ring

/-- Restriction to the division hyperplane. -/
public theorem generalSkew_det_at_zero (a b c d : ℝ) (p : Fin 3 → ℝ)
    (y₁ y₂ y₃ : ℝ) :
    (generalSkewPencil a b c d p 0 y₁ y₂ y₃).det = (y₁^2+y₂^2+y₃^2)^2 := by
  rw [generalSkew_det_formula]
  simp [generalSkewQuartic]

/-- Every nonzero real point of the division hyperplane has positive determinant. -/
public theorem generalSkew_division_positive (a b c d : ℝ) (p : Fin 3 → ℝ)
    (y : Fin 3 → ℝ) (hy : y ≠ 0) :
    0 < (generalSkewPencil a b c d p 0 (y 0) (y 1) (y 2)).det := by
  rw [generalSkew_det_at_zero]
  apply sq_pos_of_pos
  have hn : y 0^2+y 1^2+y 2^2 ≠ 0 := by
    intro h
    apply hy
    have h0 : y 0 = 0 := by nlinarith [sq_nonneg (y 1), sq_nonneg (y 2)]
    have h1 : y 1 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 2)]
    have h2 : y 2 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
    ext i
    fin_cases i <;> assumption
  exact lt_of_le_of_ne (by positivity) (Ne.symm hn)

/-- A nonzero real zero cannot lie on the division hyperplane. -/
public theorem generalSkew_zero_has_nonzero_t (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).det = 0) :
    t ≠ 0 := by
  intro ht
  subst t
  have hy : y ≠ 0 := hn.resolve_left (not_not.mpr rfl)
  have hp := generalSkew_division_positive a b c d p y hy
  rw [hz] at hp
  exact (lt_irrefl 0) hp

/-- A fixed positive value, independent of all seven parameters. -/
public theorem generalSkew_positive_value (a b c d : ℝ) (p : Fin 3 → ℝ) :
    (generalSkewPencil a b c d p 0 1 0 0).det = 1 := by
  rw [generalSkew_det_at_zero]
  norm_num

/-- The four explicit strata from R62, Theorem 3.2. -/
def GeneralSkewReducibleLocus (a b c d : ℝ) (p : Fin 3 → ℝ) : Prop :=
  (p = 0 ∧ a = b ∧ b = c) ∨
  (p 1 = 0 ∧ p 2 = 0 ∧ a = b ∧ a < c ∧ 4*p 0^2 = (c-a)*(a+d)) ∨
  (p 0 = 0 ∧ p 2 = 0 ∧ a = c ∧ a < b ∧ 4*p 1^2 = (b-a)*(a+d)) ∨
  (p 0 = 0 ∧ p 1 = 0 ∧ b = c ∧ b < a ∧ 4*p 2^2 = (a-b)*(b+d))

/-- Rank closure of the explicit four-stratum locus. -/
public theorem generalSkew_locus_hasRankLe_eight (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h : GeneralSkewReducibleLocus a b c d p) :
    HasRankLe (generalSkewTensor a b c d p) 8 := by
  rcases h with h | h | h | h
  · rcases h with ⟨rfl, _, _⟩
    simpa [generalSkewTensor, modelK, leftQuat] using
      axisSkewK_ovaloid_VB_hasRankLe_eight a b c d 0 ha hb hc hd
  · rcases h with ⟨h1, h2, _, _, _⟩
    simpa [generalSkewTensor, modelI, h1, h2] using
      axisSkewI_ovaloid_VB_hasRankLe_eight a b c d (p 0) ha hb hc hd
  · rcases h with ⟨h0, h2, _, _, _⟩
    simpa [generalSkewTensor, modelJ, h0, h2] using
      axisSkewJ_ovaloid_VB_hasRankLe_eight a b c d (p 1) ha hb hc hd
  · rcases h with ⟨h0, h1, _, _, _⟩
    simpa [generalSkewTensor, modelK, h0, h1] using
      axisSkewK_ovaloid_VB_hasRankLe_eight a b c d (p 2) ha hb hc hd

/-- Polynomial expression over an arbitrary coefficient ring. -/
def generalSkewExpression {R : Type*} [CommRing R]
    (a b c d p₁ p₂ p₃ t y₁ y₂ y₃ : R) : R :=
  (y₁^2+y₂^2+y₃^2)^2 +
    t^2*((a*b-c*d-2*(p₁^2+p₂^2+p₃^2))*y₁^2 +
      (a*c-b*d-2*(p₁^2+p₂^2+p₃^2))*y₂^2 +
      (b*c-a*d-2*(p₁^2+p₂^2+p₃^2))*y₃^2) +
    t^3*(-2*(a*b+c*d)*p₁*y₁-2*(a*c+b*d)*p₂*y₂+
      2*(a*d+b*c)*p₃*y₃) +
    (-a*b*c*d+(a*b-c*d)*p₁^2+(a*c-b*d)*p₂^2+
      (b*c-a*d)*p₃^2+(p₁^2+p₂^2+p₃^2)^2)*t^4

/-- The complex homogeneous quartic in the order `(t,y₁,y₂,y₃)`. -/
def generalSkewPoly (a b c d : ℝ) (p : Fin 3 → ℝ) : MvPolynomial (Fin 4) ℂ :=
  generalSkewExpression (MvPolynomial.C (a : ℂ)) (MvPolynomial.C (b : ℂ))
    (MvPolynomial.C (c : ℂ)) (MvPolynomial.C (d : ℂ))
    (MvPolynomial.C (p 0 : ℂ)) (MvPolynomial.C (p 1 : ℂ))
    (MvPolynomial.C (p 2 : ℂ)) (MvPolynomial.X 0) (MvPolynomial.X 1)
    (MvPolynomial.X 2) (MvPolynomial.X 3)

public theorem generalSkew_expression_eq (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) :
    generalSkewExpression a b c d (p 0) (p 1) (p 2) t y₁ y₂ y₃ =
      generalSkewQuartic a b c d p t y₁ y₂ y₃ := by
  dsimp [generalSkewExpression, generalSkewQuartic,
    generalSkewH, generalSkewEll, generalSkewC, generalSkewNorm]
  ring

/-- Evaluation agrees with the determinant, including its coordinate signs. -/
public theorem generalSkewPoly_eval (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) :
    MvPolynomial.eval ![(t : ℂ), (y₁ : ℂ), (y₂ : ℂ), (y₃ : ℂ)]
      (generalSkewPoly a b c d p) =
        ((generalSkewPencil a b c d p t y₁ y₂ y₃).det : ℂ) := by
  rw [generalSkew_det_formula, ← generalSkew_expression_eq]
  simp [generalSkewPoly, generalSkewExpression]

private theorem factor_symmetric {R : Type*} [CommRing R] (a d t x y z : R) :
    4*generalSkewExpression a a a d 0 0 0 t x y z =
      (2*(x^2+y^2+z^2+a^2*t^2))*(2*(x^2+y^2+z^2-a*d*t^2)) := by
  unfold generalSkewExpression
  ring

private theorem factor_axisI {R : Type*} [CommRing R] (a c d s t x y z : R)
    (h : 4*s^2 = (c-a)*(a+d)) :
    4*generalSkewExpression a a c d s 0 0 t x y z =
      (2*(x^2+y^2+z^2)-4*s*t*x+
        (a*c-a*d-2*s^2-a^2-c*d)*t^2)*
      (2*(x^2+y^2+z^2)+4*s*t*x+
        (a*c-a*d-2*s^2+a^2+c*d)*t^2) := by
  unfold generalSkewExpression
  linear_combination (4*t^2*x^2+(a+c)*(a-d)*t^4)*h

private theorem factor_axisJ {R : Type*} [CommRing R] (a b d s t x y z : R)
    (h : 4*s^2 = (b-a)*(a+d)) :
    4*generalSkewExpression a b a d 0 s 0 t x y z =
      (2*(x^2+y^2+z^2)-4*s*t*y+
        (a*b-a*d-2*s^2-a^2-b*d)*t^2)*
      (2*(x^2+y^2+z^2)+4*s*t*y+
        (a*b-a*d-2*s^2+a^2+b*d)*t^2) := by
  unfold generalSkewExpression
  linear_combination (4*t^2*y^2+(a+b)*(a-d)*t^4)*h

private theorem factor_axisK {R : Type*} [CommRing R] (a b d s t x y z : R)
    (h : 4*s^2 = (a-b)*(b+d)) :
    4*generalSkewExpression a b b d 0 0 s t x y z =
      (2*(x^2+y^2+z^2)+4*s*t*z+
        (a*b-b*d-2*s^2-a*d-b^2)*t^2)*
      (2*(x^2+y^2+z^2)-4*s*t*z+
        (a*b-b*d-2*s^2+a*d+b^2)*t^2) := by
  unfold generalSkewExpression
  linear_combination (4*t^2*z^2+(a+b)*(b-d)*t^4)*h

/-- Every displayed stratum supplies two homogeneous quadratic factors.
The factor four avoids divisions in the coefficient identities. -/
public theorem generalSkew_locus_quadratic_factors (a b c d : ℝ) (p : Fin 3 → ℝ)
    (h : GeneralSkewReducibleLocus a b c d p) :
    ∃ Q₁ Q₂ : MvPolynomial (Fin 4) ℂ,
      4*generalSkewPoly a b c d p = Q₁*Q₂ ∧
      MvPolynomial.eval (0 : Fin 4 → ℂ) Q₁ = 0 ∧
      MvPolynomial.eval (0 : Fin 4 → ℂ) Q₂ = 0 := by
  let f : ℝ →+* MvPolynomial (Fin 4) ℂ :=
    MvPolynomial.C.comp Complex.ofRealHom
  let t : MvPolynomial (Fin 4) ℂ := MvPolynomial.X 0
  let x : MvPolynomial (Fin 4) ℂ := MvPolynomial.X 1
  let y : MvPolynomial (Fin 4) ℂ := MvPolynomial.X 2
  let z : MvPolynomial (Fin 4) ℂ := MvPolynomial.X 3
  rcases h with h | h | h | h
  · rcases h with ⟨rfl, rfl, rfl⟩
    refine ⟨2*(x^2+y^2+z^2+(f a)^2*t^2),
      2*(x^2+y^2+z^2-f a*f d*t^2), ?_, ?_, ?_⟩
    · simpa [generalSkewPoly, t, x, y, z, f] using
        factor_symmetric (f a) (f d) (MvPolynomial.X 0)
          (MvPolynomial.X 1) (MvPolynomial.X 2) (MvPolynomial.X 3)
    all_goals simp [t, x, y, z]
  · rcases h with ⟨h1, h2, rfl, _, he⟩
    have hf := congrArg f he
    simp only [map_mul, map_ofNat, map_pow, map_sub, map_add] at hf
    refine ⟨2*(x^2+y^2+z^2)-4*f (p 0)*t*x+(f a*f c-f a*f d-2*f (p 0)^2-f a^2-f c*f d)*t^2,
      2*(x^2+y^2+z^2)+4*f (p 0)*t*x+(f a*f c-f a*f d-2*f (p 0)^2+f a^2+f c*f d)*t^2, ?_, ?_, ?_⟩
    · simpa [generalSkewPoly, t, x, y, z, f, h1, h2] using
        factor_axisI (f a) (f c) (f d) (f (p 0)) (MvPolynomial.X 0)
          (MvPolynomial.X 1) (MvPolynomial.X 2) (MvPolynomial.X 3) hf
    all_goals simp [t, x, y, z]
  · rcases h with ⟨h0, h2, rfl, _, he⟩
    have hf := congrArg f he
    simp only [map_mul, map_ofNat, map_pow, map_sub, map_add] at hf
    refine ⟨2*(x^2+y^2+z^2)-4*f (p 1)*t*y+(f a*f b-f a*f d-2*f (p 1)^2-f a^2-f b*f d)*t^2,
      2*(x^2+y^2+z^2)+4*f (p 1)*t*y+(f a*f b-f a*f d-2*f (p 1)^2+f a^2+f b*f d)*t^2, ?_, ?_, ?_⟩
    · simpa [generalSkewPoly, t, x, y, z, f, h0, h2] using
        factor_axisJ (f a) (f b) (f d) (f (p 1)) (MvPolynomial.X 0)
          (MvPolynomial.X 1) (MvPolynomial.X 2) (MvPolynomial.X 3) hf
    all_goals simp [t, x, y, z]
  · rcases h with ⟨h0, h1, rfl, _, he⟩
    have hf := congrArg f he
    simp only [map_mul, map_ofNat, map_pow, map_sub, map_add] at hf
    refine ⟨2*(x^2+y^2+z^2)+4*f (p 2)*t*z+(f a*f b-f b*f d-2*f (p 2)^2-f a*f d-f b^2)*t^2,
      2*(x^2+y^2+z^2)-4*f (p 2)*t*z+(f a*f b-f b*f d-2*f (p 2)^2+f a*f d+f b^2)*t^2, ?_, ?_, ?_⟩
    · simpa [generalSkewPoly, t, x, y, z, f, h0, h1] using
        factor_axisK (f a) (f b) (f d) (f (p 2)) (MvPolynomial.X 0)
          (MvPolynomial.X 1) (MvPolynomial.X 2) (MvPolynomial.X 3) hf
    all_goals simp [t, x, y, z]

/-- Sufficiency of the four explicit strata for complex reducibility. -/
public theorem generalSkew_locus_not_irreducible (a b c d : ℝ) (p : Fin 3 → ℝ)
    (h : GeneralSkewReducibleLocus a b c d p) :
    ¬ Irreducible (generalSkewPoly a b c d p) := by
  obtain ⟨Q₁, Q₂, he, h1, h2⟩ := generalSkew_locus_quadratic_factors a b c d p h
  let k : MvPolynomial (Fin 4) ℂ := MvPolynomial.C (1/4 : ℂ)
  have hk : k*4 = 1 := by
    change MvPolynomial.C (1/4 : ℂ)*MvPolynomial.C (4 : ℂ) = 1
    rw [← map_mul]
    norm_num
  have he' : generalSkewPoly a b c d p = (k*Q₁)*Q₂ := by
    calc
      generalSkewPoly a b c d p = (k*4)*generalSkewPoly a b c d p := by rw [hk, one_mul]
      _ = k*(4*generalSkewPoly a b c d p) := mul_assoc _ _ _
      _ = (k*Q₁)*Q₂ := by rw [he, mul_assoc]
  intro hi
  rcases hi.isUnit_or_isUnit he' with hu | hu
  · have hz := hu.map (MvPolynomial.eval (0 : Fin 4 → ℂ))
    rw [map_mul, h1, mul_zero] at hz
    exact not_isUnit_zero hz
  · have hz := hu.map (MvPolynomial.eval (0 : Fin 4 → ℂ))
    rw [h2] at hz
    exact not_isUnit_zero hz

/-- Cancelling the last row's skew entries gives an explicit negative value. -/
public theorem generalSkew_negative_value (a b c d : ℝ) (p : Fin 3 → ℝ) :
    (generalSkewPencil a b c d p 1 (p 0) (p 1) (-p 2)).det =
      -d*(a*b*c+4*c*p 0^2+4*b*p 1^2+4*a*p 2^2) := by
  rw [generalSkew_det_formula]
  dsimp [generalSkewQuartic, generalSkewH, generalSkewEll,
    generalSkewC, generalSkewNorm]
  ring

/-- The determinant takes both signs for every positive diagonal magnitude. -/
public theorem generalSkew_signChanging (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    (∃ t y₁ y₂ y₃ : ℝ, 0 < (generalSkewPencil a b c d p t y₁ y₂ y₃).det) ∧
    (∃ t y₁ y₂ y₃ : ℝ, (generalSkewPencil a b c d p t y₁ y₂ y₃).det < 0) := by
  constructor
  · exact ⟨0, 1, 0, 0, by rw [generalSkew_positive_value]; norm_num⟩
  · refine ⟨1, p 0, p 1, -p 2, ?_⟩
    rw [generalSkew_negative_value]
    exact mul_neg_of_neg_of_pos (neg_neg_of_pos hd) (by positivity)

/-- The principal block on the three positive diagonal coordinates. -/
def generalSkewPositiveBlock (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  (generalSkewPencil a b c d p t y₁ y₂ y₃).submatrix Fin.castSucc Fin.castSucc

private theorem positiveBlock_det (a b c d : ℝ) (p : Fin 3 → ℝ)
    (t y₁ y₂ y₃ : ℝ) :
    (generalSkewPositiveBlock a b c d p t y₁ y₂ y₃).det =
      t*(a*b*c*t^2+a*(t*p 2-y₃)^2+b*(t*p 1+y₂)^2+c*(t*p 0+y₁)^2) := by
  simp [generalSkewPositiveBlock, generalSkewPencil, Matrix.det_fin_three,
    diagonalPart, leftQuat, quaternionRi, quaternionRj, quaternionRk,
    Matrix.submatrix, Fin.castSucc, Matrix.diagonal_apply]
  ring

/-- The positive principal block is invertible whenever `t` is nonzero. -/
public theorem generalSkew_positiveBlock_det_ne_zero (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (t y₁ y₂ y₃ : ℝ) (ht : t ≠ 0) :
    (generalSkewPositiveBlock a b c d p t y₁ y₂ y₃).det ≠ 0 := by
  rw [positiveBlock_det]
  apply mul_ne_zero ht
  have hts : 0 < t^2 := sq_pos_of_ne_zero ht
  exact ne_of_gt (by positivity)

/-- Every nonzero real zero of the determinant has matrix rank exactly three. -/
public theorem generalSkew_real_zero_rank_three (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (t : ℝ) (y : Fin 3 → ℝ) (hn : t ≠ 0 ∨ y ≠ 0)
    (hz : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).det = 0) :
    (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).rank = 3 := by
  have ht := generalSkew_zero_has_nonzero_t a b c d p t y hn hz
  have hm := generalSkew_positiveBlock_det_ne_zero a b c d p ha hb hc
    t (y 0) (y 1) (y 2) ht
  have hl := Matrix.rank_submatrix_le
    (generalSkewPencil a b c d p t (y 0) (y 1) (y 2))
    (Fin.castSucc : Fin 3 → Fin 4) (Fin.castSucc : Fin 3 → Fin 4)
  have h3 : (generalSkewPositiveBlock a b c d p t (y 0) (y 1) (y 2)).rank = 3 := by
    simpa using Matrix.rank_of_det_ne_zero hm
  change (generalSkewPositiveBlock a b c d p t (y 0) (y 1) (y 2)).rank ≤ _ at hl
  rw [h3] at hl
  have hu := (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).rank_le_width
  have h4 : (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).rank ≠ 4 := by
    intro he
    have hs : Function.Surjective
        (generalSkewPencil a b c d p t (y 0) (y 1) (y 2)).mulVec :=
      Matrix.mulVec_surjective_iff_rank_eq_card.mpr (he.trans (Fintype.card_fin 4).symm)
    have hi := Matrix.mulVec_surjective_iff_isUnit.mp hs
    have hd := (Matrix.isUnit_iff_isUnit_det _).mp hi
    rw [hz] at hd
    exact not_isUnit_zero hd
  omega

end Maxrank444.Real.AxisOvaloid
