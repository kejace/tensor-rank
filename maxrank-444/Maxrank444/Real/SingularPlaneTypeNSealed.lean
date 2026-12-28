module

public import Maxrank444.Real.SingularPlaneTypeNFinal
import Mathlib.Tactic

/-!
# Interfaces for the remaining type-(N) normalization

This module records the correction-space transport needed in R49 §§4–5.
It does not establish the unconditional type-(N) bound.

The distinction between the four-dimensional correction space and the
two-dimensional compression span matters: independent changes in the first
two rows and columns preserve the former but can change the latter.
Consequently an upper bound for the tensor with its two prescribed compression
slices is not itself a certificate for every transformed compression pair.
The border principle below instead accepts arbitrary compression slices in
the correction space, provided a corrected rank-four pencil is available.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- R49 (3) with arbitrary final slices in the four-dimensional correction
space. This is the interface needed after independent row and column changes. -/
public theorem typeN_sealed_border_space_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (u v p q : Fin 2 → ℝ)
    (h₂ : T 2 ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i))))
    (h₃ : T 3 ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i))))
    (hp : HasRankLe
      (![T 0 + squareBorder (u 0) (v 0) (p 0) (q 0),
         T 1 + squareBorder (u 1) (v 1) (p 1) (q 1)] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe T 8 := by
  exact border_principle_hasRankLe T squareBorderLeft squareBorderRight _ _ h₂ h₃
    (squareBorder_mem_span (u 0) (v 0) (p 0) (q 0))
    (squareBorder_mem_span (u 1) (v 1) (p 1) (q 1)) hp


/-- A concrete invertible change in the first two rows. -/
public def typeNSealedRowScale : BorderMatrix4 :=
  diagonal ![2, 1, 1, 1]

public theorem typeN_sealed_row_scale_det : typeNSealedRowScale.det = 2 := by
  norm_num [typeNSealedRowScale, Matrix.det_diagonal, Fin.prod_univ_four]


/-- This row change preserves the four-dimensional correction space. -/
public theorem typeN_sealed_row_scale_border (u v p q : ℝ) :
    typeNSealedRowScale * squareBorder u v p q = squareBorder (2 * u) v p q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [typeNSealedRowScale, squareBorder, Matrix.mul_apply, Fin.sum_univ_four]


/-- Preserving the correction space does not preserve the prescribed pair
of compression slices, even for an invertible diagonal row operation. -/
public theorem typeN_sealed_row_scale_not_in_compression_span :
    ¬ ∃ a b : ℝ,
      typeNSealedRowScale * squareBorder 1 0 1 0 =
        a • squareBorder 1 0 1 0 + b • squareBorder 0 1 0 1 := by
  norm_num [typeN_sealed_row_scale_border, squareBorder_compression_span_iff]


/-- Vanishing of an outer product forces one of its two vectors to vanish.
This is the coefficient comparison in R49 §4 before optional transposition. -/
public theorem typeN_sealed_outer_zero (b c : Fin 2 → ℝ)
    (h : ∀ i j, b i * c j = 0) : b = 0 ∨ c = 0 := by
  exact Classical.byCases (fun hb : b = 0 ↦ Or.inl hb)
    (fun hb ↦ Or.inr ((Function.ne_iff.mp hb).elim fun i hi ↦
      funext fun j ↦ (mul_eq_zero.mp (h i j)).resolve_left hi))


end Maxrank444.Real




