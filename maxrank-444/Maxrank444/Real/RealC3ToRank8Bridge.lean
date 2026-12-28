module

public import Maxrank444.Real.SPDCrossProductRank8
public import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.Tactic

/-!
# Real C3: exact invariant certificates

The invariant is defined by the Krylov recurrence in R21 (1). The generic
and reciprocal evaluations below are identities for that invariant, rather
than definitions by the expected answers.

The asymptotic feedback existence and four-slice absorption implications
are not established in this module. In particular, no unconditional SPD
rank bound is asserted here. The reciprocal base point has zero second
moment and cannot directly instantiate a nonzero-second-moment criterion.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

set_option maxRecDepth 4096
set_option maxHeartbeats 1200000

/-- The four columns of R21's recurrence, before imposing null moments. -/
def realC3R (M Ω : Matrix (Fin 4) (Fin 4) ℝ) (w y : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  let h := w ᵥ* Ω
  let c₀ := (h ⬝ᵥ w) • y - (h ⬝ᵥ y) • w
  let c₁ := (h ⬝ᵥ (M *ᵥ w)) • y - (h ⬝ᵥ (M *ᵥ y)) • w +
    (h ⬝ᵥ w) • (M *ᵥ y) - (h ⬝ᵥ y) • (M *ᵥ w)
  let c₂ := (h ⬝ᵥ ((M^2) *ᵥ w)) • y - (h ⬝ᵥ ((M^2) *ᵥ y)) • w +
    (h ⬝ᵥ (M *ᵥ w)) • (M *ᵥ y) -
    (h ⬝ᵥ (M *ᵥ y)) • (M *ᵥ w) +
    (h ⬝ᵥ w) • ((M^2) *ᵥ y) - (h ⬝ᵥ y) • ((M^2) *ᵥ w)
  fun i j => ![0, c₀ i, c₁ i, c₂ i] j

/-- Leading residual, with the actual inverse of the cyclicity matrix. -/
def realC3Leading (M Ω A : Matrix (Fin 4) (Fin 4) ℝ) (w x : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  realC3R M Ω w x * (Div443.realKrylov M w)⁻¹ * A -
    realC3R M Ω w (A *ᵥ x) * (Div443.realKrylov M w)⁻¹

/-- Quadratic characteristic invariant of the leading residual. -/
def realC3Eta (M Ω A : Matrix (Fin 4) (Fin 4) ℝ) (w x : Fin 4 → ℝ) : ℝ :=
  let Z := realC3Leading M Ω A w x
  (Z.trace^2 - (Z*Z).trace)/2

/-- A compact explicit inverse for the generic Krylov matrix. -/
private def genericKrylovInverse (r u v : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (2*(u*v-1)*(u*v+1))⁻¹ •
    !![u^2*v^2/r, -u^2*v^2/r, -1/u, -1/v;
       u^2*v^2/r, u^2*v^2/r, 1/(u^2*v), -1/(u*v^2);
       1/r, -1/r, -1/u, -1/v;
       1/r, 1/r, 1/(u^2*v), -1/(u*v^2)]

private theorem generic_krylov_inverse (r u v : ℝ)
    (hr : r ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0)
    (hm : u*v-1 ≠ 0) (hp : u*v+1 ≠ 0) :
    (Div443.realKrylov (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      ![r, -r, u, v])⁻¹ = genericKrylovInverse r u v := by
  apply Matrix.inv_eq_left_inv
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [genericKrylovInverse, Div443.realKrylov, spdCrossProductN,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      pow_succ, Matrix.one_apply] <;>
    field_simp <;> ring

/-- Exact equation (6), at the adaptive vector for kernel basis `(e₀,e₃)`.
The cyclicity restrictions are retained even where rational cancellation
would produce a value at a noncyclic point. -/
public theorem spdGeneric_eta_eq (r u v : ℝ)
    (hr : r ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0)
    (hm : u*v-1 ≠ 0) (hp : u*v+1 ≠ 0) :
    realC3Eta (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      (spdGenericOmega (r^2/(u*v)) 0)
      (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 0 1 0)
      ![r, -r, u, v] ![r^2/v, 0, 0, r] =
      -(r^6*(r^2*((u*v+1)^2+4)+u^2*(u*v-1)^2))/(4*u^3*v^3*(u*v+1)) := by
  have hR₁ : realC3R (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      (spdGenericOmega (r^2/(u*v)) 0) ![r, -r, u, v]
      ![r^2/v, 0, 0, r] =
      !![0, 0, r^4*(u*v - 1)/v, -r^4*u*(u*v - 1);
      0, 0, -r^4*(u*v - 1)/v, -r^4*u*(u*v - 1);
      0, 0, r^3*u*(u*v - 1)/v, r^3*u*(u*v - 1)/v;
      0, 0, r^3*(u*v - 1), -r^3*(u*v - 1)] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, spdCrossProductN, spdGenericOmega, Matrix.mul_apply,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        Matrix.diagonal_apply, pow_two] <;>
      field_simp <;> ring <;> simp
  have hR₂ : realC3R (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      (spdGenericOmega (r^2/(u*v)) 0) ![r, -r, u, v]
      ((spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 0 1 0) *ᵥ ![r^2/v, 0, 0, r]) =
      !![0, -2*r^5/(u*v), -r^5*(u*v + 3)/(u*v), r^5*(u^2*v^2 - u*v + 2)/(u*v);
      0, 2*r^5/(u*v), r^5*(u*v - 1)/(u*v), -r^5*(3*u^2*v^2 + u*v + 2)/(u*v);
      0, -2*r^4/v, r^4*(u*v - 1)/v, r^4*(2*u^2*v^2 + u*v + 3)/v;
      0, -2*r^4/u, -r^4*(3*u*v + 1)/u, r^4*(2*u^2*v^2 - u*v + 1)/u] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, spdCrossProductN, spdGenericOmega, Matrix.mul_apply,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        Matrix.diagonal_apply, pow_two] <;>
      field_simp <;> ring
  have hZ : realC3Leading
      (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      (spdGenericOmega (r^2/(u*v)) 0)
      (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 0 1 0)
      ![r, -r, u, v] ![r^2/v, 0, 0, r] =
      (2*u^3*v^3*(u*v-1)*(u*v+1))⁻¹ •
      !![r^4*u^4*v^4 + 3*r^4*u^2*v^2, r^4*u^4*v^4 - 5*r^4*u^2*v^2, -2*r^5*u^2*v^3 - 2*r^5*u*v^2 + r^3*u^5*v^4 - 2*r^3*u^4*v^3 + r^3*u^3*v^2, -r^5*u^4*v^3 - 3*r^5*u^2*v;
      r^4*u^4*v^4 + 3*r^4*u^2*v^2, -r^4*u^4*v^4 + 4*r^4*u^3*v^3 + r^4*u^2*v^2, 4*r^5*u^2*v^3 + r^3*u^5*v^4 - r^3*u^3*v^2, -r^5*u^4*v^3 - 3*r^5*u^2*v;
      -3*r^3*u^4*v^3 - r^3*u^2*v, r^3*u^5*v^4 - 5*r^3*u^3*v^2, -r^4*u^3*v^3 - 2*r^4*u^2*v^2 - r^4*u*v - 2*r^2*u^5*v^3 + 2*r^2*u^4*v^2, 3*r^4*u^4*v^2 + r^4*u^2;
      3*r^3*u^3*v^4 + r^3*u*v^2, r^3*u^4*v^5 - 4*r^3*u^3*v^4 - r^3*u^2*v^3, -5*r^4*u^2*v^4 + r^4*v^2, -3*r^4*u^3*v^3 - r^4*u*v] := by
    unfold realC3Leading
    rw [hR₁, hR₂, generic_krylov_inverse r u v hr hu hv hm hp]
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, genericKrylovInverse, spdCrossProductN, spdGenericOmega,
        Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four, pow_two] <;>
      field_simp <;> ring
  unfold realC3Eta
  rw [hZ]
  norm_num [Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]
  field_simp
  ring

/-- Strict SOS negativity, with the cyclicity restriction made explicit. -/
public theorem spdGeneric_eta_neg (r u v : ℝ)
    (hr : 0 < r) (hu : 0 < u) (hv : 0 < v) (huv : u*v ≠ 1) :
    realC3Eta (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      (spdGenericOmega (r^2/(u*v)) 0)
      (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 0 1 0)
      ![r, -r, u, v] ![r^2/v, 0, 0, r] < 0 := by
  rw [spdGeneric_eta_eq r u v hr.ne' hu.ne' hv.ne' (sub_ne_zero.mpr huv)
    (ne_of_gt (by positivity))]
  have hb : 0 < r^2*((u*v+1)^2+4)+u^2*(u*v-1)^2 := by positivity
  apply div_neg_of_neg_of_pos
  · linarith [mul_pos (pow_pos hr 6) hb]
  · positivity

/-- Explicit reciprocal inverse using the scale `a`, with `q=a²`. -/
private def reciprocalKrylovInverse (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (2*(a^4-1))⁻¹ •
    !![a^3, a^3, -1, -1;
       -a^3, a^3, 1/a^2, -1/a^2;
       1/a, 1/a, -1, -1;
       -1/a, 1/a, 1/a^2, -1/a^2]

private theorem reciprocal_krylov_inverse (a : ℝ)
    (ha : a ≠ 0) (hd : a^4-1 ≠ 0) :
    (Div443.realKrylov (spdCrossProductN (1/a^2) (a^2) (a^2) 1 0 0)
      ![a, a, 1, 1])⁻¹ = reciprocalKrylovInverse a := by
  apply Matrix.inv_eq_left_inv
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [reciprocalKrylovInverse, Div443.realKrylov, spdCrossProductN,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      pow_succ, Matrix.one_apply] <;>
    field_simp <;> ring

/-- Equation (10) before replacing the positive square-root scale. -/
public theorem spdReciprocal_eta_eq_scale (a : ℝ)
    (ha : a ≠ 0) (hd : a^4-1 ≠ 0) :
    realC3Eta (spdCrossProductN (1/a^2) (a^2) (a^2) 1 0 0)
      (spdReciprocalOmega 0)
      (spdCrossProductN (1/a^2) (a^2) (a^2) 0 1 0)
      ![a, a, 1, 1] ![-1, 0, -a, 0] = -3*(a^2+1)^2/(4*a^2) := by
  have hR₁ : realC3R (spdCrossProductN (1/a^2) (a^2) (a^2) 1 0 0)
      (spdReciprocalOmega 0) ![a, a, 1, 1]
      ![-1, 0, -a, 0] =
      !![0, 0, a^2*(a - 1)*(a + 1), a^4*(a - 1)*(a + 1);
      0, 0, a^2*(a - 1)*(a + 1), a^2*(a - 1)*(a + 1)*(a^2 + 2);
      0, 0, a*(a - 1)*(a + 1), a*(a - 1)*(a + 1);
      0, 0, a*(a - 1)*(a + 1), a*(a - 1)*(a + 1)*(2*a^2 + 1)] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, spdCrossProductN, spdReciprocalOmega, Matrix.mul_apply,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        Matrix.diagonal_apply, pow_two] <;>
      field_simp <;> ring
  have hR₂ : realC3R (spdCrossProductN (1/a^2) (a^2) (a^2) 1 0 0)
      (spdReciprocalOmega 0) ![a, a, 1, 1]
      ((spdCrossProductN (1/a^2) (a^2) (a^2) 0 1 0) *ᵥ ![-1, 0, -a, 0]) =
      !![0, -a*(a^2 + 1), a*(3*a^2 + 1), a*(a^4 + 1);
      0, -a*(a^2 + 1), a*(a - 1)*(a + 1), a*(a^4 + 4*a^2 + 1);
      0, -a^2 - 1, a^2*(a^2 + 3), a^2*(a^4 + 1);
      0, -a^2 - 1, -a^2*(a - 1)*(a + 1), a^2*(a^4 + 4*a^2 + 1)] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, spdCrossProductN, spdReciprocalOmega, Matrix.mul_apply,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        Matrix.diagonal_apply, pow_two] <;>
      field_simp <;> ring
  have hZ : realC3Leading
      (spdCrossProductN (1/a^2) (a^2) (a^2) 1 0 0)
      (spdReciprocalOmega 0)
      (spdCrossProductN (1/a^2) (a^2) (a^2) 0 1 0)
      ![a, a, 1, 1] ![-1, 0, -a, 0] =
      (2*a^2*(a^4-1))⁻¹ •
      !![-a^8 - 3*a^4, 3*a^8 - 2*a^6 - 3*a^4 - 2*a^2, a^7 + 3*a^3, 5*a^5 - a;
      -a^8 + 5*a^4, 3*a^8 - 7*a^4, a^7 - 5*a^3, 3*a^5 + 4*a^3 - 3*a;
      -3*a^5 - a, a^7 - 5*a^3, 3*a^4 + 1, 2*a^6 + 3*a^4 + 2*a^2 - 3;
      5*a^5 - a, 3*a^7 - 4*a^5 - 3*a^3, 1 - 5*a^4, 7*a^4 - 3] := by
    unfold realC3Leading
    rw [hR₁, hR₂, reciprocal_krylov_inverse a ha hd]
    ext i j
    fin_cases i <;> fin_cases j <;>
      dsimp only [realC3R] <;>
      norm_num [Matrix.vecHead, Matrix.vecTail, Function.comp_apply, realC3R, reciprocalKrylovInverse, spdCrossProductN,
        spdReciprocalOmega, Matrix.mul_apply, Matrix.mulVec,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four, Matrix.diagonal_apply,
        pow_two] <;>
      field_simp <;> ring
  unfold realC3Eta
  rw [hZ]
  norm_num [Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]
  field_simp
  ring

/-- Exact reciprocal formula in `q`, with the actual square-root witness. -/
public theorem spdReciprocal_eta_eq (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    realC3Eta (spdCrossProductN (1/q) q q 1 0 0) (spdReciprocalOmega 0)
      (spdCrossProductN (1/q) q q 0 1 0)
      ![Real.sqrt q, Real.sqrt q, 1, 1] ![-1, 0, -Real.sqrt q, 0] =
      -3*(q+1)^2/(4*q) := by
  have hs := Real.sq_sqrt hq.le
  have hd : (Real.sqrt q)^4-1 ≠ 0 := by
    rw [show (Real.sqrt q)^4 = ((Real.sqrt q)^2)^2 by ring, hs]
    intro he
    apply hq1
    nlinarith
  simpa only [hs] using spdReciprocal_eta_eq_scale (Real.sqrt q)
    (Real.sqrt_pos.mpr hq).ne' hd

/-- The negative reciprocal invariant does not imply a nonzero second moment
at this point; `spdReciprocal_even_moments` proves that moment is zero. -/
public theorem spdReciprocal_eta_neg (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    realC3Eta (spdCrossProductN (1/q) q q 1 0 0) (spdReciprocalOmega 0)
      (spdCrossProductN (1/q) q q 0 1 0)
      ![Real.sqrt q, Real.sqrt q, 1, 1] ![-1, 0, -Real.sqrt q, 0] < 0 := by
  rw [spdReciprocal_eta_eq q hq hq1]
  apply div_neg_of_neg_of_pos
  · have : 0 < (q+1)^2 := sq_pos_of_pos (by linarith)
    linarith
  · positivity

/-- The four-plus-four count once both real spectral families have been
constructed. This lemma assumes explicit reconstruction identities, not a
rank bound. Producing these identities from a C3 witness remains separate. -/
public theorem hasRankLe_eight_of_real_split_absorption
    (T : Tensor3 ℝ 4 4 4) (S V P Q : Matrix (Fin 4) (Fin 4) ℝ)
    (d e : Fin 4 → Fin 4 → ℝ)
    (hT : ∀ k, T k = S * diagonal (d k) * V + P * diagonal (e k) * Q) :
    HasRankLe T 8 := by
  have h := hasRankLe_add (Div443.simultaneous_diagonal_rank_le_four S V d)
    (Div443.simultaneous_diagonal_rank_le_four P Q e)
  convert h using 1
  funext k
  exact hT k

/-- The generic third moment in the report's zero-based moment numbering. -/
public theorem spdGeneric_second_moment (r u v : ℝ)
    (_hu : u ≠ 0) (_hv : v ≠ 0) :
    let M := spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0
    let Ω := spdGenericOmega (r^2/(u*v)) 0
    let w : Fin 4 → ℝ := ![r, -r, u, v]
    w ⬝ᵥ (Ω *ᵥ ((M^2) *ᵥ w)) = -2*r^2*(u^2*v^2-1) := by
  dsimp
  norm_num [spdCrossProductN, spdGenericOmega, Matrix.mulVec,
    Matrix.mul_apply, dotProduct, Fin.sum_univ_four, pow_two]
  field_simp
  ring

/-- The vector used in equation (6) is in the skew kernel and annihilated
by the null row. These are exact identities without a rank assumption. -/
public theorem spdGeneric_adaptive_kernel (r u v : ℝ)
    (hu : u ≠ 0) (hv : v ≠ 0) :
    let α := r^2/(u*v)
    let Ω := spdGenericOmega α 0
    let A := spdCrossProductN α (u^2) (v^2) 0 1 0
    let w : Fin 4 → ℝ := ![r, -r, u, v]
    let x : Fin 4 → ℝ := ![r^2/v, 0, 0, r]
    Div443.skewForm Ω A *ᵥ x = 0 ∧ (w ᵥ* Ω) ⬝ᵥ x = 0 := by
  dsimp
  constructor
  · ext i
    fin_cases i <;>
      simp [Div443.skewForm, spdGenericOmega, spdCrossProductN,
        Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · simp [spdGenericOmega, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
    field_simp
    ring

/-- Both charts retain their actual cyclicity hypotheses. -/
public theorem spdGeneric_cyclic (r u v : ℝ)
    (hr : 0 < r) (hu : 0 < u) (hv : 0 < v) (huv : u*v ≠ 1) :
    (Div443.realKrylov (spdCrossProductN (r^2/(u*v)) (u^2) (v^2) 1 0 0)
      ![r, -r, u, v]).det ≠ 0 := by
  rw [spdGeneric_krylov_det]
  have hm : 0 < (u*v-1)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr huv)
  have hp : 0 < (u*v+1)^2 := sq_pos_of_pos (by positivity)
  exact ne_of_gt (by positivity)

/-- The reciprocal adaptive vector uses the basis `(e₀,e₂)`. -/
public theorem spdReciprocal_adaptive_kernel (q a : ℝ) :
    let Ω := spdReciprocalOmega 0
    let A := spdCrossProductN (1/q) q q 0 1 0
    let w : Fin 4 → ℝ := ![a, a, 1, 1]
    let x : Fin 4 → ℝ := ![-1, 0, -a, 0]
    Div443.skewForm Ω A *ᵥ x = 0 ∧ (w ᵥ* Ω) ⬝ᵥ x = 0 := by
  dsimp
  constructor
  · ext i
    fin_cases i <;>
      simp [Div443.skewForm, spdReciprocalOmega, spdCrossProductN,
        Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.diagonal_apply]
  · simp [spdReciprocalOmega, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
      Matrix.diagonal_apply]



end Maxrank444.Real
