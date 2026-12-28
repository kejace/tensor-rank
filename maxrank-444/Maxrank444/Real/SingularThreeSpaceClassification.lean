module

public import Maxrank444.Closure.BorderNormalization
import Mathlib.Tactic

/-!
# Checked rank-three border reductions

This module proves the coefficient identities available after a rank-three
normalization and records an obstruction to the proposed classification proof.
It does not assert `singular_threeSpace_rankThree_classification` or
`singular_threeSpace_hasRankLe_eight_of_typeN`.

The quadratic border identity allows an alternating pairing with two
independent column borders and two independent row borders. Consequently the
proportional-border case split is incomplete. The explicit singular plane
below exhibits this phenomenon even with the distinguished slice already
equal to `diag(1,1,1,0)`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

namespace SingularThreeSpace

/-- Cubic coefficient extraction for a singular pencil through the base. -/
theorem corner_zero (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ t : ℝ, (B + t • singularSliceRankThree).det = 0) : B 3 3 = 0 := by
  have hd := border_det_third_difference B
  have h0 : B.det = 0 := by simpa using h 0
  have h1 : (B + singularSliceRankThree).det = 0 := by simpa using h 1
  rw [h 3, h 2, h1, h0] at hd
  linarith

/-- Quadratic coefficient extraction gives a pairing, not proportionality. -/
theorem pairing_zero (B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ t : ℝ, (B + t • singularSliceRankThree).det = 0) :
    B 3 0 * B 0 3 + B 3 1 * B 1 3 + B 3 2 * B 2 3 = 0 := by
  have hd := border_det_second_difference B (corner_zero B h)
  have h0 : B.det = 0 := by simpa using h 0
  have h1 : (B + singularSliceRankThree).det = 0 := by simpa using h 1
  have hn : (B - singularSliceRankThree).det = 0 := by
    simpa only [neg_one_smul, sub_eq_add_neg] using h (-1)
  rw [h1, hn, h0] at hd
  linarith

/-- First generator with a nonzero column border and a nonzero row border. -/
def alternatingBorderB : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0; 0, 1, 0, 0]

/-- Second generator, with independent borders and the opposite pairing. -/
def alternatingBorderC : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, 0; 0, 0, 0, 1; 0, 0, 0, 0; -1, 0, 0, 0]

/-- Explicit coordinates for the counterexample plane. -/
def alternatingBorderPlane (t x y : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![t, 0, 0, x; 0, t, 0, y; 0, 0, t, 0; -y, x, 0, 0]

/-- The displayed family really is a linear plane through the normalized base. -/
theorem alternatingBorderPlane_eq (t x y : ℝ) :
    alternatingBorderPlane t x y =
      t • (singularSliceRankThree : Matrix (Fin 4) (Fin 4) ℝ) +
        x • alternatingBorderB + y • alternatingBorderC := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [alternatingBorderPlane, alternatingBorderB, alternatingBorderC,
      singularSliceRankThree]

/-- Singularity holds identically, including all higher determinant coefficients. -/
theorem alternatingBorderPlane_det (t x y : ℝ) :
    (alternatingBorderPlane t x y).det = 0 := by
  rw [Matrix.det_succ_row_zero]
  norm_num [alternatingBorderPlane, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- The top three entries of the last column. -/
def columnBorder (B : Matrix (Fin 4) (Fin 4) ℝ) : Fin 3 → ℝ :=
  fun i ↦ B i.castSucc 3

/-- The first three entries of the last row. -/
def rowBorder (B : Matrix (Fin 4) (Fin 4) ℝ) : Fin 3 → ℝ :=
  fun i ↦ B 3 i.castSucc

/-- Both column borders are independent, in the explicit scalar-relation sense. -/
theorem alternatingBorder_columns_independent (a b : ℝ)
    (h : a • columnBorder alternatingBorderB +
      b • columnBorder alternatingBorderC = 0) : a = 0 ∧ b = 0 := by
  exact ⟨by simpa [columnBorder, alternatingBorderB, alternatingBorderC]
      using congrFun h 0,
    by simpa [columnBorder, alternatingBorderB, alternatingBorderC]
      using congrFun h 1⟩

/-- Both row borders are independent as well. -/
theorem alternatingBorder_rows_independent (a b : ℝ)
    (h : a • rowBorder alternatingBorderB +
      b • rowBorder alternatingBorderC = 0) : a = 0 ∧ b = 0 := by
  constructor
  · simpa [rowBorder, alternatingBorderB, alternatingBorderC] using congrFun h 1
  · have hb : -b = 0 := by
      simpa [rowBorder, alternatingBorderB, alternatingBorderC] using congrFun h 0
    linarith

/-- The normalized base in this example has exactly rank three. -/
theorem alternatingBorder_base_rank :
    (singularSliceRankThree : Matrix (Fin 4) (Fin 4) ℝ).rank = 3 := by
  have he : (singularSliceRankThree : Matrix (Fin 4) (Fin 4) ℝ) =
      Matrix.diagonal ![1, 1, 1, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  rw [he, Matrix.rank_diagonal]
  norm_num [Fintype.card_subtype, Fin.sum_univ_four]
  have hs : (Finset.univ.filter fun x : Fin 4 ↦
      ¬ (![1, 1, 1, 0] : Fin 4 → ℝ) x = 0) =
      ({0, 1, 2} : Finset (Fin 4)) := by
    ext i
    fin_cases i <;> norm_num
  rw [hs]
  decide

/-- The displayed plane has three independent coefficient directions. -/
theorem alternatingBorderPlane_parameters (t x y : ℝ)
    (h : alternatingBorderPlane t x y = 0) : t = 0 ∧ x = 0 ∧ y = 0 := by
  exact ⟨by simpa [alternatingBorderPlane] using congrFun (congrFun h 0) 0,
    by simpa [alternatingBorderPlane] using congrFun (congrFun h 0) 3,
    by simpa [alternatingBorderPlane] using congrFun (congrFun h 1) 3⟩

/-- A singular rank-three plane need not have proportional column or row borders.
This disproves the proposed consequence of the quadratic coefficient identity;
it does not disprove the desired singular-plane rank bound. -/
theorem alternatingBorder_proportionality_counterexample :
    ∃ A B C : Matrix (Fin 4) (Fin 4) ℝ,
      A.rank = 3 ∧
      (∀ t x y : ℝ, (t • A + x • B + y • C).det = 0) ∧
      (¬ ∃ a : ℝ, columnBorder C = a • columnBorder B) ∧
      (¬ ∃ a : ℝ, rowBorder C = a • rowBorder B) := by
  refine ⟨singularSliceRankThree, alternatingBorderB, alternatingBorderC,
    alternatingBorder_base_rank, ?_, ?_, ?_⟩
  · intro t x y
    rw [← alternatingBorderPlane_eq]
    exact alternatingBorderPlane_det t x y
  · rintro ⟨a, ha⟩
    have hh := congrFun ha 1
    norm_num [columnBorder, alternatingBorderB, alternatingBorderC] at hh
  · rintro ⟨a, ha⟩
    have hh := congrFun ha 0
    norm_num [rowBorder, alternatingBorderB, alternatingBorderC] at hh


end SingularThreeSpace
end Maxrank444.Real
