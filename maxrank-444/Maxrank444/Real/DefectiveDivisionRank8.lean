module

public import Maxrank444.Real.ZeroCornerAndQuatExt
public import Maxrank444.Real.Div443Pfaffian
import Mathlib.Tactic

/-!
# Defective repeated-spectrum normal forms: algebraic certificates

The normal form here is R9 (3.1)–(3.2), with `c < -1/4` and arbitrary
`d : ℝ`. The alternative parameters `c : ℝ`, `0 < d` in the request
are not the parameters of the available report.

This module proves the Hamilton bound and the algebraic certificates below.
It does not assert the defective-family rank bound or the classification:
the analytic split-root/absorption bridge of R9 §5.3 is still needed.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The defective real Jordan slice, R9 (3.1). -/
def defectiveM : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, -1, 1, 0; 1, 0, 0, 1; 0, 0, 0, -1; 0, 0, 1, 0]

/-- The second traceless generator, R9 (3.1). -/
def defectiveB (c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1/2, 0, d+c, d; 0, 1/2, d, d-c;
     1, 0, -1/2, 0; 0, -1, 0, -1/2]

/-- Both orientations of the third generator, R9 (3.2). -/
def defectiveC (eps c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(1+eps)/2, -eps/2, -1/2-d, eps*d+c;
     eps/2, -(1+eps)/2, -eps*d+c, -1/2+d;
     0, 1, (eps-1)/2, eps/2; 1, 0, -eps/2, (1-eps)/2]

/-- Ordered frontal slices spanning the R9 family. -/
def defectiveTensor (eps c d : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, defectiveM, defectiveB c d, defectiveC eps c d]

/-- Scalar and traceless coordinates on the normal form. -/
def defectiveCombination (eps c d r x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  r • 1 + x • defectiveM + y • defectiveB c d + z • defectiveC eps c d

/-- Hamilton multiplication has eight real simple tensors. -/
public theorem hamilton_quaternions_hasRankLe_eight :
    HasRankLe (fun k => qL (e k)) 8 := by
  simpa using quaternion_plus_rankOne_hasRankLe_eight 0 0 0

/-- The defective slice satisfies the squared quadratic relation. -/
public theorem defectiveM_squared_quadratic :
    (defectiveM ^ 2 + 1) ^ 2 = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveM, pow_two, Matrix.mul_apply, Fin.sum_univ_four]

/-- The quadratic relation itself fails; this is the defective branch. -/
public theorem defectiveM_not_quadratic : defectiveM ^ 2 + 1 ≠ 0 := by
  intro h
  have h03 := congrFun (congrFun h 0) 3
  norm_num [defectiveM, pow_two, Matrix.mul_apply, Fin.sum_univ_four] at h03

/-- The exact determinant identity, R9 (3.3), for both orientations. -/
public theorem defectiveCombination_det (eps c d r x y z : ℝ)
    (heps : eps = 1 ∨ eps = -1) :
    (defectiveCombination eps c d r x y z).det =
      (r^2 + x^2 - (c + 1/4)*(y^2+z^2))^2 := by
  rcases heps with rfl | rfl <;>
    rw [Matrix.det_succ_row_zero] <;>
    norm_num [defectiveCombination, defectiveM, defectiveB, defectiveC,
      Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove,
      Matrix.smul_apply, smul_eq_mul, Matrix.one_apply] <;> ring

/-- Division positivity, with precisely the parameter domain of R9. -/
public theorem defectiveCombination_det_pos (eps c d r x y z : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -1/4)
    (hne : r ≠ 0 ∨ x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    0 < (defectiveCombination eps c d r x y z).det := by
  rw [defectiveCombination_det eps c d r x y z heps]
  have hcoef : 0 < -(c + 1/4) := by linarith
  have hsum : 0 < r^2 + x^2 - (c + 1/4)*(y^2+z^2) := by
    rcases hne with hr | hx | hy | hz
    · nlinarith [sq_pos_of_ne_zero hr, sq_nonneg x, sq_nonneg y, sq_nonneg z,
        mul_nonneg hcoef.le (add_nonneg (sq_nonneg y) (sq_nonneg z))]
    · nlinarith [sq_pos_of_ne_zero hx, sq_nonneg r, sq_nonneg y, sq_nonneg z,
        mul_nonneg hcoef.le (add_nonneg (sq_nonneg y) (sq_nonneg z))]
    · nlinarith [sq_pos_of_ne_zero hy, sq_nonneg r, sq_nonneg x, sq_nonneg z,
        mul_pos hcoef (sq_pos_of_ne_zero hy), mul_nonneg hcoef.le (sq_nonneg z)]
    · nlinarith [sq_pos_of_ne_zero hz, sq_nonneg r, sq_nonneg x, sq_nonneg y,
        mul_pos hcoef (sq_pos_of_ne_zero hz), mul_nonneg hcoef.le (sq_nonneg y)]
  exact sq_pos_of_pos hsum

/-- R9's fixed nonsingular symmetric form. -/
def defectiveOmega : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 1/2, 0; 0, 0, 0, -1/2; 1/2, 0, 0, 0; 0, -1/2, 0, 0]

/-- Skew part of a generator with respect to the fixed form. -/
def defectiveSkew (A : Matrix (Fin 4) (Fin 4) ℝ) :=
  defectiveOmega * A - Aᵀ * defectiveOmega

public theorem defectiveOmega_isSymm : defectiveOmega.IsSymm := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [defectiveOmega]

public theorem defectiveOmega_det : defectiveOmega.det = 1/16 := by
  norm_num [defectiveOmega, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]

public theorem defectiveOmega_symmetrizes :
    defectiveOmega * defectiveM = defectiveMᵀ * defectiveOmega := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveOmega, defectiveM, Matrix.mul_apply, Fin.sum_univ_four]

/-- Uniform Pfaffian identity (4.1). -/
public theorem defective_pfaffian (eps c d s t : ℝ)
    (heps : eps = 1 ∨ eps = -1) :
    Div443.pfaffian (defectiveSkew (s • defectiveB c d + t • defectiveC eps c d)) =
      (s^2 + 4*d*s*t + 4*c*t^2)/4 := by
  rcases heps with rfl | rfl <;>
    norm_num [Div443.pfaffian, defectiveSkew, defectiveOmega, defectiveB, defectiveC,
      Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;> ring

/-- Positive branch of the two real Pfaffian roots. -/
def defectiveAlpha (c d : ℝ) : ℝ := -2*d + 2*Real.sqrt (d^2-c)

public theorem defectiveAlpha_spec (c d : ℝ) (hc : c < 0) :
    0 < defectiveAlpha c d ∧
      defectiveAlpha c d ^ 2 + 4*d*defectiveAlpha c d + 4*c = 0 ∧
      2*defectiveAlpha c d + 4*d ≠ 0 := by
  have hr : 0 < d^2-c := by nlinarith [sq_nonneg d]
  have hs := Real.sq_sqrt hr.le
  have hp := Real.sqrt_nonneg (d^2-c)
  have hgt : d < Real.sqrt (d^2-c) := by nlinarith
  dsimp [defectiveAlpha]
  refine ⟨by linarith, by nlinarith, ?_⟩
  have hpos : 0 < Real.sqrt (d^2-c) := Real.sqrt_pos.mpr hr
  linarith

/-- The two columns of the skew-kernel basis (4.3). -/
def defectiveKernel (eps a : ℝ) : Matrix (Fin 4) (Fin 2) ℝ :=
  !![eps/2, (a-1)/2; (a+1)/2, -eps/2; 1, 0; 0, 1]

/-- Exact kernel identity at either Pfaffian root. -/
public theorem defective_kernel_identity (eps a c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (ha : a^2 + 4*d*a + 4*c = 0) :
    defectiveSkew (a • defectiveB c d + defectiveC eps c d) *
      defectiveKernel eps a = 0 := by
  have hc : c = -a^2/4-d*a := by linarith
  subst c
  rcases heps with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [defectiveSkew, defectiveOmega, defectiveB, defectiveC, defectiveKernel,
      Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;> ring_nf <;> simp

/-- The skew matrix is never zero on the selected pencil. -/
public theorem defective_skew_pivot (eps a c d : ℝ) :
    defectiveSkew (a • defectiveB c d + defectiveC eps c d) 0 1 = 1 := by
  norm_num [defectiveSkew, defectiveOmega, defectiveB, defectiveC,
    Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]

/-- Polynomial coefficients in the sign certificate (5.3). -/
def defectiveEA (a : ℝ) := a^4 + 4*a^3 + 9*a^2 + 8*a + 4

def defectiveEB (a : ℝ) := 6*a^4 + 20*a^3 + 22*a^2 + 12*a

def defectiveEC (a : ℝ) := 4*a^5 + 13*a^4 + 16*a^3 + 9*a^2

/-- The quadratic `E_a` from R9 (5.3). -/
def defectiveE (a rho : ℝ) := defectiveEA a * rho^2 - defectiveEB a * rho + defectiveEC a

/-- Exact negative-discriminant certificate (5.4). -/
public theorem defectiveE_discriminant (a : ℝ) :
    defectiveEB a ^ 2 - 4*defectiveEA a*defectiveEC a =
      -16*a^3*(a+1)^4*(a^2+a+1) := by
  unfold defectiveEA defectiveEB defectiveEC
  ring

/-- Positivity holds for every real `rho`, without a lower bound on `rho`. -/
public theorem defectiveE_pos (a rho : ℝ) (ha : 0 < a) : 0 < defectiveE a rho := by
  have hA : 0 < defectiveEA a := by unfold defectiveEA; positivity
  have hprod : 0 < 16*a^3*(a+1)^4*(a^2+a+1) := by positivity
  have hdisc : defectiveEB a ^ 2 - 4*defectiveEA a*defectiveEC a < 0 := by
    rw [defectiveE_discriminant]
    nlinarith
  have hid : 4*defectiveEA a*defectiveE a rho =
      (2*defectiveEA a*rho-defectiveEB a)^2 +
        (4*defectiveEA a*defectiveEC a-defectiveEB a^2) := by
    unfold defectiveE
    ring
  by_contra! he
  have hle := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 4*defectiveEA a by positivity) he
  nlinarith [sq_nonneg (2*defectiveEA a*rho-defectiveEB a)]

/-- Strict sign of the expression on the right of R9 (5.2).
Identifying it with the coefficient of the Krylov residual is a separate step. -/
public theorem defective_sign_certificate (a rho : ℝ) (ha : 0 < a) :
    -((a+1)^4/(16384*a^2))*defectiveE a rho < 0 := by
  apply mul_neg_of_neg_of_pos
  · exact neg_neg_of_pos (div_pos (by positivity) (by positivity))
  · exact defectiveE_pos a rho ha

/-- A semidefinite pullback of the Pfaffian has a nontrivial linear kernel,
as used in R9 §9. The skew-symmetry hypothesis is essential. -/
public theorem semidefinite_pfaffian_has_kernel
    (L : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ)
    (hskew : ∀ x i j, L x i j = -L x j i)
    (hpf : ∀ x, 0 ≤ Div443.pfaffian (L x)) :
    ∃ x, x ≠ 0 ∧ L x = 0 := by
  let f := Div443.positiveCoordinates.comp L
  obtain ⟨x, hx, hfx⟩ : ∃ x, x ≠ 0 ∧ f x = 0 := by
    by_contra! h
    have hinj : Function.Injective f := by
      apply LinearMap.ker_eq_bot.mp
      ext x
      simp only [LinearMap.mem_ker, Submodule.mem_bot]
      exact ⟨fun hf => by_contra fun hx => h x hx hf, fun hx => hx ▸ f.map_zero⟩
    have hd := f.finrank_le_finrank_of_injective hinj
    norm_num [f] at hd
  have h0 : L x 0 1 + L x 2 3 = 0 := congrFun hfx 0
  have h1 : L x 0 2 - L x 1 3 = 0 := congrFun hfx 1
  have h2 : L x 0 3 + L x 1 2 = 0 := congrFun hfx 2
  have hp := hpf x
  unfold Div443.pfaffian at hp
  have h23 : L x 2 3 = -L x 0 1 := by linarith
  have h13 : L x 1 3 = L x 0 2 := by linarith
  have h12 : L x 1 2 = -L x 0 3 := by linarith
  rw [h23, h13, h12] at hp
  have hz0 : L x 0 1 = 0 := by
    nlinarith [sq_nonneg (L x 0 1), sq_nonneg (L x 0 2), sq_nonneg (L x 0 3)]
  have hz1 : L x 0 2 = 0 := by
    nlinarith [sq_nonneg (L x 0 1), sq_nonneg (L x 0 2), sq_nonneg (L x 0 3)]
  have hz2 : L x 0 3 = 0 := by
    nlinarith [sq_nonneg (L x 0 1), sq_nonneg (L x 0 2), sq_nonneg (L x 0 3)]
  have hz3 : L x 2 3 = 0 := by linarith
  have hz4 : L x 1 3 = 0 := by linarith
  have hz5 : L x 1 2 = 0 := by linarith
  have hdiag (i : Fin 4) : L x i i = 0 := by linarith [hskew x i i]
  have hflip (i j : Fin 4) (hij : L x j i = 0) : L x i j = 0 := by
    rw [hskew x i j, hij, neg_zero]
  refine ⟨x, hx, ?_⟩
  ext i j
  change L x i j = 0
  fin_cases i <;> fin_cases j <;>
    first | exact hdiag _ | exact hz0 | exact hz1 | exact hz2 | exact hz3 |
      exact hz4 | exact hz5 | exact hflip _ _ hz0 | exact hflip _ _ hz1 |
      exact hflip _ _ hz2 | exact hflip _ _ hz3 | exact hflip _ _ hz4 |
      exact hflip _ _ hz5

/-- R9 §9, for a nonnegative Pfaffian on the symmetrizer space:
a division triple with cyclic first slice has a common nonsingular symmetrizer. -/
public theorem nonnegative_pfaffian_common_symmetrizer
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hcyc : ∃ u : Fin 4 → ℝ,
      LinearIndependent ℝ ![u, A *ᵥ u, (A^2) *ᵥ u, (A^3) *ᵥ u])
    (hpf : ∀ Ω ∈ Div443.symmetrizerSpace A,
      0 ≤ Div443.pfaffian (Div443.skewForm Ω B)) :
    ∃ Ω : Matrix (Fin 4) (Fin 4) ℝ, Ω.IsSymm ∧ Ω.det ≠ 0 ∧
      Ω*A = Aᵀ*Ω ∧ Ω*B = Bᵀ*Ω := by
  obtain ⟨u, hu⟩ := hcyc
  let e := Div443.symmetrizerEquiv A u
    (Div443.realKrylov_det_ne_zero_of_independent A u hu)
  let Φ : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
    (Div443.symmetrizerSpace A).subtype.comp e.symm.toLinearMap
  have hinj : Function.Injective Φ := Subtype.val_injective.comp e.symm.injective
  have hmem (x) : Φ x ∈ Div443.symmetrizerSpace A := (e.symm x).property
  let L := (Div443.skewFormLinear B).comp Φ
  have hskew (x : Fin 4 → ℝ) (i j : Fin 4) : L x i j = -L x j i := by
    have ht := Div443.skewForm_transpose (Φ x) B (hmem x).1.eq
    exact congrFun (congrFun ht j) i
  obtain ⟨x, hx, hL⟩ := semidefinite_pfaffian_has_kernel L hskew
    (fun x => hpf (Φ x) (hmem x))
  have hne : Φ x ≠ 0 := fun hh => hx (hinj (hh.trans Φ.map_zero.symm))
  have hz : Div443.skewForm (Φ x) B = 0 := hL
  have hdet : (Φ x).det ≠ 0 := by
    intro hd
    apply Div443.singular_symmetrizer_pfaffian_ne_zero A B (Φ x) hdiv
      (hmem x).1 (hmem x).2 hne hd
    rw [hz]
    norm_num [Div443.pfaffian]
  exact ⟨Φ x, (hmem x).1, hdet, (hmem x).2, sub_eq_zero.mp hz⟩

/-- The normalized vector used for R9's collision curve. -/
def defectiveV : Fin 4 → ℝ := ![-1/2, 0, 0, 1]

/-- The four moment identities required for the defective feedback curve. -/
public theorem defective_moments (j : Fin 4) :
    dotProduct defectiveV
      (defectiveOmega *ᵥ ((defectiveM ^ j.val) *ᵥ defectiveV)) =
      if j = 3 then 1 else 0 := by
  fin_cases j <;>
    norm_num [defectiveV, defectiveOmega, defectiveM, pow_succ, Matrix.mul_apply,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four]


end Maxrank444.Real
