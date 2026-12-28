module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.ToLin
import Maxrank444.Real.FactorLemma4RRank8
import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic

/-!
# R61 Leaf C Closure: C2.6 Model, C2.1 Independent `(d, e)`, and C2.1 Transpose Hypothesis

Formalization of the audited R61 Leaf C theorems (`REPORT.md` §2–§3, `FABLE_AUDIT83_R61.md`):
1. `leafC26_model_hasRankLe_eight`: the R60 C2.6 cone model `c26Tensor` has regular 4R
   column-contraction pencil `N(t, 5s, 7s, 0)` with determinant `-t⁴ + 23 s² t² - 25 s⁴`,
   giving `HasRankLe c26Tensor 8`.
2. `leafC21_indepDE_hasRankLe_eight`: unconditional closure of every C2.1 cone tensor with
   `rank(d, e) = 2` via Case A (`λ ∈ span(d, e)` → singular hyperplane / linear factor) and
   Case B (`λ ∉ span(d, e)` → injective 2-space of rank-≤-2 column-contraction slices).
3. `leafC21_transpose_r43_hypothesis`: for every C2.1 tensor (regardless of `rank(d, e)` or
   the cone syzygy), `Vᵀ` contains the rank-2 projection `P = diag(I₂, 0)` with `P *ᵥ e₃ = 0`
   and `{ X *ᵥ e₃ | X ∈ Vᵀ } = range P`, matching R43 Lemma 1.1 / Theorem 1.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix
open scoped BigOperators

set_option autoImplicit false

/-! ### 1. C2.6 Concrete R60 Cone Model -/

/-- The R60 C2.6 cone model matrix `M(s, u, v, w)` from R61 §3.1. -/
def c26Matrix (s u v w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![s, -w, u, -v;
     w,  s, 2 * v, u;
     v, -2 * u, w, 0;
     u,  v, 0, 0]

/-- The R60 C2.6 cone model tensor in coordinate order `(s, u, v, w)`. -/
def c26Tensor : Tensor3 ℝ 4 4 4 :=
  ![c26Matrix 1 0 0 0, c26Matrix 0 1 0 0, c26Matrix 0 0 1 0, c26Matrix 0 0 0 1]

/-- Frontal linear combination of `c26Tensor` equals `c26Matrix`. -/
theorem c26Tensor_linearCombination (x : Fin 4 → ℝ) :
    (∑ k, x k • c26Tensor k) = c26Matrix (x 0) (x 1) (x 2) (x 3) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [c26Tensor, c26Matrix, Fin.sum_univ_four] <;> ring

/-- Original-mode determinant of the C2.6 cone model:
`2 u⁴ + 5 u² v² + 2 v⁴ - (u² + v²) w²`. -/
theorem c26Tensor_det (s u v w : ℝ) :
    (c26Matrix s u v w).det =
      2 * u ^ 4 + 5 * u ^ 2 * v ^ 2 + 2 * v ^ 4 - (u ^ 2 + v ^ 2) * w ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [c26Matrix, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- Column-contraction (`modeB`) slice matrix `N(y)` of `c26Tensor` from R61 §3.1. -/
theorem c26Tensor_modeB_matrix (y : Fin 4 → ℝ) :
    (∑ k, y k • modeB c26Tensor k) =
      !![y 0,  y 2,    -y 3,  -y 1;
         y 1,  y 3,  2 * y 2,  y 0;
         0, -2 * y 1,  y 0,    y 2;
         0,    y 0,    y 1,    0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [modeB, c26Tensor, c26Matrix, Fin.sum_univ_four] <;> ring

/-- Exact column-contraction determinant `det N(y)` from R61 eq. (3.1). -/
theorem c26Tensor_modeB_det (y : Fin 4 → ℝ) :
    (∑ k, y k • modeB c26Tensor k).det =
      -(y 0) ^ 4 - 3 * (y 0) ^ 2 * (y 1) ^ 2 - 2 * (y 1) ^ 4 +
        (2 * (y 0) ^ 2 + (y 1) ^ 2) * (y 2) ^ 2 := by
  rw [c26Tensor_modeB_matrix, Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- Exact 4R pencil determinant on `y = (t, 5s, 7s, 0)` from R61 eq. (3.2). -/
theorem c26Tensor_modeB_pencil_det (s t : ℝ) :
    (∑ k, (![t, 5 * s, 7 * s, 0] : Fin 4 → ℝ) k • modeB c26Tensor k).det =
      -t ^ 4 + 23 * s ^ 2 * t ^ 2 - 25 * s ^ 4 := by
  rw [c26Tensor_modeB_det]
  simp
  ring

/-- **R61 §3.1 (`leafC26_model_hasRankLe_eight`):**
The concrete R60 C2.6 cone model has real tensor rank at most 8, certified by the
explicit 4R pencil `N(t, 5s, 7s, 0)` with roots `t / s = ±√((23 ± √429) / 2)`. -/
theorem leafC26_model_hasRankLe_eight : HasRankLe c26Tensor 8 := by
  let s : ℝ := Real.sqrt 429
  have hs_pos : 0 < s := Real.sqrt_pos.mpr (by norm_num)
  have hs_sq : s ^ 2 = 429 := Real.sq_sqrt (by norm_num)
  have hs_lt : s < 23 := by nlinarith
  let y : ℝ := (23 - s) / 2
  let z : ℝ := (23 + s) / 2
  have hy_pos : 0 < y := by dsimp [y]; linarith
  have hy_lt_z : y < z := by dsimp [y, z]; linarith
  have hz_pos : 0 < z := hy_pos.trans hy_lt_z
  have hroot_y : -y ^ 2 + 23 * y - 25 = 0 := by dsimp [y]; nlinarith [hs_sq]
  have hroot_z : -z ^ 2 + 23 * z - 25 = 0 := by dsimp [z]; nlinarith [hs_sq]
  let ry : ℝ := Real.sqrt y
  let rz : ℝ := Real.sqrt z
  have hry_pos : 0 < ry := Real.sqrt_pos.mpr hy_pos
  have hry_lt_rz : ry < rz := Real.sqrt_lt_sqrt hy_pos.le hy_lt_z
  have hry_sq : ry ^ 2 = y := Real.sq_sqrt hy_pos.le
  have hrz_sq : rz ^ 2 = z := Real.sq_sqrt hz_pos.le
  let roots : Fin 4 → ℝ := ![-rz, -ry, ry, rz]
  have hroots_inj : Function.Injective roots := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp [roots] at hij ⊢ <;> linarith
  have hline (t : ℝ) :
      (∑ k, ((![0, 5, 7, 0] : Fin 4 → ℝ) k + t * (![1, 0, 0, 0] : Fin 4 → ℝ) k) •
        modeB c26Tensor k).det = -t ^ 4 + 23 * t ^ 2 - 25 := by
    have heq (k : Fin 4) : (![0, 5, 7, 0] : Fin 4 → ℝ) k +
        t * (![1, 0, 0, 0] : Fin 4 → ℝ) k = (![t, 5 * 1, 7 * 1, 0] : Fin 4 → ℝ) k := by
      fin_cases k <;> norm_num
    simpa [heq] using c26Tensor_modeB_pencil_det 1 t
  apply hasRankLe_modeB
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line (modeB c26Tensor)
    ![0, 5, 7, 0] ![1, 0, 0, 0] 0 ?_ roots hroots_inj ?_
  · rw [hline]; norm_num
  · intro i
    rw [hline]
    fin_cases i <;> dsimp [roots]
    · have : (-rz) ^ 2 = z := by nlinarith [hrz_sq]
      nlinarith [this, hroot_z]
    · have : (-ry) ^ 2 = y := by nlinarith [hry_sq]
      nlinarith [this, hroot_y]
    · nlinarith [hry_sq, hroot_y]
    · nlinarith [hrz_sq, hroot_z]

/-! ### 2. C2.1 Slice Family and `rank(d, e) = 2` Unconditional Closure -/

/-- Evaluation of a linear form `p : Fin 3 → ℝ` at `(u, v, w)`. -/
def lin3 (p : Fin 3 → ℝ) (u v w : ℝ) : ℝ :=
  p 0 * u + p 1 * v + p 2 * w

/-- Parameters of a general C2.1 slice family
`M(s, u, v, w) = [[s I₂ + A, b₁, b₂], [cᵀ, d, e], [u, v, 0, 0]]`,
with `A, b₁, b₂, c, d, e` linear in `(u, v, w)`. -/
structure C21Params where
  A : Fin 2 → Fin 2 → Fin 3 → ℝ
  b₁ : Fin 2 → Fin 3 → ℝ
  b₂ : Fin 2 → Fin 3 → ℝ
  c : Fin 2 → Fin 3 → ℝ
  d : Fin 3 → ℝ
  e : Fin 3 → ℝ

/-- The C2.1 linear matrix `M(s, u, v, w)`. -/
def c21Matrix (P : C21Params) (s u v w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![s + lin3 (P.A 0 0) u v w, lin3 (P.A 0 1) u v w, lin3 (P.b₁ 0) u v w, lin3 (P.b₂ 0) u v w;
     lin3 (P.A 1 0) u v w, s + lin3 (P.A 1 1) u v w, lin3 (P.b₁ 1) u v w, lin3 (P.b₂ 1) u v w;
     lin3 (P.c 0) u v w, lin3 (P.c 1) u v w, lin3 P.d u v w, lin3 P.e u v w;
     u, v, 0, 0]

/-- The four frontal slices of a C2.1 tensor in coordinate order `(s, u, v, w)`. -/
def c21Tensor (P : C21Params) : Tensor3 ℝ 4 4 4 :=
  ![c21Matrix P 1 0 0 0, c21Matrix P 0 1 0 0, c21Matrix P 0 0 1 0, c21Matrix P 0 0 0 1]

/-- The C2.1 cone syzygy `d b₂ - e b₁ = λ (-v, u)ᵀ` in `(u, v, w)`. -/
def C21ConeSyzygy (P : C21Params) (lam : Fin 3 → ℝ) : Prop :=
  (∀ u v w : ℝ,
    lin3 P.d u v w * lin3 (P.b₂ 0) u v w - lin3 P.e u v w * lin3 (P.b₁ 0) u v w =
      lin3 lam u v w * (-v)) ∧
  (∀ u v w : ℝ,
    lin3 P.d u v w * lin3 (P.b₂ 1) u v w - lin3 P.e u v w * lin3 (P.b₁ 1) u v w =
      lin3 lam u v w * u)

/-- Frontal linear combination of `c21Tensor P` equals `c21Matrix P`. -/
theorem c21Tensor_linearCombination (P : C21Params) (x : Fin 4 → ℝ) :
    (∑ k, x k • c21Tensor P k) = c21Matrix P (x 0) (x 1) (x 2) (x 3) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [c21Tensor, c21Matrix, lin3, Fin.sum_univ_four] <;> ring

/-- Universal determinant identity for the C2.1 slice family. -/
theorem c21Matrix_det (P : C21Params) (s u v w : ℝ) :
    (c21Matrix P s u v w).det =
      (lin3 (P.b₁ 0) u v w * lin3 (P.b₂ 1) u v w -
        lin3 (P.b₁ 1) u v w * lin3 (P.b₂ 0) u v w) *
        (lin3 (P.c 0) u v w * v - lin3 (P.c 1) u v w * u) -
      (u * ((s + lin3 (P.A 1 1) u v w) *
              (lin3 P.d u v w * lin3 (P.b₂ 0) u v w - lin3 P.e u v w * lin3 (P.b₁ 0) u v w) -
            lin3 (P.A 0 1) u v w *
              (lin3 P.d u v w * lin3 (P.b₂ 1) u v w - lin3 P.e u v w * lin3 (P.b₁ 1) u v w)) +
       v * (-lin3 (P.A 1 0) u v w *
              (lin3 P.d u v w * lin3 (P.b₂ 0) u v w - lin3 P.e u v w * lin3 (P.b₁ 0) u v w) +
            (s + lin3 (P.A 0 0) u v w) *
              (lin3 P.d u v w * lin3 (P.b₂ 1) u v w - lin3 P.e u v w * lin3 (P.b₁ 1) u v w))) := by
  rw [Matrix.det_succ_row_zero]
  simp [c21Matrix, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

private lemma lin3_eq_dot (p x : Fin 3 → ℝ) :
    lin3 p (x 0) (x 1) (x 2) = p ⬝ᵥ x := by
  simp [lin3, dotProduct, Fin.sum_univ_three]

private lemma cross_frame_isUnit (d e : Fin 3 → ℝ) (hde : LinearIndependent ℝ ![d, e]) :
    IsUnit (Matrix.of ![d, e, d ⨯₃ e] : Matrix (Fin 3) (Fin 3) ℝ) := by
  have hw : d ⨯₃ e ≠ 0 := crossProduct_ne_zero_iff_linearIndependent.mpr hde
  apply (Matrix.isUnit_iff_isUnit_det _).mpr
  apply isUnit_iff_ne_zero.mpr
  change Matrix.det ![d, e, d ⨯₃ e] ≠ 0
  rw [← triple_product_eq_det, ← triple_product_permutation (d ⨯₃ e) d e]
  exact fun h => hw (dotProduct_self_eq_zero.mp h)

/-- Coprimality syzygy for two linearly independent linear forms on `ℝ³`:
if `(d · x)(p · x) = (e · x)(q · x)` for all `x`, then `p = r • e` and `q = r • d`. -/
private theorem linear_coprime_syzygy (d e p q : Fin 3 → ℝ)
    (hde : LinearIndependent ℝ ![d, e])
    (h : ∀ x : Fin 3 → ℝ, (d ⬝ᵥ x) * (p ⬝ᵥ x) = (e ⬝ᵥ x) * (q ⬝ᵥ x)) :
    ∃ r : ℝ, p = r • e ∧ q = r • d := by
  let M : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of ![d, e, d ⨯₃ e]
  have hM : IsUnit M := cross_frame_isUnit d e hde
  have hMdet : IsUnit M.det := (Matrix.isUnit_iff_isUnit_det M).mp hM
  let U : Matrix (Fin 3) (Fin 3) ℝ := M⁻¹
  have hMU : M * U = 1 := Matrix.mul_nonsing_inv M hMdet
  have hUM : U * M = 1 := Matrix.nonsing_inv_mul M hMdet
  let u : Fin 3 → Fin 3 → ℝ := fun j i => U i j
  have hrow (k j : Fin 3) : (![d, e, d ⨯₃ e] : Fin 3 → Fin 3 → ℝ) k ⬝ᵥ u j =
      (1 : Matrix (Fin 3) (Fin 3) ℝ) k j := by
    simpa [M, U, u, Matrix.mul_apply, dotProduct] using congrFun (congrFun hMU k) j
  have hdu0 : d ⬝ᵥ u 0 = 1 := by simpa using hrow 0 0
  have hdu1 : d ⬝ᵥ u 1 = 0 := by simpa using hrow 0 1
  have hdu2 : d ⬝ᵥ u 2 = 0 := by simpa using hrow 0 2
  have heu0 : e ⬝ᵥ u 0 = 0 := by simpa using hrow 1 0
  have heu1 : e ⬝ᵥ u 1 = 1 := by simpa using hrow 1 1
  have heu2 : e ⬝ᵥ u 2 = 0 := by simpa using hrow 1 2
  have hp0 : p ⬝ᵥ u 0 = 0 := by have := h (u 0); simp [hdu0, heu0] at this; exact this
  have hq1 : q ⬝ᵥ u 1 = 0 := by have := h (u 1); simp [hdu1, heu1] at this; exact this.symm
  have hp2 : p ⬝ᵥ u 2 = 0 := by
    have := h (u 0 + u 2); simp [dotProduct_add, hdu0, hdu2, heu0, heu2, hp0] at this; exact this
  have hq2 : q ⬝ᵥ u 2 = 0 := by
    have := h (u 1 + u 2); simp [dotProduct_add, hdu1, hdu2, heu1, heu2, hq1] at this; exact this.symm
  have hpq : p ⬝ᵥ u 1 = q ⬝ᵥ u 0 := by
    have := h (u 0 + u 1); simp [dotProduct_add, hdu0, hdu1, heu0, heu1, hp0, hq1] at this; exact this
  let r : ℝ := p ⬝ᵥ u 1
  have hcancel (a b : Fin 3 → ℝ) (hab : ∀ j, a ⬝ᵥ u j = b ⬝ᵥ u j) : a = b := by
    have hv : a ᵥ* U = b ᵥ* U := by ext j; simpa [Matrix.vecMul, u, dotProduct] using hab j
    calc a = a ᵥ* (U * M) := by rw [hUM, Matrix.vecMul_one]
      _ = (a ᵥ* U) ᵥ* M := by rw [← Matrix.vecMul_vecMul]
      _ = (b ᵥ* U) ᵥ* M := by rw [hv]
      _ = b := by rw [Matrix.vecMul_vecMul, hUM, Matrix.vecMul_one]
  refine ⟨r, hcancel p (r • e) ?_, hcancel q (r • d) ?_⟩
  · intro j; fin_cases j <;> simp [r, hp0, hp2, heu0, heu1, heu2, smul_dotProduct]
  · intro j; fin_cases j <;> simp [r, hpq, hq1, hq2, hdu0, hdu1, hdu2, smul_dotProduct]

/-- **R61 §3.3, Case A (`λ ∈ span(d, e)`):**
The cone syzygy forces `det M(s, u, v, w)` to vanish identically on the hyperplane
`λ(u, v, w) = 0`, closing both the linear-factor and identically-singular strata via the
unconditional singular-plane theorem. -/
theorem leafC21_indepDE_caseA_hasRankLe_eight (P : C21Params) (lam : Fin 3 → ℝ)
    (hde : LinearIndependent ℝ ![P.d, P.e])
    (hsyz : C21ConeSyzygy P lam)
    (hspan : ∃ α β : ℝ, lam = α • P.d + β • P.e) :
    HasRankLe (c21Tensor P) 8 := by
  obtain ⟨α, β, hlam⟩ := hspan
  have h0 : ∀ x : Fin 3 → ℝ,
      (P.d ⬝ᵥ x) * ((P.b₂ 0 + α • ![0, 1, 0]) ⬝ᵥ x) =
      (P.e ⬝ᵥ x) * ((P.b₁ 0 - β • ![0, 1, 0]) ⬝ᵥ x) := by
    intro x
    have hs := hsyz.1 (x 0) (x 1) (x 2)
    simp only [lin3_eq_dot, hlam, add_dotProduct, sub_dotProduct, smul_dotProduct, smul_eq_mul] at hs ⊢
    have hv : (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ x = x 1 := by simp [dotProduct, Fin.sum_univ_three]
    rw [hv]; linarith
  have h1 : ∀ x : Fin 3 → ℝ,
      (P.d ⬝ᵥ x) * ((P.b₂ 1 - α • ![1, 0, 0]) ⬝ᵥ x) =
      (P.e ⬝ᵥ x) * ((P.b₁ 1 + β • ![1, 0, 0]) ⬝ᵥ x) := by
    intro x
    have hs := hsyz.2 (x 0) (x 1) (x 2)
    simp only [lin3_eq_dot, hlam, add_dotProduct, sub_dotProduct, smul_dotProduct, smul_eq_mul] at hs ⊢
    have hu : (![1, 0, 0] : Fin 3 → ℝ) ⬝ᵥ x = x 0 := by simp [dotProduct, Fin.sum_univ_three]
    rw [hu]; linarith
  obtain ⟨r₀, hb₂₀, hb₁₀⟩ := linear_coprime_syzygy P.d P.e _ _ hde h0
  obtain ⟨r₁, hb₂₁, hb₁₁⟩ := linear_coprime_syzygy P.d P.e _ _ hde h1
  let ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun x => lin3 lam (x 1) (x 2) (x 3)
      map_add' := fun x y => by simp [lin3]; ring
      map_smul' := fun a x => by simp [lin3]; ring }
  apply singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
    singularThreeSpace_hasRankLe_eight_unconditional (c21Tensor P) ℓ
  intro x hx
  rw [c21Tensor_linearCombination, c21Matrix_det, hsyz.1, hsyz.2]
  have hℓ : lin3 lam (x 1) (x 2) (x 3) = 0 := hx
  have hlam_eval : lin3 lam (x 1) (x 2) (x 3) =
      α * lin3 P.d (x 1) (x 2) (x 3) + β * lin3 P.e (x 1) (x 2) (x 3) := by
    simp [hlam, lin3]; ring
  let y : Fin 3 → ℝ := ![x 1, x 2, x 3]
  have hlin (p : Fin 3 → ℝ) : lin3 p (x 1) (x 2) (x 3) = p ⬝ᵥ y := lin3_eq_dot p y
  have hu : (![1, 0, 0] : Fin 3 → ℝ) ⬝ᵥ y = x 1 := by simp [y, dotProduct, Fin.sum_univ_three]
  have hv : (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ y = x 2 := by simp [y, dotProduct, Fin.sum_univ_three]
  have hb₁₀_eval : lin3 (P.b₁ 0) (x 1) (x 2) (x 3) =
      r₀ * lin3 P.d (x 1) (x 2) (x 3) + β * x 2 := by
    rw [hlin, hlin]
    have h := congrArg (· ⬝ᵥ y) hb₁₀
    simp only [sub_dotProduct, smul_dotProduct, smul_eq_mul, hv] at h; linarith
  have hb₂₀_eval : lin3 (P.b₂ 0) (x 1) (x 2) (x 3) =
      r₀ * lin3 P.e (x 1) (x 2) (x 3) - α * x 2 := by
    rw [hlin, hlin]
    have h := congrArg (· ⬝ᵥ y) hb₂₀
    simp only [add_dotProduct, smul_dotProduct, smul_eq_mul, hv] at h; linarith
  have hb₁₁_eval : lin3 (P.b₁ 1) (x 1) (x 2) (x 3) =
      r₁ * lin3 P.d (x 1) (x 2) (x 3) - β * x 1 := by
    rw [hlin, hlin]
    have h := congrArg (· ⬝ᵥ y) hb₁₁
    simp only [add_dotProduct, smul_dotProduct, smul_eq_mul, hu] at h; linarith
  have hb₂₁_eval : lin3 (P.b₂ 1) (x 1) (x 2) (x 3) =
      r₁ * lin3 P.e (x 1) (x 2) (x 3) + α * x 1 := by
    rw [hlin, hlin]
    have h := congrArg (· ⬝ᵥ y) hb₂₁
    simp only [sub_dotProduct, smul_dotProduct, smul_eq_mul, hu] at h; linarith
  rw [hb₁₀_eval, hb₂₀_eval, hb₁₁_eval, hb₂₁_eval, hℓ]
  have hαβ : α * lin3 P.d (x 1) (x 2) (x 3) + β * lin3 P.e (x 1) (x 2) (x 3) = 0 := by
    linarith [hlam_eval, hℓ]
  linear_combination
    (r₀ * x 1 + r₁ * x 2) * (lin3 (P.c 0) (x 1) (x 2) (x 3) * x 2 -
      lin3 (P.c 1) (x 1) (x 2) (x 3) * x 1) * hαβ

/-- **R61 §3.3, Case B (`λ ∉ span(d, e)`):**
`span(d, e) = span(u, v)`, and the column-contraction (`modeB`) slices at `(0, 0, z, t)`
form an injective 2-space of rank-≤-2 matrices, closing the tensor unconditionally via
`rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`. -/
theorem leafC21_indepDE_caseB_hasRankLe_eight (P : C21Params) (lam : Fin 3 → ℝ)
    (hde : LinearIndependent ℝ ![P.d, P.e])
    (hsyz : C21ConeSyzygy P lam)
    (hnot : ¬ ∃ α β : ℝ, lam = α • P.d + β • P.e) :
    HasRankLe (c21Tensor P) 8 := by
  let w : Fin 3 → ℝ := P.d ⨯₃ P.e
  have hw_ne : w ≠ 0 := crossProduct_ne_zero_iff_linearIndependent.mpr hde
  have hdw : P.d ⬝ᵥ w = 0 := dot_self_cross P.d P.e
  have hew : P.e ⬝ᵥ w = 0 := dot_cross_self P.d P.e
  have hlamw : lam ⬝ᵥ w ≠ 0 := by
    intro hzero
    let M : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of ![P.d, P.e, w]
    have hMdet : IsUnit M.det := (Matrix.isUnit_iff_isUnit_det M).mp (cross_frame_isUnit P.d P.e hde)
    let c : Fin 3 → ℝ := lam ᵥ* M⁻¹
    have hlam_eq : lam = c 0 • P.d + c 1 • P.e + c 2 • w := by
      have hcM : c ᵥ* M = lam := by
        dsimp [c]; rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul M hMdet, Matrix.vecMul_one]
      ext i
      have hi := congrFun hcM i
      simpa [M, Matrix.vecMul, dotProduct, Fin.sum_univ_three] using hi.symm
    have hc2 : c 2 = 0 := by
      have := congrArg (fun v : Fin 3 → ℝ => v ⬝ᵥ w) hlam_eq
      simp only [hzero, add_dotProduct, smul_dotProduct, smul_eq_mul,
        hdw, hew, mul_zero, zero_add] at this
      exact (mul_eq_zero.mp this.symm).resolve_right (fun h => hw_ne (dotProduct_self_eq_zero.mp h))
    exact hnot ⟨c 0, c 1, by simpa [hc2] using hlam_eq⟩
  have hw1 : w 1 = 0 := by
    have hs := hsyz.1 (w 0) (w 1) (w 2)
    simp only [lin3_eq_dot, hdw, hew, zero_mul, sub_self] at hs
    linarith [(mul_eq_zero.mp hs.symm).resolve_left hlamw]
  have hw0 : w 0 = 0 := by
    have hs := hsyz.2 (w 0) (w 1) (w 2)
    simp only [lin3_eq_dot, hdw, hew, zero_mul, sub_self] at hs
    exact (mul_eq_zero.mp hs.symm).resolve_left hlamw
  let δ : ℝ := P.d 0 * P.e 1 - P.d 1 * P.e 0
  have hw_coords : w 0 = P.d 1 * P.e 2 - P.d 2 * P.e 1 ∧
      w 1 = P.d 2 * P.e 0 - P.d 0 * P.e 2 ∧ w 2 = δ := by
    refine ⟨?_, ?_, ?_⟩ <;> simp [w, δ, crossProduct]
  have hδ : δ ≠ 0 := by
    intro h0; apply hw_ne; ext i; fin_cases i
    · exact hw0
    · exact hw1
    · change w 2 = 0; rw [hw_coords.2.2, h0]
  have hd2 : P.d 2 = 0 := (mul_eq_zero.mp (show δ * P.d 2 = 0 by
    linear_combination -P.d 0 * (hw_coords.1.symm.trans hw0) -
      P.d 1 * (hw_coords.2.1.symm.trans hw1))).resolve_left hδ
  have he2 : P.e 2 = 0 := (mul_eq_zero.mp (show δ * P.e 2 = 0 by
    linear_combination -P.e 0 * (hw_coords.1.symm.trans hw0) -
      P.e 1 * (hw_coords.2.1.symm.trans hw1))).resolve_left hδ
  have h0 : ∀ x : Fin 3 → ℝ,
      (P.d ⬝ᵥ x) * ((P.b₂ 0 - (P.e 0 / δ) • lam) ⬝ᵥ x) =
      (P.e ⬝ᵥ x) * ((P.b₁ 0 - (P.d 0 / δ) • lam) ⬝ᵥ x) := by
    intro x
    have hs := hsyz.1 (x 0) (x 1) (x 2)
    simp only [lin3_eq_dot, sub_dotProduct, smul_dotProduct, smul_eq_mul] at hs ⊢
    have hde_comb : (P.d ⬝ᵥ x) * P.e 0 - (P.e ⬝ᵥ x) * P.d 0 = -δ * x 1 := by
      simp only [dotProduct, Fin.sum_univ_three, hd2, he2, δ]; ring
    have : (P.d ⬝ᵥ x) * (P.e 0 / δ) - (P.e ⬝ᵥ x) * (P.d 0 / δ) = -x 1 := by
      field_simp [hδ]; linear_combination hde_comb
    linear_combination hs - (lam ⬝ᵥ x) * this
  have h1 : ∀ x : Fin 3 → ℝ,
      (P.d ⬝ᵥ x) * ((P.b₂ 1 - (P.e 1 / δ) • lam) ⬝ᵥ x) =
      (P.e ⬝ᵥ x) * ((P.b₁ 1 - (P.d 1 / δ) • lam) ⬝ᵥ x) := by
    intro x
    have hs := hsyz.2 (x 0) (x 1) (x 2)
    simp only [lin3_eq_dot, sub_dotProduct, smul_dotProduct, smul_eq_mul] at hs ⊢
    have hde_comb : (P.d ⬝ᵥ x) * P.e 1 - (P.e ⬝ᵥ x) * P.d 1 = δ * x 0 := by
      simp only [dotProduct, Fin.sum_univ_three, hd2, he2, δ]; ring
    have : (P.d ⬝ᵥ x) * (P.e 1 / δ) - (P.e ⬝ᵥ x) * (P.d 1 / δ) = x 0 := by
      field_simp [hδ]; linear_combination hde_comb
    linear_combination hs - (lam ⬝ᵥ x) * this
  obtain ⟨r₀, hb₂₀, hb₁₀⟩ := linear_coprime_syzygy P.d P.e _ _ hde h0
  obtain ⟨r₁, hb₂₁, hb₁₁⟩ := linear_coprime_syzygy P.d P.e _ _ hde h1
  have hb₁₀_i (i : Fin 3) : P.b₁ 0 i = r₀ * P.d i + (P.d 0 / δ) * lam i := by
    have := congrFun hb₁₀ i; simp at this; linarith
  have hb₂₀_i (i : Fin 3) : P.b₂ 0 i = r₀ * P.e i + (P.e 0 / δ) * lam i := by
    have := congrFun hb₂₀ i; simp at this; linarith
  have hb₁₁_i (i : Fin 3) : P.b₁ 1 i = r₁ * P.d i + (P.d 1 / δ) * lam i := by
    have := congrFun hb₁₁ i; simp at this; linarith
  have hb₂₁_i (i : Fin 3) : P.b₂ 1 i = r₁ * P.e i + (P.e 1 / δ) * lam i := by
    have := congrFun hb₂₁ i; simp at this; linarith
  let N : Tensor3 ℝ 4 4 4 := modeB (c21Tensor P)
  have hrank (z t : ℝ) : (z • N 2 + t • N 3).rank ≤ 2 := by
    let p₀ : ℝ := z * P.d 0 + t * P.e 0
    let p₁ : ℝ := z * P.d 1 + t * P.e 1
    let U : Matrix (Fin 4) (Fin 2) ℝ := !![r₀, p₀ / δ; r₁, p₁ / δ; 1, 0; 0, 0]
    let V : Matrix (Fin 2) (Fin 4) ℝ := !![0, p₀, p₁, 0; 0, lam 0, lam 1, lam 2]
    have hfact : z • N 2 + t • N 3 = U * V := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [N, modeB, c21Tensor, c21Matrix, lin3, U, V, p₀, p₁,
          Matrix.mul_apply, Fin.sum_univ_two,
          hb₁₀_i, hb₂₀_i, hb₁₁_i, hb₂₁_i, hd2, he2] <;> ring
    rw [hfact]
    exact (Matrix.rank_mul_le_left U V).trans (by simpa using Matrix.rank_le_width U)
  have hlin_zero (a b : ℝ) (hab : a • N 2 + b • N 3 = 0) : a = 0 ∧ b = 0 := by
    have h21 : a * P.d 0 + b * P.e 0 = 0 := by
      simpa [N, modeB, c21Tensor, c21Matrix, lin3] using congrFun (congrFun hab 2) 1
    have h22 : a * P.d 1 + b * P.e 1 = 0 := by
      simpa [N, modeB, c21Tensor, c21Matrix, lin3] using congrFun (congrFun hab 2) 2
    have ha : a = 0 := (mul_eq_zero.mp (show δ * a = 0 by
      dsimp [δ]; linear_combination P.e 1 * h21 - P.e 0 * h22)).resolve_left hδ
    have hb : b = 0 := (mul_eq_zero.mp (show δ * b = 0 by
      dsimp [δ]; linear_combination P.d 0 * h22 - P.d 1 * h21)).resolve_left hδ
    exact ⟨ha, hb⟩
  apply hasRankLe_modeB
  apply rank_le_eight_of_infinite_rankLeTwo_locus_unconditional N
  refine ⟨Set.range (fun t : ℝ => t • N 2 + N 3), ?_, ?_, ?_⟩
  · apply Set.infinite_range_of_injective
    intro t₁ t₂ ht
    have hdiff : (t₁ - t₂) • N 2 + (0 : ℝ) • N 3 = 0 := by
      ext i j
      have := congrFun (congrFun ht i) j
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.zero_apply, zero_mul, add_zero] at this ⊢
      linarith
    linarith [(hlin_zero (t₁ - t₂) 0 hdiff).1]
  · rintro _ ⟨t, rfl⟩
    refine ⟨?_, by simpa using hrank t 1⟩
    exact Submodule.add_mem _
      (Submodule.smul_mem _ t (Submodule.subset_span ⟨2, rfl⟩))
      (Submodule.subset_span ⟨3, rfl⟩)
  · rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne ⟨c, hc⟩
    have hdiff : (t₂ - c * t₁) • N 2 + (1 - c) • N 3 = 0 := by
      ext i j
      have := congrFun (congrFun hc i) j
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.zero_apply] at this ⊢
      linarith
    obtain ⟨h1, h2⟩ := hlin_zero (t₂ - c * t₁) (1 - c) hdiff
    have hc1 : c = 1 := by linarith
    rw [hc1, one_mul] at h1
    have ht : t₁ = t₂ := by linarith
    exact hne (by rw [ht])

/-- **R61 §3.3 (`leafC21_indepDE_hasRankLe_eight`):**
Unconditional closure of every C2.1 cone tensor with `rank(d, e) = 2`. -/
theorem leafC21_indepDE_hasRankLe_eight (P : C21Params) (lam : Fin 3 → ℝ)
    (hde : LinearIndependent ℝ ![P.d, P.e])
    (hsyz : C21ConeSyzygy P lam) :
    HasRankLe (c21Tensor P) 8 := by
  by_cases hspan : ∃ α β : ℝ, lam = α • P.d + β • P.e
  · exact leafC21_indepDE_caseA_hasRankLe_eight P lam hde hsyz hspan
  · exact leafC21_indepDE_caseB_hasRankLe_eight P lam hde hsyz hspan

/-- The reduced Case B normal form `M = [[s I₂ + A, w I₂], [cᵀ, u, v], [u, v, 0, 0]]`
from R61 eq. (3.5). -/
def c21CaseBReducedParams (A : Fin 2 → Fin 2 → Fin 3 → ℝ)
    (c : Fin 2 → Fin 3 → ℝ) : C21Params where
  A := A
  b₁ := ![ ![0, 0, 1], ![0, 0, 0] ]
  b₂ := ![ ![0, 0, 0], ![0, 0, 1] ]
  c := c
  d := ![1, 0, 0]
  e := ![0, 1, 0]

/-- R61 eq. (3.6): for the reduced Case B normal form, the column-contraction slices at
`(0, 0, z, t)` are identically `[[0, 0, 0, z], [0, 0, 0, t], [0, z, t, 0], [0, 0, 0, 0]]`. -/
theorem leafC21_caseB_reduced_modeB_slice
    (A : Fin 2 → Fin 2 → Fin 3 → ℝ) (c : Fin 2 → Fin 3 → ℝ) (z t : ℝ) :
    z • modeB (c21Tensor (c21CaseBReducedParams A c)) 2 +
      t • modeB (c21Tensor (c21CaseBReducedParams A c)) 3 =
      !![0, 0, 0, z; 0, 0, 0, t; 0, z, t, 0; 0, 0, 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [modeB, c21Tensor, c21Matrix, c21CaseBReducedParams, lin3]

/-- The reduced Case B normal form (R61 eq. (3.5)) has real tensor rank at most 8. -/
theorem leafC21_caseB_reduced_hasRankLe_eight
    (A : Fin 2 → Fin 2 → Fin 3 → ℝ) (c : Fin 2 → Fin 3 → ℝ) :
    HasRankLe (c21Tensor (c21CaseBReducedParams A c)) 8 := by
  refine leafC21_indepDE_hasRankLe_eight (c21CaseBReducedParams A c) ![0, 0, 1] ?_ ?_
  · rw [linearIndependent_fin2]
    refine ⟨?_, ?_⟩
    · intro h; have := congrFun h 1; norm_num [c21CaseBReducedParams] at this
    · intro t ht; have := congrFun ht 0; norm_num [c21CaseBReducedParams] at this
  · constructor <;> intro u v w <;> simp [c21CaseBReducedParams, lin3] <;> ring

/-! ### 3. C2.1 Universal Transpose Characterization (R61 §3.4) -/

/-- The transposed C2.1 tensor `k ↦ (c21Tensor P k)ᵀ`. -/
def c21TransposeTensor (P : C21Params) : Tensor3 ℝ 4 4 4 :=
  fun k => (c21Tensor P k)ᵀ

/-- The rank-two projection matrix `P = diag(I₂, 0)`. -/
def c21ProjP : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, 1, 0, 0]

/-- The distinguished kernel vector `e₃ = (0, 0, 0, 1)ᵀ`. -/
def c21VecE3 : Fin 4 → ℝ :=
  ![0, 0, 0, 1]

/-- **R61 §3.4 (`leafC21_transpose_r43_hypothesis`):**
For ANY C2.1 tensor (regardless of `rank(d, e)` or whether the cone syzygy holds),
the transposed slice space `Vᵀ` contains `P = diag(I₂, 0)` of rank 2 and satisfies
`P *ᵥ e₃ = 0` and `{ X *ᵥ e₃ | X ∈ Vᵀ } = range P`, matching the exact structural
hypotheses of R43 Lemma 1.1 and Theorem 1. -/
theorem leafC21_transpose_r43_hypothesis (P : C21Params) :
    let VT : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
      Submodule.span ℝ (Set.range (c21TransposeTensor P))
    c21ProjP ∈ VT ∧
    c21ProjP.rank = 2 ∧
    c21VecE3 ≠ 0 ∧
    c21ProjP *ᵥ c21VecE3 = 0 ∧
    (∀ X ∈ VT, X *ᵥ c21VecE3 ∈ LinearMap.range c21ProjP.mulVecLin) ∧
    (∀ y ∈ LinearMap.range c21ProjP.mulVecLin, ∃ X ∈ VT, X *ᵥ c21VecE3 = y) := by
  intro VT
  have hP0 : c21TransposeTensor P 0 = c21ProjP := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [c21TransposeTensor, c21Tensor, c21Matrix, c21ProjP, lin3]
  have hP_mem : c21ProjP ∈ VT := Submodule.subset_span ⟨0, hP0⟩
  have hP_rank : c21ProjP.rank = 2 := by
    apply le_antisymm
    · let U : Matrix (Fin 4) (Fin 2) ℝ := !![1, 0; 0, 1; 0, 0; 0, 0]
      let V : Matrix (Fin 2) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0]
      have hUV : c21ProjP = U * V := by
        ext i j
        fin_cases i <;> fin_cases j <;>
          simp [c21ProjP, U, V, Matrix.mul_apply, Fin.sum_univ_two]
      rw [hUV]
      exact (Matrix.rank_mul_le_left U V).trans (by simpa using Matrix.rank_le_width U)
    · let r : Fin 2 → Fin 4 := fun i => i.castAdd 2
      have hsub : c21ProjP.submatrix r r = 1 := by
        ext i j
        fin_cases i <;> fin_cases j <;> simp [c21ProjP, r]
      have hdet : (c21ProjP.submatrix r r).det ≠ 0 := by rw [hsub, Matrix.det_one]; exact one_ne_zero
      have hr2 : (c21ProjP.submatrix r r).rank = 2 := by
        simpa using Matrix.rank_of_det_ne_zero hdet
      exact hr2 ▸ Matrix.rank_submatrix_le c21ProjP r r
  have he3_ne : c21VecE3 ≠ 0 := by
    intro h; have := congrFun h 3; norm_num [c21VecE3] at this
  have hPe3 : c21ProjP *ᵥ c21VecE3 = 0 := by
    ext i
    fin_cases i <;> simp [c21ProjP, c21VecE3, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hgen (k : Fin 4) : c21TransposeTensor P k *ᵥ c21VecE3 ∈ LinearMap.range c21ProjP.mulVecLin := by
    refine ⟨c21TransposeTensor P k *ᵥ c21VecE3, ?_⟩
    ext i
    fin_cases k <;> fin_cases i <;>
      simp [c21TransposeTensor, c21Tensor, c21Matrix, c21ProjP, c21VecE3,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hincl : ∀ X ∈ VT, X *ᵥ c21VecE3 ∈ LinearMap.range c21ProjP.mulVecLin := by
    intro X hX
    refine Submodule.span_induction (by rintro _ ⟨k, rfl⟩; exact hgen k) (by simp)
      (fun A B _ _ hA hB => by rw [Matrix.add_mulVec]; exact Submodule.add_mem _ hA hB)
      (fun a A _ hA => by rw [Matrix.smul_mulVec]; exact Submodule.smul_mem _ a hA) hX
  have hsurj : ∀ y ∈ LinearMap.range c21ProjP.mulVecLin, ∃ X ∈ VT, X *ᵥ c21VecE3 = y := by
    rintro y ⟨v, rfl⟩
    refine ⟨v 0 • c21TransposeTensor P 1 + v 1 • c21TransposeTensor P 2, ?_, ?_⟩
    · exact Submodule.add_mem _
        (Submodule.smul_mem _ (v 0) (Submodule.subset_span ⟨1, rfl⟩))
        (Submodule.smul_mem _ (v 1) (Submodule.subset_span ⟨2, rfl⟩))
    · ext i
      fin_cases i <;>
        simp [c21TransposeTensor, c21Tensor, c21Matrix, c21ProjP, c21VecE3,
          Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  exact ⟨hP_mem, hP_rank, he3_ne, hPe3, hincl, hsurj⟩

end Maxrank444.Real
