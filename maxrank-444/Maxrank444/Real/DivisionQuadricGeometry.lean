module

public import Maxrank444.Real.Div443Symmetrizer
import Mathlib.Tactic

/-!
# R24: division symmetrizer quadrics

Coordinates follow R24, with J = !![0,-1;1,0], K = diag(1,-1),
and L = !![0,1;1,0]. Regularity here means that the symmetrizer is
invertible; the projective quadric itself is allowed to be singular.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

/-- The spectral normal form, with arbitrary real parts. -/
def spectralBlocks (a b c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a,-b,0,0; b,a,0,0; 0,0,c,-d; 0,0,d,c]

/-- R24 equation (1). -/
def quadricOmega (X Y Z T : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![X,Y,0,0; Y,-X,0,0; 0,0,Z,T; 0,0,T,-Z]

/-- Upper right spectral block. -/
def cross12 (A : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![A 0 2,A 0 3; A 1 2,A 1 3]

/-- Lower left spectral block. -/
def cross21 (A : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![A 2 0,A 2 1; A 3 0,A 3 1]

/-- The mixed coefficient matrix in equation (4). -/
def quadricMixed (A : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![((A 0 1 + A 1 0)*(A 2 3 + A 3 2) - A 0 2*A 3 1
       - A 1 3*A 2 0 - A 0 3*A 2 1 - A 1 2*A 3 0)/2,
     ((A 0 1 + A 1 0)*(A 3 3 - A 2 2) + A 0 2*A 2 1
       + A 1 2*A 2 0 - A 0 3*A 3 1 - A 1 3*A 3 0)/2;
     ((A 1 1 - A 0 0)*(A 2 3 + A 3 2) + A 0 2*A 3 0
       - A 1 2*A 3 1 - A 1 3*A 2 1 + A 0 3*A 2 0)/2,
     ((A 1 1 - A 0 0)*(A 3 3 - A 2 2) - A 0 2*A 2 0
       + A 1 2*A 2 1 + A 0 3*A 3 0 - A 1 3*A 3 1)/2]

/-- Exact block form, with the bilinear term written in coordinates. -/
theorem pfaffianQuadric_block_form (A : Matrix (Fin 4) (Fin 4) ℝ) (X Y Z T : ℝ) :
    pfaffian (skewForm (quadricOmega X Y Z T) A) =
      (cross12 A).det * (X^2+Y^2) + (cross21 A).det * (Z^2+T^2) +
      2 * (X * (quadricMixed A 0 0 * Z + quadricMixed A 0 1 * T) +
           Y * (quadricMixed A 1 0 * Z + quadricMixed A 1 1 * T)) := by
  simp [pfaffian, skewForm, quadricOmega, cross12, cross21, quadricMixed,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_succ, Matrix.det_fin_two]
  ring

/-- Determinant of the symmetric block form. -/
theorem quadricOmega_det (X Y Z T : ℝ) :
    (quadricOmega X Y Z T).det = (X^2+Y^2)*(Z^2+T^2) := by
  rw [Matrix.det_succ_row_zero]
  simp [quadricOmega, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- Every nonzero real point has two nonzero blocks and positive determinant. -/
theorem division_quadric_zero_det_pos (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hc : (cross12 A).det ≠ 0) (hd : (cross21 A).det ≠ 0)
    (X Y Z T : ℝ) (hne : X ≠ 0 ∨ Y ≠ 0 ∨ Z ≠ 0 ∨ T ≠ 0)
    (hq : pfaffian (skewForm (quadricOmega X Y Z T) A) = 0) :
    0 < X^2+Y^2 ∧ 0 < Z^2+T^2 ∧
      (quadricOmega X Y Z T).det = (X^2+Y^2)*(Z^2+T^2) ∧
      0 < (quadricOmega X Y Z T).det := by
  rw [pfaffianQuadric_block_form] at hq
  have hxy : 0 < X^2+Y^2 := by
    by_contra h
    have hx : X = 0 := by nlinarith [sq_nonneg X, sq_nonneg Y]
    have hy : Y = 0 := by nlinarith [sq_nonneg X, sq_nonneg Y]
    simp only [hx, hy, ne_eq, not_true_eq_false, false_or] at hne
    have hz : Z^2+T^2 = 0 := by
      apply (mul_eq_zero.mp (by simpa [hx, hy] using hq)).resolve_left hd
    rcases hne with hne | hne <;> apply hne <;> nlinarith [sq_nonneg Z, sq_nonneg T]
  have hzt : 0 < Z^2+T^2 := by
    by_contra h
    have hz : Z = 0 := by nlinarith [sq_nonneg Z, sq_nonneg T]
    have ht : T = 0 := by nlinarith [sq_nonneg Z, sq_nonneg T]
    have hh : X^2+Y^2 = 0 := by
      apply (mul_eq_zero.mp (by simpa [hz, ht] using hq)).resolve_left hc
    linarith
  exact ⟨hxy, hzt, quadricOmega_det X Y Z T, by
    rw [quadricOmega_det]; exact mul_pos hxy hzt⟩

/-- Linear parametrization of all block forms used here. -/
def quadricOmegaLinear : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun x := quadricOmega (x 0) (x 1) (x 2) (x 3)
  map_add' x y := by ext i j; fin_cases i <;> fin_cases j <;> simp [quadricOmega] <;> ring
  map_smul' t x := by ext i j; fin_cases i <;> fin_cases j <;> simp [quadricOmega]

/-- The ambient (3,3) argument applies even when the pullback is degenerate. -/
theorem exists_real_pfaffian_symmetrizer (A : Matrix (Fin 4) (Fin 4) ℝ) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧
      pfaffian (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A) = 0 :=
  pfaffian_has_real_zero_on_four_space ((skewFormLinear A).comp quadricOmegaLinear)

private def planeLift (top : Bool) : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) where
  toFun v := if top then ![v 0,v 1,0,0] else ![0,0,v 0,v 1]
  map_add' v w := by cases top <;> ext i <;> fin_cases i <;> simp
  map_smul' t v := by cases top <;> ext i <;> fin_cases i <;> simp

private theorem no_plane_return (M A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • M + t • A).det ≠ 0)
    (top : Bool) (v w u : Fin 2 → ℝ) (hv : planeLift top v ≠ 0)
    (hw : M *ᵥ planeLift top v = planeLift top w)
    (hu : A *ᵥ planeLift top v = planeLift top u) : False := by
  have hi : LinearIndependent ℝ (![v,w,u] : Fin 3 → Fin 2 → ℝ) := by
    apply LinearIndependent.of_comp (planeLift top)
    convert division_vector_independent M A hdiv (planeLift top v) hv using 1
    ext i
    fin_cases i <;> simp [hw, hu]
  have h := hi.fintype_card_le_finrank
  norm_num at h

/-- Equation (3). In fact division already suffices; the imaginary parts
need not be used separately in this dimension proof. -/
theorem division_crossBlocks_det_ne_zero (a b c d : ℝ)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) +
        s • spectralBlocks a b c d + t • A).det ≠ 0) :
    (cross12 A).det ≠ 0 ∧ (cross21 A).det ≠ 0 := by
  constructor
  · intro hd
    obtain ⟨v, hv, hk⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
    have hk0 := congrFun hk 0
    have hk1 := congrFun hk 1
    simp [cross12, Matrix.mulVec, dotProduct, Fin.sum_univ_succ] at hk0 hk1
    apply no_plane_return (spectralBlocks a b c d) A hdiv false v
      ![c*v 0-d*v 1,d*v 0+c*v 1]
      ![A 2 2*v 0+A 2 3*v 1,A 3 2*v 0+A 3 3*v 1]
    · intro h
      apply hv
      ext i
      fin_cases i
      · exact congrFun h 2
      · exact congrFun h 3
    · ext i; fin_cases i <;>
        simp [planeLift, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, sub_eq_add_neg]
    · ext i; fin_cases i <;>
        simp [planeLift, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, hk0, hk1]
  · intro hd
    obtain ⟨v, hv, hk⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
    have hk0 := congrFun hk 0
    have hk1 := congrFun hk 1
    simp [cross21, Matrix.mulVec, dotProduct, Fin.sum_univ_succ] at hk0 hk1
    apply no_plane_return (spectralBlocks a b c d) A hdiv true v
      ![a*v 0-b*v 1,b*v 0+a*v 1]
      ![A 0 0*v 0+A 0 1*v 1,A 1 0*v 0+A 1 1*v 1]
    · intro h
      apply hv
      ext i
      fin_cases i
      · exact congrFun h 0
      · exact congrFun h 1
    · ext i; fin_cases i <;>
        simp [planeLift, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, sub_eq_add_neg]
    · ext i; fin_cases i <;>
        simp [planeLift, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, hk0, hk1]

/-- The signature (3,3) in normalized positive and negative coordinates. -/
theorem pfaffian_signature_squares (a b c d e f : ℝ) :
    a*f-b*e+c*d =
      (((a+f)/2)^2+((b-e)/2)^2+((c+d)/2)^2) -
      (((a-f)/2)^2+((b+e)/2)^2+((c-d)/2)^2) := by ring

/-- The block forms are symmetric and symmetrize the spectral normal form. -/
theorem quadricOmega_symmetrizes (a b c d X Y Z T : ℝ) :
    (quadricOmega X Y Z T).IsSymm ∧
    quadricOmega X Y Z T * spectralBlocks a b c d =
      (spectralBlocks a b c d).transpose * quadricOmega X Y Z T := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;> simp [quadricOmega]
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [quadricOmega, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

/-- Nonempty regularity on every division triple in spectral normal form.
No assumption about smoothness of the quadric is needed. -/
theorem division_exists_positive_symmetrizer (a b c d : ℝ)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) +
        s • spectralBlocks a b c d + t • A).det ≠ 0) :
    ∃ Ω : Matrix (Fin 4) (Fin 4) ℝ, Ω.IsSymm ∧
      Ω * spectralBlocks a b c d = (spectralBlocks a b c d).transpose * Ω ∧
      0 < Ω.det ∧ pfaffian (skewForm Ω A) = 0 := by
  obtain ⟨hc, hd⟩ := division_crossBlocks_det_ne_zero a b c d A hdiv
  obtain ⟨x, hx, hq⟩ := exists_real_pfaffian_symmetrizer A
  have hn : x 0 ≠ 0 ∨ x 1 ≠ 0 ∨ x 2 ≠ 0 ∨ x 3 ≠ 0 := by
    by_contra h
    apply hx
    push Not at h
    ext i; fin_cases i <;> tauto
  exact ⟨_, (quadricOmega_symmetrizes a b c d _ _ _ _).1,
    (quadricOmega_symmetrizes a b c d _ _ _ _).2,
    (division_quadric_zero_det_pos A hc hd _ _ _ _ hn hq).2.2.2, hq⟩

/-- R24 equation (10), the isolated-point example. -/
def r24IsolatedA : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1/10,0,1,0; 0,-1/10,0,1; -1,0,-1/10,0; 0,-1,0,1/10]

/-- Its simple spectral slice. -/
def r24IsolatedM : Matrix (Fin 4) (Fin 4) ℝ := spectralBlocks 0 1 0 (-11/10)

/-- The fourth quaternion generator M₀ A₀. -/
def r24QuaternionD : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]

/-- Equation (11), with exact rational coefficients. -/
theorem r24_isolated_quadric (X Y Z T : ℝ) :
    pfaffian (skewForm (quadricOmega X Y Z T) r24IsolatedA) =
      (X+Z)^2 + (99/100)*(Y+T)^2 + (1/100)*(Y-T)^2 := by
  rw [pfaffianQuadric_block_form]
  norm_num [r24IsolatedA, cross12, cross21, quadricMixed, Matrix.det_fin_two]
  ring

/-- All real zeros lie on the single line representing [1:0:-1:0]. -/
theorem r24_isolated_zero_iff (X Y Z T : ℝ) :
    pfaffian (skewForm (quadricOmega X Y Z T) r24IsolatedA) = 0 ↔
      Z = -X ∧ Y = 0 ∧ T = 0 := by
  rw [r24_isolated_quadric]
  constructor
  · intro h
    have h1 : X+Z = 0 := by
      nlinarith [sq_nonneg (X+Z), sq_nonneg (Y+T), sq_nonneg (Y-T)]
    have h2 : Y+T = 0 := by
      nlinarith [sq_nonneg (X+Z), sq_nonneg (Y+T), sq_nonneg (Y-T)]
    have h3 : Y-T = 0 := by
      nlinarith [sq_nonneg (X+Z), sq_nonneg (Y+T), sq_nonneg (Y-T)]
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; ring

/-- The unique projective point is a common symmetrizer, including S=0. -/
theorem r24_isolated_point_common_symmetrizer :
    skewForm (quadricOmega 1 0 (-1) 0) r24IsolatedA = 0 ∧
      (quadricOmega 1 0 (-1) 0).det = 1 := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [skewForm, quadricOmega, r24IsolatedA, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_succ]
  · norm_num [quadricOmega_det]

private def squareNorm (v : Fin 4 → ℝ) : ℝ :=
  (v 0)^2+(v 1)^2+(v 2)^2+(v 3)^2

private def quaternionBase (r s t u : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![r,-s,t,-u; s,r,u,t; -t,-u,r,s; u,-t,-s,r]

private def isolatedPerturbation (s t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![t/10,0,0,0; 0,-t/10,0,0; 0,0,-t/10,s/10; 0,0,-s/10,t/10]

private theorem quaternion_norm (r s t u : ℝ) (v : Fin 4 → ℝ) :
    squareNorm (quaternionBase r s t u *ᵥ v) =
      (r^2+s^2+t^2+u^2)*squareNorm v := by
  simp [squareNorm, quaternionBase, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
  ring

/-- The exact Frobenius perturbation budget from equation (8). -/
theorem r24_frobenius_budget :
    2*((11:ℝ)/10-1)^2+2*((1:ℝ)/10)^2+2*((-1:ℝ)/10)^2 = 3/50 ∧
      (3:ℝ)/50 < 1 := by norm_num

private theorem isolated_perturbation_bound (r s t u : ℝ) (v : Fin 4 → ℝ) :
    squareNorm (isolatedPerturbation s t *ᵥ v) ≤
      (3/50)*(r^2+s^2+t^2+u^2)*squareNorm v := by
  have h1 := sq_nonneg (s*v 2+t*v 3)
  have h2 := sq_nonneg (s*v 3+t*v 2)
  have h3 : 0 ≤ (2*s^2+t^2)*((v 0)^2+(v 1)^2) := by positivity
  have h4 : 0 ≤ (6*r^2+4*s^2+4*t^2+6*u^2)*squareNorm v := by
    unfold squareNorm; positivity
  simp [squareNorm, isolatedPerturbation, Matrix.mulVec, dotProduct,
    Fin.sum_univ_succ] at h4 ⊢
  nlinarith

private theorem squareNorm_pos (v : Fin 4 → ℝ) (hv : v ≠ 0) :
    0 < squareNorm v := by
  by_contra h
  have h0 : v 0 = 0 := by
    unfold squareNorm at h
    nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2), sq_nonneg (v 3)]
  have h1 : v 1 = 0 := by
    unfold squareNorm at h
    nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2), sq_nonneg (v 3)]
  have h2 : v 2 = 0 := by
    unfold squareNorm at h
    nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2), sq_nonneg (v 3)]
  have h3 : v 3 = 0 := by
    unfold squareNorm at h
    nlinarith [sq_nonneg (v 0), sq_nonneg (v 1), sq_nonneg (v 2), sq_nonneg (v 3)]
  apply hv
  ext i; fin_cases i <;> assumption

/-- Division of the entire four-space, not just its three-slice subspace.
The quaternion norm identity and the 3/50 Frobenius bound exclude a kernel. -/
theorem r24_isolated_four_space_division (r s t u : ℝ)
    (hne : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0 ∨ u ≠ 0) :
    (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • r24IsolatedM +
      t • r24IsolatedA + u • r24QuaternionD).det ≠ 0 := by
  intro hd
  obtain ⟨v, hv, hk⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
  have hsplit : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • r24IsolatedM +
      t • r24IsolatedA + u • r24QuaternionD =
      quaternionBase r s t u + isolatedPerturbation s t := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [quaternionBase, isolatedPerturbation, r24IsolatedM,
        spectralBlocks, r24IsolatedA, r24QuaternionD, Matrix.one_apply] <;> ring
  rw [hsplit, Matrix.add_mulVec] at hk
  have he := eq_neg_of_add_eq_zero_left hk
  have hq := quaternion_norm r s t u v
  rw [he] at hq
  have hn : squareNorm (-(isolatedPerturbation s t *ᵥ v)) =
      squareNorm (isolatedPerturbation s t *ᵥ v) := by simp [squareNorm]
  rw [hn] at hq
  have hb := isolated_perturbation_bound r s t u v
  have hp : 0 < (r^2+s^2+t^2+u^2)*squareNorm v := by
    apply mul_pos _ (squareNorm_pos v hv)
    rcases hne with h | h | h | h <;>
      nlinarith [sq_pos_of_ne_zero h, sq_nonneg r, sq_nonneg s, sq_nonneg t,
        sq_nonneg u]
  nlinarith

/-- In particular equation (10) is a division triple. -/
theorem r24_isolated_triple_division (r s t : ℝ)
    (hne : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) :
    (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • r24IsolatedM +
      t • r24IsolatedA).det ≠ 0 := by
  simpa using r24_isolated_four_space_division r s t 0 (by tauto)

/-- No four-dimensional linear pullback can be strictly definite.
The imported null-vector proof uses kernels of maps from dimension four to
three, followed by continuity between opposite-sign vectors. -/
theorem pfaffian_pullback_not_definite
    (L : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ) :
    ¬ (∀ x, x ≠ 0 → 0 < pfaffian (L x)) ∧
    ¬ (∀ x, x ≠ 0 → pfaffian (L x) < 0) := by
  obtain ⟨x, hx, hq⟩ := pfaffian_has_real_zero_on_four_space L
  constructor <;> intro h <;> have hh := h x hx <;> rw [hq] at hh <;> linarith

/-- Literal Frobenius squares for the two perturbation matrices in (8). -/
theorem r24_frobenius_certificate :
    (∑ i : Fin 4, ∑ j : Fin 4,
      (r24IsolatedM i j - spectralBlocks 0 1 0 (-1) i j)^2) +
    (∑ i : Fin 4, ∑ j : Fin 4,
      (r24IsolatedA i j -
        (!![0,0,1,0; 0,0,0,1; -1,0,0,0; 0,-1,0,0] :
          Matrix (Fin 4) (Fin 4) ℝ) i j)^2) = 3/50 := by
  norm_num [Fin.sum_univ_succ, r24IsolatedM, spectralBlocks, r24IsolatedA]

/-- Uniqueness in real projective coordinates, without selecting a quotient model. -/
theorem r24_unique_projective_zero (X Y Z T : ℝ)
    (hne : X ≠ 0 ∨ Y ≠ 0 ∨ Z ≠ 0 ∨ T ≠ 0)
    (hq : pfaffian (skewForm (quadricOmega X Y Z T) r24IsolatedA) = 0) :
    ∃ k : ℝ, k ≠ 0 ∧
      (![X,Y,Z,T] : Fin 4 → ℝ) = k • ![1,0,-1,0] := by
  obtain ⟨rfl, rfl, rfl⟩ := (r24_isolated_zero_iff X Y Z T).mp hq
  refine ⟨X, by simpa using hne, ?_⟩
  ext i; fin_cases i <;> simp

/-- Every point on this quadric has zero skew matrix, so no rank-two chart exists. -/
theorem r24_all_quadric_points_common (X Y Z T : ℝ)
    (hq : pfaffian (skewForm (quadricOmega X Y Z T) r24IsolatedA) = 0) :
    skewForm (quadricOmega X Y Z T) r24IsolatedA = 0 := by
  obtain ⟨rfl, rfl, rfl⟩ := (r24_isolated_zero_iff X Y Z T).mp hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [skewForm, quadricOmega, r24IsolatedA, Matrix.mul_apply,
      Fin.sum_univ_succ] <;> ring


end Maxrank444.Real.Div443
