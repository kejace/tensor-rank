module

public import OctonionTensorRank.QuaternionDirectSum15Ranks

/-!
# Quaternion multiplication and the shared-slice block tensor

The matrix convention agrees with `cayley_dickson_L4` in the supplied
certificate: the row is the input basis index and the column is the output.
Consequently the certificate slices are transposes of Hamilton left matrices.
The block tensor shares its slice mode; it is an amalgamated direct sum.
-/

@[expose] public section
namespace OctonionTensorRank
open TensorRankCore Matrix
open QuaternionDirectSum15

/-- Quaternion conjugation on individual coordinates. -/
def quatSign : Fin 4 → ℝ := ![1, -1, -1, -1]

/-- Matrix of quaternion conjugation. -/
def quatConj : Matrix (Fin 4) (Fin 4) ℝ := diagonal quatSign

/-- Left multiplication slices, in the certificate's row-input convention. -/
def quatMulTensor : Tensor3 ℝ 4 4 4 := fun k => (L (e k))ᵀ

/-- The opposite multiplication tensor. -/
def quatMulTensorOp : Tensor3 ℝ 4 4 4 :=
  fun k => quatConj * (quatMulTensor k)ᵀ * quatConj

/-- Block diagonal slices with a common four-dimensional slice mode. -/
def quatDirectSumTensor : Tensor3 ℝ 8 8 4 := fun k =>
  Fin.addCases (m := 4) (n := 4)
    (fun i => Fin.addCases (m := 4) (n := 4) (fun j => quatMulTensor k i j) (fun _ => 0))
    (fun i => Fin.addCases (m := 4) (n := 4) (fun _ => 0) (fun j => quatMulTensorOp k i j))

private theorem quatSign_sq (i : Fin 4) : quatSign i * quatSign i = 1 := by
  fin_cases i <;> norm_num [quatSign]

/-- Conjugation is an involution. -/
theorem quatConj_sq : quatConj * quatConj = 1 := by
  rw [quatConj, diagonal_mul_diagonal]
  simp only [quatSign_sq, diagonal_one]

/-- The opposite-tensor transformation preserves every rank bound. -/
theorem quatMulTensorOp_rank_iff (r : ℕ) :
    HasRankLe quatMulTensorOp r ↔ HasRankLe quatMulTensor r := by
  constructor
  · intro h
    have hh := hasRankLe_transpose
      (hasRankLe_mul_right quatConj (hasRankLe_mul_left quatConj h))
    convert hh using 1
    funext k
    have hc : quatConjᵀ = quatConj := Matrix.diagonal_transpose _
    simp [quatMulTensorOp, ← Matrix.mul_assoc, quatConj_sq, hc]
  · intro h
    exact hasRankLe_mul_right quatConj
      (hasRankLe_mul_left quatConj (hasRankLe_transpose h))

/-- Quaternion multiplication has real rank exactly eight. -/
theorem quatMulTensor_exact_rank_eight :
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 := by
  refine ⟨hasRankLe_transpose hamilton_hasRankLe_eight, ?_⟩
  intro h
  exact hamilton_not_hasRankLe_seven (by
    simpa [quatMulTensor] using hasRankLe_transpose h)

/-- Opposite quaternion multiplication has real rank exactly eight. -/
theorem quatMulTensorOp_exact_rank_eight :
    HasRankLe quatMulTensorOp 8 ∧ ¬ HasRankLe quatMulTensorOp 7 :=
  ⟨(quatMulTensorOp_rank_iff 8).mpr quatMulTensor_exact_rank_eight.1,
    fun h => quatMulTensor_exact_rank_eight.2 ((quatMulTensorOp_rank_iff 7).mp h)⟩

/-- The three families of equivariant polynomial equations.
Only the upper triangles of the last two families need be checked. -/
def QuatSymEquations (U P Q : Fin 15 → Fin 4 → ℝ) : Prop :=
  (∀ i j k, (∑ t, U t i * P t j * Q t k) = quatMulTensor i j k * quatSign k) ∧
  (∀ i j k, j ≤ k → (∑ t, U t i * P t j * P t k) = 0) ∧
  (∀ i j k, j ≤ k → (∑ t, U t i * Q t j * Q t k) = 0)

/-- The two factors in the equivariant rank-one ansatz. -/
def quatAnsatzV (P Q : Fin 15 → Fin 4 → ℝ) (t : Fin 15) : Fin 8 → ℝ :=
  Fin.addCases (m := 4) (n := 4) (P t) (Q t)

/-- The second factor is the conjugated block swap of the first. -/
def quatAnsatzW (P Q : Fin 15 → Fin 4 → ℝ) (t : Fin 15) : Fin 8 → ℝ :=
  Fin.addCases (m := 4) (n := 4) (fun j => quatSign j * Q t j) (fun j => quatSign j * P t j)

private theorem symmetric_zero (U P : Fin 15 → Fin 4 → ℝ)
    (h : ∀ i j k, j ≤ k → (∑ t, U t i * P t j * P t k) = 0)
    (i j k : Fin 4) : (∑ t, U t i * P t j * P t k) = 0 := by
  rcases le_total j k with hjk | hkj
  · exact h i j k hjk
  · calc
      _ = ∑ t, U t i * P t k * P t j := by
        apply Finset.sum_congr rfl
        intro t _
        ring
      _ = 0 := h i k j hkj

/-- Exact reduction of the 144 equivariant equations to a fifteen-term tensor
witness, including both off-diagonal zero blocks. -/
theorem quatDirectSumTensor_hasRankLe_of_symEquations
    (U P Q : Fin 15 → Fin 4 → ℝ) (h : QuatSymEquations U P Q) :
    HasRankLe quatDirectSumTensor 15 := by
  obtain ⟨hpq, hpp, hqq⟩ := h
  refine ⟨quatAnsatzV P Q, quatAnsatzW P Q, U, ?_⟩
  intro i j k
  refine Fin.addCases (m := 4) (n := 4) ?_ ?_ j <;> intro a
  · refine Fin.addCases (m := 4) (n := 4) ?_ ?_ k <;> intro b
    · simp only [quatDirectSumTensor, quatAnsatzV, quatAnsatzW, Fin.addCases_left]
      calc
        quatMulTensor i a b =
            (∑ t, U t i * P t a * Q t b) * quatSign b := by
          rw [hpq, mul_assoc, quatSign_sq, mul_one]
        _ = _ := by
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro t _
          ring
    · simp only [quatDirectSumTensor, quatAnsatzV, quatAnsatzW,
        Fin.addCases_left, Fin.addCases_right]
      have hh := symmetric_zero U P hpp i a b
      calc
        0 = (∑ t, U t i * P t a * P t b) * quatSign b := by rw [hh, zero_mul]
        _ = _ := by
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro t _
          ring
  · refine Fin.addCases (m := 4) (n := 4) ?_ ?_ k <;> intro b
    · simp only [quatDirectSumTensor, quatAnsatzV, quatAnsatzW,
        Fin.addCases_left, Fin.addCases_right]
      have hh := symmetric_zero U Q hqq i a b
      calc
        0 = (∑ t, U t i * Q t a * Q t b) * quatSign b := by rw [hh, zero_mul]
        _ = _ := by
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro t _
          ring
    · simp only [quatDirectSumTensor, quatAnsatzV, quatAnsatzW, Fin.addCases_right]
      have hop : quatMulTensorOp i a b =
          quatSign a * quatMulTensor i b a * quatSign b := by
        simp [quatMulTensorOp, quatConj]
      rw [hop]
      calc
        quatSign a * quatMulTensor i b a * quatSign b =
            (∑ t, U t i * P t b * Q t a) * quatSign b := by
          rw [hpq]
          ring
        _ = _ := by
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro t _
          ring

/-- Once a root of the equivariant system is supplied, all five rank claims
follow, with no additional algebraic premises. -/
theorem real_quaternion_directSum_nonadditive_of_symEquations
    (U P Q : Fin 15 → Fin 4 → ℝ) (h : QuatSymEquations U P Q) :
    HasRankLe quatDirectSumTensor 15 ∧
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 ∧
    HasRankLe quatMulTensorOp 8 ∧ ¬ HasRankLe quatMulTensorOp 7 :=
  ⟨quatDirectSumTensor_hasRankLe_of_symEquations U P Q h,
    quatMulTensor_exact_rank_eight.1, quatMulTensor_exact_rank_eight.2,
    quatMulTensorOp_exact_rank_eight⟩

/-- The first diagonal block is exactly the left multiplication tensor. -/
theorem quatDirectSumTensor_left (i j k : Fin 4) :
    quatDirectSumTensor i (Fin.castAdd 4 j) (Fin.castAdd 4 k) =
      quatMulTensor i j k := by
  simp only [quatDirectSumTensor, Fin.addCases_left]

/-- The second diagonal block is exactly the opposite multiplication tensor. -/
theorem quatDirectSumTensor_right (i j k : Fin 4) :
    quatDirectSumTensor i (Fin.natAdd 4 j) (Fin.natAdd 4 k) =
      quatMulTensorOp i j k := by
  simp only [quatDirectSumTensor, Fin.addCases_right]

/-- The upper off-diagonal block vanishes entrywise. -/
theorem quatDirectSumTensor_upper (i j k : Fin 4) :
    quatDirectSumTensor i (Fin.castAdd 4 j) (Fin.natAdd 4 k) = 0 := by
  simp only [quatDirectSumTensor, Fin.addCases_left, Fin.addCases_right]

/-- The lower off-diagonal block vanishes entrywise. -/
theorem quatDirectSumTensor_lower (i j k : Fin 4) :
    quatDirectSumTensor i (Fin.natAdd 4 j) (Fin.castAdd 4 k) = 0 := by
  simp only [quatDirectSumTensor, Fin.addCases_left, Fin.addCases_right]

/-- Restricting to the first block preserves any bound for the block tensor. -/
theorem quatMulTensor_rank_of_directSum {r : ℕ}
    (h : HasRankLe quatDirectSumTensor r) : HasRankLe quatMulTensor r := by
  obtain ⟨u, v, w, hw⟩ := h
  refine ⟨fun t j => u t (Fin.castAdd 4 j),
    fun t j => v t (Fin.castAdd 4 j), w, ?_⟩
  intro i j k
  simpa only [quatDirectSumTensor_left] using
    hw i (Fin.castAdd 4 j) (Fin.castAdd 4 k)

/-- Restricting to the second block preserves any bound for the block tensor. -/
theorem quatMulTensorOp_rank_of_directSum {r : ℕ}
    (h : HasRankLe quatDirectSumTensor r) : HasRankLe quatMulTensorOp r := by
  obtain ⟨u, v, w, hw⟩ := h
  refine ⟨fun t j => u t (Fin.natAdd 4 j),
    fun t j => v t (Fin.natAdd 4 j), w, ?_⟩
  intro i j k
  simpa only [quatDirectSumTensor_right] using
    hw i (Fin.natAdd 4 j) (Fin.natAdd 4 k)

end OctonionTensorRank
