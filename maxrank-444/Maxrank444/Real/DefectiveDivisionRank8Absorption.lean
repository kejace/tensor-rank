module

public import Maxrank444.Real.DefectiveDivisionRank8Complete
public import Maxrank444.Real.S2RankOneAndS3TangentRank8
public import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.Tactic

/-!
# Leading collision residual and the remaining absorption obligation

The collision feedback has a quadruple eigenvalue for every parameter.
A split feedback must therefore be constructed by a perturbation off the
collision curve. The coefficient certificate below is independent of that
perturbation. It does not assert the unconditional family rank bound.

The completed conclusions are R9 (5.2) and (5.5), together with the
factorization of the cubic in §5.3. The missing conclusions are the analytic
prescribed-root lift near the collision, the simultaneous C2 nonvanishings
inside the open C3 locus, and the joint absorption of the two last slices.
The supplied three-slice absorption theorem does not supply the latter.

In particular, the two collision feedback theorems below rule out replacing
that construction by a claim that large collision parameters alone give four
distinct feedback eigenvalues. The split regular pencil theorem would need
pencil members in the original slice span; no such membership follows from
the residual coefficient limit.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Filter
open scoped Topology

set_option maxRecDepth 4096
set_option maxHeartbeats 2400000

/-- The degree-two coefficient of the collision interpolation operator.
The displayed formula is linear in its vector argument. -/
def defectiveCollisionJLeading (y : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![y 0/8 + y 3/16, 3*y 1/8 + 7*y 2/16, 7*y 1/16 + 11*y 2/32,
       y 0/16 + y 3/32;
     -y 1/8-y 2/16, -y 0/8-y 3/16, -y 0/16-y 3/32, -y 1/16-y 2/32;
     y 1/4+y 2/8, y 0/4+y 3/8, y 0/8+y 3/16, y 1/8+y 2/16;
     -y 0/4-y 3/8, y 1/4-3*y 2/8, -3*y 1/8-7*y 2/16, -y 0/8-y 3/16]

/-- The degree-two coefficient of the collision kernel vector. -/
def defectiveCollisionXLeading (eps a : ℝ) : Fin 4 → ℝ :=
  fun i => eps/4 * defectiveKernel eps a i 0 +
    (a+2)/4 * defectiveKernel eps a i 1

/-- The exact fourth coefficient, expressed without polynomial operations. -/
def defectiveCollisionResidualLeading (eps c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let x := defectiveCollisionXLeading eps (defectiveAlpha c d)
  defectiveCollisionJLeading x * defectiveA eps c d -
    defectiveCollisionJLeading (defectiveA eps c d *ᵥ x)

private theorem collision_basis_degree (k i j : Fin 4) :
    (defectiveCollisionJBasis k i j).natDegree ≤ 2 := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [defectiveCollisionJBasis] <;> compute_degree

private theorem collision_x_degree (eps a : ℝ) (i : Fin 4) :
    (defectiveCollisionXPoly eps a i).natDegree ≤ 2 := by
  unfold defectiveCollisionXPoly
  compute_degree

private theorem collision_j_coeff (y : Fin 4 → ℝ[X])
    (hy : ∀ k, (y k).natDegree ≤ 2) (i j : Fin 4) :
    (defectiveCollisionJPoly y i j).coeff 4 =
      defectiveCollisionJLeading (fun k => (y k).coeff 2) i j := by
  simp only [defectiveCollisionJPoly, Matrix.sum_apply, Matrix.smul_apply,
    smul_eq_mul, finsetSum_coeff]
  simp_rw [show (4 : ℕ) = 2+2 from rfl,
    coeff_mul_add_eq_of_natDegree_le (hy _) (collision_basis_degree _ i j)]
  fin_cases i <;> fin_cases j <;>
    norm_num [defectiveCollisionJBasis, defectiveCollisionJLeading,
      Fin.sum_univ_four] <;> ring

private theorem collision_x_coeff (eps a : ℝ) (i : Fin 4) :
    (defectiveCollisionXPoly eps a i).coeff 2 = defectiveCollisionXLeading eps a i := by
  norm_num [defectiveCollisionXPoly, defectiveCollisionXLeading]

/-- Extraction of the fourth coefficient of every residual entry. -/
public theorem defectiveCollisionResidualPoly_leading (eps c d : ℝ) (i j : Fin 4) :
    (defectiveCollisionResidualPoly eps c d i j).coeff 4 =
      defectiveCollisionResidualLeading eps c d i j := by
  have hx := collision_x_degree eps (defectiveAlpha c d)
  have hAx (k : Fin 4) :
      (((defectiveA eps c d).map C *ᵥ
        defectiveCollisionXPoly eps (defectiveAlpha c d)) k).natDegree ≤ 2 := by
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Fin.sum_univ_four]
    compute_degree; simp [max_le_iff, hx]
  simp only [defectiveCollisionResidualPoly, Matrix.sub_apply, coeff_sub,
    Matrix.mul_apply, Matrix.map_apply, finsetSum_coeff, coeff_mul_C,
    collision_j_coeff _ hx, collision_j_coeff _ hAx, collision_x_coeff,
    defectiveCollisionResidualLeading]
  simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, finsetSum_coeff, coeff_C_mul,
    collision_x_coeff]
  rfl

private theorem polynomial_scaled_limit (p : ℝ[X]) (n : ℕ)
    (hn : p.natDegree ≤ n) :
    Tendsto (fun l : ℝ => p.eval l / l^n) atTop (𝓝 (p.coeff n)) := by
  rcases lt_or_eq_of_le hn with h | h
  · have hd : p.degree < (X^n : ℝ[X]).degree :=
      degree_lt_degree (by simpa using h)
    simpa [coeff_eq_zero_of_natDegree_lt h] using
      p.div_tendsto_atTop_zero_of_degree_lt hd
  · simpa [← h, coeff_natDegree] using p.tendsTo_atTop_div_nhds_leadingCoeff

/-- Entrywise scaled limit of the actual Krylov residual, including entries
whose degree is strictly smaller than four. -/
public theorem defectiveCollisionResidual_scaled_limit (eps c d : ℝ) (i j : Fin 4) :
    Tendsto (fun l : ℝ => defectiveResidual eps c d (defectiveU l) i j / l^4)
      atTop (𝓝 (defectiveCollisionResidualLeading eps c d i j)) := by
  have h := polynomial_scaled_limit (defectiveCollisionResidualPoly eps c d i j) 4
    (defectiveCollisionResidualPoly_degree eps c d i j)
  rw [defectiveCollisionResidualPoly_leading] at h
  convert h using 1
  funext l
  have he := congrFun (congrFun (defectiveCollisionResidualPoly_eval eps c d l) i) j
  simpa using congrArg (fun t : ℝ => t / l^4) he.symm

/-- The quadratic characteristic invariant used in the R9 sign test. -/
def defectiveCollisionEta (T : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  (T.trace^2 - (T*T).trace)/2

/-- A version with an independent Pfaffian-root parameter, for algebraic
substitution without dependent rewriting of `defectiveAlpha`. -/
def defectiveResidualLeadingAt (eps a c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let x := defectiveCollisionXLeading eps a
  let A := a • defectiveB c d + defectiveC eps c d
  defectiveCollisionJLeading x * A - defectiveCollisionJLeading (A *ᵥ x)

/-- R9 equation (5.2), calculated from the exact fourth coefficient. -/
public theorem defectiveResidualLeadingAt_eta (eps a c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (ha : a ≠ 0)
    (hroot : a^2 + 4*d*a + 4*c = 0) :
    defectiveCollisionEta (defectiveResidualLeadingAt eps a c d) =
      -((a+1)^4/(16384*a^2))*defectiveE a (-4*c) := by
  have hc : c = -a^2/4-d*a := by linarith
  subst c
  rcases heps with rfl | rfl <;>
    norm_num [defectiveCollisionEta, defectiveResidualLeadingAt,
      defectiveCollisionXLeading, defectiveCollisionJLeading, defectiveKernel,
      defectiveB, defectiveC, defectiveE, defectiveEA, defectiveEB, defectiveEC,
      Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul] <;>
    field_simp [ha] <;> ring

/-- Specialization of the leading invariant to the positive Pfaffian branch. -/
public theorem defectiveCollisionResidualLeading_eta (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    defectiveCollisionEta (defectiveCollisionResidualLeading eps c d) =
      -((defectiveAlpha c d+1)^4/(16384*defectiveAlpha c d^2))*
        defectiveE (defectiveAlpha c d) (-4*c) := by
  obtain ⟨ha, hroot, _⟩ := defectiveAlpha_spec c d (by linarith)
  exact defectiveResidualLeadingAt_eta eps (defectiveAlpha c d) c d heps
    (ne_of_gt ha) hroot

/-- Uniform strict sign of the leading quadratic invariant. -/
public theorem defectiveCollisionResidualLeading_eta_neg (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    defectiveCollisionEta (defectiveCollisionResidualLeading eps c d) < 0 := by
  rw [defectiveCollisionResidualLeading_eta eps c d heps hc]
  exact defective_selected_sign c d hc

private theorem collision_eta_smul (t : ℝ) (T : Matrix (Fin 4) (Fin 4) ℝ) :
    defectiveCollisionEta (t • T) = t^2 * defectiveCollisionEta T := by
  simp only [defectiveCollisionEta, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.trace_smul, smul_eq_mul]
  ring

private theorem collision_eta_continuous :
    Continuous (fun T : Matrix (Fin 4) (Fin 4) ℝ => defectiveCollisionEta T) := by
  simp only [defectiveCollisionEta, Matrix.trace, Matrix.diag, Matrix.mul_apply]
  fun_prop

/-- The degree-eight invariant has the value predicted by its leading matrix. -/
public theorem defectiveCollisionEta_scaled_limit (eps c d : ℝ) :
    Tendsto (fun l : ℝ =>
      defectiveCollisionEta (defectiveResidual eps c d (defectiveU l)) / l^8)
      atTop (𝓝 (defectiveCollisionEta (defectiveCollisionResidualLeading eps c d))) := by
  have h : Tendsto (fun l : ℝ =>
      (1/l^4) • defectiveResidual eps c d (defectiveU l))
      atTop (𝓝 (defectiveCollisionResidualLeading eps c d)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_pi_nhds.mpr
    intro j
    simpa [Matrix.smul_apply, smul_eq_mul, div_eq_mul_inv, mul_comm] using
      defectiveCollisionResidual_scaled_limit eps c d i j
  have hη := (collision_eta_continuous.tendsto
    (defectiveCollisionResidualLeading eps c d)).comp h
  convert hη using 1
  funext l
  simp only [Function.comp_apply]
  rw [collision_eta_smul]
  simp [← pow_mul, div_eq_mul_inv, mul_comm]

/-- For each normal form the strict R9 sign holds for all sufficiently large
positive collision parameters. No split feedback is inferred from this limit. -/
public theorem defectiveCollisionEta_eventually_neg (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    ∀ᶠ l : ℝ in atTop,
      defectiveCollisionEta (defectiveResidual eps c d (defectiveU l)) < 0 := by
  have h := defectiveCollisionEta_scaled_limit eps c d
  have hneg := defectiveCollisionResidualLeading_eta_neg eps c d heps hc
  have he := (tendsto_order.1 h).2 0 hneg
  filter_upwards [he] with l hl
  by_contra! hh
  exact (not_le_of_gt hl) (div_nonneg hh (by positivity))

/-- The residual cubic at a large collision parameter has the three distinct
real roots zero, a negative number, and a positive number. -/
public theorem defective_large_l_residual_cubic_split (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    ∀ᶠ l : ℝ in atTop, ∃ r s : ℝ,
      r < 0 ∧ 0 < s ∧ r ≠ s ∧
      ∀ z : ℝ,
        z * (z^2 - (defectiveResidual eps c d (defectiveU l)).trace*z +
          defectiveCollisionEta (defectiveResidual eps c d (defectiveU l))) =
          z*(z-r)*(z-s) := by
  filter_upwards [defectiveCollisionEta_eventually_neg eps c d heps hc] with l hl
  obtain ⟨r, s, hr, hs, hrs, hfactor⟩ := negative_eta_real_roots
    (defectiveResidual eps c d (defectiveU l)).trace _ hl
  exact ⟨r, s, hr, hs, hrs, fun z => by rw [hfactor]; ring⟩

/-- The collision feedback itself never acquires a second real eigenvalue. -/
public theorem defectiveCollision_feedback_root_iff (l t : ℝ) :
    (defectiveF l).charpoly.eval t = 0 ↔ t = l := by
  rw [defectiveF_charpoly]
  simp [sub_eq_zero]

/-- A simple feedback spectrum requires leaving the collision curve. -/
public theorem defectiveCollision_feedback_not_four_distinct (l : ℝ) :
    ¬ ∃ r : Fin 4 → ℝ, Function.Injective r ∧
      ∀ i, (defectiveF l).charpoly.eval (r i) = 0 := by
  rintro ⟨r, hinj, hr⟩
  have h0 := (defectiveCollision_feedback_root_iff l (r 0)).1 (hr 0)
  have h1 := (defectiveCollision_feedback_root_iff l (r 1)).1 (hr 1)
  have he : (0 : Fin 4) = 1 := hinj (h0.trans h1.symm)
  norm_num at he




end Maxrank444.Real
