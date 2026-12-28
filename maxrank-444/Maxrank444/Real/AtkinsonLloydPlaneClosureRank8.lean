module

public import Maxrank444.Real.SingularPlaneRank3Classification
import Mathlib.Tactic

/-!
# Explicit compression certificates

The dependent-border branches and the eight-term exceptional compression
certificate are proved here. General compression normalization and the
unconditional singular-plane bound are not asserted.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The vector in the final two column directions. -/
public def zeroBlockVector (a b : ℝ) : Fin 4 → ℝ := ![0, 0, a, b]

public theorem zeroBlockVector_ne_zero (a b : ℝ) (hn : a ≠ 0 ∨ b ≠ 0) :
    zeroBlockVector a b ≠ 0 := by
  intro h
  rcases hn with ha | hb
  · exact ha (congrFun h 2)
  · exact hb (congrFun h 3)

/-- A dependent last-two-column row pencil gives a common right kernel
of the first three frontal slices. -/
public theorem threeByTwo_zeroBlock_of_row_relation_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (a b : ℝ) (hn : a ≠ 0 ∨ b ≠ 0)
    (hr : ∀ k : Fin 3, a * T k.castSucc 0 2 + b * T k.castSucc 0 3 = 0) :
    HasRankLe T 8 := by
  apply singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel
  left
  refine ⟨zeroBlockVector a b, zeroBlockVector_ne_zero a b hn, ?_⟩
  intro k
  ext i
  by_cases hi : i = 0
  · subst i
    simpa [zeroBlockVector, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      mul_comm] using hr k
  · have hip : 1 ≤ i.val := by omega
    simp [zeroBlockVector, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      hz k i hip 2 (by decide), hz k i hip 3 (by decide)]

/-- If the lower part of the fourth slice has a dependent pair of last
columns, contraction along that relation has one-dimensional image in
all four slices. -/
public theorem threeByTwo_zeroBlock_of_fourth_relation_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (a b : ℝ) (hn : a ≠ 0 ∨ b ≠ 0)
    (hr : ∀ i : Fin 4, 1 ≤ i.val → a * T 3 i 2 + b * T 3 i 3 = 0) :
    HasRankLe T 8 := by
  apply compression_image_line_hasRankLe_eight T (zeroBlockVector a b)
    (zeroBlockVector_ne_zero a b hn) ![1, 0, 0, 0]
  intro s
  refine ⟨a * T s 0 2 + b * T s 0 3, ?_⟩
  ext i
  by_cases hi : i = 0
  · subst i
    simp [zeroBlockVector, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
  · have hip : 1 ≤ i.val := by omega
    have he : (![1, 0, 0, 0] : Fin 4 → ℝ) i = 0 := by
      fin_cases i <;> simp_all
    simp only [Pi.smul_apply, smul_eq_mul, he, mul_zero]
    by_cases hs : s.val < 3
    · have h2 := hz ⟨s.val, hs⟩ i hip 2 (by decide)
      have h3 := hz ⟨s.val, hs⟩ i hip 3 (by decide)
      change T s i 2 = 0 at h2
      change T s i 3 = 0 at h3
      simp [zeroBlockVector, Matrix.mulVec, dotProduct, Fin.sum_univ_four, h2, h3]
    · have hs3 : s = 3 := by apply Fin.ext; simp; omega
      subst s
      simpa [zeroBlockVector, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        mul_comm] using hr i hip

/-- Exceptional compression family with an arbitrary final-column
correction in the second column. -/
public def zeroBlockExceptionalTensor (g : Fin 4 → ℝ) : Tensor3 ℝ 4 4 4 :=
  ![!![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0],
    !![0, 0, 1, 0; 0, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 0],
    !![0, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0; 0, 1, 0, 0],
    !![0, g 0, 0, 0; 1, g 1, 0, 0; 0, g 2, 1, 0; 0, g 3, 0, 1]]

/-- Left factors of the eight displayed rank-one matrices. -/
public def zeroBlockExceptionalLeft (g : Fin 4 → ℝ) : Fin 8 → Fin 4 → ℝ :=
  ![![1, 1, 0, 0], ![1, 0, 1, 0], ![1, 0, 0, 1], ![1, 0, 0, 0],
    ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], g]

/-- Right factors of the eight displayed rank-one matrices. -/
public def zeroBlockExceptionalRight : Fin 8 → Fin 4 → ℝ :=
  ![![1, 1, 0, 0], ![0, 1, 1, 0], ![0, 1, 0, 1], ![0, 1, 0, 0],
    ![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], ![0, 1, 0, 0]]

/-- Slice coefficients, including the three required subtractions. -/
public def zeroBlockExceptionalWeights : Fin 8 → Fin 4 → ℝ :=
  ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![-1, -1, -1, 0],
    ![-1, 0, 0, 1], ![0, -1, 0, 1], ![0, 0, -1, 1], ![0, 0, 0, 1]]

/-- Kernel-checked eight-term decomposition of the exceptional family. -/
public theorem zeroBlockExceptionalTensor_hasRankLe_eight (g : Fin 4 → ℝ) :
    HasRankLe (zeroBlockExceptionalTensor g) 8 := by
  refine ⟨zeroBlockExceptionalLeft g, zeroBlockExceptionalRight,
    zeroBlockExceptionalWeights, ?_⟩
  intro k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [zeroBlockExceptionalTensor, zeroBlockExceptionalLeft,
      zeroBlockExceptionalRight, zeroBlockExceptionalWeights, Fin.sum_univ_succ]

/-- A rank-at-most-one matrix with two columns has a nonzero relation
between those columns. This includes the zero matrix. -/
public theorem twoColumn_rankOne_relation (M : Matrix (Fin 3) (Fin 2) ℝ)
    (hM : M.rank ≤ 1) :
    ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ i, a * M i 0 + b * M i 1 = 0 := by
  obtain ⟨u, v, hv⟩ := exists_outerProduct_of_matrix_rank_le_one M hM
  by_cases h0 : v 0 = 0
  · refine ⟨1, 0, Or.inl one_ne_zero, ?_⟩
    intro i
    simp [hv, h0]
  · refine ⟨v 1, -v 0, Or.inr (neg_ne_zero.mpr h0), ?_⟩
    intro i
    simp only [hv, Matrix.of_apply]
    ring

/-- Matrix of the row-zero entries of the last two columns in the plane. -/
public def zeroBlockRowPencil (T : Tensor3 ℝ 4 4 4) :
    Matrix (Fin 3) (Fin 2) ℝ :=
  fun k ↦ ![T k.castSucc 0 2, T k.castSucc 0 3]

/-- Lower last-two-column block of the fourth slice. -/
public def zeroBlockFourthBorder (T : Tensor3 ℝ 4 4 4) :
    Matrix (Fin 3) (Fin 2) ℝ :=
  fun i ↦ ![T 3 i.succ 2, T 3 i.succ 3]

/-- Step (a) of the compression argument, stated in matrix-rank language. -/
public theorem threeByTwo_zeroBlock_of_row_rank_le_one
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hr : (zeroBlockRowPencil T).rank ≤ 1) : HasRankLe T 8 := by
  obtain ⟨a, b, hn, he⟩ := twoColumn_rankOne_relation _ hr
  exact threeByTwo_zeroBlock_of_row_relation_hasRankLe_eight T hz a b hn he

/-- The dependent-column alternative in step (c) also closes directly. -/
public theorem threeByTwo_zeroBlock_of_fourth_rank_le_one
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hr : (zeroBlockFourthBorder T).rank ≤ 1) : HasRankLe T 8 := by
  obtain ⟨a, b, hn, he⟩ := twoColumn_rankOne_relation _ hr
  apply threeByTwo_zeroBlock_of_fourth_relation_hasRankLe_eight T hz a b hn
  intro i hi
  fin_cases i
  · norm_num at hi
  · exact he 0
  · exact he 1
  · exact he 2

/-- Any unresolved compression must have both displayed two-column
matrices of full column rank. -/
public theorem threeByTwo_zeroBlock_counterexample_border_ranks
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hn : ¬ HasRankLe T 8) :
    (zeroBlockRowPencil T).rank = 2 ∧ (zeroBlockFourthBorder T).rank = 2 := by
  have ha : ¬ (zeroBlockRowPencil T).rank ≤ 1 := by
    intro hr
    exact hn (threeByTwo_zeroBlock_of_row_rank_le_one T hz hr)
  have hb : ¬ (zeroBlockFourthBorder T).rank ≤ 1 := by
    intro hr
    exact hn (threeByTwo_zeroBlock_of_fourth_rank_le_one T hz hr)
  have hua := Matrix.rank_le_card_width (zeroBlockRowPencil T)
  have hub := Matrix.rank_le_card_width (zeroBlockFourthBorder T)
  simp only [Fintype.card_fin] at hua hub
  omega

/-- Vanishing two-by-two minors construct an explicit column relation. -/
public theorem twoColumn_minors_zero_relation (M : Matrix (Fin 3) (Fin 2) ℝ)
    (hm : ∀ i j, M i 0 * M j 1 - M i 1 * M j 0 = 0) :
    ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ i, a * M i 0 + b * M i 1 = 0 := by
  by_cases h0 : ∀ i, M i 0 = 0
  · refine ⟨1, 0, Or.inl one_ne_zero, ?_⟩
    intro i
    simp [h0]
  · push Not at h0
    obtain ⟨i, hi⟩ := h0
    refine ⟨-M i 1, M i 0, Or.inr hi, ?_⟩
    intro j
    linear_combination hm i j

/-- A minor-only version of the row-pencil shortcut. -/
public theorem threeByTwo_zeroBlock_of_row_minors
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hm : ∀ k l : Fin 3,
      T k.castSucc 0 2 * T l.castSucc 0 3 -
        T k.castSucc 0 3 * T l.castSucc 0 2 = 0) : HasRankLe T 8 := by
  obtain ⟨a, b, hn, he⟩ := twoColumn_minors_zero_relation (zeroBlockRowPencil T) hm
  exact threeByTwo_zeroBlock_of_row_relation_hasRankLe_eight T hz a b hn he

/-- A minor-only version of the fourth-slice shortcut. -/
public theorem threeByTwo_zeroBlock_of_fourth_minors
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hm : ∀ i j : Fin 3,
      T 3 i.succ 2 * T 3 j.succ 3 - T 3 i.succ 3 * T 3 j.succ 2 = 0) :
    HasRankLe T 8 := by
  obtain ⟨a, b, hn, he⟩ := twoColumn_minors_zero_relation (zeroBlockFourthBorder T) hm
  apply threeByTwo_zeroBlock_of_fourth_relation_hasRankLe_eight T hz a b hn
  intro i hi
  fin_cases i
  · norm_num at hi
  · exact he 0
  · exact he 1
  · exact he 2

/-- Both normalizations in the remaining compression branch have actual
nonzero pivot minors, rather than only an abstract independence assertion. -/
public theorem threeByTwo_zeroBlock_counterexample_pivots
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i : Fin 4, 1 ≤ i.val →
      ∀ j : Fin 4, 2 ≤ j.val → T k.castSucc i j = 0)
    (hn : ¬ HasRankLe T 8) :
    (∃ k l : Fin 3, T k.castSucc 0 2 * T l.castSucc 0 3 -
      T k.castSucc 0 3 * T l.castSucc 0 2 ≠ 0) ∧
    (∃ i j : Fin 3, T 3 i.succ 2 * T 3 j.succ 3 -
      T 3 i.succ 3 * T 3 j.succ 2 ≠ 0) := by
  constructor
  · by_contra hm
    push Not at hm
    exact hn (threeByTwo_zeroBlock_of_row_minors T hz hm)
  · by_contra hm
    push Not at hm
    exact hn (threeByTwo_zeroBlock_of_fourth_minors T hz hm)

/-- The exceptional certificate has exactly the required compression
support on the singular plane; the fourth slice remains unrestricted there. -/
public theorem zeroBlockExceptionalTensor_zeroBlock (g : Fin 4 → ℝ)
    (k : Fin 3) (i : Fin 4) (hi : 1 ≤ i.val) (j : Fin 4) (hj : 2 ≤ j.val) :
    zeroBlockExceptionalTensor g k.castSucc i j = 0 := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [zeroBlockExceptionalTensor] at *

/-- The two two-column matrices coincide in the exceptional family. -/
public theorem zeroBlockExceptionalTensor_borders (g : Fin 4 → ℝ) :
    zeroBlockRowPencil (zeroBlockExceptionalTensor g) =
      (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ) ∧
    zeroBlockFourthBorder (zeroBlockExceptionalTensor g) =
      (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ) := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> rfl

/-- Their full column rank verifies that the explicit certificate is a
case beyond either dependent-border shortcut. -/
public theorem zeroBlockExceptionalTensor_border_ranks (g : Fin 4 → ℝ) :
    (zeroBlockRowPencil (zeroBlockExceptionalTensor g)).rank = 2 ∧
      (zeroBlockFourthBorder (zeroBlockExceptionalTensor g)).rank = 2 := by
  obtain ⟨ha, hb⟩ := zeroBlockExceptionalTensor_borders g
  rw [ha, hb]
  suffices hr : (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ).rank = 2 from
    ⟨hr, hr⟩
  have hu := Matrix.rank_le_card_width (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ)
  have hl := Matrix.rank_submatrix_le
    (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ) ![1, 2] id
  have he : (!![0, 0; 1, 0; 0, 1] : Matrix (Fin 3) (Fin 2) ℝ).submatrix ![1, 2] id = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  rw [he, Matrix.rank_one] at hl
  simp only [Fintype.card_fin] at hu hl
  omega

/-- Every frontal combination in the exceptional plane has rank at most
two, so its certificate also covers a genuine upper-rank-two plane. -/
public theorem zeroBlockExceptionalTensor_upperRankTwo (g : Fin 4 → ℝ)
    (x y z : ℝ) :
    (x • zeroBlockExceptionalTensor g 0 + y • zeroBlockExceptionalTensor g 1 +
      z • zeroBlockExceptionalTensor g 2).rank ≤ 2 := by
  let L : Matrix (Fin 4) (Fin 2) ℝ := !![1, 0; 0, x; 0, y; 0, z]
  let R : Matrix (Fin 2) (Fin 4) ℝ := !![x, 0, y, z; 0, 1, 0, 0]
  have he : x • zeroBlockExceptionalTensor g 0 + y • zeroBlockExceptionalTensor g 1 +
      z • zeroBlockExceptionalTensor g 2 = L * R := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [zeroBlockExceptionalTensor, L, R, Matrix.mul_apply, Fin.sum_univ_two]
  rw [he]
  exact (Matrix.rank_mul_le_left L R).trans (Matrix.rank_le_width L)

/-- The exceptional plane satisfies the frontal singular-plane interface. -/
public theorem zeroBlockExceptionalTensor_singularPlane (g : Fin 4 → ℝ) :
    HasFrontalSingularPlane (zeroBlockExceptionalTensor g) := by
  intro x y z
  by_contra hn
  have he := Matrix.rank_of_det_ne_zero hn
  have hb := zeroBlockExceptionalTensor_upperRankTwo g x y z
  simp only [Fintype.card_fin] at he
  omega

end Maxrank444.Real
