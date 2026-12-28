module

public import Maxrank444.Real.LorentzAbsorptionTheoremASealed
public import Maxrank444.Real.SymmetricAndAxisSkewOvaloidsRank8

@[expose] public section
noncomputable section
namespace Maxrank444.Real.AxisOvaloid
open Matrix
open scoped BigOperators

private theorem hyperplane_negative (A B C D H I : ℝ)
    (hA : A < 0) (h03 : 0 < A*D-B^2)
    (h12 : H*C-I^2 < 0) (hE : 0 < A+4*C)
    (x : Vec) (hx : x ≠ 0)
    (ho : A*x 0+B*x 3+2*I*x 1+2*C*x 2 = 0) :
    A*x 0^2+2*B*x 0*x 3+D*x 3^2+
      H*x 1^2+2*I*x 1*x 2+C*x 2^2 < 0 := by
  have hC : 0 < C := by linarith
  have hcoef : 0 < 4*A*(H*C-I^2) := by
    exact mul_pos_of_neg_of_neg (by linarith) h12
  have hid :
      4*A*C*(A*x 0^2+2*B*x 0*x 3+D*x 3^2+
        H*x 1^2+2*I*x 1*x 2+C*x 2^2) =
      (A+4*C)*(A*x 0+B*x 3)^2 +
        4*C*(A*D-B^2)*x 3^2 + 4*A*(H*C-I^2)*x 1^2 := by
    have hh : A*(A*x 0+B*x 3+2*I*x 1+2*C*x 2)*
        (2*C*x 2+2*I*x 1-A*x 0-B*x 3) = 0 := by rw [ho]; ring
    nlinarith only [hh]
  have hn₀ : 0 ≤ (A+4*C)*(A*x 0+B*x 3)^2 := by positivity
  have hn₃ : 0 ≤ 4*C*(A*D-B^2)*x 3^2 := by positivity
  have hn₁ : 0 ≤ 4*A*(H*C-I^2)*x 1^2 := mul_nonneg hcoef.le (sq_nonneg _)
  have hp : 0 < (A+4*C)*(A*x 0+B*x 3)^2 +
        4*C*(A*D-B^2)*x 3^2 + 4*A*(H*C-I^2)*x 1^2 := by
    by_cases h1 : x 1 = 0
    · by_cases h3 : x 3 = 0
      · have hy : A*x 0+B*x 3 ≠ 0 := by
          intro hy
          have h0 : x 0 = 0 := by
            apply (mul_eq_zero.mp (by simpa [h3] using hy)).resolve_left hA.ne
          have h2 : x 2 = 0 := by
            apply (mul_eq_zero.mp (by simpa [h0, h1, h3] using ho)).resolve_left
            positivity
          apply hx
          ext i
          fin_cases i <;> assumption
        have := mul_pos hE (sq_pos_of_ne_zero hy)
        linarith
      · have : 0 < 4*C*(A*D-B^2)*x 3^2 := by positivity
        linarith
    · have := mul_pos hcoef (sq_pos_of_ne_zero h1)
      linarith
  rw [← hid] at hp
  rcases mul_pos_iff.mp hp with h | h
  · have : 4*A*C < 0 := mul_neg_of_neg_of_pos (by linarith) hC
    linarith [h.1]
  · exact h.2

/-- The two block tests and the positive energy give the required Lorentz
hyperplane inequality without a separate inertia theorem. -/
public theorem shift_lorentz_direction (a b c d t β μ : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hh : 0 < β+c*(μ-t)) (hm : a*d < (μ-t)^2)
    (hβ : β^2 < a*c^2*d) (he : 0 < energy a c t β μ) :
    Lorentz.LorentzDirection (shift a b c d t β μ) s := by
  have h03 := block03_negative_tests a b c d t β μ ha hh hm hβ
  have h12 := block12_det_negative a b c d t β μ ha hb hc
  refine ⟨?_, ?_, ?_⟩
  · rw [shift_entries]
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · simpa only [Lorentz.pairing, energy_identity] using he
  · intro x ho hx
    have hE : 0 < shift a b c d t β μ 0 0 + 4*shift a b c d t β μ 2 2 := by
      convert he using 1; simp [shift_entries, energy]; ring
    have hort : shift a b c d t β μ 0 0*x 0+
        shift a b c d t β μ 0 3*x 3+2*shift a b c d t β μ 1 2*x 1+
        2*shift a b c d t β μ 2 2*x 2 = 0 := by
      simpa [Lorentz.pairing, shift_entries, s, Matrix.mulVec,
        dotProduct, Fin.sum_univ_four, mul_add, add_mul, mul_assoc, add_assoc] using ho
    have hn := hyperplane_negative _ _ _ _ _ _ h03.1 h03.2 h12 hE x hx hort
    convert hn using 1
    simp [Lorentz.pairing, shift_entries, Matrix.mulVec, dotProduct,
        Fin.sum_univ_four]
    ring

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

private theorem krylov_matrix_smul (M : Mat) (x : Vec) (e : ℝ) :
    (Div443.realKrylov (e • M) x).det = e^6 * (Div443.realKrylov M x).det := by
  have hh : Div443.realKrylov (e • M) x =
      Div443.realKrylov M x * diagonal ![1,e,e^2,e^3] := by
    ext i j
    fin_cases j <;>
      simp [Div443.realKrylov, Matrix.mul_diagonal, pow_succ,
        Matrix.smul_mulVec, smul_smul] <;> ring
  rw [hh, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four]
  change _ * (1*e*e^2*e^3) = _
  ring

set_option maxHeartbeats 2000000 in
/-- Cleared cyclicity determinant for the unnormalized feedback direction. -/
public theorem cleared_krylov_direction_det (a b c d t β μ : ℝ) :
    (Div443.realKrylov (clearedFeedback a b c d t β μ)
      (direction a b c d t μ)).det =
    -4*a*c*(energy a c t β μ)^6 *
      ((μ-t)^2-a*d)*(b*c+(μ+t)^2)*g2 a b c d t := by
  rw [clearedFeedback, feedback_krylov_det, krylov_matrix_smul]
  have hh : (Div443.realKrylov (pencil a b c d t) (direction a b c d t μ)).det =
      -4*a*c*((μ-t)^2-a*d)*(b*c+(μ+t)^2)*g2 a b c d t := by
    rw [pencil_entries]
    simp [Div443.realKrylov, direction, pencil_entries, s, g2,
      Matrix.det_succ_row_zero, Matrix.submatrix,
      Fin.succAbove, Fin.sum_univ_succ, pow_succ,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.one_apply]
    ring
  rw [hh]
  ring

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 8192 in
private theorem feedback_axis_krylov (a b c d t e : ℝ) (h l : Vec) :
    (Div443.realKrylov
      (e • (!![t,0,0,-d; 0,-t,-c,0; 0,b,-t,0; -a,0,0,t] : Mat) - vecMulVec h l) k).det =
    -e^3*(b*(h 1)^2+c*(h 2)^2)*
      (a^3*e*(l 3)^2 + 4*a^2*e*l 0*l 3*t + a^2*h 1*l 0*l 1*l 3 +
       a^2*h 2*l 0*l 2*l 3 + a^2*h 3*l 0*(l 3)^2 + a*b*c*e*(l 0)^2 +
       a*b*h 1*(l 0)^2*l 2 - a*c*h 2*(l 0)^2*l 1 + 4*a*e*(l 0)^2*t^2 +
       2*a*h 1*(l 0)^2*l 1*t + 2*a*h 2*(l 0)^2*l 2*t +
       4*a*h 3*(l 0)^2*l 3*t + b*c*h 3*(l 0)^3 + 4*h 3*(l 0)^3*t^2) := by
  simp [Div443.realKrylov, k, pow_succ, Matrix.mul_apply, Matrix.mulVec,
    dotProduct, Fin.sum_univ_succ, Matrix.one_apply, Matrix.vecMulVec,
    Matrix.det_succ_row_zero, Matrix.submatrix, Fin.succAbove,
    Matrix.vecHead, Matrix.vecTail]
  ring

set_option maxHeartbeats 4000000 in
/-- Cleared cyclicity determinant for the second skew-kernel direction. -/
public theorem cleared_krylov_k_det (a b c d t β μ : ℝ) :
    (Div443.realKrylov (clearedFeedback a b c d t β μ) k).det =
    -16*a^3*c^3*(energy a c t β μ)^3 *
      ((μ-t)^2-a*d)*(b*c+(μ+t)^2)*g3 a b c d t β μ := by
  rw [clearedFeedback, pencil_entries, feedback_axis_krylov]
  simp [direction, pencil_entries, omega, s, Matrix.mulVec,
    Matrix.one_apply, dotProduct, Fin.sum_univ_four, energy, g3]
  ring

set_option maxHeartbeats 2000000 in
/-- Polynomial numerator of the interpolant sending h to Ys. Its scale is
`2 * energy * g2`; all three certificate identities below are polynomial. -/
private def interpolantNumerator (a b c d t β μ : ℝ) : Mat :=
  !![-4*c*(a^3*d^2 + 7*a^2*b*c*d - 18*a^2*d*t^2 - 10*a^2*d*t*μ + 6*a*b^2*c^2 + 38*a*b*c*t^2 +
    10*a*b*c*t*μ + 15*a*d*t*β + 5*a*d*β*μ + 56*a*t^4 + 40*a*t^3*μ - 5*b*c*t*β + 5*b*c*β*μ - 20*t^3*β +
    20*t^2*β*μ),
    -2*(-15*a^2*b*c*d*t - 5*a^2*b*c*d*μ - a^2*d^2*β + 5*a*b^2*c^2*t - 5*a*b^2*c^2*μ + 3*a*b*c*d*β +
    20*a*b*c*t^3 - 20*a*b*c*t^2*μ - 2*a*d*t^2*β - 10*a*d*t*β*μ + 4*b^2*c^2*β + 22*b*c*t^2*β +
    10*b*c*t*β*μ + 24*t^4*β + 40*t^3*β*μ),
    2*c*(-a^3*d^2 + 3*a^2*b*c*d - 2*a^2*d*t^2 - 10*a^2*d*t*μ + 4*a*b^2*c^2 + 22*a*b*c*t^2 + 10*a*b*c*t*μ
    + 15*a*d*t*β + 5*a*d*β*μ + 24*a*t^4 + 40*a*t^3*μ - 5*b*c*t*β + 5*b*c*β*μ - 20*t^3*β + 20*t^2*β*μ),
    -4*(-5*a^2*c*d^2*t - 5*a^2*c*d^2*μ + a^2*d^2*β + 15*a*b*c^2*d*t - 5*a*b*c^2*d*μ + 2*a*b*c*d*β +
    5*a*c*d^2*β + 20*a*c*d*t^3 + 20*a*c*d*t^2*μ - 8*a*d*t^2*β + b^2*c^2*β + 5*b*c^2*d*β + 8*b*c*t^2*β +
    20*c*d*t*β*μ + 16*t^4*β);
    -10*a*c*(-3*a*c*d*t - a*c*d*μ - a*d*β + b*c^2*t - b*c^2*μ - b*c*β + 4*c*t^3 - 4*c*t^2*μ - 4*t*β*μ),
    -5*a*(a^2*c*d^2 + a*b*c^2*d - 6*a*c*d*t^2 + 2*a*c*d*t*μ + a*d*t*β + a*d*β*μ + 2*b*c^2*t^2 -
    2*b*c^2*t*μ - 3*b*c*t*β + b*c*β*μ + 8*c*t^4 - 8*c*t^3*μ - 4*t^3*β - 4*t^2*β*μ),
    5*a*c*(-3*a*c*d*t - a*c*d*μ - a*d*β + b*c^2*t - b*c^2*μ - b*c*β + 4*c*t^3 - 4*c*t^2*μ - 4*t*β*μ),
    -10*c*(-a^2*c*d^2 - a*b*c^2*d - 4*a*c*d*t*μ - 3*a*d*t*β - a*d*β*μ + b*c*t*β - b*c*β*μ + 4*t^3*β -
    4*t^2*β*μ);
    -2*a*(-a^2*c*d^2 + 3*a*b*c^2*d - 2*a*c*d*t^2 - 10*a*c*d*t*μ - 5*a*d*t*β - 5*a*d*β*μ + 4*b^2*c^3 +
    22*b*c^2*t^2 + 10*b*c^2*t*μ + 15*b*c*t*β - 5*b*c*β*μ + 24*c*t^4 + 40*c*t^3*μ + 20*t^3*β +
    20*t^2*β*μ),
    15*a^2*b*c*d*t + 5*a^2*b*c*d*μ + 5*a^2*b*d*β + 4*a^2*d^2*β - 5*a*b^2*c^2*t + 5*a*b^2*c^2*μ +
    5*a*b^2*c*β + 8*a*b*c*d*β - 20*a*b*c*t^3 + 20*a*b*c*t^2*μ + 20*a*b*t*β*μ - 32*a*d*t^2*β +
    4*b^2*c^2*β + 32*b*c*t^2*β + 64*t^4*β,
    -a*(9*a^2*c*d^2 + 13*a*b*c^2*d - 62*a*c*d*t^2 + 10*a*c*d*t*μ + 5*a*d*t*β + 5*a*d*β*μ + 4*b^2*c^3 +
    42*b*c^2*t^2 - 10*b*c^2*t*μ - 15*b*c*t*β + 5*b*c*β*μ + 104*c*t^4 - 40*c*t^3*μ - 20*t^3*β -
    20*t^2*β*μ),
    -2*(-5*a^2*c*d^2*t - 5*a^2*c*d^2*μ - a^2*d^2*β + 15*a*b*c^2*d*t - 5*a*b*c^2*d*μ + 3*a*b*c*d*β +
    20*a*c*d*t^3 + 20*a*c*d*t^2*μ - 2*a*d*t^2*β - 10*a*d*t*β*μ + 4*b^2*c^2*β + 22*b*c*t^2*β +
    10*b*c*t*β*μ + 24*t^4*β + 40*t^3*β*μ);
    -20*a*c*(-a^2*d*t - a^2*d*μ + 3*a*b*c*t - a*b*c*μ + a*d*β + 4*a*t^3 + 4*a*t^2*μ + b*c*β + 4*t*β*μ),
    -10*a*(-a^2*b*c*d - a*b^2*c^2 - 4*a*b*c*t*μ - a*d*t*β - a*d*β*μ + 3*b*c*t*β - b*c*β*μ + 4*t^3*β +
    4*t^2*β*μ),
    10*a*c*(-a^2*d*t - a^2*d*μ + 3*a*b*c*t - a*b*c*μ + a*d*β + 4*a*t^3 + 4*a*t^2*μ + b*c*β + 4*t*β*μ),
    -20*c*(a^2*b*c*d - 2*a^2*d*t^2 - 2*a^2*d*t*μ + a*b^2*c^2 + 6*a*b*c*t^2 + 2*a*b*c*t*μ + 3*a*d*t*β +
    a*d*β*μ + 8*a*t^4 + 8*a*t^3*μ - b*c*t*β + b*c*β*μ - 4*t^3*β + 4*t^2*β*μ)]

set_option maxHeartbeats 4000000 in
private theorem interpolant_commutes (a b c d t β μ : ℝ) :
    interpolantNumerator a b c d t β μ * clearedFeedback a b c d t β μ =
      clearedFeedback a b c d t β μ * interpolantNumerator a b c d t β μ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [interpolantNumerator, clearedFeedback, direction, pencil_entries,
      omega, s, energy, Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.one_apply, Matrix.vecMulVec,
      Matrix.vecHead, Matrix.vecTail, Function.comp_def] <;> ring

set_option maxHeartbeats 2000000 in
private theorem interpolant_direction (a b c d t β μ : ℝ) :
    interpolantNumerator a b c d t β μ *ᵥ direction a b c d t μ =
      (2*energy a c t β μ*g2 a b c d t) • (quaternionRj *ᵥ s) := by
  ext i
  fin_cases i <;>
    simp [interpolantNumerator, direction, pencil_entries, s, energy, g2,
      quaternionRj, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Matrix.one_apply] <;> ring

set_option maxHeartbeats 2000000 in
set_option backward.isDefEq.respectTransparency false in
private theorem interpolant_frame (a b c d t β μ : ℝ) :
    Matrix.det (![direction a b c d t μ, quaternionRj *ᵥ s,
      interpolantNumerator a b c d t β μ *ᵥ (quaternionRj *ᵥ s), s] : Mat) =
      125*a*c*g5 a b c d t β μ := by
  rw [Matrix.det_succ_row_zero]
  simp [interpolantNumerator, direction, pencil_entries, s, g5,
    quaternionRj, Matrix.mulVec, dotProduct, Fin.sum_univ_succ,
    Matrix.one_apply, Matrix.det_succ_row_zero, Matrix.submatrix, Fin.succAbove,
    Matrix.vecHead, Matrix.vecTail, Function.comp_def]
  ring

private theorem frame_rows_smul (h y z w : Vec) (α γ : ℝ) :
    Matrix.det (![α • h,y,γ • z,w] : Mat) =
      α*γ*Matrix.det (![h,y,z,w] : Mat) := by
  have hh : (![α • h,y,γ • z,w] : Mat) =
      diagonal ![α,1,γ,1] * (Matrix.of ![h,y,z,w] : Mat) := by
    ext i j
    fin_cases i <;> simp [Matrix.diagonal_mul]
  rw [hh, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four]
  change (α*1*γ*1)*Matrix.det (![h,y,z,w] : Mat) = _
  ring

private theorem krylov_generator_smul (F : Mat) (h : Vec) (α : ℝ) :
    (Div443.realKrylov F (α • h)).det = α^4*(Div443.realKrylov F h).det := by
  have hh : Div443.realKrylov F (α • h) = α • Div443.realKrylov F h := by
    ext i j
    simp [Div443.realKrylov, Matrix.mulVec_smul]
  rw [hh, Matrix.det_smul]
  rfl

/-- Cleared A6 identity, including its exact normalization denominator. -/
public theorem cleared_frame_identity (a b c d t β μ : ℝ)
    (hn : 2*energy a c t β μ*g2 a b c d t ≠ 0)
    (hh : (Div443.realKrylov (clearedFeedback a b c d t β μ)
      (direction a b c d t μ)).det ≠ 0) :
    (2*energy a c t β μ*g2 a b c d t) *
      Matrix.det (![direction a b c d t μ, quaternionRj *ᵥ s,
        Div443.krylovOperator (clearedFeedback a b c d t β μ)
          (direction a b c d t μ) (quaternionRj *ᵥ s) *ᵥ (quaternionRj *ᵥ s), s] : Mat) =
      125*a*c*g5 a b c d t β μ := by
  let n := 2*energy a c t β μ*g2 a b c d t
  let N := interpolantNumerator a b c d t β μ
  have hc : n⁻¹ • N = Div443.krylovOperator (clearedFeedback a b c d t β μ)
      (direction a b c d t μ) (quaternionRj *ᵥ s) := by
    apply Div443.krylovOperator_unique _ _ _ _ hh
    · simp only [Matrix.smul_mul, Matrix.mul_smul]
      rw [show N * clearedFeedback a b c d t β μ =
        clearedFeedback a b c d t β μ * N from interpolant_commutes a b c d t β μ]
    · rw [Matrix.smul_mulVec, show N *ᵥ direction a b c d t μ =
        n • (quaternionRj *ᵥ s) from interpolant_direction a b c d t β μ,
        smul_smul, inv_mul_cancel₀ hn, one_smul]
  rw [← hc, Matrix.smul_mulVec]
  have hf := frame_rows_smul (direction a b c d t μ) (quaternionRj *ᵥ s)
    (N *ᵥ (quaternionRj *ᵥ s)) s 1 n⁻¹
  simp only [one_smul, one_mul] at hf
  rw [hf, ← mul_assoc, mul_inv_cancel₀ hn, one_mul]
  exact interpolant_frame a b c d t β μ

set_option maxHeartbeats 2000000 in
/-- Assembly of the Lorentz certificate for every axis-k parameter choice. -/
private theorem axis_absorption (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (fun i : Fin 4 => ![1,pencil a b c d t,quaternionRj,-quaternionRi] i) 8 := by
  obtain ⟨β, μ, hβ, hβsq, hμ, he, hg2, hg3, hg5⟩ :=
    exists_admissible_parameters a b c d t ha hb hc hd
  have hsq := Real.sq_sqrt (mul_pos ha hd).le
  have hroot := Real.sqrt_nonneg (a*d)
  have hm : a*d < (μ-t)^2 := by
    have hp := mul_pos (sub_pos.mpr hμ)
      (show 0 < μ-t+Real.sqrt (a*d) by linarith)
    nlinarith only [hp, hsq]
  have hcm : 0 < c*(μ-t) := mul_pos hc (by linarith)
  have hh : 0 < β+c*(μ-t) := by
    have hp : a*c^2*d < (c*(μ-t))^2 := by nlinarith [mul_pos (sq_pos_of_pos hc) (sub_pos.mpr hm)]
    by_contra hn
    have hz : β+c*(μ-t) ≤ 0 := le_of_not_gt hn
    have hw : β-c*(μ-t) < 0 := by linarith
    have hp' := mul_nonneg_of_nonpos_of_nonpos hz hw.le
    nlinarith
  let Ω := omega a b c d β
  let M := pencil a b c d t
  let e := energy a c t β μ
  let h := direction a b c d t μ
  let A := clearedFeedback a b c d t β μ
  let τ := Real.sqrt e
  let u := Lorentz.normalizedDirection Ω M μ s
  let F := M - vecMulVec u (Ω *ᵥ u)
  have he0 : e ≠ 0 := he.ne'
  have hτ : τ ≠ 0 := Real.sqrt_ne_zero'.mpr he
  have henergy : Lorentz.pairing Ω s (Lorentz.feedbackDirection M μ s) = e := by
    rw [← Lorentz.shiftForm_energy]
    exact energy_identity a b c d t β μ
  have hu_eq : u = τ⁻¹ • h := by
    simp only [u, Lorentz.normalizedDirection, henergy]
    rfl
  have hF : F = e⁻¹ • A := by
    rw [show F = Lorentz.rationalFeedback Ω M μ s from
      Lorentz.normalized_feedback_eq_rational Ω M μ s (by rw [henergy]; exact he)]
    change M - (Lorentz.pairing Ω s (Lorentz.feedbackDirection M μ s))⁻¹ •
      vecMulVec (Lorentz.feedbackDirection M μ s) (Ω *ᵥ Lorentz.feedbackDirection M μ s) =
      e⁻¹ • (e • M - vecMulVec h (Ω *ᵥ h))
    rw [henergy, smul_sub, smul_smul, inv_mul_cancel₀ he0, one_smul]
    rfl
  have hAh : (Div443.realKrylov A h).det ≠ 0 := by
    rw [cleared_krylov_direction_det]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by positivity)
      (pow_ne_zero _ he0)) (sub_pos.mpr hm).ne') (by positivity)) hg2
  have hAk : (Div443.realKrylov A k).det ≠ 0 := by
    rw [cleared_krylov_k_det]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by positivity)
      (pow_ne_zero _ he0)) (sub_pos.mpr hm).ne') (by positivity)) hg3
  have hu : (Div443.realKrylov F u).det ≠ 0 := by
    rw [hu_eq, krylov_generator_smul, hF, krylov_matrix_smul]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero hτ))
      (mul_ne_zero (pow_ne_zero _ (inv_ne_zero he0)) hAh)
  have hk : (Div443.realKrylov F k).det ≠ 0 := by
    rw [hF, krylov_matrix_smul]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero he0)) hAk
  let n := 2*e*g2 a b c d t
  let N := interpolantNumerator a b c d t β μ
  have hn : n ≠ 0 := mul_ne_zero (mul_ne_zero (by norm_num) he0) hg2
  have hN : N * A = A * N := interpolant_commutes a b c d t β μ
  have hJ : (τ*n⁻¹) • N = Div443.krylovOperator F u (quaternionRj *ᵥ s) := by
    apply Div443.krylovOperator_unique _ _ _ _ hu
    · rw [hF]
      simp [hN, smul_smul, mul_comm]
    · rw [hu_eq, Matrix.mulVec_smul, Matrix.smul_mulVec,
        show N *ᵥ h = n • (quaternionRj *ᵥ s) from interpolant_direction a b c d t β μ,
        smul_smul, smul_smul]
      have hs : τ⁻¹ * (τ*n⁻¹) * n = 1 := by field_simp [hτ, hn]
      rw [hs, one_smul]
  have h6 : Matrix.det (![u, quaternionRj *ᵥ s,
      Div443.krylovOperator F u (quaternionRj *ᵥ s) *ᵥ (quaternionRj *ᵥ s), s] : Mat) ≠ 0 := by
    rw [← hJ, hu_eq, Matrix.smul_mulVec, frame_rows_smul, interpolant_frame]
    exact mul_ne_zero (mul_ne_zero (inv_ne_zero hτ)
      (mul_ne_zero hτ (inv_ne_zero hn)))
      (mul_ne_zero (by positivity) hg5)
  have hLor := shift_lorentz_direction a b c d t β μ ha hb hc hh hm hβsq he
  apply Lorentz.lorentzian_absorption_hasRankLe_eight Ω M quaternionRj (-quaternionRi) μ s k
    (omega_symmetric a b c d β) (omega_det_ne_zero a b c d β ha hb hc hβsq)
    (pencil_selfadjoint a b c d t β) hLor
  · change s ⬝ᵥ (Ω *ᵥ s) ≠ 0
    rw [s_omega_pairing]
    positivity
  · exact (skewY_kernels a b c d β).1
  · exact skewY_ne_zero a b c d β ha hb hc hd
  · exact (skewY_kernels a b c d β).2
  · exact hu
  · exact hk
  · rw [transversality]
    exact mul_ne_zero (by norm_num) hβ.ne
  · exact h6

public theorem axisSkewK_ovaloid_VB_hasRankLe_eight (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (quaternionModel (modelK a b c d t)) 8 := by
  apply hasRankLe_mode2
  have hr := hasRankLe_mul_left quaternionRk (axis_absorption a b c d t ha hb hc hd)
  have hs := hasRankLe_slice_map
    (!![0,1,0,0; 0,0,1,0; 0,0,0,1; 1,0,0,0] : Mat) hr
  convert hs using 1
  ext i j k
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [pencil, modelK, diagonalPart, leftQuat, quaternionRi, quaternionRj,
      quaternionRk, Matrix.vecMul, dotProduct,
      Fin.sum_univ_four, Matrix.diagonal_apply]

private theorem transport_rank (P B C : Mat) (q : Fin 4 → Fin 4)
    (hP : P * P.transpose = 1)
    (he : ∀ i, (![C,quaternionRi,quaternionRj,quaternionRk] : Tensor3 ℝ 4 4 4) (q i) =
      P * (![B,quaternionRi,quaternionRj,quaternionRk] : Tensor3 ℝ 4 4 4) i * P.transpose)
    (hC : HasRankLe (quaternionModel C) 8) : HasRankLe (quaternionModel B) 8 := by
  apply hasRankLe_mode2
  have hPP : P.transpose * P = 1 := mul_eq_one_comm.mp hP
  have hr := (hasRankLe_mode2_iff _).mp hC
  have hre : HasRankLe (fun i =>
      (![C,quaternionRi,quaternionRj,quaternionRk] : Tensor3 ℝ 4 4 4) (q i)) 8 := by
    obtain ⟨u,v,w,hw⟩ := hr
    exact ⟨u,v,(fun l i => w l (q i)),fun i j k => hw (q i) j k⟩
  have ht := hasRankLe_mul_right P (hasRankLe_mul_left P.transpose hre)
  convert ht using 1
  ext i j k
  simp only [he, Matrix.mul_assoc, ← Matrix.mul_assoc P.transpose P,
    hPP, Matrix.one_mul, Matrix.mul_one]

public theorem axisSkewI_ovaloid_VB_hasRankLe_eight (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (quaternionModel (modelI a b c d t)) 8 := by
  apply transport_rank transportI (modelI a b c d t) (modelK c a b d (-t)) ![0,3,1,2]
    transportI_orthogonal
  · intro i
    fin_cases i
    · exact (transportI_model a b c d t).symm
    · exact transportI_right.1.symm
    · exact transportI_right.2.1.symm
    · exact transportI_right.2.2.symm
  · exact axisSkewK_ovaloid_VB_hasRankLe_eight c a b d (-t) hc ha hb hd

public theorem axisSkewJ_ovaloid_VB_hasRankLe_eight (a b c d t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (quaternionModel (modelJ a b c d t)) 8 := by
  apply transport_rank transportJ (modelJ a b c d t) (modelK b c a d (-t)) ![0,2,3,1]
    transportJ_orthogonal
  · intro i
    fin_cases i
    · exact (transportJ_model a b c d t).symm
    · exact transportJ_right.1.symm
    · exact transportJ_right.2.1.symm
    · exact transportJ_right.2.2.symm
  · exact axisSkewK_ovaloid_VB_hasRankLe_eight b c a d (-t) hb hc ha hd

public theorem symmetric_ovaloid_VB_hasRankLe_eight (a b c d : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (quaternionModel (diagonalPart a b c d)) 8 := by
  have hz : modelK a b c d 0 = diagonalPart a b c d := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [modelK, leftQuat]
  simpa only [hz] using axisSkewK_ovaloid_VB_hasRankLe_eight a b c d 0 ha hb hc hd

end Maxrank444.Real.AxisOvaloid
