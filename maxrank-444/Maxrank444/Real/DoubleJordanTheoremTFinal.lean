module

public import Maxrank444.Real.DoubleJordanTheoremTSealed
public import Maxrank444.Real.Div443SplitExistence
public import Mathlib.Topology.Instances.Matrix
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Tactic

/-!
Bridges for the double-Jordan construction. The feedback parameter in this
file multiplies a fixed rank-one matrix. Continuity is established for the
unnormalized residual before any square-root normalization.

The large-parameter choice and the implication from H1--H6 to complete
assembly data remain to be established; no final rank conclusion is asserted.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter
open scoped Topology

/-- An ordered nonzero entry can be placed in the first two coordinates. -/
public theorem exists_pivot_permutation (i j : Fin 4) (hij : i < j) :
    ∃ e : Equiv.Perm (Fin 4), e 0 = i ∧ e 1 = j := by
  refine ⟨(Equiv.swap 1 ((Equiv.swap 0 i) j)).trans (Equiv.swap 0 i), ?_⟩
  fin_cases i <;> fin_cases j <;> first | omega | decide

/-- Simultaneous coordinate permutation transports the skew commutator. -/
public theorem skew_commutator_submatrix
    (Om A : Matrix (Fin 4) (Fin 4) ℝ) (e : Equiv.Perm (Fin 4)) :
    Om.submatrix e e * A.submatrix e e -
      (A.submatrix e e).transpose * Om.submatrix e e =
      (Om * A - A.transpose * Om).submatrix e e := by
  simp only [Matrix.submatrix_mul_equiv,
    Matrix.transpose_submatrix]
  rfl

/-- The general entry hypothesis supplies a nonzero first pivot after
simultaneous conjugation by a permutation matrix. -/
public theorem exists_nonzero_first_pivot
    (Om A : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∃ i j : Fin 4, i < j ∧ (Om * A - A.transpose * Om) i j ≠ 0) :
    ∃ e : Equiv.Perm (Fin 4),
      (Om.submatrix e e * A.submatrix e e -
        (A.submatrix e e).transpose * Om.submatrix e e) 0 1 ≠ 0 := by
  obtain ⟨i, j, hij, hn⟩ := h
  obtain ⟨e, he0, he1⟩ := exists_pivot_permutation i j hij
  refine ⟨e, ?_⟩
  simpa only [skew_commutator_submatrix, Matrix.submatrix_apply, he0, he1] using hn

/-- The unnormalized feedback path. -/
public def feedbackPath (M Om : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  M - h • vecMulVec u (Om *ᵥ u)

/-- The polynomial-sum residual used in the sealed assembly theorem. -/
public def residualPath (M A Om : Matrix (Fin 4) (Fin 4) ℝ)
    (u v : Fin 4 → ℝ) (h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Div443.krylovOperator (feedbackPath M Om u h) u v * A -
    Div443.krylovOperator (feedbackPath M Om u h) u (A *ᵥ v)

public theorem feedbackPath_zero (M Om : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) : feedbackPath M Om u 0 = M := by
  simp [feedbackPath]

public theorem continuous_feedbackPath (M Om : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) : Continuous (feedbackPath M Om u) := by
  unfold feedbackPath
  fun_prop

/-- Every entry of a Krylov matrix is continuous in its matrix argument. -/
public theorem continuous_realKrylov (v : Fin 4 → ℝ) :
    Continuous (fun F : Matrix (Fin 4) (Fin 4) ℝ => Div443.realKrylov F v) := by
  unfold Div443.realKrylov
  fun_prop

/-- Nonvanishing of the original Krylov determinant persists at small
feedback, for either of the two fixed generators. -/
public theorem eventually_feedbackPath_cyclic
    (M Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), (Div443.realKrylov (feedbackPath M Om u h) v).det ≠ 0 := by
  have hc := ((continuous_realKrylov v).comp (continuous_feedbackPath M Om u)).matrix_det
  exact hc.continuousAt.eventually_ne
    (by simpa only [Function.comp_apply, feedbackPath_zero] using hv)

/-- Continuity of the actual polynomial-sum interpolant at a cyclic matrix. -/
public theorem continuousAt_krylovOperator
    (M : Matrix (Fin 4) (Fin 4) ℝ) (u y : Fin 4 → ℝ)
    (hu : (Div443.realKrylov M u).det ≠ 0) :
    ContinuousAt (fun F : Matrix (Fin 4) (Fin 4) ℝ => Div443.krylovOperator F u y) M := by
  have hinv : ContinuousAt
      (fun F : Matrix (Fin 4) (Fin 4) ℝ => (Div443.realKrylov F u)⁻¹) M :=
    (continuousAt_matrix_inv _ (by
      rw [show (Ring.inverse : ℝ → ℝ) = Inv.inv from funext Ring.inverse_eq_inv]
      exact continuousAt_inv₀ hu)).comp
        (continuous_realKrylov u).continuousAt
  unfold Div443.krylovOperator
  fun_prop

/-- The actual unnormalized residual is continuous at zero feedback. -/
public theorem continuousAt_residualPath
    (M A Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (hu : (Div443.realKrylov M u).det ≠ 0) :
    ContinuousAt (residualPath M A Om u v) 0 := by
  have hc (y : Fin 4 → ℝ) : ContinuousAt
      (fun h => Div443.krylovOperator (feedbackPath M Om u h) u y) 0 := by
    apply ContinuousAt.comp
      (f := feedbackPath M Om u) (g := fun F => Div443.krylovOperator F u y)
    · simpa only [feedbackPath_zero] using continuousAt_krylovOperator M u y hu
    · exact (continuous_feedbackPath M Om u).continuousAt
  exact ((hc v).mul continuousAt_const).sub (hc (A *ᵥ v))

/-- The zero-feedback value is exactly the R55 residual, with its order
of multiplication fixed. -/
public theorem residualPath_zero_cyclicChange
    (M A Om L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L * L = 0) (hc : L * M = M * L) (v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) (s : ℝ) :
    residualPath M A Om (cyclicChange L s *ᵥ v) v 0 =
      interpolationResidual M A v - s • (L * interpolationResidual M A v) := by
  simpa only [residualPath, feedbackPath_zero] using
    zero_feedback_residual M A L hL hc v hv s

/-- The changed generator and the original generator are simultaneously
cyclic for all sufficiently small feedback. -/
public theorem eventually_cyclicChange_feedback_cyclic
    (M Om L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L * L = 0) (hc : L * M = M * L) (v : Fin 4 → ℝ)
    (hv : (Div443.realKrylov M v).det ≠ 0) (s : ℝ) :
    ∀ᶠ h in 𝓝 (0 : ℝ),
      (Div443.realKrylov (feedbackPath M Om (cyclicChange L s *ᵥ v) h)
        (cyclicChange L s *ᵥ v)).det ≠ 0 ∧
      (Div443.realKrylov (feedbackPath M Om (cyclicChange L s *ᵥ v) h) v).det ≠ 0 := by
  have hu : (Div443.realKrylov M (cyclicChange L s *ᵥ v)).det ≠ 0 := by
    rw [cyclicChange_krylov_det M L hL hc v s]
    exact hv
  exact (eventually_feedbackPath_cyclic M Om _ _ hu).and
    (eventually_feedbackPath_cyclic M Om _ v hv)

/-- A singular Krylov matrix makes the polynomial-sum interpolant zero. -/
public theorem krylovOperator_eq_zero_of_det_eq_zero
    (F : Matrix (Fin 4) (Fin 4) ℝ) (u y : Fin 4 → ℝ)
    (hu : (Div443.realKrylov F u).det = 0) : Div443.krylovOperator F u y = 0 := by
  have hi := Matrix.nonsing_inv_apply_not_isUnit (Div443.realKrylov F u)
    (by simp [hu])
  simp [Div443.krylovOperator, hi]

/-- The residual determinant vanishes even at feedback values where the
Krylov generator ceases to be cyclic. -/
public theorem residualPath_det_eq_zero
    (M A Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (hv : v ≠ 0) (h : ℝ) : (residualPath M A Om u v h).det = 0 := by
  by_cases hu : (Div443.realKrylov (feedbackPath M Om u h) u).det = 0
  · simp [residualPath, krylovOperator_eq_zero_of_det_eq_zero _ _ _ hu]
  · by_contra hn
    exact hv (Matrix.eq_zero_of_mulVec_eq_zero hn
      (krylov_residual_apply (feedbackPath M Om u h) A u v hu))

/-- The rank-one determinant identity extends across the finite real
spectrum by equality of polynomials on an infinite set. -/
public theorem charpoly_sub_vecMulVec_unrestricted
    (M : Matrix (Fin 4) (Fin 4) ℝ) (u ell : Fin 4 → ℝ) :
    (M - vecMulVec u ell).charpoly = M.charpoly + Div443.secularPolynomial M u ell := by
  apply Polynomial.eq_of_infinite_eval_eq
  have hi := (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ)).sdiff
    (Polynomial.finite_setOfPred_isRoot M.charpoly_monic.ne_zero)
  apply hi.mono
  intro x hx
  have hd : (Matrix.scalar (Fin 4) x - M).det ≠ 0 := by
    rw [← Matrix.eval_charpoly]
    exact hx.2
  simp only [Set.mem_ofPred_eq, Polynomial.eval_add, Div443.eval_secularPolynomial,
    Matrix.eval_charpoly]
  rw [show Matrix.scalar (Fin 4) x - (M - vecMulVec u ell) =
    (Matrix.scalar (Fin 4) x - M) + vecMulVec u ell by abel]
  exact Div443.det_add_vecMulVec_of_det_ne_zero _ u ell hd

/-- The secular correction is linear in its first vector. -/
public theorem secularPolynomial_smul_first
    (M : Matrix (Fin 4) (Fin 4) ℝ) (u ell : Fin 4 → ℝ) (h : ℝ) :
    Div443.secularPolynomial M (h • u) ell = C h * Div443.secularPolynomial M u ell := by
  apply Polynomial.funext
  intro x
  simp [Div443.eval_secularPolynomial, Matrix.mulVec_smul, dotProduct_smul]

/-- The characteristic polynomial identity required by one-sided assembly,
for the actual unnormalized feedback path. -/
public theorem feedbackPath_charpoly
    (M Om : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) (d h : ℝ)
    (hchi : M.charpoly = (X ^ 2 - C d) ^ 2) :
    (feedbackPath M Om u h).charpoly =
      feedbackPolynomial d h (Div443.secularPolynomial M u (Om *ᵥ u)) := by
  rw [feedbackPath, ← Matrix.smul_vecMulVec, charpoly_sub_vecMulVec_unrestricted,
    secularPolynomial_smul_first, hchi]
  rfl

/-- Every real polynomial in a symmetrized matrix is symmetrized by the
same form. No positivity of the form is used. -/
public theorem polynomial_symmetrizer
    (M Om : Matrix (Fin 4) (Fin 4) ℝ) (p : ℝ[X])
    (hM : Om * M = M.transpose * Om) :
    Om * aeval M p = (aeval M p).transpose * Om := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
      simp only [map_add, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul, hp, hq]
  | monomial n a =>
      simp only [aeval_monomial, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul,
        Matrix.one_mul, Matrix.mul_smul, Matrix.transpose_smul, Matrix.transpose_pow]
      exact congrArg (a • ·) (SemiconjBy.pow_right hM n)

/-- At either double eigenvalue, the nilpotent part annihilates the
adjugate on both sides. -/
public theorem nilpotentPart_adjugate_at_root
    (M : Matrix (Fin 4) (Fin 4) ℝ) (d x : ℝ)
    (hchi : M.charpoly = (X ^ 2 - C d) ^ 2) (hx : x ^ 2 = d) :
    nilpotentPart M d * (Matrix.scalar (Fin 4) x - M).adjugate = 0 ∧
      (Matrix.scalar (Fin 4) x - M).adjugate * nilpotentPart M d = 0 := by
  let J := (Matrix.scalar (Fin 4) x - M).adjugate
  have hd : (Matrix.scalar (Fin 4) x - M).det = 0 := by
    rw [← Matrix.eval_charpoly, hchi]
    simp [hx]
  have hs : Matrix.scalar (Fin 4) x = x • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    by_cases hij : i = j <;> simp [Matrix.scalar_apply, hij]
  have hl : M * J = x • J := by
    have hh := Matrix.mul_adjugate (Matrix.scalar (Fin 4) x - M)
    rw [hd, zero_smul] at hh
    change (Matrix.scalar (Fin 4) x - M) * J = 0 at hh
    rw [Matrix.sub_mul, hs, Matrix.smul_mul, Matrix.one_mul] at hh
    exact (sub_eq_zero.mp hh).symm
  have hr : J * M = x • J := by
    have hh := Matrix.adjugate_mul (Matrix.scalar (Fin 4) x - M)
    rw [hd, zero_smul] at hh
    change J * (Matrix.scalar (Fin 4) x - M) = 0 at hh
    rw [Matrix.mul_sub, hs, Matrix.mul_smul, Matrix.mul_one] at hh
    exact (sub_eq_zero.mp hh).symm
  constructor
  · change nilpotentPart M d * J = 0
    rw [nilpotentPart, pow_two, Matrix.sub_mul, Matrix.mul_assoc, hl,
      Matrix.mul_smul, hl, smul_smul, ← pow_two, hx, Matrix.smul_mul,
      Matrix.one_mul, sub_self]
  · change J * nilpotentPart M d = 0
    rw [nilpotentPart, pow_two, Matrix.mul_sub, ← Matrix.mul_assoc, hr,
      Matrix.smul_mul, hr, smul_smul, ← pow_two, hx, Matrix.mul_smul,
      Matrix.mul_one, sub_self]

/-- The endpoint secular values are unchanged by every polynomial
square-zero cyclic change used in R55. -/
public theorem secularPolynomial_cyclicChange_eval
    (M Om : Matrix (Fin 4) (Fin 4) ℝ) (d x s : ℝ) (q : ℝ[X]) (v : Fin 4 → ℝ)
    (hM : Om * M = M.transpose * Om)
    (hchi : M.charpoly = (X ^ 2 - C d) ^ 2) (hx : x ^ 2 = d) :
    let L := nilpotentPart M d * aeval M q
    Div443.secularPolynomial M (cyclicChange L s *ᵥ v)
      (Om *ᵥ (cyclicChange L s *ᵥ v)) |>.eval x =
      (Div443.secularPolynomial M v (Om *ᵥ v)).eval x := by
  let L := nilpotentPart M d * aeval M q
  let J := (Matrix.scalar (Fin 4) x - M).adjugate
  have hn : nilpotentPart M d = aeval M (X ^ 2 - C d) := by
    simp [nilpotentPart, Algebra.algebraMap_eq_smul_one]
  have hcomm : nilpotentPart M d * aeval M q = aeval M q * nilpotentPart M d := by
    rw [hn, ← map_mul, ← map_mul, mul_comm]
  have hL : Om * L = L.transpose * Om := by
    have hh := polynomial_symmetrizer M Om ((X ^ 2 - C d) * q) hM
    simpa only [map_mul, ← hn] using hh
  have hJ := nilpotentPart_adjugate_at_root M d x hchi hx
  have hLJ : L * J = 0 := by
    change (nilpotentPart M d * aeval M q) * J = 0
    rw [hcomm, Matrix.mul_assoc, hJ.1, Matrix.mul_zero]
  have hJL : J * L = 0 := by
    change J * (nilpotentPart M d * aeval M q) = 0
    rw [← Matrix.mul_assoc, hJ.2, Matrix.zero_mul]
  have hJv : J *ᵥ (cyclicChange L s *ᵥ v) = J *ᵥ v := by
    simp [cyclicChange_apply, Matrix.mulVec_add, Matrix.mulVec_smul,
      Matrix.mulVec_mulVec, hJL]
  have hz : (Om *ᵥ (L *ᵥ v)) ⬝ᵥ (J *ᵥ v) = 0 := by
    rw [Matrix.mulVec_mulVec, hL, ← Matrix.mulVec_mulVec,
      dotProduct_comm, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose,
      dotProduct_comm, Matrix.mulVec_mulVec, hLJ, Matrix.zero_mulVec, dotProduct_zero]
  change (Div443.secularPolynomial M (cyclicChange L s *ᵥ v)
    (Om *ᵥ (cyclicChange L s *ᵥ v))).eval x = _
  simp only [Div443.eval_secularPolynomial]
  change (Om *ᵥ (cyclicChange L s *ᵥ v)) ⬝ᵥ (J *ᵥ (cyclicChange L s *ᵥ v)) = _
  rw [hJv, cyclicChange_apply, Matrix.mulVec_add, Matrix.mulVec_smul,
    add_dotProduct, smul_dotProduct, hz, smul_zero, add_zero]

/-- Every coefficient needed for the residual cubic is continuous in
the matrix entries. -/
public theorem continuous_charpoly_coeff_four (k : ℕ) (hk : k ≤ 4) :
    Continuous (fun F : Matrix (Fin 4) (Fin 4) ℝ => F.charpoly.coeff k) := by
  have hc (F : Matrix (Fin 4) (Fin 4) ℝ) :=
    Matrix.charpoly_coeff_eq_sum_minors F (4 - k) (by simp)
  simp only [Fintype.card_fin, Nat.sub_sub_self hk] at hc
  simp_rw [hc]
  fun_prop

/-- The continuous cubic coefficients of the actual residual. -/
public theorem continuousAt_residualPath_coeff
    (M A Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (hu : (Div443.realKrylov M u).det ≠ 0) (k : ℕ) (hk : k ≤ 4) :
    ContinuousAt (fun h => (residualPath M A Om u v h).charpoly.coeff k) 0 := by
  exact (continuous_charpoly_coeff_four k hk).continuousAt.comp
    (continuousAt_residualPath M A Om u v hu)

/-- A singular four-by-four matrix has the exact monic cubic quotient
used by the assembly lemma. -/
public theorem charpoly_div_X_cubic
    (T : Matrix (Fin 4) (Fin 4) ℝ) (hdet : T.det = 0) :
    T.charpoly / X = X ^ 3 + C (T.charpoly.coeff 3) * X ^ 2 +
      C (T.charpoly.coeff 2) * X + C (T.charpoly.coeff 1) := by
  have h0 : T.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hz : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by simp [Matrix.scalar]
    rw [hz, Matrix.det_neg, hdet, mul_zero]
  have hd : T.charpoly.natDegree = 4 := by simp
  have he := T.charpoly.as_sum_range_C_mul_X_pow
  rw [hd] at he
  have hl := T.charpoly_monic.coeff_natDegree
  rw [hd] at hl
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
    pow_zero, pow_one, mul_one, hl, C_1, one_mul, h0, C_0, zero_add] at he
  have hf : T.charpoly = X * (X ^ 3 + C (T.charpoly.coeff 3) * X ^ 2 +
      C (T.charpoly.coeff 2) * X + C (T.charpoly.coeff 1)) := by
    conv_lhs => rw [he]
    ring
  conv_lhs => rw [hf, mul_div_cancel_left₀ _ Polynomial.X_ne_zero]

/-- The global residual cubic identity does not require cyclicity at the
individual feedback value. -/
public theorem residualPath_charpoly_div_X
    (M A Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (hv : v ≠ 0) (h : ℝ) :
    (residualPath M A Om u v h).charpoly / X = X ^ 3 +
      C ((residualPath M A Om u v h).charpoly.coeff 3) * X ^ 2 +
      C ((residualPath M A Om u v h).charpoly.coeff 2) * X +
      C ((residualPath M A Om u v h).charpoly.coeff 1) := by
  exact charpoly_div_X_cubic _ (residualPath_det_eq_zero M A Om u v hv h)

/-- Alternating forms vanish on the diagonal, including for isotropic
vectors of an unrelated symmetric form. -/
public theorem skew_self_pairing_zero (K : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : K.transpose = -K) (v : Fin 4 → ℝ) : v ⬝ᵥ (K *ᵥ v) = 0 := by
  have hh : v ⬝ᵥ (K *ᵥ v) = -(v ⬝ᵥ (K *ᵥ v)) := by
    calc
      _ = (v ᵥ* K) ⬝ᵥ v := Matrix.dotProduct_mulVec v K v
      _ = _ := by
        rw [← Matrix.mulVec_transpose, hK, Matrix.neg_mulVec, neg_dotProduct,
          dotProduct_comm]
  linarith

set_option backward.isDefEq.respectTransparency false in
/-- The projected chart frame also has the transverse pairing required
by absorption. The functional needs only be nonzero on the kernel vector. -/
public theorem kernelChart_transverse_frame
    (p q r s t z y P Q R S T Z : ℝ) (ell : Fin 4 → ℝ)
    (hp : p ≠ 0) (hpf : p * z - q * t + r * s = 0)
    (hs : ell ⬝ᵥ kernelChart p q r s t 1 y ≠ 0)
    (hpol : Div443.pfaffian (skewCoordinates p q r s t z + skewCoordinates P Q R S T Z) -
      Div443.pfaffian (skewCoordinates p q r s t z) -
      Div443.pfaffian (skewCoordinates P Q R S T Z) ≠ 0) :
    let K := skewCoordinates p q r s t z
    let L := skewCoordinates P Q R S T Z
    let v := kernelChart p q r s t 1 y
    ∃ k a b : Fin 4 → ℝ,
      K *ᵥ k = 0 ∧ ell ⬝ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) = 1 ∧
      a ⬝ᵥ (K *ᵥ b) ≠ 0 ∧ k ⬝ᵥ (L *ᵥ v) ≠ 0 := by
  let K := skewCoordinates p q r s t z
  let L := skewCoordinates P Q R S T Z
  let v := kernelChart p q r s t 1 y
  let k0 := kernelChart p q r s t 0 1
  let a0 : Fin 4 → ℝ := ![1,0,0,0]
  let b0 : Fin 4 → ℝ := ![0,1,0,0]
  have hv : K *ᵥ v = 0 := kernelChart_apply p q r s t z 1 y hp hpf
  have hk : K *ᵥ k0 = 0 := kernelChart_apply p q r s t z 0 1 hp hpf
  have hK : K.transpose = -K := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [K, skewCoordinates]
  have hL : L.transpose = -L := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [L, skewCoordinates]
  refine ⟨projectToHyperplane ell v k0, projectToHyperplane ell v a0,
    projectToHyperplane ell v b0, projectToHyperplane_kernel K ell v k0 hv hk,
    projectToHyperplane_pairing ell v k0 hs, projectToHyperplane_pairing ell v a0 hs,
    projectToHyperplane_pairing ell v b0 hs, ?_, ?_, ?_⟩
  · rw [projected_frame_det]
    exact kernelChart_frame_det p q r s t y
  · rw [projected_skew_pairing K ell v a0 b0 hK hv]
    simpa [a0, b0, K, skewCoordinates, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hp
  · have hz := skew_self_pairing_zero L hL v
    change projectToHyperplane ell v k0 ⬝ᵥ (L *ᵥ v) ≠ 0
    simp only [projectToHyperplane, sub_dotProduct, smul_dotProduct, hz,
      smul_zero, sub_zero]
    rw [show k0 ⬝ᵥ (L *ᵥ v) = _ from
      kernelChart_polarization p q r s t z y P Q R S T Z hp hpf]
    exact div_ne_zero (neg_ne_zero.mpr hpol) hp

end Maxrank444.Real.DoubleJordan
