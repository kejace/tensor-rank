module

public import Maxrank444.Real.NonSymmetricConeVBRank8
import Mathlib.Tactic

/-!
Exact axis-family data for R54, with the unnormalized direction `h` kept
separate from the normalized Lorentz direction. These algebraic lemmas do
not yet establish the universal rank bound: inertia, cleared Krylov
identities and application of the full A6 criterion remain to be assembled.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.AxisOvaloid
open Matrix Polynomial Filter
open scoped BigOperators Topology

abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ
abbrev Vec := Fin 4 → ℝ

/-- Symmetric part with one negative eigenvalue. -/
def diagonalPart (a b c d : ℝ) : Mat := diagonal ![a,b,c,-d]

/-- The three coordinate-axis skew models. -/
def modelI (a b c d t : ℝ) : Mat := diagonalPart a b c d + leftQuat t 0 0

def modelJ (a b c d t : ℝ) : Mat := diagonalPart a b c d + leftQuat 0 t 0

def modelK (a b c d t : ℝ) : Mat := diagonalPart a b c d + leftQuat 0 0 t

/-- Multiplication of the axis-k model by the inverse of R_k. -/
def pencil (a b c d t : ℝ) : Mat := -quaternionRk * modelK a b c d t

/-- The two-parameter family of symmetrizers; μ enters its shift form. -/
def omega (a b c d β : ℝ) : Mat :=
  !![a*c,0,0,β; 0,a*b,β,0; 0,β,-a*c,0; β,0,0,c*d]

def s : Vec := ![1,0,2,0]
def k : Vec := ![1,0,0,0]

def energy (a c t β μ : ℝ) : ℝ := a*c*(3*μ+5*t)-β*(a+4*c)

def shift (a b c d t β μ : ℝ) : Mat :=
  omega a b c d β * (pencil a b c d t - μ • 1)

/-- Unnormalized feedback direction h, not the vector u of Theorem A. -/
def direction (a b c d t μ : ℝ) : Vec :=
  (pencil a b c d t - μ • 1) *ᵥ s

/-- t₂ times the rational feedback matrix. -/
def clearedFeedback (a b c d t β μ : ℝ) : Mat :=
  energy a c t β μ • pencil a b c d t -
    vecMulVec (direction a b c d t μ)
      (omega a b c d β *ᵥ direction a b c d t μ)

/-- The strictly positive factor controlling the generator Krylov determinant. -/
def g2 (a b c d t : ℝ) : ℝ := (4*t^2+b*c-a*d)^2+4*a*b*c*d

/-- The remaining cyclicity factor. -/
def g3 (a b c d t β μ : ℝ) : ℝ :=
  -(a^2*c*d*μ+a^2*c*d*t+a*b*β*c+a*b*c^2*μ-a*b*c^2*t-a*β*c*d+
    a*β*μ^2+2*a*β*μ*t+a*β*t^2+2*a*c*μ^2*t-2*a*c*t^3+
    β*c*μ^2-2*β*c*μ*t+β*c*t^2)

/-- The Vandermonde nondegeneracy factor. -/
def g5 (a b c d t β μ : ℝ) : ℝ :=
  a^2*β*d-3*a^2*c*d*μ-a^2*c*d*t+a*b*β*c-3*a*b*c^2*μ+
    11*a*b*c^2*t+4*a*β*c*d+4*a*β*μ*t+20*a*c*μ*t^2+
    12*a*c*t^3+4*b*β*c^2+16*β*c*μ*t

public theorem pencil_entries (a b c d t : ℝ) :
    pencil a b c d t = !![t,0,0,-d; 0,-t,-c,0; 0,b,-t,0; -a,0,0,t] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pencil, modelK, diagonalPart, leftQuat, quaternionRk,
      Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply]

public theorem omega_symmetric (a b c d β : ℝ) :
    (omega a b c d β).transpose = omega a b c d β := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem pencil_selfadjoint (a b c d t β : ℝ) :
    (pencil a b c d t).transpose * omega a b c d β =
      omega a b c d β * pencil a b c d t := by
  rw [pencil_entries]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

public theorem omega_det (a b c d β : ℝ) :
    (omega a b c d β).det = -(a*c^2*d-β^2)*(a^2*b*c+β^2) := by
  rw [Matrix.det_succ_row_zero]
  simp [omega, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

public theorem pencil_shift_det (a b c d t μ : ℝ) :
    (pencil a b c d t - μ • 1).det =
      ((μ-t)^2-a*d)*(b*c+(μ+t)^2) := by
  rw [pencil_entries, Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove, Matrix.one_apply]
  ring

public theorem skewY_entries (a b c d β : ℝ) :
    omega a b c d β * quaternionRj - quaternionRj.transpose * omega a b c d β =
      !![0,0,0,0; 0,0,0,-(a*b+c*d); 0,0,0,0; 0,a*b+c*d,0,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega, quaternionRj, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

public theorem skewY_kernels (a b c d β : ℝ) :
    let Q := omega a b c d β * quaternionRj -
      quaternionRj.transpose * omega a b c d β
    Q *ᵥ s = 0 ∧ Q *ᵥ k = 0 := by
  dsimp only
  rw [skewY_entries]
  constructor <;> ext i <;> fin_cases i <;>
    simp [s, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

public theorem skewY_ne_zero (a b c d β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    omega a b c d β * quaternionRj -
      quaternionRj.transpose * omega a b c d β ≠ 0 := by
  rw [skewY_entries]
  intro hz
  have he := congrFun (congrFun hz 1) 3
  change -(a*b+c*d) = 0 at he
  nlinarith [mul_pos ha hb, mul_pos hc hd]

public theorem transversality (a b c d β : ℝ) :
    k ⬝ᵥ ((omega a b c d β * (-quaternionRi) -
      (-quaternionRi).transpose * omega a b c d β) *ᵥ s) = 4*β := by
  simp [k, s, omega, quaternionRi, Matrix.mul_apply, Matrix.mulVec,
    dotProduct, Fin.sum_univ_four]
  ring

public theorem s_omega_pairing (a b c d β : ℝ) :
    s ⬝ᵥ (omega a b c d β *ᵥ s) = -3*a*c := by
  simp [s, omega, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

public theorem shift_entries (a b c d t β μ : ℝ) :
    shift a b c d t β μ =
      !![-a*(β+c*(μ-t)),0,0,-(a*c*d+β*(μ-t));
        0,b*(β-a*(μ+t)),-(a*b*c+β*(μ+t)),0;
        0,-(a*b*c+β*(μ+t)),c*(a*(μ+t)-β),0;
        -(a*c*d+β*(μ-t)),0,0,-d*(β+c*(μ-t))] := by
  unfold shift
  rw [pencil_entries]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply] <;> ring

public theorem energy_identity (a b c d t β μ : ℝ) :
    s ⬝ᵥ (shift a b c d t β μ *ᵥ s) = energy a c t β μ := by
  rw [shift_entries]
  simp [s, energy, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

public theorem block03_det (a b c d t β μ : ℝ) :
    let S := shift a b c d t β μ
    S 0 0 * S 3 3 - S 0 3 ^ 2 =
      ((μ-t)^2-a*d)*(a*c^2*d-β^2) := by
  simp [shift_entries]
  ring

public theorem block12_det (a b c d t β μ : ℝ) :
    let S := shift a b c d t β μ
    S 1 1 * S 2 2 - S 1 2 ^ 2 =
      -(b*c*(β-a*(μ+t))^2+(a*b*c+β*(μ+t))^2) := by
  simp [shift_entries]
  ring

public theorem g2_positive (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    0 < g2 a b c d t := by
  unfold g2
  positivity

public theorem g5_symmetric (a b c d β μ : ℝ) :
    g5 a b c d 0 β μ = -(a*d+b*c)*energy a c 0 β μ := by
  unfold g5 energy
  ring

/-- The exact coefficient of μ² in G₃, as a polynomial in μ. -/
def leading3 (a c t β : ℝ) : ℝ := -(a+c)*β-2*a*c*t

/-- The exact coefficient of μ in G₅. -/
def leading5 (a b c d t β : ℝ) : ℝ :=
  -3*a*c*(a*d+b*c)+4*β*t*(a+4*c)+20*a*c*t^2

public theorem g3_quadratic (a b c d t β μ : ℝ) :
    g3 a b c d t β μ = leading3 a c t β * μ^2 +
      (-a^2*c*d-a*b*c^2-2*a*β*t+2*β*c*t)*μ + g3 a b c d t β 0 := by
  unfold g3 leading3
  ring

public theorem g5_affine (a b c d t β μ : ℝ) :
    g5 a b c d t β μ = leading5 a b c d t β * μ + g5 a b c d t β 0 := by
  unfold g5 leading5
  ring

private theorem affine_pair (m q x y : ℝ) (hm : m ≠ 0) (hxy : x ≠ y) :
    m*x+q ≠ 0 ∨ m*y+q ≠ 0 := by
  by_contra h
  have hx : m*x+q = 0 := not_ne_iff.mp (fun hx => h (Or.inl hx))
  have hy : m*y+q = 0 := not_ne_iff.mp (fun hy => h (Or.inr hy))
  apply hxy
  exact mul_left_cancel₀ hm (by linarith : m*x = m*y)

private theorem leading3_pair (a c t x y : ℝ) (ha : 0 < a) (hc : 0 < c)
    (hxy : x ≠ y) : leading3 a c t x ≠ 0 ∨ leading3 a c t y ≠ 0 := by
  simpa only [leading3, sub_eq_add_neg, neg_mul] using
    affine_pair (-(a+c)) (-2*a*c*t) x y (neg_ne_zero.mpr (by positivity)) hxy

private theorem leading5_pair (a b c d t x y : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (hxy : x ≠ y) :
    leading5 a b c d t x ≠ 0 ∨ leading5 a b c d t y ≠ 0 := by
  by_cases ht : t = 0
  · subst t
    left
    have hp : 0 < 3*a*c*(a*d+b*c) := by positivity
    simpa [leading5] using neg_ne_zero.mpr hp.ne'
  · have hm : 4*t*(a+4*c) ≠ 0 := by
      exact mul_ne_zero (mul_ne_zero (by norm_num) ht) (by positivity)
    convert affine_pair (4*t*(a+4*c))
      (-3*a*c*(a*d+b*c)+20*a*c*t^2) x y hm hxy using 1 <;>
      unfold leading5 <;> ring_nf

/-- Three choices inside any negative interval suffice to avoid both affine
leading-coefficient zero sets. This keeps both free parameters available. -/
public theorem exists_beta_good (a b c d t r : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (hr : 0 < r) :
    ∃ β : ℝ, -r < β ∧ β < 0 ∧
      leading3 a c t β ≠ 0 ∧ leading5 a b c d t β ≠ 0 := by
  have h12 : -r/2 ≠ -r/3 := by linarith
  have h13 : -r/2 ≠ -r/4 := by linarith
  have h23 : -r/3 ≠ -r/4 := by linarith
  have p12 := leading3_pair a c t _ _ ha hc h12
  have p13 := leading3_pair a c t _ _ ha hc h13
  have p23 := leading3_pair a c t _ _ ha hc h23
  have q12 := leading5_pair a b c d t _ _ ha hb hc hd h12
  have q13 := leading5_pair a b c d t _ _ ha hb hc hd h13
  have q23 := leading5_pair a b c d t _ _ ha hb hc hd h23
  have hh : (leading3 a c t (-r/2) ≠ 0 ∧ leading5 a b c d t (-r/2) ≠ 0) ∨
      (leading3 a c t (-r/3) ≠ 0 ∧ leading5 a b c d t (-r/3) ≠ 0) ∨
      (leading3 a c t (-r/4) ≠ 0 ∧ leading5 a b c d t (-r/4) ≠ 0) := by
    tauto
  rcases hh with hh | hh | hh
  · exact ⟨-r/2, by linarith, by linarith, hh⟩
  · exact ⟨-r/3, by linarith, by linarith, hh⟩
  · exact ⟨-r/4, by linarith, by linarith, hh⟩

/-- For a good β, all sufficiently large μ avoid both exceptional factors.
This is an exact polynomial argument, with no sampling or numerical roots. -/
public theorem eventually_g3_g5_ne_zero (a b c d t β : ℝ)
    (h3 : leading3 a c t β ≠ 0) (h5 : leading5 a b c d t β ≠ 0) :
    ∀ᶠ μ : ℝ in atTop, g3 a b c d t β μ ≠ 0 ∧ g5 a b c d t β μ ≠ 0 := by
  let p : Polynomial ℝ := C (leading3 a c t β) * X^2 +
    C (-a^2*c*d-a*b*c^2-2*a*β*t+2*β*c*t) * X + C (g3 a b c d t β 0)
  let q : Polynomial ℝ := C (leading5 a b c d t β) * X + C (g5 a b c d t β 0)
  have hp : p ≠ 0 := by
    intro hz
    have he := congrArg (fun f : Polynomial ℝ => f.coeff 2) hz
    simp only [p, Polynomial.coeff_add, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_C] at he
    norm_num at he
    exact h3 he
  have hq : q ≠ 0 := by
    intro hz
    have he := congrArg (fun f : Polynomial ℝ => f.coeff 1) hz
    simp [q] at he
    exact h5 he
  filter_upwards [Polynomial.eventually_atTop_not_isRoot hp,
    Polynomial.eventually_atTop_not_isRoot hq] with μ hpμ hqμ
  constructor
  · rw [g3_quadratic]
    simpa [Polynomial.IsRoot, p] using hpμ
  · rw [g5_affine]
    simpa [Polynomial.IsRoot, q] using hqμ

/-- Universal existence in the open admissible region, including avoidance of
G₂, G₃ and G₅. This proves the parameter-selection part of Theorem S. -/
public theorem exists_admissible_parameters (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ∃ β μ : ℝ, β < 0 ∧ β^2 < a*c^2*d ∧
      Real.sqrt (a*d) < μ-t ∧ 0 < energy a c t β μ ∧
      g2 a b c d t ≠ 0 ∧ g3 a b c d t β μ ≠ 0 ∧ g5 a b c d t β μ ≠ 0 := by
  have had : 0 < a*d := mul_pos ha hd
  have hr : 0 < c*Real.sqrt (a*d) := mul_pos hc (Real.sqrt_pos.mpr had)
  obtain ⟨β, hβr, hβ, h3, h5⟩ := exists_beta_good a b c d t _ ha hb hc hd hr
  have hβsq : β^2 < a*c^2*d := by
    have hs := Real.sq_sqrt had.le
    have hp := mul_pos (by linarith : 0 < β+c*Real.sqrt (a*d))
      (by linarith : 0 < c*Real.sqrt (a*d)-β)
    nlinarith [sq_nonneg (c*Real.sqrt (a*d))]
  let L := max (t+Real.sqrt (a*d)) ((β*(a+4*c)/(a*c)-5*t)/3)
  have hev := (eventually_g3_g5_ne_zero a b c d t β h3 h5).and
    (eventually_gt_atTop L)
  obtain ⟨μ, hμ, hμL⟩ := hev.exists
  have hbound₁ : t+Real.sqrt (a*d) < μ := lt_of_le_of_lt (le_max_left _ _) hμL
  have hbound₂ : (β*(a+4*c)/(a*c)-5*t)/3 < μ :=
    lt_of_le_of_lt (le_max_right _ _) hμL
  have hac : 0 < a*c := mul_pos ha hc
  have he : 0 < energy a c t β μ := by
    have hh : β*(a+4*c)/(a*c) < 3*μ+5*t := by linarith
    have hh' := (div_lt_iff₀ hac).mp hh
    unfold energy
    nlinarith
  exact ⟨β, μ, hβ, hβsq, by linarith, he,
    (g2_positive a b c d t ha hb hc hd).ne', hμ⟩

/-- Signed permutation carrying the i-axis skew part to the k-axis. -/
def transportI : Mat := !![0,0,-1,0; 1,0,0,0; 0,-1,0,0; 0,0,0,1]

/-- Signed permutation carrying the j-axis skew part to the k-axis. -/
def transportJ : Mat := !![0,-1,0,0; 0,0,1,0; 1,0,0,0; 0,0,0,-1]

public theorem transportI_orthogonal : transportI * transportI.transpose = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [transportI, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

public theorem transportJ_orthogonal : transportJ * transportJ.transpose = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [transportJ, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

public theorem transportI_model (a b c d t : ℝ) :
    transportI * modelI a b c d t * transportI.transpose = modelK c a b d (-t) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [transportI, modelI, modelK, diagonalPart, leftQuat,
      Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.diagonal_apply]

public theorem transportJ_model (a b c d t : ℝ) :
    transportJ * modelJ a b c d t * transportJ.transpose = modelK b c a d (-t) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [transportJ, modelJ, modelK, diagonalPart, leftQuat,
      Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.diagonal_apply]

/-- The second block is indefinite for every β and μ, without a genericity
hypothesis. -/
public theorem block12_det_negative (a b c d t β μ : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    let S := shift a b c d t β μ
    S 1 1 * S 2 2 - S 1 2 ^ 2 < 0 := by
  dsimp only
  rw [block12_det]
  have hp : 0 < b*c*(β-a*(μ+t))^2+(a*b*c+β*(μ+t))^2 := by
    by_cases hz : β-a*(μ+t) = 0
    · have hβ : β = a*(μ+t) := sub_eq_zero.mp hz
      have hh : 0 < a*b*c+β*(μ+t) := by
        rw [hβ]
        nlinarith [mul_pos (mul_pos ha hb) hc,
          mul_nonneg ha.le (sq_nonneg (μ+t))]
      exact add_pos_of_nonneg_of_pos (by positivity) (sq_pos_of_pos hh)
    · exact add_pos_of_pos_of_nonneg
        (mul_pos (mul_pos hb hc) (sq_pos_of_ne_zero hz)) (sq_nonneg _)
  exact neg_neg_of_pos hp

/-- The two scalar Sylvester tests for the negative block. -/
public theorem block03_negative_tests (a b c d t β μ : ℝ)
    (ha : 0 < a) (hh : 0 < β+c*(μ-t))
    (hm : a*d < (μ-t)^2) (hβ : β^2 < a*c^2*d) :
    let S := shift a b c d t β μ
    S 0 0 < 0 ∧ 0 < S 0 0 * S 3 3 - S 0 3 ^ 2 := by
  constructor
  · rw [shift_entries]
    change -a*(β+c*(μ-t)) < 0
    exact mul_neg_of_neg_of_pos (neg_neg_of_pos ha) hh
  · rw [block03_det]
    exact mul_pos (sub_pos.mpr hm) (sub_pos.mpr hβ)

public theorem omega_det_ne_zero (a b c d β : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hβ : β^2 < a*c^2*d) :
    (omega a b c d β).det ≠ 0 := by
  rw [omega_det]
  have hp : 0 < a^2*b*c+β^2 := by positivity
  exact mul_ne_zero (neg_ne_zero.mpr (sub_pos.mpr hβ).ne') hp.ne'

/-- The signed i-axis transport preserves the right quaternion slice space,
with an explicit cyclic permutation of its three generators. -/
public theorem transportI_right :
    transportI * quaternionRi * transportI.transpose = quaternionRk ∧
    transportI * quaternionRj * transportI.transpose = quaternionRi ∧
    transportI * quaternionRk * transportI.transpose = quaternionRj := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [transportI, quaternionRi, quaternionRk, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  · constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [transportI, quaternionRi, quaternionRj, quaternionRk, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four]

/-- The signed j-axis transport gives the other cyclic permutation. -/
public theorem transportJ_right :
    transportJ * quaternionRi * transportJ.transpose = quaternionRj ∧
    transportJ * quaternionRj * transportJ.transpose = quaternionRk ∧
    transportJ * quaternionRk * transportJ.transpose = quaternionRi := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [transportJ, quaternionRi, quaternionRj, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  · constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [transportJ, quaternionRi, quaternionRj, quaternionRk, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four]

end Maxrank444.Real.AxisOvaloid
