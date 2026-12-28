module

public import Maxrank444.Real.SingularPlaneTypeNComplete
public import Maxrank444.Real.SingularPlaneTypeNSquareZeroComplete
import Mathlib.Tactic

/-!
# Exact interfaces for the remaining type-(N) transport

The sealed square-zero bound concerns a fixed tensor. The sealed square-ell
bound instead chooses its border entries existentially. Transport must therefore
work for the chosen entries, rather than for just one prescribed pair.

This file records rank transport and the precise two-dimensional border span.
The assembly theorem below retains the unproved normalization hypothesis.
It does not assert the unconditional type-(N) plane theorem.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Apply row, column, and slice maps to a four-slice tensor. -/
public def typeNFinalImage (A B R : BorderMatrix4)
    (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  fun k ↦ A * (∑ l, R k l • T l) * B

/-- A certificate in the direction needed for transporting an upper bound.
Invertibility is unnecessary when an explicit image equality is available. -/
public def TypeNFinalTransport (T S : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ A B R : BorderMatrix4, T = typeNFinalImage A B R S

/-- Every explicit image certificate transports the same rank bound. -/
public theorem typeNFinalTransport_hasRankLe
    {T S : Tensor3 ℝ 4 4 4} {r : ℕ}
    (h : TypeNFinalTransport T S) (hS : HasRankLe S r) : HasRankLe T r := by
  obtain ⟨A, B, R, rfl⟩ := h
  exact hasRankLe_mul_right B (hasRankLe_mul_left A (hasRankLe_slice_map R hS))


/-- Two compression slices supply paired border entries. -/
public theorem squareBorder_paired_combination (u v : ℝ) :
    u • squareBorder 1 0 1 0 + v • squareBorder 0 1 0 1 =
      squareBorder u v u v := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [squareBorder]


/-- Arbitrary border entries lie in the compression span exactly when the
upper and lower entries agree in both coordinates. -/
public theorem squareBorder_compression_span_iff (u v p q : ℝ) :
    (∃ a b : ℝ, squareBorder u v p q =
      a • squareBorder 1 0 1 0 + b • squareBorder 0 1 0 1) ↔
      u = p ∧ v = q := by
  constructor
  · rintro ⟨a, b, h⟩
    rw [squareBorder_paired_combination] at h
    have h03 := congrArg (fun M : BorderMatrix4 ↦ M 0 3) h
    have h13 := congrArg (fun M : BorderMatrix4 ↦ M 1 3) h
    have h30 := congrArg (fun M : BorderMatrix4 ↦ M 3 0) h
    have h31 := congrArg (fun M : BorderMatrix4 ↦ M 3 1) h
    change u = a at h03
    change v = b at h13
    change p = a at h30
    change q = b at h31
    exact ⟨h03.trans h30.symm, h13.trans h31.symm⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨u, v, (squareBorder_paired_combination u v).symm⟩


/-- A one-sided correction cannot be supplied by the two compression slices. -/
public theorem squareBorder_one_sided_not_in_compression_span :
    ¬ ∃ a b : ℝ, squareBorder 1 0 0 0 =
      a • squareBorder 1 0 1 0 + b • squareBorder 0 1 0 1 := by
  rw [squareBorder_compression_span_iff]
  norm_num


/-- Changing the existential border entries changes precisely these four
matrix entries; no core or bottom-right coefficient changes. -/
public theorem typeNSquareEllMatrix_border_difference
    (C : Matrix (Fin 2) (Fin 2) ℝ) (ell : ℝ)
    (b U P U' P' : Fin 2 → ℝ) (k j m : ℝ) :
    typeNSquareEllMatrix C ell b U P k j m -
      typeNSquareEllMatrix C ell b U' P' k j m =
        squareBorder (U 0 - U' 0) (U 1 - U' 1)
          (P 0 - P' 0) (P 1 - P' 1) := by
  ext i t
  fin_cases i <;> fin_cases t <;> simp [typeNSquareEllMatrix, squareBorder]


/-- Exact criterion for changing endpoint borders using only compression
slices. Independent choices of `U` and `P` do not satisfy this automatically. -/
public theorem typeNSquareEllMatrix_border_difference_in_span_iff
    (C : Matrix (Fin 2) (Fin 2) ℝ) (ell : ℝ)
    (b U P U' P' : Fin 2 → ℝ) (k j m : ℝ) :
    (∃ a c : ℝ,
      typeNSquareEllMatrix C ell b U P k j m -
        typeNSquareEllMatrix C ell b U' P' k j m =
          a • squareBorder 1 0 1 0 + c • squareBorder 0 1 0 1) ↔
      U 0 - U' 0 = P 0 - P' 0 ∧ U 1 - U' 1 = P 1 - P' 1 := by
  rw [typeNSquareEllMatrix_border_difference, squareBorder_compression_span_iff]


/-- The concrete normalization certificate sufficient for the sealed bounds.

The second alternative deliberately quantifies over all border choices before
asking for transport: the square-ell theorem supplies its choices only after
`C,b,k,j,m` have been fixed. The certificate does not assert that such row,
column, and slice maps exist for arbitrary type-(N) parameters.
-/
public def TypeNFinalSquareCertificate (p : TypeNParams) : Prop :=
  (∃ a b c d k j m : Fin 2 → ℝ,
    k 0 * m 1 - k 1 * m 0 ≠ 0 ∧
    TypeNFinalTransport (typeNTensor p)
      (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m)) ∨
  (∃ C : Matrix (Fin 2) (Fin 2) ℝ,
    ∃ b : Fin 2 → Fin 2 → ℝ, ∃ k j m : Fin 2 → ℝ,
    C.det ≠ 0 ∧ ∀ U P : Fin 2 → Fin 2 → ℝ,
      TypeNFinalTransport (typeNTensor p)
        (typeNSquareEllTensor C b U P k j m))

/-- The fixed square-zero theorem transports directly, with its exact
independence hypothesis on the corner forms `k,m`. -/
public theorem typeNFinal_zero_of_transport (p : TypeNParams)
    (a b c d k j m : Fin 2 → ℝ)
    (hkm : k 0 * m 1 - k 1 * m 0 ≠ 0)
    (ht : TypeNFinalTransport (typeNTensor p)
      (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m)) :
    HasRankLe (typeNTensor p) 8 := by
  exact typeNFinalTransport_hasRankLe ht
    (typeN_square_d_eq_zero_hasRankLe_eight a b c d k j m hkm)


/-- A transport valid for the existentially chosen square-ell borders suffices.
The invertibility hypothesis here is on the constant Schur matrix. -/
public theorem typeNFinal_ell_of_transport (p : TypeNParams)
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hc : C.det ≠ 0)
    (b : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ)
    (ht : ∀ U P : Fin 2 → Fin 2 → ℝ,
      TypeNFinalTransport (typeNTensor p)
        (typeNSquareEllTensor C b U P k j m)) :
    HasRankLe (typeNTensor p) 8 := by
  obtain ⟨U, P, h⟩ := typeN_square_d_eq_ell_hasRankLe_eight C hc b k j m
  exact typeNFinalTransport_hasRankLe (ht U P) h


/-- Assembly of the two sealed bounds after a concrete normalization
certificate has been supplied. This theorem is conditional. -/
public theorem typeNFinal_hasRankLe_of_square_certificate (p : TypeNParams)
    (ht : TypeNFinalSquareCertificate p) : HasRankLe (typeNTensor p) 8 := by
  rcases ht with ⟨a, b, c, d, k, j, m, hkm, ht⟩ |
    ⟨C, b, k, j, m, hc, ht⟩
  · exact typeNFinal_zero_of_transport p a b c d k j m hkm ht
  · exact typeNFinal_ell_of_transport p C hc b k j m ht


/-- Final assembly with the remaining geometric input stated explicitly.

The common-square and dependent-corner hypotheses are already proved by the
sealed reduction. The additional input here is an actual tensor normalization
certificate with the quantifiers required by the sealed square bounds.

Proving this normalization input for all parameters would discharge the
unconditional theorem. Neither the common-square reduction nor the existential
square-ell bound supplies that input by itself.
-/
public theorem singularPlane_typeN_hasRankLe_eight_of_square_normalization
    (p : TypeNParams)
    (hnormalize : ∀ (ell : Fin 2 → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      ell ≠ 0 → C ≠ 0 →
      (∀ x y, typeNSchur (typeNCore p x y) =
        (x * ell 0 + y * ell 1)^2 • C) →
      ell 0 * p.f 2 - ell 1 * p.e 2 = 0 →
      TypeNFinalSquareCertificate p) :
    HasRankLe (typeNTensor p) 8 := by
  apply typeN_hasRankLe_eight_of_common_square_transport p
  intro ell C hl hC hH hd
  exact typeNFinal_hasRankLe_of_square_certificate p
    (hnormalize ell C hl hC hH hd)


end Maxrank444.Real
