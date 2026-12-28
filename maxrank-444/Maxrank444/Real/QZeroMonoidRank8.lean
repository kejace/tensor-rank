module

public import Maxrank444.Real.DirectSumAbsorptionAndRank2PointRank8
public import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.Tactic

/-!
# S2 charts and the R43 dependency boundary

The Kronecker types in R43 Theorem B describe the unrestricted three-by-four
core, rather than the lower-right two-by-two block. The symmetric block is
the cone row, and its determinant is not identically zero.

This file records the chart, the three zero-determinant block families, the
canonical cores, and the already proved zero-corner and survivor reductions.
The border interface below retains its corrected-pencil rank hypothesis.
Universal existence of that certificate, the real Kronecker case analysis
for the zero-determinant rows, and the general cone reduction are outstanding.
Consequently this file does not assert the universal R43 rank theorems.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The three variable two-by-two blocks of an S2 chart. -/
public abbrev S2Blocks := Fin 3 → Matrix (Fin 2) (Fin 2) ℝ

/-- The fixed rank-two slice. -/
public def s2ChartS : BorderMatrix4 := diagonal ![1, 1, 0, 0]

/-- Assemble a four-by-four matrix from its four two-by-two blocks. -/
public def s2BlockMatrix (A B C T : Matrix (Fin 2) (Fin 2) ℝ) : BorderMatrix4 :=
  !![A 0 0, A 0 1, B 0 0, B 0 1;
     A 1 0, A 1 1, B 1 0, B 1 1;
     C 0 0, C 0 1, T 0 0, T 0 1;
     C 1 0, C 1 1, T 1 0, T 1 1]

/-- Slice order is `r,x,y,z`; no regularity is imposed. -/
public def s2ChartTensor (A B C T : S2Blocks) : Tensor3 ℝ 4 4 4 :=
  ![s2ChartS, s2BlockMatrix (A 0) (B 0) (C 0) (T 0),
    s2BlockMatrix (A 1) (B 1) (C 1) (T 1),
    s2BlockMatrix (A 2) (B 2) (C 2) (T 2)]

/-- The lower-right block at arbitrary three-variable coordinates. -/
public def s2BlockSum (T : S2Blocks) (v : Fin 3 → ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  ∑ k, v k • T k

/-- The determinant vanishes on the entire block space, not only its generators. -/
public def S2QZero (T : S2Blocks) : Prop :=
  ∀ v, (s2BlockSum T v).det = 0

/-- The mode-three core from R43 §3, with rows indexed by the variable slices. -/
public def s2Core (C T : S2Blocks) (s t : ℝ) : Matrix (Fin 3) (Fin 4) ℝ :=
  fun k ↦ ![s*C k 0 0+t*C k 1 0, s*C k 0 1+t*C k 1 1,
    s*T k 0 0+t*T k 1 0, s*T k 0 1+t*T k 1 1]

/-- The rank-one-generator zero-determinant row. -/
public def s2QZeroGenerator : S2Blocks := ![0, 0, !![1, 0; 0, 0]]

/-- The common-kernel zero-determinant row. -/
public def s2QZeroKernel : S2Blocks :=
  ![0, !![1, 0; 0, 0], !![0, 0; 1, 0]]

/-- The common-image zero-determinant row. -/
public def s2QZeroImage : S2Blocks :=
  ![0, !![1, 0; 0, 0], !![0, 1; 0, 0]]

/-- The symmetric cone; this is distinct from the three zero-determinant rows. -/
public def s2SymCone : S2Blocks :=
  ![!![1, 0; 0, 0], !![0, 1; 1, 0], !![0, 0; 0, 1]]

/-- The unrestricted canonical right singular block of minimal index three. -/
public def s2L3Core (s t : ℝ) : Matrix (Fin 3) (Fin 4) ℝ :=
  !![-t, s, 0, 0; 0, -t, s, 0; 0, 0, -t, s]

/-- The canonical index-two singular block with one real scalar block. -/
public def s2L2Plus1Core (s t : ℝ) : Matrix (Fin 3) (Fin 4) ℝ :=
  !![-t, s, 0, 0; 0, -t, s, 0; 0, 0, 0, s]

/-- Left blocks realizing the two displayed canonical cores. -/
public def s2CanonicalC : S2Blocks :=
  ![!![0, 1; -1, 0], !![0, 0; 0, -1], 0]

/-- Right blocks realizing the canonical index-three core. -/
public def s2CanonicalL3T : S2Blocks :=
  ![0, !![1, 0; 0, 0], !![0, 1; -1, 0]]

/-- Right blocks realizing the canonical index-two-plus-scalar core. -/
public def s2CanonicalL2Plus1T : S2Blocks :=
  ![0, !![1, 0; 0, 0], !![0, 1; 0, 0]]

/-- Affine twisted-cubic kernel vector of the index-three core. -/
public def s2CubicKernel (τ : ℝ) : Fin 4 → ℝ := ![1, τ, τ^2, τ^3]

/-- Affine conic kernel vector of the index-two core. -/
public def s2ConicKernel (τ : ℝ) : Fin 4 → ℝ := ![1, τ, τ^2, 0]

/-- The first slice has the prescribed value. -/
theorem s2ChartTensor_zero (A B C T : S2Blocks) :
    s2ChartTensor A B C T 0 = s2ChartS := rfl


/-- The three remaining slices are the assembled blocks. -/
theorem s2ChartTensor_succ (A B C T : S2Blocks) (k : Fin 3) :
    s2ChartTensor A B C T k.succ = s2BlockMatrix (A k) (B k) (C k) (T k) := by
  fin_cases k <;> rfl

/-- Linear combination in the rank-one-generator row. -/
theorem s2QZeroGenerator_sum (v : Fin 3 → ℝ) :
    s2BlockSum s2QZeroGenerator v = !![v 2, 0; 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [s2BlockSum, s2QZeroGenerator,
    Fin.sum_univ_three, Matrix.smul_apply]


/-- Linear combination in the common-kernel row. -/
theorem s2QZeroKernel_sum (v : Fin 3 → ℝ) :
    s2BlockSum s2QZeroKernel v = !![v 1, 0; v 2, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [s2BlockSum, s2QZeroKernel,
    Fin.sum_univ_three, Matrix.smul_apply]

/-- Linear combination in the common-image row. -/
theorem s2QZeroImage_sum (v : Fin 3 → ℝ) :
    s2BlockSum s2QZeroImage v = !![v 1, v 2; 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [s2BlockSum, s2QZeroImage,
    Fin.sum_univ_three, Matrix.smul_apply]

/-- All linear combinations in the generator row are singular. -/
theorem s2QZeroGenerator_qZero : S2QZero s2QZeroGenerator := by
  intro v
  simp [s2QZeroGenerator_sum, Matrix.det_fin_two]

/-- All linear combinations in the common-kernel row are singular. -/
theorem s2QZeroKernel_qZero : S2QZero s2QZeroKernel := by
  intro v
  simp [s2QZeroKernel_sum, Matrix.det_fin_two]

/-- All linear combinations in the common-image row are singular. -/
theorem s2QZeroImage_qZero : S2QZero s2QZeroImage := by
  intro v
  simp [s2QZeroImage_sum, Matrix.det_fin_two]

/-- The linear symmetric matrix family in coordinates. -/
theorem s2SymCone_sum (v : Fin 3 → ℝ) :
    s2BlockSum s2SymCone v = !![v 0, v 1; v 1, v 2] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [s2BlockSum, s2SymCone,
    Fin.sum_univ_three, Matrix.smul_apply]

/-- Its determinant is the nonsingular ternary quadratic cone. -/
theorem s2SymCone_det (v : Fin 3 → ℝ) :
    (s2BlockSum s2SymCone v).det = v 0*v 2-(v 1)^2 := by
  simp [s2SymCone_sum, Matrix.det_fin_two, pow_two]

/-- In particular the cone must not be classified as a zero-determinant row. -/
theorem s2SymCone_not_qZero : ¬ S2QZero s2SymCone := by
  intro h
  have hh := h ![1, 0, 1]
  norm_num [s2SymCone_det] at hh

/-- The displayed blocks realize the full canonical index-three pencil. -/
theorem s2CanonicalL3_core (s t : ℝ) :
    s2Core s2CanonicalC s2CanonicalL3T s t = s2L3Core s t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s2Core, s2CanonicalC, s2CanonicalL3T, s2L3Core]

/-- The displayed blocks realize the index-two-plus-scalar pencil. -/
theorem s2CanonicalL2Plus1_core (s t : ℝ) :
    s2Core s2CanonicalC s2CanonicalL2Plus1T s t = s2L2Plus1Core s t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s2Core, s2CanonicalC, s2CanonicalL2Plus1T, s2L2Plus1Core]

/-- Exact factorization of the cubic kernel curve before specialization. -/
theorem s2L3Core_mul_cubic (s t τ : ℝ) :
    s2L3Core s t *ᵥ s2CubicKernel τ =
      (s*τ-t) • (![1, τ, τ^2] : Fin 3 → ℝ) := by
  ext i
  fin_cases i <;>
    simp [s2L3Core, s2CubicKernel, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four] <;> ring

/-- Exact factorization of the conic kernel curve. -/
theorem s2L2Plus1Core_mul_conic (s t τ : ℝ) :
    s2L2Plus1Core s t *ᵥ s2ConicKernel τ =
      (s*τ-t) • (![1, τ, 0] : Fin 3 → ℝ) := by
  ext i
  fin_cases i <;>
    simp [s2L2Plus1Core, s2ConicKernel, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four] <;> ring

/-- Every real affine parameter supplies a cubic kernel vector. -/
theorem s2L3Core_kernel (τ : ℝ) :
    s2L3Core 1 τ *ᵥ s2CubicKernel τ = 0 := by
  simp [s2L3Core_mul_cubic]

/-- Every real affine parameter supplies a conic kernel vector. -/
theorem s2L2Plus1Core_kernel (τ : ℝ) :
    s2L2Plus1Core 1 τ *ᵥ s2ConicKernel τ = 0 := by
  simp [s2L2Plus1Core_mul_conic]


/-- Row contraction view with the first and third tensor indices exchanged. -/
public def s2RowView (U : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  fun i k j ↦ U k i j

/-- Exchanging these indices preserves rank in both directions. -/
theorem s2RowView_hasRankLe_iff (U : Tensor3 ℝ 4 4 4) (r : ℕ) :
    HasRankLe (s2RowView U) r ↔ HasRankLe U r := by
  constructor
  · rintro ⟨a, b, c, h⟩
    exact ⟨c, b, a, fun k i j ↦ by simpa [s2RowView, mul_comm, mul_left_comm] using h i k j⟩
  · rintro ⟨a, b, c, h⟩
    exact ⟨c, b, a, fun k i j ↦ by simpa [s2RowView, mul_comm, mul_left_comm] using h i k j⟩


/-- Embed a core matrix below a zero first row in mode three. -/
public def s2CoreLift (K : Matrix (Fin 3) (Fin 4) ℝ) : BorderMatrix4 :=
  ![0, K 0, K 1, K 2]

/-- The first lower row slice is exactly the lifted first core endpoint. -/
theorem s2Chart_mode3_two (A B C T : S2Blocks) :
    s2RowView (s2ChartTensor A B C T) 2 = s2CoreLift (s2Core C T 1 0) := by
  ext k j
  fin_cases k <;> fin_cases j <;>
    simp [s2RowView, s2ChartTensor, s2ChartS, s2BlockMatrix, s2CoreLift, s2Core]

/-- The second lower row slice is the lifted second core endpoint. -/
theorem s2Chart_mode3_three (A B C T : S2Blocks) :
    s2RowView (s2ChartTensor A B C T) 3 = s2CoreLift (s2Core C T 0 1) := by
  ext k j
  fin_cases k <;> fin_cases j <;>
    simp [s2RowView, s2ChartTensor, s2ChartS, s2BlockMatrix, s2CoreLift, s2Core]

/-- A fully explicit border certificate; its last field remains a proof obligation.
The four rank-one generators and the two corrections are actual witnesses.
No genericity or classification statement is built into this structure. -/
public structure S2BorderCertificate (A B C T : S2Blocks) where
  left : Fin 4 → BorderVector4
  right : Fin 4 → BorderVector4
  correction₀ : BorderMatrix4
  correction₁ : BorderMatrix4
  core₀_mem : s2CoreLift (s2Core C T 1 0) ∈
    Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (left j) (right j)))
  core₁_mem : s2CoreLift (s2Core C T 0 1) ∈
    Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (left j) (right j)))
  correction₀_mem : correction₀ ∈
    Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (left j) (right j)))
  correction₁_mem : correction₁ ∈
    Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (left j) (right j)))
  pencil_rank : HasRankLe
    (![s2RowView (s2ChartTensor A B C T) 0 + correction₀,
       s2RowView (s2ChartTensor A B C T) 1 + correction₁] : Tensor3 ℝ 4 4 2) 4

/-- The sealed border principle applied to an S2 chart, without regularity.
Constructing this certificate for every core of the two desired Kronecker
types is the remaining perturbation theorem, not a consequence of this lemma. -/
theorem s2Chart_hasRankLe_eight_of_border_certificate
    (A B C T : S2Blocks) (cert : S2BorderCertificate A B C T) :
    HasRankLe (s2ChartTensor A B C T) 8 := by
  apply (s2RowView_hasRankLe_iff _ _).mp
  apply border_principle_hasRankLe (s := 4) _ cert.left cert.right
    cert.correction₀ cert.correction₁
  · rw [s2Chart_mode3_two]
    exact cert.core₀_mem
  · rw [s2Chart_mode3_three]
    exact cert.core₁_mem
  · exact cert.correction₀_mem
  · exact cert.correction₁_mem
  · exact cert.pencil_rank

/-- The entire zero-block chart is closed, even when the tensor is not regular. -/
theorem s2Chart_zeroBlock_hasRankLe_eight (A B C : S2Blocks) :
    HasRankLe (s2ChartTensor A B C 0) 8 := by
  apply zeroCorner_444_hasRankLe_eight
  intro k i j hi hj
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [s2ChartTensor, s2ChartS, s2BlockMatrix] at *

/-- Top-left blocks of the explicit cone survivor. -/
public def s2SurvivorA (ρ : ℝ) : S2Blocks :=
  ![!![0, ρ; -ρ, 0], 0, !![0, ρ; -ρ, 0]]

/-- Top-right blocks of the explicit cone survivor. -/
public def s2SurvivorB (ρ : ℝ) : S2Blocks :=
  ![!![0, ρ; -ρ, 0], 0, !![0, ρ; -ρ, 0]]

/-- Bottom-left blocks of the explicit cone survivor. -/
public def s2SurvivorC : S2Blocks := ![1, 0, 1]

/-- The chart presentation equals the previously sealed family entry by entry. -/
theorem s2Chart_survivor_eq (ρ : ℝ) :
    s2ChartTensor (s2SurvivorA ρ) (s2SurvivorB ρ) s2SurvivorC s2SymCone =
      coneSurvivorV ρ := by
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [s2ChartTensor, s2ChartS, s2BlockMatrix, s2SurvivorA,
      s2SurvivorB, s2SurvivorC, s2SymCone, coneSurvivorV]

/-- The cone-survivor subfamily is closed for every real parameter. -/
theorem s2Chart_symCone_survivor_hasRankLe_eight (ρ : ℝ) :
    HasRankLe
      (s2ChartTensor (s2SurvivorA ρ) (s2SurvivorB ρ) s2SurvivorC s2SymCone) 8 := by
  rw [s2Chart_survivor_eq]
  exact coneSurvivorV_hasRankLe_eight ρ


private def s2SwapRows : BorderMatrix4 :=
  !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]

/-- Vanishing top-right blocks give a common zero corner after a row swap. -/
theorem s2Chart_upperRightZero_hasRankLe_eight (A C T : S2Blocks) :
    HasRankLe (s2ChartTensor A 0 C T) 8 := by
  have h : HasRankLe (fun k ↦ s2SwapRows * s2ChartTensor A 0 C T k) 8 := by
    apply zeroCorner_444_hasRankLe_eight
    intro k i j hi hj
    fin_cases k <;> fin_cases i <;> fin_cases j <;>
      norm_num [s2SwapRows, s2ChartTensor, s2ChartS, s2BlockMatrix,
        Matrix.mul_apply, Fin.sum_univ_four] at *
  convert hasRankLe_mul_left s2SwapRows h using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [s2SwapRows, s2ChartTensor, s2ChartS, s2BlockMatrix,
      Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]

/-- The row shear used in the zero-cubic branch of the cone reduction. -/
public def s2RowShear (W : Matrix (Fin 2) (Fin 2) ℝ) : BorderMatrix4 :=
  s2BlockMatrix 1 W 0 1

/-- A constant shear removes any top-right block of the form `W T`. -/
theorem s2Chart_rowShear_identity
    (A C T : S2Blocks) (W : Matrix (Fin 2) (Fin 2) ℝ) :
    (fun k ↦ s2RowShear W *
      s2ChartTensor (fun u ↦ A u-W*C u) 0 C T k) =
      s2ChartTensor A (fun u ↦ W*T u) C T := by
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [s2RowShear, s2ChartTensor, s2ChartS, s2BlockMatrix,
      Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two] <;> ring

/-- This zero-cubic branch needs no cone or determinant-divisibility hypothesis. -/
theorem s2Chart_leftMultiple_hasRankLe_eight
    (A C T : S2Blocks) (W : Matrix (Fin 2) (Fin 2) ℝ) :
    HasRankLe (s2ChartTensor A (fun u ↦ W*T u) C T) 8 := by
  rw [← s2Chart_rowShear_identity]
  exact hasRankLe_mul_left (s2RowShear W)
    (s2Chart_upperRightZero_hasRankLe_eight (fun u ↦ A u-W*C u) C T)

/-- The symmetric cone's zero-cubic branch, uniformly in all remaining blocks. -/
theorem s2Chart_symCone_leftMultiple_hasRankLe_eight
    (A C : S2Blocks) (W : Matrix (Fin 2) (Fin 2) ℝ) :
    HasRankLe (s2ChartTensor A (fun u ↦ W*s2SymCone u) C s2SymCone) 8 := by
  exact s2Chart_leftMultiple_hasRankLe_eight A C s2SymCone W


end Maxrank444.Real
