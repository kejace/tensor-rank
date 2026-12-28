module

public import Maxrank444.Real.S2BoundaryAndS3Completion
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
# Split real pencils

The normalized statement allows repeated eigenvalues. The slice-span version
requires independent pencil members so that they extend to a slice frame.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The normalized four-plus-four bound. -/
public theorem real_normalized_split_regular_pencil_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (d : Fin 4 → ℝ)
    (h₀ : T 0 = 1) (h₁ : T 1 = diagonal d) : HasRankLe T 8 := by
  exact real_diagonal_first_slices_rank_le_eight T (fun _ ↦ 1) d
    (h₀.trans Matrix.diagonal_one.symm) h₁

/-- A regular split pencil in the first two slices, with arbitrary other slices. -/
public theorem real_split_regular_pencil_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (G M P : Matrix (Fin 4) (Fin 4) ℝ)
    (d : Fin 4 → ℝ) (h₀ : T 0 = G) (h₁ : T 1 = M)
    (hG : G.det ≠ 0) (hP : P.det ≠ 0)
    (hd : P⁻¹ * G⁻¹ * M * P = diagonal d) : HasRankLe T 8 := by
  have hg : IsUnit G.det := isUnit_iff_ne_zero.mpr hG
  have hp : IsUnit P.det := isUnit_iff_ne_zero.mpr hP
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ P⁻¹ * G⁻¹ * T k * P
  have hu₀ : U 0 = 1 := by
    simp [U, h₀, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left G _ hg,
      Matrix.nonsing_inv_mul P hp]
  have hu₁ : U 1 = diagonal d := by simpa [U, h₁] using hd
  have hr := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left (G * P)
    (real_normalized_split_regular_pencil_hasRankLe_eight U d hu₀ hu₁))
  convert hr using 1
  funext k
  simp [U, Matrix.mul_assoc, Matrix.mul_nonsing_inv P hp,
    Matrix.mul_nonsing_inv_cancel_left P _ hp,
    Matrix.mul_nonsing_inv_cancel_left G _ hg]

/-- The same bound for independent members anywhere in the slice span. -/
public theorem real_split_regular_pencil_in_span_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (G M P : Matrix (Fin 4) (Fin 4) ℝ)
    (d : Fin 4 → ℝ)
    (hG : G ∈ Submodule.span ℝ (Set.range T))
    (hM : M ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![G, M] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
    (hg : G.det ≠ 0) (hp : P.det ≠ 0)
    (hd : P⁻¹ * G⁻¹ * M * P = diagonal d) : HasRankLe T 8 := by
  refine real_four_plus_four_rank_le_eight T G M hG hM hli
    (isUnit_iff_ne_zero.mpr hg) ⟨P, d, isUnit_iff_ne_zero.mpr hp, ?_⟩
  have hpu : IsUnit P.det := isUnit_iff_ne_zero.mpr hp
  rw [← hd]
  simp [Matrix.mul_assoc, Matrix.mul_nonsing_inv P hpu,
    Matrix.mul_nonsing_inv_cancel_left P _ hpu]

private theorem two_diagonal_span_rank (T : Tensor3 ℝ 4 4 4)
    (F : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ)
    (hF : ∀ c, F c = ∑ k, c k • T k)
    (g b : Fin 4 → ℝ) (hli : LinearIndependent ℝ (![g, b] : Fin 2 → Fin 4 → ℝ))
    (a d : Fin 4 → ℝ) (hg : F g = diagonal a) (hb : F b = diagonal d) :
    HasRankLe T 8 := by
  classical
  obtain ⟨c, hc⟩ := exists_linearIndependent_snoc_of_lt_finrank hli
    (by simp : 2 < Module.finrank ℝ (Fin 4 → ℝ))
  obtain ⟨e, he⟩ := exists_linearIndependent_snoc_of_lt_finrank hc
    (by simp : 3 < Module.finrank ℝ (Fin 4 → ℝ))
  let β := basisOfPiSpaceOfLinearIndependent he
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ F (β k)
  have hu₀ : U 0 = diagonal a := by simpa [U, β, Fin.snoc] using hg
  have hu₁ : U 1 = diagonal d := by simpa [U, β, Fin.snoc] using hb
  have hu := real_diagonal_first_slices_rank_le_eight U a d hu₀ hu₁
  have hr := hasRankLe_slice_map (fun k j ↦ β.repr (Pi.single k 1) j) hu
  convert hr using 1
  funext k
  have heq := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [hF]
  simpa only [map_sum, map_smul, hs] using heq.symm

private theorem two_by_two_split (C : S2Matrix)
    (hC : 0 < C.trace ^ 2 - 4 * C.det) :
    ∃ U V : S2Matrix, ∃ d : Fin 2 → ℝ,
      U * V = 1 ∧ V * U = 1 ∧ V * C * U = diagonal d := by
  classical
  let r := Real.sqrt (C.trace ^ 2 - 4 * C.det)
  let d : Fin 2 → ℝ := ![(C.trace - r) / 2, (C.trace + r) / 2]
  have hr : 0 < r := Real.sqrt_pos.2 hC
  have hr2 : r ^ 2 = C.trace ^ 2 - 4 * C.det := Real.sq_sqrt hC.le
  have hd : Function.Injective d := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [d] <;> linarith
  have he (i : Fin 2) : Module.End.HasEigenvalue C.toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    fin_cases i <;>
      simp [d, Matrix.det_fin_two, Matrix.scalar, Matrix.trace_fin_two] at hr2 ⊢ <;>
      nlinarith
  choose v hv using fun i ↦ (he i).exists_hasEigenvector
  let β := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' C.toLin' d hd v hv)
  let β₀ := Pi.basisFun ℝ (Fin 2)
  let U := β₀.toMatrix β
  let V := β.toMatrix β₀
  have hUV : U * V = 1 := β₀.toMatrix_mul_toMatrix_flip β
  have hVU : V * U = 1 := β.toMatrix_mul_toMatrix_flip β₀
  have hCU : C * U = U * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hij := congrFun ((hv j).apply_eq_smul) i
    simpa [U, β, β₀, Module.Basis.toMatrix_apply, Matrix.toLin'_apply,
      Matrix.mulVec, dotProduct, Matrix.mul_apply, mul_comm] using hij
  exact ⟨U, V, d, hUV, hVU, by rw [Matrix.mul_assoc, hCU, ← Matrix.mul_assoc,
    hVU, Matrix.one_mul]⟩

private theorem blocks_mul (A B C D E F G H : S2Matrix) :
    doubletBlocks A B C D * doubletBlocks E F G H =
      doubletBlocks (A * E + B * G) (A * F + B * H)
        (C * E + D * G) (C * F + D * H) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [doubletBlocks, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two] <;> ring

private theorem blocks_one : doubletBlocks (1 : S2Matrix) 0 0 1 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [doubletBlocks]

private theorem blocks_diagonal (a b : Fin 2 → ℝ) :
    doubletBlocks (diagonal a) 0 0 (diagonal b) = diagonal ![a 0, a 1, b 0, b 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [doubletBlocks]

/-- The distinguished rank-two slice in the S2 chart. -/
def s2Slice : Matrix (Fin 4) (Fin 4) ℝ := doubletBlocks 1 0 0 0

/-- The complementary block pencil in the S2 chart. -/
def S2BlockData.matrix (D : S2BlockData) (x : S2Parameters) :
    Matrix (Fin 4) (Fin 4) ℝ := doubletBlocks (D.P x) (D.Q x) (D.R x) (D.T x)

private theorem s2_schur_pos (D : S2BlockData) (x : S2Parameters)
    (hq : D.q x ≠ 0) (hf : 0 < D.F x) :
    0 < (D.P x - D.Q x * (D.T x)⁻¹ * D.R x).trace ^ 2 -
      4 * (D.P x - D.Q x * (D.T x)⁻¹ * D.R x).det := by
  let C := D.P x - D.Q x * (D.T x)⁻¹ * D.R x
  have hn : D.N x = D.q x • C := by
    dsimp [S2BlockData.N, C, S2BlockData.V]
    rw [Matrix.inv_def, Ring.inverse_eq_inv]
    simp only [Matrix.mul_smul, Matrix.smul_mul, smul_sub, smul_smul]
    rw [show D.q x * (D.T x).det⁻¹ = 1 by exact mul_inv_cancel₀ hq]
    simp
  have heq : D.F x = D.q x ^ 2 * (C.trace ^ 2 - 4 * C.det) := by
    rw [S2BlockData.F, hn]
    simp [Matrix.trace_smul]
    ring
  rw [heq] at hf
  exact (mul_pos_iff_of_pos_left (sq_pos_of_ne_zero hq)).mp hf

private theorem s2_frames (A B C H : S2Matrix) (hH : IsUnit H.det)
    (hdisc : 0 < (A - B * H⁻¹ * C).trace ^ 2 - 4 * (A - B * H⁻¹ * C).det) :
    ∃ L K L' K' : Matrix (Fin 4) (Fin 4) ℝ, ∃ a b : Fin 4 → ℝ,
      L' * L = 1 ∧ K * K' = 1 ∧ L * s2Slice * K = diagonal a ∧
        L * doubletBlocks A B C H * K = diagonal b := by
  obtain ⟨U, V, d, hUV, hVU, hd⟩ := two_by_two_split (A - B * H⁻¹ * C) hdisc
  let L := doubletBlocks V (-V * B * H⁻¹) 0 H⁻¹
  let K := doubletBlocks U 0 (-H⁻¹ * C * U) 1
  let L' := doubletBlocks U B 0 H
  let K' := doubletBlocks V 0 (H⁻¹ * C) 1
  have hcancel (X : S2Matrix) : U * (V * X) = X := by
    rw [← Matrix.mul_assoc, hUV, Matrix.one_mul]
  have hL : L' * L = 1 := by
    simp [L', L, blocks_mul, Matrix.mul_assoc, hUV, hcancel, Matrix.mul_nonsing_inv H hH,
      blocks_one]
  have hK : K * K' = 1 := by
    simp [K, K', blocks_mul, Matrix.mul_assoc, hUV, blocks_one]
  have hS : L * s2Slice * K = diagonal ![1, 1, 0, 0] := by
    simpa [L, K, s2Slice, blocks_mul, hVU, Matrix.diagonal_one] using
      blocks_diagonal (fun _ ↦ 1) (fun _ ↦ 0)
  have hA : L * doubletBlocks A B C H * K = diagonal ![d 0, d 1, 1, 1] := by
    have htop : V * (A * U) - V * (B * (H⁻¹ * (C * U))) = diagonal d := by
      simpa [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc] using hd
    simp [L, K, blocks_mul, Matrix.mul_assoc,
      Matrix.nonsing_inv_mul H hH, Matrix.nonsing_inv_mul_cancel_right H _ hH,
      ← sub_eq_add_neg]
    simpa [Matrix.sub_mul, Matrix.mul_assoc, htop, Matrix.diagonal_one] using blocks_diagonal d (fun _ ↦ 1)
  exact ⟨L, K, L', K', _, _, hL, hK, hS, hA⟩

private theorem blocks_lower (A B C H : S2Matrix) :
    (doubletBlocks A B C H).submatrix (Fin.natAdd 2 : Fin 2 → Fin 4) (Fin.natAdd 2 : Fin 2 → Fin 4) = H := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [doubletBlocks, Matrix.submatrix]

private theorem s2_scalar_ne (D : S2BlockData) (x : S2Parameters)
    (hq : D.q x ≠ 0) (t : ℝ) : t • s2Slice ≠ D.matrix x := by
  intro he
  have hh := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ ↦
    M.submatrix (Fin.natAdd 2 : Fin 2 → Fin 4) (Fin.natAdd 2 : Fin 2 → Fin 4)) he
  have hz : D.T x = 0 := by
    ext i j
    have hij := congrFun (congrFun hh.symm i) j
    fin_cases i <;> fin_cases j <;>
      simpa [S2BlockData.matrix, s2Slice, doubletBlocks, Matrix.submatrix] using hij
  exact hq (by simp [S2BlockData.q, hz])

/-- Positive S2 discriminant gives rank eight, with no spectral hypothesis.
The hypotheses place the distinguished slice and complementary pencil in the
slice span of the tensor; they do not assume independence or invertibility. -/
public theorem s2_hasRankLe_eight_of_pos_F
    (T : Tensor3 ℝ 4 4 4) (D : S2BlockData)
    (hS : s2Slice ∈ Submodule.span ℝ (Set.range T))
    (hA : ∀ x, D.matrix x ∈ Submodule.span ℝ (Set.range T))
    (hpos : ∃ x, D.q x ≠ 0 ∧ 0 < D.F x) : HasRankLe T 8 := by
  classical
  obtain ⟨x, hq, hf⟩ := hpos
  obtain ⟨L, K, L', K', a, b, hL, hK, hSdiag, hAdiag⟩ :=
    s2_frames (D.P x) (D.Q x) (D.R x) (D.T x)
      (isUnit_iff_ne_zero.mpr hq) (s2_schur_pos D x hq hf)
  let F : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
    { toFun := fun c ↦ ∑ k, c k • T k
      map_add' := by intros; simp [add_smul, Finset.sum_add_distrib]
      map_smul' := by intros; simp [Finset.smul_sum, smul_smul] }
  obtain ⟨g, hg⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp (hA x)
  obtain ⟨e, he⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hS
  have hgF : F g = D.matrix x := hg
  have heF : F e = s2Slice := he
  have hli : LinearIndependent ℝ (![g, e] : Fin 2 → Fin 4 → ℝ) := by
    rw [linearIndependent_fin2]
    change e ≠ 0 ∧ ∀ t : ℝ, t • e ≠ g
    constructor
    · intro hz
      have hh : s2Slice = 0 := by rw [← heF, hz, map_zero]
      have hh' := congrFun (congrFun hh 0) 0
      norm_num [s2Slice, doubletBlocks] at hh'
    · intro t ht
      apply s2_scalar_ne D x hq t
      have hh := congrArg F ht
      simpa only [map_smul, hgF, heF] using hh
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ L * T k * K
  let F' : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
    { toFun := fun c ↦ L * F c * K
      map_add' := by intros; simp [map_add, Matrix.mul_add, Matrix.add_mul]
      map_smul' := by intros; simp [map_smul] }
  have hF' (c) : F' c = ∑ k, c k • U k := by
    simp [F', F, U, Matrix.mul_sum, Matrix.sum_mul]
  have hg' : F' g = diagonal b := by
    change L * F g * K = diagonal b
    rw [hgF]
    exact hAdiag
  have he' : F' e = diagonal a := by
    change L * F e * K = diagonal a
    rw [heF]
    exact hSdiag
  have hr := two_diagonal_span_rank U F' hF' g e hli b a hg' he'
  have h := hasRankLe_mul_right K' (hasRankLe_mul_left L' hr)
  convert h using 1
  funext k
  simp only [U, ← Matrix.mul_assoc, hL, Matrix.one_mul]
  rw [Matrix.mul_assoc, hK, Matrix.mul_one]

/-- R17 Theorem 4.1: escape from the lower determinant boundary gives rank eight. -/
public theorem s2_boundary_escape_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (D : S2BlockData)
    (hS : s2Slice ∈ Submodule.span ℝ (Set.range T))
    (hA : ∀ x, D.matrix x ∈ Submodule.span ℝ (Set.range T))
    (hq : ∃ x, D.q x ≠ 0) (hh : ∃ x, D.q x = 0 ∧ D.h x ≠ 0) :
    HasRankLe T 8 := by
  exact s2_hasRankLe_eight_of_pos_F T D hS hA (s2_boundary_escape_pos_F D hq hh)



end Maxrank444.Real
