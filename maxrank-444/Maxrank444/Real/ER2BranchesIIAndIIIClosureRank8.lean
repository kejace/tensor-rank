module

public import Maxrank444.Real.DoubleJordanTheoremTRank8
public import Maxrank444.Real.ER2BranchesIIAndIIIRank8
public import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic

/-!
Rational Pfaffian paths for the ER2 eigenframe. All Pfaffians in this file
are eigenframe Pfaffians, as required by Audit 77. These lemmas do not assert
the unconditional branch rank bounds.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 300000

/-- The Pfaffian with the two free diagonal parameters exposed. -/
public def quadricValue (A : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 u v : ℝ) : ℝ :=
  Div443.pfaffian (Div443.skewForm (eigenOmega sp sm u v R12) A)

public def quadricA0 (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 : ℝ) : ℝ :=
  quadricValue A sp sm R12 0 0
public def quadricA1 (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 : ℝ) : ℝ :=
  quadricValue A sp sm R12 1 0 - quadricA0 A sp sm R12
public def quadricA2 (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 : ℝ) : ℝ :=
  quadricValue A sp sm R12 0 1 - quadricA0 A sp sm R12
public def quadricA11 (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 : ℝ) : ℝ :=
  quadricValue A sp sm R12 1 1 - quadricValue A sp sm R12 1 0 -
    quadricValue A sp sm R12 0 1 + quadricA0 A sp sm R12

/-- Bilinearity holds for every slice, so it also holds for X+tZ using its
actual mixed skew block. No normal-form assumption on Z is needed. -/
public theorem quadricValue_bilinear (A : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 u v : ℝ) :
    quadricValue A sp sm R12 u v =
      quadricA11 A sp sm R12*u*v + quadricA1 A sp sm R12*u +
        quadricA2 A sp sm R12*v + quadricA0 A sp sm R12 := by
  simp [quadricValue, quadricA11, quadricA1, quadricA2, quadricA0,
    Div443.pfaffian, Div443.skewForm, eigenOmega,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  ring

/-- The mixed coefficient depends only on the lower-left block. -/
public theorem quadricA11_eq (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 : ℝ) :
    quadricA11 A sp sm R12 = A 2 1*A 3 0 - A 2 0*A 3 1 := by
  simp [quadricValue, quadricA11, quadricA0, Div443.pfaffian,
    Div443.skewForm, eigenOmega, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  ring

/-- The rational replacement for an implicit-function construction. -/
public def rationalRho (A : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R12 y : ℝ) : ℝ :=
  -(quadricA1 A sp sm R12*y + quadricA0 A sp sm R12) /
    (quadricA11 A sp sm R12*y + quadricA2 A sp sm R12)

public theorem rationalRho_solves (A : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 y : ℝ)
    (hd : quadricA11 A sp sm R12*y + quadricA2 A sp sm R12 ≠ 0) :
    quadricValue A sp sm R12 y (rationalRho A sp sm R12 y) = 0 := by
  rw [quadricValue_bilinear]
  exact bilinear_quadric_rational_solution _ _ _ _ y hd

public theorem quadricValue_continuous (sp sm R12 u v : ℝ) :
    Continuous (fun A : Matrix (Fin 4) (Fin 4) ℝ => quadricValue A sp sm R12 u v) := by
  simp only [quadricValue, Div443.pfaffian, Div443.skewForm,
    Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply]
  fun_prop

public theorem quadric_coefficients_continuous (sp sm R12 : ℝ) :
    Continuous (fun A => quadricA11 A sp sm R12) ∧
      Continuous (fun A => quadricA1 A sp sm R12) ∧
      Continuous (fun A => quadricA2 A sp sm R12) ∧
      Continuous (fun A => quadricA0 A sp sm R12) := by
  have hc := quadricValue_continuous sp sm R12
  exact ⟨(((hc 1 1).sub (hc 1 0)).sub (hc 0 1)).add (hc 0 0),
    (hc 1 0).sub (hc 0 0), (hc 0 1).sub (hc 0 0), hc 0 0⟩

/-- Every continuous pencil has a continuous rational Pfaffian path wherever
the affine denominator is nonzero at zero. -/
public theorem rationalRho_continuousAt
    (A : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (hA : ContinuousAt A 0)
    (sp sm R12 y : ℝ)
    (hd : quadricA11 (A 0) sp sm R12*y + quadricA2 (A 0) sp sm R12 ≠ 0) :
    ContinuousAt (fun t => rationalRho (A t) sp sm R12 y) 0 := by
  obtain ⟨hc11, hc1, hc2, hc0⟩ := quadric_coefficients_continuous sp sm R12
  exact (((hc1.continuousAt.comp hA).mul_const y).add
    (hc0.continuousAt.comp hA)).neg.div
      (((hc11.continuousAt.comp hA).mul_const y).add (hc2.continuousAt.comp hA)) hd

public theorem eventually_rationalRho_solves
    (A : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (hA : ContinuousAt A 0)
    (sp sm R12 y : ℝ)
    (hd : quadricA11 (A 0) sp sm R12*y + quadricA2 (A 0) sp sm R12 ≠ 0) :
    ∀ᶠ t in 𝓝 (0 : ℝ),
      quadricA11 (A t) sp sm R12*y + quadricA2 (A t) sp sm R12 ≠ 0 ∧
      quadricValue (A t) sp sm R12 y (rationalRho (A t) sp sm R12 y) = 0 := by
  obtain ⟨hc11, _, hc2, _⟩ := quadric_coefficients_continuous sp sm R12
  have hc := ((hc11.continuousAt.comp hA).mul_const y).add (hc2.continuousAt.comp hA)
  filter_upwards [hc.eventually_ne hd] with t ht
  exact ⟨ht, rationalRho_solves _ _ _ _ _ ht⟩

/-- The form stays symmetric and invertible along the rational path. -/
public theorem rationalOmega_nonsingular (A : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 y : ℝ) (hp : sp ≠ 0) (hm : sm ≠ 0) :
    let Om := eigenOmega sp sm y (rationalRho A sp sm R12 y) R12
    Om.transpose = Om ∧ Om.det ≠ 0 := by
  exact ⟨eigenOmega_symmetric _ _ _ _ _, by
    rw [eigenOmega_det]; exact pow_ne_zero _ (mul_ne_zero hp hm)⟩

/-- Coefficients of the eigenframe polarization, in the same convention as
quadricA11 through quadricA0. -/
public def polarizationValue (A D : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 u v : ℝ) : ℝ :=
  quadricValue (A+D) sp sm R12 u v - quadricValue A sp sm R12 u v -
    quadricValue D sp sm R12 u v

public theorem polarizationValue_bilinear (A D : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R12 u v : ℝ) :
    polarizationValue A D sp sm R12 u v =
      (quadricA11 (A+D) sp sm R12-quadricA11 A sp sm R12-quadricA11 D sp sm R12)*u*v +
      (quadricA1 (A+D) sp sm R12-quadricA1 A sp sm R12-quadricA1 D sp sm R12)*u +
      (quadricA2 (A+D) sp sm R12-quadricA2 A sp sm R12-quadricA2 D sp sm R12)*v +
      (quadricA0 (A+D) sp sm R12-quadricA0 A sp sm R12-quadricA0 D sp sm R12) := by
  simp only [polarizationValue, quadricValue_bilinear]
  ring

/-- Exact numerator identity for transversality on a bilinear quadric. -/
public theorem polarization_rational_numerator (a11 a1 a2 a0 b11 b1 b2 b0 y : ℝ)
    (hd : a11*y+a2 ≠ 0) :
    (b11*y*(-(a1*y+a0)/(a11*y+a2)) + b1*y +
      b2*(-(a1*y+a0)/(a11*y+a2)) + b0)*(a11*y+a2) =
      (b1*a11-b11*a1)*y^2 + (b1*a2+b0*a11-b11*a0-b2*a1)*y +
        (b0*a2-b2*a0) := by
  have he : (-(a1*y+a0)/(a11*y+a2))*(a11*y+a2) = -(a1*y+a0) :=
    div_mul_cancel₀ _ hd
  calc
    _ = (b11*y+b2)*((-(a1*y+a0)/(a11*y+a2))*(a11*y+a2)) +
        (b1*y+b0)*(a11*y+a2) := by ring
    _ = _ := by rw [he]; ring

/-- Integer choices suffice for all finite polynomial exclusions. -/
public theorem exists_nat_eval_ne_zero (p : ℝ[X]) (hp : p ≠ 0) :
    ∃ n : ℕ, p.eval (n : ℝ) ≠ 0 := by
  by_contra! hn
  apply hp
  apply Polynomial.eq_zero_of_infinite_isRoot
  apply Set.Infinite.mono ?_ (Set.infinite_range_of_injective
    (Nat.cast_injective : Function.Injective (fun n : ℕ => (n : ℝ))))
  rintro x ⟨n, rfl⟩
  exact hn n

/-- A finite list of nonzero polynomials has a simultaneous integer witness. -/
public theorem exists_nat_avoiding_polynomials {ι : Type*} [Fintype ι]
    (p : ι → ℝ[X]) (hp : ∀ i, p i ≠ 0) :
    ∃ n : ℕ, ∀ i, (p i).eval (n : ℝ) ≠ 0 := by
  classical
  obtain ⟨n, hn⟩ := exists_nat_eval_ne_zero (∏ i, p i)
    (Finset.prod_ne_zero_iff.mpr (fun i _ => hp i))
  refine ⟨n, ?_⟩
  simpa only [Polynomial.eval_prod, Finset.prod_ne_zero_iff, Finset.mem_univ,
    forall_const] using hn

/-- Genericity for the affine denominator and a nonzero quadratic numerator.
The choice is a natural number, hence in particular rational. -/
public theorem exists_nat_quadric_parameter (a11 a2 t2 t1 t0 : ℝ)
    (ha : a11 ≠ 0 ∨ a2 ≠ 0) (ht : t2 ≠ 0) :
    ∃ n : ℕ, a11*(n : ℝ)+a2 ≠ 0 ∧ t2*(n : ℝ)^2+t1*(n : ℝ)+t0 ≠ 0 := by
  let p : ℝ[X] := C a11*X+C a2
  let q : ℝ[X] := C t2*X^2+C t1*X+C t0
  have hp : p ≠ 0 := by
    intro hz
    have h1 := congrArg (fun f : ℝ[X] => f.coeff 1) hz
    have h0 := congrArg (fun f : ℝ[X] => f.coeff 0) hz
    simp [p] at h1 h0
    rcases ha with ha | ha <;> contradiction
  have hq : q ≠ 0 := by
    intro hz
    have h2 := congrArg (fun f : ℝ[X] => f.coeff 2) hz
    simp [q] at h2
    exact ht h2
  obtain ⟨n, hn⟩ := exists_nat_eval_ne_zero (p*q) (mul_ne_zero hp hq)
  rw [Polynomial.eval_mul] at hn
  refine ⟨n, ?_⟩
  simpa [p, q] using mul_ne_zero_iff.mp hn

public def jordanWeightPlus (r tau : ℝ) : ℝ := -4*tau*(beta r)^3*(chartN tau)^2
public def jordanWeightMinus (r tau : ℝ) : ℝ := 4*tau*(beta r)^3*(chartN tau)^2
public def jordanR12 (r tau : ℝ) : ℝ := -beta r*(tau^2-1)
public def chartLambda (r tau : ℝ) : ℝ := beta r*chartN tau/(8*tau)
public def chartU11 (r tau : ℝ) : ℝ := 1/(16*tau*beta r*chartN tau)
public def chartU12 (r tau : ℝ) : ℝ := (tau^2-1)/(32*tau^2*beta r*chartN tau)
public def chartJ11 (r tau : ℝ) : ℝ := 4*r*(tau^2-1)/(beta r*chartN tau)
public def chartJ12 (r tau : ℝ) : ℝ := ((4*r^2+1)*chartN tau-8*r*tau)/(beta r*chartN tau)
public def chartJ21 (r tau : ℝ) : ℝ := -((4*r^2+1)*chartN tau+8*r*tau)/(beta r*chartN tau)
public def branchA11 (r tau : ℝ) : ℝ := x12 r tau*x21 r tau
public def branchA2 (r tau : ℝ) : ℝ :=
  256*r*tau^2*(beta r)^3*chartN tau*((4*r^2+1)*(chartN tau)^2-8*tau^2)

public theorem gamma_a2_factor (r tau : ℝ) (hg : Gamma r tau) :
    branchA2 r tau =
      256*r*tau^2*(beta r)^3*chartN tau*(tau^2-1)^2 := by
  have hN := (chartN_pos tau).ne'
  have he : r = tau/chartN tau := (eq_div_iff hN).mpr hg
  rw [he]
  unfold branchA2 beta chartN
  field_simp
  ring

public theorem gamma_a2_ne_zero (r tau : ℝ) (hr : 0 < r) (htau : 0 < tau)
    (hrhalf : r ≠ 1/2) (hg : Gamma r tau) : branchA2 r tau ≠ 0 := by
  have hb := beta_ne_zero r hr hrhalf
  have hn : tau^2-1 ≠ 0 := by
    intro hz
    have ht := gamma_tau_ne_one r tau hrhalf hg
    apply ht
    nlinarith
  rw [gamma_a2_factor r tau hg]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero
    (mul_ne_zero (by norm_num) hr.ne') (pow_ne_zero _ htau.ne'))
    (pow_ne_zero _ hb)) (chartN_pos tau).ne') (pow_ne_zero _ hn)

public theorem branch_quadric_denominator_nontrivial (r tau : ℝ)
    (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2) :
    branchA11 r tau ≠ 0 ∨ branchA2 r tau ≠ 0 := by
  by_cases h : branchA11 r tau = 0
  · right
    have hb := beta_ne_zero r hr hrhalf
    have hx21 : x21 r tau ≠ 0 := by
      unfold x21
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) htau.ne') hb)
        (ne_of_gt (add_pos (mul_pos hr (chartN_pos tau)) htau))
    have hx12 := (mul_eq_zero.mp h).resolve_right hx21
    have hg : Gamma r tau := by
      unfold x12 at hx12
      have hz := (mul_eq_zero.mp hx12).resolve_left
        (mul_ne_zero (mul_ne_zero (by norm_num) htau.ne') hb)
      exact sub_eq_zero.mp hz
    exact gamma_a2_ne_zero r tau hr htau hrhalf hg
  · exact Or.inl h

/-- A rational y satisfying the denominator and transversality exclusions
exists for either branch at every parameter, including Gamma. -/
public theorem exists_branch_quadric_parameter (branchIII : Bool) (r tau t1 t0 : ℝ)
    (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2) :
    ∃ n : ℕ, branchA11 r tau*(n : ℝ)+branchA2 r tau ≠ 0 ∧
      eigenFramePfaffianLeading branchIII r tau*(n : ℝ)^2+t1*(n : ℝ)+t0 ≠ 0 := by
  exact exists_nat_quadric_parameter _ _ _ _ _
    (branch_quadric_denominator_nontrivial r tau hr htau hrhalf)
    (eigenFramePfaffianLeading_pos branchIII r tau hr hrhalf htau).ne'

/-- On Gamma the rational Pfaffian path and the induced-map sign condition
can be imposed in one neighborhood. This statement uses the actual pencil. -/
public theorem gamma_rational_path_and_H5
    (X0 Z0 : Matrix (Fin 4) (Fin 4) ℝ) (r tau sp sm R12 y z21 : ℝ)
    (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2) (hg : Gamma r tau)
    (hd : quadricA11 X0 sp sm R12*y+quadricA2 X0 sp sm R12 ≠ 0) :
    ∀ᶠ t in 𝓝 (0 : ℝ),
      quadricValue (X0+t • Z0) sp sm R12 y
        (rationalRho (X0+t • Z0) sp sm R12 y) = 0 ∧
      (0 < t → 0 < (x12 r tau+t*z12 r tau)*(x21 r tau+t*z21)) := by
  have hA : ContinuousAt (fun t : ℝ => X0+t • Z0) 0 := by fun_prop
  have hden : quadricA11 (X0+(0 : ℝ) • Z0) sp sm R12*y+
      quadricA2 (X0+(0 : ℝ) • Z0) sp sm R12 ≠ 0 := by simpa using hd
  filter_upwards [eventually_rationalRho_solves _ hA sp sm R12 y hden,
    eventually_perturbed_H5 r tau z21 hr htau hrhalf hg] with t ht hs
  exact ⟨ht.2, hs⟩

/-- The normal-form Jordan slice in the rational eigenframe. -/
public def eigenM (lam u11 u12 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![lam,0,u11,u12; 0,-lam,u12,-u11; 0,0,lam,0; 0,0,0,-lam]

public theorem eigenM_symmetrizer (lam u11 u12 sp sm rho1 rho2 R12 : ℝ)
    (hR : 2*lam*R12 = u12*(sp-sm)) :
    eigenOmega sp sm rho1 rho2 R12 * eigenM lam u11 u12 =
      (eigenM lam u11 u12).transpose * eigenOmega sp sm rho1 rho2 R12 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [eigenM, eigenOmega, Matrix.mul_apply, Fin.sum_univ_four] <;> linarith

public theorem eigenM_nilpotentPart (lam u11 u12 : ℝ) :
    DoubleJordan.nilpotentPart (eigenM lam u11 u12) (lam^2) =
      !![0,0,2*lam*u11,0; 0,0,0,2*lam*u11; 0,0,0,0; 0,0,0,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [DoubleJordan.nilpotentPart, eigenM, pow_two] <;> ring

public theorem eigenM_charpoly (lam u11 u12 : ℝ) :
    (eigenM lam u11 u12).charpoly = (X^2-C (lam^2))^2 := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  simp [eigenM, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix_apply, Fin.succAbove, Matrix.scalar_apply, Matrix.diagonal_apply]
  ring

/-- Cyclicity in normal coordinates depends only on the last two entries. -/
public theorem eigenM_krylov_det (lam u11 u12 : ℝ) (v : Fin 4 → ℝ) :
    (Div443.realKrylov (eigenM lam u11 u12) v).det =
      16*lam^4*u11^2*(v 2)^2*(v 3)^2 := by
  rw [Matrix.det_succ_row_zero (n := 3)]
  simp [Div443.realKrylov, eigenM, pow_succ, Matrix.mul_apply, Matrix.mulVec,
    dotProduct, Matrix.one_apply, Matrix.det_fin_three,
    Fin.sum_univ_succ, Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- The signed eigenvalue parameter squares to the quadratic parameter. -/
public theorem chartLambda_sq (r tau : ℝ) (htau : tau ≠ 0) :
    (chartLambda r tau)^2 = (beta r/4)^2 +
      (beta r*(tau^2-1)/(8*tau))^2 := by
  unfold chartLambda chartN
  field_simp
  ring

public theorem chartR12_relation (r tau : ℝ) (htau : tau ≠ 0)
    (hb : beta r ≠ 0) :
    2*chartLambda r tau*jordanR12 r tau =
      chartU12 r tau*(jordanWeightPlus r tau-jordanWeightMinus r tau) := by
  have hN := (chartN_pos tau).ne'
  unfold chartLambda jordanR12 chartU12 jordanWeightPlus jordanWeightMinus
  field_simp [htau, hb, hN]
  ring

public theorem chart_jordan_sign (r tau : ℝ) (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    chartU11 r tau*jordanWeightPlus r tau = -(beta r)^2*chartN tau/4 ∧
      -chartU11 r tau*jordanWeightMinus r tau = -(beta r)^2*chartN tau/4 := by
  have hN := (chartN_pos tau).ne'
  constructor <;> dsimp [chartU11, jordanWeightPlus, jordanWeightMinus] <;> field_simp <;> ring

/-- The exact original-coordinate frame specified by scripts/frame.py.
Columns 0 and 1 are 64 tau squared times the nilpotent columns. -/
public def er2Frame (branchIII : Bool) (r tau : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let M := er2M branchIII r (beta r*(tau^2-1)/(8*tau))
  let N := DoubleJordan.nilpotentPart M ((chartLambda r tau)^2)
  let Phi : Matrix (Fin 4) (Fin 4) ℝ := fun i j =>
    if j = 0 then 64*tau^2*N i 0 else
    if j = 1 then 64*tau^2*N i 1 else
    if j = 2 then (1 : Matrix (Fin 4) (Fin 4) ℝ) i 0 else
      (1 : Matrix (Fin 4) (Fin 4) ℝ) i 1
  Phi * !![tau+2*r,2*r*tau-1,0,0; 2*r*tau+1,tau-2*r,0,0;
    0,0,tau+2*r,2*r*tau-1; 0,0,2*r*tau+1,tau-2*r]

/-- The actual Z slice in that frame; this definition keeps every block. -/
public def er2EigenZ (branchIII : Bool) (r tau : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (er2Frame branchIII r tau)⁻¹ *
    er2Z branchIII r (beta r*(tau^2-1)/(8*tau)) * er2Frame branchIII r tau

/-- Extracting the linear coefficient from the verified normal-form quadric. -/
public theorem quadricA2_eigenX (sp sm R12 j11 j12 j21 x y : ℝ) :
    quadricA2 (eigenX j11 j12 j21 x y) sp sm R12 = sp*(j12*y-j21*x) := by
  unfold quadricA2 quadricA0 quadricValue
  rw [eigenframe_pfaffian_quadric, eigenframe_pfaffian_quadric]
  ring

/-- The actual chart quadric has the claimed polynomial rho2 coefficient. -/
public theorem chart_quadricA2 (r tau : ℝ) (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    quadricA2 (eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
      (x12 r tau) (x21 r tau)) (jordanWeightPlus r tau) (jordanWeightMinus r tau)
        (jordanR12 r tau) = branchA2 r tau := by
  rw [quadricA2_eigenX]
  have hN := (chartN_pos tau).ne'
  unfold chartJ12 chartJ21 x12 x21 jordanWeightPlus branchA2
  field_simp
  ring

public theorem chart_quadricA11 (r tau : ℝ) :
    quadricA11 (eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
      (x12 r tau) (x21 r tau)) (jordanWeightPlus r tau) (jordanWeightMinus r tau)
        (jordanR12 r tau) = branchA11 r tau := by
  rw [quadricA11_eq]
  simp [eigenX, branchA11]

/-- On Gamma the affine denominator at zero is nonzero for every y. -/
public theorem gamma_actual_denominator (r tau y : ℝ) (hr : 0 < r)
    (htau : 0 < tau) (hrhalf : r ≠ 1/2) (hg : Gamma r tau) :
    let A := eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
      (x12 r tau) (x21 r tau)
    quadricA11 A (jordanWeightPlus r tau) (jordanWeightMinus r tau) (jordanR12 r tau)*y +
      quadricA2 A (jordanWeightPlus r tau) (jordanWeightMinus r tau) (jordanR12 r tau) ≠ 0 := by
  dsimp only
  rw [chart_quadricA11, chart_quadricA2 r tau htau.ne' (beta_ne_zero r hr hrhalf)]
  have hz : branchA11 r tau = 0 := by
    simp [branchA11, gamma_x12_zero r tau hg]
  rw [hz, zero_mul, zero_add]
  exact gamma_a2_ne_zero r tau hr htau hrhalf hg

/-- A continuous rational solution of the actual pencil's Pfaffian equation
on Gamma, with fixed rho1 and without an implicit-function theorem. -/
public theorem gamma_actual_rational_path (D : Matrix (Fin 4) (Fin 4) ℝ)
    (r tau y : ℝ) (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2)
    (hg : Gamma r tau) :
    let A := eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
      (x12 r tau) (x21 r tau)
    ∃ rho : ℝ → ℝ, ContinuousAt rho 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ),
        Div443.pfaffian (Div443.skewForm
          (eigenOmega (jordanWeightPlus r tau) (jordanWeightMinus r tau) y (rho t)
            (jordanR12 r tau)) (A+t • D)) = 0 := by
  let A := eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
    (x12 r tau) (x21 r tau)
  let sp := jordanWeightPlus r tau
  let sm := jordanWeightMinus r tau
  let R12 := jordanR12 r tau
  have hA : ContinuousAt (fun t : ℝ => A+t • D) 0 := by fun_prop
  have hd : quadricA11 (A+(0 : ℝ) • D) sp sm R12*y+
      quadricA2 (A+(0 : ℝ) • D) sp sm R12 ≠ 0 := by
    simpa [A, sp, sm, R12] using gamma_actual_denominator r tau y hr htau hrhalf hg
  refine ⟨fun t => rationalRho (A+t • D) sp sm R12 y,
    rationalRho_continuousAt _ hA sp sm R12 y hd, ?_⟩
  filter_upwards [eventually_rationalRho_solves _ hA sp sm R12 y hd] with t ht
  exact ht.2

/-- Every member of the free-diagonal chart symmetrizes the Jordan slice. -/
public theorem chart_omega_symmetrizes (r tau rho1 rho2 : ℝ) (htau : tau ≠ 0)
    (hb : beta r ≠ 0) :
    let Om := eigenOmega (jordanWeightPlus r tau) (jordanWeightMinus r tau)
      rho1 rho2 (jordanR12 r tau)
    let M := eigenM (chartLambda r tau) (chartU11 r tau) (chartU12 r tau)
    Om*M = M.transpose*Om := by
  exact eigenM_symmetrizer _ _ _ _ _ _ _ _ (chartR12_relation r tau htau hb)

/-- Invertibility is independent of the two free diagonal entries. -/
public theorem chart_omega_det_ne_zero (r tau rho1 rho2 : ℝ)
    (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    (eigenOmega (jordanWeightPlus r tau) (jordanWeightMinus r tau)
      rho1 rho2 (jordanR12 r tau)).det ≠ 0 := by
  rw [eigenOmega_det]
  have hN := (chartN_pos tau).ne'
  simp [jordanWeightPlus, jordanWeightMinus, htau, hb, hN]

/-- Both Jordan weights give strictly negative feedback signs. -/
public theorem chart_jordan_sign_neg (r tau : ℝ) (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    chartU11 r tau*jordanWeightPlus r tau < 0 ∧
      -chartU11 r tau*jordanWeightMinus r tau < 0 := by
  obtain ⟨hp, hm⟩ := chart_jordan_sign r tau htau hb
  rw [hp, hm]
  have hpos : 0 < (beta r)^2*chartN tau/4 := by
    exact div_pos (mul_pos (sq_pos_of_ne_zero hb) (chartN_pos tau)) (by norm_num)
  constructor <;> linarith

/-- For either branch, a chart parameter exists with a nonsingular symmetric
form before the Pfaffian and rank-three exclusions are imposed. -/
public theorem exists_nonsingular_chart_form (r w : ℝ) (hr : 0 < r)
    (hrhalf : r ≠ 1/2) :
    ∃ tau : ℝ, 0 < tau ∧ w = beta r*(tau^2-1)/(8*tau) ∧
      ∀ rho1 rho2 : ℝ, (eigenOmega (jordanWeightPlus r tau) (jordanWeightMinus r tau)
        rho1 rho2 (jordanR12 r tau)).det ≠ 0 := by
  obtain ⟨tau, htau, hw⟩ := exists_positive_chart_parameter r w hr hrhalf
  exact ⟨tau, htau, hw, fun rho1 rho2 =>
    chart_omega_det_ne_zero r tau rho1 rho2 htau.ne' (beta_ne_zero r hr hrhalf)⟩

end Maxrank444.Real.ER2
