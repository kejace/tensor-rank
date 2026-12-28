module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Rank-7 Bound for 4-Dimensional Subspaces of `so(4)` (Fable R38 Theorem 5)

Proves that every `4 × 4 × 4` real tensor whose four frontal slices are skew-symmetric
(`T k ∈ so(4)`) has real tensor rank at most `7`, and consequently every tensor of the
form `P * (S k + c k • u vᵀ) * Q` with `S k ∈ so(4)` has real tensor rank at most `8`.

## Proof architecture

1. **Explicit rank-7 decompositions for the four canonical `GL₄(ℝ)` orbits:**
   `so4_U1_tensor` (over `ℚ(√2)`), `so4_U2_tensor`, `so4_U3_tensor`, `so4_U4_tensor`
   (over `ℚ`), verified from the exact pencil-of-quadrics certificates.
2. **Pfaffian bilinear form and congruence covariance:** On `so(4)`,
   `pfBilin X Y = X₀₁ Y₂₃ + X₂₃ Y₀₁ - X₀₂ Y₁₃ - X₁₃ Y₀₂ + X₀₃ Y₁₂ + X₁₂ Y₀₃`
   satisfies `pfBilin (P * X * Pᵀ) (P * Y * Pᵀ) = P.det * pfBilin X Y`.
3. **Elementary `GL₄(ℝ)`-congruence classification of skew pencils `(A, B)`:**
   By rank-nullity on `ℝ⁶ → ℝ⁴`, the Pfaffian-orthogonal of `{T 0, T 1, T 2, T 3}`
   contains two linearly independent skew matrices `A, B`. Classifying the binary
   quadratic form `Pf(s A + t B)` (totally isotropic vs. non-isotropic with `A` reduced
   to the standard symplectic form `J` and `M = -J B` satisfying `M² = -Pf(B) • 1`
   and `Mᵀ J = J M`) directly constructs `P ∈ GL₄(ℝ)` mapping every `T k` into one of
   the four canonical subspaces `U₁, U₂, U₃, U₄`.
4. **Rank-7 and rank-8 corollaries:** Pulling back the four rank-7 decompositions via
   `P⁻¹ * · * (P⁻¹)ᵀ` yields `so4_fourSlice_hasRankLe_seven`; adding a single rank-1
   slice and multiplying by arbitrary matrices `P, Q` yields
   `so4_plus_rankOne_hasRankLe_eight` and `congruent_so4_plus_rankOne_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix

set_option maxHeartbeats 800000

/-! ### Part 1: Canonical `GL₄(ℝ)`-Orbit Representatives in `so(4)` -/

/-- Canonical orbit `U₁` (`Pf|_{U₁}` inertia `(3, 1, 0)`): `span(Lᵢ, Lⱼ, Lₖ, Rᵢ)`. -/
def so4_U1_tensor : Tensor3 ℝ 4 4 4 :=
  ![ !![ 0, -1,  0,  0;
         1,  0,  0,  0;
         0,  0,  0, -1;
         0,  0,  1,  0],
     !![ 0,  0, -1,  0;
         0,  0,  0,  1;
         1,  0,  0,  0;
         0, -1,  0,  0],
     !![ 0,  0,  0, -1;
         0,  0, -1,  0;
         0,  1,  0,  0;
         1,  0,  0,  0],
     !![ 0, -1,  0,  0;
         1,  0,  0,  0;
         0,  0,  0,  1;
         0,  0, -1,  0] ]

/-- Canonical orbit `U₂` (`Pf|_{U₂}` inertia `(2, 2, 0)`): `span(Lⱼ, Lₖ, Rⱼ, Rₖ)`. -/
def so4_U2_tensor : Tensor3 ℝ 4 4 4 :=
  ![ !![ 0,  0, -1,  0;
         0,  0,  0,  1;
         1,  0,  0,  0;
         0, -1,  0,  0],
     !![ 0,  0,  0, -1;
         0,  0, -1,  0;
         0,  1,  0,  0;
         1,  0,  0,  0],
     !![ 0,  0, -1,  0;
         0,  0,  0, -1;
         1,  0,  0,  0;
         0,  1,  0,  0],
     !![ 0,  0,  0, -1;
         0,  0,  1,  0;
         0, -1,  0,  0;
         1,  0,  0,  0] ]

/-- Canonical orbit `U₃` (`Pf|_{U₃}` inertia `(1, 2, 1)`): `span(Lₖ, Lⱼ + Rⱼ, Rᵢ, Rₖ)`. -/
def so4_U3_tensor : Tensor3 ℝ 4 4 4 :=
  ![ !![ 0,  0,  0, -1;
         0,  0, -1,  0;
         0,  1,  0,  0;
         1,  0,  0,  0],
     !![ 0,  0, -2,  0;
         0,  0,  0,  0;
         2,  0,  0,  0;
         0,  0,  0,  0],
     !![ 0, -1,  0,  0;
         1,  0,  0,  0;
         0,  0,  0,  1;
         0,  0, -1,  0],
     !![ 0,  0,  0, -1;
         0,  0,  1,  0;
         0, -1,  0,  0;
         1,  0,  0,  0] ]

/-- Canonical orbit `U₄` (`Pf|_{U₄}` inertia `(1, 1, 2)`): `span(e₀∧e₁, e₀∧e₂, e₀∧e₃, e₁∧e₂)`. -/
def so4_U4_tensor : Tensor3 ℝ 4 4 4 :=
  ![ !![ 0,  1,  0,  0;
        -1,  0,  0,  0;
         0,  0,  0,  0;
         0,  0,  0,  0],
     !![ 0,  0,  1,  0;
         0,  0,  0,  0;
        -1,  0,  0,  0;
         0,  0,  0,  0],
     !![ 0,  0,  0,  1;
         0,  0,  0,  0;
         0,  0,  0,  0;
        -1,  0,  0,  0],
     !![ 0,  0,  0,  0;
         0,  0,  1,  0;
         0, -1,  0,  0;
         0,  0,  0,  0] ]

/-! ### Part 2: Explicit Rank-≤ 7 Certificates for All Four Canonical Orbits -/

private theorem so4_U1_decomp_aux (s : ℝ) (hs : s ^ 2 = 2) :
    HasRankLe so4_U1_tensor 7 := by
  have hs3 : s ^ 3 = 2 * s := by rw [pow_succ, hs]
  let u : Fin 7 → Fin 4 → ℝ :=
    ![ ![1, 0, 1, 0],
       ![-1, -1, 1, -1],
       ![1 + s, -1, 1, -1 - s],
       ![0, 1, 0, -1],
       ![-1, 1, 1, 1],
       ![1 - s, -1, 1, -1 + s],
       ![0, 0, 1 - s, 1] ]
  let v : Fin 7 → Fin 4 → ℝ :=
    ![ ![0, 1, 0, -1],
       ![-1, 1, 1, 1],
       ![1 - s, -1, 1, -1 + s],
       ![1, 0, 1, 0],
       ![-1, -1, 1, -1],
       ![1 + s, -1, 1, -1 - s],
       ![0, 0, 1 + s, 1] ]
  let w : Fin 7 → Fin 4 → ℝ :=
    ![ ![-1/2 + s/2, -1/2,  1/2, -1/2],
       ![ 1/4 + s/4,  1/4,  1/4,  1/4],
       ![ s/4,       -s/4,  0,    0  ],
       ![ 1/2 + s/2,  1/2, -1/2,  1/2],
       ![-1/4 + s/4, -1/4, -1/4, -1/4],
       ![ s/4,        s/4,  0,    0  ],
       ![ s,          0,    0,    0  ] ]
  refine ⟨u, v, w, fun k i j => ?_⟩
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [so4_U1_tensor, u, v, w, Fin.sum_univ_seven] <;>
    ring_nf <;>
    simp only [hs, hs3] <;>
    ring

/-- Orbit `U₁` (`span(Lᵢ, Lⱼ, Lₖ, Rᵢ)`) has real tensor rank at most `7` (over `ℚ(√2)`). -/
public theorem so4_U1_hasRankLe_seven : HasRankLe so4_U1_tensor 7 :=
  so4_U1_decomp_aux (Real.sqrt 2) (Real.sq_sqrt (by norm_num))

/-- Orbit `U₂` (`span(Lⱼ, Lₖ, Rⱼ, Rₖ)`) has real tensor rank at most `7` (over `ℚ`). -/
public theorem so4_U2_hasRankLe_seven : HasRankLe so4_U2_tensor 7 := by
  let u : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 1, -1, -1,  1],
       ![ 0, -2, -1,  0],
       ![ 0,  2, -1, -2],
       ![-1,  1, -1,  1],
       ![ 0, -2,  1,  0],
       ![ 0, -2, -1, -2],
       ![-1,  1, -1, -3] ]
  let v : Fin 7 → Fin 4 → ℝ :=
    ![ ![-1,  1, -1,  1],
       ![ 0, -2,  1,  0],
       ![ 0, -2, -1, -2],
       ![ 1, -1, -1,  1],
       ![ 0, -2, -1,  0],
       ![ 0,  2, -1, -2],
       ![-1,  1,  1,  3] ]
  let w : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 1/2,  0,    1/2,  0  ],
       ![ 5/8,  3/8,  3/8, -1/8],
       ![ 1/8,  3/8,  3/8,  3/8],
       ![-1/4,  1/4, -1/4,  1/4],
       ![-1/8,  1/8,  1/8,  5/8],
       ![ 3/8,  1/8,  1/8,  1/8],
       ![ 1/4,  1/4,  1/4,  1/4] ]
  refine ⟨u, v, w, fun k i j => ?_⟩
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [so4_U2_tensor, u, v, w, Fin.sum_univ_seven]

/-- Orbit `U₃` (`span(Lₖ, Lⱼ + Rⱼ, Rᵢ, Rₖ)`) has real tensor rank at most `7` (over `ℚ`). -/
public theorem so4_U3_hasRankLe_seven : HasRankLe so4_U3_tensor 7 := by
  let u : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 1,  0,  1,  0],
       ![ 4, -2, -1,  0],
       ![ 1,  0,  0,  0],
       ![ 2, -1, -2,  1],
       ![ 0,  0, -1,  0],
       ![-1,  0,  4, -2],
       ![-1,  0,  1,  0] ]
  let v : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 2, -1, -2,  1],
       ![ 0,  0, -1,  0],
       ![-1,  0,  4, -2],
       ![ 1,  0,  1,  0],
       ![ 4, -2, -1,  0],
       ![ 1,  0,  0,  0],
       ![ 1, -1,  1, -1] ]
  let w : Fin 7 → Fin 4 → ℝ :=
    ![ ![-4,   -2,   1,    0  ],
       ![-1/2,  0,  -1/2,  1/2],
       ![-7/2, -2,   1/2,  1/2],
       ![ 0,    0,  -1,    0  ],
       ![-7/2, -2,   1/2, -1/2],
       ![-1/2,  0,  -1/2, -1/2],
       ![-4,   -2,   0,    0  ] ]
  refine ⟨u, v, w, fun k i j => ?_⟩
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [so4_U3_tensor, u, v, w, Fin.sum_univ_seven]

/-- Orbit `U₄` (`span(e₀∧e₁, e₀∧e₂, e₀∧e₃, e₁∧e₂)`) has real tensor rank at most `7` (over `ℚ`). -/
public theorem so4_U4_hasRankLe_seven : HasRankLe so4_U4_tensor 7 := by
  let u : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 0,  1,  0,  0],
       ![ 1,  0,  0,  0],
       ![ 1,  0,  0,  0],
       ![ 0,  1, -4,  0],
       ![ 0,  0,  0, -1],
       ![-1,  0, -4,  8],
       ![ 1,  1,  0,  0] ]
  let v : Fin 7 → Fin 4 → ℝ :=
    ![ ![ 0,  1, -4,  0],
       ![ 0,  0,  0, -1],
       ![-1,  0, -4,  8],
       ![ 0,  1,  0,  0],
       ![ 1,  0,  0,  0],
       ![ 1,  0,  0,  0],
       ![ 1, -1,  4,  0] ]
  let w : Fin 7 → Fin 4 → ℝ :=
    ![ ![-1,  0,    0,  -1/4],
       ![-8, -2,   -1,   0  ],
       ![-1, -1/4,  0,   0  ],
       ![ 0,  0,    0,   1/4],
       ![ 0,  2,    1,   0  ],
       ![ 0,  1/4,  0,   0  ],
       ![-1,  0,    0,   0  ] ]
  refine ⟨u, v, w, fun k i j => ?_⟩
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [so4_U4_tensor, u, v, w, Fin.sum_univ_seven]

/-! ### Part 3: Skew-Symmetric Coordinates and Pfaffian Bilinear Form -/

private def skew6 (x : Fin 6 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![    0,  x 0,  x 1,  x 2;
      -x 0,    0,  x 3,  x 4;
      -x 1, -x 3,    0,  x 5;
      -x 2, -x 4, -x 5,    0]

private def unskew6 (X : Matrix (Fin 4) (Fin 4) ℝ) : Fin 6 → ℝ :=
  ![X 0 1, X 0 2, X 0 3, X 1 2, X 1 3, X 2 3]

private theorem skew6_skew (x : Fin 6 → ℝ) : (skew6 x)ᵀ = -(skew6 x) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [skew6]

private theorem skew_diag_zero {X : Matrix (Fin 4) (Fin 4) ℝ} (hX : Xᵀ = -X) (i : Fin 4) :
    X i i = 0 := by
  have h := congrFun (congrFun hX i) i
  simp only [Matrix.transpose_apply, Matrix.neg_apply] at h
  linarith

private theorem skew_swap {X : Matrix (Fin 4) (Fin 4) ℝ} (hX : Xᵀ = -X) (i j : Fin 4) :
    X j i = -X i j := by
  have h := congrFun (congrFun hX i) j
  simpa only [Matrix.transpose_apply, Matrix.neg_apply] using h

private theorem skew6_unskew6 {X : Matrix (Fin 4) (Fin 4) ℝ} (hX : Xᵀ = -X) :
    skew6 (unskew6 X) = X := by
  have hd0 := skew_diag_zero hX 0
  have hd1 := skew_diag_zero hX 1
  have hd2 := skew_diag_zero hX 2
  have hd3 := skew_diag_zero hX 3
  have hs01 := skew_swap hX 0 1
  have hs02 := skew_swap hX 0 2
  have hs03 := skew_swap hX 0 3
  have hs12 := skew_swap hX 1 2
  have hs13 := skew_swap hX 1 3
  have hs23 := skew_swap hX 2 3
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [skew6, unskew6, hd0, hd1, hd2, hd3, hs01, hs02, hs03, hs12, hs13, hs23]

private theorem unskew6_skew6 (x : Fin 6 → ℝ) : unskew6 (skew6 x) = x := by
  ext i
  fin_cases i <;> simp [unskew6, skew6]

private def skewBasis (a : Fin 6) : Matrix (Fin 4) (Fin 4) ℝ :=
  skew6 (Pi.single a 1)

private theorem skew6_eq_sum_basis (x : Fin 6 → ℝ) :
    skew6 x = ∑ a : Fin 6, x a • skewBasis a := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [skew6, skewBasis, Pi.single_apply]

private def pfaffian (X : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  X 0 1 * X 2 3 - X 0 2 * X 1 3 + X 0 3 * X 1 2

private def pfBilin (X Y : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  X 0 1 * Y 2 3 + X 2 3 * Y 0 1 - X 0 2 * Y 1 3 - X 1 3 * Y 0 2 +
    X 0 3 * Y 1 2 + X 1 2 * Y 0 3

private theorem pfBilin_comm (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X Y = pfBilin Y X := by
  unfold pfBilin; ring

private theorem pfBilin_self (X : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X X = 2 * pfaffian X := by
  unfold pfBilin pfaffian; ring

private theorem pfBilin_add_left (X₁ X₂ Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin (X₁ + X₂) Y = pfBilin X₁ Y + pfBilin X₂ Y := by
  unfold pfBilin; simp only [Matrix.add_apply]; ring

private theorem pfBilin_add_right (X Y₁ Y₂ : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X (Y₁ + Y₂) = pfBilin X Y₁ + pfBilin X Y₂ := by
  unfold pfBilin; simp only [Matrix.add_apply]; ring

private theorem pfBilin_smul_left (c : ℝ) (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin (c • X) Y = c * pfBilin X Y := by
  unfold pfBilin; simp only [Matrix.smul_apply, smul_eq_mul]; ring

private theorem pfBilin_smul_right (c : ℝ) (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X (c • Y) = c * pfBilin X Y := by
  unfold pfBilin; simp only [Matrix.smul_apply, smul_eq_mul]; ring

private theorem pfBilin_sub_right (X Y₁ Y₂ : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X (Y₁ - Y₂) = pfBilin X Y₁ - pfBilin X Y₂ := by
  unfold pfBilin; simp only [Matrix.sub_apply]; ring

private theorem pfBilin_sum_left {ι : Type*} (s : Finset ι)
    (f : ι → Matrix (Fin 4) (Fin 4) ℝ) (Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin (∑ a ∈ s, f a) Y = ∑ a ∈ s, pfBilin (f a) Y := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [pfBilin]
  | insert a s ha ih => rw [Finset.sum_insert ha, pfBilin_add_left, ih, Finset.sum_insert ha]

private theorem pfBilin_sum_right {ι : Type*} (s : Finset ι)
    (X : Matrix (Fin 4) (Fin 4) ℝ) (f : ι → Matrix (Fin 4) (Fin 4) ℝ) :
    pfBilin X (∑ a ∈ s, f a) = ∑ a ∈ s, pfBilin X (f a) := by
  rw [pfBilin_comm, pfBilin_sum_left]
  refine Finset.sum_congr rfl fun a _ => pfBilin_comm _ _

private theorem pfaffian_lincomb (s t : ℝ) (X Y : Matrix (Fin 4) (Fin 4) ℝ) :
    pfaffian (s • X + t • Y) =
      s ^ 2 * pfaffian X + s * t * pfBilin X Y + t ^ 2 * pfaffian Y := by
  unfold pfaffian pfBilin
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem congruence_skew (P X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X) :
    (P * X * Pᵀ)ᵀ = -(P * X * Pᵀ) := by
  rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose, hX]
  simp [Matrix.mul_assoc]

private theorem pfBilin_congruence_basis (P : Matrix (Fin 4) (Fin 4) ℝ) (a b : Fin 6) :
    pfBilin (P * skewBasis a * Pᵀ) (P * skewBasis b * Pᵀ) =
      P.det * pfBilin (skewBasis a) (skewBasis b) := by
  have hdet : P.det =
      P 0 0 * (P 1 1 * (P 2 2 * P 3 3 - P 2 3 * P 3 2) -
               P 1 2 * (P 2 1 * P 3 3 - P 2 3 * P 3 1) +
               P 1 3 * (P 2 1 * P 3 2 - P 2 2 * P 3 1)) -
      P 0 1 * (P 1 0 * (P 2 2 * P 3 3 - P 2 3 * P 3 2) -
               P 1 2 * (P 2 0 * P 3 3 - P 2 3 * P 3 0) +
               P 1 3 * (P 2 0 * P 3 2 - P 2 2 * P 3 0)) +
      P 0 2 * (P 1 0 * (P 2 1 * P 3 3 - P 2 3 * P 3 1) -
               P 1 1 * (P 2 0 * P 3 3 - P 2 3 * P 3 0) +
               P 1 3 * (P 2 0 * P 3 1 - P 2 1 * P 3 0)) -
      P 0 3 * (P 1 0 * (P 2 1 * P 3 2 - P 2 2 * P 3 1) -
               P 1 1 * (P 2 0 * P 3 2 - P 2 2 * P 3 0) +
               P 1 2 * (P 2 0 * P 3 1 - P 2 1 * P 3 0)) := by
    rw [Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    ring
  rw [hdet]
  fin_cases a <;> fin_cases b <;>
    simp [pfBilin, skewBasis, skew6, Matrix.mul_apply, Fin.sum_univ_four] <;>
    ring

private theorem pfBilin_congruence (P X Y : Matrix (Fin 4) (Fin 4) ℝ)
    (hX : Xᵀ = -X) (hY : Yᵀ = -Y) :
    pfBilin (P * X * Pᵀ) (P * Y * Pᵀ) = P.det * pfBilin X Y := by
  have hX' : X = ∑ a : Fin 6, unskew6 X a • skewBasis a := by
    rw [← skew6_eq_sum_basis, skew6_unskew6 hX]
  have hY' : Y = ∑ b : Fin 6, unskew6 Y b • skewBasis b := by
    rw [← skew6_eq_sum_basis, skew6_unskew6 hY]
  conv_lhs => rw [hX', hY']
  conv_rhs => rw [hX', hY']
  simp only [Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul,
    pfBilin_sum_left, pfBilin_sum_right, pfBilin_smul_left, pfBilin_smul_right,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [pfBilin_congruence_basis]
  ring

private theorem pfaffian_congruence (P X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X) :
    pfaffian (P * X * Pᵀ) = P.det * pfaffian X := by
  have h := pfBilin_congruence P X X hX hX
  rw [pfBilin_self, pfBilin_self] at h
  linarith

/-! ### Part 4: Two Linearly Independent Orthogonal Skew Matrices via Rank-Nullity -/

private theorem exists_two_indep_pfBilin_orthog
    (T : Tensor3 ℝ 4 4 4) :
    ∃ A B : Matrix (Fin 4) (Fin 4) ℝ,
      Aᵀ = -A ∧ Bᵀ = -B ∧
      (∀ s t : ℝ, s • A + t • B = 0 → s = 0 ∧ t = 0) ∧
      (∀ k : Fin 4, pfBilin (T k) A = 0 ∧ pfBilin (T k) B = 0) := by
  let L : (Fin 6 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) :=
    { toFun := fun x k => pfBilin (T k) (skew6 x)
      map_add' := fun x y => by
        ext k
        have hadd : skew6 (x + y) = skew6 x + skew6 y := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [skew6] <;> ring
        simp [hadd, pfBilin_add_right]
      map_smul' := fun c x => by
        ext k
        have hsmul : skew6 (c • x) = c • skew6 x := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [skew6]
        simp [hsmul, pfBilin_smul_right] }
  have hrn := LinearMap.finrank_range_add_finrank_ker L
  have hdom : Module.finrank ℝ (Fin 6 → ℝ) = 6 := Module.finrank_fin_fun ℝ
  have hcod : Module.finrank ℝ (LinearMap.range L) ≤ 4 := by
    calc Module.finrank ℝ (LinearMap.range L)
        ≤ Module.finrank ℝ (Fin 4 → ℝ) := Submodule.finrank_le _
      _ = 4 := Module.finrank_fin_fun ℝ
  have hker : 2 ≤ Module.finrank ℝ (LinearMap.ker L) := by omega
  let b := Module.finBasis ℝ (LinearMap.ker L)
  let v₀ : LinearMap.ker L := b ⟨0, by omega⟩
  let v₁ : LinearMap.ker L := b ⟨1, by omega⟩
  refine ⟨skew6 v₀.1, skew6 v₁.1, skew6_skew _, skew6_skew _, ?_, ?_⟩
  · intro s t hst
    have h0 : s • v₀.1 + t • v₁.1 = 0 := by
      have hsk : skew6 (s • v₀.1 + t • v₁.1) = 0 := by
        convert hst using 1
        ext i j; fin_cases i <;> fin_cases j <;> simp [skew6] <;> ring
      rw [← unskew6_skew6 (s • v₀.1 + t • v₁.1), hsk]
      ext i; fin_cases i <;> simp [unskew6]
    have hker0 : s • v₀ + t • v₁ = 0 := Subtype.ext h0
    have hli := b.linearIndependent
    rw [Fintype.linearIndependent_iff] at hli
    let c : Fin (Module.finrank ℝ (LinearMap.ker L)) → ℝ :=
      fun idx => if idx.1 = 0 then s else if idx.1 = 1 then t else 0
    have hsum : ∑ idx, c idx • b idx = 0 := by
      have hsub : (∑ idx : Fin (Module.finrank ℝ (LinearMap.ker L)), c idx • b idx) =
          s • v₀ + t • v₁ := by
        have hpair : ({⟨0, by omega⟩, ⟨1, by omega⟩} :
            Finset (Fin (Module.finrank ℝ (LinearMap.ker L)))).sum (fun idx => c idx • b idx) =
            s • v₀ + t • v₁ := by
          rw [Finset.sum_pair (by intro h; have := congrArg Fin.val h; dsimp at this; omega)]
          simp [c, v₀, v₁]
        rw [← hpair]
        symm
        apply Finset.sum_subset (Finset.subset_univ _)
        intro idx _ hnot
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hnot
        have hne0 : idx.1 ≠ 0 := fun h => hnot.1 (Fin.ext h)
        have hne1 : idx.1 ≠ 1 := fun h => hnot.2 (Fin.ext h)
        simp [c, hne0, hne1]
      rw [hsub, hker0]
    have hc := hli c hsum
    exact ⟨by simpa [c] using hc ⟨0, by omega⟩, by simpa [c] using hc ⟨1, by omega⟩⟩
  · intro k
    exact ⟨congrFun v₀.2 k, congrFun v₁.2 k⟩

/-! ### Part 5: Canonical Form of a Single Nonzero Skew `4 × 4` Matrix -/

private def E01 : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0]

private def E02 : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 1, 0; 0, 0, 0, 0; -1, 0, 0, 0; 0, 0, 0, 0]

private def Jstd : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, 1; 0, 0, -1, 0]

private def RjMat : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, -1, 0; 0, 0, 0, -1; 1, 0, 0, 0; 0, 1, 0, 0]

private def RkMat : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, -1; 0, 0, 1, 0; 0, -1, 0, 0; 1, 0, 0, 0]

private def Jhyp : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, -1; 0, 0, 1, 0]

private theorem det_fin4_of_perm (σ : Equiv.Perm (Fin 4)) :
    (Matrix.of fun i j : Fin 4 => if j = σ i then (1 : ℝ) else 0).det ≠ 0 := by
  let P : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => if j = σ i then 1 else 0
  let Q : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => if j = σ.symm i then 1 else 0
  have hPQ : P * Q = 1 := by
    ext i j
    simp [P, Q, Matrix.mul_apply, Matrix.one_apply, Equiv.eq_symm_apply, eq_comm]
  intro h0
  have h1 : (P * Q).det = 1 := by rw [hPQ, Matrix.det_one]
  rw [Matrix.det_mul, h0, zero_mul] at h1
  norm_num at h1

private theorem exists_congruent_entry01_ne_zero
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A) (hne : A ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ (P * A * Pᵀ) 0 1 ≠ 0 := by
  have hex : A 0 1 ≠ 0 ∨ A 0 2 ≠ 0 ∨ A 0 3 ≠ 0 ∨ A 1 2 ≠ 0 ∨ A 1 3 ≠ 0 ∨ A 2 3 ≠ 0 := by
    by_contra! hall
    rcases hall with ⟨h01, h02, h03, h12, h13, h23⟩
    apply hne
    rw [← skew6_unskew6 hA]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [skew6, unskew6, h01, h02, h03, h12, h13, h23]
  have hperm (σ : Equiv.Perm (Fin 4)) :
      let P : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => if j = σ i then 1 else 0
      P.det ≠ 0 ∧ (P * A * Pᵀ) 0 1 = A (σ 0) (σ 1) := by
    refine ⟨det_fin4_of_perm σ, ?_⟩
    simp [Matrix.mul_apply]
  rcases hex with h01 | h02 | h03 | h12 | h13 | h23
  · exact ⟨1, by simp, by simpa using h01⟩
  · obtain ⟨hd, he⟩ := hperm (Equiv.swap (1 : Fin 4) 2)
    exact ⟨_, hd, by rw [he]; simpa [Equiv.swap_apply_def] using h02⟩
  · obtain ⟨hd, he⟩ := hperm (Equiv.swap (1 : Fin 4) 3)
    exact ⟨_, hd, by rw [he]; simpa [Equiv.swap_apply_def] using h03⟩
  · obtain ⟨hd, he⟩ := hperm ((Equiv.swap (1 : Fin 4) 2).trans (Equiv.swap 0 1))
    exact ⟨_, hd, by rw [he]; simpa [Equiv.swap_apply_def] using h12⟩
  · obtain ⟨hd, he⟩ := hperm ((Equiv.swap (1 : Fin 4) 3).trans (Equiv.swap 0 1))
    exact ⟨_, hd, by rw [he]; simpa [Equiv.swap_apply_def] using h13⟩
  · obtain ⟨hd, he⟩ := hperm ((Equiv.swap (0 : Fin 4) 2).trans (Equiv.swap 1 3))
    exact ⟨_, hd, by rw [he]; simpa [Equiv.swap_apply_def] using h23⟩

private theorem single_skew_canonical_form
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A) (hne : A ≠ 0) :
    (pfaffian A = 0 → ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ P * A * Pᵀ = E01) ∧
    (pfaffian A ≠ 0 → ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ P * A * Pᵀ = Jstd) := by
  obtain ⟨P₀, hP₀, h01⟩ := exists_congruent_entry01_ne_zero A hA hne
  let A₁ := P₀ * A * P₀ᵀ
  have hA₁ : A₁ᵀ = -A₁ := congruence_skew P₀ A hA
  let a := A₁ 0 1
  have ha : a ≠ 0 := h01
  let S : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![a⁻¹, 1, 1, 1]
  have hS : S.det ≠ 0 := by
    rw [Matrix.det_diagonal, Fin.prod_univ_four]
    simp [inv_ne_zero ha]
  let A₂ := S * A₁ * Sᵀ
  have hA₂ : A₂ᵀ = -A₂ := congruence_skew S A₁ hA₁
  have hA₂_01 : A₂ 0 1 = 1 := by
    simp [A₂, S, Matrix.mul_apply, Matrix.diagonal_apply, a, inv_mul_cancel₀ ha]
  let x := A₂ 0 2
  let y := A₂ 0 3
  let z := A₂ 1 2
  let w := A₂ 1 3
  let L : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       z, -x, 1, 0;
       w, -y, 0, 1]
  have hL : L.det ≠ 0 := by
    have hd : L.det = 1 := by
      rw [Matrix.det_succ_row_zero]
      simp [L, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    rw [hd]; norm_num
  let p := pfaffian A₂
  have hLA₂ : L * A₂ * Lᵀ = !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, p; 0, 0, -p, 0] := by
    rw [← skew6_unskew6 hA₂]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [L, p, pfaffian, skew6, unskew6, x, y, z, w, hA₂_01,
        Matrix.mul_apply, Fin.sum_univ_four] <;>
      ring
  have hp_eq : p = (S * P₀).det * pfaffian A := by
    have hrew : A₂ = (S * P₀) * A * (S * P₀)ᵀ := by
      simp [A₂, A₁, Matrix.transpose_mul, Matrix.mul_assoc]
    rw [show p = pfaffian A₂ from rfl, hrew, pfaffian_congruence _ _ hA]
  have hSP₀ : (S * P₀).det ≠ 0 := by
    rw [Matrix.det_mul]; exact mul_ne_zero hS hP₀
  have hLSP₀ : (L * S * P₀).det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_mul]; exact mul_ne_zero (mul_ne_zero hL hS) hP₀
  have hmul : (L * S * P₀) * A * (L * S * P₀)ᵀ = L * A₂ * Lᵀ := by
    simp [A₂, A₁, Matrix.transpose_mul, Matrix.mul_assoc]
  constructor
  · intro hpf0
    have hp0 : p = 0 := by rw [hp_eq, hpf0, mul_zero]
    refine ⟨L * S * P₀, hLSP₀, ?_⟩
    rw [hmul, hLA₂, hp0]
    ext i j; fin_cases i <;> fin_cases j <;> simp [E01]
  · intro hpfne
    have hpne : p ≠ 0 := by rw [hp_eq]; exact mul_ne_zero hSP₀ hpfne
    let D : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, 1, p⁻¹, 1]
    have hD : D.det ≠ 0 := by
      rw [Matrix.det_diagonal, Fin.prod_univ_four]
      simp [inv_ne_zero hpne]
    refine ⟨D * (L * S * P₀), by rw [Matrix.det_mul]; exact mul_ne_zero hD hLSP₀, ?_⟩
    have hrew : (D * (L * S * P₀)) * A * (D * (L * S * P₀))ᵀ = D * (L * A₂ * Lᵀ) * Dᵀ := by
      rw [← hmul]; simp [Matrix.transpose_mul, Matrix.mul_assoc]
    rw [hrew, hLA₂]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [D, Jstd, Matrix.mul_apply, Matrix.diagonal_apply,
        inv_mul_cancel₀ hpne, mul_inv_cancel₀ hpne]

/-! ### Part 6: Symplectic Pairing and Column-Frame Constructions -/

private def ω (u v : Fin 4 → ℝ) : ℝ := u ⬝ᵥ (Jstd *ᵥ v)

private def colMat (c : Fin 4 → Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun r k => c k r

private theorem colMat_quad (c : Fin 4 → Fin 4 → ℝ) (X : Matrix (Fin 4) (Fin 4) ℝ) (i j : Fin 4) :
    ((colMat c)ᵀ * X * colMat c) i j = c i ⬝ᵥ (X *ᵥ c j) := by
  simp only [colMat, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply,
    Matrix.mulVec, dotProduct, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  ring

private theorem Jstd_skew : Jstdᵀ = -Jstd := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Jstd]

private theorem Jstd_sq : Jstd * Jstd = -1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Jstd, Matrix.mul_apply, Fin.sum_univ_four]

private theorem Jstd_neg_mul : (-Jstd) * Jstd = 1 := by
  rw [neg_mul, Jstd_sq, neg_neg]

private theorem Jstd_mul_neg : Jstd * (-Jstd) = 1 := by
  rw [mul_neg, Jstd_sq, neg_neg]

private theorem Jstd_det : Jstd.det = 1 := by
  rw [Matrix.det_succ_row_zero]
  simp [Jstd, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]

private theorem RjMat_det : RjMat.det = 1 := by
  rw [Matrix.det_succ_row_zero]
  simp [RjMat, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]

private theorem ω_comm (u v : Fin 4 → ℝ) : ω u v = -ω v u := by
  unfold ω
  rw [Matrix.dotProduct_mulVec]
  conv_lhs => rw [← Matrix.transpose_transpose Jstd]
  rw [Matrix.vecMul_transpose, Jstd_skew, Matrix.neg_mulVec, neg_dotProduct, dotProduct_comm]

private theorem ω_self (u : Fin 4 → ℝ) : ω u u = 0 := by
  have h := ω_comm u u; linarith

private theorem ω_add_left (u₁ u₂ v : Fin 4 → ℝ) : ω (u₁ + u₂) v = ω u₁ v + ω u₂ v := by
  unfold ω; rw [add_dotProduct]

private theorem ω_add_right (u v₁ v₂ : Fin 4 → ℝ) : ω u (v₁ + v₂) = ω u v₁ + ω u v₂ := by
  unfold ω; rw [Matrix.mulVec_add, dotProduct_add]

private theorem ω_sub_right (u v₁ v₂ : Fin 4 → ℝ) : ω u (v₁ - v₂) = ω u v₁ - ω u v₂ := by
  unfold ω; rw [Matrix.mulVec_sub, dotProduct_sub]

private theorem ω_smul_left (c : ℝ) (u v : Fin 4 → ℝ) : ω (c • u) v = c * ω u v := by
  unfold ω; rw [smul_dotProduct, smul_eq_mul]

private theorem ω_smul_right (c : ℝ) (u v : Fin 4 → ℝ) : ω u (c • v) = c * ω u v := by
  unfold ω; rw [Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul]

private theorem ω_neg_left (u v : Fin 4 → ℝ) : ω (-u) v = -ω u v := by
  unfold ω; rw [neg_dotProduct]

private theorem ω_neg_right (u v : Fin 4 → ℝ) : ω u (-v) = -ω u v := by
  unfold ω; rw [Matrix.mulVec_neg, dotProduct_neg]

private theorem ω_zero_right (u : Fin 4 → ℝ) : ω u 0 = 0 := by
  unfold ω; simp

private theorem ω_selfAdjoint {M : Matrix (Fin 4) (Fin 4) ℝ}
    (hM : Mᵀ * Jstd = Jstd * M) (u v : Fin 4 → ℝ) :
    ω (M *ᵥ u) v = ω u (M *ᵥ v) := by
  unfold ω
  rw [← Matrix.vecMul_transpose M u, ← Matrix.dotProduct_mulVec,
    Matrix.mulVec_mulVec, hM, ← Matrix.mulVec_mulVec]

private theorem ω_selfAdjoint_self {M : Matrix (Fin 4) (Fin 4) ℝ}
    (hM : Mᵀ * Jstd = Jstd * M) (u : Fin 4 → ℝ) :
    ω u (M *ᵥ u) = 0 := by
  have h1 := ω_selfAdjoint hM u u
  have h2 := ω_comm (M *ᵥ u) u
  linarith

private theorem dotProduct_self_pos {z : Fin 4 → ℝ} (hz : z ≠ 0) : 0 < z ⬝ᵥ z := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hz
  have hnonneg : ∀ j : Fin 4, 0 ≤ z j * z j := fun j => mul_self_nonneg (z j)
  have hpos : 0 < z i * z i := mul_self_pos.mpr hi
  unfold dotProduct
  exact Finset.sum_pos' (fun j _ => hnonneg j) ⟨i, Finset.mem_univ i, hpos⟩

private theorem ω_exists_dual {u : Fin 4 → ℝ} (hu : u ≠ 0) : ∃ v : Fin 4 → ℝ, ω u v = 1 := by
  let z := Jstd *ᵥ u
  have hz : z ≠ 0 := by
    intro h0
    apply hu
    have h1 : (-Jstd) *ᵥ z = 0 := by rw [h0, Matrix.mulVec_zero]
    rwa [Matrix.mulVec_mulVec, Jstd_neg_mul, Matrix.one_mulVec] at h1
  have hzz : 0 < z ⬝ᵥ z := dotProduct_self_pos hz
  refine ⟨(-(z ⬝ᵥ z)⁻¹) • z, ?_⟩
  rw [ω_comm, ω_smul_left]
  change -(-(z ⬝ᵥ z)⁻¹ * (z ⬝ᵥ z)) = 1
  rw [neg_mul, neg_neg, inv_mul_cancel₀ hzz.ne']

private theorem ω_exists_dual_orthog {u₁ u₂ : Fin 4 → ℝ}
    (hli : ∀ a b : ℝ, a • u₁ + b • u₂ = 0 → a = 0 ∧ b = 0) :
    ∃ w : Fin 4 → ℝ, ω u₁ w = 1 ∧ ω u₂ w = 0 := by
  let z₁ := Jstd *ᵥ u₁
  let z₂ := Jstd *ᵥ u₂
  have hzli : ∀ a b : ℝ, a • z₁ + b • z₂ = 0 → a = 0 ∧ b = 0 := by
    intro a b hab
    apply hli a b
    have h1 := congrArg (fun x => (-Jstd) *ᵥ x) hab
    simp only [Matrix.mulVec_zero, Matrix.mulVec_add, Matrix.mulVec_smul,
      z₁, z₂, Matrix.mulVec_mulVec, Jstd_neg_mul, Matrix.one_mulVec] at h1
    exact h1
  have hz₂ : z₂ ≠ 0 := by
    intro h0
    have := (hzli 0 1 (by simp [h0])).2
    norm_num at this
  have h22 : 0 < z₂ ⬝ᵥ z₂ := dotProduct_self_pos hz₂
  let c := (z₁ ⬝ᵥ z₂) / (z₂ ⬝ᵥ z₂)
  let w₀ := z₁ - c • z₂
  have hw₀ : w₀ ≠ 0 := by
    intro h0
    have hcomb : (1 : ℝ) • z₁ + (-c) • z₂ = 0 := by
      simpa [w₀, sub_eq_add_neg] using h0
    have := (hzli 1 (-c) hcomb).1
    norm_num at this
  have h2w : z₂ ⬝ᵥ w₀ = 0 := by
    dsimp only [w₀, c]
    rw [dotProduct_sub, dotProduct_smul, smul_eq_mul, dotProduct_comm z₂ z₁,
      div_mul_cancel₀ _ h22.ne', sub_self]
  have h1w : z₁ ⬝ᵥ w₀ = w₀ ⬝ᵥ w₀ := by
    have hz1 : z₁ = w₀ + c • z₂ := by dsimp [w₀]; abel
    conv_lhs => rw [hz1]
    rw [add_dotProduct, smul_dotProduct, smul_eq_mul, h2w, mul_zero, add_zero]
  have hww : 0 < w₀ ⬝ᵥ w₀ := dotProduct_self_pos hw₀
  refine ⟨(-(w₀ ⬝ᵥ w₀)⁻¹) • w₀, ?_, ?_⟩
  · rw [ω_comm, ω_smul_left]
    change -(-(w₀ ⬝ᵥ w₀)⁻¹ * (w₀ ⬝ᵥ z₁)) = 1
    rw [dotProduct_comm w₀ z₁, h1w, neg_mul, neg_neg, inv_mul_cancel₀ hww.ne']
  · rw [ω_comm, ω_smul_left]
    change -(-(w₀ ⬝ᵥ w₀)⁻¹ * (w₀ ⬝ᵥ z₂)) = 0
    rw [dotProduct_comm w₀ z₂, h2w, mul_zero, neg_zero]

private theorem J_orthog_endomorphism_props
    (B : Matrix (Fin 4) (Fin 4) ℝ) (hB : Bᵀ = -B) (horth : pfBilin Jstd B = 0) :
    let M := (-Jstd) * B
    Jstd * M = B ∧ Mᵀ * Jstd = Jstd * M ∧ M * M = (-pfaffian B) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  dsimp only
  have hJM : Jstd * ((-Jstd) * B) = B := by
    rw [← Matrix.mul_assoc, Jstd_mul_neg, Matrix.one_mul]
  have hself : ((-Jstd) * B)ᵀ * Jstd = Jstd * ((-Jstd) * B) := by
    rw [Matrix.transpose_mul, Matrix.transpose_neg, Jstd_skew, neg_neg, hB, hJM,
      neg_mul, neg_mul, Matrix.mul_assoc, Jstd_sq, mul_neg, mul_one, neg_neg]
  have h23 : B 2 3 = -B 0 1 := by
    simp [pfBilin, Jstd] at horth
    linarith
  have hsq : ((-Jstd) * B) * ((-Jstd) * B) = (-pfaffian B) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [← skew6_unskew6 hB]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Jstd, pfaffian, skew6, unskew6, h23, Matrix.mul_apply, Fin.sum_univ_four] <;>
      ring
  exact ⟨hJM, hself, hsq⟩

private theorem det_ne_zero_of_congruence_det_one
    (Q X N : Matrix (Fin 4) (Fin 4) ℝ) (h : Qᵀ * X * Q = N) (hN : N.det = 1) :
    Q.det ≠ 0 := by
  intro h0
  have hd : (Qᵀ * X * Q).det = 1 := by rw [h, hN]
  rw [Matrix.det_mul, Matrix.det_mul, h0, mul_zero] at hd
  norm_num at hd

/-! ### Part 7: Explicit Coordinate Expansions for the Four Canonical Orbits -/

private theorem mem_U1_of_orthog (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X)
    (h1 : pfBilin X RjMat = 0) (h2 : pfBilin X RkMat = 0) :
    ∃ c : Fin 4 → ℝ, X = ∑ l : Fin 4, c l • so4_U1_tensor l := by
  have heq1 : X 0 2 + X 1 3 = 0 := by
    simp [pfBilin, RjMat] at h1; linarith
  have heq2 : X 0 3 - X 1 2 = 0 := by
    simp [pfBilin, RkMat] at h2; linarith
  refine ⟨![-(X 0 1 + X 2 3) / 2, -X 0 2, -X 0 3, -(X 0 1 - X 2 3) / 2], ?_⟩
  conv_lhs => rw [← skew6_unskew6 hX]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [so4_U1_tensor, skew6, unskew6, Fin.sum_univ_four] <;>
    linarith

private theorem mem_U2_of_orthog (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X)
    (h1 : pfBilin X Jstd = 0) (h2 : pfBilin X Jhyp = 0) :
    ∃ c : Fin 4 → ℝ, X = ∑ l : Fin 4, c l • so4_U2_tensor l := by
  have heq1 : X 0 1 + X 2 3 = 0 := by
    simp [pfBilin, Jstd] at h1; linarith
  have heq2 : X 2 3 - X 0 1 = 0 := by
    simp [pfBilin, Jhyp] at h2; linarith
  refine ⟨![-(X 0 2 - X 1 3) / 2, -(X 0 3 + X 1 2) / 2,
            -(X 0 2 + X 1 3) / 2, -(X 0 3 - X 1 2) / 2], ?_⟩
  conv_lhs => rw [← skew6_unskew6 hX]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [so4_U2_tensor, skew6, unskew6, Fin.sum_univ_four] <;>
    linarith

private theorem mem_U3_of_orthog (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X)
    (h1 : pfBilin X Jstd = 0) (h2 : pfBilin X (-E02) = 0) :
    ∃ c : Fin 4 → ℝ, X = ∑ l : Fin 4, c l • so4_U3_tensor l := by
  have heq1 : X 0 1 + X 2 3 = 0 := by
    simp [pfBilin, Jstd] at h1; linarith
  have heq2 : X 1 3 = 0 := by
    simp [pfBilin, E02] at h2; linarith
  refine ⟨![-(X 0 3 + X 1 2) / 2, -X 0 2 / 2, -X 0 1, -(X 0 3 - X 1 2) / 2], ?_⟩
  conv_lhs => rw [← skew6_unskew6 hX]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [so4_U3_tensor, skew6, unskew6, Fin.sum_univ_four] <;>
    linarith

private theorem mem_U4_of_orthog (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : Xᵀ = -X)
    (h1 : pfBilin X E01 = 0) (h2 : pfBilin X E02 = 0) :
    ∃ c : Fin 4 → ℝ, X = ∑ l : Fin 4, c l • so4_U4_tensor l := by
  have heq1 : X 2 3 = 0 := by
    simp [pfBilin, E01] at h1; linarith
  have heq2 : X 1 3 = 0 := by
    simp [pfBilin, E02] at h2; linarith
  refine ⟨![X 0 1, X 0 2, X 0 3, X 1 2], ?_⟩
  conv_lhs => rw [← skew6_unskew6 hX]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [so4_U4_tensor, skew6, unskew6, Fin.sum_univ_four] <;>
    linarith

/-! ### Part 8: The Four Orbit Reduction Lemmas -/

private theorem rankOne_2x2_normal_form (m00 m01 m10 m11 : ℝ)
    (hdet : m00 * m11 = m01 * m10)
    (hne : m00 ≠ 0 ∨ m01 ≠ 0 ∨ m10 ≠ 0 ∨ m11 ≠ 0) :
    ∃ (r00 r01 r10 r11 s00 s01 s10 s11 : ℝ),
      r00 * r11 - r01 * r10 ≠ 0 ∧ s00 * s11 - s01 * s10 ≠ 0 ∧
      r00 * (m00 * s00 + m01 * s01) + r01 * (m10 * s00 + m11 * s01) = 1 ∧
      r00 * (m00 * s10 + m01 * s11) + r01 * (m10 * s10 + m11 * s11) = 0 ∧
      r10 * (m00 * s00 + m01 * s01) + r11 * (m10 * s00 + m11 * s01) = 0 ∧
      r10 * (m00 * s10 + m01 * s11) + r11 * (m10 * s10 + m11 * s11) = 0 := by
  by_cases h00 : m00 ≠ 0
  · refine ⟨m00⁻¹, 0, -m10, m00, 1, 0, -m01, m00, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [inv_mul_cancel₀ h00]
    · simpa using h00
    · simp [inv_mul_cancel₀ h00]
    · field_simp [h00]; ring
    · ring
    · linear_combination m00 * hdet
  · push Not at h00
    by_cases h01 : m01 ≠ 0
    · refine ⟨m01⁻¹, 0, -m11, m01, 0, 1, m01, -m00, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · simp [inv_mul_cancel₀ h01]
      · simp [h01]
      · simp [inv_mul_cancel₀ h01]
      · field_simp [h01]; ring
      · ring
      · linear_combination -m01 * hdet
    · push Not at h01
      by_cases h10 : m10 ≠ 0
      · refine ⟨0, m10⁻¹, m10, -m00, 1, 0, -m11, m10, ?_, ?_, ?_, ?_, ?_, ?_⟩
        · simp [inv_mul_cancel₀ h10]
        · simpa using h10
        · simp [inv_mul_cancel₀ h10]
        · field_simp [h10]; ring
        · simp [h00]
        · simp [h00, h01]
      · push Not at h10
        have h11 : m11 ≠ 0 := by tauto
        refine ⟨0, m11⁻¹, m11, -m01, 0, 1, m11, -m10, ?_, ?_, ?_, ?_, ?_, ?_⟩
        · simp [inv_mul_cancel₀ h11]
        · simp [h11]
        · simp [inv_mul_cancel₀ h11]
        · field_simp [h11]; ring
        · simp [h01]
        · simp [h00, h01, h10]

private theorem classify_totally_isotropic
    (A B : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A) (hB : Bᵀ = -B)
    (hli : ∀ s t : ℝ, s • A + t • B = 0 → s = 0 ∧ t = 0)
    (hiso : ∀ s t : ℝ, pfaffian (s • A + t • B) = 0) :
    ∃ (P : Matrix (Fin 4) (Fin 4) ℝ) (cA dB : ℝ),
      P.det ≠ 0 ∧ cA ≠ 0 ∧
      P * A * Pᵀ = cA • E01 ∧ P * (B - dB • A) * Pᵀ = E02 := by
  have hAne : A ≠ 0 := by
    intro h0; have := (hli 1 0 (by simp [h0])).1; norm_num at this
  have hpfA : pfaffian A = 0 := by simpa using hiso 1 0
  have hpfB : pfaffian B = 0 := by simpa using hiso 0 1
  have hAB : pfBilin A B = 0 := by
    have h11 := hiso 1 1
    rw [pfaffian_lincomb, hpfA, hpfB] at h11
    linarith
  obtain ⟨P₁, hP₁, hP₁A⟩ := (single_skew_canonical_form A hA hAne).1 hpfA
  let B₁ := P₁ * B * P₁ᵀ
  have hB₁ : B₁ᵀ = -B₁ := congruence_skew P₁ B hB
  have hB₁_23 : B₁ 2 3 = 0 := by
    have h := pfBilin_congruence P₁ A B hA hB
    rw [hP₁A, hAB, mul_zero] at h
    simp [pfBilin, E01] at h
    linarith
  let dB := B₁ 0 1
  let B₂ := B₁ - dB • E01
  have hB₂ : B₂ᵀ = -B₂ := by
    dsimp [B₂]; rw [Matrix.transpose_sub, Matrix.transpose_smul, hB₁]
    have hE01 : E01ᵀ = -E01 := by ext i j; fin_cases i <;> fin_cases j <;> simp [E01]
    rw [hE01]; ext i j; simp; ring
  have hB₂_eq : B₂ = P₁ * (B - dB • A) * P₁ᵀ := by
    dsimp [B₂, B₁]
    rw [← hP₁A, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul]
  have hB₂_ne : B₂ ≠ 0 := by
    intro h0
    have hmul := congrArg (fun M => P₁⁻¹ * M * (P₁⁻¹)ᵀ) hB₂_eq
    rw [h0, Matrix.mul_zero, Matrix.zero_mul] at hmul
    have hinv : P₁⁻¹ * P₁ = 1 := Matrix.nonsing_inv_mul P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hinvT : P₁ᵀ * (P₁⁻¹)ᵀ = 1 := by rw [← Matrix.transpose_mul, hinv, Matrix.transpose_one]
    have hsimp : P₁⁻¹ * (P₁ * (B - dB • A) * P₁ᵀ) * (P₁⁻¹)ᵀ = B - dB • A := by
      calc P₁⁻¹ * (P₁ * (B - dB • A) * P₁ᵀ) * (P₁⁻¹)ᵀ
          = (P₁⁻¹ * P₁) * (B - dB • A) * (P₁ᵀ * (P₁⁻¹)ᵀ) := by simp [Matrix.mul_assoc]
        _ = B - dB • A := by rw [hinv, hinvT, Matrix.one_mul, Matrix.mul_one]
    rw [hsimp] at hmul
    have hcomb : (-dB) • A + (1 : ℝ) • B = 0 := by
      rw [one_smul, neg_smul, ← sub_eq_neg_add]; exact hmul.symm
    have := (hli (-dB) 1 hcomb).2
    norm_num at this
  have hB₂_01 : B₂ 0 1 = 0 := by simp [B₂, dB, E01]
  have hB₂_23 : B₂ 2 3 = 0 := by simp [B₂, hB₁_23, E01]
  have hpfB₂ : pfaffian B₂ = 0 := by
    rw [hB₂_eq, pfaffian_congruence P₁ (B - dB • A)]
    · have hsub : B - dB • A = (-dB) • A + (1 : ℝ) • B := by module
      rw [hsub, hiso, mul_zero]
    · rw [Matrix.transpose_sub, Matrix.transpose_smul, hA, hB]; ext i j; simp; ring
  have hdetM : B₂ 0 2 * B₂ 1 3 = B₂ 0 3 * B₂ 1 2 := by
    unfold pfaffian at hpfB₂
    rw [hB₂_01, hB₂_23] at hpfB₂
    linarith
  have hneM : B₂ 0 2 ≠ 0 ∨ B₂ 0 3 ≠ 0 ∨ B₂ 1 2 ≠ 0 ∨ B₂ 1 3 ≠ 0 := by
    by_contra! hall
    rcases hall with ⟨h02, h03, h12, h13⟩
    apply hB₂_ne
    rw [← skew6_unskew6 hB₂]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [skew6, unskew6, hB₂_01, hB₂_23, h02, h03, h12, h13]
  obtain ⟨r00, r01, r10, r11, s00, s01, s10, s11, hrdet, hsdet, hm00, hm01, hm10, hm11⟩ :=
    rankOne_2x2_normal_form (B₂ 0 2) (B₂ 0 3) (B₂ 1 2) (B₂ 1 3) hdetM hneM
  let P₂ : Matrix (Fin 4) (Fin 4) ℝ :=
    !![r00, r01, 0, 0;
       r10, r11, 0, 0;
       0, 0, s00, s01;
       0, 0, s10, s11]
  have hP₂ : P₂.det ≠ 0 := by
    have hd : P₂.det = (r00 * r11 - r01 * r10) * (s00 * s11 - s01 * s10) := by
      rw [Matrix.det_succ_row_zero]
      simp [P₂, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hd]; exact mul_ne_zero hrdet hsdet
  have hP₂A : P₂ * E01 * P₂ᵀ = (r00 * r11 - r01 * r10) • E01 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [P₂, E01, Matrix.mul_apply, Fin.sum_univ_four] <;>
      ring
  have hP₂B : P₂ * B₂ * P₂ᵀ = E02 := by
    rw [← skew6_unskew6 hB₂]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [P₂, E02, skew6, unskew6, hB₂_01, hB₂_23, Matrix.mul_apply, Fin.sum_univ_four] <;>
      linarith [hm00, hm01, hm10, hm11]
  refine ⟨P₂ * P₁, r00 * r11 - r01 * r10, dB,
    by rw [Matrix.det_mul]; exact mul_ne_zero hP₂ hP₁, hrdet, ?_, ?_⟩
  · calc (P₂ * P₁) * A * (P₂ * P₁)ᵀ = P₂ * (P₁ * A * P₁ᵀ) * P₂ᵀ := by
          simp [Matrix.transpose_mul, Matrix.mul_assoc]
      _ = (r00 * r11 - r01 * r10) • E01 := by rw [hP₁A, hP₂A]
  · calc (P₂ * P₁) * (B - dB • A) * (P₂ * P₁)ᵀ = P₂ * (P₁ * (B - dB • A) * P₁ᵀ) * P₂ᵀ := by
          simp [Matrix.transpose_mul, Matrix.mul_assoc]
      _ = E02 := by rw [← hB₂_eq, hP₂B]

private theorem classify_J_pos (B : Matrix (Fin 4) (Fin 4) ℝ)
    (hB : Bᵀ = -B) (horth : pfBilin Jstd B = 0) (hpos : 0 < pfaffian B) :
    ∃ (P : Matrix (Fin 4) (Fin 4) ℝ) (s : ℝ),
      P.det ≠ 0 ∧ s ≠ 0 ∧ P * Jstd * Pᵀ = RjMat ∧ P * (s • B) * Pᵀ = RkMat := by
  obtain ⟨hJM, hself, hsq⟩ := J_orthog_endomorphism_props B hB horth
  let s := (Real.sqrt (pfaffian B))⁻¹
  have hs_ne : s ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr hpos).ne'
  have hs_sq : s ^ 2 * pfaffian B = 1 := by
    dsimp [s]; rw [inv_pow, Real.sq_sqrt hpos.le, inv_mul_cancel₀ hpos.ne']
  let M := s • ((-Jstd) * B)
  have hJM' : Jstd * M = s • B := by dsimp [M]; rw [Matrix.mul_smul, hJM]
  have hself' : Mᵀ * Jstd = Jstd * M := by
    dsimp [M]; rw [Matrix.smul_mul, Matrix.mul_smul, hself]
  have hsq' : M * M = -1 := by
    dsimp [M]; rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hsq, smul_smul]
    have hcoeff : s * s * -pfaffian B = -1 := by linarith [show s * s = s ^ 2 by ring, hs_sq]
    rw [hcoeff, neg_smul, one_smul]
  have hMMv (x : Fin 4 → ℝ) : M *ᵥ (M *ᵥ x) = -x := by
    rw [Matrix.mulVec_mulVec, hsq', Matrix.neg_mulVec, Matrix.one_mulVec]
  let v₀ : Fin 4 → ℝ := ![1, 0, 0, 0]
  have hv₀ : v₀ ≠ 0 := by intro h; have := congrFun h 0; norm_num [v₀] at this
  have hli : ∀ a b : ℝ, a • v₀ + b • (M *ᵥ v₀) = 0 → a = 0 ∧ b = 0 := by
    intro a b hab
    have hMab := congrArg (fun x => M *ᵥ x) hab
    simp only [Matrix.mulVec_zero, Matrix.mulVec_add, Matrix.mulVec_smul, hMMv, smul_neg] at hMab
    have hcomb : (a ^ 2 + b ^ 2) • v₀ = 0 := by
      have := congrArg₂ (· - ·) (congrArg (a • ·) hab) (congrArg (b • ·) hMab)
      ext i
      have hi := congrFun this i
      simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.neg_apply, Pi.zero_apply,
        smul_eq_mul] at hi ⊢
      nlinarith
    have h0 : a ^ 2 + b ^ 2 = 0 := by
      have := congrFun hcomb 0; simp [v₀] at this; exact this
    exact ⟨by nlinarith [sq_nonneg b], by nlinarith [sq_nonneg a]⟩
  obtain ⟨w, hw1, hw2⟩ := ω_exists_dual_orthog hli
  let c : Fin 4 → Fin 4 → ℝ := ![v₀, M *ᵥ v₀, -w, M *ᵥ w]
  let Q := colMat c
  have h1 := ω_selfAdjoint hself'
  have h2 := ω_selfAdjoint_self hself'
  have h_v0_Mw : ω v₀ (M *ᵥ w) = 0 := by rw [← h1 v₀ w, hw2]
  have h_Mv0_Mw : ω (M *ᵥ v₀) (M *ᵥ w) = -1 := by rw [h1 v₀ (M *ᵥ w), hMMv, ω_neg_right, hw1]
  have h_w_v0 : ω w v₀ = -1 := by rw [ω_comm, hw1]
  have h_w_Mv0 : ω w (M *ᵥ v₀) = 0 := by rw [ω_comm, hw2, neg_zero]
  have h_Mw_v0 : ω (M *ᵥ w) v₀ = 0 := by rw [ω_comm, h_v0_Mw, neg_zero]
  have h_Mw_Mv0 : ω (M *ᵥ w) (M *ᵥ v₀) = 1 := by rw [ω_comm, h_Mv0_Mw, neg_neg]
  have h_Mv0_v0 : ω (M *ᵥ v₀) v₀ = 0 := by rw [ω_comm, h2 v₀, neg_zero]
  have h_Mw_w : ω (M *ᵥ w) w = 0 := by rw [ω_comm, h2 w, neg_zero]
  have hQ_J : Qᵀ * Jstd * Q = RjMat := by
    ext i j
    rw [colMat_quad]
    change ω (c i) (c j) = RjMat i j
    fin_cases i <;> fin_cases j <;>
      simp [c, RjMat, ω_self, ω_neg_left, ω_neg_right, hw1, hw2, h2,
        h_v0_Mw, h_Mv0_Mw, h_w_v0, h_w_Mv0, h_Mw_v0, h_Mw_Mv0, h_Mv0_v0, h_Mw_w]
  have hQ_B : Qᵀ * (s • B) * Q = RkMat := by
    ext i j
    rw [colMat_quad, ← hJM', ← Matrix.mulVec_mulVec]
    change ω (c i) (M *ᵥ c j) = RkMat i j
    fin_cases i <;> fin_cases j <;>
      simp [c, RkMat, Matrix.mulVec_neg, hMMv, ω_self, ω_neg_left, ω_neg_right, hw1, hw2, h2,
        h_v0_Mw, h_Mv0_Mw, h_w_v0, h_w_Mv0, h_Mw_v0, h_Mw_Mv0, h_Mv0_v0, h_Mw_w]
  have hQdet : Q.det ≠ 0 := det_ne_zero_of_congruence_det_one Q Jstd RjMat hQ_J RjMat_det
  refine ⟨Qᵀ, s, by simpa using hQdet, hs_ne, ?_, ?_⟩
  · simpa [Matrix.transpose_transpose] using hQ_J
  · simpa [Matrix.transpose_transpose] using hQ_B

private theorem classify_J_neg (B : Matrix (Fin 4) (Fin 4) ℝ)
    (hB : Bᵀ = -B) (horth : pfBilin Jstd B = 0) (hneg : pfaffian B < 0) :
    ∃ (P : Matrix (Fin 4) (Fin 4) ℝ) (s : ℝ),
      P.det ≠ 0 ∧ s ≠ 0 ∧ P * Jstd * Pᵀ = Jstd ∧ P * (s • B) * Pᵀ = Jhyp := by
  obtain ⟨hJM, hself, hsq⟩ := J_orthog_endomorphism_props B hB horth
  let s := (Real.sqrt (-pfaffian B))⁻¹
  have hpos : 0 < -pfaffian B := by linarith
  have hs_ne : s ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr hpos).ne'
  have hs_sq : s ^ 2 * (-pfaffian B) = 1 := by
    dsimp [s]; rw [inv_pow, Real.sq_sqrt hpos.le, inv_mul_cancel₀ hpos.ne']
  let M := s • ((-Jstd) * B)
  have hJM' : Jstd * M = s • B := by dsimp [M]; rw [Matrix.mul_smul, hJM]
  have hself' : Mᵀ * Jstd = Jstd * M := by
    dsimp [M]; rw [Matrix.smul_mul, Matrix.mul_smul, hself]
  have hsq' : M * M = 1 := by
    dsimp [M]; rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hsq, smul_smul]
    have hcoeff : s * s * -pfaffian B = 1 := by linarith [show s * s = s ^ 2 by ring, hs_sq]
    rw [hcoeff, one_smul]
  have hM_ne_neg1 : M + 1 ≠ 0 := by
    intro h0
    have hM1 : M = -1 := eq_neg_of_add_eq_zero_left h0
    have hBs : s • B = -Jstd := by rw [← hJM', hM1, mul_neg, mul_one]
    have hpf := congrArg (pfBilin Jstd) hBs
    rw [pfBilin_smul_right, horth, mul_zero] at hpf
    simp [pfBilin, Jstd] at hpf
    norm_num at hpf
  have hM_ne_pos1 : M - 1 ≠ 0 := by
    intro h0
    have hM1 : M = 1 := sub_eq_zero.mp h0
    have hBs : s • B = Jstd := by rw [← hJM', hM1, mul_one]
    have hpf := congrArg (pfBilin Jstd) hBs
    rw [pfBilin_smul_right, horth, mul_zero] at hpf
    simp [pfBilin, Jstd] at hpf
    norm_num at hpf
  have hex_plus : ∃ v : Fin 4 → ℝ, v ≠ 0 ∧ M *ᵥ v = v := by
    have hex : ∃ i j : Fin 4, (M + 1) i j ≠ 0 := by
      by_contra! hall; apply hM_ne_neg1; ext i j; exact hall i j
    obtain ⟨i₀, j₀, hij⟩ := hex
    refine ⟨(M + 1) *ᵥ Pi.single j₀ 1, ?_, ?_⟩
    · intro h0
      have hi := congrFun h0 i₀
      simp [Matrix.mulVec, dotProduct, Pi.single_apply] at hi
      exact hij hi
    · rw [Matrix.mulVec_mulVec, Matrix.mul_add, hsq', Matrix.mul_one, add_comm]
  have hex_minus : ∃ v : Fin 4 → ℝ, v ≠ 0 ∧ M *ᵥ v = -v := by
    have hex : ∃ i j : Fin 4, (M - 1) i j ≠ 0 := by
      by_contra! hall; apply hM_ne_pos1; ext i j; exact hall i j
    obtain ⟨i₀, j₀, hij⟩ := hex
    refine ⟨(M - 1) *ᵥ Pi.single j₀ 1, ?_, ?_⟩
    · intro h0
      have hi := congrFun h0 i₀
      simp [Matrix.mulVec, dotProduct, Pi.single_apply] at hi
      exact hij hi
    · rw [Matrix.mulVec_mulVec, Matrix.mul_sub, hsq', Matrix.mul_one, ← Matrix.neg_mulVec]
      congr 1; abel
  obtain ⟨vp, hvp_ne, hvp_eig⟩ := hex_plus
  obtain ⟨vm, hvm_ne, hvm_eig⟩ := hex_minus
  obtain ⟨xp, hxp⟩ := ω_exists_dual hvp_ne
  obtain ⟨xm, hxm⟩ := ω_exists_dual hvm_ne
  let wp := (1 / 2 : ℝ) • (xp + M *ᵥ xp)
  let wm := (1 / 2 : ℝ) • (xm - M *ᵥ xm)
  have hwp_eig : M *ᵥ wp = wp := by
    dsimp [wp]
    rw [Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_mulVec, hsq',
      Matrix.one_mulVec, add_comm]
  have hwm_eig : M *ᵥ wm = -wm := by
    dsimp [wm]
    rw [Matrix.mulVec_smul, Matrix.mulVec_sub, Matrix.mulVec_mulVec, hsq',
      Matrix.one_mulVec, ← smul_neg]
    congr 1; abel
  have hω_p : ω vp wp = 1 := by
    dsimp [wp]
    rw [ω_smul_right, ω_add_right, ← ω_selfAdjoint hself', hvp_eig, hxp]
    ring
  have hω_m : ω vm wm = 1 := by
    dsimp [wm]
    rw [ω_smul_right, ω_sub_right, ← ω_selfAdjoint hself', hvm_eig, ω_neg_left, hxm]
    ring
  have hω_pm (u v : Fin 4 → ℝ) (hu : M *ᵥ u = u) (hv : M *ᵥ v = -v) : ω u v = 0 := by
    have h := ω_selfAdjoint hself' u v
    rw [hu, hv, ω_neg_right] at h
    linarith
  let c : Fin 4 → Fin 4 → ℝ := ![vp, wp, vm, wm]
  let Q := colMat c
  have hQ_J : Qᵀ * Jstd * Q = Jstd := by
    ext i j
    rw [colMat_quad]
    change ω (c i) (c j) = Jstd i j
    fin_cases i <;> fin_cases j <;>
      simp [c, Jstd, ω_self, hω_p, hω_m, hω_pm vp vm hvp_eig hvm_eig,
        hω_pm vp wm hvp_eig hwm_eig, hω_pm wp vm hwp_eig hvm_eig, hω_pm wp wm hwp_eig hwm_eig] <;>
      first
        | (rw [ω_comm, hω_p])
        | (rw [ω_comm, hω_m])
        | (rw [ω_comm, hω_pm vp vm hvp_eig hvm_eig, neg_zero])
        | (rw [ω_comm, hω_pm wp vm hwp_eig hvm_eig, neg_zero])
        | (rw [ω_comm, hω_pm vp wm hvp_eig hwm_eig, neg_zero])
        | (rw [ω_comm, hω_pm wp wm hwp_eig hwm_eig, neg_zero])
  have hQ_B : Qᵀ * (s • B) * Q = Jhyp := by
    ext i j
    rw [colMat_quad, ← hJM', ← Matrix.mulVec_mulVec]
    change ω (c i) (M *ᵥ c j) = Jhyp i j
    fin_cases i <;> fin_cases j <;>
      simp [c, Jhyp, hvp_eig, hwp_eig, hvm_eig, hwm_eig, ω_self, ω_neg_right,
        hω_p, hω_m, hω_pm vp vm hvp_eig hvm_eig, hω_pm vp wm hvp_eig hwm_eig,
        hω_pm wp vm hwp_eig hvm_eig, hω_pm wp wm hwp_eig hwm_eig] <;>
      first
        | (rw [ω_comm, hω_p])
        | (rw [ω_comm, hω_m, neg_neg])
        | (rw [ω_comm, hω_pm vp vm hvp_eig hvm_eig, neg_zero])
        | (rw [ω_comm, hω_pm wp vm hwp_eig hvm_eig, neg_zero])
        | (rw [ω_comm, hω_pm vp wm hvp_eig hwm_eig, neg_zero])
        | (rw [ω_comm, hω_pm wp wm hwp_eig hwm_eig, neg_zero])
  have hQdet : Q.det ≠ 0 := det_ne_zero_of_congruence_det_one Q Jstd Jstd hQ_J Jstd_det
  refine ⟨Qᵀ, s, by simpa using hQdet, hs_ne, ?_, ?_⟩
  · simpa [Matrix.transpose_transpose] using hQ_J
  · simpa [Matrix.transpose_transpose] using hQ_B

private theorem classify_J_zero (B : Matrix (Fin 4) (Fin 4) ℝ)
    (hB : Bᵀ = -B) (hBne : B ≠ 0) (horth : pfBilin Jstd B = 0) (hpf0 : pfaffian B = 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ,
      P.det ≠ 0 ∧ P * Jstd * Pᵀ = Jstd ∧ P * B * Pᵀ = -E02 := by
  obtain ⟨hJM, hself, hsq⟩ := J_orthog_endomorphism_props B hB horth
  let M := (-Jstd) * B
  change Jstd * M = B at hJM
  change Mᵀ * Jstd = Jstd * M at hself
  have hsq0 : M * M = 0 := by
    dsimp [M]; rw [hsq, hpf0, neg_zero, zero_smul]
  have hMne : M ≠ 0 := by
    intro h0; apply hBne; rw [← hJM, h0, Matrix.mul_zero]
  have hex : ∃ i j : Fin 4, M i j ≠ 0 := by
    by_contra! hall; apply hMne; ext i j; exact hall i j
  obtain ⟨i₀, j₀, hij⟩ := hex
  let u : Fin 4 → ℝ := Pi.single j₀ 1
  have hMu_ne : M *ᵥ u ≠ 0 := by
    intro h0
    have hi := congrFun h0 i₀
    simp [u, Matrix.mulVec, dotProduct, Pi.single_apply] at hi
    exact hij hi
  obtain ⟨v, hv⟩ := ω_exists_dual hMu_ne
  let v' := v - (ω u v) • (M *ᵥ v)
  have hMM (x : Fin 4 → ℝ) : M *ᵥ (M *ᵥ x) = 0 := by
    rw [Matrix.mulVec_mulVec, hsq0, Matrix.zero_mulVec]
  have hMv' : M *ᵥ v' = M *ᵥ v := by
    dsimp [v']; rw [Matrix.mulVec_sub, Matrix.mulVec_smul, hMM, smul_zero, sub_zero]
  have hω_MM (x y : Fin 4 → ℝ) : ω (M *ᵥ x) (M *ᵥ y) = 0 := by
    rw [ω_selfAdjoint hself, hMM, ω_zero_right]
  have hω_Mu_v' : ω (M *ᵥ u) v' = 1 := by
    dsimp [v']; rw [ω_sub_right, ω_smul_right, hω_MM, mul_zero, sub_zero, hv]
  have hω_u_v' : ω u v' = 0 := by
    dsimp [v']; rw [ω_sub_right, ω_smul_right, ← ω_selfAdjoint hself, hv, mul_one, sub_self]
  have hω_u_Mv' : ω u (M *ᵥ v') = 1 := by
    rw [← ω_selfAdjoint hself, hω_Mu_v']
  let c : Fin 4 → Fin 4 → ℝ := ![v', -(M *ᵥ u), u, M *ᵥ v']
  let Q := colMat c
  have hQ_J : Qᵀ * Jstd * Q = Jstd := by
    ext i j
    rw [colMat_quad]
    change ω (c i) (c j) = Jstd i j
    have h2 := ω_selfAdjoint_self hself
    fin_cases i <;> fin_cases j <;>
      simp [c, Jstd, ω_self, ω_neg_left, ω_neg_right, hω_u_Mv', hω_Mu_v', hω_u_v', hω_MM, h2] <;>
      first
        | (rw [ω_comm, hω_Mu_v', neg_neg])
        | (rw [ω_comm, hω_u_v', neg_zero])
        | (rw [ω_comm, h2 u, neg_zero])
        | (rw [ω_comm, h2 v', neg_zero])
        | (rw [ω_comm, hω_MM, neg_zero])
        | (rw [ω_comm, hω_u_Mv'])
  have hQ_B : Qᵀ * B * Q = -E02 := by
    ext i j
    rw [colMat_quad, ← hJM, ← Matrix.mulVec_mulVec]
    change ω (c i) (M *ᵥ c j) = (-E02) i j
    have h2 := ω_selfAdjoint_self hself
    fin_cases i <;> fin_cases j <;>
      simp [c, E02, Matrix.mulVec_neg, hMM, ω_zero_right, ω_neg_left,
        hω_MM, hω_u_Mv', h2]
    rw [ω_comm, hω_Mu_v']
  have hQdet : Q.det ≠ 0 := det_ne_zero_of_congruence_det_one Q Jstd Jstd hQ_J Jstd_det
  refine ⟨Qᵀ, by simpa using hQdet, ?_, ?_⟩
  · simpa [Matrix.transpose_transpose] using hQ_J
  · simpa [Matrix.transpose_transpose] using hQ_B

/-! ### Part 9: Main Theorems — Orbit Classification, Rank ≤ 7, and Rank ≤ 8 Corollaries -/

/-- Complete `GL₄(ℝ)`-congruence classification of 4-tuples of skew-symmetric `4 × 4`
matrices: every `T : Tensor3 ℝ 4 4 4` with `(T k)ᵀ = -(T k)` is congruent to slices
inside one of the four canonical orbits `U₁, U₂, U₃, U₄`. -/
public theorem so4_fourSlice_congruent_to_canonical
    (T : Tensor3 ℝ 4 4 4)
    (hskew : ∀ k : Fin 4, (T k)ᵀ = -(T k)) :
    ∃ (P : Matrix (Fin 4) (Fin 4) ℝ) (C : Matrix (Fin 4) (Fin 4) ℝ),
      P.det ≠ 0 ∧
      ((∀ k, P * T k * Pᵀ = ∑ l, C k l • so4_U1_tensor l) ∨
       (∀ k, P * T k * Pᵀ = ∑ l, C k l • so4_U2_tensor l) ∨
       (∀ k, P * T k * Pᵀ = ∑ l, C k l • so4_U3_tensor l) ∨
       (∀ k, P * T k * Pᵀ = ∑ l, C k l • so4_U4_tensor l)) := by
  obtain ⟨A, B, hA, hB, hli, horth⟩ := exists_two_indep_pfBilin_orthog T
  by_cases hiso : ∀ s t : ℝ, pfaffian (s • A + t • B) = 0
  · -- Case 1: Totally isotropic orthogonal 2-plane (Orbit U₄)
    obtain ⟨P, cA, dB, hP, hcA, hPA, hPB⟩ := classify_totally_isotropic A B hA hB hli hiso
    have hmem : ∀ k : Fin 4, ∃ c : Fin 4 → ℝ, P * T k * Pᵀ = ∑ l, c l • so4_U4_tensor l := by
      intro k
      apply mem_U4_of_orthog _ (congruence_skew P (T k) (hskew k))
      · have h := pfBilin_congruence P (T k) A (hskew k) hA
        rw [hPA, pfBilin_smul_right, (horth k).1, mul_zero] at h
        exact (mul_eq_zero.mp h).resolve_left hcA
      · have hB' : (B - dB • A)ᵀ = -(B - dB • A) := by
          rw [Matrix.transpose_sub, Matrix.transpose_smul, hA, hB]; ext i j; simp; ring
        have h := pfBilin_congruence P (T k) (B - dB • A) (hskew k) hB'
        rw [hPB, pfBilin_sub_right, pfBilin_smul_right, (horth k).1, (horth k).2] at h
        simpa using h
    choose C hC using hmem
    exact ⟨P, C, hP, Or.inr (Or.inr (Or.inr hC))⟩
  · -- Case 2: Non-isotropic orthogonal 2-plane (Orbits U₁, U₂, U₃)
    push Not at hiso
    obtain ⟨s₀, t₀, hst₀⟩ := hiso
    -- Choose a basis (A', B') of span(A, B) with pfaffian A' ≠ 0
    have hex_base : ∃ A' B' : Matrix (Fin 4) (Fin 4) ℝ,
        A'ᵀ = -A' ∧ B'ᵀ = -B' ∧ pfaffian A' ≠ 0 ∧
        (∀ s t : ℝ, s • A' + t • B' = 0 → s = 0 ∧ t = 0) ∧
        (∀ k : Fin 4, pfBilin (T k) A' = 0 ∧ pfBilin (T k) B' = 0) := by
      by_cases hs₀ : s₀ ≠ 0
      · refine ⟨s₀ • A + t₀ • B, B, ?_, hB, hst₀, ?_, ?_⟩
        · rw [Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_smul, hA, hB]
          ext i j; simp; ring
        · intro s t hcomb
          have h1 : (s * s₀) • A + (s * t₀ + t) • B = 0 := by
            convert hcomb using 1; module
          obtain ⟨hsa, hsb⟩ := hli _ _ h1
          have hs : s = 0 := (mul_eq_zero.mp hsa).resolve_right hs₀
          exact ⟨hs, by rw [hs, zero_mul, zero_add] at hsb; exact hsb⟩
        · intro k
          exact ⟨by rw [pfBilin_add_right, pfBilin_smul_right, pfBilin_smul_right,
            (horth k).1, (horth k).2]; ring, (horth k).2⟩
      · push Not at hs₀
        have ht₀ : t₀ ≠ 0 := by
          intro h0; rw [hs₀, h0, zero_smul, zero_smul, add_zero] at hst₀
          exact hst₀ (by simp [pfaffian])
        have hpfB : pfaffian B ≠ 0 := by
          rw [hs₀, zero_smul, zero_add] at hst₀
          have h := pfaffian_lincomb 0 t₀ A B
          simp only [zero_smul, zero_add, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
            zero_pow, zero_mul, zero_add] at h
          rw [h] at hst₀
          exact right_ne_zero_of_mul hst₀
        refine ⟨B, A, hB, hA, hpfB, ?_, fun k => ⟨(horth k).2, (horth k).1⟩⟩
        intro s t hcomb
        obtain ⟨ht, hs⟩ := hli t s (by rw [add_comm]; exact hcomb)
        exact ⟨hs, ht⟩
    obtain ⟨A', B', hA', hB', hpfA', hli', horth'⟩ := hex_base
    -- Orthogonalize B' against A'
    let μ := pfBilin A' B' / (2 * pfaffian A')
    let B'' := B' - μ • A'
    have hB'' : B''ᵀ = -B'' := by
      dsimp [B'']; rw [Matrix.transpose_sub, Matrix.transpose_smul, hA', hB']
      ext i j; simp; ring
    have hB''_ne : B'' ≠ 0 := by
      intro h0
      have hcomb : (-μ) • A' + (1 : ℝ) • B' = 0 := by
        rw [one_smul, neg_smul, ← sub_eq_neg_add]; exact h0
      have := (hli' (-μ) 1 hcomb).2
      norm_num at this
    have hAB'' : pfBilin A' B'' = 0 := by
      dsimp [B'', μ]
      rw [pfBilin_sub_right, pfBilin_smul_right, pfBilin_self,
        div_mul_cancel₀ _ (mul_ne_zero two_ne_zero hpfA'), sub_self]
    have horth'' (k : Fin 4) : pfBilin (T k) B'' = 0 := by
      dsimp [B'']
      rw [pfBilin_sub_right, pfBilin_smul_right, (horth' k).1, (horth' k).2]; ring
    have hA'ne : A' ≠ 0 := by
      intro h0; apply hpfA'; rw [h0]; simp [pfaffian]
    -- Reduce A' to Jstd
    obtain ⟨P₁, hP₁, hP₁A⟩ := (single_skew_canonical_form A' hA' hA'ne).2 hpfA'
    let B₁ := P₁ * B'' * P₁ᵀ
    have hB₁ : B₁ᵀ = -B₁ := congruence_skew P₁ B'' hB''
    have hB₁_ne : B₁ ≠ 0 := by
      intro h0
      apply hB''_ne
      have hinv : P₁⁻¹ * P₁ = 1 := Matrix.nonsing_inv_mul P₁ (isUnit_iff_ne_zero.mpr hP₁)
      have hinvT : P₁ᵀ * (P₁⁻¹)ᵀ = 1 := by rw [← Matrix.transpose_mul, hinv, Matrix.transpose_one]
      calc B'' = (P₁⁻¹ * P₁) * B'' * (P₁ᵀ * (P₁⁻¹)ᵀ) := by rw [hinv, hinvT, Matrix.one_mul, Matrix.mul_one]
        _ = P₁⁻¹ * B₁ * (P₁⁻¹)ᵀ := by simp [B₁, Matrix.mul_assoc]
        _ = 0 := by rw [h0, Matrix.mul_zero, Matrix.zero_mul]
    have hJB₁ : pfBilin Jstd B₁ = 0 := by
      have h := pfBilin_congruence P₁ A' B'' hA' hB''
      rw [hP₁A, hAB'', mul_zero] at h
      exact h
    -- Split by the sign of pfaffian B₁: > 0 (U₁), < 0 (U₂), = 0 (U₃)
    rcases lt_trichotomy 0 (pfaffian B₁) with hpos | hzero | hneg
    · -- Orbit U₁
      obtain ⟨P₂, s, hP₂, hs, hP₂J, hP₂B⟩ := classify_J_pos B₁ hB₁ hJB₁ hpos
      let P := P₂ * P₁
      have hP : P.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hP₂ hP₁
      have hmem : ∀ k : Fin 4, ∃ c : Fin 4 → ℝ, P * T k * Pᵀ = ∑ l, c l • so4_U1_tensor l := by
        intro k
        apply mem_U1_of_orthog _ (congruence_skew P (T k) (hskew k))
        · have h := pfBilin_congruence P (T k) A' (hskew k) hA'
          have hPA : P * A' * Pᵀ = RjMat := by
            calc P * A' * Pᵀ = P₂ * (P₁ * A' * P₁ᵀ) * P₂ᵀ := by
                  simp [P, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = RjMat := by rw [hP₁A, hP₂J]
          rw [hPA, (horth' k).1, mul_zero] at h; exact h
        · have h := pfBilin_congruence P (T k) (s • B'') (hskew k) (by
            rw [Matrix.transpose_smul, hB'', smul_neg])
          have hPB : P * (s • B'') * Pᵀ = RkMat := by
            calc P * (s • B'') * Pᵀ = P₂ * (s • B₁) * P₂ᵀ := by
                  simp [P, B₁, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = RkMat := hP₂B
          rw [hPB, pfBilin_smul_right, horth'' k, mul_zero, mul_zero] at h; exact h
      choose C hC using hmem
      exact ⟨P, C, hP, Or.inl hC⟩
    · -- Orbit U₃
      obtain ⟨P₂, hP₂, hP₂J, hP₂B⟩ := classify_J_zero B₁ hB₁ hB₁_ne hJB₁ hzero.symm
      let P := P₂ * P₁
      have hP : P.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hP₂ hP₁
      have hmem : ∀ k : Fin 4, ∃ c : Fin 4 → ℝ, P * T k * Pᵀ = ∑ l, c l • so4_U3_tensor l := by
        intro k
        apply mem_U3_of_orthog _ (congruence_skew P (T k) (hskew k))
        · have h := pfBilin_congruence P (T k) A' (hskew k) hA'
          have hPA : P * A' * Pᵀ = Jstd := by
            calc P * A' * Pᵀ = P₂ * (P₁ * A' * P₁ᵀ) * P₂ᵀ := by
                  simp [P, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = Jstd := by rw [hP₁A, hP₂J]
          rw [hPA, (horth' k).1, mul_zero] at h; exact h
        · have h := pfBilin_congruence P (T k) B'' (hskew k) hB''
          have hPB : P * B'' * Pᵀ = -E02 := by
            calc P * B'' * Pᵀ = P₂ * B₁ * P₂ᵀ := by
                  simp [P, B₁, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = -E02 := hP₂B
          rw [hPB, horth'' k, mul_zero] at h; exact h
      choose C hC using hmem
      exact ⟨P, C, hP, Or.inr (Or.inr (Or.inl hC))⟩
    · -- Orbit U₂
      obtain ⟨P₂, s, hP₂, hs, hP₂J, hP₂B⟩ := classify_J_neg B₁ hB₁ hJB₁ hneg
      let P := P₂ * P₁
      have hP : P.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hP₂ hP₁
      have hmem : ∀ k : Fin 4, ∃ c : Fin 4 → ℝ, P * T k * Pᵀ = ∑ l, c l • so4_U2_tensor l := by
        intro k
        apply mem_U2_of_orthog _ (congruence_skew P (T k) (hskew k))
        · have h := pfBilin_congruence P (T k) A' (hskew k) hA'
          have hPA : P * A' * Pᵀ = Jstd := by
            calc P * A' * Pᵀ = P₂ * (P₁ * A' * P₁ᵀ) * P₂ᵀ := by
                  simp [P, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = Jstd := by rw [hP₁A, hP₂J]
          rw [hPA, (horth' k).1, mul_zero] at h; exact h
        · have h := pfBilin_congruence P (T k) (s • B'') (hskew k) (by
            rw [Matrix.transpose_smul, hB'', smul_neg])
          have hPB : P * (s • B'') * Pᵀ = Jhyp := by
            calc P * (s • B'') * Pᵀ = P₂ * (s • B₁) * P₂ᵀ := by
                  simp [P, B₁, Matrix.transpose_mul, Matrix.mul_assoc]
              _ = Jhyp := hP₂B
          rw [hPB, pfBilin_smul_right, horth'' k, mul_zero, mul_zero] at h; exact h
      choose C hC using hmem
      exact ⟨P, C, hP, Or.inr (Or.inl hC)⟩

private theorem hasRankLe_of_congruence_span
    {T U : Tensor3 ℝ 4 4 4} {P C : Matrix (Fin 4) (Fin 4) ℝ} {r : ℕ}
    (hP : P.det ≠ 0) (hU : HasRankLe U r)
    (hT : ∀ k : Fin 4, P * T k * Pᵀ = ∑ l : Fin 4, C k l • U l) :
    HasRankLe T r := by
  have h1 : HasRankLe (fun k => P⁻¹ * (∑ l : Fin 4, C k l • U l) * (P⁻¹)ᵀ) r :=
    hasRankLe_mul_right (P⁻¹)ᵀ (hasRankLe_mul_left P⁻¹ (hasRankLe_slice_map C hU))
  have hinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hinvT : Pᵀ * (P⁻¹)ᵀ = 1 := by rw [← Matrix.transpose_mul, hinv, Matrix.transpose_one]
  convert h1 using 1
  ext k i j
  have hk : T k = P⁻¹ * (∑ l : Fin 4, C k l • U l) * (P⁻¹)ᵀ := by
    rw [← hT k]
    calc T k = (P⁻¹ * P) * T k * (Pᵀ * (P⁻¹)ᵀ) := by
          rw [hinv, hinvT, Matrix.one_mul, Matrix.mul_one]
      _ = P⁻¹ * (P * T k * Pᵀ) * (P⁻¹)ᵀ := by simp [Matrix.mul_assoc]
  exact congrFun (congrFun hk i) j

/-- **Fable R38 Theorem 5:** Every `4 × 4 × 4` real tensor whose four frontal slices are
skew-symmetric (`T k ∈ so(4)`) has real tensor rank at most `7`. -/
public theorem so4_fourSlice_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 4)
    (hskew : ∀ k : Fin 4, (T k)ᵀ = -(T k)) :
    HasRankLe T 7 := by
  obtain ⟨P, C, hP, hcases⟩ := so4_fourSlice_congruent_to_canonical T hskew
  rcases hcases with h1 | h2 | h3 | h4
  · exact hasRankLe_of_congruence_span hP so4_U1_hasRankLe_seven h1
  · exact hasRankLe_of_congruence_span hP so4_U2_hasRankLe_seven h2
  · exact hasRankLe_of_congruence_span hP so4_U3_hasRankLe_seven h3
  · exact hasRankLe_of_congruence_span hP so4_U4_hasRankLe_seven h4

/-- Rank-8 corollary: any `4 × 4 × 4` real tensor whose frontal slices lie in
`so(4) ⊕ ℝ · (u vᵀ)` has real tensor rank at most `8`. -/
public theorem so4_plus_rankOne_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (u v c : Fin 4 → ℝ)
    (hskew : ∀ k : Fin 4,
      (T k - c k • Matrix.vecMulVec u v)ᵀ = -(T k - c k • Matrix.vecMulVec u v)) :
    HasRankLe T 8 := by
  let S : Tensor3 ℝ 4 4 4 := fun k => T k - c k • Matrix.vecMulVec u v
  have hS : HasRankLe S 7 := so4_fourSlice_hasRankLe_seven S hskew
  have hR : HasRankLe (rankOne u v c) 1 := hasRankLe_rankOne u v c
  have hadd : HasRankLe (S + rankOne u v c) (7 + 1) := hasRankLe_add hS hR
  convert hadd using 1
  ext k i j
  simp [S, rankOne, Matrix.vecMulVec_apply]
  ring

/-- General `P · (so(4) ⊕ ℝ · (u vᵀ)) · Q` congruence corollary (for arbitrary, possibly
singular, matrices `P, Q`): real tensor rank is at most `8`. -/
public theorem congruent_so4_plus_rankOne_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (P Q : Matrix (Fin 4) (Fin 4) ℝ)
    (S : Tensor3 ℝ 4 4 4) (u v c : Fin 4 → ℝ)
    (hskew : ∀ k : Fin 4, (S k)ᵀ = -(S k))
    (hT : ∀ k : Fin 4, T k = P * (S k + c k • Matrix.vecMulVec u v) * Q) :
    HasRankLe T 8 := by
  let T₀ : Tensor3 ℝ 4 4 4 := fun k => S k + c k • Matrix.vecMulVec u v
  have hT₀ : HasRankLe T₀ 8 := by
    apply so4_plus_rankOne_hasRankLe_eight T₀ u v c
    intro k
    simpa [T₀] using hskew k
  have hPQ : HasRankLe (fun k => P * T₀ k * Q) 8 :=
    hasRankLe_mul_right Q (hasRankLe_mul_left P hT₀)
  convert hPQ using 1
  ext k i j
  exact congrFun (congrFun (hT k) i) j


end Maxrank444.Real
