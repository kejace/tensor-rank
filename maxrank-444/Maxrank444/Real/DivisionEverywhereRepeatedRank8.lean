module

public import Maxrank444.Real.DefectiveDivisionRank8
public import Maxrank444.Real.UniversalSimpleRootRank8
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Maxrank444.Real.DefectiveDivisionRank8Sealed
import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Classification and Rank-8 Bound for Everywhere-Repeated Real Division 4-Spaces

Proves R34 Theorem B (complete classification of everywhere-repeated real division
4-spaces `V = span(1, M, A, D)`) and wires it directly to the already-sealed
`hamilton_quaternions_hasRankLe_eight` and `defectiveTensor_hasRankLe_eight`:

1. **Traceless quadratic norm & Newton identities:** On the traceless subspace
   `V₀ = {X ∈ V : tr X = 0}`, every `X ∈ V₀` satisfies
   `X.charpoly = (λ^2 + n(X))^2`, `(X^2 + n(X) • 1)^2 = 0`, `tr(X^3) = 0`,
   `det X = n(X)^2`, with `n(X) = -tr(X^2)/4 > 0` for `X ≠ 0`.
2. **Semisimple branch (`∀ X ∈ V₀, X^2 = -n(X) • 1`):** Gram-Schmidt gives an
   anticommuting orthonormal triple `i, j, k` with `i^2 = j^2 = k^2 = -1`.
   The central involution `ω = i * j * k` satisfies `ω^2 = 1`; its eigenspace
   orbit under `span(1, i, j, i*j)` forces `ω = ±1`, hence `k = ∓i * j` and `V`
   is conjugate to Hamilton left multiplication `qL`.
3. **Defective branch (`∃ X ∈ V₀, n(X) = 1 ∧ X^2 + 1 ≠ 0`):** Elementary Jordan
   basis conjugates `X` to `defectiveM = [[J, I], [0, J]]`. The trace/det
   identities force `Y₂₁ = ζ K`, division makes `Y ↦ ζ` a bijection, and
   centralizer conjugation kills `e'₁`. Complexification of `s • X + Y_ζ` extends
   the polynomial identities `tr(T^3) = 0` and `16 det(T) = tr(T^2)^2` to all
   `(s, p, q) ∈ ℂ³`, giving exact algebraic certificates closing Branches I, IV,
   and II/III (`r ≠ 1/2`) via `c_pq < 0`, and pinning Branches II/III (`r = 1/2`)
   to `defectiveTensor (-1) c d` and `P * defectiveTensor 1 c d * P⁻¹` (`c < -1/4`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

set_option maxHeartbeats 1600000

/-! ### Part 0: Equivalence of 4-slice tensors under conjugation and slice maps -/

private def TensorEquiv (T₁ T₂ : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ P R : Matrix (Fin 4) (Fin 4) ℝ,
    P.det ≠ 0 ∧ R.det ≠ 0 ∧
    ∀ k : Fin 4, T₁ k = P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹

private theorem tensorEquiv_refl (T : Tensor3 ℝ 4 4 4) : TensorEquiv T T := by
  refine ⟨1, 1, by simp, by simp, fun k => ?_⟩
  simp [Matrix.one_apply]

private theorem mat_mul_inv_rev {P₁ P₂ : Matrix (Fin 4) (Fin 4) ℝ}
    (h₁ : P₁.det ≠ 0) (h₂ : P₂.det ≠ 0) :
    (P₁ * P₂)⁻¹ = P₂⁻¹ * P₁⁻¹ := by
  apply Matrix.inv_eq_right_inv
  calc
    (P₁ * P₂) * (P₂⁻¹ * P₁⁻¹) = P₁ * (P₂ * P₂⁻¹) * P₁⁻¹ := by simp only [Matrix.mul_assoc]
    _ = P₁ * 1 * P₁⁻¹ := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₂)]
    _ = 1 := by rw [Matrix.mul_one, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₁)]

private theorem tensorEquiv_trans {T₁ T₂ T₃ : Tensor3 ℝ 4 4 4}
    (h₁₂ : TensorEquiv T₁ T₂) (h₂₃ : TensorEquiv T₂ T₃) : TensorEquiv T₁ T₃ := by
  rcases h₁₂ with ⟨P₁, R₁, hP₁, hR₁, h1⟩
  rcases h₂₃ with ⟨P₂, R₂, hP₂, hR₂, h2⟩
  refine ⟨P₁ * P₂, R₁ * R₂, by rw [Matrix.det_mul]; exact mul_ne_zero hP₁ hP₂,
    by rw [Matrix.det_mul]; exact mul_ne_zero hR₁ hR₂, fun k => ?_⟩
  rw [h1 k]
  have hsum : (∑ h : Fin 4, R₁ k h • T₂ h) =
      P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
    calc
      ∑ h : Fin 4, R₁ k h • T₂ h
          = ∑ h : Fin 4, R₁ k h • (P₂ * (∑ l : Fin 4, R₂ h l • T₃ l) * P₂⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [h2 h]
      _ = ∑ h : Fin 4, P₂ * (∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P₂ * (∑ h : Fin 4, ∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            rw [← Matrix.sum_mul, ← Matrix.mul_sum]
      _ = P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
  rw [hsum, mat_mul_inv_rev hP₁ hP₂]
  simp only [Matrix.mul_assoc]

private theorem tensorEquiv_symm {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (h : TensorEquiv T₁ T₂) : TensorEquiv T₂ T₁ := by
  rcases h with ⟨P, R, hP, hR, hT⟩
  have hPinv : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hRinv : R⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hR
  have hPinv_inv : (P⁻¹)⁻¹ = P := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  refine ⟨P⁻¹, R⁻¹, hPinv, hRinv, fun k => ?_⟩
  have hsum : (∑ h : Fin 4, R⁻¹ k h • T₁ h) = P * T₂ k * P⁻¹ := by
    calc
      ∑ h : Fin 4, R⁻¹ k h • T₁ h
          = ∑ h : Fin 4, R⁻¹ k h • (P * (∑ l : Fin 4, R h l • T₂ l) * P⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [hT h]
      _ = P * (∑ h : Fin 4, ∑ l : Fin 4, (R⁻¹ k h * R h l) • T₂ l) * P⁻¹ := by
            rw [Matrix.mul_sum, Matrix.sum_mul]
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P * (∑ l : Fin 4, (R⁻¹ * R) k l • T₂ l) * P⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
      _ = P * T₂ k * P⁻¹ := by
            rw [Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)]
            simp [Matrix.one_apply]
  rw [hsum, hPinv_inv]
  calc
    T₂ k = 1 * T₂ k * 1 := by simp
    _ = (P⁻¹ * P) * T₂ k * (P⁻¹ * P) := by
          rw [Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)]
    _ = P⁻¹ * (P * T₂ k * P⁻¹) * P := by simp only [Matrix.mul_assoc]

private theorem tensorEquiv_conj (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0)
    (T : Tensor3 ℝ 4 4 4) :
    TensorEquiv (fun k => P * T k * P⁻¹) T := by
  refine ⟨P, 1, hP, by simp, fun k => ?_⟩
  simp [Matrix.one_apply]

private theorem tensorEquiv_slice (R : Matrix (Fin 4) (Fin 4) ℝ) (hR : R.det ≠ 0)
    (T : Tensor3 ℝ 4 4 4) :
    TensorEquiv (fun k => ∑ h : Fin 4, R k h • T h) T := by
  refine ⟨1, R, by simp, hR, fun k => ?_⟩
  simp

private theorem hasRankLe_of_tensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4} {r : ℕ}
    (heq : TensorEquiv T₁ T₂) (hr : HasRankLe T₂ r) : HasRankLe T₁ r := by
  rcases heq with ⟨P, R, _, _, hT⟩
  have h1 := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P (hasRankLe_slice_map R hr))
  convert h1 using 1
  ext k i j
  exact congrFun (congrFun (hT k) i) j

/-! ### Part 1: 4×4 Newton Identities, Cayley-Hamilton, and Traceless Norm -/

private theorem eval_charpoly_newton (X : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    X.charpoly.eval t =
      t ^ 4 - X.trace * t ^ 3 +
      ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
      ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
      X.det := by
  rw [Matrix.eval_charpoly]
  rw [Matrix.det_succ_row_zero, Matrix.det_succ_row_zero]
  simp only [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.sub_apply,
    Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
  norm_num
  ring

private theorem repeated_charpoly_invariants (X : Matrix (Fin 4) (Fin 4) ℝ)
    (α β : ℝ)
    (hchar : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    X.trace = 4 * α ∧
    (X.trace ^ 2 - (X * X).trace) / 2 = 4 * α ^ 2 + 2 * β ∧
    (X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6 = 4 * α * β ∧
    X.det = β ^ 2 := by
  have hev (t : ℝ) :
      t ^ 4 - X.trace * t ^ 3 +
        ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
        ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
        X.det = (t ^ 2 - 2 * α * t + β) ^ 2 := by
    rw [← eval_charpoly_newton X t, hchar]
    simp [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub,
      Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
  have h0 := hev 0
  have h1 := hev 1
  have hm1 := hev (-1)
  have h2 := hev 2
  have hm2 := hev (-2)
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

private theorem traceless_repeated_props (X : Matrix (Fin 4) (Fin 4) ℝ)
    (htr : X.trace = 0) (α β : ℝ)
    (hchar : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    let n := -(X * X).trace / 4
    β = n ∧ (X ^ 2 + n • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 ∧
      (X * X * X).trace = 0 ∧ X.det = n ^ 2 ∧
      X.charpoly = (Polynomial.X ^ 2 + Polynomial.C n) ^ 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := repeated_charpoly_invariants X α β hchar
  have hα : α = 0 := by linarith
  have hβ : β = -(X * X).trace / 4 := by rw [htr, hα] at h2; linarith
  have htr3 : (X * X * X).trace = 0 := by rw [htr, hα] at h3; linarith
  have hchar' : X.charpoly = (Polynomial.X ^ 2 + Polynomial.C (-(X * X).trace / 4)) ^ 2 := by
    rw [hchar, hα, hβ]; simp
  have hch : (X ^ 2 + (-(X * X).trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 := by
    have hae := Matrix.aeval_self_charpoly X
    rw [hchar'] at hae
    simpa [map_pow, map_add, Polynomial.aeval_X, Polynomial.aeval_C,
      Algebra.algebraMap_eq_smul_one] using hae
  exact ⟨hβ, hch, htr3, by rw [← hβ]; exact h4, hchar'⟩

private def normForm (X : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := -(X * X).trace / 4

private def normBilin (X Y : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := -(X * Y).trace / 4

private theorem normForm_pos_of_division (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hchar : X.charpoly = (Polynomial.X ^ 2 + Polynomial.C (normForm X)) ^ 2)
    (hdiv : ∀ r : ℝ, (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + X).det ≠ 0) :
    0 < normForm X := by
  by_contra hle
  push Not at hle
  let s := Real.sqrt (-normForm X)
  have hs : s ^ 2 = -normForm X := Real.sq_sqrt (by linarith)
  have hzero : (Matrix.scalar (Fin 4) s - X).det = 0 := by
    rw [← Matrix.eval_charpoly, hchar]
    simp only [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C]
    rw [hs]; ring
  have hrew : Matrix.scalar (Fin 4) s - X = -((-s) • (1 : Matrix (Fin 4) (Fin 4) ℝ) + X) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
    split_ifs <;> ring
  rw [hrew, Matrix.det_neg] at hzero
  have hne : ((-s) • (1 : Matrix (Fin 4) (Fin 4) ℝ) + X).det ≠ 0 := hdiv (-s)
  simp only [Fintype.card_fin, Even.neg_one_pow (by decide : Even 4), one_mul] at hzero
  exact hne hzero

private theorem normForm_smul (c : ℝ) (X : Matrix (Fin 4) (Fin 4) ℝ) :
    normForm (c • X) = c ^ 2 * normForm X := by
  unfold normForm
  rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, Matrix.trace_smul]
  simp only [smul_eq_mul]; ring

private theorem normBilin_comm (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    normBilin X Y = normBilin Y X := by
  unfold normBilin; rw [Matrix.trace_mul_comm]

private theorem normBilin_add_left (X Y Z : Matrix (Fin 4) (Fin 4) ℝ) :
    normBilin (X + Y) Z = normBilin X Z + normBilin Y Z := by
  unfold normBilin; rw [Matrix.add_mul, Matrix.trace_add]; ring

private theorem normBilin_smul_left (c : ℝ) (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    normBilin (c • X) Y = c * normBilin X Y := by
  unfold normBilin; rw [Matrix.smul_mul, Matrix.trace_smul]; simp only [smul_eq_mul]; ring

private theorem normForm_add (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    normForm (X + Y) = normForm X + 2 * normBilin X Y + normForm Y := by
  unfold normForm normBilin
  rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add,
    Matrix.trace_add, Matrix.trace_add, Matrix.trace_add, Matrix.trace_mul_comm Y X]
  ring

private theorem isDivisionFourSpace_of_traceless
    (M A D : Matrix (Fin 4) (Fin 4) ℝ) (hdiv : IsDivisionFourSpace M A D) :
    let X₁ := M - (M.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
    let X₂ := A - (A.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
    let X₃ := D - (D.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
    IsDivisionFourSpace X₁ X₂ X₃ ∧
    TensorEquiv (![1, M, A, D]) (![1, X₁, X₂, X₃]) := by
  dsimp only
  set t₁ := M.trace / 4
  set t₂ := A.trace / 4
  set t₃ := D.trace / 4
  set X₁ := M - t₁ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  set X₂ := A - t₂ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  set X₃ := D - t₃ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  constructor
  · intro r x y z hne
    have hcomb : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • X₁ + y • X₂ + z • X₃ =
        (r - x * t₁ - y * t₂ - z * t₃) • 1 + x • M + y • A + z • D := by
      dsimp only [X₁, X₂, X₃]; module
    rw [hcomb]
    apply hdiv
    by_contra! hz
    rcases hz with ⟨hr, hx, hy, hz'⟩
    have hr0 : r = 0 := by rw [hx, hy, hz'] at hr; linarith
    rcases hne with h | h | h | h
    · exact h hr0
    · exact h hx
    · exact h hy
    · exact h hz'
  · let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0; t₁, 1, 0, 0; t₂, 0, 1, 0; t₃, 0, 0, 1]
    have hR : R.det ≠ 0 := by
      rw [Matrix.det_succ_row_zero]
      simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k <;> simp [R, Fin.sum_univ_four, X₁, X₂, X₃]

/-! ### Part 2: Case 1 — All Traceless Slices Semisimple ⟹ Hamilton Quaternions `qL` -/

private theorem quaternion_frame_isUnit
    (I_m J_m : Matrix (Fin 4) (Fin 4) ℝ)
    (hI : I_m * I_m = -1) (hJ : J_m * J_m = -1) (hJI : J_m * I_m = -(I_m * J_m))
    (v : Fin 4 → ℝ) (hv : v ≠ 0) :
    let K_m := I_m * J_m
    let F : Matrix (Fin 4) (Fin 4) ℝ :=
      fun r c => (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → Fin 4 → ℝ) c r
    F.det ≠ 0 ∧
    I_m * F = F * qL (e 1) ∧
    J_m * F = F * qL (e 2) ∧
    K_m * F = F * qL (e 3) := by
  dsimp only
  let K_m := I_m * J_m
  have hIK : I_m * K_m = -J_m := by
    dsimp [K_m]; rw [← mul_assoc, hI, neg_mul, one_mul]
  have hKI : K_m * I_m = J_m := by
    dsimp [K_m]; rw [mul_assoc, hJI, mul_neg, ← mul_assoc, hI, neg_mul, one_mul, neg_neg]
  have hJK : J_m * K_m = I_m := by
    dsimp [K_m]; rw [← mul_assoc, hJI, neg_mul, mul_assoc, hJ, mul_neg, mul_one, neg_neg]
  have hKJ : K_m * J_m = -I_m := by
    dsimp [K_m]; rw [mul_assoc, hJ, mul_neg, mul_one]
  have hK : K_m * K_m = -1 := by
    change (I_m * J_m) * K_m = -1; rw [mul_assoc, hJK, hI]
  have hnorm (a b c d : ℝ) :
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) - b • I_m - c • J_m - d • K_m) *
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I_m + c • J_m + d • K_m) =
        (a * a + b * b + c * c + d * d) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    simp only [sub_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul,
      one_mul, mul_one, smul_smul, hI, hJ, hJI, hIK, hKI, hJK, hKJ, hK, smul_neg]
    module
  let F : Matrix (Fin 4) (Fin 4) ℝ :=
    fun r c => (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → Fin 4 → ℝ) c r
  have hFunit : IsUnit F := by
    apply Matrix.linearIndependent_col_iff_isUnit.mp
    apply Fintype.linearIndependent_iff.mpr
    intro c hc j
    change (∑ l : Fin 4, c l • (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → _) l) = 0 at hc
    have hz : (c 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + c 1 • I_m + c 2 • J_m + c 3 • K_m) *ᵥ v = 0 := by
      simpa [Fin.sum_univ_four, Matrix.add_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec] using hc
    have hn := congrArg (fun x =>
      (c 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) - c 1 • I_m - c 2 • J_m - c 3 • K_m) *ᵥ x) hz
    rw [Matrix.mulVec_mulVec, hnorm, Matrix.mulVec_zero, Matrix.smul_mulVec,
      Matrix.one_mulVec] at hn
    obtain ⟨idx, hidx⟩ := Function.ne_iff.mp hv
    have he : (c 0 * c 0 + c 1 * c 1 + c 2 * c 2 + c 3 * c 3) * v idx = 0 := by
      simpa using congrFun hn idx
    have hsum0 : c 0 * c 0 + c 1 * c 1 + c 2 * c 2 + c 3 * c 3 = 0 :=
      (mul_eq_zero.mp he).resolve_right hidx
    fin_cases j
    · change c 0 = 0
      exact mul_self_eq_zero.mp (by nlinarith [sq_nonneg (c 1), sq_nonneg (c 2), sq_nonneg (c 3)])
    · change c 1 = 0
      exact mul_self_eq_zero.mp (by nlinarith [sq_nonneg (c 0), sq_nonneg (c 2), sq_nonneg (c 3)])
    · change c 2 = 0
      exact mul_self_eq_zero.mp (by nlinarith [sq_nonneg (c 0), sq_nonneg (c 1), sq_nonneg (c 3)])
    · change c 3 = 0
      exact mul_self_eq_zero.mp (by nlinarith [sq_nonneg (c 0), sq_nonneg (c 1), sq_nonneg (c 2)])
  have hFdet : F.det ≠ 0 := isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det F).mp hFunit)
  refine ⟨hFdet, ?_, ?_, ?_⟩
  · ext r c
    change (I_m *ᵥ (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → _) c) r =
      ∑ k : Fin 4, F r k * qL (e 1) k c
    fin_cases c <;>
      simp [F, qL, quatLeft, e, Fin.sum_univ_four,
        Matrix.mulVec_mulVec, hI, hIK, Matrix.neg_mulVec, Matrix.one_mulVec, K_m]
  · ext r c
    change (J_m *ᵥ (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → _) c) r =
      ∑ k : Fin 4, F r k * qL (e 2) k c
    fin_cases c <;>
      simp [F, qL, quatLeft, e, Fin.sum_univ_four,
        Matrix.mulVec_mulVec, hJI, hJ, hJK, Matrix.neg_mulVec, Matrix.one_mulVec, K_m]
  · ext r c
    change (K_m *ᵥ (![v, I_m *ᵥ v, J_m *ᵥ v, K_m *ᵥ v] : Fin 4 → _) c) r =
      ∑ k : Fin 4, F r k * qL (e 3) k c
    fin_cases c <;>
      simp [F, qL, quatLeft, e, Fin.sum_univ_four,
        Matrix.mulVec_mulVec, hKI, hKJ, hK, Matrix.neg_mulVec, Matrix.one_mulVec]

private theorem clifford_triple_eq_pm_prod
    (I_m J_m K_m : Matrix (Fin 4) (Fin 4) ℝ)
    (hI : I_m * I_m = -1) (hJ : J_m * J_m = -1) (hK : K_m * K_m = -1)
    (hJI : J_m * I_m = -(I_m * J_m))
    (hKI : K_m * I_m = -(I_m * K_m))
    (hKJ : K_m * J_m = -(J_m * K_m)) :
    K_m = I_m * J_m ∨ K_m = -(I_m * J_m) := by
  let ω := I_m * J_m * K_m
  have hωI : ω * I_m = I_m * ω := by
    calc
      ω * I_m = I_m * J_m * (K_m * I_m) := by simp only [ω, mul_assoc]
      _ = -(I_m * J_m * I_m * K_m) := by rw [hKI]; simp only [mul_neg, mul_assoc]
      _ = -(I_m * (J_m * I_m) * K_m) := by simp only [mul_assoc]
      _ = I_m * (I_m * J_m * K_m) := by rw [hJI]; simp only [mul_neg, neg_mul, neg_neg, mul_assoc]
  have hωJ : ω * J_m = J_m * ω := by
    calc
      ω * J_m = I_m * J_m * (K_m * J_m) := by simp only [ω, mul_assoc]
      _ = -(I_m * (J_m * J_m) * K_m) := by rw [hKJ]; simp only [mul_neg, mul_assoc]
      _ = I_m * K_m := by rw [hJ]; simp only [mul_neg, neg_mul, mul_one, neg_neg]
      _ = -(J_m * J_m) * (I_m * K_m) := by rw [hJ]; simp
      _ = -(J_m * (J_m * I_m) * K_m) := by simp only [neg_mul, mul_assoc]
      _ = J_m * (I_m * J_m * K_m) := by rw [hJI]; simp only [mul_neg, neg_mul, neg_neg, mul_assoc]
  have hωK : ω * (I_m * J_m) = (I_m * J_m) * ω := by
    calc
      ω * (I_m * J_m) = (ω * I_m) * J_m := by rw [← mul_assoc]
      _ = I_m * (ω * J_m) := by rw [hωI, mul_assoc]
      _ = (I_m * J_m) * ω := by rw [hωJ, mul_assoc]
  have hωsq : ω * ω = 1 := by
    calc
      ω * ω = (I_m * J_m) * K_m * (I_m * J_m * K_m) := by simp only [ω, mul_assoc]
      _ = (I_m * J_m) * (K_m * I_m) * J_m * K_m := by simp only [mul_assoc]
      _ = -(I_m * J_m * I_m * (K_m * J_m) * K_m) := by
            rw [hKI]; simp only [mul_neg, neg_mul, mul_assoc]
      _ = (I_m * (J_m * I_m) * J_m) * (K_m * K_m) := by
            rw [hKJ]; simp only [mul_neg, neg_mul, neg_neg, mul_assoc]
      _ = -(I_m * I_m * (J_m * J_m)) * (K_m * K_m) := by
            rw [hJI]; simp only [mul_neg, neg_mul, mul_assoc]
      _ = 1 := by rw [hI, hJ, hK]; simp
  have hωpm : ω = 1 ∨ ω = -1 := by
    by_cases hneg : ω = -1
    · exact Or.inr hneg
    · left
      have hne0 : ω + 1 ≠ 0 := by
        intro h; apply hneg; exact eq_neg_of_add_eq_zero_left h
      have hex : ∃ i j : Fin 4, (ω + 1) i j ≠ 0 := by
        by_contra! hall
        apply hne0; ext i j; exact hall i j
      obtain ⟨i₀, j₀, hij⟩ := hex
      let w : Fin 4 → ℝ := (ω + 1) *ᵥ (e j₀)
      have hw : w ≠ 0 := by
        intro h0
        have hi := congrFun h0 i₀
        simp only [w, Matrix.mulVec, dotProduct, e, Pi.zero_apply] at hi
        have hcol : ∑ k : Fin 4, (ω + 1) i₀ k * (if k = j₀ then (1 : ℝ) else 0) = (ω + 1) i₀ j₀ := by
          simp
        rw [hcol] at hi; exact hij hi
      have hωw : ω *ᵥ w = w := by
        have h1 : (ω - 1) *ᵥ w = 0 := by
          dsimp [w]
          rw [Matrix.mulVec_mulVec]
          have hmul : (ω - 1) * (ω + 1) = 0 := by
            rw [sub_mul, mul_add, mul_one, one_mul, hωsq]; abel
          rw [hmul, Matrix.zero_mulVec]
        simpa [Matrix.sub_mulVec, Matrix.one_mulVec, sub_eq_zero] using h1
      obtain ⟨hFdet, -, -, -⟩ := quaternion_frame_isUnit I_m J_m hI hJ hJI w hw
      let F : Matrix (Fin 4) (Fin 4) ℝ :=
        fun r c => (![w, I_m *ᵥ w, J_m *ᵥ w, (I_m * J_m) *ᵥ w] : Fin 4 → Fin 4 → ℝ) c r
      have hωF : ω * F = F := by
        ext r c
        change (ω *ᵥ (![w, I_m *ᵥ w, J_m *ᵥ w, (I_m * J_m) *ᵥ w] : Fin 4 → _) c) r = F r c
        fin_cases c
        · change (ω *ᵥ w) r = w r; rw [hωw]
        · change (ω *ᵥ (I_m *ᵥ w)) r = (I_m *ᵥ w) r
          rw [Matrix.mulVec_mulVec, hωI, ← Matrix.mulVec_mulVec, hωw]
        · change (ω *ᵥ (J_m *ᵥ w)) r = (J_m *ᵥ w) r
          rw [Matrix.mulVec_mulVec, hωJ, ← Matrix.mulVec_mulVec, hωw]
        · change (ω *ᵥ ((I_m * J_m) *ᵥ w)) r = ((I_m * J_m) *ᵥ w) r
          rw [Matrix.mulVec_mulVec, hωK, ← Matrix.mulVec_mulVec, hωw]
      have hmul := congrArg (fun M => M * F⁻¹) hωF
      simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv F (isUnit_iff_ne_zero.mpr hFdet)] using hmul
  have hIJ_sq : (I_m * J_m) * (I_m * J_m) = -1 := by
    calc
      (I_m * J_m) * (I_m * J_m) = I_m * (J_m * I_m) * J_m := by simp only [mul_assoc]
      _ = -(I_m * I_m * (J_m * J_m)) := by rw [hJI]; simp only [mul_neg, neg_mul, mul_assoc]
      _ = -1 := by rw [hI, hJ]; simp
  rcases hωpm with h1 | hm1
  · right
    calc
      K_m = -((-1 : Matrix (Fin 4) (Fin 4) ℝ) * K_m) := by simp
      _ = -(((I_m * J_m) * (I_m * J_m)) * K_m) := by rw [hIJ_sq]
      _ = -((I_m * J_m) * ω) := by simp only [ω, mul_assoc]
      _ = -(I_m * J_m) := by rw [h1, mul_one]
  · left
    calc
      K_m = -((-1 : Matrix (Fin 4) (Fin 4) ℝ) * K_m) := by simp
      _ = -(((I_m * J_m) * (I_m * J_m)) * K_m) := by rw [hIJ_sq]
      _ = -((I_m * J_m) * ω) := by simp only [ω, mul_assoc]
      _ = I_m * J_m := by rw [hm1, mul_neg, mul_one, neg_neg]

private theorem anticommutator_of_sq (U V : Matrix (Fin 4) (Fin 4) ℝ)
    (hU : U * U = (-normForm U) • (1 : Matrix (Fin 4) (Fin 4) ℝ))
    (hV : V * V = (-normForm V) • (1 : Matrix (Fin 4) (Fin 4) ℝ))
    (hUV : (U + V) * (U + V) = (-normForm (U + V)) • (1 : Matrix (Fin 4) (Fin 4) ℝ)) :
    U * V + V * U = (-2 * normBilin U V) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  have hexp : (U + V) * (U + V) = U * U + (U * V + V * U) + V * V := by
    rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add]; abel
  rw [hexp, hU, hV, normForm_add] at hUV
  ext i j
  have hij := congrFun (congrFun hUV i) j
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at hij ⊢
  linarith

private theorem semisimple_case_classification
    (X₁ X₂ X₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (hnpos : ∀ x y z : ℝ, (x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) →
      0 < normForm (x • X₁ + y • X₂ + z • X₃))
    (hsemi : ∀ x y z : ℝ,
      let X := x • X₁ + y • X₂ + z • X₃
      X ^ 2 + normForm X • (1 : Matrix (Fin 4) (Fin 4) ℝ) = 0) :
    TensorEquiv (![1, X₁, X₂, X₃]) (fun k => qL (e k)) := by
  have hsq (x y z : ℝ) :
      (x • X₁ + y • X₂ + z • X₃) * (x • X₁ + y • X₂ + z • X₃) =
        (-normForm (x • X₁ + y • X₂ + z • X₃)) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    have h := hsemi x y z
    dsimp only at h
    rw [pow_two] at h
    rw [neg_smul]
    exact eq_neg_of_add_eq_zero_left h
  have hanti (x₁ y₁ z₁ x₂ y₂ z₂ : ℝ) :
      let U := x₁ • X₁ + y₁ • X₂ + z₁ • X₃
      let V := x₂ • X₁ + y₂ • X₂ + z₂ • X₃
      U * V + V * U = (-2 * normBilin U V) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    intro U V
    apply anticommutator_of_sq U V (hsq x₁ y₁ z₁) (hsq x₂ y₂ z₂)
    have hUV : U + V = (x₁ + x₂) • X₁ + (y₁ + y₂) • X₂ + (z₁ + z₂) • X₃ := by
      dsimp only [U, V]; module
    rw [hUV]; exact hsq (x₁ + x₂) (y₁ + y₂) (z₁ + z₂)
  -- Step 1: Gram-Schmidt orthonormal basis (I_m, J_m, K_m) of span(X₁, X₂, X₃)
  have hn1 : 0 < normForm X₁ := by simpa using hnpos 1 0 0 (Or.inl one_ne_zero)
  obtain ⟨r₁, hr₁_pos, hr₁_sq⟩ : ∃ r₁ : ℝ, 0 < r₁ ∧ r₁ ^ 2 = normForm X₁ :=
    ⟨Real.sqrt (normForm X₁), Real.sqrt_pos.mpr hn1, Real.sq_sqrt hn1.le⟩
  obtain ⟨I_m, hI_def⟩ : ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M = r₁⁻¹ • X₁ := ⟨_, rfl⟩
  have hI_comb : I_m = r₁⁻¹ • X₁ + (0 : ℝ) • X₂ + (0 : ℝ) • X₃ := by rw [hI_def]; simp
  have hnI : normForm I_m = 1 := by
    rw [hI_def, normForm_smul, inv_pow, hr₁_sq, inv_mul_cancel₀ hn1.ne']
  have hI_sq : I_m * I_m = -1 := by
    rw [hI_comb, hsq, ← hI_comb, hnI]; simp
  -- Second vector
  obtain ⟨a₂₁, ha₂₁_def⟩ : ∃ x : ℝ, x = normBilin X₂ I_m := ⟨_, rfl⟩
  obtain ⟨Y₂, hY₂_def⟩ : ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M = X₂ - a₂₁ • I_m := ⟨_, rfl⟩
  have hY₂_comb : Y₂ = (-a₂₁ * r₁⁻¹) • X₁ + (1 : ℝ) • X₂ + (0 : ℝ) • X₃ := by
    rw [hY₂_def, hI_def]; module
  have hn2 : 0 < normForm Y₂ := by
    rw [hY₂_comb]; exact hnpos _ _ _ (Or.inr (Or.inl one_ne_zero))
  obtain ⟨r₂, hr₂_pos, hr₂_sq⟩ : ∃ r₂ : ℝ, 0 < r₂ ∧ r₂ ^ 2 = normForm Y₂ :=
    ⟨Real.sqrt (normForm Y₂), Real.sqrt_pos.mpr hn2, Real.sq_sqrt hn2.le⟩
  obtain ⟨J_m, hJ_def⟩ : ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M = r₂⁻¹ • Y₂ := ⟨_, rfl⟩
  have hJ_comb : J_m = (r₂⁻¹ * (-a₂₁ * r₁⁻¹)) • X₁ + r₂⁻¹ • X₂ + (0 : ℝ) • X₃ := by
    rw [hJ_def, hY₂_comb]; module
  have hnJ : normForm J_m = 1 := by
    rw [hJ_def, normForm_smul, inv_pow, hr₂_sq, inv_mul_cancel₀ hn2.ne']
  have hJ_sq : J_m * J_m = -1 := by
    rw [hJ_comb, hsq, ← hJ_comb, hnJ]; simp
  have hBIJ : normBilin I_m J_m = 0 := by
    rw [normBilin_comm, hJ_def, hY₂_def, normBilin_smul_left, sub_eq_add_neg,
      normBilin_add_left, ← neg_smul, normBilin_smul_left, ← ha₂₁_def,
      show normBilin I_m I_m = normForm I_m from rfl, hnI]
    ring
  have hJI : J_m * I_m = -(I_m * J_m) := by
    have h := hanti (r₁⁻¹) 0 0 (r₂⁻¹ * (-a₂₁ * r₁⁻¹)) r₂⁻¹ 0
    dsimp only at h
    rw [← hI_comb, ← hJ_comb, hBIJ] at h
    simp only [mul_zero, zero_smul] at h
    exact eq_neg_of_add_eq_zero_right h
  -- Third vector
  obtain ⟨a₃₁, ha₃₁_def⟩ : ∃ x : ℝ, x = normBilin X₃ I_m := ⟨_, rfl⟩
  obtain ⟨a₃₂, ha₃₂_def⟩ : ∃ x : ℝ, x = normBilin X₃ J_m := ⟨_, rfl⟩
  obtain ⟨Y₃, hY₃_def⟩ : ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M = X₃ - a₃₁ • I_m - a₃₂ • J_m := ⟨_, rfl⟩
  have hY₃_comb : Y₃ = (-a₃₁ * r₁⁻¹ - a₃₂ * (r₂⁻¹ * (-a₂₁ * r₁⁻¹))) • X₁ +
      (-a₃₂ * r₂⁻¹) • X₂ + (1 : ℝ) • X₃ := by
    rw [hY₃_def, hI_comb, hJ_comb]; module
  have hn3 : 0 < normForm Y₃ := by
    rw [hY₃_comb]; exact hnpos _ _ _ (Or.inr (Or.inr one_ne_zero))
  obtain ⟨r₃, hr₃_pos, hr₃_sq⟩ : ∃ r₃ : ℝ, 0 < r₃ ∧ r₃ ^ 2 = normForm Y₃ :=
    ⟨Real.sqrt (normForm Y₃), Real.sqrt_pos.mpr hn3, Real.sq_sqrt hn3.le⟩
  obtain ⟨K_m, hK_def⟩ : ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M = r₃⁻¹ • Y₃ := ⟨_, rfl⟩
  have hK_comb : K_m = (r₃⁻¹ * (-a₃₁ * r₁⁻¹ - a₃₂ * (r₂⁻¹ * (-a₂₁ * r₁⁻¹)))) • X₁ +
      (r₃⁻¹ * (-a₃₂ * r₂⁻¹)) • X₂ + r₃⁻¹ • X₃ := by
    rw [hK_def, hY₃_comb]; module
  have hnK : normForm K_m = 1 := by
    rw [hK_def, normForm_smul, inv_pow, hr₃_sq, inv_mul_cancel₀ hn3.ne']
  have hK_sq : K_m * K_m = -1 := by
    rw [hK_comb, hsq, ← hK_comb, hnK]; simp
  have hBIK : normBilin I_m K_m = 0 := by
    rw [normBilin_comm, hK_def, hY₃_def, normBilin_smul_left, sub_eq_add_neg, sub_eq_add_neg,
      normBilin_add_left, normBilin_add_left, ← neg_smul, ← neg_smul, normBilin_smul_left,
      normBilin_smul_left, normBilin_comm J_m I_m, hBIJ, ← ha₃₁_def,
      show normBilin I_m I_m = normForm I_m from rfl, hnI]
    ring
  have hBJK : normBilin J_m K_m = 0 := by
    rw [normBilin_comm, hK_def, hY₃_def, normBilin_smul_left, sub_eq_add_neg, sub_eq_add_neg,
      normBilin_add_left, normBilin_add_left, ← neg_smul, ← neg_smul, normBilin_smul_left,
      normBilin_smul_left, hBIJ, ← ha₃₂_def,
      show normBilin J_m J_m = normForm J_m from rfl, hnJ]
    ring
  have hKI : K_m * I_m = -(I_m * K_m) := by
    have h := hanti (r₁⁻¹) 0 0 (r₃⁻¹ * (-a₃₁ * r₁⁻¹ - a₃₂ * (r₂⁻¹ * (-a₂₁ * r₁⁻¹))))
      (r₃⁻¹ * (-a₃₂ * r₂⁻¹)) r₃⁻¹
    dsimp only at h
    rw [← hI_comb, ← hK_comb, hBIK] at h
    simp only [mul_zero, zero_smul] at h
    exact eq_neg_of_add_eq_zero_right h
  have hKJ : K_m * J_m = -(J_m * K_m) := by
    have h := hanti (r₂⁻¹ * (-a₂₁ * r₁⁻¹)) r₂⁻¹ 0
      (r₃⁻¹ * (-a₃₁ * r₁⁻¹ - a₃₂ * (r₂⁻¹ * (-a₂₁ * r₁⁻¹))))
      (r₃⁻¹ * (-a₃₂ * r₂⁻¹)) r₃⁻¹
    dsimp only at h
    rw [← hJ_comb, ← hK_comb, hBJK] at h
    simp only [mul_zero, zero_smul] at h
    exact eq_neg_of_add_eq_zero_right h
  -- Gram-Schmidt transition matrix from ![1, I_m, J_m, K_m] to ![1, X₁, X₂, X₃]
  have heq_gs : TensorEquiv (![1, X₁, X₂, X₃]) (![1, I_m, J_m, K_m]) := by
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0;
         0, r₁, 0, 0;
         0, a₂₁, r₂, 0;
         0, a₃₁, a₃₂, r₃]
    have hR : R.det ≠ 0 := by
      have hd : R.det = r₁ * r₂ * r₃ := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]
      exact mul_ne_zero (mul_ne_zero hr₁_pos.ne' hr₂_pos.ne') hr₃_pos.ne'
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k
    · simp [R, Fin.sum_univ_four]
    · simp [R, Fin.sum_univ_four, hI_def, smul_smul, mul_inv_cancel₀ hr₁_pos.ne']
    · simp [R, Fin.sum_univ_four, hJ_def, smul_smul, mul_inv_cancel₀ hr₂_pos.ne', hY₂_def]
    · simp [R, Fin.sum_univ_four, hK_def, smul_smul, mul_inv_cancel₀ hr₃_pos.ne', hY₃_def]
  -- Step 2: K_m = ± (I_m * J_m), and conjugate by the quaternion frame F
  have hpm := clifford_triple_eq_pm_prod I_m J_m K_m hI_sq hJ_sq hK_sq hJI hKI hKJ
  have hv0 : (e 0 : Fin 4 → ℝ) ≠ 0 := by
    intro h; have := congrFun h 0; norm_num [e] at this
  obtain ⟨hFdet, hIF, hJF, hKF⟩ := quaternion_frame_isUnit I_m J_m hI_sq hJ_sq hJI (e 0) hv0
  let F : Matrix (Fin 4) (Fin 4) ℝ :=
    fun r c => (![e 0, I_m *ᵥ e 0, J_m *ᵥ e 0, (I_m * J_m) *ᵥ e 0] : Fin 4 → Fin 4 → ℝ) c r
  change F.det ≠ 0 at hFdet
  change I_m * F = F * qL (e 1) at hIF
  change J_m * F = F * qL (e 2) at hJF
  change (I_m * J_m) * F = F * qL (e 3) at hKF
  have hFunit : IsUnit F.det := isUnit_iff_ne_zero.mpr hFdet
  have h1q : qL (e 0) = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [qL, quatLeft, e]
  have hIconj : I_m = F * qL (e 1) * F⁻¹ := by
    rw [← hIF, Matrix.mul_assoc, Matrix.mul_nonsing_inv F hFunit, Matrix.mul_one]
  have hJconj : J_m = F * qL (e 2) * F⁻¹ := by
    rw [← hJF, Matrix.mul_assoc, Matrix.mul_nonsing_inv F hFunit, Matrix.mul_one]
  have hKconj : I_m * J_m = F * qL (e 3) * F⁻¹ := by
    rw [← hKF, Matrix.mul_assoc, Matrix.mul_nonsing_inv F hFunit, Matrix.mul_one]
  refine tensorEquiv_trans heq_gs ?_
  rcases hpm with hpos | hneg
  · refine ⟨F, 1, hFdet, by simp, fun k => ?_⟩
    fin_cases k
    · simp [Matrix.one_apply, h1q, Matrix.mul_nonsing_inv F hFunit]
    · simpa [Matrix.one_apply] using hIconj
    · simpa [Matrix.one_apply] using hJconj
    · simpa [Matrix.one_apply, hpos] using hKconj
  · let S : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, -1]
    have hS : S.det ≠ 0 := by
      rw [Matrix.det_succ_row_zero]
      simp [S, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    refine ⟨F, S, hFdet, hS, fun k => ?_⟩
    fin_cases k
    · simp [S, Fin.sum_univ_four, h1q, Matrix.mul_nonsing_inv F hFunit]
    · simpa [S, Fin.sum_univ_four] using hIconj
    · simpa [S, Fin.sum_univ_four] using hJconj
    · simp [S, Fin.sum_univ_four, hneg, hKconj]

/-! ### Part 3: Case 2a — Defective Slice Reduction to Normal Form -/

private theorem defective_slice_conjugate_to_defectiveM
    (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hsq2 : (X ^ 2 + 1) ^ 2 = 0) (hne : X ^ 2 + 1 ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ P⁻¹ * X * P = defectiveM := by
  let N := X ^ 2 + 1
  have hN2 : N * N = 0 := by simpa [N, pow_two] using hsq2
  have hNX : N * X = X * N := by
    dsimp [N]; rw [add_mul, mul_add, one_mul, mul_one, pow_two, mul_assoc]
  have hex : ∃ i j : Fin 4, N i j ≠ 0 := by
    by_contra! hall; apply hne; ext i j; exact hall i j
  obtain ⟨i₀, j₀, hij⟩ := hex
  let v : Fin 4 → ℝ := e j₀
  let w : Fin 4 → ℝ := N *ᵥ v
  have hw : w ≠ 0 := by
    intro h0
    have hi := congrFun h0 i₀
    simp only [w, Matrix.mulVec, dotProduct, v, e, Pi.zero_apply] at hi
    have hcol : ∑ k : Fin 4, N i₀ k * (if k = j₀ then (1 : ℝ) else 0) = N i₀ j₀ := by simp
    rw [hcol] at hi; exact hij hi
  have hNw : N *ᵥ w = 0 := by
    dsimp [w]; rw [Matrix.mulVec_mulVec, hN2, Matrix.zero_mulVec]
  have hNXw : N *ᵥ (X *ᵥ w) = 0 := by
    rw [Matrix.mulVec_mulVec, hNX, ← Matrix.mulVec_mulVec, hNw, Matrix.mulVec_zero]
  have hNXv : N *ᵥ (X *ᵥ v) = X *ᵥ w := by
    dsimp [w]; rw [Matrix.mulVec_mulVec, hNX, ← Matrix.mulVec_mulVec]
  have hX2w : X *ᵥ (X *ᵥ w) = -w := by
    have h1 : (X ^ 2 + 1) *ᵥ w = 0 := hNw
    rw [Matrix.add_mulVec, pow_two, ← Matrix.mulVec_mulVec, Matrix.one_mulVec] at h1
    exact eq_neg_of_add_eq_zero_left h1
  have hX2v : X *ᵥ (X *ᵥ v) = w - v := by
    have h1 : (X ^ 2 + 1) *ᵥ v = w := rfl
    rw [Matrix.add_mulVec, pow_two, ← Matrix.mulVec_mulVec, Matrix.one_mulVec] at h1
    exact eq_sub_of_add_eq h1
  let c₀ : Fin 4 → ℝ := (-(1 / 2 : ℝ)) • (X *ᵥ w)
  let c₁ : Fin 4 → ℝ := (1 / 2 : ℝ) • w
  let c₂ : Fin 4 → ℝ := v
  let c₃ : Fin 4 → ℝ := X *ᵥ v + (1 / 2 : ℝ) • (X *ᵥ w)
  let P : Matrix (Fin 4) (Fin 4) ℝ :=
    fun r c => (![c₀, c₁, c₂, c₃] : Fin 4 → Fin 4 → ℝ) c r
  have hlin_w (a b : ℝ) (hab : a • w + b • (X *ᵥ w) = 0) : a = 0 ∧ b = 0 := by
    have h1 := congrArg (fun u => (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) - b • X) *ᵥ u) hab
    simp only [Matrix.mulVec_zero, Matrix.sub_mulVec, Matrix.mulVec_add,
      Matrix.smul_mulVec, Matrix.mulVec_smul, Matrix.one_mulVec, hX2w, smul_neg] at h1
    have h2 : (a ^ 2 + b ^ 2) • w = 0 := by
      ext i
      have hi := congrFun h1 i
      simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.neg_apply,
        Pi.zero_apply, smul_eq_mul] at hi ⊢
      linarith
    obtain ⟨idx, hidx⟩ := Function.ne_iff.mp hw
    have hsum : a ^ 2 + b ^ 2 = 0 :=
      (mul_eq_zero.mp (by simpa using congrFun h2 idx)).resolve_right hidx
    exact ⟨by nlinarith [sq_nonneg b], by nlinarith [sq_nonneg a]⟩
  have hPunit : IsUnit P := by
    apply Matrix.linearIndependent_col_iff_isUnit.mp
    apply Fintype.linearIndependent_iff.mpr
    intro a ha j
    change (∑ l : Fin 4, a l • (![c₀, c₁, c₂, c₃] : Fin 4 → _) l) = 0 at ha
    have hsum : a 0 • c₀ + a 1 • c₁ + a 2 • c₂ + a 3 • c₃ = 0 := by
      simpa [Fin.sum_univ_four] using ha
    have hNapp := congrArg (fun u => N *ᵥ u) hsum
    simp only [Matrix.mulVec_zero, Matrix.mulVec_add, Matrix.mulVec_smul,
      c₀, c₁, c₂, c₃, hNw, hNXw, hNXv, smul_zero, add_zero, zero_add] at hNapp
    have h23 : a 2 • w + a 3 • (X *ᵥ w) = 0 := by simpa [w] using hNapp
    obtain ⟨ha2, ha3⟩ := hlin_w (a 2) (a 3) h23
    rw [ha2, ha3, zero_smul, zero_smul, add_zero, add_zero] at hsum
    have h01 : ((1 / 2 : ℝ) * a 1) • w + (-(1 / 2 : ℝ) * a 0) • (X *ᵥ w) = 0 := by
      ext i
      have hi := congrFun hsum i
      simp only [c₀, c₁, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢
      linarith
    obtain ⟨hb1, hb0⟩ := hlin_w _ _ h01
    fin_cases j
    · change a 0 = 0; linarith
    · change a 1 = 0; linarith
    · exact ha2
    · exact ha3
  have hPdet : P.det ≠ 0 := isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det P).mp hPunit)
  have hXP : X * P = P * defectiveM := by
    ext r c
    change (X *ᵥ (![c₀, c₁, c₂, c₃] : Fin 4 → _) c) r = ∑ k : Fin 4, P r k * defectiveM k c
    fin_cases c
    · change (X *ᵥ c₀) r = ∑ k : Fin 4, P r k * defectiveM k 0
      simp [c₀, c₁, P, defectiveM, Matrix.mulVec_neg, Matrix.mulVec_smul, hX2w, Fin.sum_univ_four]
    · change (X *ᵥ c₁) r = ∑ k : Fin 4, P r k * defectiveM k 1
      simp [c₀, c₁, P, defectiveM, Matrix.mulVec_smul, Fin.sum_univ_four]
    · change (X *ᵥ c₂) r = ∑ k : Fin 4, P r k * defectiveM k 2
      simp [c₀, c₂, c₃, P, defectiveM, Fin.sum_univ_four]
    · change (X *ᵥ c₃) r = ∑ k : Fin 4, P r k * defectiveM k 3
      simp [c₁, c₂, c₃, P, defectiveM, Matrix.mulVec_add, Matrix.mulVec_smul, hX2v, hX2w,
        Fin.sum_univ_four]
      ring
  refine ⟨P, hPdet, ?_⟩
  rw [Matrix.mul_assoc, hXP, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mul]

private theorem extend_basis_fin3 (x₀ y₀ z₀ : ℝ) (hne : x₀ ≠ 0 ∨ y₀ ≠ 0 ∨ z₀ ≠ 0) :
    ∃ A : Matrix (Fin 3) (Fin 3) ℝ, A.det ≠ 0 ∧ A 0 0 = x₀ ∧ A 0 1 = y₀ ∧ A 0 2 = z₀ := by
  by_cases hx : x₀ ≠ 0
  · refine ⟨!![x₀, y₀, z₀; 0, 1, 0; 0, 0, 1], ?_, rfl, rfl, rfl⟩
    simp [Matrix.det_fin_three, hx]
  · by_cases hy : y₀ ≠ 0
    · refine ⟨!![x₀, y₀, z₀; 1, 0, 0; 0, 0, 1], ?_, rfl, rfl, rfl⟩
      simp [Matrix.det_fin_three, hy]
    · have hz : z₀ ≠ 0 := by tauto
      refine ⟨!![x₀, y₀, z₀; 1, 0, 0; 0, 1, 0], ?_, rfl, rfl, rfl⟩
      simp [Matrix.det_fin_three, hz]

private theorem defectiveM_orthog_lower_left
    (Y : Matrix (Fin 4) (Fin 4) ℝ)
    (htr : Y.trace = 0) (horth : (defectiveM * Y).trace = 0)
    (htr3 : ∀ s : ℝ, ((s • defectiveM + Y) * (s • defectiveM + Y) * (s • defectiveM + Y)).trace = 0)
    (hdet : ∀ s : ℝ, (s • defectiveM + Y).det = (normForm (s • defectiveM + Y)) ^ 2) :
    Y 2 1 = Y 3 0 ∧ Y 2 0 + Y 3 1 = 0 := by
  -- 1. Extract s^2 coefficient of tr((s M + Y)^3) = 0
  have h1 := htr3 1
  have hm1 := htr3 (-1)
  have h0 := htr3 0
  have htr_M2Y : (defectiveM * defectiveM * Y).trace = 0 := by
    have hexp (s : ℝ) :
        ((s • defectiveM + Y) * (s • defectiveM + Y) * (s • defectiveM + Y)).trace =
          s ^ 3 * (defectiveM * defectiveM * defectiveM).trace +
          3 * s ^ 2 * (defectiveM * defectiveM * Y).trace +
          3 * s * (defectiveM * Y * Y).trace +
          (Y * Y * Y).trace := by
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
        Matrix.trace_add, Matrix.trace_smul, smul_eq_mul]
      have hc1 : (defectiveM * Y * defectiveM).trace = (defectiveM * defectiveM * Y).trace := by
        rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
      have hc2 : (Y * defectiveM * defectiveM).trace = (defectiveM * defectiveM * Y).trace := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm]
      have hc3 : (Y * defectiveM * Y).trace = (defectiveM * Y * Y).trace := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm, Matrix.mul_assoc]
      have hc4 : (Y * Y * defectiveM).trace = (defectiveM * Y * Y).trace := by
        rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
      rw [hc1, hc2, hc3, hc4]; ring
    rw [hexp 1] at h1; rw [hexp (-1)] at hm1; rw [hexp 0] at h0
    linarith
  have h21_30 : Y 2 1 = Y 3 0 := by
    have hcalc : (defectiveM * defectiveM * Y).trace + Y.trace = 2 * Y 2 1 - 2 * Y 3 0 := by
      simp [defectiveM, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four]
      ring
    linarith
  -- 2. Extract s^3 coefficient of det(s M + Y) = (s^2 + normForm Y)^2
  have hnorm_s (s : ℝ) : normForm (s • defectiveM + Y) = s ^ 2 + normForm Y := by
    rw [normForm_add, normForm_smul]
    have hm : normForm defectiveM = 1 := by
      norm_num [normForm, defectiveM, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four]
    have hb : normBilin (s • defectiveM) Y = 0 := by
      rw [normBilin_smul_left]; unfold normBilin; rw [horth]; ring
    rw [hm, hb]; ring
  have hdet_poly (s : ℝ) :
      (s • defectiveM + Y).det =
        s ^ 4 + (2 * (Y 2 0 + Y 3 1) - (defectiveM * Y).trace) * s ^ 3 +
        (((1 : ℝ) • defectiveM + Y).det + ((-1 : ℝ) • defectiveM + Y).det - 2 - 2 * Y.det) / 2 * s ^ 2 +
        (((1 : ℝ) • defectiveM + Y).det - ((-1 : ℝ) • defectiveM + Y).det -
          2 * (2 * (Y 2 0 + Y 3 1) - (defectiveM * Y).trace)) / 2 * s + Y.det := by
    -- Direct degree-4 identity in s: evaluate det via det_succ_row_zero
    have hcoeff3 : ∀ t : ℝ,
        (t • defectiveM + Y).det - (((1 : ℝ) • defectiveM + Y).det + ((-1 : ℝ) • defectiveM + Y).det) / 2 * t ^ 2 -
        (((1 : ℝ) • defectiveM + Y).det - ((-1 : ℝ) • defectiveM + Y).det) / 2 * t +
        (t ^ 2 - 1) * Y.det - (t ^ 4 - t ^ 2) =
        (t ^ 3 - t) * (2 * (Y 2 0 + Y 3 1) - (defectiveM * Y).trace) := by
      intro t
      repeat rw [Matrix.det_succ_row_zero]
      simp [defectiveM, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
        Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
      ring
    linarith [hcoeff3 s]
  have hd2 := hdet 2
  have hd1 := hdet 1
  have hdm1 := hdet (-1)
  have hd0 := hdet 0
  rw [hdet_poly 2, hnorm_s 2] at hd2
  rw [hnorm_s 1] at hd1
  rw [hnorm_s (-1)] at hdm1
  rw [zero_smul, zero_add] at hd0
  have hsum20 : Y 2 0 + Y 3 1 = 0 := by
    rw [hd1, hdm1, hd0, horth] at hd2
    ring_nf at hd2
    linarith
  exact ⟨h21_30, hsum20⟩

private theorem lower_left_bijection
    (U₁ U₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivisionFourSpace defectiveM U₁ U₂)
    (hll1 : U₁ 2 1 = U₁ 3 0 ∧ U₁ 2 0 + U₁ 3 1 = 0)
    (hll2 : U₂ 2 1 = U₂ 3 0 ∧ U₂ 2 0 + U₂ 3 1 = 0) :
    U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0 ≠ 0 := by
  intro hdet0
  have hex : ∃ y₁ y₂ : ℝ, (y₁ ≠ 0 ∨ y₂ ≠ 0) ∧
      y₁ * U₁ 2 0 + y₂ * U₂ 2 0 = 0 ∧ y₁ * U₁ 2 1 + y₂ * U₂ 2 1 = 0 := by
    by_cases h10 : U₁ 2 0 ≠ 0
    · exact ⟨-U₂ 2 0, U₁ 2 0, Or.inr h10, by ring, by linarith⟩
    · push Not at h10
      by_cases h11 : U₁ 2 1 ≠ 0
      · have h20 : U₂ 2 0 = 0 := by
          rw [h10, zero_mul, zero_sub, neg_eq_zero] at hdet0
          exact (mul_eq_zero.mp hdet0).resolve_left h11
        exact ⟨-U₂ 2 1, U₁ 2 1, Or.inr h11, by simp [h10, h20], by ring⟩
      · push Not at h11
        exact ⟨1, 0, Or.inl one_ne_zero, by simp [h10], by simp [h11]⟩
  obtain ⟨y₁, y₂, hyne, hz0, hz1⟩ := hex
  let Y := y₁ • U₁ + y₂ • U₂
  have hY20 : Y 2 0 = 0 := by simpa [Y] using hz0
  have hY21 : Y 2 1 = 0 := by simpa [Y] using hz1
  have hY30 : Y 3 0 = 0 := by
    have : Y 3 0 = y₁ * U₁ 3 0 + y₂ * U₂ 3 0 := by simp [Y]
    rw [this, ← hll1.1, ← hll2.1]; exact hz1
  have hY31 : Y 3 1 = 0 := by
    have : Y 3 1 = y₁ * U₁ 3 1 + y₂ * U₂ 3 1 := by simp [Y]
    rw [this]; linear_combination y₁ * hll1.2 + y₂ * hll2.2 - hz0
  let er := (Y 0 0 + Y 1 1) / 2
  let ei := (Y 1 0 - Y 0 1) / 2
  let epr := (Y 0 0 - Y 1 1) / 2
  let epi := (Y 0 1 + Y 1 0) / 2
  let r := -er + Real.sqrt (epr ^ 2 + epi ^ 2)
  let s := -ei
  have hsq : Real.sqrt (epr ^ 2 + epi ^ 2) ^ 2 = epr ^ 2 + epi ^ 2 :=
    Real.sq_sqrt (by positivity)
  have hdet_zero : (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • defectiveM + y₁ • U₁ + y₂ • U₂).det = 0 := by
    have hcomb : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • defectiveM + y₁ • U₁ + y₂ • U₂ =
        r • 1 + s • defectiveM + Y := by dsimp [Y]; abel
    rw [hcomb]
    have hblock : (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • defectiveM + Y).det =
        ((r + Y 0 0) * (r + Y 1 1) - (-s + Y 0 1) * (s + Y 1 0)) *
        ((r + Y 2 2) * (r + Y 3 3) - (-s + Y 2 3) * (s + Y 3 2)) := by
      have hM : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • defectiveM + Y =
          !![r + Y 0 0, -s + Y 0 1, s + Y 0 2, Y 0 3;
             s + Y 1 0, r + Y 1 1, Y 1 2, s + Y 1 3;
             0, 0, r + Y 2 2, -s + Y 2 3;
             0, 0, s + Y 3 2, r + Y 3 3] := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [defectiveM, hY20, hY21, hY30, hY31]
      rw [hM, Matrix.det_succ_row_zero]
      simp [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hblock]
    have htl : (r + Y 0 0) * (r + Y 1 1) - (-s + Y 0 1) * (s + Y 1 0) = 0 := by
      dsimp only [r, s, er, ei, epr, epi] at hsq ⊢
      linear_combination hsq
    rw [htl, zero_mul]
  exact hdiv r s y₁ y₂ (by rcases hyne with h | h; exact Or.inr (Or.inr (Or.inl h)); exact Or.inr (Or.inr (Or.inr h))) hdet_zero

/-- Centralizer element `[[conf(α), conf(β)], [0, conf(α)]]` of `defectiveM`. -/
private def centralizerMat (ar ai br bi : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ar, -ai, br, -bi;
     ai,  ar, bi,  br;
      0,   0, ar, -ai;
      0,   0, ai,  ar]

private theorem centralizerMat_det (ar ai br bi : ℝ) :
    (centralizerMat ar ai br bi).det = (ar ^ 2 + ai ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [centralizerMat, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem centralizerMat_comm_defectiveM (ar ai br bi : ℝ) :
    centralizerMat ar ai br bi * defectiveM = defectiveM * centralizerMat ar ai br bi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [centralizerMat, defectiveM, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private theorem centralizerMat_conj_defectiveM (ar ai br bi : ℝ) (h : ar ^ 2 + ai ^ 2 ≠ 0) :
    centralizerMat ar ai br bi * defectiveM * (centralizerMat ar ai br bi)⁻¹ = defectiveM := by
  rw [centralizerMat_comm_defectiveM, Matrix.mul_assoc,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr (by rw [centralizerMat_det]; exact pow_ne_zero 2 h)),
    Matrix.mul_one]

/-- Real 4×4 matrix `Y_ζ` in normal form with 9 complex parameters (and `e'₁ = 0`). -/
private def normalFormY (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ζ : ℂ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  let e := eps1 * ζ + eps2 * star ζ
  let ep := ep2 * star ζ
  let b := b1 * ζ + b2 * star ζ
  let bp := bp1 * ζ + bp2 * star ζ
  let gp := gp1 * ζ + gp2 * star ζ
  !![e.re + ep.re, -e.im + ep.im, b.re + bp.re, -b.im + bp.im;
     e.im + ep.im,  e.re - ep.re, b.im + bp.im,  b.re - bp.re;
     ζ.re,          ζ.im,         -e.re + gp.re, e.im + gp.im;
     ζ.im,         -ζ.re,         -e.im + gp.im, -e.re - gp.re]

/-- Extract the 9 complex parameters from a pair `(Y₁, Y₂)` normalized with
`(Y₁)₂₁ = K`, `(Y₂)₂₁ = L`, `tr = 0`, `tr(defectiveM * ·) = 0`, and `e'₁ = 0`. -/
private theorem extract_normalForm_params
    (Y₁ Y₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : Y₁.trace = 0) (htr2 : Y₂.trace = 0)
    (horth1 : (defectiveM * Y₁).trace = 0) (horth2 : (defectiveM * Y₂).trace = 0)
    (hll1 : Y₁ 2 0 = 1 ∧ Y₁ 2 1 = 0 ∧ Y₁ 3 0 = 0 ∧ Y₁ 3 1 = -1)
    (hll2 : Y₂ 2 0 = 0 ∧ Y₂ 2 1 = 1 ∧ Y₂ 3 0 = 1 ∧ Y₂ 3 1 = 0)
    (hep1_r : (Y₁ 0 0 - Y₁ 1 1) + (Y₂ 0 1 + Y₂ 1 0) = 0)
    (hep1_i : (Y₁ 0 1 + Y₁ 1 0) - (Y₂ 0 0 - Y₂ 1 1) = 0) :
    ∃ eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ,
      Y₁ = normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 ∧
      Y₂ = normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I := by
  -- Helper: from values f(1) = w₁ and f(i) = w₂ of an ℝ-linear map ℂ → ℂ,
  -- f(ζ) = ((w₁ - i w₂)/2) ζ + ((w₁ + i w₂)/2) ζ̄
  let mkC (x y : ℝ) : ℂ := ⟨x, y⟩
  let e_1 := mkC ((Y₁ 0 0 + Y₁ 1 1) / 2) ((Y₁ 1 0 - Y₁ 0 1) / 2)
  let e_i := mkC ((Y₂ 0 0 + Y₂ 1 1) / 2) ((Y₂ 1 0 - Y₂ 0 1) / 2)
  let ep_1 := mkC ((Y₁ 0 0 - Y₁ 1 1) / 2) ((Y₁ 0 1 + Y₁ 1 0) / 2)
  let b_1 := mkC ((Y₁ 0 2 + Y₁ 1 3) / 2) ((Y₁ 1 2 - Y₁ 0 3) / 2)
  let b_i := mkC ((Y₂ 0 2 + Y₂ 1 3) / 2) ((Y₂ 1 2 - Y₂ 0 3) / 2)
  let bp_1 := mkC ((Y₁ 0 2 - Y₁ 1 3) / 2) ((Y₁ 0 3 + Y₁ 1 2) / 2)
  let bp_i := mkC ((Y₂ 0 2 - Y₂ 1 3) / 2) ((Y₂ 0 3 + Y₂ 1 2) / 2)
  let gp_1 := mkC ((Y₁ 2 2 - Y₁ 3 3) / 2) ((Y₁ 2 3 + Y₁ 3 2) / 2)
  let gp_i := mkC ((Y₂ 2 2 - Y₂ 3 3) / 2) ((Y₂ 2 3 + Y₂ 3 2) / 2)
  refine ⟨(e_1 - Complex.I * e_i) / 2, (e_1 + Complex.I * e_i) / 2,
          ep_1,
          (b_1 - Complex.I * b_i) / 2, (b_1 + Complex.I * b_i) / 2,
          (bp_1 - Complex.I * bp_i) / 2, (bp_1 + Complex.I * bp_i) / 2,
          (gp_1 - Complex.I * gp_i) / 2, (gp_1 + Complex.I * gp_i) / 2, ?_, ?_⟩
  · have htr1' : Y₁ 0 0 + Y₁ 1 1 + Y₁ 2 2 + Y₁ 3 3 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htr1
    have horth1' : -Y₁ 1 0 + Y₁ 0 1 + Y₁ 2 0 + Y₁ 3 1 - Y₁ 3 2 + Y₁ 2 3 = 0 := by
      simp only [defectiveM, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at horth1
      linarith
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [normalFormY, mkC, e_1, e_i, ep_1, b_1, b_i, bp_1, bp_i, gp_1, gp_i,
        hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2] <;>
      linarith
  · have htr2' : Y₂ 0 0 + Y₂ 1 1 + Y₂ 2 2 + Y₂ 3 3 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htr2
    have horth2' : -Y₂ 1 0 + Y₂ 0 1 + Y₂ 2 0 + Y₂ 3 1 - Y₂ 3 2 + Y₂ 2 3 = 0 := by
      simp only [defectiveM, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at horth2
      linarith
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [normalFormY, mkC, e_1, e_i, ep_1, b_1, b_i, bp_1, bp_i, gp_1, gp_i,
        hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2] <;>
      linarith

/-- Centralizer conjugation killing `e'₁` while preserving `defectiveM`, `(Y₁)₂₁ = K`, `(Y₂)₂₁ = L`. -/
private theorem kill_ep1_by_centralizer
    (V₁ V₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hll1 : V₁ 2 0 = 1 ∧ V₁ 2 1 = 0 ∧ V₁ 3 0 = 0 ∧ V₁ 3 1 = -1)
    (hll2 : V₂ 2 0 = 0 ∧ V₂ 2 1 = 1 ∧ V₂ 3 0 = 1 ∧ V₂ 3 1 = 0) :
    let br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
    let bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
    let Q := centralizerMat 1 0 br bi
    let Y₁ := Q * V₁ * Q⁻¹
    let Y₂ := Q * V₂ * Q⁻¹
    Q.det = 1 ∧ Q * defectiveM * Q⁻¹ = defectiveM ∧
    (Y₁ 2 0 = 1 ∧ Y₁ 2 1 = 0 ∧ Y₁ 3 0 = 0 ∧ Y₁ 3 1 = -1) ∧
    (Y₂ 2 0 = 0 ∧ Y₂ 2 1 = 1 ∧ Y₂ 3 0 = 1 ∧ Y₂ 3 1 = 0) ∧
    ((Y₁ 0 0 - Y₁ 1 1) + (Y₂ 0 1 + Y₂ 1 0) = 0) ∧
    ((Y₁ 0 1 + Y₁ 1 0) - (Y₂ 0 0 - Y₂ 1 1) = 0) := by
  dsimp only
  set br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
  set bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
  set Q := centralizerMat 1 0 br bi
  have hQinv : Q⁻¹ = centralizerMat 1 0 (-br) (-bi) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Q, centralizerMat, Matrix.mul_apply, Fin.sum_univ_four]
  have hQdet : Q.det = 1 := by rw [centralizerMat_det]; norm_num
  refine ⟨hQdet, centralizerMat_conj_defectiveM 1 0 br bi (by norm_num), ?_, ?_, ?_, ?_⟩
  · rw [hQinv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp [Q, centralizerMat, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2]
  · rw [hQinv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp [Q, centralizerMat, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2]
  · rw [hQinv]
    simp [Q, centralizerMat, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
      hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2, hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2, br, bi]
    ring
  · rw [hQinv]
    simp [Q, centralizerMat, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
      hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2, hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2, br, bi]
    ring

/-- Unit complex square root: for any nonzero `z : ℂ`, there exists `u : ℂ` with
`u * star u = 1` and `u ^ 2 = z / ‖z‖` (real-algebraic, no trig). -/
private theorem exists_unit_complex_sqrt (z : ℂ) (hz : z ≠ 0) :
    ∃ ur ui : ℝ, ur ^ 2 + ui ^ 2 = 1 ∧
      (⟨ur, ui⟩ : ℂ) ^ 2 * star z = ((Real.sqrt (Complex.normSq z) : ℝ) : ℂ) := by
  let r := Real.sqrt (Complex.normSq z)
  have hns : 0 < Complex.normSq z := Complex.normSq_pos.mpr hz
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hns
  have hr_sq : r ^ 2 = z.re ^ 2 + z.im ^ 2 := by
    have := Real.sq_sqrt hns.le
    simpa [r, Complex.normSq_apply, sq] using this
  have hX_le : |z.re| ≤ r := by
    have h1 : |z.re| ^ 2 ≤ r ^ 2 := by rw [sq_abs, hr_sq]; nlinarith [sq_nonneg z.im]
    nlinarith [abs_nonneg z.re]
  have hp1 : 0 ≤ (r + z.re) / (2 * r) := div_nonneg (by linarith [neg_abs_le z.re]) (by linarith)
  have hp2 : 0 ≤ (r - z.re) / (2 * r) := div_nonneg (by linarith [le_abs_self z.re]) (by linarith)
  let ur := Real.sqrt ((r + z.re) / (2 * r))
  let sgn : ℝ := if 0 ≤ z.im then 1 else -1
  let ui := sgn * Real.sqrt ((r - z.re) / (2 * r))
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  have hur_sq : ur ^ 2 = (r + z.re) / (2 * r) := Real.sq_sqrt hp1
  have hui_sq : ui ^ 2 = (r - z.re) / (2 * r) := by
    dsimp [ui]; rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hp2]
  have hprod : 2 * ur * ui = z.im / r := by
    dsimp only [ur, ui]
    have hmul : Real.sqrt ((r + z.re) / (2 * r)) * Real.sqrt ((r - z.re) / (2 * r)) =
        Real.sqrt (((r + z.re) / (2 * r)) * ((r - z.re) / (2 * r))) :=
      (Real.sqrt_mul hp1 _).symm
    have heq : ((r + z.re) / (2 * r)) * ((r - z.re) / (2 * r)) = (z.im / (2 * r)) ^ 2 := by
      field_simp [hr_pos.ne']
      linear_combination hr_sq
    calc
      2 * Real.sqrt ((r + z.re) / (2 * r)) * (sgn * Real.sqrt ((r - z.re) / (2 * r)))
          = sgn * (2 * Real.sqrt ((z.im / (2 * r)) ^ 2)) := by rw [← heq, ← hmul]; ring
      _ = sgn * (2 * |z.im / (2 * r)|) := by rw [Real.sqrt_sq_eq_abs]
      _ = sgn * (|z.im| / r) := by
            rw [abs_div, abs_of_pos (by linarith : 0 < 2 * r)]; field_simp [hr_pos.ne']
      _ = z.im / r := by
            dsimp [sgn]; split_ifs with him
            · rw [one_mul, abs_of_nonneg him]
            · rw [abs_of_neg (not_le.mp him)]; ring
  refine ⟨ur, ui, ?_, ?_⟩
  · rw [hur_sq, hui_sq]; field_simp [hr_pos.ne']; ring
  · apply Complex.ext
    · simp only [sq, Complex.mul_re, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im, Complex.ofReal_re]
      have h1 : (ur * ur - ui * ui) * z.re - (ur * ui + ui * ur) * (-z.im) =
          (ur ^ 2 - ui ^ 2) * z.re + (2 * ur * ui) * z.im := by ring
      rw [h1, hur_sq, hui_sq, hprod]
      field_simp [hr_pos.ne']
      linarith [hr_sq]
    · simp only [sq, Complex.mul_re, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im, Complex.ofReal_im]
      have h2 : (ur * ur - ui * ui) * (-z.im) + (ur * ui + ui * ur) * z.re =
          -(ur ^ 2 - ui ^ 2) * z.im + (2 * ur * ui) * z.re := by ring
      rw [h2, hur_sq, hui_sq, hprod]
      field_simp [hr_pos.ne']
      ring

/-- Rotation gauge `Q = centralizerMat ur ui 0 0` (`ur^2 + ui^2 = 1`) transforms
`normalFormY` to a new `normalFormY` with `eps1' = eps1 * star w`, `eps2' = eps2 * w`,
`bp1' = bp1`, `gp1' = gp1` (`w = u^2`), still preserving `defectiveM` and `e'₁ = 0`. -/
private theorem rotate_normalForm
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ur ui : ℝ) (hu : ur ^ 2 + ui ^ 2 = 1) :
    let u : ℂ := ⟨ur, ui⟩
    let w : ℂ := u ^ 2
    let Y₁' := normalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) 1
    let Y₂' := normalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) Complex.I
    TensorEquiv
      (![1, defectiveM, normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
         normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I])
      (![1, defectiveM, Y₁', Y₂']) := by
  dsimp only
  let u : ℂ := ⟨ur, ui⟩
  let w : ℂ := u ^ 2
  let Y₁' := normalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
    (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) 1
  let Y₂' := normalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
    (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) Complex.I
  change TensorEquiv
    (![1, defectiveM, normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
       normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I])
    (![1, defectiveM, Y₁', Y₂'])
  have hw_re : w.re = ur ^ 2 - ui ^ 2 := by simp [w, u, sq]
  have hw_im : w.im = 2 * ur * ui := by simp [w, u, sq]; ring
  have hw_norm : w.re ^ 2 + w.im ^ 2 = 1 := by
    rw [hw_re, hw_im]; linear_combination (ur ^ 2 + ui ^ 2 + 1) * hu
  let Q := centralizerMat ur ui 0 0
  have hQdet : Q.det = 1 := by rw [centralizerMat_det, hu]; norm_num
  have hQinv : Q⁻¹ = centralizerMat ur (-ui) 0 0 := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Q, centralizerMat, Matrix.mul_apply, Fin.sum_univ_four] <;>
      first | linear_combination hu | ring
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       0, 0, w.re, w.im;
       0, 0, -w.im, w.re]
  have hRdet : R.det = 1 := by
    rw [Matrix.det_succ_row_zero]
    simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    linear_combination hw_norm
  have hQinv_det : Q⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, hQdet]; simp
  have hQinv_inv : (Q⁻¹)⁻¹ = Q := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr (by rw [hQdet]; norm_num))
  have hu2 : ur ^ 2 = 1 - ui ^ 2 := by linarith
  have hu3 : ur ^ 3 = ur * (1 - ui ^ 2) := by rw [show ur ^ 3 = ur * ur ^ 2 by ring, hu2]
  have hu4 : ur ^ 4 = (1 - ui ^ 2) ^ 2 := by rw [show ur ^ 4 = (ur ^ 2) ^ 2 by ring, hu2]
  have hu5 : ur ^ 5 = ur * (1 - ui ^ 2) ^ 2 := by rw [show ur ^ 5 = ur * (ur ^ 2) ^ 2 by ring, hu2]
  have hu6 : ur ^ 6 = (1 - ui ^ 2) ^ 3 := by rw [show ur ^ 6 = (ur ^ 2) ^ 3 by ring, hu2]
  have hu7 : ur ^ 7 = ur * (1 - ui ^ 2) ^ 3 := by rw [show ur ^ 7 = ur * (ur ^ 2) ^ 3 by ring, hu2]
  have hu8 : ur ^ 8 = (1 - ui ^ 2) ^ 4 := by rw [show ur ^ 8 = (ur ^ 2) ^ 4 by ring, hu2]
  refine ⟨Q⁻¹, R, hQinv_det, by rw [hRdet]; norm_num, fun k => ?_⟩
  rw [hQinv_inv]
  fin_cases k
  · simp [R, Fin.sum_univ_four, Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr (by rw [hQdet]; norm_num))]
  · have hsum1 : (∑ h : Fin 4, R 1 h • (![1, defectiveM, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) = defectiveM := by
      simp [R, Fin.sum_univ_four]
    change defectiveM = Q⁻¹ * (∑ h : Fin 4, R 1 h • (![1, defectiveM, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) * Q
    rw [hsum1]
    dsimp only [Q]
    rw [Matrix.mul_assoc, ← centralizerMat_comm_defectiveM, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul (centralizerMat ur ui 0 0) (isUnit_iff_ne_zero.mpr (by rw [centralizerMat_det, hu]; norm_num)),
      Matrix.one_mul]
  · rw [hQinv]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [R, Q, centralizerMat, normalFormY, Y₁', Y₂', Fin.sum_univ_four, Matrix.mul_apply,
        w, u, sq] <;>
      ring_nf <;> simp only [hu2, hu4, hu6, hu8] <;> ring
  · rw [hQinv]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [R, Q, centralizerMat, normalFormY, Y₁', Y₂', Fin.sum_univ_four, Matrix.mul_apply,
        w, u, sq] <;>
      ring_nf <;> simp only [hu2, hu4, hu6, hu8] <;> ring

/-! ### Part 4: Complexification `T(s, p, q)`, Polynomial Extension, and Branches I–IV -/

/-- Complexified normal-form matrix `T(s, p, q)` over any `ℂ`-algebra `R`. -/
private def Tmat {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) :
    Matrix (Fin 4) (Fin 4) R :=
  let c := algebraMap ℂ R
  let e := c eps1 * p + c eps2 * q
  let ec := c (star eps2) * p + c (star eps1) * q
  let ep := c ep2 * q
  let epc := c (star ep2) * p
  let b := c b1 * p + c b2 * q
  let bc := c (star b2) * p + c (star b1) * q
  let bp := c bp1 * p + c bp2 * q
  let bpc := c (star bp2) * p + c (star bp1) * q
  let gp := c gp1 * p + c gp2 * q
  let gpc := c (star gp2) * p + c (star gp1) * q
  !![c Complex.I * s + e,   ep,                    s + b,   bp;
     epc,                   -(c Complex.I) * s + ec, bpc,     s + bc;
     0,                     p,                     c Complex.I * s - e, gp;
     q,                     0,                     gpc,     -(c Complex.I) * s - ec]

private def PpolyR {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) : R :=
  let T := Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q
  (T * T * T).trace

private def QpolyR {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) : R :=
  let T := Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q
  16 * T.det - ((T * T).trace) ^ 2

private def Ppoly (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q : ℂ) : ℂ :=
  PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q

private def Qpoly (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q : ℂ) : ℂ :=
  QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q

private def Cmat : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1,  Complex.I, 0, 0;
     1, -Complex.I, 0, 0;
     0,  0,         1,  Complex.I;
     0,  0,         1, -Complex.I]

private def Cinv : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1/2, 1/2, 0, 0;
     -Complex.I/2, Complex.I/2, 0, 0;
     0, 0, 1/2, 1/2;
     0, 0, -Complex.I/2, Complex.I/2]

private theorem I_pow3 : (Complex.I : ℂ) ^ 3 = -Complex.I := by
  rw [show (3 : ℕ) = 2 + 1 from rfl, pow_succ, Complex.I_sq]; ring

private theorem I_pow4 : (Complex.I : ℂ) ^ 4 = 1 := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, Complex.I_sq]; ring

private theorem star_I_eq : star (Complex.I : ℂ) = -Complex.I := by
  simp

private theorem star_I_div2 : star (Complex.I / 2 : ℂ) = -Complex.I / 2 := by
  simp

private theorem star_ofReal_eq (r : ℝ) : star (r : ℂ) = (r : ℂ) := by
  simp

private theorem Cmat_mul_Cinv : Cmat * Cinv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Cmat, Cinv, Matrix.mul_apply, Fin.sum_univ_four] <;>
    ring_nf <;> norm_num [Complex.I_sq]

private theorem Cinv_mul_Cmat : Cinv * Cmat = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Cmat, Cinv, Matrix.mul_apply, Fin.sum_univ_four] <;>
    ring_nf <;> norm_num [Complex.I_sq]

private theorem Cmat_conj_normalForm
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s pr qr : ℝ) :
    let Y₁ := normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1
    let Y₂ := normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I
    let Mreal := s • defectiveM + pr • Y₁ + qr • Y₂
    Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv =
      Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    apply Complex.ext <;>
    simp [Cmat, Cinv, Tmat, defectiveM, normalFormY, Matrix.mul_apply,
      Matrix.vecMul, dotProduct, Matrix.map_apply, Fin.sum_univ_four] <;>
    ring

private theorem poly_eq_zero_of_eval_real (f : Polynomial ℂ)
    (h : ∀ r : ℝ, f.eval (r : ℂ) = 0) : f = 0 := by
  by_contra hf
  have hinf : Set.Infinite (Set.range (fun r : ℝ => (r : ℂ))) :=
    Set.infinite_range_of_injective Complex.ofReal_injective
  have hsub : Set.range (fun r : ℝ => (r : ℂ)) ⊆ (f.roots.toFinset : Set ℂ) := by
    rintro _ ⟨r, rfl⟩
    simp [Polynomial.mem_roots hf, h r]
  exact hinf ((f.roots.toFinset.finite_toSet).subset hsub)

private theorem Tmat_map_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).map (Polynomial.evalRingHom z) =
      Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Tmat, Polynomial.algebraMap_eq]

private theorem ringHom_map_trace {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (A : Matrix (Fin 4) (Fin 4) R) :
    f A.trace = (A.map f).trace := by
  simp [Matrix.trace, Matrix.diag, map_sum]

private theorem matrix_map_mul {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (A B : Matrix (Fin 4) (Fin 4) R) :
    (A * B).map f = A.map f * B.map f := by
  ext i j; simp [Matrix.mul_apply, map_sum, map_mul]

private theorem Ppoly_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).eval z =
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  change (Polynomial.evalRingHom z) (PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q) = _
  unfold Ppoly PpolyR
  dsimp only
  rw [ringHom_map_trace, matrix_map_mul, matrix_map_mul, Tmat_map_eval]

private theorem Qpoly_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).eval z =
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  change (Polynomial.evalRingHom z) (QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q) = _
  unfold Qpoly QpolyR
  dsimp only
  rw [map_sub, map_mul, map_ofNat, RingHom.map_det, RingHom.mapMatrix_apply, map_pow,
    ringHom_map_trace, matrix_map_mul, Tmat_map_eval]

/-- Three-variable polynomial extension: vanishing on real `(s, pr, qr)` implies
vanishing for all `(s, p, q) ∈ ℂ³`. -/
private theorem PQ_vanish_all_complex
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP : ∀ s pr qr : ℝ, Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0)
    (hQ : ∀ s pr qr : ℝ, Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0) :
    (∀ s p q : ℂ, Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) ∧
    (∀ s p q : ℂ, Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) := by
  have hP1 : ∀ (s : ℂ) (pr qr : ℝ), Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    intro s pr qr
    let f := PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Polynomial.X
      (Polynomial.C ((pr : ℂ) + Complex.I * (qr : ℂ)))
      (Polynomial.C ((pr : ℂ) - Complex.I * (qr : ℂ)))
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Ppoly_eval]; simpa using hP r pr qr)
    have hs := congrArg (Polynomial.eval s) hf
    dsimp [f] at hs; rw [Ppoly_eval] at hs; simpa using hs
  have hP2 : ∀ (s x : ℂ) (qr : ℝ), Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * (qr : ℂ)) (x - Complex.I * (qr : ℂ)) = 0 := by
    intro s x qr
    let f := PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.X + Polynomial.C (Complex.I * (qr : ℂ)))
      (Polynomial.X - Polynomial.C (Complex.I * (qr : ℂ)))
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Ppoly_eval]; simpa using hP1 s r qr)
    have hx := congrArg (Polynomial.eval x) hf
    dsimp [f] at hx; rw [Ppoly_eval] at hx; simpa using hx
  have hP3 : ∀ (s x y : ℂ), Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * y) (x - Complex.I * y) = 0 := by
    intro s x y
    let f := PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.C x + Polynomial.C Complex.I * Polynomial.X)
      (Polynomial.C x - Polynomial.C Complex.I * Polynomial.X)
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Ppoly_eval]; simpa using hP2 s x r)
    have hy := congrArg (Polynomial.eval y) hf
    dsimp [f] at hy; rw [Ppoly_eval] at hy; simpa using hy
  have hQ1 : ∀ (s : ℂ) (pr qr : ℝ), Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    intro s pr qr
    let f := QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Polynomial.X
      (Polynomial.C ((pr : ℂ) + Complex.I * (qr : ℂ)))
      (Polynomial.C ((pr : ℂ) - Complex.I * (qr : ℂ)))
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Qpoly_eval]; simpa using hQ r pr qr)
    have hs := congrArg (Polynomial.eval s) hf
    dsimp [f] at hs; rw [Qpoly_eval] at hs; simpa using hs
  have hQ2 : ∀ (s x : ℂ) (qr : ℝ), Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * (qr : ℂ)) (x - Complex.I * (qr : ℂ)) = 0 := by
    intro s x qr
    let f := QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.X + Polynomial.C (Complex.I * (qr : ℂ)))
      (Polynomial.X - Polynomial.C (Complex.I * (qr : ℂ)))
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Qpoly_eval]; simpa using hQ1 s r qr)
    have hx := congrArg (Polynomial.eval x) hf
    dsimp [f] at hx; rw [Qpoly_eval] at hx; simpa using hx
  have hQ3 : ∀ (s x y : ℂ), Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * y) (x - Complex.I * y) = 0 := by
    intro s x y
    let f := QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.C x + Polynomial.C Complex.I * Polynomial.X)
      (Polynomial.C x - Polynomial.C Complex.I * Polynomial.X)
    have hf : f = 0 := poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [Qpoly_eval]; simpa using hQ2 s x r)
    have hy := congrArg (Polynomial.eval y) hf
    dsimp [f] at hy; rw [Qpoly_eval] at hy; simpa using hy
  constructor
  · intro s p q
    have hp : (p + q) / 2 + Complex.I * ((p - q) / (2 * Complex.I)) = p := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    have hq : (p + q) / 2 - Complex.I * ((p - q) / (2 * Complex.I)) = q := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    simpa only [hp, hq] using hP3 s ((p + q) / 2) ((p - q) / (2 * Complex.I))
  · intro s p q
    have hp : (p + q) / 2 + Complex.I * ((p - q) / (2 * Complex.I)) = p := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    have hq : (p + q) / 2 - Complex.I * ((p - q) / (2 * Complex.I)) = q := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    simpa only [hp, hq] using hQ3 s ((p + q) / 2) ((p - q) / (2 * Complex.I))

/-- Fast sparse 4×4 determinant formula for matrices with `M 2 0 = 0` and `M 3 1 = 0`. -/
private theorem det_Tmat_expand (M : Matrix (Fin 4) (Fin 4) ℂ)
    (h20 : M 2 0 = 0) (h31 : M 3 1 = 0) :
    M.det =
      M 0 0 * (M 1 1 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (M 2 1 * M 3 3) + M 1 3 * (M 2 1 * M 3 2)) -
      M 0 1 * (M 1 0 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (-M 2 3 * M 3 0) + M 1 3 * (-M 2 2 * M 3 0)) +
      M 0 2 * (M 1 0 * (-M 2 3 * M 3 1) + M 1 0 * (M 2 1 * M 3 3) - M 1 1 * (-M 2 3 * M 3 0) - M 1 3 * (M 2 1 * M 3 0)) -
      M 0 3 * (M 1 0 * (M 2 1 * M 3 2) - M 1 1 * (-M 2 2 * M 3 0) - M 1 2 * (M 2 1 * M 3 0)) := by
  rw [Matrix.det_succ_row_zero]
  simp [h20, h31, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- `B1a` & `B1b`: Low-order evaluations uniquely determine `ep2, gp1, gp2`. -/
private theorem low_order_elim
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP : ∀ s p q : ℂ, Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) :
    ep2 = 2 * Complex.I * star eps1 ^ 2 ∧
    gp2 = -(2 * Complex.I * eps2 ^ 2) ∧
    gp1 = Complex.I / 2 - 4 * Complex.I * eps1 * eps2 := by
  -- Helper for evaluating P and Q quickly
  have hp_eval (s p q : ℂ) :
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0 := hP s p q
  have hq_eval (s p q : ℂ) :
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0 := hQ s p q
  -- B1a: from (s,p,q) = (1,0,1), (-1,0,1), (0,0,1)
  have hp101 : Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 -
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 =
      3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2 := by
    simp only [Ppoly, PpolyR, Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf
  have hq101 : (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 =
      16 * (Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2) := by
    simp only [Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat]),
        det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat]),
        det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf; simp only [Complex.I_sq]; ring
  have heq_p101 : 3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2 = 0 := by
    rw [← hp101, hp_eval, hp_eval, sub_self]
  have heq_q101 : Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2 = 0 := by
    have h0 : (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 = 0 := by
      rw [hq_eval, hq_eval, hq_eval]; ring
    rw [hq101] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have hep2 : ep2 = 2 * Complex.I * star eps1 ^ 2 := by
    have h := congrArg (fun z => z / 6) (show (3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2) -
        3 * Complex.I * (Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2) = 0 by
      rw [heq_p101, heq_q101]; ring)
    ring_nf at h; simp only [Complex.I_sq] at h
    linear_combination h
  have hgp2 : gp2 = -(2 * Complex.I * eps2 ^ 2) := by
    rw [hep2] at heq_p101
    linear_combination heq_p101 / 3
  -- B1b: extract gp1 from (1,1,1) and (1,1,-1)
  have hp111 : (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) =
      2 * (12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 + 3 * gp1 + 3 * star gp1) := by
    simp only [Ppoly, PpolyR, Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf
  have hq111 : ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1)) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) =
      32 * (4 * eps1 * eps2 + 4 * star eps1 * star eps2 - Complex.I * gp1 + Complex.I * star gp1 - 1) := by
    simp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf; simp only [Complex.I_sq]; ring
  have heq_p111 : 12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 +
      3 * gp1 + 3 * star gp1 = 0 := by
    have h0 : (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) = 0 := by
      rw [hp_eval, hp_eval, hp_eval, hp_eval]; ring
    rw [hp111] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have heq_q111 : 4 * eps1 * eps2 + 4 * star eps1 * star eps2 -
      Complex.I * gp1 + Complex.I * star gp1 - 1 = 0 := by
    have h0 : ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) +
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1)) / 2 -
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) = 0 := by
      rw [hq_eval, hq_eval, hq_eval, hq_eval, hq_eval, hq_eval]; ring
    rw [hq111] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have hgp1 : gp1 = Complex.I / 2 - 4 * Complex.I * eps1 * eps2 := by
    have h : (12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 +
        3 * gp1 + 3 * star gp1) +
        3 * Complex.I * (4 * eps1 * eps2 + 4 * star eps1 * star eps2 -
        Complex.I * gp1 + Complex.I * star gp1 - 1) = 0 := by
      rw [heq_p111, heq_q111]; ring
    ring_nf at h; simp only [Complex.I_sq] at h
    linear_combination h / 6
  exact ⟨hep2, hgp2, hgp1⟩

/-- The real norm-sum `n(Y₁) + n(Y₂) = 2 * cpq` after `sub0`. -/
private theorem cpq_formula_after_sub0
    (eps1 eps2 b1 b2 bp1 bp2 : ℂ) :
    let ep2 := 2 * Complex.I * star eps1 ^ 2
    let gp2 := -(2 * Complex.I * eps2 ^ 2)
    let gp1 := Complex.I / 2 - 4 * Complex.I * eps1 * eps2
    let Y₁ := normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1
    let Y₂ := normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I
    normForm Y₁ + normForm Y₂ =
      2 * (-bp1.re - 1 / 8 - 2 * (Complex.normSq eps1 + Complex.normSq eps2) ^ 2 -
        4 * Complex.normSq eps1 * Complex.normSq eps2) := by
  dsimp only
  simp only [normForm, normalFormY, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_four, Complex.normSq_apply, Complex.star_def, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.neg_re,
    Complex.neg_im, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
    Complex.one_re, Complex.one_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
    Complex.re_ofNat, Complex.im_ofNat, pow_two,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  ring

/-- **Branch I (`eps1 ≠ 0` and `eps2 ≠ 0`):** exact polynomial elimination (`B3`–`B4e`)
forces `cpq < 0`, contradicting `n(Y₁) + n(Y₂) > 0`. -/
private theorem branch_I_impossible
    (eps1 eps2 b1 b2 bp1 bp2 : ℂ)
    (he1 : eps1 ≠ 0) (he2 : eps2 ≠ 0)
    (hcpq_pos : 0 < -bp1.re - 1 / 8 -
      2 * (Complex.normSq eps1 + Complex.normSq eps2) ^ 2 -
      4 * Complex.normSq eps1 * Complex.normSq eps2)
    (hP : ∀ s p q : ℂ, Ppoly eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) s p q = 0) :
    False := by
  set ep2 := 2 * Complex.I * star eps1 ^ 2
  set gp2 := -(2 * Complex.I * eps2 ^ 2)
  set gp1 := Complex.I / 2 - 4 * Complex.I * eps1 * eps2
  have hstar_ep2 : star ep2 = -(2 * Complex.I * eps1 ^ 2) := by
    simp [ep2]
  have hstar_gp2 : star gp2 = 2 * Complex.I * star eps2 ^ 2 := by
    simp [gp2]
  have hstar_gp1 : star gp1 = -Complex.I / 2 + 4 * Complex.I * star eps1 * star eps2 := by
    simp [gp1]
  -- Extract T30, D30, Q040, T21, D21, T12, D12
  let T30 := Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0
  let D30 := (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 0 -
              Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 0) / 32
  let Q040 := Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0 / 16
  let T21 := (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1 -
              Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) / 2 -
              Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1
  let D21 := ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
               Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) -
              (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
               Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1))) / 64 -
             (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 -
              Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 32
  let T12 := (Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1 -
              Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 (-1) 1) / 2 -
              Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0
  let D12 := ((Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
               Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) -
              (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 (-1) 1 -
               Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) (-1) 1)) / 64 -
             (Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 0 -
              Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 0) / 32
  have hT30_0 : T30 = 0 := hP 0 1 0
  have hD30_0 : D30 = 0 := by simp only [D30, hQ]; ring
  have hQ040_0 : Q040 = 0 := by simp only [Q040, hQ]; ring
  have hT21_0 : T21 = 0 := by simp only [T21, hP]; ring
  have hD21_0 : D21 = 0 := by simp only [D21, hQ]; ring
  have hT12_0 : T12 = 0 := by simp only [T12, hP]; ring
  have hD12_0 : D12 = 0 := by simp only [D12, hQ]; ring
  -- B3: solve for b1 and star b2
  let a := eps1
  let c := eps2
  let ac := star eps1
  let cc := star eps2
  have hB3_1 : T30 / 3 + Complex.I * D30 =
      -(2 * a) * (2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc) := by
    dsimp only [T30, D30, Ppoly, PpolyR, Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, I_pow3, I_pow4]; ring
  have hB3_2 : T30 / 3 - Complex.I * D30 =
      (2 * cc) * (2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) := by
    dsimp only [T30, D30, Ppoly, PpolyR, Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, I_pow3, I_pow4]; ring
  have hE1 : 2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc = 0 := by
    rw [hT30_0, hD30_0] at hB3_1
    have h0 : -(2 * a) * (2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc) = 0 := by
      linear_combination -hB3_1
    exact (mul_eq_zero.mp h0).resolve_left (by simp [a, he1])
  have hcc_ne : cc ≠ 0 := by simpa [cc] using he2
  have hac_ne : ac ≠ 0 := by simpa [ac] using he1
  have hE2 : 2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2 = 0 := by
    rw [hT30_0, hD30_0] at hB3_2
    have h0 : (2 * cc) * (2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) = 0 := by
      linear_combination -hB3_2
    exact (mul_eq_zero.mp h0).resolve_left (by simp [hcc_ne])
  have hE1c : -(2 * Complex.I * ac * star b1) + bp2 + 8 * ac * cc * c ^ 2 + ac * c = 0 := by
    have h := congrArg star hE1
    dsimp only [a, c, ac, cc] at h ⊢
    simp only [star_add, star_mul, star_pow, star_ofNat, star_zero, star_star, star_I_eq] at h
    linear_combination h
  have hE2c : -(2 * Complex.I * c * b2) + bp2 + ac ^ 2 - 8 * ac * cc * c ^ 2 + ac * c + c ^ 2 = 0 := by
    have h := congrArg star hE2
    dsimp only [a, c, ac, cc] at h ⊢
    simp only [star_add, star_sub, star_mul, star_pow, star_ofNat, star_zero, star_star, star_I_eq] at h
    linear_combination h
  have hb1 : b1 = -(star bp2 + 8 * a * c * cc ^ 2 + a * cc) / (2 * Complex.I * a) := by
    have hd : 2 * Complex.I * a ≠ 0 := by simp [a, he1, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination hE1
  have hb2c : star b2 = -(star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) / (2 * Complex.I * cc) := by
    have hd : 2 * Complex.I * cc ≠ 0 := by simp [hcc_ne, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination hE2
  have hb1c : star b1 = (bp2 + 8 * ac * cc * c ^ 2 + ac * c) / (2 * Complex.I * ac) := by
    have hd : 2 * Complex.I * ac ≠ 0 := by simp [hac_ne, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination -hE1c
  have hb2 : b2 = (bp2 + ac ^ 2 - 8 * ac * cc * c ^ 2 + ac * c + c ^ 2) / (2 * Complex.I * c) := by
    have hd : 2 * Complex.I * c ≠ 0 := by simp [c, he2, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination -hE2c
  -- Compute Up, Wp, Up_conj and check B4a, B4b, B4c
  let A : ℂ := a * ac
  let C : ℂ := c * cc
  let m : ℂ := a * cc
  let w : ℂ := star bp2 + a ^ 2
  let dl : ℂ := bp1 - star bp1
  let R4 : ℂ := 4 * m * dl + (4 * A + 4 * C + 1) * w - m * (4 * A - 4 * C - 1) * (4 * A + 4 * C + 1)
  let F : ℂ := 16 * star bp1 * m ^ 2 + (w - 8 * A * m) ^ 2
  have hT21_exp : T21 =
      -12 * Complex.I * b1 * a * c + 3 * Complex.I * b1 / 2 + 6 * Complex.I * star b1 * cc ^ 2 -
      6 * Complex.I * b2 * a ^ 2 + 12 * Complex.I * star b2 * ac * cc - 3 * Complex.I * star b2 / 2 +
      3 * bp1 * a - 3 * bp1 * cc - 3 * star bp1 * a + 3 * star bp1 * cc +
      3 * star bp2 * ac - 3 * star bp2 * c +
      12 * a ^ 3 * ac ^ 2 + 12 * a ^ 2 * ac ^ 2 * cc - 48 * a ^ 2 * ac * c * cc +
      6 * a ^ 2 * c - 72 * a * ac * c * cc ^ 2 + 6 * a * ac * cc -
      36 * a * c ^ 2 * cc ^ 2 + 6 * a * c * cc - 3 * a / 4 + 9 * ac * cc ^ 2 -
      12 * c ^ 2 * cc ^ 3 + 3 * c * cc ^ 2 - 3 * cc / 4 := by
    dsimp only [T21, Ppoly, PpolyR]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq]; ring
  have hD21_exp : D21 =
      -4 * b1 * a * c - b1 / 2 - 2 * star b1 * cc ^ 2 - 2 * b2 * a ^ 2 -
      4 * star b2 * ac * cc - star b2 / 2 - Complex.I * bp1 * a - Complex.I * bp1 * cc +
      Complex.I * star bp1 * a + Complex.I * star bp1 * cc + Complex.I * star bp2 * ac +
      Complex.I * star bp2 * c - 4 * Complex.I * a ^ 3 * ac ^ 2 +
      4 * Complex.I * a ^ 2 * ac ^ 2 * cc + 16 * Complex.I * a ^ 2 * ac * c * cc +
      2 * Complex.I * a ^ 2 * ac - 2 * Complex.I * a ^ 2 * c - 24 * Complex.I * a * ac * c * cc ^ 2 +
      2 * Complex.I * a * ac * cc + 12 * Complex.I * a * c ^ 2 * cc ^ 2 -
      2 * Complex.I * a * c * cc - Complex.I * a / 4 + 3 * Complex.I * ac * cc ^ 2 -
      4 * Complex.I * c ^ 2 * cc ^ 3 + Complex.I * c * cc ^ 2 + Complex.I * cc / 4 := by
    dsimp only [D21, Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, I_pow3]; ring
  have hT12_exp : T12 = star T21 := by
    have hs := congrArg star hT21_exp
    dsimp only [T12, Ppoly, PpolyR]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    rw [hs]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
      star_star, star_I_eq]
    ring_nf; simp only [Complex.I_sq]; ring
  have hD12_exp : D12 = star D21 := by
    have hs := congrArg star hD21_exp
    dsimp only [D12, Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    rw [hs]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
      star_star, star_I_eq]
    ring_nf; simp only [Complex.I_sq, I_pow3]; ring
  have hQ040_exp : Q040 =
      2 * Complex.I * b1 * a ^ 2 * cc + 2 * Complex.I * star b2 * a * cc ^ 2 -
      4 * bp1 * a ^ 2 * cc ^ 2 - star bp2 ^ 2 / 4 - star bp2 * a ^ 2 / 2 -
      4 * star bp2 * a * c * cc ^ 2 + star bp2 * a * cc - a ^ 4 / 4 -
      4 * a ^ 3 * c * cc ^ 2 - 16 * a ^ 2 * c ^ 2 * cc ^ 4 -
      8 * a ^ 2 * c * cc ^ 3 + a ^ 2 * cc ^ 2 + a * cc ^ 3 := by
    dsimp only [Q040, Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, I_pow4]; ring
  let Up := (T21 / 3 + Complex.I * D21) * (2 * C)
  let Wp := (T21 / 3 - Complex.I * D21) * (-2 * A)
  let Up_c := (T12 / 3 - Complex.I * D12) * (2 * C)
  have hUp0 : Up = 0 := by simp [Up, hT21_0, hD21_0]
  have hWp0 : Wp = 0 := by simp [Wp, hT21_0, hD21_0]
  have hUpc0 : Up_c = 0 := by simp [Up_c, hT12_0, hD12_0]
  have ha_ne : a ≠ 0 := he1
  have hc_ne : c ≠ 0 := he2
  have hI_ne : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
  -- B4a: cc * Up - a * Wp = (C - A) * R4
  have hB4a : (C - A) * R4 = 0 := by
    have hid : cc * Up - a * Wp = (C - A) * R4 := by
      dsimp only [Up, Wp, R4, A, C, m, w, dl]
      rw [hT21_exp, hD21_exp, hb1c, hb2c, hb1, hb2]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring_nf; simp only [Complex.I_sq]; ring
    rw [← hid, hUp0, hWp0]; ring
  -- B4b: (4*C + 1) * Up + 4 * a^2 * Up_c = c * (4*C + 1 - 4*A) * R4
  have hB4b : c * (4 * C + 1 - 4 * A) * R4 = 0 := by
    have hid : (4 * C + 1) * Up + 4 * a ^ 2 * Up_c = c * (4 * C + 1 - 4 * A) * R4 := by
      have hstar_a : star a = ac := rfl
      have hstar_c : star c = cc := rfl
      have hstar_ac : star ac = a := star_star eps1
      have hstar_cc : star cc = c := star_star eps2
      dsimp only [Up, Up_c, R4, A, C, m, w, dl]
      rw [hT12_exp, hD12_exp, hT21_exp, hD21_exp]
      simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
        star_star, star_I_eq, hstar_a, hstar_c, hstar_ac, hstar_cc]
      rw [hb1c, hb2c, hb1, hb2]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring_nf; simp only [Complex.I_sq]; ring
    rw [← hid, hUp0, hUpc0]; ring
  -- Deduce R4 = 0 (since C - A = 0 implies 4*C + 1 - 4*A = 1 ≠ 0)
  have hR4 : R4 = 0 := by
    by_cases hCA : C - A = 0
    · have h1 : 4 * C + 1 - 4 * A = 1 := by linear_combination 4 * hCA
      rw [h1, mul_one] at hB4b
      exact (mul_eq_zero.mp hB4b).resolve_left hc_ne
    · exact (mul_eq_zero.mp hB4a).resolve_left hCA
  -- B4c: Q040 = -F / 4 - m * R4, so F = 0
  have hF : F = 0 := by
    have hid : Q040 + F / 4 + m * R4 = 0 := by
      dsimp only [F, R4, A, C, m, w, dl]
      rw [hQ040_exp, hb2c, hb1]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring_nf
    rw [hQ040_0, hR4] at hid
    linear_combination 4 * hid
  -- B4d & B4e: express cpq in terms of A, C, dl^2
  let Ar : ℝ := Complex.normSq eps1
  let Cr : ℝ := Complex.normSq eps2
  have hAr_pos : 0 < Ar := Complex.normSq_pos.mpr he1
  have hCr_pos : 0 < Cr := Complex.normSq_pos.mpr he2
  have hA_eq : A = (Ar : ℂ) := by
    dsimp only [A, a, ac, Ar]
    rw [Complex.star_def, Complex.mul_conj]
  have hC_eq : C = (Cr : ℂ) := by
    dsimp only [C, c, cc, Cr]
    rw [Complex.star_def, Complex.mul_conj]
  have hm_ne : m ≠ 0 := mul_ne_zero ha_ne hcc_ne
  let om : ℂ := w / (4 * m)
  have hw_om : w = 4 * m * om := by
    dsimp only [om]; field_simp [hm_ne]
  have hdl_om : dl = -(4 * A + 4 * C + 1) * (om - (A - C - 1 / 4)) := by
    have h1 := hR4
    dsimp only [R4] at h1
    rw [hw_om] at h1
    have h2 : 4 * m * (dl + (4 * A + 4 * C + 1) * (om - (A - C - 1 / 4))) = 0 := by
      linear_combination h1
    have h3 := (mul_eq_zero.mp h2).resolve_left (mul_ne_zero (by norm_num) hm_ne)
    linear_combination h3
  have hbp1c_om : star bp1 = -(om - 2 * A) ^ 2 := by
    have h1 := hF
    dsimp only [F] at h1
    rw [hw_om] at h1
    have h2 : 16 * m ^ 2 * (star bp1 + (om - 2 * A) ^ 2) = 0 := by
      linear_combination h1
    have h3 := (mul_eq_zero.mp h2).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hm_ne))
    linear_combination h3
  have hden_pos : (0 : ℝ) < 4 * Ar + 4 * Cr + 1 := by linarith
  have hden_ne : (4 * A + 4 * C + 1 : ℂ) ≠ 0 := by
    rw [hA_eq, hC_eq]
    exact_mod_cast hden_pos.ne'
  have hcpq_C : -(bp1 + star bp1) / 2 - 1 / 8 - 2 * (A + C) ^ 2 - 4 * A * C =
      -(A + C - 1 / 4) ^ 2 - 4 * A * C + dl ^ 2 / (4 * A + 4 * C + 1) ^ 2 := by
    have hsum_bp1 : bp1 + star bp1 = 2 * star bp1 + dl := by dsimp [dl]; ring
    have hquot : dl / (4 * A + 4 * C + 1) = -(om - (A - C - 1 / 4)) := by
      rw [hdl_om, neg_mul, neg_div, mul_div_cancel_left₀ _ hden_ne]
    rw [hsum_bp1, hbp1c_om, ← div_pow, hquot, hdl_om]
    ring
  have hdl_sq : dl ^ 2 = ((-4 * bp1.im ^ 2 : ℝ) : ℂ) := by
    have hdl_eq : dl = 2 * Complex.I * (bp1.im : ℂ) := by
      apply Complex.ext <;> simp [dl] ; ring
    rw [hdl_eq]
    push_cast
    ring_nf; simp only [Complex.I_sq]; ring
  have hre := congrArg Complex.re hcpq_C
  rw [hA_eq, hC_eq, hdl_sq] at hre
  have hre_lhs : (-(bp1 + star bp1) / 2 - 1 / 8 - 2 * ((Ar : ℂ) + (Cr : ℂ)) ^ 2 -
      4 * (Ar : ℂ) * (Cr : ℂ)).re =
      -bp1.re - 1 / 8 - 2 * (Ar + Cr) ^ 2 - 4 * Ar * Cr := by
    simp [sq]
  have hre_rhs : (-((Ar : ℂ) + (Cr : ℂ) - 1 / 4) ^ 2 - 4 * (Ar : ℂ) * (Cr : ℂ) +
      ((-4 * bp1.im ^ 2 : ℝ) : ℂ) / (4 * (Ar : ℂ) + 4 * (Cr : ℂ) + 1) ^ 2).re =
      -(Ar + Cr - 1 / 4) ^ 2 - 4 * Ar * Cr - 4 * bp1.im ^ 2 / (4 * Ar + 4 * Cr + 1) ^ 2 := by
    have hcast : (-((Ar : ℂ) + (Cr : ℂ) - 1 / 4) ^ 2 - 4 * (Ar : ℂ) * (Cr : ℂ) +
        ((-4 * bp1.im ^ 2 : ℝ) : ℂ) / (4 * (Ar : ℂ) + 4 * (Cr : ℂ) + 1) ^ 2) =
        ((-(Ar + Cr - 1 / 4) ^ 2 - 4 * Ar * Cr -
          4 * bp1.im ^ 2 / (4 * Ar + 4 * Cr + 1) ^ 2 : ℝ) : ℂ) := by
      push_cast; ring
    rw [hcast, Complex.ofReal_re]
  rw [hre_lhs, hre_rhs] at hre
  have hterm3 : 0 ≤ 4 * bp1.im ^ 2 / (4 * Ar + 4 * Cr + 1) ^ 2 := by positivity
  nlinarith [sq_nonneg (Ar + Cr - 1 / 4), mul_pos hAr_pos hCr_pos]

/-- **Branch IV (`eps1 = 0, eps2 = 0`):** forces `cpq = -1/16 - 4*(Im bp1)^2 < 0`. -/
private theorem branch_IV_impossible
    (b1 b2 bp1 bp2 : ℂ)
    (hcpq_pos : 0 < -bp1.re - 1 / 8)
    (hP : ∀ s p q : ℂ, Ppoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 s p q = 0) :
    False := by
  have hq004 : Qpoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 0 0 1 = -(4 * bp2 ^ 2) := by
    dsimp only [Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf
  have hbp2 : bp2 = 0 := by
    rw [hQ 0 0 1] at hq004
    have hbp2_sq : bp2 ^ 2 = 0 := by linear_combination hq004 / 4
    exact eq_zero_of_pow_eq_zero hbp2_sq
  subst hbp2
  have hq112 : (Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 1 1 1 -
      Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 (-1) 1 1) =
      -16 * (star b1 + b2 + b1 + star b2) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf; simp only [Complex.I_sq]; ring
  have hq112m : (Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 1 1 (-1) -
      Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 (-1) 1 (-1)) =
      -16 * (star b1 + b2 - b1 - star b2) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf; simp only [Complex.I_sq]; ring
  have hp012 : Ppoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 0 1 1 =
      (3 / 2) * Complex.I * (b1 - star b1 + b2 - star b2) := by
    dsimp only [Ppoly, PpolyR]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf
  have hp012m : Ppoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 0 1 (-1) =
      (3 / 2) * Complex.I * (-b1 - star b1 + b2 + star b2) := by
    dsimp only [Ppoly, PpolyR]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf
  rw [hQ 1 1 1, hQ (-1) 1 1] at hq112
  rw [hQ 1 1 (-1), hQ (-1) 1 (-1)] at hq112m
  rw [hP 0 1 1] at hp012
  rw [hP 0 1 (-1)] at hp012m
  have h1 : star b1 + b2 + b1 + star b2 = 0 := by linear_combination hq112 / 16
  have h2 : star b1 + b2 - b1 - star b2 = 0 := by linear_combination hq112m / 16
  have h3 : b1 - star b1 + b2 - star b2 = 0 := by
    exact (mul_eq_zero.mp (by linear_combination -hp012 :
      (3 / 2 * Complex.I) * (b1 - star b1 + b2 - star b2) = 0)).resolve_left
      (by simp [Complex.I_ne_zero])
  have h4 : -b1 - star b1 + b2 + star b2 = 0 := by
    exact (mul_eq_zero.mp (by linear_combination -hp012m :
      (3 / 2 * Complex.I) * (-b1 - star b1 + b2 + star b2) = 0)).resolve_left
      (by simp [Complex.I_ne_zero])
  have hb1 : b1 = 0 := by linear_combination (h1 - h2 + h3 - h4) / 4
  have hb2 : b2 = 0 := by linear_combination (h1 + h2 + h3 + h4) / 4
  subst hb1; subst hb2
  have hq022 : Qpoly 0 0 0 0 0 bp1 0 (Complex.I / 2) 0 0 1 1 =
      -(4 * bp1 ^ 2) + 8 * bp1 * star bp1 - 4 * star bp1 ^ 2 - 2 * bp1 - 2 * star bp1 - 1 / 4 := by
    dsimp only [Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_I_div2]
    ring_nf; simp only [Complex.I_sq, I_pow4]; ring
  rw [hQ 0 1 1] at hq022
  have hre := congrArg Complex.re hq022
  simp only [Complex.zero_re, Complex.sub_re, Complex.add_re, Complex.neg_re,
    Complex.mul_re, Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im,
    Complex.div_ofNat_re, Complex.one_re, Complex.re_ofNat, Complex.im_ofNat,
    pow_two] at hre
  nlinarith [sq_nonneg bp1.im]

/-- **Branch II (`eps1 = 0, eps2 = r > 0`):** either contradicts `cpq > 0` (when `r ≠ 1/2`),
or forces `r = 1/2` and pins down `b1, b2, bp2` uniquely in terms of `bp1 = c + i d` (`c < -1/4`). -/
private theorem branch_II_solve
    (r : ℝ) (hr : 0 < r) (b1 b2 bp1 bp2 : ℂ)
    (hcpq_pos : 0 < -bp1.re - 1 / 8 - 2 * r ^ 4)
    (hP : ∀ s p q : ℂ, Ppoly 0 (r : ℂ) 0 b1 b2 bp1 bp2
      (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly 0 (r : ℂ) 0 b1 b2 bp1 bp2
      (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) s p q = 0) :
    r = 1 / 2 ∧ b1 = ⟨bp1.im, 1 / 4⟩ ∧ b2 = ⟨0, -1 / 4⟩ ∧ bp2 = 0 ∧ bp1.re < -(1 / 4 : ℝ) := by
  -- 1. Q(0, 0, 1) = -4 * bp2^2 = 0  ==>  bp2 = 0
  have hq004 : Qpoly 0 (r : ℂ) 0 b1 b2 bp1 bp2 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 0 1 =
      -(4 * bp2 ^ 2) := by
    dsimp only [Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      star_I_eq, star_I_div2, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow4]; ring
  have hbp2 : bp2 = 0 := by
    rw [hQ 0 0 1] at hq004
    have hbp2_sq : bp2 ^ 2 = 0 := by linear_combination hq004 / 4
    exact eq_zero_of_pow_eq_zero hbp2_sq
  subst hbp2
  -- 2. Q1(0, 1) = (Q(1,0,1) - Q(-1,0,1))/2 forces b2 = -I * r / 2
  have hq103 : Qpoly 0 (r : ℂ) 0 b1 b2 bp1 0 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 0 1 -
      Qpoly 0 (r : ℂ) 0 b1 b2 bp1 0 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) 0 1 =
      -32 * (r : ℂ) ^ 2 * (2 * b2 + Complex.I * (r : ℂ)) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      star_I_eq, star_I_div2, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow3]; ring
  rw [hQ 1 0 1, hQ (-1) 0 1] at hq103
  have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  have hb2 : b2 = -(Complex.I * (r : ℂ) / 2) := by
    have h0 : (-32 * (r : ℂ) ^ 2) * (2 * b2 + Complex.I * (r : ℂ)) = 0 := by
      linear_combination -hq103
    have h1 := (mul_eq_zero.mp h0).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hrC))
    linear_combination h1 / 2
  subst hb2
  -- 3. Extract ('de', (1, 1, 2)) from Q1(1, 1) and Q1(-1, 1)
  have hq112 : ((Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 1 1 -
      Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) 1 1) -
      (Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 (-1) 1 -
      Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) (-1) 1)) =
      64 * (-2 * (r : ℂ) ^ 2 * b1 - star b1 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
        4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      star_I_eq, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow3]; ring
  rw [hQ 1 1 1, hQ (-1) 1 1, hQ 1 (-1) 1, hQ (-1) (-1) 1] at hq112
  have heq112 : -2 * (r : ℂ) ^ 2 * b1 - star b1 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
      4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3 = 0 := by
    linear_combination -hq112 / 64
  have hx1_eq : (4 * r ^ 2 + 1) * b1.re = 4 * r * bp1.im := by
    have hre := congrArg Complex.re heq112
    simp only [← Complex.ofReal_pow, Complex.zero_re, Complex.add_re, 
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, 
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, 
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  have hy1_eq : (4 * r ^ 2 - 1) * (2 * r ^ 3 - b1.im) = 0 := by
    have him := congrArg Complex.im heq112
    simp only [← Complex.ofReal_pow, Complex.zero_im, Complex.add_im,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, 
      Complex.re_ofNat, Complex.im_ofNat] at him
    linarith
  -- 4. Extract ('de', (0, 2, 2)) from Q(0, 1, 1) + Q(0, 1, -1)
  have hq022 : (Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 1 1 +
      Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 1 (-1)) / 32 =
      (-4 * (r : ℂ) ^ 8 - 4 * (r : ℂ) ^ 6 + (r : ℂ) ^ 4 / 2 - 1 / 64 +
       (-2 * (r : ℂ) ^ 4 + (r : ℂ) ^ 2 - 1 / 8) * (bp1 + star bp1) -
       (bp1 - star bp1) ^ 2 / 4 - b1 * star b1 -
       2 * Complex.I * (r : ℂ) ^ 3 * (b1 - star b1)) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      star_I_eq, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow4]; ring
  rw [hQ 0 1 1, hQ 0 1 (-1)] at hq022
  have hq022_re : -4 * r ^ 8 - 4 * r ^ 6 + r ^ 4 / 2 - 1 / 64 +
      (-4 * r ^ 4 + 2 * r ^ 2 - 1 / 4) * bp1.re +
      bp1.im ^ 2 - b1.re ^ 2 - b1.im ^ 2 + 4 * r ^ 3 * b1.im = 0 := by
    have hre := congrArg Complex.re hq022
    simp only [← Complex.ofReal_pow, zero_add, zero_div, Complex.zero_re,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
      Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
      Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith
  by_cases hr_half : r = 1 / 2
  · subst hr_half
    have hx1 : b1.re = bp1.im := by linarith
    rw [hx1] at hq022_re
    have hy1_sq : (b1.im - 1 / 4) ^ 2 = 0 := by linarith
    have hy1 : b1.im = 1 / 4 := by nlinarith
    refine ⟨rfl, ?_, ?_, rfl, by linarith⟩
    · apply Complex.ext <;> simp [hx1, hy1]
    · apply Complex.ext <;> simp; ring
  · exfalso
    have h4r : 4 * r ^ 2 - 1 ≠ 0 := by
      intro h
      apply hr_half
      have : (2 * r - 1) * (2 * r + 1) = 0 := by linarith
      have := (mul_eq_zero.mp this).resolve_right (by linarith)
      linarith
    have hy1 : b1.im = 2 * r ^ 3 := by
      have := (mul_eq_zero.mp hy1_eq).resolve_left h4r
      linarith
    have hden_pos : 0 < 4 * r ^ 2 + 1 := by positivity
    have hx1 : b1.re = 4 * r * bp1.im / (4 * r ^ 2 + 1) := by
      field_simp [hden_pos.ne']; linarith
    rw [hx1, hy1] at hq022_re
    have hfac : -(4 * r ^ 2 - 1) ^ 2 *
        ((4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2) = 0 := by
      have hmul := congrArg (fun x => x * (64 * (4 * r ^ 2 + 1) ^ 2)) hq022_re
      have hne : 4 * r ^ 2 + 1 ≠ 0 := hden_pos.ne'
      field_simp [hne] at hmul
      linarith
    have hQ2 : (4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2 = 0 :=
      (mul_eq_zero.mp hfac).resolve_left (neg_ne_zero.mpr (pow_ne_zero 2 h4r))
    have hcpq_neg : 16 * (4 * r ^ 2 + 1) ^ 2 * (-bp1.re - 1 / 8 - 2 * r ^ 4) =
        -(4 * r ^ 2 + 1) ^ 2 * (4 * r ^ 2 - 1) ^ 2 - 64 * bp1.im ^ 2 := by
      linear_combination -hQ2
    nlinarith [sq_nonneg bp1.im, sq_pos_of_ne_zero h4r, sq_pos_of_pos hden_pos,
      mul_pos (show 0 < 16 * (4 * r ^ 2 + 1) ^ 2 by positivity) hcpq_pos]

/-- **Branch III (`eps2 = 0, eps1 = r > 0`):** either contradicts `cpq > 0` (when `r ≠ 1/2`),
or forces `r = 1/2` and pins down `b1, b2, bp2` uniquely in terms of `bp1 = c + i d` (`c < -1/4`). -/
private theorem branch_III_solve
    (r : ℝ) (hr : 0 < r) (b1 b2 bp1 bp2 : ℂ)
    (hcpq_pos : 0 < -bp1.re - 1 / 8 - 2 * r ^ 4)
    (hP : ∀ s p q : ℂ, Ppoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2) 0 s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2) 0 s p q = 0) :
    r = 1 / 2 ∧ b1 = ⟨0, -1 / 4⟩ ∧ b2 = ⟨bp1.im, -1 / 4⟩ ∧ bp2 = -(1 / 4 : ℂ) ∧
      bp1.re < -(1 / 4 : ℝ) := by
  -- 1. Q(0, 0, 1) = -4 * (bp2 + r^2)^2 = 0  ==>  bp2 = -r^2
  have hq004 : Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2 (Complex.I / 2) 0 0 0 1 =
      -(4 * (bp2 + (r : ℂ) ^ 2) ^ 2) := by
    dsimp only [Qpoly, QpolyR]
    rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_mul, star_pow, star_ofNat,
      star_I_eq, star_I_div2, star_ofReal_eq]
    ring_nf
  have hbp2 : bp2 = -((r : ℂ) ^ 2) := by
    rw [hQ 0 0 1] at hq004
    have hsq : (bp2 + (r : ℂ) ^ 2) ^ 2 = 0 := by linear_combination hq004 / 4
    exact eq_neg_of_add_eq_zero_left (eq_zero_of_pow_eq_zero hsq)
  subst hbp2
  -- 2. Q1(0, 1) forces b1 = -I * r / 2
  have hq103 : Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 0 1 -
      Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) 0 1 =
      -32 * (r : ℂ) ^ 2 * (2 * star b1 - Complex.I * (r : ℂ)) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      star_I_eq, star_I_div2, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq]; ring
  rw [hQ 1 0 1, hQ (-1) 0 1] at hq103
  have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  have hb1 : b1 = -(Complex.I * (r : ℂ) / 2) := by
    have h0 : (-32 * (r : ℂ) ^ 2) * (2 * star b1 - Complex.I * (r : ℂ)) = 0 := by
      linear_combination -hq103
    have h1 := (mul_eq_zero.mp h0).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hrC))
    have h2 := congrArg star h1
    simp only [star_sub, star_mul, star_ofNat, star_zero, star_star, star_I_eq, star_ofReal_eq] at h2
    linear_combination h2 / 2
  subst hb1
  -- 3. Extract ('de', (1, 1, 2)) from Q1(1, 1) and Q1(-1, 1)
  have hq112 : ((Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 1 1 -
      Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) 1 1) -
      (Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 (-1) 1 -
      Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) (-1) 1)) =
      64 * (-2 * (r : ℂ) ^ 2 * star b2 - b2 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
        4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      star_I_eq, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow3]; ring
  rw [hQ 1 1 1, hQ (-1) 1 1, hQ 1 (-1) 1, hQ (-1) (-1) 1] at hq112
  have heq112 : -2 * (r : ℂ) ^ 2 * star b2 - b2 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
      4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3 = 0 := by
    linear_combination -hq112 / 64
  have hx2_eq : (4 * r ^ 2 + 1) * b2.re = 4 * r * bp1.im := by
    have hre := congrArg Complex.re heq112
    simp only [← Complex.ofReal_pow, Complex.zero_re, Complex.add_re, 
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, 
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, 
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  have hy2_eq : (4 * r ^ 2 - 1) * (2 * r ^ 3 + b2.im) = 0 := by
    have him := congrArg Complex.im heq112
    simp only [← Complex.ofReal_pow, Complex.zero_im, Complex.add_im,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, 
      Complex.re_ofNat, Complex.im_ofNat] at him
    linarith
  -- 4. Extract ('de', (0, 2, 2)) from Q(0, 1, 1) + Q(0, 1, -1)
  have hq022 : (Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 0 1 1 +
      Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 0 1 (-1)) / 32 =
      (-4 * (r : ℂ) ^ 8 - 4 * (r : ℂ) ^ 6 + (r : ℂ) ^ 4 / 2 - 1 / 64 +
       (-2 * (r : ℂ) ^ 4 + (r : ℂ) ^ 2 - 1 / 8) * (bp1 + star bp1) -
       (bp1 - star bp1) ^ 2 / 4 - b2 * star b2 +
       2 * Complex.I * (r : ℂ) ^ 3 * (b2 - star b2)) := by
    dsimp only [Qpoly, QpolyR]
    repeat rw [det_Tmat_expand _ (by simp [Tmat]) (by simp [Tmat])]
    simp only [Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      star_I_eq, star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, I_pow4]; ring
  rw [hQ 0 1 1, hQ 0 1 (-1)] at hq022
  have hq022_re : -4 * r ^ 8 - 4 * r ^ 6 + r ^ 4 / 2 - 1 / 64 +
      (-4 * r ^ 4 + 2 * r ^ 2 - 1 / 4) * bp1.re +
      bp1.im ^ 2 - b2.re ^ 2 - b2.im ^ 2 - 4 * r ^ 3 * b2.im = 0 := by
    have hre := congrArg Complex.re hq022
    simp only [← Complex.ofReal_pow, zero_add, zero_div, Complex.zero_re,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
      Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
      Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith
  by_cases hr_half : r = 1 / 2
  · subst hr_half
    have hx2 : b2.re = bp1.im := by linarith
    rw [hx2] at hq022_re
    have hy2_sq : (b2.im + 1 / 4) ^ 2 = 0 := by linarith
    have hy2 : b2.im = -1 / 4 := by nlinarith
    refine ⟨rfl, ?_, ?_, ?_, by linarith⟩
    · apply Complex.ext <;> simp; ring
    · apply Complex.ext <;> simp [hx2, hy2]
    · norm_num
  · exfalso
    have h4r : 4 * r ^ 2 - 1 ≠ 0 := by
      intro h
      apply hr_half
      have : (2 * r - 1) * (2 * r + 1) = 0 := by linarith
      have := (mul_eq_zero.mp this).resolve_right (by linarith)
      linarith
    have hy2 : b2.im = -(2 * r ^ 3) := by
      have := (mul_eq_zero.mp hy2_eq).resolve_left h4r
      linarith
    have hden_pos : 0 < 4 * r ^ 2 + 1 := by positivity
    have hx2 : b2.re = 4 * r * bp1.im / (4 * r ^ 2 + 1) := by
      field_simp [hden_pos.ne']; linarith
    rw [hx2, hy2] at hq022_re
    have hfac : -(4 * r ^ 2 - 1) ^ 2 *
        ((4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2) = 0 := by
      have hmul := congrArg (fun x => x * (64 * (4 * r ^ 2 + 1) ^ 2)) hq022_re
      have hne : 4 * r ^ 2 + 1 ≠ 0 := hden_pos.ne'
      field_simp [hne] at hmul
      linarith
    have hQ2 : (4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2 = 0 :=
      (mul_eq_zero.mp hfac).resolve_left (neg_ne_zero.mpr (pow_ne_zero 2 h4r))
    have hcpq_neg : 16 * (4 * r ^ 2 + 1) ^ 2 * (-bp1.re - 1 / 8 - 2 * r ^ 4) =
        -(4 * r ^ 2 + 1) ^ 2 * (4 * r ^ 2 - 1) ^ 2 - 64 * bp1.im ^ 2 := by
      linear_combination -hQ2
    nlinarith [sq_nonneg bp1.im, sq_pos_of_ne_zero h4r, sq_pos_of_pos hden_pos,
      mul_pos (show 0 < 16 * (4 * r ^ 2 + 1) ^ 2 by positivity) hcpq_pos]

/-- `C4`: Family II equals `defectiveTensor (-1) c d` literally. -/
private theorem family_II_eq_defectiveTensor (c d : ℝ) :
    let bp1 : ℂ := ⟨c, d⟩
    normalFormY 0 (1 / 2 : ℂ) 0 ⟨d, 1 / 4⟩ ⟨0, -1 / 4⟩ bp1 0 (Complex.I / 2) (-Complex.I / 2) 1 =
      defectiveB c d ∧
    normalFormY 0 (1 / 2 : ℂ) 0 ⟨d, 1 / 4⟩ ⟨0, -1 / 4⟩ bp1 0 (Complex.I / 2) (-Complex.I / 2) Complex.I =
      defectiveC (-1) c d := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [normalFormY, defectiveB, defectiveC] <;> ring

/-- `C5`: Family III equals `P * defectiveTensor 1 c d * P⁻¹` with `P = [[1, J/2], [0, 1]]`. -/
private theorem family_III_equiv_defectiveTensor (c d : ℝ) :
    let bp1 : ℂ := ⟨c, d⟩
    let Y₁ := normalFormY (1 / 2 : ℂ) 0 (Complex.I / 2) ⟨0, -1 / 4⟩ ⟨d, -1 / 4⟩ bp1 (-(1 / 4 : ℂ)) (Complex.I / 2) 0 1
    let Y₂ := normalFormY (1 / 2 : ℂ) 0 (Complex.I / 2) ⟨0, -1 / 4⟩ ⟨d, -1 / 4⟩ bp1 (-(1 / 4 : ℂ)) (Complex.I / 2) 0 Complex.I
    TensorEquiv (![1, defectiveM, Y₁, Y₂]) (defectiveTensor 1 c d) := by
  dsimp only
  let Pg := centralizerMat 1 0 0 (1 / 2)
  have hPg_det : Pg.det = 1 := by rw [centralizerMat_det]; norm_num
  have hPg_inv : Pg⁻¹ = centralizerMat 1 0 0 (-(1 / 2)) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Pg, centralizerMat, Matrix.mul_apply, Fin.sum_univ_four]
  refine ⟨Pg, 1, by rw [hPg_det]; norm_num, by simp, fun k => ?_⟩
  simp only [Matrix.one_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ,
    ite_true]
  fin_cases k
  · simp [defectiveTensor, Matrix.mul_nonsing_inv Pg (isUnit_iff_ne_zero.mpr (by rw [hPg_det]; norm_num))]
  · exact (centralizerMat_conj_defectiveM 1 0 0 (1 / 2) (by norm_num)).symm
  · rw [hPg_inv]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Pg, centralizerMat, normalFormY, defectiveTensor, defectiveB,
        Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  · rw [hPg_inv]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Pg, centralizerMat, normalFormY, defectiveTensor, defectiveC,
        Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Rotation gauge preserves the vanishing of `Ppoly` and `Qpoly` for all `s, p, q : ℂ`. -/
private theorem rotate_normalForm_PQ
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ur ui : ℝ) (hu : ur ^ 2 + ui ^ 2 = 1)
    (hP : ∀ s p q : ℂ, Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0)
    (hQ : ∀ s p q : ℂ, Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) :
    let u : ℂ := ⟨ur, ui⟩
    let w : ℂ := u ^ 2
    (∀ s p q : ℂ, Ppoly (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q = 0) ∧
    (∀ s p q : ℂ, Qpoly (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q = 0) := by
  dsimp only
  let u : ℂ := ⟨ur, ui⟩
  let w : ℂ := u ^ 2
  have hu_norm : u * star u = 1 := by
    apply Complex.ext
    · simp only [u, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im,
        Complex.one_re]; linarith [hu]
    · simp only [u, Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im,
        Complex.one_im]; ring
  have hu_ne : u ≠ 0 := by
    intro h; rw [h, zero_mul] at hu_norm; exact zero_ne_one hu_norm
  have hsu : star u = u⁻¹ := (inv_eq_of_mul_eq_one_right hu_norm).symm
  have hw_eq : w = u ^ 2 := rfl
  have hsw_eq : star w = (u ^ 2)⁻¹ := by
    dsimp only [w]; rw [star_pow, hsu, inv_pow]
  let D : Matrix (Fin 4) (Fin 4) ℂ :=
    !![u, 0, 0, 0; 0, star u, 0, 0; 0, 0, u, 0; 0, 0, 0, star u]
  let Dinv : Matrix (Fin 4) (Fin 4) ℂ :=
    !![star u, 0, 0, 0; 0, u, 0, 0; 0, 0, star u, 0; 0, 0, 0, u]
  have hDD : D * Dinv = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [D, Dinv, Matrix.mul_apply, Fin.sum_univ_four, hsu, mul_inv_cancel₀ hu_ne,
        inv_mul_cancel₀ hu_ne]
  have hDD' : Dinv * D = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [D, Dinv, Matrix.mul_apply, Fin.sum_univ_four, hsu, mul_inv_cancel₀ hu_ne,
        inv_mul_cancel₀ hu_ne]
  have hDdet : D.det * Dinv.det = 1 := by rw [← Matrix.det_mul, hDD, Matrix.det_one]
  have hconj (s p q : ℂ) :
      Tmat (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q =
      D * Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s (p * star w) (q * w) * Dinv := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Tmat, D, Dinv, Matrix.mul_apply, Fin.sum_univ_four, hsu, hw_eq] <;>
      ((field_simp [hu_ne]))
  constructor
  · intro s p q
    unfold Ppoly PpolyR
    dsimp only
    rw [hconj s p q]
    have h3 : ∀ A : Matrix (Fin 4) (Fin 4) ℂ,
        (D * A * Dinv) * (D * A * Dinv) * (D * A * Dinv) = D * (A * A * A) * Dinv := by
      intro A
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul,
          ← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul]
    rw [h3, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hDD', Matrix.one_mul]
    exact hP s (p * star w) (q * w)
  · intro s p q
    unfold Qpoly QpolyR
    dsimp only
    rw [hconj s p q, Matrix.det_mul, Matrix.det_mul]
    have h2 : ∀ A : Matrix (Fin 4) (Fin 4) ℂ,
        (D * A * Dinv) * (D * A * Dinv) = D * (A * A) * Dinv := by
      intro A
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul]
    rw [h2, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hDD', Matrix.one_mul]
    have hdet : ∀ d : ℂ, D.det * d * Dinv.det = d := by
      intro d; calc D.det * d * Dinv.det = (D.det * Dinv.det) * d := by ring
        _ = d := by rw [hDdet, one_mul]
    rw [hdet]
    exact hQ s (p * star w) (q * w)

/-- Full solve for a normalized defective 4-space `![1, defectiveM, Y₁, Y₂]`. -/
private theorem normalForm_defective_classification
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP_real : ∀ s pr qr : ℝ, Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0)
    (hQ_real : ∀ s pr qr : ℝ, Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0)
    (hn1_pos : 0 < normForm (normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1))
    (hn2_pos : 0 < normForm (normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I)) :
    ∃ eps c d : ℝ, (eps = 1 ∨ eps = -1) ∧ c < -(1 / 4 : ℝ) ∧
      TensorEquiv
        (![1, defectiveM,
           normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
           normalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I])
        (defectiveTensor eps c d) := by
  obtain ⟨hP, hQ⟩ := PQ_vanish_all_complex eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 hP_real hQ_real
  obtain ⟨hep2, hgp2, hgp1⟩ := low_order_elim eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 hP hQ
  subst hep2; subst hgp2; subst hgp1
  have hcpq_pos : 0 < -bp1.re - 1 / 8 -
      2 * (Complex.normSq eps1 + Complex.normSq eps2) ^ 2 -
      4 * Complex.normSq eps1 * Complex.normSq eps2 := by
    have hsum := cpq_formula_after_sub0 eps1 eps2 b1 b2 bp1 bp2
    dsimp only at hsum
    linarith
  by_cases he1 : eps1 = 0
  · by_cases he2 : eps2 = 0
    · subst he1; subst he2
      exfalso
      simp only [Complex.normSq_zero, add_zero, mul_zero, zero_pow two_ne_zero, sub_zero] at hcpq_pos
      simp only [star_zero, zero_pow two_ne_zero, mul_zero, neg_zero, sub_zero] at hP hQ
      exact branch_IV_impossible b1 b2 bp1 bp2 hcpq_pos hP hQ
    · -- Branch II: eps1 = 0, eps2 ≠ 0; rotate so eps2' = r > 0
      subst he1
      obtain ⟨ur, ui, hu, hrot⟩ := exists_unit_complex_sqrt (star eps2) (by simpa using he2)
      set w : ℂ := (⟨ur, ui⟩ : ℂ) ^ 2
      set r := Real.sqrt (Complex.normSq eps2)
      have hr : 0 < r := Real.sqrt_pos.mpr (Complex.normSq_pos.mpr he2)
      have hr2 : r ^ 2 = Complex.normSq eps2 := Real.sq_sqrt (Complex.normSq_nonneg eps2)
      have hw_eps2 : eps2 * w = (r : ℂ) := by
        have h1 : star (star eps2) = eps2 := star_star eps2
        have hns : Complex.normSq (star eps2) = Complex.normSq eps2 := by
          rw [Complex.star_def, Complex.normSq_conj]
        rw [h1, hns] at hrot
        simpa [w, r, mul_comm] using hrot
      have hrot_eq := rotate_normalForm 0 eps2 (2 * Complex.I * star (0 : ℂ) ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * 0 * eps2) (-(2 * Complex.I * eps2 ^ 2)) ur ui hu
      obtain ⟨hPr, hQr⟩ := rotate_normalForm_PQ 0 eps2 (2 * Complex.I * star (0 : ℂ) ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * 0 * eps2) (-(2 * Complex.I * eps2 ^ 2)) ur ui hu hP hQ
      dsimp only at hrot_eq hPr hQr
      change TensorEquiv _
        (![1, defectiveM,
           normalFormY (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
             (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) 1,
           normalFormY (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
             (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) Complex.I]) at hrot_eq
      change ∀ s p q : ℂ, Ppoly (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
        (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) s p q = 0 at hPr
      change ∀ s p q : ℂ, Qpoly (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
        (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) s p q = 0 at hQr
      have hgp2_rot : -(2 * Complex.I * eps2 ^ 2) * w ^ 2 = -(2 * Complex.I * (r : ℂ) ^ 2) := by
        rw [← hw_eps2]; ring
      simp only [zero_mul, star_zero, zero_pow two_ne_zero, mul_zero, sub_zero, hw_eps2, hgp2_rot] at hrot_eq hPr hQr
      have hcpq_r : 0 < -bp1.re - 1 / 8 - 2 * r ^ 4 := by
        simp only [Complex.normSq_zero, zero_add, zero_mul, mul_zero, sub_zero] at hcpq_pos
        have hr4 : r ^ 4 = Complex.normSq eps2 ^ 2 := by linear_combination (r ^ 2 + Complex.normSq eps2) * hr2
        linarith
      obtain ⟨hr_half, hb1_eq, hb2_eq, hbp2_eq, hcre⟩ :=
        branch_II_solve r hr (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) hcpq_r hPr hQr
      refine ⟨-1, bp1.re, bp1.im, Or.inr rfl, hcre, ?_⟩
      have hfam := family_II_eq_defectiveTensor bp1.re bp1.im
      have hbp1_eta : (⟨bp1.re, bp1.im⟩ : ℂ) = bp1 := Complex.eta bp1
      rw [hbp1_eta] at hfam
      have h1_half : ((1 / 2 : ℝ) : ℂ) = (1 / 2 : ℂ) := by norm_num
      have hgp2_half : -(2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2) = -Complex.I / 2 := by
        rw [h1_half]; ring
      rw [hr_half, hb1_eq, hb2_eq, hbp2_eq, hgp2_half, h1_half, hfam.1, hfam.2] at hrot_eq
      simp only [zero_mul, star_zero, zero_pow two_ne_zero, mul_zero, sub_zero]
      exact hrot_eq
  · by_cases he2 : eps2 = 0
    · -- Branch III: eps2 = 0, eps1 ≠ 0; rotate so eps1' = r > 0
      subst he2
      obtain ⟨ur, ui, hu, hrot⟩ := exists_unit_complex_sqrt eps1 he1
      set w : ℂ := (⟨ur, ui⟩ : ℂ) ^ 2
      set r := Real.sqrt (Complex.normSq eps1)
      have hr : 0 < r := Real.sqrt_pos.mpr (Complex.normSq_pos.mpr he1)
      have hr2 : r ^ 2 = Complex.normSq eps1 := Real.sq_sqrt (Complex.normSq_nonneg eps1)
      have hw_eps1 : eps1 * star w = (r : ℂ) := by
        have h1 := congrArg star hrot
        simp only [star_mul, star_star, star_ofReal_eq] at h1
        simpa [w, r, mul_comm] using h1
      have hrot_eq := rotate_normalForm eps1 0 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * eps1 * 0) (-(2 * Complex.I * (0 : ℂ) ^ 2)) ur ui hu
      obtain ⟨hPr, hQr⟩ := rotate_normalForm_PQ eps1 0 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * eps1 * 0) (-(2 * Complex.I * (0 : ℂ) ^ 2)) ur ui hu hP hQ
      dsimp only at hrot_eq hPr hQr
      change TensorEquiv _
        (![1, defectiveM,
           normalFormY (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
             (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) 1,
           normalFormY (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
             (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) Complex.I]) at hrot_eq
      change ∀ s p q : ℂ, Ppoly (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
        (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) s p q = 0 at hPr
      change ∀ s p q : ℂ, Qpoly (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
        (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) s p q = 0 at hQr
      have hep2_rot : 2 * Complex.I * star eps1 ^ 2 * w ^ 2 = 2 * Complex.I * (r : ℂ) ^ 2 := by
        have h1 : w * star eps1 = (r : ℂ) := by simpa [w, r] using hrot
        calc
          2 * Complex.I * star eps1 ^ 2 * w ^ 2 = 2 * Complex.I * (w * star eps1) ^ 2 := by ring
          _ = 2 * Complex.I * (r : ℂ) ^ 2 := by rw [h1]
      simp only [zero_mul, mul_zero, zero_pow two_ne_zero, neg_zero, sub_zero, hw_eps1, hep2_rot] at hrot_eq hPr hQr
      have hcpq_r : 0 < -bp1.re - 1 / 8 - 2 * r ^ 4 := by
        simp only [Complex.normSq_zero, add_zero, mul_zero, sub_zero] at hcpq_pos
        have hr4 : r ^ 4 = Complex.normSq eps1 ^ 2 := by linear_combination (r ^ 2 + Complex.normSq eps1) * hr2
        linarith
      obtain ⟨hr_half, hb1_eq, hb2_eq, hbp2_eq, hcre⟩ :=
        branch_III_solve r hr (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) hcpq_r hPr hQr
      refine ⟨1, bp1.re, bp1.im, Or.inl rfl, hcre, ?_⟩
      have hfam := family_III_equiv_defectiveTensor bp1.re bp1.im
      have hbp1_eta : (⟨bp1.re, bp1.im⟩ : ℂ) = bp1 := Complex.eta bp1
      rw [hbp1_eta] at hfam
      have h1_half : ((1 / 2 : ℝ) : ℂ) = (1 / 2 : ℂ) := by norm_num
      have hep2_half : 2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2 = Complex.I / 2 := by
        rw [h1_half]; ring
      rw [hr_half, hb1_eq, hb2_eq, hbp2_eq, hep2_half, h1_half] at hrot_eq
      simp only [mul_zero, zero_pow two_ne_zero, neg_zero, sub_zero]
      exact tensorEquiv_trans hrot_eq hfam
    · exfalso
      exact branch_I_impossible eps1 eps2 b1 b2 bp1 bp2 he1 he2 hcpq_pos hP hQ

/-- Case 2 (Defective slice): any traceless everywhere-repeated division 4-space
containing a defective slice is equivalent to `defectiveTensor eps c d`
with `eps ∈ {1, -1}` and `c < -1/4`. -/
private theorem defective_case_classification
    (X₁ X₂ X₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivisionFourSpace X₁ X₂ X₃)
    (htr1 : X₁.trace = 0) (htr2 : X₂.trace = 0) (htr3 : X₃.trace = 0)
    (htr_cubed : ∀ x y z : ℝ,
      let X := x • X₁ + y • X₂ + z • X₃
      (X * X * X).trace = 0)
    (hdet_norm : ∀ x y z : ℝ,
      let X := x • X₁ + y • X₂ + z • X₃
      X.det = (normForm X) ^ 2)
    (hch_sq : ∀ x y z : ℝ,
      let X := x • X₁ + y • X₂ + z • X₃
      (X ^ 2 + normForm X • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0)
    (hnpos : ∀ x y z : ℝ, (x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) →
      0 < normForm (x • X₁ + y • X₂ + z • X₃))
    (x₀ y₀ z₀ : ℝ)
    (hdef : (x₀ • X₁ + y₀ • X₂ + z₀ • X₃) ^ 2 +
      normForm (x₀ • X₁ + y₀ • X₂ + z₀ • X₃) • (1 : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0) :
    ∃ eps c d : ℝ, (eps = 1 ∨ eps = -1) ∧ c < -(1 / 4 : ℝ) ∧
      TensorEquiv (![1, X₁, X₂, X₃]) (defectiveTensor eps c d) := by
  have hxyz_ne : x₀ ≠ 0 ∨ y₀ ≠ 0 ∨ z₀ ≠ 0 := by
    by_contra! h
    rcases h with ⟨rfl, rfl, rfl⟩
    apply hdef
    simp [normForm]
  have hn0 : 0 < normForm (x₀ • X₁ + y₀ • X₂ + z₀ • X₃) := hnpos x₀ y₀ z₀ hxyz_ne
  let r₀ := Real.sqrt (normForm (x₀ • X₁ + y₀ • X₂ + z₀ • X₃))
  have hr₀_pos : 0 < r₀ := Real.sqrt_pos.mpr hn0
  have hr₀_sq : r₀ ^ 2 = normForm (x₀ • X₁ + y₀ • X₂ + z₀ • X₃) := Real.sq_sqrt hn0.le
  -- Step 1: extend X = r₀⁻¹ • (x₀ X₁ + y₀ X₂ + z₀ X₃) to a traceless basis (X, W₁, W₂)
  obtain ⟨A3, hA3_det, hA00, hA01, hA02⟩ := extend_basis_fin3 (r₀⁻¹ * x₀) (r₀⁻¹ * y₀) (r₀⁻¹ * z₀)
    (by rcases hxyz_ne with h | h | h
        · exact Or.inl (mul_ne_zero (inv_ne_zero hr₀_pos.ne') h)
        · exact Or.inr (Or.inl (mul_ne_zero (inv_ne_zero hr₀_pos.ne') h))
        · exact Or.inr (Or.inr (mul_ne_zero (inv_ne_zero hr₀_pos.ne') h)))
  let X := A3 0 0 • X₁ + A3 0 1 • X₂ + A3 0 2 • X₃
  let W₁' := A3 1 0 • X₁ + A3 1 1 • X₂ + A3 1 2 • X₃
  let W₂' := A3 2 0 • X₁ + A3 2 1 • X₂ + A3 2 2 • X₃
  have hX_eq : X = r₀⁻¹ • (x₀ • X₁ + y₀ • X₂ + z₀ • X₃) := by
    dsimp only [X]; rw [hA00, hA01, hA02]; module
  have hnX : normForm X = 1 := by
    rw [hX_eq, normForm_smul, inv_pow, hr₀_sq, inv_mul_cancel₀ hn0.ne']
  have hX_sq2 : (X ^ 2 + 1) ^ 2 = 0 := by
    have := hch_sq (A3 0 0) (A3 0 1) (A3 0 2)
    dsimp only at this
    change (X ^ 2 + normForm X • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 at this
    simpa [hnX] using this
  have hX_def : X ^ 2 + 1 ≠ 0 := by
    intro h0
    apply hdef
    have h1 := congrArg (fun M => r₀ ^ 2 • M) h0
    rw [smul_add, smul_zero, hX_eq, smul_pow, smul_smul, ← mul_pow,
      mul_inv_cancel₀ hr₀_pos.ne', one_pow, one_smul, hr₀_sq] at h1
    exact h1
  -- Orthogonalize W₁', W₂' against X with respect to normBilin (normForm X = 1)
  let c₁ := normBilin W₁' X
  let c₂ := normBilin W₂' X
  let W₁ := W₁' - c₁ • X
  let W₂ := W₂' - c₂ • X
  have heq_base : TensorEquiv (![1, X, W₁, W₂]) (![1, X₁, X₂, X₃]) := by
    let S₁ : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0;
         0, A3 0 0, A3 0 1, A3 0 2;
         0, A3 1 0, A3 1 1, A3 1 2;
         0, A3 2 0, A3 2 1, A3 2 2]
    have hS₁ : S₁.det ≠ 0 := by
      have hd : S₁.det = A3.det := by
        rw [Matrix.det_succ_row_zero]
        simp [S₁, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact hA3_det
    let S₂ : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0;
         0, 1, 0, 0;
         0, -c₁, 1, 0;
         0, -c₂, 0, 1]
    have hS₂ : S₂.det ≠ 0 := by
      rw [Matrix.det_succ_row_zero]
      simp [S₂, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    have he1 : TensorEquiv (![1, X, W₁', W₂']) (![1, X₁, X₂, X₃]) := by
      refine ⟨1, S₁, by simp, hS₁, fun k => ?_⟩
      fin_cases k <;> simp [S₁, Fin.sum_univ_four, X, W₁', W₂']
    have he2 : TensorEquiv (![1, X, W₁, W₂]) (![1, X, W₁', W₂']) := by
      refine ⟨1, S₂, by simp, hS₂, fun k => ?_⟩
      fin_cases k <;> simp [S₂, Fin.sum_univ_four, W₁, W₂] <;> abel
    exact tensorEquiv_trans he2 he1
  -- Step 2: Conjugate X to defectiveM via P
  obtain ⟨P, hPdet, hPXP⟩ := defective_slice_conjugate_to_defectiveM X hX_sq2 hX_def
  let U₁ := P⁻¹ * W₁ * P
  let U₂ := P⁻¹ * W₂ * P
  have hPinv_det : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hPdet
  have hPinv_inv : (P⁻¹)⁻¹ = P := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet)
  have heq_conj : TensorEquiv (![1, defectiveM, U₁, U₂]) (![1, X, W₁, W₂]) := by
    refine ⟨P⁻¹, 1, hPinv_det, by simp, fun k => ?_⟩
    rw [hPinv_inv]
    fin_cases k
    · simp [Matrix.one_apply, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet)]
    · simpa [Matrix.one_apply] using hPXP.symm
    · simp [Matrix.one_apply, U₁]
    · simp [Matrix.one_apply, U₂]
  have heq_U : TensorEquiv (![1, defectiveM, U₁, U₂]) (![1, X₁, X₂, X₃]) :=
    tensorEquiv_trans heq_conj heq_base
  -- Express any linear combination of (defectiveM, U₁, U₂) as P⁻¹ * (comb of X₁, X₂, X₃) * P
  have hcomb_U (s y₁ y₂ : ℝ) :
      ∃ a₁ a₂ a₃ : ℝ,
        s • defectiveM + y₁ • U₁ + y₂ • U₂ = P⁻¹ * (a₁ • X₁ + a₂ • X₂ + a₃ • X₃) * P ∧
        ((s ≠ 0 ∨ y₁ ≠ 0 ∨ y₂ ≠ 0) → (a₁ ≠ 0 ∨ a₂ ≠ 0 ∨ a₃ ≠ 0)) := by
    let b0 := s - y₁ * c₁ - y₂ * c₂
    let a₁ := b0 * A3 0 0 + y₁ * A3 1 0 + y₂ * A3 2 0
    let a₂ := b0 * A3 0 1 + y₁ * A3 1 1 + y₂ * A3 2 1
    let a₃ := b0 * A3 0 2 + y₁ * A3 1 2 + y₂ * A3 2 2
    refine ⟨a₁, a₂, a₃, ?_, ?_⟩
    · have hlin : s • X + y₁ • W₁ + y₂ • W₂ = a₁ • X₁ + a₂ • X₂ + a₃ • X₃ := by
        dsimp only [W₁, W₂, X, W₁', W₂', a₁, a₂, a₃, b0]; module
      rw [← hlin, ← hPXP]
      dsimp only [U₁, U₂]
      simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]
    · intro hne
      by_contra! hz
      rcases hz with ⟨ha1, ha2, ha3⟩
      have hvec : A3ᵀ *ᵥ ![b0, y₁, y₂] = 0 := by
        ext i; fin_cases i
        · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]; linarith [ha1]
        · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]; linarith [ha2]
        · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]; linarith [ha3]
      have hdetT : A3ᵀ.det ≠ 0 := by simpa using hA3_det
      have hmul := congrArg (fun v => (A3ᵀ)⁻¹ *ᵥ v) hvec
      rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hdetT),
        Matrix.one_mulVec, Matrix.mulVec_zero] at hmul
      have hb0_0 : b0 = 0 := by simpa using congrFun hmul 0
      have hy1_0 : y₁ = 0 := by simpa using congrFun hmul 1
      have hy2_0 : y₂ = 0 := by simpa using congrFun hmul 2
      have hs_0 : s = 0 := by dsimp [b0] at hb0_0; rw [hy1_0, hy2_0] at hb0_0; linarith
      rcases hne with h | h | h
      · exact h hs_0
      · exact h hy1_0
      · exact h hy2_0
  have hconj_trace (M : Matrix (Fin 4) (Fin 4) ℝ) : (P⁻¹ * M * P).trace = M.trace := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
      Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mul]
  have hconj_mul (M N : Matrix (Fin 4) (Fin 4) ℝ) :
      (P⁻¹ * M * P) * (P⁻¹ * N * P) = P⁻¹ * (M * N) * P := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc P P⁻¹, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet),
      Matrix.one_mul]
  have hconj_det (M : Matrix (Fin 4) (Fin 4) ℝ) : (P⁻¹ * M * P).det = M.det := by
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    field_simp [hPdet]
  have hconj_norm (M : Matrix (Fin 4) (Fin 4) ℝ) : normForm (P⁻¹ * M * P) = normForm M := by
    unfold normForm; rw [hconj_mul, hconj_trace]
  -- Properties of (defectiveM, U₁, U₂)
  have hdiv_U : IsDivisionFourSpace defectiveM U₁ U₂ := by
    intro r s y₁ y₂ hne
    obtain ⟨a₁, a₂, a₃, hcomb, ha_ne⟩ := hcomb_U s y₁ y₂
    have hfull : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • defectiveM + y₁ • U₁ + y₂ • U₂ =
        P⁻¹ * (r • 1 + a₁ • X₁ + a₂ • X₂ + a₃ • X₃) * P := by
      have h1 : P⁻¹ * (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)) * P = r • 1 := by
        rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
          Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet)]
      calc
        r • 1 + s • defectiveM + y₁ • U₁ + y₂ • U₂
            = r • 1 + (s • defectiveM + y₁ • U₁ + y₂ • U₂) := by abel
        _ = P⁻¹ * (r • 1) * P + P⁻¹ * (a₁ • X₁ + a₂ • X₂ + a₃ • X₃) * P := by rw [h1, hcomb]
        _ = P⁻¹ * (r • 1 + a₁ • X₁ + a₂ • X₂ + a₃ • X₃) * P := by
              simp only [Matrix.mul_add, Matrix.add_mul, add_assoc]
    rw [hfull, hconj_det]
    apply hdiv
    rcases hne with hr | hs | hy1 | hy2
    · exact Or.inl hr
    · rcases ha_ne (Or.inl hs) with h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
    · rcases ha_ne (Or.inr (Or.inl hy1)) with h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
    · rcases ha_ne (Or.inr (Or.inr hy2)) with h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
  have hU_props (s y₁ y₂ : ℝ) :
      let Z := s • defectiveM + y₁ • U₁ + y₂ • U₂
      Z.trace = 0 ∧ (Z * Z * Z).trace = 0 ∧ Z.det = (normForm Z) ^ 2 ∧
      ((s ≠ 0 ∨ y₁ ≠ 0 ∨ y₂ ≠ 0) → 0 < normForm Z) := by
    obtain ⟨a₁, a₂, a₃, hcomb, ha_ne⟩ := hcomb_U s y₁ y₂
    dsimp only
    rw [hcomb, hconj_trace, hconj_mul, hconj_mul, hconj_trace, hconj_det, hconj_norm]
    refine ⟨?_, htr_cubed a₁ a₂ a₃, hdet_norm a₁ a₂ a₃, fun h => hnpos a₁ a₂ a₃ (ha_ne h)⟩
    simp [Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3]
  have horth_U₁ : (defectiveM * U₁).trace = 0 := by
    have h1 : normBilin W₁ X = 0 := by
      dsimp only [W₁]; rw [sub_eq_add_neg, normBilin_add_left, ← neg_smul, normBilin_smul_left]
      change c₁ + -c₁ * normForm X = 0; rw [hnX]; ring
    rw [← hPXP]
    dsimp only [U₁]
    rw [hconj_mul, hconj_trace, Matrix.trace_mul_comm]
    unfold normBilin at h1; linarith
  have horth_U₂ : (defectiveM * U₂).trace = 0 := by
    have h2 : normBilin W₂ X = 0 := by
      dsimp only [W₂]; rw [sub_eq_add_neg, normBilin_add_left, ← neg_smul, normBilin_smul_left]
      change c₂ + -c₂ * normForm X = 0; rw [hnX]; ring
    rw [← hPXP]
    dsimp only [U₂]
    rw [hconj_mul, hconj_trace, Matrix.trace_mul_comm]
    unfold normBilin at h2; linarith
  -- Step 3: Lower-left blocks of U₁, U₂ are anticonformal and form a bijection to ℝ²
  have hll1 := defectiveM_orthog_lower_left U₁ (by simpa using (hU_props 0 1 0).1) horth_U₁
    (fun s => by simpa using (hU_props s 1 0).2.1)
    (fun s => by simpa using (hU_props s 1 0).2.2.1)
  have hll2 := defectiveM_orthog_lower_left U₂ (by simpa using (hU_props 0 0 1).1) horth_U₂
    (fun s => by simpa using (hU_props s 0 1).2.1)
    (fun s => by simpa using (hU_props s 0 1).2.2.1)
  have hbij := lower_left_bijection U₁ U₂ hdiv_U hll1 hll2
  -- Invert the 2×2 matrix [[U₁ 2 0, U₂ 2 0], [U₁ 2 1, U₂ 2 1]] to get (V₁, V₂) with (V₁)₂₁ = K, (V₂)₂₁ = L
  let Δ := U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0
  have hΔ : Δ ≠ 0 := hbij
  let p₁₁ := U₂ 2 1 / Δ
  let p₁₂ := -U₁ 2 1 / Δ
  let p₂₁ := -U₂ 2 0 / Δ
  let p₂₂ := U₁ 2 0 / Δ
  let V₁ := p₁₁ • U₁ + p₁₂ • U₂
  let V₂ := p₂₁ • U₁ + p₂₂ • U₂
  have hV_det : p₁₁ * p₂₂ - p₁₂ * p₂₁ ≠ 0 := by
    have h : p₁₁ * p₂₂ - p₁₂ * p₂₁ = 1 / Δ := by
      dsimp only [p₁₁, p₁₂, p₂₁, p₂₂]; field_simp [hΔ]; dsimp [Δ]; ring
    rw [h]; exact div_ne_zero one_ne_zero hΔ
  have heq_V : TensorEquiv (![1, defectiveM, V₁, V₂]) (![1, defectiveM, U₁, U₂]) := by
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, p₁₁, p₁₂; 0, 0, p₂₁, p₂₂]
    have hR : R.det ≠ 0 := by
      have hd : R.det = p₁₁ * p₂₂ - p₁₂ * p₂₁ := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact hV_det
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k <;> simp [R, Fin.sum_univ_four, V₁, V₂]
  have hV1_ll : V₁ 2 0 = 1 ∧ V₁ 2 1 = 0 ∧ V₁ 3 0 = 0 ∧ V₁ 3 1 = -1 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      field_simp [hΔ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂, ← hll1.1, ← hll2.1]
      field_simp [hΔ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      have h31 : U₁ 3 1 = -U₁ 2 0 := by linarith [hll1.2]
      have h31' : U₂ 3 1 = -U₂ 2 0 := by linarith [hll2.2]
      rw [h31, h31']; field_simp [hΔ]; dsimp [Δ]; ring
  have hV2_ll : V₂ 2 0 = 0 ∧ V₂ 2 1 = 1 ∧ V₂ 3 0 = 1 ∧ V₂ 3 1 = 0 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      field_simp [hΔ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂, ← hll1.1, ← hll2.1]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      have h31 : U₁ 3 1 = -U₁ 2 0 := by linarith [hll1.2]
      have h31' : U₂ 3 1 = -U₂ 2 0 := by linarith [hll2.2]
      rw [h31, h31']; field_simp [hΔ]; ring
  -- Step 4: Kill e'₁ by centralizer conjugation Q
  have hkill := kill_ep1_by_centralizer V₁ V₂ hV1_ll hV2_ll
  dsimp only at hkill
  set br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
  set bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
  set Q := centralizerMat 1 0 br bi
  set Y₁ := Q * V₁ * Q⁻¹
  set Y₂ := Q * V₂ * Q⁻¹
  rcases hkill with ⟨hQdet, hQM, hY1_ll, hY2_ll, hep1_r, hep1_i⟩
  have hQne : Q.det ≠ 0 := by rw [hQdet]; norm_num
  have hQconj_tr (M : Matrix (Fin 4) (Fin 4) ℝ) : (Q * M * Q⁻¹).trace = M.trace := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQne), Matrix.one_mul]
  have hQconj_mul (M N : Matrix (Fin 4) (Fin 4) ℝ) :
      (Q * M * Q⁻¹) * (Q * N * Q⁻¹) = Q * (M * N) * Q⁻¹ := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Q⁻¹ Q, Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQne),
      Matrix.one_mul]
  have hQconj_det (M : Matrix (Fin 4) (Fin 4) ℝ) : (Q * M * Q⁻¹).det = M.det := by
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, hQdet]; simp
  have hQconj_norm (M : Matrix (Fin 4) (Fin 4) ℝ) : normForm (Q * M * Q⁻¹) = normForm M := by
    unfold normForm; rw [hQconj_mul, hQconj_tr]
  have heq_Y : TensorEquiv (![1, defectiveM, Y₁, Y₂]) (![1, defectiveM, V₁, V₂]) := by
    refine ⟨Q, 1, hQne, by simp, fun k => ?_⟩
    fin_cases k
    · simp [Matrix.one_apply, Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr hQne)]
    · simpa [Matrix.one_apply] using hQM.symm
    · simp [Matrix.one_apply, Y₁]
    · simp [Matrix.one_apply, Y₂]
  have hY_comb (s pr qr : ℝ) :
      s • defectiveM + pr • Y₁ + qr • Y₂ =
        Q * (s • defectiveM + (pr * p₁₁ + qr * p₂₁) • U₁ + (pr * p₁₂ + qr * p₂₂) • U₂) * Q⁻¹ := by
    have hV : s • defectiveM + pr • V₁ + qr • V₂ =
        s • defectiveM + (pr * p₁₁ + qr * p₂₁) • U₁ + (pr * p₁₂ + qr * p₂₂) • U₂ := by
      dsimp only [V₁, V₂]; module
    rw [← hV]
    simp only [Y₁, Y₂, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, hQM]
  have hY1_tr : Y₁.trace = 0 := by
    have := hY_comb 0 1 0; simp only [zero_smul, zero_add, one_smul, add_zero] at this
    rw [this, hQconj_tr]; simpa using (hU_props 0 p₁₁ p₁₂).1
  have hY2_tr : Y₂.trace = 0 := by
    have := hY_comb 0 0 1; simp only [zero_smul, zero_add, one_smul, add_zero] at this
    rw [this, hQconj_tr]; simpa using (hU_props 0 p₂₁ p₂₂).1
  have hY1_orth : (defectiveM * Y₁).trace = 0 := by
    rw [← hQM]; dsimp only [Y₁]; rw [hQconj_mul, hQconj_tr]
    dsimp only [V₁]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, horth_U₁, horth_U₂]
    simp
  have hY2_orth : (defectiveM * Y₂).trace = 0 := by
    rw [← hQM]; dsimp only [Y₂]; rw [hQconj_mul, hQconj_tr]
    dsimp only [V₂]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, horth_U₁, horth_U₂]
    simp
  -- Step 5: Extract the 9 complex parameters and invoke normalForm_defective_classification
  obtain ⟨eps1, eps2, ep2, b1, b2, bp1, bp2, gp1, gp2, hY1_eq, hY2_eq⟩ :=
    extract_normalForm_params Y₁ Y₂ hY1_tr hY2_tr hY1_orth hY2_orth hY1_ll hY2_ll hep1_r hep1_i
  have hPQ_real (s pr qr : ℝ) :
      Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 ∧
      Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    let Mreal := s • defectiveM + pr • Y₁ + qr • Y₂
    have hT := Cmat_conj_normalForm eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s pr qr
    dsimp only at hT
    rw [← hY1_eq, ← hY2_eq] at hT
    have hM_props := hU_props s (pr * p₁₁ + qr * p₂₁) (pr * p₁₂ + qr * p₂₂)
    dsimp only at hM_props
    have hM_tr3 : (Mreal * Mreal * Mreal).trace = 0 := by
      dsimp only [Mreal]; rw [hY_comb, hQconj_mul, hQconj_mul, hQconj_tr]; exact hM_props.2.1
    have hM_det : 16 * Mreal.det - ((Mreal * Mreal).trace) ^ 2 = 0 := by
      have hd : Mreal.det = (normForm Mreal) ^ 2 := by
        dsimp only [Mreal]; rw [hY_comb, hQconj_det, hQconj_norm]; exact hM_props.2.2.1
      rw [hd]; unfold normForm; ring
    have hCdet : Cmat.det * Cinv.det = 1 := by
      rw [← Matrix.det_mul, Cmat_mul_Cinv, Matrix.det_one]
    constructor
    · unfold Ppoly PpolyR
      dsimp only
      rw [← hT]
      have h3 : (Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv) *
          (Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv) *
          (Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv) =
          Cmat * (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)) * Cinv := by
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc Cinv Cmat, Cinv_mul_Cmat, Matrix.one_mul,
            ← Matrix.mul_assoc Cinv Cmat, Cinv_mul_Cmat, Matrix.one_mul]
      rw [h3, Matrix.trace_mul_comm, ← Matrix.mul_assoc, Cinv_mul_Cmat, Matrix.one_mul]
      have hmap : (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)).trace =
          algebraMap ℝ ℂ ((Mreal * Mreal * Mreal).trace) := by
        rw [ringHom_map_trace, matrix_map_mul, matrix_map_mul]
      rw [hmap, hM_tr3, map_zero]
    · unfold Qpoly QpolyR
      dsimp only
      rw [← hT]
      have h2 : (Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv) *
          (Cmat * Mreal.map (algebraMap ℝ ℂ) * Cinv) =
          Cmat * (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)) * Cinv := by
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc Cinv Cmat, Cinv_mul_Cmat, Matrix.one_mul]
      rw [h2, Matrix.trace_mul_comm, ← Matrix.mul_assoc, Cinv_mul_Cmat, Matrix.one_mul,
        Matrix.det_mul, Matrix.det_mul]
      have hdet_eq : Cmat.det * (Mreal.map (algebraMap ℝ ℂ)).det * Cinv.det =
          (Mreal.map (algebraMap ℝ ℂ)).det := by
        calc
          Cmat.det * (Mreal.map (algebraMap ℝ ℂ)).det * Cinv.det
              = (Cmat.det * Cinv.det) * (Mreal.map (algebraMap ℝ ℂ)).det := by ring
          _ = (Mreal.map (algebraMap ℝ ℂ)).det := by rw [hCdet, one_mul]
      rw [hdet_eq]
      have hmap : 16 * (Mreal.map (algebraMap ℝ ℂ)).det -
          ((Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)).trace) ^ 2 =
          algebraMap ℝ ℂ (16 * Mreal.det - ((Mreal * Mreal).trace) ^ 2) := by
        rw [map_sub, map_mul, map_ofNat, map_pow, RingHom.map_det, RingHom.mapMatrix_apply,
          ringHom_map_trace, matrix_map_mul]
      rw [hmap, hM_det, map_zero]
  have hn1_pos : 0 < normForm Y₁ := by
    have h1 := hY_comb 0 1 0
    simp only [zero_smul, zero_add, one_smul, add_zero, one_mul, zero_mul] at h1
    rw [h1, hQconj_norm]
    have h0 : 0 < normForm ((0 : ℝ) • defectiveM + p₁₁ • U₁ + p₁₂ • U₂) := by
      apply (hU_props 0 p₁₁ p₁₂).2.2.2
      right
      by_contra! hz
      rw [hz.1, hz.2] at hV_det; simp at hV_det
    simpa using h0
  have hn2_pos : 0 < normForm Y₂ := by
    have h2 := hY_comb 0 0 1
    simp only [zero_smul, zero_add, one_smul, add_zero, one_mul, zero_mul] at h2
    rw [h2, hQconj_norm]
    have h0 : 0 < normForm ((0 : ℝ) • defectiveM + p₂₁ • U₁ + p₂₂ • U₂) := by
      apply (hU_props 0 p₂₁ p₂₂).2.2.2
      right
      by_contra! hz
      rw [hz.1, hz.2] at hV_det; simp at hV_det
    simpa using h0
  rw [hY1_eq] at hn1_pos
  rw [hY2_eq] at hn2_pos
  obtain ⟨eps, c, d, heps, hc, hclass⟩ :=
    normalForm_defective_classification eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2
      (fun s pr qr => (hPQ_real s pr qr).1)
      (fun s pr qr => (hPQ_real s pr qr).2)
      hn1_pos hn2_pos
  rw [← hY1_eq, ← hY2_eq] at hclass
  have heq_total : TensorEquiv (![1, X₁, X₂, X₃]) (defectiveTensor eps c d) :=
    tensorEquiv_trans (tensorEquiv_symm (tensorEquiv_trans (tensorEquiv_trans heq_Y heq_V) heq_U)) hclass
  exact ⟨eps, c, d, heps, hc, heq_total⟩

/-! ### Part 5: Main Classification and Rank-8 Theorems (R34 Theorem B) -/

/-- **R34 Theorem B (Complete Classification of Everywhere-Repeated Real Division 4-Spaces):**
any 4-dimensional real division space `span(1, M, A, D)` in which every slice has
repeated quadratic characteristic polynomial `(λ^2 - 2α λ + β)^2` is conjugate
(up to invertible slice map) to either:
- Hamilton left multiplication `qL (e ·)` (all traceless slices semisimple), or
- the defective 2-parameter family `defectiveTensor eps c d` with `eps ∈ {1, -1}`
  and `c < -1/4` (some traceless slice defective). -/
public theorem everywhere_repeated_division_classification
    (M A D : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivisionFourSpace M A D)
    (hrep : ∀ r x y z : ℝ,
      let X := r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D
      ∃ α β : ℝ, X.charpoly =
        (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    (∃ (P R : Matrix (Fin 4) (Fin 4) ℝ),
      P.det ≠ 0 ∧ R.det ≠ 0 ∧
      ∀ k : Fin 4, (![1, M, A, D] : Tensor3 ℝ 4 4 4) k =
        P * (∑ h : Fin 4, R k h • qL (e h)) * P⁻¹) ∨
    (∃ (eps c d : ℝ) (P R : Matrix (Fin 4) (Fin 4) ℝ),
      (eps = 1 ∨ eps = -1) ∧ c < -(1 / 4 : ℝ) ∧ P.det ≠ 0 ∧ R.det ≠ 0 ∧
      ∀ k : Fin 4, (![1, M, A, D] : Tensor3 ℝ 4 4 4) k =
        P * (∑ h : Fin 4, R k h • defectiveTensor eps c d h) * P⁻¹) := by
  obtain ⟨hdiv₀, heq₀⟩ := isDivisionFourSpace_of_traceless M A D hdiv
  set X₁ := M - (M.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  set X₂ := A - (A.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  set X₃ := D - (D.trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  have htr1 : X₁.trace = 0 := by
    simp [X₁, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]
  have htr2 : X₂.trace = 0 := by
    simp [X₂, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]
  have htr3 : X₃.trace = 0 := by
    simp [X₃, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one]
  have hX_props (x y z : ℝ) :
      let X := x • X₁ + y • X₂ + z • X₃
      (X ^ 2 + normForm X • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 ∧
      (X * X * X).trace = 0 ∧ X.det = (normForm X) ^ 2 ∧
      X.charpoly = (Polynomial.X ^ 2 + Polynomial.C (normForm X)) ^ 2 := by
    dsimp only
    set X := x • X₁ + y • X₂ + z • X₃
    have htrX : X.trace = 0 := by
      simp [X, Matrix.trace_add, Matrix.trace_smul, htr1, htr2, htr3]
    have hX_orig : X = (-(x * (M.trace / 4) + y * (A.trace / 4) + z * (D.trace / 4))) •
        (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D := by
      dsimp only [X, X₁, X₂, X₃]; module
    obtain ⟨α, β, hchar⟩ := hrep (-(x * (M.trace / 4) + y * (A.trace / 4) + z * (D.trace / 4))) x y z
    rw [← hX_orig] at hchar
    obtain ⟨_, hch, htr3', hdet', hchar'⟩ := traceless_repeated_props X htrX α β hchar
    exact ⟨hch, htr3', hdet', hchar'⟩
  have hnpos (x y z : ℝ) (hne : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
      0 < normForm (x • X₁ + y • X₂ + z • X₃) := by
    apply normForm_pos_of_division _ (hX_props x y z).2.2.2
    intro r
    have hcomb : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + (x • X₁ + y • X₂ + z • X₃) =
        r • 1 + x • X₁ + y • X₂ + z • X₃ := by abel
    rw [hcomb]
    apply hdiv₀
    rcases hne with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))
  by_cases hsemi : ∀ x y z : ℝ,
      let X := x • X₁ + y • X₂ + z • X₃
      X ^ 2 + normForm X • (1 : Matrix (Fin 4) (Fin 4) ℝ) = 0
  · left
    have hq := tensorEquiv_trans heq₀ (semisimple_case_classification X₁ X₂ X₃ hnpos hsemi)
    exact hq
  · right
    push Not at hsemi
    obtain ⟨x₀, y₀, z₀, hdef⟩ := hsemi
    obtain ⟨eps, c, d, heps, hc, hd⟩ :=
      defective_case_classification X₁ X₂ X₃ hdiv₀ htr1 htr2 htr3
        (fun x y z => (hX_props x y z).2.1)
        (fun x y z => (hX_props x y z).2.2.1)
        (fun x y z => (hX_props x y z).1)
        hnpos x₀ y₀ z₀ hdef
    have htot := tensorEquiv_trans heq₀ hd
    rcases htot with ⟨P, R, hP, hR, hT⟩
    exact ⟨eps, c, d, P, R, heps, hc, hP, hR, hT⟩

/-- **Unconditional Rank-8 Bound for Every Everywhere-Repeated Real Division 4-Space:**
any real division 4-space `span(1, M, A, D)` with no simple-spectrum slice has
real tensor rank at most 8 (closing both the quaternion branch via
`hamilton_quaternions_hasRankLe_eight` and the defective 2-parameter families
via `defectiveTensor_hasRankLe_eight`). -/
public theorem everywhere_repeated_division_fourSpace_hasRankLe_eight
    (M A D : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivisionFourSpace M A D)
    (hrep : ∀ r x y z : ℝ,
      let X := r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D
      ∃ α β : ℝ, X.charpoly =
        (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  rcases everywhere_repeated_division_classification M A D hdiv hrep with
    ⟨P, R, hP, hR, hT⟩ | ⟨eps, c, d, P, R, heps, hc, hP, hR, hT⟩
  · exact hasRankLe_of_tensorEquiv ⟨P, R, hP, hR, hT⟩ hamilton_quaternions_hasRankLe_eight
  · exact hasRankLe_of_tensorEquiv ⟨P, R, hP, hR, hT⟩
      (defectiveTensor_hasRankLe_eight eps c d heps hc)


end Maxrank444.Real.Div443
