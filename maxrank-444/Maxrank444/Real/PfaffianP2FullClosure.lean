module

public import Maxrank444.Real.Div443Pfaffian
public import Maxrank444.Real.RealInvariantPlaneFinal
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Tactic

/-!
# Exact algebra for the R19/R20 P2 closure argument

This file records kernel-checked algebraic parts of the audited argument.
It does not yet prove the global persistent-P2 reduction: the cyclic-centralizer,
projective cubic, normal-form existence, and switching-support arguments still
need to be connected to these identities. In particular a normal-form hypothesis
below is explicit, rather than being silently deduced from division.

R20 uses `F = 0`, not `F > 0`, at rank three. Its determinant obstruction forces
`k = 0` or `u = v = 0`; the degeneracy step is essential.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.PfaffianP2

open Matrix
open Maxrank444.Real.Div443

abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

/-- Commutator convention of R19 and R20. -/
def comm (A B : Mat) : Mat := A * B - B * A

/-- The complex structure in interleaved real coordinates. -/
def J₀ : Mat := !![0, -1, 0, 0; 1, 0, 0, 0; 0, 0, 0, -1; 0, 0, 1, 0]

/-- The normalized symmetric form in R20 (3). -/
def omega : Mat := diagonal ![1, -1, 1, -1]

/-- Realification of `P z + H conjugate(z)` in R20 (3). -/
def normalB (k u v f g : ℝ) : Mat :=
  !![k+u, -v, f, -g-1;
     v, -k+u, g-1, f;
     f, 1-g, -k-u, v;
     g+1, f, -v, k-u]

/-- Intermediate square, keeping the cubic commutator calculation small. -/
def squareB (k u v f g : ℝ) : Mat :=
  !![f^2-v^2-(g+1)^2+(k+u)^2, -2*f*g-2*u*v, 2*v, -2*k*(g+1);
     2*f*g+2*u*v, f^2-v^2-(g-1)^2+(k-u)^2, 2*k*(1-g), -2*v;
     2*v, 2*k*(g-1), f^2-v^2-(g-1)^2+(k+u)^2, -2*f*g-2*u*v;
     2*k*(g+1), -2*v, 2*f*g+2*u*v, f^2-v^2-(g+1)^2+(k-u)^2]

theorem normalB_square (k u v f g : ℝ) :
    normalB k u v f g * normalB k u v f g = squareB k u v f g := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [normalB, squareB, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Four coefficient matrices, ordered `a, b₂, b₃, c₃`. -/
def coefficients (B : Mat) : Fin 4 → Mat :=
  ![omega * comm J₀ B, omega * comm J₀ (B*B),
    omega * (comm (J₀*J₀) (B*B) + (J₀*B)*(J₀*B) - (B*J₀)*(B*J₀)),
    omega * comm J₀ (B*B*B)]

/-- Upper-triangular coordinate order `(01,02,03,12,13,23)`. -/
def skewCoordinates (A : Mat) : Fin 6 → ℝ :=
  ![A 0 1, A 0 2, A 0 3, A 1 2, A 1 3, A 2 3]

/-- Exact polynomial coordinate matrix of the four commutators. -/
def C (k u v f g : ℝ) : Matrix (Fin 6) (Fin 4) ℝ :=
  !![2*k, 4*(-g+k*u), -4*(f+k*v),
      2*(f^2*k+2*f*v-3*g^2*k-2*g*u+k^3+3*k*u^2-k*v^2-3*k);
     2, 4*g*k, 4*f*k, 2*(f^2-3*g^2+3*k^2+u^2-3*v^2-1);
     0, 4*v, 4*u, 4*k*(f*u+g*v);
     0, -4*v, -4*u, -4*k*(f*u+g*v);
     2, 4*g*k, 4*f*k, 2*(f^2-3*g^2+3*k^2+u^2-3*v^2-1);
     -2*k, 4*(g+k*u), -4*(-f+k*v),
      -2*(f^2*k-2*f*v-3*g^2*k+2*g*u+k^3+3*k*u^2-k*v^2-3*k)]

set_option maxHeartbeats 1600000 in
theorem coefficients_coordinates (k u v f g : ℝ) (i : Fin 6) (j : Fin 4) :
    skewCoordinates (coefficients (normalB k u v f g) j) i = C k u v f g i j := by
  fin_cases i <;> fin_cases j <;>
    simp only [coefficients, normalB_square] <;>
    simp [skewCoordinates, normalB, squareB, omega, J₀, comm,
      C, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

theorem complex_structure_square : J₀ * J₀ = -1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [J₀, Matrix.mul_apply, Fin.sum_univ_four]

theorem normalB_selfAdjoint (k u v f g : ℝ) :
    omega * normalB k u v f g = (normalB k u v f g).transpose * omega := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega, normalB, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Pfaffian in six-coordinate notation. -/
def q (x : Fin 6 → ℝ) : ℝ := x 0*x 5-x 1*x 4+x 2*x 3

/-- Polarization with the convention `beta(x,x) = 2 q(x)`. -/
def beta (x y : Fin 6 → ℝ) : ℝ :=
  x 0*y 5+y 0*x 5-x 1*y 4-y 1*x 4+x 2*y 3+y 2*x 3

theorem q_coordinates (A : Mat) : q (skewCoordinates A) = pfaffian A := by
  rfl

theorem beta_self (x : Fin 6 → ℝ) : beta x x = 2 * q x := by
  dsimp [beta, q]
  ring

/-- Polynomial `F` of R20 (4). -/
def F (k u v f g : ℝ) : ℝ :=
  k^2*(u^2+v^2)*(u^2+v^2-k^2-1) +
    (k^2+1)*(k^2*(f*u+g*v)^2-(f*v-g*u)^2)

/-- Gram matrix of `a,b₂,b₃` for the polarized Pfaffian. -/
def G (k u v f g : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i j => beta (fun r => C k u v f g r i.castSucc)
    (fun r => C k u v f g r j.castSucc)

theorem gram_entries (k u v f g : ℝ) :
    G k u v f g =
      !![-8*(k^2+1), 0, 0;
         0, 32*(-g^2*k^2-g^2+k^2*u^2-v^2),
           -32*(f*g*k^2+f*g+k^2*u*v+u*v);
         0, -32*(f*g*k^2+f*g+k^2*u*v+u*v),
           32*(-f^2*k^2-f^2+k^2*v^2-u^2)] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [G, beta, C] <;> ring

/-- The audited Gram determinant identity, computed from actual commutators. -/
theorem gram_determinant (k u v f g : ℝ) :
    (G k u v f g).det =
      8192*(k^2+1)*(F k u v f g+k^2*(k^2+1)*(u^2+v^2)) := by
  rw [gram_entries]
  simp [Matrix.det_fin_three, F]
  ring

/-- The four-row minor singled out in R20 (4). -/
def rankMinor (k u v f g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (C k u v f g).submatrix ![0, 1, 2, 5] id

theorem rank_minor_identity (k u v f g : ℝ) :
    (rankMinor k u v f g).det = 256 * F k u v f g := by
  rw [Matrix.det_succ_row_zero]
  simp [rankMinor, C, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, F]
  ring

theorem pfaffian_a (k u v f g : ℝ) :
    q (fun r => C k u v f g r 0) = -4*(k^2+1) := by
  simp [q, C]
  ring

theorem pfaffian_a_negative (k u v f g : ℝ) :
    q (fun r => C k u v f g r 0) < 0 := by
  rw [pfaffian_a]
  nlinarith [sq_nonneg k]

/-- Positive `F` is sufficient for positivity, but is not the rank-three case. -/
theorem gram_positive_of_F_positive (k u v f g : ℝ) (hF : 0 < F k u v f g) :
    0 < (G k u v f g).det := by
  rw [gram_determinant]
  positivity

/-- The sign/minor part of the rank-three argument, including its zero cases. -/
theorem rank_three_degeneracy (k u v f g : ℝ)
    (hminor : (rankMinor k u v f g).det = 0)
    (hgram : (G k u v f g).det ≤ 0) :
    (u = 0 ∧ v = 0) ∨ (k = 0 ∧ f*v-g*u = 0) := by
  have hF : F k u v f g = 0 := by
    rw [rank_minor_identity] at hminor
    linarith
  have hprod : k^2*(u^2+v^2) = 0 := by
    rw [gram_determinant, hF, zero_add] at hgram
    have hp : 0 < 8192*(k^2+1)^2 := by positivity
    have hn : 0 ≤ k^2*(u^2+v^2) := by positivity
    have he : 8192*(k^2+1)^2*(k^2*(u^2+v^2)) ≤ 0 := by
      nlinarith only [hgram]
    nlinarith only [he, hp, hn]
  rcases mul_eq_zero.mp hprod with hk | huv
  · right
    have hk0 : k = 0 := by nlinarith [sq_nonneg k]
    refine ⟨hk0, ?_⟩
    simp [F, hk0] at hF
    nlinarith [sq_nonneg (f*v-g*u)]
  · left
    constructor <;> nlinarith [sq_nonneg u, sq_nonneg v]

/-- When `u=v=0`, two column generators suffice, without divisions. -/
theorem rank_le_two_of_uv_zero (k f g : ℝ) : (C k 0 0 f g).rank ≤ 2 := by
  let X : Matrix (Fin 6) (Fin 2) ℝ := !![1,0; 0,1; 0,0; 0,0; 0,1; -1,0]
  let Y : Matrix (Fin 2) (Fin 4) ℝ :=
    !![2*k, -4*g, -4*f, 2*k*(f^2-3*g^2+k^2-3);
       2, 4*g*k, 4*f*k, 2*(f^2-3*g^2+3*k^2-1)]
  have he : C k 0 0 f g = X * Y := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [C, X, Y, Matrix.mul_apply, Fin.sum_univ_two] <;> ring
  rw [he]
  exact (Matrix.rank_mul_le_left X Y).trans (Matrix.rank_le_width X)

/-- The second degenerate alternative also has rank at most two.
Only the nonzero `u` branch uses a division; the `u=0` case is separate. -/
theorem rank_le_two_of_k_zero (u v f g : ℝ) (hz : f*v-g*u = 0) :
    (C 0 u v f g).rank ≤ 2 := by
  by_cases hu : u = 0
  · subst u
    by_cases hv : v = 0
    · subst v
      exact rank_le_two_of_uv_zero 0 f g
    have hf : f = 0 := (mul_eq_zero.mp (by simpa using hz)).resolve_right hv
    subst f
    let X : Matrix (Fin 6) (Fin 2) ℝ :=
      !![0,-4*g; 2,0; 0,4*v; 0,-4*v; 2,0; 0,4*g]
    let Y : Matrix (Fin 2) (Fin 4) ℝ :=
      !![1,0,0,-3*g^2-3*v^2-1; 0,1,0,0]
    have he : C 0 0 v 0 g = X * Y := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [C, X, Y, Matrix.mul_apply, Fin.sum_univ_two]
    rw [he]
    exact (Matrix.rank_mul_le_left X Y).trans (Matrix.rank_le_width X)
  · let X : Matrix (Fin 6) (Fin 2) ℝ :=
      !![0,-4*f; 2,0; 0,4*u; 0,-4*u; 2,0; 0,4*f]
    let Y : Matrix (Fin 2) (Fin 4) ℝ :=
      !![1,0,0,f^2-3*g^2+u^2-3*v^2-1; 0,v/u,1,0]
    have he : C 0 u v f g = X * Y := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [C, X, Y, Matrix.mul_apply, Fin.sum_univ_two] <;>
        field_simp [hu] <;> nlinarith [hz]
    rw [he]
    exact (Matrix.rank_mul_le_left X Y).trans (Matrix.rank_le_width X)

theorem rank_minor_zero_of_rank_three (k u v f g : ℝ)
    (hr : (C k u v f g).rank = 3) : (rankMinor k u v f g).det = 0 := by
  by_contra hn
  have hd := Matrix.rank_of_det_ne_zero hn
  have hb := Matrix.rank_submatrix_le (C k u v f g) (![0,1,2,5] : Fin 4 → Fin 6) id
  change (rankMinor k u v f g).rank ≤ (C k u v f g).rank at hb
  rw [hd, hr] at hb
  norm_num at hb

/-- The finite normal-form rank obstruction. No spectral reduction is assumed
implicitly: this statement concerns exactly the displayed coefficient matrix. -/
theorem rank_three_normalForm_impossible (k u v f g : ℝ)
    (hr : (C k u v f g).rank = 3) (hgram : (G k u v f g).det ≤ 0) : False := by
  rcases rank_three_degeneracy k u v f g
    (rank_minor_zero_of_rank_three k u v f g hr) hgram with huv | hk
  · obtain ⟨rfl, rfl⟩ := huv
    have hb := rank_le_two_of_uv_zero k f g
    omega
  · obtain ⟨rfl, hz⟩ := hk
    have hb := rank_le_two_of_k_zero u v f g hz
    omega

/-- The quadratic form of the Gram matrix really is the polarized Pfaffian
on combinations of the first three commutator columns. -/
theorem gram_quadratic (k u v f g : ℝ) (x : Fin 3 → ℝ) :
    x ⬝ᵥ (G k u v f g *ᵥ x) =
      2 * q (C k u v f g *ᵥ ![x 0, x 1, x 2, 0]) := by
  rw [gram_entries]
  simp [q, C, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four]
  ring

theorem gram_det_nonpositive (k u v f g : ℝ)
    (hq : ∀ x : Fin 4 → ℝ, q (C k u v f g *ᵥ x) ≤ 0) :
    (G k u v f g).det ≤ 0 := by
  have hs : (-G k u v f g).IsHermitian := by
    change (-G k u v f g).conjTranspose = -G k u v f g
    ext i j
    fin_cases i <;> fin_cases j <;> simp [gram_entries, Matrix.conjTranspose_apply]
  have hp : (-G k u v f g).PosSemidef := by
    apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg hs
    intro x
    have hh := hq ![x 0, x 1, x 2, 0]
    have he := gram_quadratic k u v f g x
    have hn : 0 ≤ -(x ⬝ᵥ (G k u v f g *ᵥ x)) := by linarith
    simpa only [Matrix.neg_mulVec, dotProduct_neg, star_trivial] using hn
  have hd := hp.det_nonneg
  rw [Matrix.det_neg] at hd
  norm_num at hd
  linarith

/-- R20's rank-three exclusion after its normal form has been established. -/
theorem p2_rank3_normalForm_impossible (k u v f g : ℝ)
    (hr : (C k u v f g).rank = 3)
    (hq : ∀ x : Fin 4 → ℝ, q (C k u v f g *ᵥ x) ≤ 0) : False :=
  rank_three_normalForm_impossible k u v f g hr (gram_det_nonpositive k u v f g hq)

/-- The residual for a *fixed* complex structure. This is not the exterior
system `R` in R19: identifying its vanishing requires the switching argument. -/
def complexResidual (A : Mat) : Fin 8 → ℝ :=
  ![A 0 1+A 1 0, A 0 0-A 1 1, A 0 3+A 1 2, A 0 2-A 1 3,
    A 2 1+A 3 0, A 2 0-A 3 1, A 2 3+A 3 2, A 2 2-A 3 3]

/-- Recover the complex matrix from a commuting real matrix. -/
def complexMatrix (A : Mat) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![⟨A 0 0, A 1 0⟩, ⟨A 0 2, A 1 2⟩;
     ⟨A 2 0, A 3 0⟩, ⟨A 2 2, A 3 2⟩]

theorem commutes_of_residual_zero (A : Mat) (h : complexResidual A = 0) :
    A * J₀ = J₀ * A := by
  have h0 := congrFun h (0 : Fin 8)
  have h1 := congrFun h (1 : Fin 8)
  have h2 := congrFun h (2 : Fin 8)
  have h3 := congrFun h (3 : Fin 8)
  have h4 := congrFun h (4 : Fin 8)
  have h5 := congrFun h (5 : Fin 8)
  have h6 := congrFun h (6 : Fin 8)
  have h7 := congrFun h (7 : Fin 8)
  simp [complexResidual] at h0 h1 h2 h3 h4 h5 h6 h7
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [J₀, Matrix.mul_apply, Fin.sum_univ_four] <;> linarith


theorem realify_complexMatrix (A : Mat) (h : A * J₀ = J₀ * A) :
    realify₂ (complexMatrix A) = A := by
  have h0 := congrArg (fun T : Mat => T 0 0) h
  have h1 := congrArg (fun T : Mat => T 0 1) h
  have h2 := congrArg (fun T : Mat => T 0 2) h
  have h3 := congrArg (fun T : Mat => T 0 3) h
  have h4 := congrArg (fun T : Mat => T 2 0) h
  have h5 := congrArg (fun T : Mat => T 2 1) h
  have h6 := congrArg (fun T : Mat => T 2 2) h
  have h7 := congrArg (fun T : Mat => T 2 3) h
  simp [J₀, Matrix.mul_apply, Fin.sum_univ_four] at h0 h1 h2 h3 h4 h5 h6 h7
  ext i j
  fin_cases i <;> fin_cases j <;> simp [realify₂, complexMatrix] <;> linarith


/-- Classification under the explicit, fixed-complex-structure residual
criterion; the rank-zero-to-residual reduction is a separate obligation. -/
theorem residual_zero_implies_M2C (W : Submodule ℝ Mat)
    (h : ∀ A ∈ W, complexResidual A = 0) :
    ∀ A ∈ W, A * J₀ = J₀ * A ∧ ∃ X : Matrix (Fin 2) (Fin 2) ℂ, realify₂ X = A := by
  intro A hA
  have hc := commutes_of_residual_zero A (h A hA)
  exact ⟨hc, complexMatrix A, realify_complexMatrix A hc⟩

/-- Actual connection to the existing universal complex-linear rank bound. -/
theorem commuting_slices_rank_le_eight (A : Fin 4 → Mat)
    (h : ∀ i, A i * J₀ = J₀ * A i) : Maxrank444.HasRankLe A 8 := by
  have hb := m2c_universal_rank_le_eight (fun i => complexMatrix (A i))
  have he : (fun i => realify₂ (complexMatrix (A i))) = A := by
    funext i
    exact realify_complexMatrix (A i) (h i)
  rwa [he] at hb

/-- Square-completion residual in R19's rank-four branch. -/
def squareResidual (M B : Mat) (u v : ℝ) : Mat :=
  B*B-u • B-v • (M*B+B*M)

def completed (M B : Mat) (u v : ℝ) : Mat := B-v • M-(u/2) • 1

theorem square_completion (M B : Mat) (u v : ℝ) :
    completed M B u v * completed M B u v =
      squareResidual M B u v + v^2 • (M*M) + (u*v) • M + (u^2/4) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [completed, squareResidual, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

theorem residual_commutator (M B : Mat) (u v : ℝ) :
    comm M (squareResidual M B u v) =
      comm M (B*B)-u • comm M B-v • comm (M*M) B := by
  simp only [comm, squareResidual, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul,
    Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc,
    smul_sub, smul_add]
  module

theorem residual_commutes (M B : Mat) (u v : ℝ)
    (h : comm M (B*B) = u • comm M B+v • comm (M*M) B) :
    comm M (squareResidual M B u v) = 0 := by
  rw [residual_commutator, h]
  abel

/-- Standard diagonal model for the quotient form in R19. -/
def signature32 (x : Fin 5 → ℝ) : ℝ :=
  x 0^2+x 1^2+x 2^2-x 3^2-x 4^2

/-- Projection to the negative two-space detects every nonpositive vector. -/
theorem signature32_zero_of_projection_zero (x : Fin 5 → ℝ)
    (hx : signature32 x ≤ 0) (h3 : x 3 = 0) (h4 : x 4 = 0) : x = 0 := by
  have hh : x 0^2+x 1^2+x 2^2 ≤ 0 := by simpa [signature32, h3, h4] using hx
  have h0 : x 0 = 0 := by nlinarith [sq_nonneg (x 1), sq_nonneg (x 2)]
  have h1 : x 1 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 2)]
  have h2 : x 2 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1)]
  ext i
  fin_cases i <;> assumption

/-- Every nonpositive subspace in signature `(3,2)` has dimension at most two. -/
theorem signature32_nonpositive_dimension (H : Submodule ℝ (Fin 5 → ℝ))
    (hH : ∀ x ∈ H, signature32 x ≤ 0) : Module.finrank ℝ H ≤ 2 := by
  let p : H →ₗ[ℝ] (Fin 2 → ℝ) :=
    { toFun := fun x => ![x.1 3, x.1 4]
      map_add' := by intros; ext i; fin_cases i <;> rfl
      map_smul' := by intros; ext i; fin_cases i <;> rfl }
  have hp : Function.Injective p := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro x hx
    have hz : p x = 0 := hx
    have h3 : x.1 3 = 0 := congrFun hz 0
    have h4 : x.1 4 = 0 := congrFun hz 1
    exact Subtype.ext (signature32_zero_of_projection_zero x.1 (hH _ x.2) h3 h4)
  simpa using p.finrank_le_finrank_of_injective hp

/-- Continuous odd real functions on a real projective line have a zero.
The circle parametrization avoids excluding the point at infinity. -/
theorem odd_projective_zero (f : (Fin 2 → ℝ) → ℝ) (hf : Continuous f)
    (ho : ∀ x, f (-x) = -f x) : ∃ x, x ≠ 0 ∧ f x = 0 := by
  let p : ℝ → Fin 2 → ℝ := fun t => ![Real.cos t, Real.sin t]
  have hp : Continuous p := by fun_prop
  have hc : Continuous (fun t => f (p t)) := hf.comp hp
  have hend : p Real.pi = -p 0 := by
    ext i
    fin_cases i <;> simp [p]
  have he : f (p Real.pi) = -f (p 0) := by rw [hend, ho]
  obtain ⟨t, ht⟩ : ∃ t : ℝ, f (p t) = 0 := by
    rcases le_total (f (p 0)) 0 with h | h
    · exact intermediate_value_univ 0 Real.pi hc ⟨h, by linarith⟩
    · exact intermediate_value_univ Real.pi 0 hc ⟨by linarith, h⟩
  refine ⟨p t, ?_, ht⟩
  intro hz
  have hx : Real.cos t = 0 := congrFun hz 0
  have hy : Real.sin t = 0 := congrFun hz 1
  have hh := Real.sin_sq_add_cos_sq t
  rw [hx, hy] at hh
  norm_num at hh

/-- The real homogeneous cubic obstruction, including the zero polynomial. -/
theorem homogeneous_cubic_projective_zero (a b c d : ℝ) :
    ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧
      a*s^3+b*s^2*t+c*s*t^2+d*t^3 = 0 := by
  let f : (Fin 2 → ℝ) → ℝ :=
    fun x => a*x 0^3+b*x 0^2*x 1+c*x 0*x 1^2+d*x 1^3
  have hf : Continuous f := by unfold f; fun_prop
  have ho : ∀ x, f (-x) = -f x := by intro x; simp [f]; ring
  obtain ⟨x, hx, hz⟩ := odd_projective_zero f hf ho
  refine ⟨x 0, x 1, ?_, hz⟩
  by_contra! hh
  apply hx
  ext i
  fin_cases i <;> simp [hh]

/-- Rank-nullity explains the missing ranks one and two. The kernel-image
bound is stated explicitly; proving it for R19's exterior system remains a
geometric obligation. A nonzero skew partner also excludes rank six. -/
theorem admissible_residual_ranks
    (R : (Fin 6 → ℝ) →ₗ[ℝ] (Fin 60 → ℝ))
    (hbound : R = 0 ∨ Module.finrank ℝ R.ker ≤ 3)
    (hpartner : ∃ x, x ≠ 0 ∧ R x = 0) :
    Module.finrank ℝ R.range = 0 ∨ Module.finrank ℝ R.range = 3 ∨
      Module.finrank ℝ R.range = 4 ∨ Module.finrank ℝ R.range = 5 := by
  rcases hbound with rfl | hb
  · simp
  have hn : 0 < Module.finrank ℝ R.ker := by
    obtain ⟨x, hx, hz⟩ := hpartner
    apply Module.finrank_pos_iff_exists_ne_zero.mpr
    exact ⟨⟨x, hz⟩, fun he => hx (congrArg Subtype.val he)⟩
  have hd := R.finrank_range_add_finrank_ker
  norm_num at hd
  omega




end Maxrank444.Real.PfaffianP2
