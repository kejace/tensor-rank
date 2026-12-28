module

public import Maxrank444.Real.DefectiveDivisionRank8Final
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.Tactic

/-!
# Further collision certificates

This module does not establish the unconditional defective-family rank bound.
The leading-coefficient identity, local split-root lift, and simultaneous
four-slice absorption remain open.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Filter

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

/-- Polynomial matrices for the four collision Krylov interpolants. -/
def defectiveCollisionJBasis : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ[X] :=
  ![!![C (1/8 : ℝ) * X^2 + C (-5/8 : ℝ), C (1/4 : ℝ) * X^1, C (1/8 : ℝ) * X^1, C (1/16 : ℝ) * X^2 + C (-1/16 : ℝ);
      C (1/4 : ℝ) * X^1, C (-1/8 : ℝ) * X^2 + C (-3/8 : ℝ), C (-1/16 : ℝ) * X^2 + C (1/16 : ℝ), C (1/8 : ℝ) * X^1;
      C (-1/2 : ℝ) * X^1, C (1/4 : ℝ) * X^2 + C (-1/4 : ℝ), C (1/8 : ℝ) * X^2 + C (-5/8 : ℝ), C (-1/4 : ℝ) * X^1;
      C (-1/4 : ℝ) * X^2 + C (1/4 : ℝ), C (-1/2 : ℝ) * X^1, C (-1/4 : ℝ) * X^1, C (-1/8 : ℝ) * X^2 + C (-3/8 : ℝ)],
    !![C (1/4 : ℝ) * X^1, C (3/8 : ℝ) * X^2 + C (1/8 : ℝ), C (7/16 : ℝ) * X^2 + C (1/16 : ℝ), C (-3/8 : ℝ) * X^1;
      C (-1/8 : ℝ) * X^2 + C (-3/8 : ℝ), C (3/4 : ℝ) * X^1, C (3/8 : ℝ) * X^1, C (-1/16 : ℝ) * X^2 + C (-7/16 : ℝ);
      C (1/4 : ℝ) * X^2 + C (-1/4 : ℝ), C (1/2 : ℝ) * X^1, C (1/4 : ℝ) * X^1, C (1/8 : ℝ) * X^2 + C (3/8 : ℝ);
      C (-1/2 : ℝ) * X^1, C (1/4 : ℝ) * X^2 + C (-1/4 : ℝ), C (-3/8 : ℝ) * X^2 + C (-1/8 : ℝ), C (3/4 : ℝ) * X^1],
    !![C (1/8 : ℝ) * X^1, C (7/16 : ℝ) * X^2 + C (1/16 : ℝ), C (11/32 : ℝ) * X^2 + C (1/32 : ℝ), C (-3/16 : ℝ) * X^1;
      C (-1/16 : ℝ) * X^2 + C (1/16 : ℝ), C (3/8 : ℝ) * X^1, C (3/16 : ℝ) * X^1, C (-1/32 : ℝ) * X^2 + C (-3/32 : ℝ);
      C (1/8 : ℝ) * X^2 + C (-5/8 : ℝ), C (1/4 : ℝ) * X^1, C (1/8 : ℝ) * X^1, C (1/16 : ℝ) * X^2 + C (-1/16 : ℝ);
      C (-1/4 : ℝ) * X^1, C (-3/8 : ℝ) * X^2 + C (-1/8 : ℝ), C (-7/16 : ℝ) * X^2 + C (-1/16 : ℝ), C (3/8 : ℝ) * X^1],
    !![C (1/16 : ℝ) * X^2 + C (-1/16 : ℝ), C (-3/8 : ℝ) * X^1, C (-3/16 : ℝ) * X^1, C (1/32 : ℝ) * X^2 + C (3/32 : ℝ);
      C (1/8 : ℝ) * X^1, C (-1/16 : ℝ) * X^2 + C (-7/16 : ℝ), C (-1/32 : ℝ) * X^2 + C (-3/32 : ℝ), C (1/16 : ℝ) * X^1;
      C (-1/4 : ℝ) * X^1, C (1/8 : ℝ) * X^2 + C (3/8 : ℝ), C (1/16 : ℝ) * X^2 + C (-1/16 : ℝ), C (-1/8 : ℝ) * X^1;
      C (-1/8 : ℝ) * X^2 + C (-3/8 : ℝ), C (3/4 : ℝ) * X^1, C (3/8 : ℝ) * X^1, C (-1/16 : ℝ) * X^2 + C (-7/16 : ℝ)]]

/-- Evaluation of the polynomial interpolant in an arbitrary vector. -/
def defectiveCollisionJ (l : ℝ) (y : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ∑ i : Fin 4, y i • (defectiveCollisionJBasis i).map (Polynomial.evalRingHom l)

/-- The displayed interpolant commutes with the collision feedback. -/
public theorem defectiveCollisionJ_commutes (l : ℝ) (y : Fin 4 → ℝ) :
    defectiveCollisionJ l y * defectiveF l = defectiveF l * defectiveCollisionJ l y := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveCollisionJ, defectiveCollisionJBasis, defectiveF,
      defectiveU_coordinates, defectiveM, defectiveOmega, Matrix.mul_apply,
      Matrix.vecMul, dotProduct, Fin.sum_univ_four, vecMulVec, Matrix.map_apply,
      vecHead, vecTail] <;> ring

/-- The displayed interpolant takes the generator to the prescribed vector. -/
public theorem defectiveCollisionJ_apply (l : ℝ) (y : Fin 4 → ℝ) :
    defectiveCollisionJ l y *ᵥ defectiveU l = y := by
  ext i
  fin_cases i <;>
    norm_num [defectiveCollisionJ, defectiveCollisionJBasis, defectiveU_coordinates,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.map_apply, vecHead, vecTail] <;> ring

/-- Identification with the existing inverse-free specification of `J_y`. -/
public theorem defectiveCollisionJ_eq (l : ℝ) (y : Fin 4 → ℝ) :
    defectiveCollisionJ l y = Div443.krylovOperator (defectiveF l) (defectiveU l) y :=
  Div443.krylovOperator_unique _ _ _ _ (defectiveF_cyclic l)
    (defectiveCollisionJ_commutes l y) (defectiveCollisionJ_apply l y)

/-- The collision kernel vector as a vector of quadratic polynomials. -/
def defectiveCollisionXPoly (eps a : ℝ) : Fin 4 → ℝ[X] :=
  let p := C (eps/4) * X^2 + C (a/2) * X - C (eps/4)
  let q := -C ((a+2)/4) * X^2 + C (eps/2) * X + C ((a-2)/4)
  fun i => p * C (defectiveKernel eps a i 0) - q * C (defectiveKernel eps a i 1)

/-- The quadratic vector evaluates to the actual collision-kernel vector. -/
public theorem defectiveCollisionXPoly_eval (eps a l : ℝ) :
    (fun i => (defectiveCollisionXPoly eps a i).eval l) =
      defectiveX eps a (defectiveU l) := by
  ext i
  fin_cases i <;>
    norm_num [defectiveCollisionXPoly, defectiveX, defectiveU_coordinates,
      defectiveKernel, defectiveOmega, Matrix.mulVec, Matrix.vecMul,
      dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, vecHead, vecTail] <;> ring

/-- Polynomial extension of the collision interpolant. -/
def defectiveCollisionJPoly (y : Fin 4 → ℝ[X]) : Matrix (Fin 4) (Fin 4) ℝ[X] :=
  ∑ i : Fin 4, y i • defectiveCollisionJBasis i

/-- Polynomial representation of the actual collision residual. -/
def defectiveCollisionResidualPoly (eps c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ[X] :=
  let A := (defectiveA eps c d).map C
  let x := defectiveCollisionXPoly eps (defectiveAlpha c d)
  defectiveCollisionJPoly x * A - defectiveCollisionJPoly (A *ᵥ x)

/-- Exact identification of the polynomial residual with the Krylov residual. -/
public theorem defectiveCollisionResidualPoly_eval (eps c d l : ℝ) :
    (defectiveCollisionResidualPoly eps c d).map (Polynomial.evalRingHom l) =
      defectiveResidual eps c d (defectiveU l) := by
  have hx := defectiveCollisionXPoly_eval eps (defectiveAlpha c d) l
  change _ = Div443.krylovOperator (defectiveF l) (defectiveU l)
    (defectiveX eps (defectiveAlpha c d) (defectiveU l)) * defectiveA eps c d -
    Div443.krylovOperator (defectiveF l) (defectiveU l)
      (defectiveA eps c d *ᵥ defectiveX eps (defectiveAlpha c d) (defectiveU l))
  rw [← defectiveCollisionJ_eq, ← defectiveCollisionJ_eq, ← hx]
  ext i j
  simp [defectiveCollisionResidualPoly, defectiveCollisionJPoly, defectiveCollisionJ,
    Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.map_apply,
    Matrix.sum_apply, Matrix.smul_apply, Polynomial.eval_finsetSum]

/-- Each entry of the actual residual is polynomial of degree at most four. -/
public theorem defectiveCollisionResidualPoly_degree (eps c d : ℝ) (i j : Fin 4) :
    (defectiveCollisionResidualPoly eps c d i j).natDegree ≤ 4 := by
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveCollisionResidualPoly, defectiveCollisionJPoly,
      defectiveCollisionXPoly, defectiveCollisionJBasis, Matrix.mul_apply,
      Matrix.mulVec, Matrix.vecMul, dotProduct, Matrix.map_apply, Matrix.sum_apply,
      Matrix.smul_apply, Fin.sum_univ_four, vecHead, vecTail] <;> compute_degree


end Maxrank444.Real
