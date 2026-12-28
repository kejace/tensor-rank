module

public import Maxrank444.Real.ER2BranchIO1NonzeroHClosureRank8
public import Maxrank444.Real.ER2BranchIO3Sealed
public import Maxrank444.Real.UniversalTriangularAndBetaRank8
public import Maxrank444.Real.DefectiveDivisionRank8
public import Maxrank444.Real.EverywhereRepeated31Rank8
public import Maxrank444.Real.NonnegativeERSpacesAndKrylovRank8
public import Maxrank444.Real.UniversalSimpleRootRank8
import Maxrank444.Real.ER2BranchIO1CompleteRank8
import Maxrank444.Real.ER2BranchIO3FinalRank8
import Maxrank444.Real.ER2BranchesIIAndIIITheorem
import Maxrank444.Real.BranchIVAllWRank8
import Maxrank444.Real.DefectiveForm22AllCDRank8
import Maxrank444.Real.QuadraticIdentityERComplete
import Maxrank444.Real.DivisionEverywhereRepeatedRank8
import Maxrank444.Real.DivisionFourSpaceRank8Theorem
import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Maxrank444.Real.DoubleJordanTheoremT
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

/-!
# Master ER2 and Everywhere-Repeated Rank-8 Closure

Unifies all ER2 branches (Branch I including generic, O1, O2, O3, Branch II,
Branch III, Branch IV, and exceptional Form (22)) and all sealed Everywhere-Repeated
(ER), real division, and nonnegative-determinant rank-8 theorems into three clean
top-level theorems ready for `MaxRankReal444Theorem.lean`:

1. `er2_branchI_all_hasRankLe_eight`: closes `ER2.O1.er2Tensor x g e w` for **all**
   real `(x, g, e, w)`, sealing R55 Theorem B alongside O1, O2, and O3 with zero gaps.
2. `er2_complex_all_hasRankLe_eight` & `er2_all_branches_hasRankLe_eight`: closes the
   full R52 §5 polynomial ER2 family `er2ComplexTensor a c w` for **all** `a, c : ℂ`
   and `w : ℝ`, together with all specializations (Branches I, II, III, IV, O1/O2/O3,
   and exceptional `r = 1/2` Form (22)).
3. `everywhere_repeated_master_hasRankLe_eight`: unified unconditional dispatch across
   all ER2 branches, scalar-square (`QuadraticIdentityERComplete`), real division
   (`DivisionFourSpaceRank8Theorem` / `DivisionEverywhereRepeatedRank8`), `ρ = 0`,
   `(α)` (unconditionally via `singularThreeSpace_hasRankLe_eight_unconditional`),
   `(β±)`, and R46 nonnegative-determinant families (`NonnegativeERSpacesAndKrylovRank8`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Filter
open scoped Topology BigOperators

set_option backward.isDefEq.respectTransparency false
set_option maxRecDepth 6000
set_option maxHeartbeats 8000000

/-! ### Part 1: Universal Branch I Eigenframe, Sign Reflection, and Shared Absorption -/

private def er2ReflectPhase : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]

private theorem er2_reflect_hasRankLe_eight (x g e w : ℝ)
    (h : HasRankLe (ER2.O1.er2Tensor (-x) (-g) (-e) w) 8) :
    HasRankLe (ER2.O1.er2Tensor x g e w) 8 := by
  let J := er2ReflectPhase
  let C : Matrix (Fin 4) (Fin 4) ℝ := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
  have hJ (U : Matrix (Fin 4) (Fin 4) ℝ) : J*U*J =
      !![-U 1 1, U 1 0, -U 1 3, U 1 2; U 0 1, -U 0 0, U 0 3, -U 0 2;
         -U 3 1, U 3 0, -U 3 3, U 3 2; U 2 1, -U 2 0, U 2 3, -U 2 2] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [J, er2ReflectPhase, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  have h1 : J*J = -1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [J, er2ReflectPhase, Matrix.mul_apply, Fin.sum_univ_four]
  have hx : J*ER2.er2X*J = -ER2.er2X := by
    rw [hJ]; ext i j; fin_cases i <;> fin_cases j <;> norm_num [ER2.er2X]
  have hm : J*ER2.O1.er2M (-x) (-g) (-e) w*J = ER2.O1.er2M x g e w := by
    rw [hJ]; ext i j; fin_cases i <;> fin_cases j <;> norm_num [ER2.O1.er2M] <;> ring
  have hz : J*ER2.O1.er2Z (-x) (-g) (-e) w*J = ER2.O1.er2Z x g e w := by
    rw [hJ]; ext i j; fin_cases i <;> fin_cases j <;> norm_num [ER2.O1.er2Z] <;> ring
  have he : ER2.O1.er2Tensor x g e w = fun i : Fin 4 =>
      ∑ k : Fin 4, C i k • (J * ER2.O1.er2Tensor (-x) (-g) (-e) w k * J) := by
    funext i; fin_cases i <;> simp [ER2.O1.er2Tensor, C, Fin.sum_univ_four, h1, hx, hm, hz]
  rw [he]
  exact hasRankLe_slice_map C (hasRankLe_mul_right J (hasRankLe_mul_left J h))

private def branchIShear (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,-4*x*g,-2*(x^2-g^2); 0,1,2*(x^2-g^2),-4*x*g; 0,0,1,0; 0,0,0,1]

private def branchIShearInv (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,4*x*g,2*(x^2-g^2); 0,1,-2*(x^2-g^2),4*x*g; 0,0,1,0; 0,0,0,1]

private theorem branchIShear_cancel (x g : ℝ) :
    branchIShearInv x g * branchIShear x g = 1 ∧ branchIShear x g * branchIShearInv x g = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [branchIShear, branchIShearInv, Matrix.mul_apply, Fin.sum_univ_four]

private theorem branchIShear_det (x g : ℝ) : (branchIShear x g).det = 1 := by
  simp [branchIShear, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]

private theorem branchIShear_intertwines_XM (x g e h : ℝ) :
    ER2.er2X * branchIShear x g = branchIShear x g * ER2.er2X ∧
    ER2.O1.er2M x g e (h - 2*g*e) * branchIShear x g =
      branchIShear x g * ER2.er2M false e h := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [branchIShear, ER2.er2X, ER2.O1.er2M, ER2.er2M, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private def branchIZDiff (x g e t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let d := ER2.beta e * ER2.chartN t
  !![(64*e^3*g*t + 32*e^3*t^2*x - 32*e^3*x + 16*e^2*g^2*t^2 - 16*e^2*g^2 - 8*e^2*g*t^2 -
        64*e^2*g*t*x - 8*e^2*g - 16*e^2*t^2*x^2 + 16*e^2*x^2 - 16*e*g*t + 4*g^2*t^2 - 4*g^2 +
        2*g*t^2 + 16*g*t*x + 2*g - 4*t^2*x^2 + 4*x^2)/d,
      (32*e^3*g*t^2 - 32*e^3*g - 64*e^3*t*x - 32*e^2*g^2*t - 32*e^2*g*t^2*x + 32*e^2*g*x +
        24*e^2*t^2*x + 32*e^2*t*x^2 + 24*e^2*x + 16*e*g^2*t^2 + 16*e*g^2 - 8*e*g*t^2 + 8*e*g -
        16*e*t^2*x^2 - 16*e*x^2 - 8*g^2*t + 8*g*t^2*x - 8*g*x - 2*t^2*x + 8*t*x^2 - 2*x)/d,
      0, 0;
     (32*e^3*g*t^2 - 32*e^3*g - 64*e^3*t*x - 32*e^2*g^2*t - 32*e^2*g*t^2*x + 32*e^2*g*x -
        24*e^2*t^2*x + 32*e^2*t*x^2 - 24*e^2*x - 16*e*g^2*t^2 - 16*e*g^2 - 8*e*g*t^2 + 8*e*g +
        16*e*t^2*x^2 + 16*e*x^2 - 8*g^2*t + 8*g*t^2*x - 8*g*x + 2*t^2*x + 8*t*x^2 + 2*x)/d,
      (-64*e^3*g*t - 32*e^3*t^2*x + 32*e^3*x - 16*e^2*g^2*t^2 + 16*e^2*g^2 - 8*e^2*g*t^2 +
        64*e^2*g*t*x - 8*e^2*g + 16*e^2*t^2*x^2 - 16*e^2*x^2 + 16*e*g*t - 4*g^2*t^2 + 4*g^2 +
        2*g*t^2 - 16*g*t*x + 2*g + 4*t^2*x^2 - 4*x^2)/d,
      0, 0;
     0,
      32*t*ER2.beta e*(-8*e^3*t^2*x - 8*e^3*x - 4*e^2*g*t^2 + 4*e^2*g + 8*e^2*t^2*x^2 +
        8*e^2*t*x + 8*e^2*x^2 + 8*e*g^2*t - 8*e*t*x^2 - 2*g^2*t^2 - 2*g^2 + g*t^2 - g),
      (16*e^2*g^2*t^2 - 16*e^2*g^2 + 8*e^2*g*t^2 + 64*e^2*g*t*x + 8*e^2*g - 16*e^2*t^2*x^2 +
        16*e^2*x^2 + 8*e*t^2*x - 8*e*x + 4*g^2*t^2 - 4*g^2 - 2*g*t^2 - 16*g*t*x - 2*g -
        4*t^2*x^2 + 4*x^2)/d,
      (-32*e^2*g^2*t + 32*e^2*g*t^2*x - 32*e^2*g*x + 8*e^2*t^2*x + 32*e^2*t*x^2 + 8*e^2*x +
        16*e*g^2*t^2 + 16*e*g^2 - 16*e*t^2*x^2 - 16*e*t*x - 16*e*x^2 - 8*g^2*t - 8*g*t^2*x +
        8*g*x + 2*t^2*x + 8*t*x^2 + 2*x)/d;
     32*t*ER2.beta e*(-8*e^3*t^2*x - 8*e^3*x + 4*e^2*g*t^2 - 4*e^2*g + 8*e^2*t^2*x^2 -
        8*e^2*t*x + 8*e^2*x^2 - 8*e*g^2*t + 8*e*t*x^2 - 2*g^2*t^2 - 2*g^2 - g*t^2 + g),
      0,
      (-32*e^2*g^2*t + 32*e^2*g*t^2*x - 32*e^2*g*x - 8*e^2*t^2*x + 32*e^2*t*x^2 - 8*e^2*x -
        16*e*g^2*t^2 - 16*e*g^2 + 16*e*t^2*x^2 - 16*e*t*x + 16*e*x^2 - 8*g^2*t - 8*g*t^2*x +
        8*g*x - 2*t^2*x + 8*t*x^2 - 2*x)/d,
      (-16*e^2*g^2*t^2 + 16*e^2*g^2 + 8*e^2*g*t^2 - 64*e^2*g*t*x + 8*e^2*g + 16*e^2*t^2*x^2 -
        16*e^2*x^2 - 8*e*t^2*x + 8*e*x - 4*g^2*t^2 + 4*g^2 - 2*g*t^2 + 16*g*t*x - 2*g +
        4*t^2*x^2 - 4*x^2)/d]

private def branchIZ (x g e t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ER2.chartZ false e t + branchIZDiff x g e t

private def branchIZdiffOrig (x g e h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-4*g^2 + 2*g + 4*x^2, 8*g*x - 2*x,
     -8*e^3*g + 16*e^2*g*x + 12*e^2*x - 2*e*g - 8*e*h*x - 16*e*x^2 + 8*g^2*h - 4*g*h - 4*g*x + 8*h*x^2 + x,
     8*e^3*x - 12*e^2*g - 16*e^2*x^2 - 8*e*g*h + 16*e*g*x + 2*e*x - 4*g^2 + g - 4*h*x;
     8*g*x + 2*x, 4*g^2 + 2*g - 4*x^2,
     8*e^3*x + 12*e^2*g - 16*e^2*x^2 - 8*e*g*h - 16*e*g*x + 2*e*x - 4*g^2 - g + 4*h*x,
     8*e^3*g - 16*e^2*g*x + 12*e^2*x + 2*e*g + 8*e*h*x - 16*e*x^2 - 8*g^2*h - 4*g*h + 4*g*x - 8*h*x^2 + x;
     0, 0, 8*e*x + 4*g^2 - 2*g - 4*x^2, -8*e*g + 8*g*x + 2*x;
     0, 0, -8*e*g + 8*g*x - 2*x, -8*e*x - 4*g^2 - 2*g + 4*x^2]

private def er2FramePhi (e t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-128*e^4*t^2 - 64*e^3*t^3 + 64*e^3*t + 64*e^2*t^2 + 16*e*t^3 - 16*e*t - 8*t^2,
     64*e^4*t^3 - 64*e^4*t + 128*e^3*t^2 - 32*e*t^2 - 4*t^3 + 4*t, 1, 0;
     -64*e^4*t^3 + 64*e^4*t + 128*e^3*t^2 - 32*e*t^2 + 4*t^3 - 4*t,
     -128*e^4*t^2 + 64*e^3*t^3 - 64*e^3*t + 64*e^2*t^2 - 16*e*t^3 + 16*e*t - 8*t^2, 0, 1;
     0, 128*e^2*t^2 - 32*t^2, 0, 0;
     -128*e^2*t^2 + 32*t^2, 0, 0, 0]

private theorem branchIZdiffOrig_eq (x g e h : ℝ) :
    branchIShearInv x g * ER2.O1.er2Z x g e (h - 2*g*e) * branchIShear x g -
      ER2.er2Z false e h = branchIZdiffOrig x g e h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [branchIShear, branchIShearInv, ER2.O1.er2Z, ER2.er2Z, branchIZdiffOrig] <;> ring

private theorem er2Frame_false_eq (e t : ℝ) (ht : t ≠ 0) :
    ER2.er2Frame false e t = er2FramePhi e t *
      !![t+2*e,2*e*t-1,0,0; 2*e*t+1,t-2*e,0,0; 0,0,t+2*e,2*e*t-1; 0,0,2*e*t+1,t-2*e] := by
  dsimp only [ER2.er2Frame]; congr 1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [er2FramePhi, DoubleJordan.nilpotentPart, ER2.er2M, ER2.chartLambda,
      ER2.beta, ER2.chartN, Matrix.one_apply, pow_two] <;>
    (field_simp [ht]; ring)

private theorem branchIZ_intertwines (x g e t : ℝ) (ht : t ≠ 0) (hb : ER2.beta e ≠ 0) :
    let h := ER2.beta e * (t^2 - 1) / (8*t)
    let Q := branchIShear x g * ER2.er2Frame false e t
    ER2.O1.er2Z x g e (h - 2*g*e) * Q = Q * branchIZ x g e t := by
  intro h Q
  have hN := (ER2.chartN_pos t).ne'
  have hZd : branchIZdiffOrig x g e h * ER2.er2Frame false e t =
      ER2.er2Frame false e t * branchIZDiff x g e t := by
    rw [er2Frame_false_eq e t ht]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [h, branchIZdiffOrig, er2FramePhi, branchIZDiff,
        Matrix.mul_apply, Fin.sum_univ_four] <;>
      field_simp [ht, hb, hN] <;> simp only [ER2.beta, ER2.chartN] <;> ring
  have hsum : branchIShearInv x g * ER2.O1.er2Z x g e (h - 2*g*e) * branchIShear x g =
      ER2.er2Z false e h + branchIZdiffOrig x g e h := by
    rw [← branchIZdiffOrig_eq x g e h]; abel
  calc
    ER2.O1.er2Z x g e (h - 2*g*e) * Q
        = branchIShear x g * (branchIShearInv x g * ER2.O1.er2Z x g e (h - 2*g*e) *
            branchIShear x g) * ER2.er2Frame false e t := by
          dsimp [Q]; simp only [← Matrix.mul_assoc, (branchIShear_cancel x g).2, Matrix.one_mul]
    _ = branchIShear x g * (ER2.er2Z false e h * ER2.er2Frame false e t +
          branchIZdiffOrig x g e h * ER2.er2Frame false e t) := by
          rw [hsum, Matrix.mul_assoc, Matrix.add_mul]
    _ = Q * branchIZ x g e t := by
          rw [ER2.er2Frame_intertwines_Z false e t ht hb, hZd, ← Matrix.mul_add]
          simp [Q, branchIZ, Matrix.mul_assoc]

private theorem branchI_eigenframe_transport (x g e t : ℝ) (ht : t ≠ 0) (hb : ER2.beta e ≠ 0)
    (hRank : HasRankLe (![1,
      ER2.eigenM (ER2.chartLambda e t) (ER2.chartU11 e t) (ER2.chartU12 e t),
      ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t) (ER2.x12 e t) (ER2.x21 e t),
      branchIZ x g e t] : Tensor3 ℝ 4 4 4) 8) :
    HasRankLe (ER2.O1.er2Tensor x g e (ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e)) 8 := by
  let Q := branchIShear x g * ER2.er2Frame false e t
  have hQ : Q.det ≠ 0 := by
    rw [Matrix.det_mul, branchIShear_det, one_mul, ER2.er2Frame_det]
    unfold ER2.frameDet
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht))
      (pow_ne_zero _ hb)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
  have hinv := Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr hQ)
  have hX : ER2.er2X * Q = Q * ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t)
      (ER2.chartJ21 e t) (ER2.x12 e t) (ER2.x21 e t) := by
    dsimp [Q]
    rw [← Matrix.mul_assoc, (branchIShear_intertwines_XM x g e (ER2.beta e*(t^2-1)/(8*t))).1,
      Matrix.mul_assoc, ER2.er2Frame_intertwines_X false e t ht hb, Matrix.mul_assoc]
  have hM : ER2.O1.er2M x g e (ER2.beta e*(t^2-1)/(8*t) - 2*g*e) * Q =
      Q * ER2.eigenM (ER2.chartLambda e t) (ER2.chartU11 e t) (ER2.chartU12 e t) := by
    dsimp [Q]
    rw [← Matrix.mul_assoc, (branchIShear_intertwines_XM x g e _).2, Matrix.mul_assoc,
      ER2.er2Frame_intertwines_M false e t ht hb, Matrix.mul_assoc]
  have hZ := branchIZ_intertwines x g e t ht hb
  have back (U V : Matrix (Fin 4) (Fin 4) ℝ) (hh : U * Q = Q * V) : Q * V * Q⁻¹ = U := by
    rw [← hh, Matrix.mul_assoc, hinv, Matrix.mul_one]
  have hr := hasRankLe_mul_right Q⁻¹ (hasRankLe_mul_left Q hRank)
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hr using 1
  funext i; fin_cases i <;> simp [ER2.O1.er2Tensor, Fin.sum_univ_four, hinv,
    back _ _ hX, back _ _ hM, back _ _ hZ]

private theorem exists_nat_quadric_parameter_general (a11 a2 t2 t1 t0 : ℝ)
    (ha : a11 ≠ 0 ∨ a2 ≠ 0) (ht : t2 ≠ 0 ∨ t1 ≠ 0 ∨ t0 ≠ 0) :
    ∃ n : ℕ, a11*(n : ℝ) + a2 ≠ 0 ∧ t2*(n : ℝ)^2 + t1*(n : ℝ) + t0 ≠ 0 := by
  let p : ℝ[X] := C a11*X + C a2
  let q : ℝ[X] := C t2*X^2 + C t1*X + C t0
  have hp : p ≠ 0 := by
    intro hz
    have h1 := congrArg (fun f : ℝ[X] => f.coeff 1) hz
    have h0 := congrArg (fun f : ℝ[X] => f.coeff 0) hz
    simp [p] at h1 h0; rcases ha with ha | ha <;> contradiction
  have hq : q ≠ 0 := by
    intro hz
    have h2 := congrArg (fun f : ℝ[X] => f.coeff 2) hz
    have h1 := congrArg (fun f : ℝ[X] => f.coeff 1) hz
    have h0 := congrArg (fun f : ℝ[X] => f.coeff 0) hz
    simp [q] at h2 h1 h0; rcases ht with h | h | h <;> contradiction
  obtain ⟨n, hn⟩ := ER2.exists_nat_eval_ne_zero (p*q) (mul_ne_zero hp hq)
  rw [Polynomial.eval_mul] at hn
  exact ⟨n, by simpa [p, q] using mul_ne_zero_iff.mp hn⟩

private theorem eigenM_secular_neg_general (lam u11 u12 sp sm a b R : ℝ) (v : Fin 4 → ℝ)
    (hl : lam ≠ 0) (hsp : u11*sp < 0) (hsm : -u11*sm < 0) (hv2 : v 2 ≠ 0) (hv3 : v 3 ≠ 0) :
    let M := ER2.eigenM lam u11 u12
    let Om := ER2.eigenOmega sp sm a b R
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt (lam^2)) < 0 ∧
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt (lam^2)) < 0 := by
  dsimp only
  have he : (Div443.secularPolynomial (ER2.eigenM lam u11 u12) v
      (ER2.eigenOmega sp sm a b R *ᵥ v)).eval lam = 4*lam^2*u11*sp*(v 2)^2 ∧
    (Div443.secularPolynomial (ER2.eigenM lam u11 u12) v
      (ER2.eigenOmega sp sm a b R *ᵥ v)).eval (-lam) = -4*lam^2*u11*sm*(v 3)^2 := by
    constructor <;> simp [Div443.eval_secularPolynomial, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove, Matrix.scalar_apply, Matrix.diagonal_apply,
      ER2.eigenM, ER2.eigenOmega] <;> ring
  have hplus : 4*lam^2*u11*sp*(v 2)^2 < 0 := by
    have := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0:ℝ)<4) (sq_pos_of_ne_zero hl)) hsp
    convert mul_neg_of_neg_of_pos this (sq_pos_of_ne_zero hv2) using 1; ring
  have hminus : -4*lam^2*u11*sm*(v 3)^2 < 0 := by
    have := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0:ℝ)<4) (sq_pos_of_ne_zero hl)) hsm
    convert mul_neg_of_neg_of_pos this (sq_pos_of_ne_zero hv3) using 1; ring
  rw [Real.sqrt_sq_eq_abs]
  rcases le_total 0 lam with h | h
  · rw [abs_of_nonneg h, he.1, he.2]; exact ⟨hminus, hplus⟩
  · rw [abs_of_nonpos h, neg_neg, he.1, he.2]; exact ⟨hplus, hminus⟩

private def localExplicitInterp (l h j k m x y p q z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let a := j+x*q+k*z; let b := (y*p+m-j*z)/z; let d := h*(a-b)/(2*l)
  !![a,0,j*p+k*q-a*p-d*z,d; 0,b,d,(m*p-j*q-b*q-d)/z; 0,0,a,0; 0,0,0,b]

private def localSlopePoly (l h j k m x y p₀ p₁ q₀ q₁ e : ℝ) : ℝ[X] :=
  let p := C p₀+C p₁*X; let q := C q₀+C q₁*X
  let a := C j+C x*q+C k*X; let b := C (y*p₀+m)+C (y*p₁-j)*X
  let d := C (h/(2*l))*(X*a-b); let c := C j*p+C k*q-a*p-d
  let f := C m*X*p-C j*X*q-b*q-d
  show ℝ[X] from -(X*b+C j*X^2)*C (k*y+m*x)+f*C (x*y) + C e*((-X^2*a+C j*X^2)*C (k*y+m*x)+X^2*c*C (x*y))

private theorem exists_z_H6_coeff0 (l u h j k m x y sp sm a b R : ℝ)
    (hl : l ≠ 0) (hu : u ≠ 0) (hK : sp*x - sm*y ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0)
    (hd : x*y*a + sp*(k*y - m*x) ≠ 0) (hf : h*(sp*x - sm*y) - 2*l*y*R ≠ 0) :
    ∃ z : ℝ, z ≠ 0 ∧ ∀ q : ℝ[X], q = 1 ∨ q = X →
      let M := ER2.eigenM l u h
      let A := ER2.eigenX j k m x y
      let v := ER2.skewKernel (Div443.skewForm (ER2.eigenOmega sp sm a b R) A) z
      let B := DoubleJordan.interpolationResidual M A v
      let L := DoubleJordan.nilpotentPart M (l^2) * aeval M q
      ∃ s : ℝ, (B - s • (L*B)).adjugate.trace ≠ 0 := by
  let K := sp*x - sm*y
  let p₀ := -(sp*k - sm*m + x*a)/K; let p₁ := -x*R/K
  let q₀ := y*R/K; let q₁ := (y*b - (sp*k - sm*m))/K
  have hc0 (e : ℝ) : (localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ e).coeff 0 ≠ 0 := by
    have h0 : (localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ e).coeff 0 =
        x*y*(m + y*p₀)*(h/(2*l) - q₀) := by
      rw [Polynomial.coeff_zero_eq_eval_zero]; simp [localSlopePoly]; ring
    have he : (localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ e).coeff 0 =
        -x*y*(x*y*a + sp*(k*y - m*x))*(h*(sp*x - sm*y) - 2*l*y*R) / (2*l*(sp*x - sm*y)^2) := by
      rw [h0]; dsimp only [p₀, q₀]
      have hk : sp * x - sm * y = K := rfl
      have hK' : K ≠ 0 := hK
      rw [hk]
      field_simp [hK', hl]
      linear_combination -x * y * m * (h * K - 2 * l * y * R) * hk
    rw [he]
    exact div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hx) hy) hd) hf)
      (mul_ne_zero (mul_ne_zero (by norm_num) hl) (pow_ne_zero 2 hK))
  have hp : localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ 1 ≠ 0 := fun hz => hc0 1 (by rw [hz]; simp)
  have hm : localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ (-1) ≠ 0 := fun hz => hc0 (-1) (by rw [hz]; simp)
  obtain ⟨n, hn⟩ := ER2.exists_nat_eval_ne_zero
    (X * localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ 1 * localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ (-1))
    (mul_ne_zero (mul_ne_zero X_ne_zero hp) hm)
  simp only [eval_mul, eval_X, mul_ne_zero_iff] at hn
  obtain ⟨⟨hz, hp'⟩, hm'⟩ := hn
  refine ⟨n, hz, ?_⟩
  intro q hq M A v B L
  have hv_eq : v = ![p₀ + p₁*n, q₀ + q₁*n, 1, n] := by
    ext i; fin_cases i <;>
      simp [v, ER2.skewKernel, DoubleJordan.kernelChart, Div443.skewForm, ER2.eigenOmega,
        A, ER2.eigenX, p₀, p₁, q₀, q₁, K, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have hint : localExplicitInterp l h j k m x y (p₀+p₁*n) (q₀+q₁*n) n =
      Div443.krylovOperator M v (A *ᵥ v) := by
    rw [hv_eq]
    apply Div443.krylovOperator_unique
    · rw [ER2.eigenM_krylov_det]
      simpa using mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num : (16:ℝ)≠0)
        (pow_ne_zero 4 hl)) (pow_ne_zero 2 hu)) (pow_ne_zero 2 hz)
    · ext i j'; fin_cases i <;> fin_cases j' <;>
        simp [localExplicitInterp, M, ER2.eigenM, Matrix.mul_apply, Fin.sum_univ_four] <;>
        field_simp [hl, hz] <;> ring
    · ext i; fin_cases i <;>
        simp [localExplicitInterp, A, ER2.eigenX, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;>
        field_simp [hl, hz] <;> ring
  have hres (e : ℝ) : (localSlopePoly l h j k m x y p₀ p₁ q₀ q₁ e).eval (n : ℝ) =
      (n : ℝ)^2 * (B.adjugate 2 0 + e * B.adjugate 3 1) := by
    dsimp only [B]; unfold DoubleJordan.interpolationResidual; rw [← hint]
    simp [localSlopePoly, localExplicitInterp, A, ER2.eigenX,
      Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]
    field_simp [hl, hz]; ring
  have hplus : B.adjugate 2 0 + B.adjugate 3 1 ≠ 0 := fun hh =>
    hp' (by have := hres 1; simp only [one_mul] at this; rw [this, hh, mul_zero])
  have hminus : B.adjugate 2 0 - B.adjugate 3 1 ≠ 0 := fun hh =>
    hm' (by have := hres (-1); simp only [neg_one_mul, ← sub_eq_add_neg] at this; rw [this, hh, mul_zero])
  have htr : (B.adjugate * L).trace ≠ 0 := by
    rcases hq with rfl | rfl
    · have : (B.adjugate * L).trace = 2*l*u*(B.adjugate 2 0 + B.adjugate 3 1) := by
        simp [L, M, ER2.eigenM_nilpotentPart, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]; ring
      rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu) hplus
    · have : (B.adjugate * L).trace = 2*l*u*l*(B.adjugate 2 0 - B.adjugate 3 1) := by
        dsimp only [L, M]; rw [ER2.eigenM_nilpotentPart]
        simp [ER2.eigenM, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]; ring
      rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu) hl) hminus
  obtain ⟨s, hs⟩ := DoubleJordan.exists_residual_coeff_one_ne_zero_of_trace B L
    (DoubleJordan.polynomial_jordanDirection_sq_zero M (l^2) q (ER2.eigenM_charpoly l u h)) htr
  exact ⟨s, by simpa only [DoubleJordan.charpoly_coeff_one_eq_neg_trace_adjugate, neg_ne_zero] using hs⟩

/-! ### Part 2: Closing All Strata of Normalized Branch I `ER2.O1.er2Tensor x g e w` -/

private theorem branchI_absorption_off_gamma (x g e t sp sm R y z : ℝ)
    (ht : t ≠ 0) (hb : ER2.beta e ≠ 0)
    (hsp_ne : sp ≠ 0) (hsm_ne : sm ≠ 0)
    (hR : 2 * ER2.chartLambda e t * R = ER2.chartU12 e t * (sp - sm))
    (hsp_neg : ER2.chartU11 e t * sp < 0) (hsm_neg : -ER2.chartU11 e t * sm < 0)
    (hpivot : sp * ER2.x12 e t - sm * ER2.x21 e t ≠ 0)
    (hxy : ER2.x12 e t * ER2.x21 e t ≠ 0)
    (hz : z ≠ 0)
    (hd : ER2.quadricA11 (ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
      (ER2.x12 e t) (ER2.x21 e t)) sp sm R * y +
      ER2.quadricA2 (ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
      (ER2.x12 e t) (ER2.x21 e t)) sp sm R ≠ 0)
    (hpol : ER2.polarizationValue (ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t)
      (ER2.chartJ21 e t) (ER2.x12 e t) (ER2.x21 e t)) (branchIZ x g e t) sp sm R y
      (ER2.rationalRho (ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
        (ER2.x12 e t) (ER2.x21 e t)) sp sm R y) ≠ 0)
    (hH6 : ∀ q : ℝ[X], q = 1 ∨ q = X →
      let M := ER2.eigenM (ER2.chartLambda e t) (ER2.chartU11 e t) (ER2.chartU12 e t)
      let A := ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
        (ER2.x12 e t) (ER2.x21 e t)
      let Om := ER2.eigenOmega sp sm y (ER2.rationalRho A sp sm R y) R
      let v := ER2.skewKernel (Div443.skewForm Om A) z
      let B := DoubleJordan.interpolationResidual M A v
      let L := DoubleJordan.nilpotentPart M ((ER2.chartLambda e t)^2) * aeval M q
      ∃ s : ℝ, (B - s • (L*B)).adjugate.trace ≠ 0) :
    HasRankLe (ER2.O1.er2Tensor x g e (ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e)) 8 := by
  let M := ER2.eigenM (ER2.chartLambda e t) (ER2.chartU11 e t) (ER2.chartU12 e t)
  let A := ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
    (ER2.x12 e t) (ER2.x21 e t)
  let D := branchIZ x g e t
  let Om := ER2.eigenOmega sp sm y (ER2.rationalRho A sp sm R y) R
  let v := ER2.skewKernel (Div443.skewForm Om A) z
  obtain ⟨hl, hu⟩ := ER2.chart_jordan_parameters_ne_zero e t ht hb
  have hpf : Div443.pfaffian (Om*A - A.transpose*Om) = 0 := ER2.rationalRho_solves A sp sm R y hd
  have hpiv : (Div443.skewForm Om A) 0 1 ≠ 0 := by
    have : (Div443.skewForm Om A) 0 1 = sp * ER2.x12 e t - sm * ER2.x21 e t := by
      simp [Div443.skewForm, Om, A, ER2.eigenOmega, ER2.eigenX, Matrix.mul_apply, Fin.sum_univ_four]; ring
    rwa [this]
  have hker : (Om*A - A.transpose*Om) *ᵥ v = 0 :=
    ER2.skewKernel_apply _ z (Div443.skewForm_transpose Om A (ER2.eigenOmega_symmetric _ _ _ _ _)) hpiv hpf
  have hv := ER2.chart_skewKernel_cyclic (Div443.skewForm Om A) e t z ht hb hz
  obtain ⟨hm, hp⟩ := eigenM_secular_neg_general _ _ _ sp sm _ _ R v hl hsp_neg hsm_neg
    (by simp [v, ER2.skewKernel, DoubleJordan.kernelChart])
    (by simpa [v, ER2.skewKernel, DoubleJordan.kernelChart] using hz)
  obtain ⟨q, hq, hc, hgap⟩ := ER2.interpolationResidual_H5 _ _ _ hl hu A v rfl rfl (by simpa [A, ER2.eigenX] using hxy)
  have hpol' : Div443.pfaffian ((Om*A - A.transpose*Om) + (Om*D - D.transpose*Om)) -
      Div443.pfaffian (Om*A - A.transpose*Om) - Div443.pfaffian (Om*D - D.transpose*Om) ≠ 0 := by
    have hsum : Om*(A+D) - (A+D).transpose*Om = (Om*A - A.transpose*Om) + (Om*D - D.transpose*Om) := by
      simp only [Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]; abel
    change Div443.pfaffian (Om*(A+D) - (A+D).transpose*Om) -
      Div443.pfaffian (Om*A - A.transpose*Om) - Div443.pfaffian (Om*D - D.transpose*Om) ≠ 0 at hpol
    rwa [hsum] at hpol
  have hRank := DoubleJordan.doubleJordan_absorption_hasRankLe_eight M A D Om v
    ((ER2.chartLambda e t)^2) q (ER2.eigenOmega_symmetric _ _ _ _ _)
    (by rw [ER2.eigenOmega_det]; exact pow_ne_zero _ (mul_ne_zero hsp_ne hsm_ne))
    (ER2.eigenM_symmetrizer _ _ _ _ _ _ _ _ hR) (sq_pos_of_ne_zero hl)
    (ER2.eigenM_charpoly _ _ _) ⟨0, 1, by decide, hpiv⟩ hpf hker hpol' hv hm hp hc hgap (hH6 q hq)
  exact branchI_eigenframe_transport x g e t ht hb hRank

private def branchIPhiR (x g e t : ℝ) : ℝ :=
  let N := ER2.chartN t
  4*e^3*N^2 - 4*e^2*t*N - 4*e*t^2 + t*N - 8*(e^2*N^2 - t^2)*x - 4*e*(t^2 - 1)*N*g

private def branchIPhiI (g e t : ℝ) : ℝ :=
  (t^2 - 1) * (4*t*g - e*(t^2 - 1))

private theorem branchI_polarLeading (x g e t : ℝ) (ht : t ≠ 0) (hb : ER2.beta e ≠ 0) :
    ER2.polarLeading (ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
      (ER2.x12 e t) (ER2.x21 e t)) (branchIZ x g e t)
      (ER2.jordanWeightPlus e t) (ER2.jordanWeightMinus e t) (ER2.jordanR12 e t) =
    2^15 * t^4 * (ER2.beta e)^6 * ER2.chartN t * ((branchIPhiR x g e t)^2 + (branchIPhiI g e t)^2) := by
  have hN := (ER2.chartN_pos t).ne'
  rw [ER2.polarLeading_eigenX]
  simp [branchIZ, branchIZDiff, ER2.chartZ, ER2.chartZLeft, ER2.chartZRight, ER2.chartZ21,
    ER2.chartJ12, ER2.chartJ21, ER2.x12, ER2.x21, ER2.z12, ER2.jordanWeightMinus,
    branchIPhiR, branchIPhiI]
  field_simp [ht, hb, hN]
  simp only [ER2.beta, ER2.chartN]; ring

private theorem polarMiddle_eigenX_t1 (k l x1 x2 sp : ℝ) (D : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : D 2 0 = 0) (h31 : D 3 1 = 0) :
    ER2.polarMiddle (ER2.eigenX 0 k l x1 x2) D sp (-sp) 0 =
      sp^2*(-D 0 1*k*x1*x2 - D 0 1*k*x2^2 + D 0 3*x1^2*x2 + D 0 3*x1*x2^2 -
        2*D 1 0*k*x1*x2 + D 1 0*l*x1^2 - D 1 0*l*x1*x2 + D 1 2*x1^2*x2 + D 1 2*x1*x2^2 +
        D 2 1*k^2*x2 + 2*D 2 1*k*l*x2 + D 2 1*l^2*x2 - D 2 3*k*x1*x2 + D 2 3*k*x2^2 -
        2*D 2 3*l*x1*x2 + D 3 0*k^2*x1 + 2*D 3 0*k*l*x1 + D 3 0*l^2*x1 -
        D 3 2*l*x1^2 - D 3 2*l*x1*x2) := by
  simp [ER2.polarMiddle, ER2.mixedA1, ER2.mixedA0, ER2.mixedA11, ER2.mixedA2,
    ER2.quadricA11, ER2.quadricA1, ER2.quadricA2, ER2.quadricA0, ER2.quadricValue,
    Div443.pfaffian, Div443.skewForm, ER2.eigenOmega, ER2.eigenX,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, h20, h31]
  ring

private theorem polarConstant_eigenX_t1 (k l x1 x2 sp : ℝ) (D : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : D 2 0 = 0) (h31 : D 3 1 = 0) :
    ER2.polarConstant (ER2.eigenX 0 k l x1 x2) D sp (-sp) 0 =
      -sp^3*(-D 0 1*k*l*x1 - D 0 1*k*l*x2 - D 0 1*l^2*x1 - D 0 1*l^2*x2 -
        D 0 3*k*x1*x2 - D 0 3*k*x2^2 + D 0 3*l*x1^2 + D 0 3*l*x1*x2 +
        D 1 0*k^2*x2 - D 1 0*k*l*x1 + D 1 0*k*l*x2 - D 1 0*l^2*x1 -
        D 1 2*k*x1*x2 - D 1 2*k*x2^2 + D 1 2*l*x1^2 + D 1 2*l*x1*x2 +
        D 2 1*k^2*l + 2*D 2 1*k*l^2 + D 2 1*l^3 +
        D 2 3*k^2*x2 - D 2 3*k*l*x1 + D 2 3*k*l*x2 - D 2 3*l^2*x1 -
        D 3 0*k^3 - 2*D 3 0*k^2*l - D 3 0*k*l^2 +
        D 3 2*k^2*x1 + D 3 2*k^2*x2 + D 3 2*k*l*x1 + D 3 2*k*l*x2) := by
  simp [ER2.polarConstant, ER2.mixedA0, ER2.mixedA2,
    ER2.quadricA2, ER2.quadricA0, ER2.quadricValue,
    Div443.pfaffian, Div443.skewForm, ER2.eigenOmega, ER2.eigenX,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, h20, h31]
  ring

private theorem polarConstant_eigenX_e0 (u sp sm R : ℝ) (D : Matrix (Fin 4) (Fin 4) ℝ)
    (h20 : D 2 0 = 0) (h31 : D 3 1 = 0) :
    ER2.polarConstant (ER2.eigenX 0 (-1) 1 (-u) u) D sp sm R =
      -sp*(R*u - sm - sp)*(R*u + sm + sp)*(D 0 1*u - D 2 1 - D 3 0 + D 3 2*u) := by
  simp [ER2.polarConstant, ER2.mixedA0, ER2.mixedA2,
    ER2.quadricA2, ER2.quadricA0, ER2.quadricValue,
    Div443.pfaffian, Div443.skewForm, ER2.eigenOmega, ER2.eigenX,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, h20, h31]
  ring

private theorem branchI_compA_polar (g e : ℝ) (hb : ER2.beta e ≠ 0) :
    let A := ER2.eigenX (ER2.chartJ11 e 1) (ER2.chartJ12 e 1) (ER2.chartJ21 e 1)
      (ER2.x12 e 1) (ER2.x21 e 1)
    let D := branchIZ ((2*e - 1)/4) g e 1
    let sp := ER2.jordanWeightPlus e 1; let sm := ER2.jordanWeightMinus e 1; let R := ER2.jordanR12 e 1
    ER2.polarMiddle A D sp sm R = -2^25 * e * g^2 * (ER2.beta e)^7 * (4*e^2 + 1) ∧
    (g = 0 → ER2.polarConstant A D sp sm R = 2^22 * e^2 * (ER2.beta e)^9 * (4*e^2 + 3)) := by
  have hj11 : ER2.chartJ11 e 1 = 0 := by simp [ER2.chartJ11]
  have hsm : ER2.jordanWeightMinus e 1 = -ER2.jordanWeightPlus e 1 := by
    simp [ER2.jordanWeightPlus, ER2.jordanWeightMinus]
  have hR : ER2.jordanR12 e 1 = 0 := by simp [ER2.jordanR12]
  have h20 : branchIZ ((2*e - 1)/4) g e 1 2 0 = 0 := by simp [branchIZ, ER2.chartZ, branchIZDiff]
  have h31 : branchIZ ((2*e - 1)/4) g e 1 3 1 = 0 := by simp [branchIZ, ER2.chartZ, branchIZDiff]
  constructor
  · rw [hj11, hsm, hR, polarMiddle_eigenX_t1 _ _ _ _ _ _ h20 h31]
    simp [branchIZ, branchIZDiff, ER2.chartZ, ER2.chartZLeft, ER2.chartZRight, ER2.chartZUpper,
      ER2.chartZ21, ER2.z12, ER2.chartJ12, ER2.chartJ21, ER2.x12, ER2.x21,
      ER2.jordanWeightPlus, ER2.chartN]
    field_simp [hb]; simp only [ER2.beta]; ring
  · rintro rfl; rw [hj11, hsm, hR, polarConstant_eigenX_t1 _ _ _ _ _ _ h20 h31]
    simp [branchIZ, branchIZDiff, ER2.chartZ, ER2.chartZLeft, ER2.chartZRight, ER2.chartZUpper,
      ER2.chartZ21, ER2.z12, ER2.chartJ12, ER2.chartJ21, ER2.x12, ER2.x21,
      ER2.jordanWeightPlus, ER2.chartN]
    field_simp [hb]; simp only [ER2.beta]; ring

private theorem branchI_e0_polar (x g t mu : ℝ) (ht : t ≠ 0) :
    let A := ER2.eigenX (ER2.chartJ11 0 t) (ER2.chartJ12 0 t) (ER2.chartJ21 0 t)
      (ER2.x12 0 t) (ER2.x21 0 t)
    let D := branchIZ x g 0 t
    let N := ER2.chartN t
    let sp := 4*mu*t*N^2; let sm := -4*t*N^2; let R := (t^2 - 1)*(mu + 1)/2
    let c1 := t^4 - 4*t^3 + 2*t^2 + 4*t + 1
    let c2 := t^4 + 4*t^3 + 2*t^2 - 4*t + 1
    ER2.polarLeading A D sp sm R =
      32768 * t^6 * N * ((8*t*x + N)^2 + 16*g^2*(t^2 - 1)^2) ∧
    ER2.polarConstant A D sp sm R =
      -512 * mu * t^4 * N * ((8*t*x - N)^2 + 16*g^2*(t^2 - 1)^2) * (mu*c1 - c2) * (mu*c2 - c1) := by
  have hN := (ER2.chartN_pos t).ne'
  constructor
  · rw [ER2.polarLeading_eigenX]
    simp [branchIZ, branchIZDiff, ER2.chartZ, ER2.chartZLeft, ER2.chartZRight, ER2.chartZ21,
      ER2.chartJ12, ER2.chartJ21, ER2.x12, ER2.x21, ER2.z12, ER2.beta]
    field_simp [ht, hN]; simp only [ER2.chartN]; ring
  · have hA : ER2.eigenX (ER2.chartJ11 0 t) (ER2.chartJ12 0 t) (ER2.chartJ21 0 t)
        (ER2.x12 0 t) (ER2.x21 0 t) = ER2.eigenX 0 (-1) 1 (-(32*t^2)) (32*t^2) := by
      congr 1
      · simp [ER2.chartJ11]
      · unfold ER2.chartJ12 ER2.beta; field_simp [hN]; ring
      · unfold ER2.chartJ21 ER2.beta; field_simp [hN]; ring
      · simp [ER2.x12, ER2.beta]; ring
      · simp [ER2.x21, ER2.beta]; ring
    rw [hA, polarConstant_eigenX_e0 _ _ _ _ _ (by simp [branchIZ, ER2.chartZ, branchIZDiff])
      (by simp [branchIZ, ER2.chartZ, branchIZDiff])]
    simp [branchIZ, branchIZDiff, ER2.chartZ, ER2.chartZLeft, ER2.chartZRight,
      ER2.chartZ21, ER2.z12, ER2.beta]
    field_simp [ht, hN]; simp only [ER2.chartN]; ring

private theorem branchI_e0_t_hasRankLe_eight (x g t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    HasRankLe (ER2.O1.er2Tensor x g 0 (ER2.beta 0 * (t^2 - 1) / (8*t) - 2*g*0)) 8 := by
  let N := ER2.chartN t
  let c1 := t^4 - 4*t^3 + 2*t^2 + 4*t + 1
  let c2 := t^4 + 4*t^3 + 2*t^2 - 4*t + 1
  have hmu_exists : ∃ mu : ℝ, (mu = 2 ∨ mu = 3 ∨ mu = 4) ∧ (mu*c1 - c2)*(mu*c2 - c1) ≠ 0 := by
    have hNp : 0 < N := ER2.chartN_pos t
    have hsum : c1 + c2 = 2*N^2 := by dsimp [c1, c2, N, ER2.chartN]; ring
    have hpos : 0 < c1 + c2 := by rw [hsum]; positivity
    by_contra! h
    have h2 : (2*c1 - c2)*(2*c2 - c1) = 0 := h 2 (Or.inl rfl)
    have h3 : (3*c1 - c2)*(3*c2 - c1) = 0 := h 3 (Or.inr (Or.inl rfl))
    have h4 : (4*c1 - c2)*(4*c2 - c1) = 0 := h 4 (Or.inr (Or.inr rfl))
    rcases mul_eq_zero.mp h2 with h2a | h2b <;>
    rcases mul_eq_zero.mp h3 with h3a | h3b <;>
    rcases mul_eq_zero.mp h4 with h4a | h4b <;> linarith
  obtain ⟨mu, hmu_set, hmu_F⟩ := hmu_exists
  have hmu_pos : 0 < mu := by rcases hmu_set with rfl | rfl | rfl <;> norm_num
  have hmu_ne1 : mu ≠ 1 := by rcases hmu_set with rfl | rfl | rfl <;> norm_num
  let sp := 4*mu*t*N^2; let sm := -4*t*N^2; let R := (t^2 - 1)*(mu + 1)/2
  let A := ER2.eigenX (ER2.chartJ11 0 t) (ER2.chartJ12 0 t) (ER2.chartJ21 0 t)
    (ER2.x12 0 t) (ER2.x21 0 t)
  let D := branchIZ x g 0 t
  have hb0 : ER2.beta 0 ≠ 0 := by norm_num [ER2.beta]
  have hN : N ≠ 0 := (ER2.chartN_pos t).ne'
  have hj12 : ER2.chartJ12 0 t = -1 := by
    unfold ER2.chartJ12 ER2.beta; field_simp [(ER2.chartN_pos t).ne']; ring
  have hj21 : ER2.chartJ21 0 t = 1 := by
    unfold ER2.chartJ21 ER2.beta; field_simp [(ER2.chartN_pos t).ne']; ring
  have hx12 : ER2.x12 0 t = -32*t^2 := by simp [ER2.x12, ER2.beta]; ring
  have hx21 : ER2.x21 0 t = 32*t^2 := by simp [ER2.x21, ER2.beta]; ring
  have ha11 : ER2.quadricA11 A sp sm R = -1024*t^4 := by
    rw [ER2.quadricA11_eq]; simp [A, ER2.eigenX, hx12, hx21]; ring
  have ha2 : ER2.quadricA2 A sp sm R = 0 := by
    rw [ER2.quadricA2_eigenX, hj12, hj21, hx12, hx21]; ring
  obtain ⟨hpL, hpC⟩ := branchI_e0_polar x g t mu ht.ne'
  have hpol_nz : ER2.polarLeading A D sp sm R ≠ 0 ∨ ER2.polarMiddle A D sp sm R ≠ 0 ∨
      ER2.polarConstant A D sp sm R ≠ 0 := by
    by_cases hL : (8*t*x + N)^2 + 16*g^2*(t^2 - 1)^2 = 0
    · right; right; rw [hpC]
      have hsqg : 0 ≤ 16*g^2*(t^2 - 1)^2 := by positivity
      have h8 : 8*t*x + N = 0 := by nlinarith [sq_nonneg (8*t*x + N)]
      have hbr : (8*t*x - N)^2 + 16*g^2*(t^2 - 1)^2 > 0 := by
        have : (8*t*x - N)^2 = 4*N^2 := by nlinarith
        nlinarith [sq_pos_of_ne_zero hN]
      rw [mul_assoc _ (mu*c1 - c2) (mu*c2 - c1)]
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hmu_pos.ne')
        (pow_ne_zero _ ht.ne')) hN) hbr.ne') hmu_F
    · left; rw [hpL]
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne')) hN) hL
  obtain ⟨n, hden, hnum⟩ := exists_nat_quadric_parameter_general
    (ER2.quadricA11 A sp sm R) (ER2.quadricA2 A sp sm R)
    (ER2.polarLeading A D sp sm R) (ER2.polarMiddle A D sp sm R) (ER2.polarConstant A D sp sm R)
    (Or.inl (by rw [ha11]; exact mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))) hpol_nz
  have hpol : ER2.polarizationValue A D sp sm R n (ER2.rationalRho A sp sm R n) ≠ 0 := fun hz =>
    hnum (by have := ER2.actual_polarization_numerator A D sp sm R n hden; rw [hz, zero_mul] at this; exact this.symm)
  have hK : sp * ER2.x12 0 t - sm * ER2.x21 0 t ≠ 0 := by
    rw [hx12, hx21]
    have : sp * (-32*t^2) - sm * (32*t^2) = -128*t^3*N^2*(mu - 1) := by dsimp [sp, sm]; ring
    rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
      (pow_ne_zero _ hN)) (sub_ne_zero.mpr hmu_ne1)
  have hf : ER2.chartU12 0 t * (sp * ER2.x12 0 t - sm * ER2.x21 0 t) -
      2 * ER2.chartLambda 0 t * ER2.x21 0 t * R ≠ 0 := by
    rw [hx12, hx21]
    have : ER2.chartU12 0 t * (sp * (-32*t^2) - sm * (32*t^2)) -
        2 * ER2.chartLambda 0 t * (32*t^2) * R = 8*mu*t*(t^2 - 1)*N := by
      simp [ER2.chartU12, ER2.chartLambda, sp, sm, R, ER2.beta, N]
      field_simp [ht.ne', hN]; ring
    rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hmu_pos.ne')
      ht.ne') (by intro hz; apply ht1; nlinarith)) hN
  have hden_hd : ER2.x12 0 t * ER2.x21 0 t * (n : ℝ) +
      sp * (ER2.chartJ12 0 t * ER2.x21 0 t - ER2.chartJ21 0 t * ER2.x12 0 t) ≠ 0 := by
    rw [ha11, ha2] at hden; rw [hx12, hx21, hj12, hj21]; convert hden using 1; ring
  obtain ⟨hl, hu⟩ := ER2.chart_jordan_parameters_ne_zero 0 t ht.ne' hb0
  obtain ⟨z, hz, hH6⟩ := exists_z_H6_coeff0
    (ER2.chartLambda 0 t) (ER2.chartU11 0 t) (ER2.chartU12 0 t)
    (ER2.chartJ11 0 t) (ER2.chartJ12 0 t) (ER2.chartJ21 0 t)
    (ER2.x12 0 t) (ER2.x21 0 t) sp sm n (ER2.rationalRho A sp sm R n) R
    hl hu hK (by rw [hx12]; exact mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
    (by rw [hx21]; exact mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne')) hden_hd hf
  apply branchI_absorption_off_gamma x g 0 t sp sm R n z ht.ne' hb0
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hmu_pos.ne') ht.ne') (pow_ne_zero _ hN))
    (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hN))
    (by simp [ER2.chartLambda, ER2.chartU12, sp, sm, R, ER2.beta, N]; field_simp [ht.ne', hN]; ring)
    (by have : ER2.chartU11 0 t * sp = -mu*N/4 := by
          simp [ER2.chartU11, sp, ER2.beta, N]; field_simp [ht.ne', hN]; ring
        rw [this]; nlinarith [ER2.chartN_pos t])
    (by have : -ER2.chartU11 0 t * sm = -N/4 := by
          simp [ER2.chartU11, sm, ER2.beta, N]; field_simp [ht.ne', hN]; ring
        rw [this]; linarith [ER2.chartN_pos t])
    hK (by
      rw [hx12, hx21]
      exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
        (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne')))
    hz hden hpol hH6

private theorem branchI_e0_nonzero_w_hasRankLe_eight (x g w : ℝ) (hw : w ≠ 0) :
    HasRankLe (ER2.O1.er2Tensor x g 0 w) 8 := by
  let s := Real.sqrt (16*w^2 + 1)
  have hs2 : s^2 = 16*w^2 + 1 := Real.sq_sqrt (by positivity)
  have hs : 0 < s := Real.sqrt_pos.mpr (by positivity)
  let t := -4*w + s
  have ht : 0 < t := by dsimp [t]; nlinarith
  have ht1 : t ≠ 1 := by intro h; apply hw; dsimp [t] at h; nlinarith
  have hw_eq : w = ER2.beta 0 * (t^2 - 1) / (8*t) - 2*g*0 := by
    simp only [ER2.beta, mul_zero, sub_zero]
    apply (eq_div_iff (mul_ne_zero (by norm_num) ht.ne')).mpr
    dsimp [t]; nlinarith
  rw [hw_eq]
  exact branchI_e0_t_hasRankLe_eight x g t ht ht1

private theorem branchI_on_gamma_non_o3_hasRankLe_eight (x g e t : ℝ)
    (he : 0 < e) (ht : 0 < t) (hh : e ≠ 1/2) (hg : ER2.Gamma e t)
    (hno3 : 4 * g * ER2.chartN t ≠ t^2 - 1) :
    HasRankLe (ER2.O1.er2Tensor x g e (ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e)) 8 := by
  let M := ER2.eigenM (ER2.chartLambda e t) (ER2.chartU11 e t) (ER2.chartU12 e t)
  let A := ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
    (ER2.x12 e t) (ER2.x21 e t)
  let D := branchIZ x g e t
  let sp := ER2.jordanWeightPlus e t; let sm := ER2.jordanWeightMinus e t; let R := ER2.jordanR12 e t
  let N := DoubleJordan.nilpotentPart M ((ER2.chartLambda e t)^2)
  have hb := ER2.beta_ne_zero e he hh
  have hN := (ER2.chartN_pos t).ne'
  have ht1 : t ≠ 1 := ER2.gamma_tau_ne_one e t hh hg
  have ht21 : t^2 - 1 ≠ 0 := fun h => ht1 (by nlinarith)
  have he_eq : e = t / ER2.chartN t := (eq_div_iff hN).mpr hg
  have hpL_ne : ER2.polarLeading A D sp sm R ≠ 0 := by
    rw [branchI_polarLeading x g e t ht.ne' hb]
    have hphi : branchIPhiI g e t ≠ 0 := by
      unfold branchIPhiI; rw [he_eq]
      have : 4*t*g - t / ER2.chartN t * (t^2 - 1) = t * (4*g*ER2.chartN t - (t^2 - 1)) / ER2.chartN t := by
        field_simp [hN]
      rw [this]; exact mul_ne_zero ht21 (div_ne_zero (mul_ne_zero ht.ne' (sub_ne_zero.mpr hno3)) hN)
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
      (pow_ne_zero _ hb)) hN) (by nlinarith [sq_nonneg (branchIPhiR x g e t), sq_pos_of_ne_zero hphi])
  have ha := ER2.branch_quadric_denominator_nontrivial e t he ht hh
  rw [← ER2.chart_quadricA11 e t, ← ER2.chart_quadricA2 e t ht.ne' hb] at ha
  obtain ⟨n, hd, hp⟩ := ER2.exists_actual_polarized_parameter A D sp sm R ha hpL_ne
  have hQ := ER2.rationalRho_solves A sp sm R n hd
  obtain ⟨z, hz, h6⟩ := ER2.exists_z_H6 e t n _ he ht hh hQ hd
  have hD20 : D 2 0 = 0 := by simp [D, branchIZ, ER2.chartZ, branchIZDiff]
  have hD31 : D 3 1 = 0 := by simp [D, branchIZ, ER2.chartZ, branchIZDiff]
  have hz12_pos : 0 < D 2 1 := by
    have hcalc : D 2 1 = 4*t*(t^2 - 1)^4*(4*g*ER2.chartN t - (t^2 - 1))^2 / (ER2.chartN t)^5 := by
      simp only [D, branchIZ, Matrix.add_apply, ER2.chartZ, branchIZDiff, ER2.z12]
      norm_num [he_eq, ER2.beta]
      field_simp [hN]; simp only [ER2.chartN]; ring
    rw [hcalc]
    exact div_pos (mul_pos (mul_pos (mul_pos (by norm_num) ht) ((by norm_num : Even 4).pow_pos ht21))
      (sq_pos_of_ne_zero (sub_ne_zero.mpr hno3))) (pow_pos (ER2.chartN_pos t) 5)
  let rho := fun s : ℝ => ER2.rationalRho (A + s • D) sp sm R n
  let Om := fun s : ℝ => ER2.eigenOmega sp sm n (rho s) R
  let K := fun s : ℝ => Div443.skewForm (Om s) (A + s • D)
  let v := fun s : ℝ => ER2.skewKernel (K s) z
  have hA : ContinuousAt (fun s : ℝ => A + s • D) 0 := by fun_prop
  have hrho : ContinuousAt rho 0 := ER2.rationalRho_continuousAt _ hA sp sm R n (by simpa using hd)
  have hOm : ContinuousAt Om 0 := by dsimp [Om]; unfold ER2.eigenOmega; fun_prop
  have hK : ContinuousAt K 0 := by dsimp [K, Div443.skewForm]; fun_prop
  have hpivot : K 0 0 1 ≠ 0 := by simpa [K, Om, rho] using (ER2.chart_skew_pivot_pos e t n (rho 0) he ht hh).ne'
  have hentry (i j : Fin 4) : ContinuousAt (fun s => K s i j) 0 :=
    (continuous_apply j).continuousAt.comp ((continuous_apply i).continuousAt.comp hK)
  have hv : ContinuousAt v 0 := by
    have h12 := hentry 1 2; have h13 := hentry 1 3; have h02 := hentry 0 2
    have h03 := hentry 0 3; have h01 := hentry 0 1
    unfold v ER2.skewKernel DoubleJordan.kernelChart; fun_prop (disch := exact hpivot)
  have hc : (Div443.realKrylov M (v 0)).det ≠ 0 := ER2.chart_skewKernel_cyclic (K 0) e t z ht.ne' hb hz
  have he0 : ∃ a : ℝ, (DoubleJordan.interpolationResidual M (A + (0:ℝ) • D) (v 0) -
      a • (N * DoubleJordan.interpolationResidual M (A + (0:ℝ) • D) (v 0))).adjugate.trace ≠ 0 := by
    simpa [v, K, Om, rho, N] using h6 1 (Or.inl rfl)
  have hH6 := ER2.eventually_interpolationResidual_H6 M N _ v hA hv hc he0
  have hpos_x21 : ∀ᶠ s in 𝓝 (0 : ℝ), 0 < ER2.x21 e t + s * D 3 0 :=
    (show Continuous (fun s : ℝ => ER2.x21 e t + s * D 3 0) by fun_prop).continuousAt.eventually
      (isOpen_Ioi.mem_nhds (by simpa using ER2.gamma_x21_pos e t ht hh hg))
  have hdata := ((ER2.eventually_rationalRho_solves _ hA sp sm R n (by simpa using hd)).and
    ((ER2.eventually_rational_polarization_ne_zero A D sp sm R n hd hp).and
      (hpos_x21.and (hH6.and ((hentry 0 1).eventually_ne hpivot))))).filter_mono
        (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
  obtain ⟨eps, ⟨hsol, hpol, hx21, heps6, hpiv⟩, heps⟩ := (hdata.and self_mem_nhdsWithin).exists
  have hpf : Div443.pfaffian (K eps) = 0 := hsol.2
  have hker : K eps *ᵥ v eps = 0 :=
    ER2.skewKernel_apply (K eps) z (Div443.skewForm_transpose _ _ (ER2.eigenOmega_symmetric _ _ _ _ _)) hpiv hpf
  have hpol' : Div443.pfaffian (K eps + (Om eps * D - D.transpose * Om eps)) -
      Div443.pfaffian (K eps) - Div443.pfaffian (Om eps * D - D.transpose * Om eps) ≠ 0 := by
    have hsum : Om eps * ((A + eps • D) + D) - ((A + eps • D) + D).transpose * Om eps =
        K eps + (Om eps * D - D.transpose * Om eps) := by
      simp only [K, Div443.skewForm, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]; abel
    change Div443.pfaffian (Om eps * ((A + eps • D) + D) - ((A + eps • D) + D).transpose * Om eps) -
      Div443.pfaffian (K eps) - Div443.pfaffian (Om eps * D - D.transpose * Om eps) ≠ 0 at hpol
    rwa [hsum] at hpol
  obtain ⟨hl, hu⟩ := ER2.chart_jordan_parameters_ne_zero e t ht.ne' hb
  obtain ⟨hm, hp'⟩ := eigenM_secular_neg_general _ _ _ sp sm n (rho eps) R (v eps) hl
    (ER2.chart_jordan_sign_neg e t ht.ne' hb).1 (ER2.chart_jordan_sign_neg e t ht.ne' hb).2
    (by simp [v, ER2.skewKernel, DoubleJordan.kernelChart])
    (by simpa [v, ER2.skewKernel, DoubleJordan.kernelChart] using hz)
  have hB_H5 : let B := DoubleJordan.interpolationResidual M (A + eps • D) (v eps)
      let W := N * B
      W.charpoly.coeff 2 ≠ 0 ∧ 0 < W.trace^2 - 4 * W.charpoly.coeff 2 := by
    dsimp only
    let E := A + eps • D
    let B := DoubleJordan.interpolationResidual M E (v eps)
    have hE20 : E 2 0 = 0 := by simp [E, A, ER2.eigenX, hD20]
    have hE31 : E 3 1 = 0 := by simp [E, A, ER2.eigenX, hD31]
    have hExy : 0 < E 2 1 * E 3 0 := by
      have : E 2 1 = eps * D 2 1 := by simp [E, A, ER2.eigenX, ER2.gamma_x12_zero e t hg]
      have : E 3 0 = ER2.x21 e t + eps * D 3 0 := by simp [E, A, ER2.eigenX]
      rw [‹E 2 1 = _›, ‹E 3 0 = _›]; exact mul_pos (mul_pos heps hz12_pos) hx21
    have hPll : let P := Div443.krylovOperator M (v eps) (E *ᵥ v eps)
        P 2 0 = 0 ∧ P 2 1 = 0 ∧ P 3 0 = 0 ∧ P 3 1 = 0 := by
      dsimp only
      have hc' := Div443.krylovOperator_commutes M N (v eps) (E *ᵥ v eps) (DoubleJordan.nilpotentPart_commutes _ _)
      have hn : N = !![0,0,2*ER2.chartLambda e t*ER2.chartU11 e t,0; 0,0,0,2*ER2.chartLambda e t*ER2.chartU11 e t; 0,0,0,0; 0,0,0,0] :=
        ER2.eigenM_nilpotentPart _ _ _
      have hij (i j : Fin 4) := congrFun (congrFun hc' i) j
      have h00 := hij 0 0; have h01 := hij 0 1; have h10 := hij 1 0; have h11 := hij 1 1
      rw [hn] at h00 h01 h10 h11
      simp [Matrix.mul_apply, Fin.sum_univ_four, hl, hu] at h00 h01 h10 h11
      exact ⟨h00, h01, h10, h11⟩
    have hb20 : B 2 0 = 0 := by simp [B, DoubleJordan.interpolationResidual, hE20, hPll.1]
    have hb31 : B 3 1 = 0 := by simp [B, DoubleJordan.interpolationResidual, hE31, hPll.2.2.2]
    have hbxy : 0 < B 2 1 * B 3 0 := by
      simpa [B, DoubleJordan.interpolationResidual, hPll.2.1, hPll.2.2.1] using hExy
    rw [(ER2.eigen_residual_direction_charpoly _ _ _ B hb20 hb31).1,
      (ER2.eigen_residual_direction_trace _ _ _ B hb20 hb31).1]
    have hpos_c : 0 < (2 * ER2.chartLambda e t * ER2.chartU11 e t)^2 * (B 2 1 * B 3 0) :=
      mul_pos (sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu)) hbxy
    simp only [Polynomial.coeff_sub, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul,
      show (2:ℕ) ≠ 4 by decide, ite_false, ite_true, mul_one, zero_sub]
    constructor <;> nlinarith
  have hRank := DoubleJordan.doubleJordan_absorption_hasRankLe_eight M (A + eps • D) D (Om eps)
    (v eps) ((ER2.chartLambda e t)^2) 1 (ER2.eigenOmega_symmetric _ _ _ _ _)
    (ER2.chart_omega_det_ne_zero e t n (rho eps) ht.ne' hb)
    (ER2.chart_omega_symmetrizes e t n (rho eps) ht.ne' hb) (sq_pos_of_ne_zero hl)
    (ER2.eigenM_charpoly _ _ _) ⟨0, 1, by decide, hpiv⟩ hpf hker hpol'
    (ER2.chart_skewKernel_cyclic (K eps) e t z ht.ne' hb hz) hm hp'
    (by simpa only [map_one, Matrix.mul_one] using hB_H5.1)
    (by simpa only [map_one, Matrix.mul_one] using hB_H5.2)
    (by simpa only [map_one, Matrix.mul_one] using heps6)
  apply branchI_eigenframe_transport x g e t ht.ne' hb
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,1,0,0; 0,0,1,-eps; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hRank using 1
  ext i j k; fin_cases i <;> simp [Fin.sum_univ_four] <;> ring

private theorem branchI_pos_e_hasRankLe_eight (x g e w : ℝ) (he : 0 < e) (hh : e ≠ 1/2) :
    HasRankLe (ER2.O1.er2Tensor x g e w) 8 := by
  have hb := ER2.beta_ne_zero e he hh
  obtain ⟨t, ht, hw_h⟩ := ER2.exists_positive_chart_parameter e (w + 2*g*e) he hh
  have hw_eq : w = ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e := by linarith
  rw [hw_eq]
  by_cases hg : ER2.Gamma e t
  · by_cases ho3 : 4 * g * ER2.chartN t = t^2 - 1
    · have ht1 : t ≠ 1 := ER2.gamma_tau_ne_one e t hh hg
      have hN := (ER2.chartN_pos t).ne'
      have he_eq : e = ER2.O3.e t := (eq_div_iff hN).mpr hg
      have hg_eq : g = ER2.O3.g t := by
        unfold ER2.O3.g ER2.O3.chartN; apply (eq_div_iff (mul_ne_zero (by norm_num) hN)).mpr; linarith
      have hw_o3 : ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e = ER2.O3.w t := by
        rw [he_eq, hg_eq]; unfold ER2.beta ER2.O3.e ER2.O3.g ER2.O3.w ER2.O3.chartN
        field_simp [ht.ne', hN]; ring
      rw [hw_o3, he_eq, hg_eq]
      exact ER2.O3.er2_branchI_o3_er2Tensor_hasRankLe_eight t x ht ht1
    · exact branchI_on_gamma_non_o3_hasRankLe_eight x g e t he ht hh hg ho3
  · let A := ER2.eigenX (ER2.chartJ11 e t) (ER2.chartJ12 e t) (ER2.chartJ21 e t)
      (ER2.x12 e t) (ER2.x21 e t)
    let D := branchIZ x g e t
    let sp := ER2.jordanWeightPlus e t; let sm := ER2.jordanWeightMinus e t; let R := ER2.jordanR12 e t
    have hxy : ER2.x12 e t * ER2.x21 e t ≠ 0 := by
      have h1 : e * ER2.chartN t - t ≠ 0 := fun h => hg (sub_eq_zero.mp h)
      have h2 : e * ER2.chartN t + t ≠ 0 := (add_pos (mul_pos he (ER2.chartN_pos t)) ht).ne'
      simp [ER2.x12, ER2.x21, ht.ne', hb, h1, h2]
    have hpol_or_mirror :
        (ER2.polarLeading A D sp sm R ≠ 0 ∨ ER2.polarMiddle A D sp sm R ≠ 0 ∨
          ER2.polarConstant A D sp sm R ≠ 0) ∨
        (t ≠ 1 ∧ 4*t*g = e*(t^2 - 1) ∧ 8*t*x = 4*e*t - ER2.chartN t) := by
      by_cases hph : branchIPhiR x g e t ≠ 0 ∨ branchIPhiI g e t ≠ 0
      · left; left; rw [branchI_polarLeading x g e t ht.ne' hb]
        have hsq : (branchIPhiR x g e t)^2 + (branchIPhiI g e t)^2 ≠ 0 := by
          rcases hph with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (branchIPhiR x g e t), sq_nonneg (branchIPhiI g e t)]
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
          (pow_ne_zero _ hb)) (ER2.chartN_pos t).ne') hsq
      · push Not at hph
        obtain ⟨hpr, hpi⟩ := hph
        by_cases ht1 : t = 1
        · left; subst ht1
          have hx_eq : x = (2*e - 1)/4 := by
            unfold branchIPhiR ER2.chartN at hpr
            have hne : 4*e^2 - 1 ≠ 0 := hb
            have hfac : (4*e^2 - 1)*(4*x - (2*e - 1)) = 0 := by linear_combination -hpr / 2
            linarith [(mul_eq_zero.mp hfac).resolve_left hne]
          subst hx_eq
          obtain ⟨hM, hC⟩ := branchI_compA_polar g e hb
          by_cases hg0 : g = 0
          · right; right; rw [hC hg0]
            exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ he.ne'))
              (pow_ne_zero _ hb)) (by positivity)
          · right; left; rw [hM]
            exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he.ne')
              (pow_ne_zero _ hg0)) (pow_ne_zero _ hb)) (by positivity)
        · right
          have ht21 : t^2 - 1 ≠ 0 := fun h => ht1 (by nlinarith)
          have hg_eq : 4*t*g = e*(t^2 - 1) := by
            unfold branchIPhiI at hpi; linarith [(mul_eq_zero.mp hpi).resolve_left ht21]
          have hnt : e^2*(ER2.chartN t)^2 - t^2 ≠ 0 := by
            have h1 : e*ER2.chartN t - t ≠ 0 := fun h => hg (sub_eq_zero.mp h)
            have h2 : e*ER2.chartN t + t ≠ 0 := (add_pos (mul_pos he (ER2.chartN_pos t)) ht).ne'
            have : e^2*(ER2.chartN t)^2 - t^2 = (e*ER2.chartN t - t)*(e*ER2.chartN t + t) := by ring
            rw [this]; exact mul_ne_zero h1 h2
          have hx_eq : 8*t*x = 4*e*t - ER2.chartN t := by
            unfold branchIPhiR at hpr
            unfold ER2.chartN at hpr ⊢
            have hmul : (e^2*(t^2 + 1)^2 - t^2) * (8*t*x - (4*e*t - (t^2 + 1))) = 0 := by
              linear_combination -t * hpr - e * (t^2 + 1) * (t^2 - 1) * hg_eq
            have hnt' : e^2*(t^2 + 1)^2 - t^2 ≠ 0 := by simpa [ER2.chartN] using hnt
            linarith [(mul_eq_zero.mp hmul).resolve_left hnt']
          exact ⟨ht1, hg_eq, hx_eq⟩
    rcases hpol_or_mirror with hpol_nz | ⟨ht1, hg_eq, hx_eq⟩
    · have ha := ER2.branch_quadric_denominator_nontrivial e t he ht hh
      rw [← ER2.chart_quadricA11 e t, ← ER2.chart_quadricA2 e t ht.ne' hb] at ha
      obtain ⟨n, hden, hnum⟩ := exists_nat_quadric_parameter_general
        (ER2.quadricA11 A sp sm R) (ER2.quadricA2 A sp sm R)
        (ER2.polarLeading A D sp sm R) (ER2.polarMiddle A D sp sm R) (ER2.polarConstant A D sp sm R)
        ha hpol_nz
      have hpol : ER2.polarizationValue A D sp sm R n (ER2.rationalRho A sp sm R n) ≠ 0 := fun hz =>
        hnum (by have := ER2.actual_polarization_numerator A D sp sm R n hden; rw [hz, zero_mul] at this; exact this.symm)
      obtain ⟨z, hz, hH6⟩ := ER2.exists_z_H6 e t n _ he ht hh (ER2.rationalRho_solves A sp sm R n hden) hden
      have hsp_ne : sp ≠ 0 := by
        unfold sp ER2.jordanWeightPlus
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hb)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      have hsm_ne : sm ≠ 0 := by
        unfold sm ER2.jordanWeightMinus
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hb)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      have hK : sp * ER2.x12 e t - sm * ER2.x21 e t ≠ 0 := by
        have : sp * ER2.x12 e t - sm * ER2.x21 e t = 256*e*t^2*(ER2.beta e)^4*(ER2.chartN t)^3 := by
          simp [sp, sm, ER2.jordanWeightPlus, ER2.jordanWeightMinus, ER2.x12, ER2.x21]; ring
        rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he.ne')
          (pow_ne_zero _ ht.ne')) (pow_ne_zero _ hb)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      exact branchI_absorption_off_gamma x g e t sp sm R n z ht.ne' hb hsp_ne hsm_ne
        (ER2.chartR12_relation e t ht.ne' hb)
        (ER2.chart_jordan_sign_neg e t ht.ne' hb).1 (ER2.chart_jordan_sign_neg e t ht.ne' hb).2
        hK hxy hz hden hpol hH6
    · -- Component B: mirror `(x, g, e, w) ↦ (-x, -g, -e, w)` has `polarLeading ≠ 0` and `t ≠ 1`!
      apply er2_reflect_hasRankLe_eight
      have hbm : ER2.beta (-e) ≠ 0 := by simpa [ER2.beta] using hb
      have hw_mir : ER2.beta e * (t^2 - 1) / (8*t) - 2*g*e =
          ER2.beta (-e) * (t^2 - 1) / (8*t) - 2*(-g)*(-e) := by simp [ER2.beta]
      rw [hw_mir]
      let Am := ER2.eigenX (ER2.chartJ11 (-e) t) (ER2.chartJ12 (-e) t) (ER2.chartJ21 (-e) t)
        (ER2.x12 (-e) t) (ER2.x21 (-e) t)
      let Dm := branchIZ (-x) (-g) (-e) t
      let spm := ER2.jordanWeightPlus (-e) t; let smm := ER2.jordanWeightMinus (-e) t
      let Rm := ER2.jordanR12 (-e) t
      have hxym : ER2.x12 (-e) t * ER2.x21 (-e) t ≠ 0 := by
        have : ER2.x12 (-e) t * ER2.x21 (-e) t = ER2.x12 e t * ER2.x21 e t := by
          simp [ER2.x12, ER2.x21, ER2.beta]; ring
        rwa [this]
      have hnt : e^2*(ER2.chartN t)^2 - t^2 ≠ 0 := by
        have h1 : e*ER2.chartN t - t ≠ 0 := fun h => hg (sub_eq_zero.mp h)
        have h2 : e*ER2.chartN t + t ≠ 0 := (add_pos (mul_pos he (ER2.chartN_pos t)) ht).ne'
        have : e^2*(ER2.chartN t)^2 - t^2 = (e*ER2.chartN t - t)*(e*ER2.chartN t + t) := by ring
        rw [this]; exact mul_ne_zero h1 h2
      have hphi_m : branchIPhiR (-x) (-g) (-e) t ≠ 0 := by
        have hcalc : t * branchIPhiR (-x) (-g) (-e) t = -2 * ER2.chartN t * (e^2*(ER2.chartN t)^2 - t^2) := by
          unfold branchIPhiR; unfold ER2.chartN at hx_eq ⊢
          linear_combination (e^2*(t^2 + 1)^2 - t^2) * hx_eq - e * (t^2 + 1) * (t^2 - 1) * hg_eq
        intro hz; rw [hz, mul_zero] at hcalc
        exact mul_ne_zero (mul_ne_zero (by norm_num) (ER2.chartN_pos t).ne') hnt hcalc.symm
      have hpLm : ER2.polarLeading Am Dm spm smm Rm ≠ 0 := by
        rw [branchI_polarLeading (-x) (-g) (-e) t ht.ne' hbm]
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
          (pow_ne_zero _ hbm)) (ER2.chartN_pos t).ne')
          (by nlinarith [sq_pos_of_ne_zero hphi_m, sq_nonneg (branchIPhiI (-g) (-e) t)])
      obtain ⟨n, hden, hnum⟩ := exists_nat_quadric_parameter_general
        (ER2.quadricA11 Am spm smm Rm) (ER2.quadricA2 Am spm smm Rm)
        (ER2.polarLeading Am Dm spm smm Rm) (ER2.polarMiddle Am Dm spm smm Rm)
        (ER2.polarConstant Am Dm spm smm Rm)
        (Or.inl (by rw [ER2.quadricA11_eq]; simpa [Am, ER2.eigenX] using hxym)) (Or.inl hpLm)
      have hpol : ER2.polarizationValue Am Dm spm smm Rm n (ER2.rationalRho Am spm smm Rm n) ≠ 0 := fun hz =>
        hnum (by have := ER2.actual_polarization_numerator Am Dm spm smm Rm n hden; rw [hz, zero_mul] at this; exact this.symm)
      have hKm : spm * ER2.x12 (-e) t - smm * ER2.x21 (-e) t ≠ 0 := by
        have : spm * ER2.x12 (-e) t - smm * ER2.x21 (-e) t = -256*e*t^2*(ER2.beta e)^4*(ER2.chartN t)^3 := by
          simp [spm, smm, ER2.jordanWeightPlus, ER2.jordanWeightMinus, ER2.x12, ER2.x21, ER2.beta]; ring
        rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he.ne')
          (pow_ne_zero _ ht.ne')) (pow_ne_zero _ hb)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      have hfm : ER2.chartU12 (-e) t * (spm * ER2.x12 (-e) t - smm * ER2.x21 (-e) t) -
          2 * ER2.chartLambda (-e) t * ER2.x21 (-e) t * Rm ≠ 0 := by
        have : ER2.chartU12 (-e) t * (spm * ER2.x12 (-e) t - smm * ER2.x21 (-e) t) -
            2 * ER2.chartLambda (-e) t * ER2.x21 (-e) t * Rm = -8*t*(ER2.beta e)^3*(t^2 - 1)*ER2.chartN t := by
          simp [ER2.chartU12, ER2.chartLambda, spm, smm, Rm, ER2.jordanWeightPlus, ER2.jordanWeightMinus,
            ER2.jordanR12, ER2.x12, ER2.x21, ER2.beta]
          field_simp [ht.ne', hb, (ER2.chartN_pos t).ne']; ring
        rw [this]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne')
          (pow_ne_zero _ hb)) (fun h => ht1 (by nlinarith))) (ER2.chartN_pos t).ne'
      obtain ⟨hl, hu⟩ := ER2.chart_jordan_parameters_ne_zero (-e) t ht.ne' hbm
      obtain ⟨z, hz, hH6⟩ := exists_z_H6_coeff0
        (ER2.chartLambda (-e) t) (ER2.chartU11 (-e) t) (ER2.chartU12 (-e) t)
        (ER2.chartJ11 (-e) t) (ER2.chartJ12 (-e) t) (ER2.chartJ21 (-e) t)
        (ER2.x12 (-e) t) (ER2.x21 (-e) t) spm smm n (ER2.rationalRho Am spm smm Rm n) Rm
        hl hu hKm (left_ne_zero_of_mul hxym) (right_ne_zero_of_mul hxym)
        (by rw [ER2.quadricA11_eq, ER2.quadricA2_eigenX] at hden; simpa [Am, ER2.eigenX] using hden) hfm
      have hspm : spm ≠ 0 := by
        unfold spm ER2.jordanWeightPlus
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hbm)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      have hsmm : smm ≠ 0 := by
        unfold smm ER2.jordanWeightMinus
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hbm)) (pow_ne_zero _ (ER2.chartN_pos t).ne')
      exact branchI_absorption_off_gamma (-x) (-g) (-e) t spm smm Rm n z ht.ne' hbm hspm hsmm
        (ER2.chartR12_relation (-e) t ht.ne' hbm)
        (ER2.chart_jordan_sign_neg (-e) t ht.ne' hbm).1 (ER2.chart_jordan_sign_neg (-e) t ht.ne' hbm).2
        hKm hxym hz hden hpol hH6

/-- **Complete Normalized ER2 Branch I Rank-8 Theorem**:
every normalized ER2 tensor `ER2.O1.er2Tensor x g e w` (`a = x - ig, c = e - x + ig`,
arbitrary `x, g, e, w ∈ ℝ`) has real tensor rank at most 8, unifying O1 (`|e| = 1/2`),
O2 (`e = w = 0`), O3 (`e(τ²+1) = τ, g = (τ²-1)/(4(τ²+1)), w = -(τ²-1)/(8τ)`),
`e = 0, w ≠ 0`, and all generic strata with zero gaps. -/
public theorem er2_branchI_all_hasRankLe_eight (x g e w : ℝ) :
    HasRankLe (ER2.O1.er2Tensor x g e w) 8 := by
  by_cases hehalf : |e| = 1 / 2
  · exact ER2.O1.NilpotentBoundary.er2_branchI_o1_all_hasRankLe_eight x g e w hehalf
  by_cases he0 : e = 0
  · subst he0
    by_cases hw0 : w = 0
    · subst hw0
      have heq : ER2.O1.er2Tensor x g 0 0 = ER2.O2.tensor x g := by
        ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
          norm_num [ER2.O1.er2Tensor, ER2.O1.er2M, ER2.O1.er2Z, ER2.O2.tensor, ER2.O2.M, ER2.O2.Z] <;> ring
      rw [heq]; exact ER2.O2.normalized_hasRankLe_eight x g
    · exact branchI_e0_nonzero_w_hasRankLe_eight x g w hw0
  · rcases lt_or_gt_of_ne he0 with hneg | hpos
    · apply er2_reflect_hasRankLe_eight
      exact branchI_pos_e_hasRankLe_eight (-x) (-g) (-e) w (by linarith)
        (by intro h; apply hehalf; rw [abs_of_neg hneg]; exact h)
    · exact branchI_pos_e_hasRankLe_eight x g e w hpos
        (by intro h; apply hehalf; rw [abs_of_pos hpos]; exact h)

/-! ### Part 3: Full R52 §5 Complex ER2 Family and Unified All-Branches Theorem -/

public def er2Conf (z : ℂ) : Matrix (Fin 2) (Fin 2) ℝ := !![z.re, -z.im; z.im, z.re]
public def er2Anti (z : ℂ) : Matrix (Fin 2) (Fin 2) ℝ := !![z.re, z.im; z.im, -z.re]

public def er2Block (A B C D : Matrix (Fin 2) (Fin 2) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![A 0 0, A 0 1, B 0 0, B 0 1; A 1 0, A 1 1, B 1 0, B 1 1;
     C 0 0, C 0 1, D 0 0, D 0 1; C 1 0, C 1 1, D 1 0, D 1 1]

/-- General R52 §5 ER2 generator `Y_z(a, c, w)` for arbitrary `a, c, z : ℂ` and `w : ℝ`. -/
public def er2Slice (a c : ℂ) (w : ℝ) (z : ℂ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let A : ℂ := ((a.re^2 + a.im^2 : ℝ) : ℂ)
  let C : ℂ := ((c.re^2 + c.im^2 : ℝ) : ℂ)
  let ω : ℂ := A - C - (1/4 : ℂ) + Complex.I * (w : ℂ)
  let ac := starRingEnd ℂ a; let cc := starRingEnd ℂ c; let zc := starRingEnd ℂ z
  let ez := a*z + c*zc
  let epz := 2*Complex.I*ac^2*zc
  let b1 := 2*Complex.I*cc*(A + C) - Complex.I*a/2 - 2*cc*(w : ℂ)
  let b2 := -2*Complex.I*ac*A + 6*Complex.I*ac*C - 2*ac*(w : ℂ) - Complex.I*c/2
  let bz := b1*z + b2*zc
  let B1 := -(A + C + (1/4 : ℂ) + Complex.I*(w : ℂ))^2
  let B2 := 4*ac*c*(starRingEnd ℂ ω) - ac^2
  let bpz := B1*z + B2*zc
  let gpz := (Complex.I/2 - 4*Complex.I*a*c)*z - 2*Complex.I*c^2*zc
  er2Block (er2Conf ez + er2Anti epz) (er2Conf bz + er2Anti bpz)
    (er2Anti z) (er2Conf (-ez) + er2Anti gpz)

/-- Full R52 §5 `(ER2)` polynomial family `V(a, c, w) = span(1, X, Y_1, Y_i)`. -/
public def er2ComplexTensor (a c : ℂ) (w : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, ER2.er2X, er2Slice a c w 1, er2Slice a c w Complex.I]

private theorem er2Slice_add_smul (a c : ℂ) (w : ℝ) (r s : ℝ) :
    er2Slice a c w ⟨r, s⟩ = r • er2Slice a c w 1 + s • er2Slice a c w Complex.I := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [er2Slice, er2Block, er2Conf, er2Anti, Complex.mul_re, Complex.mul_im,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, pow_two] <;> ring

private theorem er2Block_phase_conj (α : ℂ) (hα : ‖α‖ = 1) (u1 v1 u2 v2 v3 u4 v4 : ℂ) :
    let P := er2Block (er2Conf α) 0 0 (er2Conf α)
    let Pinv := er2Block (er2Conf (starRingEnd ℂ α)) 0 0 (er2Conf (starRingEnd ℂ α))
    P * Pinv = 1 ∧ Pinv * P = 1 ∧
    Pinv * er2Block (er2Conf u1 + er2Anti v1) (er2Conf u2 + er2Anti v2)
      (er2Anti v3) (er2Conf u4 + er2Anti v4) * P =
    er2Block (er2Conf u1 + er2Anti ((starRingEnd ℂ α)^2 * v1))
      (er2Conf u2 + er2Anti ((starRingEnd ℂ α)^2 * v2))
      (er2Anti ((starRingEnd ℂ α)^2 * v3))
      (er2Conf u4 + er2Anti ((starRingEnd ℂ α)^2 * v4)) := by
  have hu : α.re^2 + α.im^2 = 1 := by
    have h := Complex.sq_norm α; rw [hα] at h; simpa [Complex.normSq_apply, pow_two] using h.symm
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [er2Block, er2Conf, Matrix.mul_apply, Fin.sum_univ_four] <;> nlinarith
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [er2Block, er2Conf, Matrix.mul_apply, Fin.sum_univ_four] <;> nlinarith
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [er2Block, er2Conf, er2Anti, Matrix.mul_apply, Fin.sum_univ_four,
        Complex.mul_re, Complex.mul_im, pow_two] <;>
      ring_nf <;> (rw [show α.re ^ 2 = 1 - α.im ^ 2 by linarith]; ring)

private theorem er2Slice_phase_covariance (a c α z : ℂ) (w : ℝ) (hα : ‖α‖ = 1) :
    let P := er2Block (er2Conf α) 0 0 (er2Conf α)
    let Pinv := er2Block (er2Conf (starRingEnd ℂ α)) 0 0 (er2Conf (starRingEnd ℂ α))
    Pinv * er2Slice a c w z * P =
      er2Slice (a * α^2) (c * (starRingEnd ℂ α)^2) w ((starRingEnd ℂ α)^2 * z) := by
  dsimp only [er2Slice]
  rw [(er2Block_phase_conj α hα _ _ _ _ _ _ _).2.2]
  have h1 : α * starRingEnd ℂ α = 1 := by rw [Complex.mul_conj']; simp [hα]
  have hA : ((a * α^2).re^2 + (a * α^2).im^2 : ℝ) = a.re^2 + a.im^2 := by
    have := Complex.sq_norm (a * α^2); rw [norm_mul, norm_pow, hα, one_pow, mul_one, Complex.sq_norm] at this
    simpa [Complex.normSq_apply, pow_two] using this.symm
  have hC : ((c * (starRingEnd ℂ α)^2).re^2 + (c * (starRingEnd ℂ α)^2).im^2 : ℝ) = c.re^2 + c.im^2 := by
    have := Complex.sq_norm (c * (starRingEnd ℂ α)^2)
    rw [norm_mul, norm_pow, Complex.norm_conj, hα, one_pow, mul_one, Complex.sq_norm] at this
    simpa [Complex.normSq_apply, pow_two] using this.symm
  have hsq : α^2 * (starRingEnd ℂ α)^2 = 1 := by rw [← mul_pow, h1, one_pow]
  simp only [hA, hC, map_mul, map_pow, RingHomCompTriple.comp_apply, RingHom.id_apply]
  congr 1
  · congr 1
    · congr 1; linear_combination -(a*z + c*starRingEnd ℂ z) * hsq
    · congr 1; linear_combination -(2*Complex.I*(starRingEnd ℂ a)^2*(starRingEnd ℂ α)^2*(starRingEnd ℂ z)) * hsq
  · congr 1
    · congr 1
      set A : ℂ := ↑(a.re^2 + a.im^2); set C : ℂ := ↑(c.re^2 + c.im^2)
      linear_combination -((2*Complex.I*starRingEnd ℂ c*(A + C) - Complex.I*a/2 - 2*starRingEnd ℂ c*(w:ℂ))*z +
        (-2*Complex.I*starRingEnd ℂ a*A + 6*Complex.I*starRingEnd ℂ a*C - 2*starRingEnd ℂ a*(w:ℂ) - Complex.I*c/2)*starRingEnd ℂ z) * hsq
    · congr 1
      set A : ℂ := ↑(a.re^2 + a.im^2); set C : ℂ := ↑(c.re^2 + c.im^2)
      set ω : ℂ := A - C - 1/4 + Complex.I*(w:ℂ)
      linear_combination -((4*starRingEnd ℂ a*c*starRingEnd ℂ ω - (starRingEnd ℂ a)^2)*(starRingEnd ℂ α)^2*(starRingEnd ℂ z)) * hsq
  · congr 1
    · congr 1; linear_combination (a*z + c*starRingEnd ℂ z) * hsq
    · congr 1
      linear_combination (4*Complex.I*a*c*(starRingEnd ℂ α)^2*z + 2*Complex.I*c^2*(starRingEnd ℂ α)^2*(starRingEnd ℂ z)) * hsq

/-- Exact agreement between `er2ComplexTensor` and `ER2.O1.er2Tensor` in normalized coordinates. -/
public theorem er2ComplexTensor_normalized (x g e w : ℝ) :
    er2ComplexTensor ⟨x, -g⟩ ⟨e - x, g⟩ w = ER2.O1.er2Tensor x g e w := by
  ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [er2ComplexTensor, ER2.O1.er2Tensor, er2Slice, er2Block, er2Conf, er2Anti,
      ER2.O1.er2M, ER2.O1.er2Z, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
      Complex.sub_re, Complex.sub_im, pow_two] <;> ring

/-- Exact specialization to Branch II (`a = 0, c = r`). -/
public theorem er2ComplexTensor_branchII (r w : ℝ) :
    er2ComplexTensor 0 (r : ℂ) w = ER2.er2Tensor false r w := by
  ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [er2ComplexTensor, ER2.er2Tensor, er2Slice, er2Block, er2Conf, er2Anti,
      ER2.er2M, ER2.er2Z, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
      Complex.sub_re, Complex.sub_im, pow_two] <;> ring

/-- Exact specialization to Branch III (`a = r, c = 0`). -/
public theorem er2ComplexTensor_branchIII (r w : ℝ) :
    er2ComplexTensor (r : ℂ) 0 w = ER2.er2Tensor true r w := by
  ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [er2ComplexTensor, ER2.er2Tensor, er2Slice, er2Block, er2Conf, er2Anti,
      ER2.er2M, ER2.er2Z, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
      Complex.sub_re, Complex.sub_im, pow_two] <;> ring

/-- Exact specialization to Branch IV (`a = c = 0`). -/
public theorem er2ComplexTensor_branchIV (w : ℝ) :
    er2ComplexTensor 0 0 w = branchIVTensor w := by
  ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [er2ComplexTensor, branchIVTensor, branchIVX, branchIVM, branchIVZ, ER2.er2X,
      er2Slice, er2Block, er2Conf, er2Anti, Complex.mul_re, Complex.mul_im,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, pow_two] <;> ring

/-- Exact specialization to the O2 complex constructor (`w = 0`). -/
public theorem er2ComplexTensor_o2 (a c : ℂ) :
    er2ComplexTensor a c 0 = ER2.O2.complexTensor a c := by
  ext i j k; fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [er2ComplexTensor, ER2.O2.complexTensor, ER2.O2.Y1, ER2.O2.Yi,
      er2Slice, er2Block, er2Conf, er2Anti, Complex.mul_re, Complex.mul_im,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, pow_two] <;> ring

/-- **Complete Complex ER2 Rank-8 Theorem**:
every ER2 tensor `er2ComplexTensor a c w` for arbitrary `a, c : ℂ` and `w : ℝ`
(simultaneously covering all of Branch I, Branch II, Branch III, and Branch IV)
has real tensor rank at most 8. -/
public theorem er2_complex_all_hasRankLe_eight (a c : ℂ) (w : ℝ) :
    HasRankLe (er2ComplexTensor a c w) 8 := by
  have hex : ∃ α : ℂ, ‖α‖ = 1 ∧ (a * α^2 + c * (starRingEnd ℂ α)^2).im = 0 := by
    let p := a.im + c.im; let q := a.re - c.re
    by_cases hpq : p = 0 ∧ q = 0
    · refine ⟨1, by simp, ?_⟩; simp [p, q] at hpq ⊢; linarith
    · let r := Real.sqrt (p^2 + q^2)
      have hr : 0 < r := Real.sqrt_pos.mpr (by
        by_contra! h; apply hpq; exact ⟨by nlinarith [sq_nonneg q], by nlinarith [sq_nonneg p]⟩)
      let u : ℂ := ⟨-q/r, p/r⟩
      have hu : ‖u‖ = 1 := by
        have hsq : u.re^2 + u.im^2 = 1 := by
          have hpq2 : p^2 + q^2 ≠ 0 := by
            have := Real.sq_sqrt (show 0 ≤ p^2 + q^2 by positivity)
            nlinarith [sq_pos_of_pos hr]
          dsimp [u]; rw [div_pow, div_pow, ← add_div, Real.sq_sqrt (by positivity)]
          field_simp [hpq2]; ring
        have := Complex.sq_norm u
        have hns : Complex.normSq u = 1 := by simpa [Complex.normSq_apply, pow_two] using hsq
        rw [hns] at this; nlinarith [norm_nonneg u]
      obtain ⟨α, hα⟩ := IsAlgClosed.exists_pow_nat_eq u (by norm_num : 0 < (2 : ℕ))
      have hnα : ‖α‖ = 1 := by
        have h := congrArg norm hα; rw [norm_pow, hu] at h
        exact (pow_left_inj₀ (norm_nonneg α) zero_le_one (by norm_num : (2:ℕ)≠0)).mp (by simpa using h)
      refine ⟨α, hnα, ?_⟩
      have hconj : (starRingEnd ℂ α)^2 = starRingEnd ℂ u := by rw [← map_pow, hα]
      rw [hα, hconj]
      simp [u, Complex.mul_im, p, q]; field_simp [hr.ne']; ring
  obtain ⟨α, hα, him⟩ := hex
  let a' := a * α^2; let c' := c * (starRingEnd ℂ α)^2
  let x := a'.re; let g := -a'.im; let e := a'.re + c'.re
  have ha' : a' = ⟨x, -g⟩ := Complex.ext rfl (by simp [g])
  have hc' : c' = ⟨e - x, g⟩ := Complex.ext (by simp [e, x]) (by
    simp only [Complex.add_im] at him; simp [g]; linarith [him])
  have hnorm : HasRankLe (er2ComplexTensor a' c' w) 8 := by
    rw [ha', hc', er2ComplexTensor_normalized]; exact er2_branchI_all_hasRankLe_eight x g e w
  let P := er2Block (er2Conf α) 0 0 (er2Conf α)
  let Pinv := er2Block (er2Conf (starRingEnd ℂ α)) 0 0 (er2Conf (starRingEnd ℂ α))
  have hPP := er2Block_phase_conj α hα 0 0 0 0 0 0 0
  have hX : Pinv * ER2.er2X * P = ER2.er2X := by
    have hu : α.re^2 + α.im^2 = 1 := by
      have h := Complex.sq_norm α; rw [hα] at h; simpa [Complex.normSq_apply, pow_two] using h.symm
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [P, Pinv, er2Block, er2Conf, ER2.er2X, Matrix.mul_apply, Fin.sum_univ_four] <;> nlinarith
  let u := (starRingEnd ℂ α)^2
  let R : Matrix (Fin 4) (Fin 4) ℝ := !![1,0,0,0; 0,1,0,0; 0,0,u.re,u.im; 0,0,-u.im,u.re]
  have hconj : (fun k => Pinv * er2ComplexTensor a c w k * P) =
      fun k => ∑ l : Fin 4, R k l • er2ComplexTensor a' c' w l := by
    funext k
    fin_cases k
    · change Pinv * 1 * P = ∑ l : Fin 4, R 0 l • er2ComplexTensor a' c' w l
      simp [er2ComplexTensor, R, Fin.sum_univ_four]
      exact hPP.2.1
    · change Pinv * ER2.er2X * P = ∑ l : Fin 4, R 1 l • er2ComplexTensor a' c' w l
      simp [er2ComplexTensor, R, Fin.sum_univ_four, hX]
    · change Pinv * er2Slice a c w 1 * P = ∑ l : Fin 4, R 2 l • er2ComplexTensor a' c' w l
      have hrhs : (∑ l : Fin 4, R 2 l • er2ComplexTensor a' c' w l) =
          u.re • er2Slice a' c' w 1 + u.im • er2Slice a' c' w Complex.I := by
        simp [er2ComplexTensor, R, Fin.sum_univ_four]
      rw [hrhs, er2Slice_phase_covariance a c α 1 w hα, mul_one]
      change er2Slice a' c' w u = _
      rw [show u = ⟨u.re, u.im⟩ by simp]
      exact er2Slice_add_smul a' c' w u.re u.im
    · change Pinv * er2Slice a c w Complex.I * P = ∑ l : Fin 4, R 3 l • er2ComplexTensor a' c' w l
      have hrhs : (∑ l : Fin 4, R 3 l • er2ComplexTensor a' c' w l) =
          (-u.im) • er2Slice a' c' w 1 + u.re • er2Slice a' c' w Complex.I := by
        simp [er2ComplexTensor, R, Fin.sum_univ_four]
      rw [hrhs, er2Slice_phase_covariance a c α Complex.I w hα]
      have hui : u * Complex.I = ⟨-u.im, u.re⟩ := Complex.ext (by simp) (by simp)
      rw [hui]; exact er2Slice_add_smul a' c' w (-u.im) u.re
  have hinner : HasRankLe (fun k => Pinv * er2ComplexTensor a c w k * P) 8 := by
    rw [hconj]; exact hasRankLe_slice_map R hnorm
  convert hasRankLe_mul_right Pinv (hasRankLe_mul_left P hinner) using 1
  funext k; calc
    er2ComplexTensor a c w k = (P * Pinv) * er2ComplexTensor a c w k * (P * Pinv) := by
      rw [hPP.1, Matrix.one_mul, Matrix.mul_one]
    _ = P * (Pinv * er2ComplexTensor a c w k * P) * Pinv := by simp only [Matrix.mul_assoc]

/-- Unified description of every ER2 normal form across Branches I, II, III, IV
(including O1, O2, O3, unrestricted complex parameters, and the exceptional two-parameter
`r = 1/2` Form (22) extension). -/
public inductive ER2BranchForm : Tensor3 ℝ 4 4 4 → Prop
  | branchI (x g e w : ℝ) : ER2BranchForm (ER2.O1.er2Tensor x g e w)
  | branchI_complex (a c : ℂ) (w : ℝ) : ER2BranchForm (er2ComplexTensor a c w)
  | branchI_o1 (x g e w : ℝ) (he : |e| = 1 / 2) : ER2BranchForm (ER2.O1.er2Tensor x g e w)
  | branchI_o2 (a c : ℂ) (hn : ‖a‖ = ‖c‖) (hne : a ≠ starRingEnd ℂ c) :
      ER2BranchForm (ER2.O2.complexTensor a c)
  | branchI_o3 (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : ER2BranchForm (ER2.O3.o3Tensor t x)
  | branchII (r w : ℝ) : ER2BranchForm (ER2.er2Tensor false r w)
  | branchIII (r w : ℝ) : ER2BranchForm (ER2.er2Tensor true r w)
  | branchIV (w : ℝ) : ER2BranchForm (branchIVTensor w)
  | defectiveForm22 (ε c d : ℝ) (hε : ε = 1 ∨ ε = -1) :
      ER2BranchForm (defectiveTensor ε c d)

/-- **Unified All-Branches ER2 Rank-8 Theorem**:
every ER2 normal form across Branches I (generic, O1, O2, O3), II, III, IV, and
exceptional Form (22) has real tensor rank at most 8. -/
public theorem er2_all_branches_hasRankLe_eight (T : Tensor3 ℝ 4 4 4) (h : ER2BranchForm T) :
    HasRankLe T 8 := by
  cases h with
  | branchI x g e w => exact er2_branchI_all_hasRankLe_eight x g e w
  | branchI_complex a c w => exact er2_complex_all_hasRankLe_eight a c w
  | branchI_o1 x g e w he => exact ER2.O1.NilpotentBoundary.er2_branchI_o1_all_hasRankLe_eight x g e w he
  | branchI_o2 a c hn hne => exact ER2.O2.phase_hasRankLe_eight a c hn hne
  | branchI_o3 t x ht ht1 => exact ER2.O3.er2_branchI_o3_hasRankLe_eight t x ht ht1
  | branchII r w =>
    by_cases hpos : 0 < r ∧ r ≠ 1 / 2
    · exact ER2.er2_branchII_all_hasRankLe_eight r w hpos.1 hpos.2
    · rw [← er2ComplexTensor_branchII r w]; exact er2_complex_all_hasRankLe_eight 0 (r : ℂ) w
  | branchIII r w =>
    by_cases hpos : 0 < r ∧ r ≠ 1 / 2
    · exact ER2.er2_branchIII_all_hasRankLe_eight r w hpos.1 hpos.2
    · rw [← er2ComplexTensor_branchIII r w]; exact er2_complex_all_hasRankLe_eight (r : ℂ) 0 w
  | branchIV w => exact branchIV_all_w_hasRankLe_eight w
  | defectiveForm22 ε c d hε => exact defectiveTensor_all_cd_hasRankLe_eight ε c d hε

/-! ### Part 4: Master Everywhere-Repeated, Division, and Nonnegative-Det Dispatch -/

/-- Master classification of sealed Everywhere-Repeated (ER), real division, and
nonnegative-determinant 4-spaces of real `4 × 4` matrices. -/
public inductive EverywhereRepeatedForm : Tensor3 ℝ 4 4 4 → Prop
  | er2 {T : Tensor3 ℝ 4 4 4} (h : ER2BranchForm T) : EverywhereRepeatedForm T
  | quadraticIdentity (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
      (htr : ∀ i, (E i).trace = 0)
      (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ,
        (∑ i, x i • E i) * (∑ i, x i • E i) = c • (1 : Matrix (Fin 4) (Fin 4) ℝ)) :
      EverywhereRepeatedForm (fun k : Fin 4 => ![1, E 0, E 1, E 2] k)
  | division (T : Tensor3 ℝ 4 4 4)
      (hdiv : ∀ c : Fin 4 → ℝ, c ≠ 0 → (∑ k, c k • T k).det ≠ 0) :
      EverywhereRepeatedForm T
  | everywhereRepeatedDivision (M A D : Matrix (Fin 4) (Fin 4) ℝ)
      (hdiv : Div443.IsDivisionFourSpace M A D)
      (hrep : ∀ r x y z : ℝ,
        let X := r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D
        ∃ α β : ℝ, X.charpoly =
          (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
      EverywhereRepeatedForm (fun i : Fin 4 => ![1, M, A, D] i)
  | erRho0 (T : Tensor3 ℝ 4 4 4)
      (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → j.val < 2 → T k i j = 0) :
      EverywhereRepeatedForm T
  | erAlpha (a b c d B R m : ℝ) (he : 4*a^2 + 4*b^2 = 1) (hδ : c^2 + d^2 = 1) :
      EverywhereRepeatedForm (erAlphaTensor a b c d B R m)
  | erBeta (σ p q ct st : ℝ) (hσ : σ = 1 ∨ σ = -1) (hc : ct^2 + st^2 = 1)
      (Y : Matrix (Fin 4) (Fin 4) ℝ)
      (h20 : Y 2 0 = 1) (h21 : Y 2 1 = 0) (h30 : Y 3 0 = 0) (h31 : Y 3 1 = -1) :
      EverywhereRepeatedForm (betaTensor σ p q ct st Y)
  | nilpotentCompression14 (μ ν : ℝ) :
      EverywhereRepeatedForm (nilpotentCompressionTensor μ ν)
  | fixedTripleER4 (v z k g : ℝ) :
      EverywhereRepeatedForm (fixedTripleERFamily4 v z k g)
  | fixedTripleERLines (plus : Bool) (u : ℝ) :
      EverywhereRepeatedForm (fixedTripleERLines plus u)
  | nonnegativeRankOnePi (U : Tensor3 ℝ 4 4 4) (a : V4) (ha : a ≠ 0)
      (P T S : M2) (Y : M4) (n : ℝ) (hn : 0 ≤ n)
      (hN : ∑ k, a k • U k = erUpperBlock P T S)
      (hER : ∀ r s t : ℝ,
        (r • (1 : M4) + s • fixedTripleX + t • erUpperBlock P T S).det = (r^2 + s^2 + n*t^2)^2)
      (hY : (Y.submatrix (Fin.natAdd 2) (Fin.castAdd 2)).det ≠ 0)
      (hconst : ∀ t : ℝ, (Y + t • erUpperBlock P T S).det = Y.det) :
      EverywhereRepeatedForm U
  | transport {T S : Tensor3 ℝ 4 4 4} (L R C : Matrix (Fin 4) (Fin 4) ℝ)
      (hS : EverywhereRepeatedForm S)
      (he : T = fun k => ∑ l : Fin 4, C k l • (L * S l * R)) :
      EverywhereRepeatedForm T

/-- **Master Everywhere-Repeated / Division / Nonnegative-Determinant Rank-8 Theorem**:
unconditional dispatch proving `HasRankLe T 8` for every ER2 branch, scalar-square ER space,
real division 4-space, `ρ = 0`, `(α)`, `(β±)`, and R46 nonnegative-determinant closure,
closed under arbitrary row/column/slice linear transport. -/
public theorem everywhere_repeated_master_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h : EverywhereRepeatedForm T) : HasRankLe T 8 := by
  induction h with
  | er2 h => exact er2_all_branches_hasRankLe_eight _ h
  | quadraticIdentity E htr hsq => exact quadraticIdentity_er_hasRankLe_eight E htr hsq
  | division T hdiv => exact Div443.real_division_fourSpace_hasRankLe_eight T hdiv
  | everywhereRepeatedDivision M A D hdiv hrep =>
    exact Div443.everywhere_repeated_division_fourSpace_hasRankLe_eight M A D hdiv hrep
  | erRho0 T hz => exact er_rho0_invariantTwoPlane_hasRankLe_eight T hz
  | erAlpha a b c d B R m he hδ =>
    exact er_alpha_hasRankLe_eight_of_planeBound
      singularThreeSpace_hasRankLe_eight_unconditional a b c d B R m he hδ
  | erBeta σ p q ct st hσ hc Y h20 h21 h30 h31 =>
    exact beta_all_hasRankLe_eight σ p q ct st hσ hc Y h20 h21 h30 h31
  | nilpotentCompression14 μ ν =>
    exact nilpotent_compression_family14_hasRankLe_eight μ ν
  | fixedTripleER4 v z k g =>
    exact fixedTriple_er_family4_hasRankLe_eight v z k g
  | fixedTripleERLines plus u =>
    exact fixedTriple_er_lines_hasRankLe_eight plus u
  | nonnegativeRankOnePi U a ha P T S Y n hn hN hER hY hconst =>
    exact er_nonnegative_rankOne_pi_hasRankLe_eight U a ha P T S Y n hn hN hER hY hconst
  | transport L R C _ he ih =>
    rw [he]; exact hasRankLe_slice_map C (hasRankLe_mul_right R (hasRankLe_mul_left L ih))

end Maxrank444.Real
