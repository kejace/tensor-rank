module

public import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.Tactic

/-!
# Border decompositions and the cone survivor

The border lemma keeps the rank-one span explicit. The cone survivor is
closed by a polynomial eigenframe, including the parameter value zero.

This module also supplies the nonsplit normal, its three rank-one generators,
the five-generator direct sum, and the hyperplane adjustment. It does not yet
supply the S2 perturbation engine, the determinant-factor rank-two-point engine,
the common-null correction construction, the cubic compression criterion, or
the two ovaloid instantiations.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

public abbrev BorderMatrix4 := Matrix (Fin 4) (Fin 4) ℝ
public abbrev BorderVector4 := Fin 4 → ℝ

/-- A common span of `r` outer products gives an `r`-term tensor decomposition. -/
public theorem hasRankLe_of_rankOne_slice_span {m n p r : ℕ}
    (T : Tensor3 ℝ m n p) (a : Fin r → Fin m → ℝ) (b : Fin r → Fin n → ℝ)
    (h : ∀ k, T k ∈ Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (a j) (b j)))) :
    HasRankLe T r := by
  classical
  choose c hc using fun k ↦ (Submodule.mem_span_range_iff_exists_fun ℝ).mp (h k)
  refine ⟨a, b, fun j k ↦ c k j, fun k i j ↦ ?_⟩
  have he := congrArg (fun M : Matrix (Fin m) (Fin n) ℝ ↦ M i j) (hc k)
  simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_comm, mul_left_comm] using he.symm

/-- Lemma 0: two slices in a rank-one span can absorb arbitrary corrections
from that span into the other two slices. -/
public theorem border_principle_hasRankLe
    (T : Tensor3 ℝ 4 4 4) {r s : ℕ} (a b : Fin r → BorderVector4) (F₀ F₁ : BorderMatrix4)
    (h₂ : T 2 ∈ Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (a j) (b j))))
    (h₃ : T 3 ∈ Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (a j) (b j))))
    (h₀ : F₀ ∈ Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (a j) (b j))))
    (h₁ : F₁ ∈ Submodule.span ℝ (Set.range (fun j ↦ vecMulVec (a j) (b j))))
    (hp : HasRankLe (![T 0 + F₀, T 1 + F₁] : Tensor3 ℝ 4 4 2) s) :
    HasRankLe T (r + s) := by
  let B : Tensor3 ℝ 4 4 4 := ![T 0 + F₀, T 1 + F₁, 0, 0]
  have hb : HasRankLe B s := by
    convert hasRankLe_slice_map (!![1, 0; 0, 1; 0, 0; 0, 0] :
      Matrix (Fin 4) (Fin 2) ℝ) hp using 1
    ext k i j
    fin_cases k <;> simp [B, Fin.sum_univ_two]
  have hr : HasRankLe (T - B) r := by
    apply hasRankLe_of_rankOne_slice_span (T - B) a b
    intro k
    fin_cases k
    · simpa [B] using Submodule.neg_mem _ h₀
    · simpa [B] using Submodule.neg_mem _ h₁
    · simpa [B] using h₂
    · simpa [B] using h₃
  convert hasRankLe_add hr hb using 1
  exact (sub_add_cancel T B).symm

/-- The four-slice family `V_ρ`, with coordinates ordered `r,x,y,z`. -/
public def coneSurvivorV (ρ : ℝ) : Tensor3 ℝ 4 4 4 := fun k ↦
  let r := (Pi.single k 1 : BorderVector4) 0
  let x := (Pi.single k 1 : BorderVector4) 1
  let y := (Pi.single k 1 : BorderVector4) 2
  let z := (Pi.single k 1 : BorderVector4) 3
  !![r, ρ*(x+z), 0, ρ*(x+z);
     -ρ*(x+z), r, -ρ*(x+z), 0;
     x+z, 0, x, y;
     0, x+z, y, z]

private def survivorS : BorderMatrix4 := diagonal ![0, 0, 1, -1]
private def survivorG (ρ : ℝ) : BorderMatrix4 :=
  !![2, 4*ρ, 0, 4*ρ; -4*ρ, 2, -4*ρ, 0; 4, 0, 3, 0; 0, 4, 0, 1]
private def survivorP (ρ : ℝ) : BorderMatrix4 :=
  !![1, 0, -2*ρ, 0; 0, 1, 0, -2*ρ; 0, 0, 2*ρ, -1; 0, 0, 1, 2*ρ]

private theorem survivorG_det (ρ : ℝ) : (survivorG ρ).det = 12*(4*ρ^2+1) := by
  rw [Matrix.det_succ_row_zero]
  norm_num [survivorG, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  ring

private theorem survivorP_det (ρ : ℝ) : (survivorP ρ).det = 4*ρ^2+1 := by
  rw [Matrix.det_succ_row_zero]
  norm_num [survivorP, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  ring

private theorem survivor_eigenframe (ρ : ℝ) :
    survivorS * survivorP ρ = survivorG ρ * survivorP ρ * diagonal ![0, 0, -1, 1/3] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [survivorS, survivorG, survivorP, Matrix.mul_apply,
      Fin.sum_univ_four, Matrix.diagonal_apply] <;> ring

/-- The entire cone-survivor family has rank at most eight. -/
public theorem coneSurvivorV_hasRankLe_eight (ρ : ℝ) : HasRankLe (coneSurvivorV ρ) 8 := by
  have hpos : 0 < 4*ρ^2+1 := by positivity
  have hg : (survivorG ρ).det ≠ 0 := by rw [survivorG_det]; positivity
  have hp : (survivorP ρ).det ≠ 0 := by rw [survivorP_det]; positivity
  have hs : survivorS = coneSurvivorV ρ 1 - coneSurvivorV ρ 3 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [survivorS, coneSurvivorV]
  have hgg : survivorG ρ = survivorS +
      (2 : ℝ) • (coneSurvivorV ρ 0 + coneSurvivorV ρ 1 + coneSurvivorV ρ 3) := by
    rw [hs]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [survivorG, coneSurvivorV] <;> ring
  have hm : survivorS ∈ Submodule.span ℝ (Set.range (coneSurvivorV ρ)) := by
    rw [hs]
    exact Submodule.sub_mem _ (Submodule.subset_span ⟨1, rfl⟩)
      (Submodule.subset_span ⟨3, rfl⟩)
  have hmem (k : Fin 4) : coneSurvivorV ρ k ∈
      Submodule.span ℝ (Set.range (coneSurvivorV ρ)) := Submodule.subset_span ⟨k, rfl⟩
  have hgm : survivorG ρ ∈ Submodule.span ℝ (Set.range (coneSurvivorV ρ)) := by
    rw [hgg]
    exact Submodule.add_mem _ hm (Submodule.smul_mem _ _
      (Submodule.add_mem _ (Submodule.add_mem _ (hmem 0) (hmem 1)) (hmem 3)))
  have hli : LinearIndependent ℝ (![survivorG ρ, survivorS] : Fin 2 → BorderMatrix4) := by
    rw [linearIndependent_fin2]
    change survivorS ≠ 0 ∧ ∀ t : ℝ, t • survivorS ≠ survivorG ρ
    constructor
    · intro h
      have := congrArg (fun M : BorderMatrix4 ↦ M 2 2) h
      norm_num [survivorS] at this
    · intro t h
      have := congrArg (fun M : BorderMatrix4 ↦ M 0 0) h
      norm_num [survivorS, survivorG] at this
  apply real_split_regular_pencil_in_span_hasRankLe_eight (coneSurvivorV ρ)
    (survivorG ρ) survivorS (survivorP ρ) ![0, 0, -1, 1/3] hgm hm hli hg hp
  have he := congrArg (fun M : BorderMatrix4 ↦ (survivorP ρ)⁻¹ * (survivorG ρ)⁻¹ * M)
    (survivor_eigenframe ρ)
  simpa [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left _ _
    (isUnit_iff_ne_zero.mpr hg), Matrix.nonsing_inv_mul_cancel_left _ _
    (isUnit_iff_ne_zero.mpr hp)] using he


/-- Frobenius pairing on the complex two-dimensional block. -/
public def blockPairing (X Y : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  ∑ i, ∑ j, X i j * Y i j

/-- The real quarter-turn used to parametrize the hyperplane generators. -/
public def blockJ : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]

/-- Every nonzero normal orthogonal to a nonsplit real pencil is invertible. -/
public theorem nonsplit_block_normal_det_ne_zero
    (Ξ M : Matrix (Fin 2) (Fin 2) ℝ) (hn : Ξ ≠ 0)
    (ht : Ξ.trace = 0) (ho : blockPairing Ξ M = 0)
    (hc : M.trace ^ 2 - 4*M.det < 0) : Ξ.det ≠ 0 := by
  intro hd
  have ht' : Ξ 1 1 = -Ξ 0 0 := by
    simp only [Matrix.trace, Matrix.diag_apply, Fin.sum_univ_two] at ht
    linarith
  have hd' : (Ξ 0 0)^2 + Ξ 0 1 * Ξ 1 0 = 0 := by
    rw [Matrix.det_fin_two, ht'] at hd
    nlinarith only [hd]
  have ho' : Ξ 0 0 * (M 0 0 - M 1 1) + Ξ 0 1 * M 0 1 + Ξ 1 0 * M 1 0 = 0 := by
    simp only [blockPairing, Fin.sum_univ_two, ht'] at ho
    linear_combination ho
  have hc' : (M 0 0 - M 1 1)^2 + 4*M 0 1*M 1 0 < 0 := by
    simp only [Matrix.trace, Matrix.diag_apply, Fin.sum_univ_two, Matrix.det_fin_two] at hc
    nlinarith only [hc]
  have hid : (Ξ 0 1*M 0 1 - Ξ 1 0*M 1 0)^2 =
      (Ξ 0 0)^2 * ((M 0 0-M 1 1)^2 + 4*M 0 1*M 1 0) := by
    linear_combination
      (Ξ 0 1*M 0 1 + Ξ 1 0*M 1 0 - Ξ 0 0*(M 0 0-M 1 1))*ho' -
      4*M 0 1*M 1 0*hd'
  have ha : Ξ 0 0 = 0 := by
    by_contra h
    have hneg := mul_neg_of_pos_of_neg (sq_pos_of_ne_zero h) hc'
    nlinarith only [hid, hneg, sq_nonneg (Ξ 0 1*M 0 1 - Ξ 1 0*M 1 0)]
  have hm : M 0 1 * M 1 0 < 0 := by nlinarith only [hc', sq_nonneg (M 0 0-M 1 1)]
  have hb : Ξ 0 1 = 0 := by
    rcases mul_eq_zero.mp (by simpa [ha] using hd' : Ξ 0 1 * Ξ 1 0 = 0) with h | h
    · exact h
    · have hz : Ξ 0 1 * M 0 1 = 0 := by simpa [ha, h] using ho'
      exact (mul_eq_zero.mp hz).resolve_right (by intro h; simp [h] at hm)
  have hM : M 1 0 ≠ 0 := by intro h; simp [h] at hm
  have hcc : Ξ 1 0 = 0 := by
    have hz : Ξ 1 0 * M 1 0 = 0 := by simpa [ha, hb] using ho'
    exact (mul_eq_zero.mp hz).resolve_right hM
  apply hn
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ha, hb, hcc, ht']

/-- Three fixed directions suffice for the symmetric rank-one cone. -/
public def blockDirections : Fin 3 → Fin 2 → ℝ := ![![1, 0], ![0, 1], ![1, 1]]

/-- The generators `(J Ξ y)yᵀ` lie in the orthogonal hyperplane. -/
public theorem block_generator_orthogonal (Ξ : Matrix (Fin 2) (Fin 2) ℝ)
    (y : Fin 2 → ℝ) :
    blockPairing Ξ (vecMulVec ((blockJ * Ξ) *ᵥ y) y) = 0 := by
  simp [blockPairing, blockJ, Matrix.mul_apply, Matrix.mulVec,
    dotProduct, Fin.sum_univ_two, vecMulVec]
  ring

private theorem block_pairing_product (Ξ Z : Matrix (Fin 2) (Fin 2) ℝ) :
    blockPairing Ξ (blockJ * Ξ * Z) = Ξ.det * (Z 0 1 - Z 1 0) := by
  simp [blockPairing, blockJ, Matrix.mul_apply, Matrix.vecMul, dotProduct,
    Fin.sum_univ_two, Matrix.det_fin_two]
  ring

/-- For an invertible normal the three displayed rank-one generators span
its full orthogonal hyperplane. -/
public theorem orthogonal_hyperplane_three_rankOne_generators
    (Ξ : Matrix (Fin 2) (Fin 2) ℝ) (hn : Ξ.det ≠ 0)
    (X : Matrix (Fin 2) (Fin 2) ℝ) (hx : blockPairing Ξ X = 0) :
    ∃ c : Fin 3 → ℝ, X = ∑ j, c j •
      vecMulVec ((blockJ * Ξ) *ᵥ blockDirections j) (blockDirections j) := by
  let A := blockJ * Ξ
  have ha : IsUnit A.det := by
    dsimp [A]
    rw [Matrix.det_mul]
    have hj : blockJ.det = 1 := by norm_num [blockJ, Matrix.det_fin_two]
    rw [hj, one_mul]
    exact isUnit_iff_ne_zero.mpr hn
  let Z := A⁻¹ * X
  have he : A * Z = X := Matrix.mul_nonsing_inv_cancel_left _ _ ha
  have hz : Z 0 1 = Z 1 0 := by
    have h := block_pairing_product Ξ Z
    change blockPairing Ξ (A * Z) = _ at h
    rw [he, hx] at h
    exact sub_eq_zero.mp ((mul_eq_zero.mp h.symm).resolve_left hn)
  have hrep : Z = ∑ j : Fin 3, (![Z 0 0-Z 0 1, Z 1 1-Z 0 1, Z 0 1] j) •
      vecMulVec (blockDirections j) (blockDirections j) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Fin.sum_univ_three, blockDirections, vecMulVec, hz]
  refine ⟨![Z 0 0-Z 0 1, Z 1 1-Z 0 1, Z 0 1], ?_⟩
  rw [← he]
  conv_lhs => rw [hrep, Matrix.mul_sum]
  simp only [Matrix.mul_smul, Matrix.mul_vecMulVec]
  rfl

/-- Embed a two-vector in the complex summand. -/
public def complexBlockVector (v : Fin 2 → ℝ) : BorderVector4 := ![0, 0, v 0, v 1]

/-- Scalar, scalar, and two-dimensional block diagonal matrix. -/
public def scalarComplexBlock (a b : ℝ) (X : Matrix (Fin 2) (Fin 2) ℝ) : BorderMatrix4 :=
  !![a, 0, 0, 0; 0, b, 0, 0; 0, 0, X 0 0, X 0 1; 0, 0, X 1 0, X 1 1]

/-- Left factors for the five border generators. -/
public def directSumBorderLeft (Ξ : Matrix (Fin 2) (Fin 2) ℝ) : Fin 5 → BorderVector4 :=
  fun k ↦ Fin.addCases (m := 2) (n := 3) (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → BorderVector4)
    (fun j ↦ complexBlockVector ((blockJ * Ξ) *ᵥ blockDirections j)) k

/-- Right factors for the five border generators. -/
public def directSumBorderRight : Fin 5 → BorderVector4 :=
  fun k ↦ Fin.addCases (m := 2) (n := 3) (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → BorderVector4)
    (fun j ↦ complexBlockVector (blockDirections j)) k

/-- Every block correction belongs to the span of the same five outer products. -/
public theorem scalarComplexBlock_mem_five_span
    (Ξ : Matrix (Fin 2) (Fin 2) ℝ) (hn : Ξ.det ≠ 0)
    (a b : ℝ) (X : Matrix (Fin 2) (Fin 2) ℝ) (hx : blockPairing Ξ X = 0) :
    scalarComplexBlock a b X ∈ Submodule.span ℝ (Set.range (fun j ↦
      vecMulVec (directSumBorderLeft Ξ j) (directSumBorderRight j))) := by
  obtain ⟨c, hc⟩ := orthogonal_hyperplane_three_rankOne_generators Ξ hn X hx
  apply (Submodule.mem_span_range_iff_exists_fun ℝ).mpr
  refine ⟨fun k ↦ Fin.addCases (m := 2) (n := 3) (![a, b] : Fin 2 → ℝ) c k, ?_⟩
  ext i j
  rw [Matrix.sum_apply]
  change (∑ k : Fin (2+3), _) = _
  rw [Fin.sum_univ_add]
  simp only [Fin.addCases_left, Fin.addCases_right, Matrix.smul_apply,
    smul_eq_mul, directSumBorderLeft, directSumBorderRight, vecMulVec,
    Matrix.of_apply]
  have hh (u v : Fin 2) := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M u v) hc
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_two, scalarComplexBlock, complexBlockVector]
  all_goals first
    | exact (by simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_assoc] using (hh 0 0).symm)
    | exact (by simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_assoc] using (hh 0 1).symm)
    | exact (by simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_assoc] using (hh 1 0).symm)
    | exact (by simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_assoc] using (hh 1 1).symm)

/-- The five-plus-three rank step, once the two corrected slices have a
three-term decomposition. The correction construction and cubic root criterion
are separate obligations. -/
public theorem directSum_border_of_residual_hasRankLe_eight
    (A D : BorderMatrix4) (M Ξ : Matrix (Fin 2) (Fin 2) ℝ)
    (hn : Ξ.det ≠ 0) (ht : Ξ.trace = 0) (hm : blockPairing Ξ M = 0)
    (a b : Fin 2 → ℝ) (F : Fin 2 → Matrix (Fin 2) (Fin 2) ℝ)
    (hf : ∀ k, blockPairing Ξ (F k) = 0)
    (hr : HasRankLe (![A + scalarComplexBlock (a 0) (b 0) (F 0),
      D + scalarComplexBlock (a 1) (b 1) (F 1)] : Tensor3 ℝ 4 4 2) 3) :
    HasRankLe (![A, D, 1, scalarComplexBlock 0 1 M] : Tensor3 ℝ 4 4 4) 8 := by
  have hi : blockPairing Ξ (1 : Matrix (Fin 2) (Fin 2) ℝ) = 0 := by
    simpa [blockPairing, Matrix.trace, Matrix.diag_apply, Fin.sum_univ_two] using ht
  have he : (1 : BorderMatrix4) = scalarComplexBlock 1 1 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [scalarComplexBlock]
  apply border_principle_hasRankLe (s := 3) _ (directSumBorderLeft Ξ) directSumBorderRight
    (scalarComplexBlock (a 0) (b 0) (F 0)) (scalarComplexBlock (a 1) (b 1) (F 1))
  · change (1 : BorderMatrix4) ∈ _
    rw [he]
    exact scalarComplexBlock_mem_five_span Ξ hn 1 1 1 hi
  · exact scalarComplexBlock_mem_five_span Ξ hn 0 1 M hm
  · exact scalarComplexBlock_mem_five_span Ξ hn _ _ _ (hf 0)
  · exact scalarComplexBlock_mem_five_span Ξ hn _ _ _ (hf 1)
  · exact hr

/-- Adjust a simultaneous left/right interpolation solution into a prescribed
hyperplane. The denominator is exactly the open condition in Theorem C. -/
public theorem block_hyperplane_adjustment
    (Ξ H : Matrix (Fin 2) (Fin 2) ℝ) (ℓ ρ : Fin 2 → ℝ)
    (hn : blockPairing Ξ (vecMulVec (blockJ *ᵥ ℓ) (blockJ *ᵥ ρ)) ≠ 0) :
    ∃ F : Matrix (Fin 2) (Fin 2) ℝ,
      blockPairing Ξ F = 0 ∧ F *ᵥ ρ = H *ᵥ ρ ∧ ℓ ᵥ* F = ℓ ᵥ* H := by
  let K := vecMulVec (blockJ *ᵥ ℓ) (blockJ *ᵥ ρ)
  have hkR : K *ᵥ ρ = 0 := by
    ext i
    fin_cases i <;>
      simp [K, blockJ, Matrix.mulVec, dotProduct, Fin.sum_univ_two, vecMulVec] <;> ring
  have hkL : ℓ ᵥ* K = 0 := by
    ext i
    fin_cases i <;>
      simp [K, blockJ, Matrix.mulVec, Matrix.vecMul, dotProduct,
        Fin.sum_univ_two, vecMulVec] <;> ring
  let t := blockPairing Ξ H / blockPairing Ξ K
  refine ⟨H - t • K, ?_, ?_, ?_⟩
  · have he : blockPairing Ξ (H-t • K) = blockPairing Ξ H - t * blockPairing Ξ K := by
      simp [blockPairing, Fin.sum_univ_two]
      ring
    rw [he]
    exact sub_eq_zero.mpr (div_mul_cancel₀ _ hn).symm
  · rw [Matrix.sub_mulVec, Matrix.smul_mulVec, hkR, smul_zero, sub_zero]
  · rw [Matrix.vecMul_sub, Matrix.vecMul_smul, hkL, smul_zero, sub_zero]

/-- The coordinate pairing is exactly the trace convention used in R43. -/
public theorem blockPairing_eq_trace (X Y : Matrix (Fin 2) (Fin 2) ℝ) :
    blockPairing X Y = (X.transpose * Y).trace := by
  simp [blockPairing, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
    Fin.sum_univ_two]
  ring

/-- The invertibility statement in the audit's original trace notation. -/
public theorem nonsplit_block_trace_normal_det_ne_zero
    (Ξ M : Matrix (Fin 2) (Fin 2) ℝ) (hn : Ξ ≠ 0)
    (ht : Ξ.trace = 0) (ho : (Ξ.transpose * M).trace = 0)
    (hc : M.trace ^ 2 - 4*M.det < 0) : Ξ.det ≠ 0 := by
  apply nonsplit_block_normal_det_ne_zero Ξ M hn ht _ hc
  rwa [blockPairing_eq_trace]


end Maxrank444.Real
