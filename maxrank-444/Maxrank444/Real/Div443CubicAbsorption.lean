module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Maxrank444.UpperBound.MaxRank443
import Mathlib.FieldTheory.IsRealClosed.Real
import Mathlib.Tactic

/-!
# The real cubic and the seven-term count

Every real three-dimensional operator admits a scalar shift of rank at most two.
An explicit real diagonalization and an absorption residual of rank at most two
then give the count `4 + 1 + 2 = 7`. Existence of those absorption data for an
arbitrary division triple is not asserted by this module.
-/

@[expose] public section

namespace Maxrank444.Real.Div443

open Matrix

/-- The real cubic step requires no splitting or simplicity of its roots. -/
theorem real_three_operator_shift_rank_le_two (T : Matrix (Fin 3) (Fin 3) ℝ) :
    ∃ τ : ℝ, (T - τ • 1).rank ≤ 2 := by
  obtain ⟨τ, hτ⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree
    (f := T.charpoly) (by simpa using (show Odd 3 from ⟨1, by norm_num⟩))
  have hsc : Matrix.scalar (Fin 3) τ = τ • (1 : Matrix (Fin 3) (Fin 3) ℝ) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
  have hd : (τ • (1 : Matrix (Fin 3) (Fin 3) ℝ) - T).det = 0 := by
    simpa only [Polynomial.IsRoot, Matrix.eval_charpoly, hsc] using hτ
  have hd' : (T - τ • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det = 0 := by
    have hh : T - τ • (1 : Matrix (Fin 3) (Fin 3) ℝ) =
        -(τ • (1 : Matrix (Fin 3) (Fin 3) ℝ) - T) := by abel
    rw [hh, Matrix.det_neg, hd, mul_zero]
  exact ⟨τ, matrix_rank_le_of_det_eq_zero _ hd'⟩

/-- Passing a rank-two residual through inclusion, projection and coordinate
changes cannot increase its ordinary matrix rank. -/
theorem residual_transport_rank_le_two
    (U : Matrix (Fin 4) (Fin 3) ℝ) (V : Matrix (Fin 3) (Fin 4) ℝ)
    (J : Matrix (Fin 4) (Fin 4) ℝ) (C : Matrix (Fin 3) (Fin 3) ℝ)
    (hC : C.rank ≤ 2) : (J * (U*C*V)).rank ≤ 2 := by
  calc
    (J * (U*C*V)).rank ≤ (U*C*V).rank := Matrix.rank_mul_le_right _ _
    _ ≤ (U*C).rank := Matrix.rank_mul_le_left _ _
    _ ≤ C.rank := Matrix.rank_mul_le_right _ _
    _ ≤ 2 := hC

/-- The cubic shift supplies the residual rank bound after arbitrary transport. -/
theorem cubic_residual_rank_le_two
    (U : Matrix (Fin 4) (Fin 3) ℝ) (V : Matrix (Fin 3) (Fin 4) ℝ)
    (J : Matrix (Fin 4) (Fin 4) ℝ) (C : Matrix (Fin 3) (Fin 3) ℝ) :
    ∃ τ : ℝ, (J * (U*(C - τ • 1)*V)).rank ≤ 2 := by
  obtain ⟨τ, hτ⟩ := real_three_operator_shift_rank_le_two C
  exact ⟨τ, residual_transport_rank_le_two U V J _ hτ⟩

/-- A tuple diagonal in one supplied real basis has a four-term decomposition. -/
theorem simultaneous_diagonal_rank_le_four {p : ℕ}
    (S V : Matrix (Fin 4) (Fin 4) ℝ) (d : Fin p → Fin 4 → ℝ) :
    HasRankLe (fun k => S * diagonal (d k) * V) 4 :=
  hasRankLe_mul_right V (hasRankLe_mul_left S (hasRankLe_of_diag d))

/-- The exact single-slice absorption count. The two identities specify the
output required from the still-unproved split perturbation construction. -/
theorem hasRankLe_seven_of_absorption_data
    (A B S V : Matrix (Fin 4) (Fin 4) ℝ) (a d : Fin 4 → ℝ)
    (u v : Fin 4 → ℝ) (τ : ℝ) (R : Matrix (Fin 4) (Fin 4) ℝ)
    (hSV : S*V = 1)
    (hA : A = S * diagonal a * V + vecMulVec u v)
    (hB : B = S * diagonal d * V - τ • vecMulVec u v + R)
    (hR : R.rank ≤ 2) : HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  have hdiag := simultaneous_diagonal_rank_le_four S V
    (![fun _ => 1, a, d] : Fin 3 → Fin 4 → ℝ)
  have hone := hasRankLe_rankOne u v (![0, 1, -τ] : Fin 3 → ℝ)
  have htwo : HasRankLe (fun k : Fin 3 => (![0, 0, 1] : Fin 3 → ℝ) k • R) 2 :=
    hasRankLe_mono (hasRankLe_matrix_smul R _) hR
  have hh := hasRankLe_add (hasRankLe_add hdiag hone) htwo
  convert hh using 1
  ext k i j
  fin_cases k <;> simp [hSV, hA, hB, rankOne, vecMulVec, sub_eq_add_neg]
  ring

/-- General residual expansion, before inserting any cubic root. -/
theorem residual_expansion {R : Type*} [Ring R] (L B C t Q : R) :
    L*(B-C-t*(1-Q)) = L*B-L*C-L*t+L*t*Q := by
  noncomm_ring

/-- The matrix identity behind `B = D - τ uu* + R`. No commutation between
`B` and the Krylov operators is required. -/
theorem absorption_residual_identity
    (J K B X Q : Matrix (Fin 4) (Fin 4) ℝ) (τ : ℝ)
    (hJK : J*K = 1) :
    J*(K*B-X-τ • (1-Q)) = B - J*X - τ • J + τ • (J*Q) := by
  simp only [mul_sub, Matrix.mul_smul, smul_sub, mul_one, ← mul_assoc, hJK, one_mul]
  abel

/-- Reconstruction in the orientation used by the absorption argument. -/
theorem absorption_reconstruction
    (J K B X Q E : Matrix (Fin 4) (Fin 4) ℝ) (τ : ℝ)
    (hJK : J*K = 1) (hJQ : J*Q = E) :
    B = (J*X + τ • J) - τ • E + J*(K*B-X-τ • (1-Q)) := by
  simp only [mul_sub, Matrix.mul_smul, smul_sub, mul_one, ← mul_assoc, hJK,
    one_mul, hJQ]
  abel

/-- An operator commuting with a diagonal operator with distinct entries is
diagonal. This is the real spectral-projector input to absorption. -/
theorem diagonal_of_commute_distinct
    (C : Matrix (Fin 4) (Fin 4) ℝ) (d : Fin 4 → ℝ)
    (hd : Function.Injective d) (hC : C * diagonal d = diagonal d * C) :
    C = diagonal (fun i => C i i) := by
  ext i j
  by_cases hij : i = j
  · subst j
    simp
  · have hentry := congrFun (congrFun hC i) j
    simp only [Matrix.mul_diagonal, Matrix.diagonal_mul] at hentry
    have hne : d j - d i ≠ 0 := sub_ne_zero.mpr (fun hh => hij (hd hh).symm)
    have hz : C i j * (d j - d i) = 0 := by nlinarith [hentry]
    have hc : C i j = 0 := (mul_eq_zero.mp hz).resolve_right hne
    simp [hij, hc]

/-- A supplied basis transports the preceding centralizer computation. -/
theorem spectral_centralizer_reconstruction
    (C S V : Matrix (Fin 4) (Fin 4) ℝ) (d : Fin 4 → ℝ)
    (hd : Function.Injective d) (hSV : S*V = 1)
    (hcomm : (V*C*S)*diagonal d = diagonal d*(V*C*S)) :
    ∃ c : Fin 4 → ℝ, C = S*diagonal c*V := by
  refine ⟨fun i => (V*C*S) i i, ?_⟩
  rw [← diagonal_of_commute_distinct (V*C*S) d hd hcomm]
  calc
    C = (S*V)*C*(S*V) := by rw [hSV]; simp
    _ = S*(V*C*S)*V := by simp only [Matrix.mul_assoc]

/-- Constructing a transported cubic residual for every real shift suffices
for the entire seven-term absorption count. -/
theorem hasRankLe_seven_of_cubic_absorption_data
    (A B S V J : Matrix (Fin 4) (Fin 4) ℝ)
    (U : Matrix (Fin 4) (Fin 3) ℝ) (W : Matrix (Fin 3) (Fin 4) ℝ)
    (C : Matrix (Fin 3) (Fin 3) ℝ) (a : Fin 4 → ℝ)
    (d : ℝ → Fin 4 → ℝ) (u v : Fin 4 → ℝ)
    (hSV : S*V = 1)
    (hA : A = S*diagonal a*V + vecMulVec u v)
    (hB : ∀ τ : ℝ, B = S*diagonal (d τ)*V - τ • vecMulVec u v +
      J*(U*(C - τ • 1)*W)) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  obtain ⟨τ, hτ⟩ := cubic_residual_rank_le_two U W J C
  exact hasRankLe_seven_of_absorption_data A B S V a (d τ) u v τ
    (J*(U*(C - τ • 1)*W)) hSV hA (hB τ) hτ

/-- The residual operator kills the selected kernel vector. -/
theorem residual_kills_vector (K B X : Matrix (Fin 4) (Fin 4) ℝ)
    (x : Fin 4 → ℝ) (h : K *ᵥ (B *ᵥ x) = X *ᵥ x) :
    (K*B-X) *ᵥ x = 0 := by
  rw [Matrix.sub_mulVec, ← Matrix.mulVec_mulVec, h, sub_self]

/-- The residual image lies in a supplied hyperplane. -/
theorem residual_annihilating_row (K B X : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) (h : (v ᵥ* K) ᵥ* B = v ᵥ* X) :
    v ᵥ* (K*B-X) = 0 := by
  rw [Matrix.vecMul_sub, ← Matrix.vecMul_vecMul, h, sub_self]

/-- Subtracting the normalized rank-one projection kills the same vector. -/
theorem projection_kills_vector (x v : Fin 4 → ℝ)
    (h : dotProduct v x = 1) :
    (1 - vecMulVec x v) *ᵥ x = 0 := by
  rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.vecMulVec_mulVec, h]
  simp

/-- Every vector has an explicit component in the hyperplane `ker v`. -/
theorem hyperplane_component (x v y : Fin 4 → ℝ) (h : dotProduct v x = 1) :
    dotProduct v (y - dotProduct v y • x) = 0 := by
  rw [dotProduct_sub, dotProduct_smul, h, smul_eq_mul, mul_one, sub_self]

/-- Normalization gives a unique direct-sum coefficient along `x`. -/
theorem hyperplane_direct_sum_unique (x v : Fin 4 → ℝ)
    (h : dotProduct v x = 1) (a : ℝ) (y : Fin 4 → ℝ)
    (hy : dotProduct v y = 0) (heq : a • x + y = 0) : a = 0 ∧ y = 0 := by
  have hh := congrArg (dotProduct v) heq
  have ha : a = 0 := by
    simpa only [dotProduct_add, dotProduct_smul, h, hy, dotProduct_zero,
      smul_eq_mul, mul_one, add_zero] using hh
  exact ⟨ha, by simpa only [ha, zero_smul, zero_add] using heq⟩

/-- The complementary projection has image in the normalized hyperplane. -/
theorem projection_annihilating_row (x v : Fin 4 → ℝ)
    (h : dotProduct v x = 1) : v ᵥ* (1 - vecMulVec x v) = 0 := by
  rw [Matrix.vecMul_sub, Matrix.vecMul_one, Matrix.vecMul_vecMulVec, h]
  simp


end Maxrank444.Real.Div443
