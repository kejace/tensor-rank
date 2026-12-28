module

public import Maxrank444.Real.DefectiveDivisionRank8
public import Maxrank444.Real.Div443Final
import Mathlib.Tactic

/-!
# Defective-family collision and split-spectrum certificates

The collision curve below is R9 §5.1. Its characteristic polynomial has a
quadruple real root, rather than four distinct roots. Arbitrary prescribed
real spectra are also realized, without asserting proximity to this curve.

The residual coefficient identity and the four-slice absorption existence
step of R9 §5.3 are not proved here.
In particular this file does not assert the unconditional family rank bound.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

/-- Positive-root pencil member from R9 §4. -/
def defectiveA (eps c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  defectiveAlpha c d • defectiveB c d + defectiveC eps c d

/-- The collision-curve generator `(M - λ I)² v`. -/
def defectiveU (l : ℝ) : Fin 4 → ℝ :=
  (defectiveM - l • 1)^2 *ᵥ defectiveV

/-- Symmetric feedback in the exact scaling of R9 (5.1). -/
def defectiveF (l : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  defectiveM - vecMulVec (defectiveU l) (defectiveU l ᵥ* defectiveOmega)

public theorem defectiveU_coordinates (l : ℝ) :
    defectiveU l = ![-3/2-l^2/2, -l, 2*l, l^2-1] := by
  ext i
  fin_cases i <;>
    norm_num [defectiveU, defectiveM, defectiveV, pow_two, Matrix.mulVec,
      Matrix.mul_apply, dotProduct, Fin.sum_univ_four, Matrix.one_apply] <;> ring

public theorem defectiveV_krylov_det :
    (Div443.realKrylov defectiveM defectiveV).det = 4 := by
  norm_num [Div443.realKrylov, defectiveM, defectiveV, pow_succ,
    Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]

public theorem defectiveM_charpoly :
    defectiveM.charpoly = (X^2 + 1)^2 := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he (t : ℝ) : defectiveM.charpoly.eval t = ((X^2+1)^2 : ℝ[X]).eval t := by
    rw [Matrix.eval_charpoly]
    norm_num [defectiveM, Matrix.scalar_apply, Matrix.det_succ_row_zero,
      Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    ring
  simpa only [he, Set.ofPred_true] using (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

public theorem defectiveM_no_real_roots (t : ℝ) :
    defectiveM.charpoly.eval t ≠ 0 := by
  rw [defectiveM_charpoly]
  simp only [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_X,
    Polynomial.eval_one]
  positivity

public theorem defectiveF_selfAdjoint (l : ℝ) :
    defectiveOmega * defectiveF l = (defectiveF l)ᵀ * defectiveOmega :=
  Div443.feedback_selfAdjoint defectiveM defectiveOmega (defectiveU l)
    defectiveOmega_isSymm defectiveOmega_symmetrizes

/-- The collision spectrum is exactly quadruple. -/
public theorem defectiveF_charpoly (l : ℝ) :
    (defectiveF l).charpoly = (X - C l)^4 := by
  have hc : defectiveM.charpoly = X^4 + 2 * X^2 + 1 := by
    rw [defectiveM_charpoly]
    ring
  apply Polynomial.funext
  intro t
  rw [defectiveF, Div443.charpoly_sub_vecMulVec defectiveM defectiveM_no_real_roots,
    Div443.secularPolynomial_eq_moments defectiveM defectiveM_no_real_roots]
  simp only [hc, Polynomial.coeff_add, Polynomial.coeff_ofNat_mul,
    Polynomial.coeff_X_pow, Polynomial.coeff_one]
  norm_num [Div443.secularMoment, defectiveU_coordinates,
    defectiveM, defectiveOmega, pow_succ, Matrix.mulVec, Matrix.vecMul,
    dotProduct, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
    Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_sub, Polynomial.eval_C, Polynomial.eval_X]
  ring

/-- Rank-one feedback changes a Krylov basis by a unit upper triangular matrix. -/
private theorem feedback_krylov_det (M : Matrix (Fin 4) (Fin 4) ℝ)
    (u h : Fin 4 → ℝ) :
    (Div443.realKrylov (M - vecMulVec u h) u).det =
      (Div443.realKrylov M u).det := by
  let q₀ := h ⬝ᵥ u
  let q₁ := h ⬝ᵥ (M *ᵥ u)
  let q₂ := h ⬝ᵥ (M *ᵥ (M *ᵥ u))
  let Q : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, -q₀, q₀^2-q₁, -q₀^3+2*q₀*q₁-q₂;
       0, 1, -q₀, q₀^2-q₁; 0, 0, 1, -q₀; 0, 0, 0, 1]
  have hf : Div443.realKrylov (M - vecMulVec u h) u =
      Div443.realKrylov M u * Q := by
    ext i j
    fin_cases j <;>
      simp [Div443.realKrylov, Q, Matrix.mul_apply, Fin.sum_univ_four,
        pow_succ', ← Matrix.mulVec_mulVec, Matrix.sub_mulVec,
        Matrix.vecMulVec_mulVec, Matrix.mulVec_sub, Matrix.mulVec_smul,
        q₀, q₁, q₂] <;> ring
  have hQ : Q.det = 1 := by
    norm_num [Q, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
  rw [hf, Matrix.det_mul, hQ, mul_one]

/-- The collision feedback remains cyclic, including at the quadruple root. -/
public theorem defectiveF_krylov_det (l : ℝ) :
    (Div443.realKrylov (defectiveF l) (defectiveU l)).det =
      4*(1+l^2)^4 := by
  rw [defectiveF, feedback_krylov_det]
  let P : Matrix (Fin 4) (Fin 4) ℝ := (defectiveM - l • 1)^2
  have hcomm : P*defectiveM = defectiveM*P := by
    dsimp [P]
    simp only [pow_two, Matrix.sub_mul, Matrix.mul_sub,
      Matrix.mul_smul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_one,
      Matrix.mul_assoc]
  have hi := Div443.realKrylov_intertwine defectiveM P defectiveV hcomm
  have hu : defectiveU l = P *ᵥ defectiveV := rfl
  rw [hu, ← hi, Matrix.det_mul, defectiveV_krylov_det]
  have hd : (defectiveM - l • (1 : Matrix (Fin 4) (Fin 4) ℝ)).det = (1+l^2)^2 := by
    norm_num [defectiveM, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.one_apply, Matrix.submatrix, Fin.succAbove]
    ring
  rw [show P.det = (1+l^2)^4 by dsimp only [P]; rw [Matrix.det_pow, hd]; ring]
  ring

public theorem defectiveF_cyclic (l : ℝ) :
    (Div443.realKrylov (defectiveF l) (defectiveU l)).det ≠ 0 := by
  rw [defectiveF_krylov_det]
  positivity

/-- The selected Pfaffian root is positive and simple. -/
public theorem defectiveA_pfaffian_data (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    0 < defectiveAlpha c d ∧
    Div443.pfaffian (defectiveSkew (defectiveA eps c d)) = 0 ∧
    2 * defectiveAlpha c d + 4*d ≠ 0 := by
  obtain ⟨ha, hroot, hs⟩ := defectiveAlpha_spec c d (by linarith)
  refine ⟨ha, ?_, hs⟩
  have hp := defective_pfaffian eps c d (defectiveAlpha c d) 1 heps
  simpa [defectiveA, hroot] using hp

/-- The two displayed columns are genuine skew-kernel vectors. -/
public theorem defectiveA_kernel (eps c d : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    defectiveSkew (defectiveA eps c d) *
      defectiveKernel eps (defectiveAlpha c d) = 0 :=
  defective_kernel_identity eps (defectiveAlpha c d) c d heps
    (defectiveAlpha_spec c d (by linarith)).2.1

/-- Kernel coordinates are recovered from the bottom two entries. -/
public theorem defectiveKernel_injective (eps a : ℝ) :
    Function.Injective (fun x : Fin 2 → ℝ => defectiveKernel eps a *ᵥ x) := by
  intro x y h
  have h2 := congrFun h 2
  have h3 := congrFun h 3
  ext i
  fin_cases i
  · simpa [defectiveKernel, Matrix.mulVec, dotProduct, Fin.sum_univ_two] using h2
  · simpa [defectiveKernel, Matrix.mulVec, dotProduct, Fin.sum_univ_two] using h3

/-- Cyclicity of the defective slice is witnessed by the normalized vector. -/
public theorem defectiveV_cyclic :
    LinearIndependent ℝ ![defectiveV, defectiveM *ᵥ defectiveV,
      (defectiveM^2) *ᵥ defectiveV, (defectiveM^3) *ᵥ defectiveV] := by
  have h := Matrix.linearIndependent_cols_of_det_ne_zero
    (show (Div443.realKrylov defectiveM defectiveV).det ≠ 0 by
      rw [defectiveV_krylov_det]; norm_num)
  convert h using 1
  ext j i
  fin_cases j <;> simp [Matrix.col, Div443.realKrylov]

/-- All prescribed real spectra, including simple spectra, are attainable.
This existence result does not prescribe proximity to a collision point. -/
public theorem defective_prescribed_real_roots (roots : Fin 4 → ℝ) :
    ∃ u : Fin 4 → ℝ,
      (defectiveM - vecMulVec u (u ᵥ* defectiveOmega)).charpoly =
        ∏ i : Fin 4, (X-C (roots i)) :=
  Div443.exists_feedback_prescribed_real_roots defectiveM defectiveOmega
    defectiveV defectiveV_cyclic defectiveOmega_symmetrizes
    (by rw [defectiveOmega_det]; norm_num) defectiveM_no_real_roots roots

/-- Simple prescribed roots supply an actual real eigenbasis. -/
public theorem defective_split_eigenbasis (roots : Fin 4 → ℝ)
    (hr : Function.Injective roots) :
    ∃ (u : Fin 4 → ℝ) (S V : Matrix (Fin 4) (Fin 4) ℝ),
      S*V = 1 ∧ defectiveM = S*diagonal roots*V +
        vecMulVec u (u ᵥ* defectiveOmega) := by
  obtain ⟨u, hu⟩ := defective_prescribed_real_roots roots
  have he (i : Fin 4) :
      (defectiveM - vecMulVec u (u ᵥ* defectiveOmega)).charpoly.eval (roots i) = 0 := by
    rw [hu, Polynomial.eval_prod]
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    simp
  obtain ⟨S, V, hSV, hd⟩ := Div443.diagonalization_of_four_roots _ roots hr he
  exact ⟨u, S, V, hSV, by rw [← hd]; abel⟩

/-- The first two slices have the five real terms used by the 5+3 chart. -/
public theorem defective_identity_pair_hasRankLe_five :
    HasRankLe (![1, defectiveM] : Tensor3 ℝ 4 4 2) 5 := by
  let roots : Fin 4 → ℝ := fun i => (i.val : ℝ)
  have hr : Function.Injective roots := by
    intro i j h
    dsimp [roots] at h
    exact Fin.ext (by exact_mod_cast h)
  obtain ⟨u, S, V, hSV, hM⟩ := defective_split_eigenbasis roots hr
  have hd := Div443.simultaneous_diagonal_rank_le_four S V
    (![fun _ => 1, roots] : Fin 2 → Fin 4 → ℝ)
  have ho := hasRankLe_rankOne u (u ᵥ* defectiveOmega) (![0, 1] : Fin 2 → ℝ)
  have hh := hasRankLe_add hd ho
  convert hh using 1
  ext k i j
  fin_cases k <;> simp [hSV, hM, rankOne, vecMulVec]

/-- The collision-kernel vector in R9 §5.1, for arbitrary feedback direction. -/
def defectiveX (eps a : ℝ) (u : Fin 4 → ℝ) : Fin 4 → ℝ :=
  let K := defectiveKernel eps a
  let h := u ᵥ* defectiveOmega
  (h ⬝ᵥ (K *ᵥ ![0, 1])) • (K *ᵥ ![1, 0]) -
    (h ⬝ᵥ (K *ᵥ ![1, 0])) • (K *ᵥ ![0, 1])

public theorem defectiveX_pairing (eps a : ℝ) (u : Fin 4 → ℝ) :
    (u ᵥ* defectiveOmega) ⬝ᵥ defectiveX eps a u = 0 := by
  simp only [defectiveX, dotProduct_sub, dotProduct_smul, smul_eq_mul]
  ring

public theorem defectiveX_kernel (eps c d : ℝ) (u : Fin 4 → ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    defectiveSkew (defectiveA eps c d) *ᵥ
      defectiveX eps (defectiveAlpha c d) u = 0 := by
  have h := defectiveA_kernel eps c d heps hc
  have hk (y : Fin 2 → ℝ) :
      defectiveSkew (defectiveA eps c d) *ᵥ
        (defectiveKernel eps (defectiveAlpha c d) *ᵥ y) = 0 := by
    rw [Matrix.mulVec_mulVec, h, Matrix.zero_mulVec]
  simp only [defectiveX, Matrix.mulVec_sub, Matrix.mulVec_smul, hk,
    smul_zero, sub_self]

/-- Krylov residual appearing in the sign computation of R9 §5.2. -/
def defectiveResidual (eps c d : ℝ) (u : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  let F := defectiveM - vecMulVec u (u ᵥ* defectiveOmega)
  let x := defectiveX eps (defectiveAlpha c d) u
  Div443.krylovOperator F u x * defectiveA eps c d -
    Div443.krylovOperator F u (defectiveA eps c d *ᵥ x)

/-- Exact flag identities; cyclicity is an explicit premise. -/
public theorem defectiveResidual_flag (eps c d : ℝ) (u : Fin 4 → ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ))
    (hu : (Div443.realKrylov
      (defectiveM - vecMulVec u (u ᵥ* defectiveOmega)) u).det ≠ 0) :
    defectiveResidual eps c d u *ᵥ defectiveX eps (defectiveAlpha c d) u = 0 ∧
      (u ᵥ* defectiveOmega) ᵥ* defectiveResidual eps c d u = 0 :=
  Div443.krylov_residual_properties _ defectiveOmega (defectiveA eps c d) u
    (defectiveX eps (defectiveAlpha c d) u) hu defectiveOmega_isSymm.eq
    (Div443.feedback_selfAdjoint defectiveM defectiveOmega u
      defectiveOmega_isSymm defectiveOmega_symmetrizes)
    (defectiveX_kernel eps c d u heps hc)

/-- The flag identities hold unconditionally along the collision curve. -/
public theorem defectiveCollisionResidual_flag (eps c d l : ℝ)
    (heps : eps = 1 ∨ eps = -1) (hc : c < -(1/4 : ℝ)) :
    defectiveResidual eps c d (defectiveU l) *ᵥ
      defectiveX eps (defectiveAlpha c d) (defectiveU l) = 0 ∧
    (defectiveU l ᵥ* defectiveOmega) ᵥ*
      defectiveResidual eps c d (defectiveU l) = 0 :=
  defectiveResidual_flag eps c d (defectiveU l) heps hc (defectiveF_cyclic l)

/-- The strict sign certificate specialized to the positive Pfaffian branch.
Its identification with the residual's degree-eight coefficient remains needed. -/
public theorem defective_selected_sign (c d : ℝ) (hc : c < -(1/4 : ℝ)) :
    -((defectiveAlpha c d + 1)^4 / (16384 * defectiveAlpha c d^2)) *
      defectiveE (defectiveAlpha c d) (-4*c) < 0 :=
  defective_sign_certificate _ _ (defectiveAlpha_spec c d (by linarith)).1

/-- Negative quadratic constant term supplies two real roots of opposite sign. -/
public theorem negative_eta_real_roots (tau eta : ℝ) (he : eta < 0) :
    ∃ r s : ℝ, r < 0 ∧ 0 < s ∧ r ≠ s ∧
      ∀ z : ℝ, z^2 - tau*z + eta = (z-r)*(z-s) := by
  have hp : 0 < tau^2 - 4*eta := by nlinarith [sq_nonneg tau]
  have hs := Real.sq_sqrt hp.le
  have hn := Real.sqrt_nonneg (tau^2 - 4*eta)
  have ht : tau < Real.sqrt (tau^2 - 4*eta) := by nlinarith
  have ht' : -tau < Real.sqrt (tau^2 - 4*eta) := by nlinarith
  refine ⟨(tau-Real.sqrt (tau^2-4*eta))/2,
    (tau+Real.sqrt (tau^2-4*eta))/2, by linarith, by linarith, by linarith, ?_⟩
  intro z
  nlinarith

/-- Assembly of the four diagonal terms, one shared feedback term and three
joint residual terms. The joint residual premise must cover both last slices. -/
public theorem defective_hasRankLe_eight_of_joint_absorption_data
    (eps c d : ℝ) (S V : Matrix (Fin 4) (Fin 4) ℝ)
    (a b f : Fin 4 → ℝ) (u v : Fin 4 → ℝ) (beta gamma : ℝ)
    (R₀ R₁ : Matrix (Fin 4) (Fin 4) ℝ)
    (hSV : S*V = 1)
    (hM : defectiveM = S*diagonal a*V + vecMulVec u v)
    (hB : defectiveB c d = S*diagonal b*V + beta • vecMulVec u v + R₀)
    (hC : defectiveC eps c d = S*diagonal f*V + gamma • vecMulVec u v + R₁)
    (hR : HasRankLe (![0, 0, R₀, R₁] : Tensor3 ℝ 4 4 4) 3) :
    HasRankLe (defectiveTensor eps c d) 8 := by
  have hd := Div443.simultaneous_diagonal_rank_le_four S V
    (![fun _ => 1, a, b, f] : Fin 4 → Fin 4 → ℝ)
  have ho := hasRankLe_rankOne u v (![0, 1, beta, gamma] : Fin 4 → ℝ)
  have hh := hasRankLe_add (hasRankLe_add hd ho) hR
  convert hh using 1
  ext k i j
  fin_cases k <;>
    simp [defectiveTensor, hSV, hM, hB, hC, rankOne, vecMulVec,
      smul_eq_mul]
  all_goals ring



end Maxrank444.Real
