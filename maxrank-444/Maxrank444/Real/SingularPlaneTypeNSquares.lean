module

public import Maxrank444.Real.DirectSumAbsorptionAndRank2PointRank8
public import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.Tactic

/-!
# Common-square normal forms: projective pencils and exact identities

The pencil basis change is required to be invertible. Diagonalizability is
expressed by an invertible real eigenframe, allowing repeated eigenvalues.

This file supplies the projective rank-four step, the determinant identities
for the two common-square normal forms, and the zero-corner branch.
The universal correction-existence assertions of R49 §§4–5 are not established
by these algebraic identities alone.

Outstanding mathematical obligations are the uniform real-root perturbation
constructions, their conversion to real eigenframes, and the remaining
semisimple double-root rank certificates. In particular no unconditional
correction-existence theorem for either common-square family is asserted here.
The border theorem takes a proved pencil-rank bound as its hypothesis; the
local determinant and Schur identities do not silently discharge that hypothesis.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- An invertible real eigenframe gives four generators for a regular pencil. -/
public theorem regular_pencil_eigenframe_hasRankLe_four
    (G M S : BorderMatrix4) (d : Fin 4 → ℝ)
    (hG : G.det ≠ 0) (hS : S.det ≠ 0)
    (hd : S⁻¹ * G⁻¹ * M * S = diagonal d) :
    HasRankLe (![G, M] : Tensor3 ℝ 4 4 2) 4 := by
  have hg : IsUnit G.det := isUnit_iff_ne_zero.mpr hG
  have hs : IsUnit S.det := isUnit_iff_ne_zero.mpr hS
  have hr := hasRankLe_mul_right S⁻¹ (hasRankLe_mul_left (G * S)
    (hasRankLe_of_diag (![fun _ : Fin 4 ↦ (1 : ℝ), d] : Fin 2 → Fin 4 → ℝ)))
  convert hr using 1
  funext k
  fin_cases k
  · simp [Matrix.mul_assoc, Matrix.mul_nonsing_inv S hs]
  · change M = G * S * diagonal d * S⁻¹
    rw [← hd]
    simp [Matrix.mul_assoc, Matrix.mul_nonsing_inv S hs,
      Matrix.mul_nonsing_inv_cancel_left S _ hs,
      Matrix.mul_nonsing_inv_cancel_left G _ hg]

/-- Projective regular-pencil bound, including eigenvalues at infinity.
The coefficient determinant is essential: the two chosen members must form
an invertible change of pencil coordinates. -/
public theorem projective_pencil_realDiag_hasRankLe_four
    (P Q S : BorderMatrix4) (d : Fin 4 → ℝ) (α β γ δ : ℝ)
    (hcoord : α * δ - β * γ ≠ 0)
    (hG : (α • P + β • Q).det ≠ 0) (hS : S.det ≠ 0)
    (hd : S⁻¹ * (α • P + β • Q)⁻¹ * (γ • P + δ • Q) * S = diagonal d) :
    HasRankLe (![P, Q] : Tensor3 ℝ 4 4 2) 4 := by
  have hr := regular_pencil_eigenframe_hasRankLe_four
    (α • P + β • Q) (γ • P + δ • Q) S d hG hS hd
  have hh := hasRankLe_slice_map
    (!![δ / (α * δ - β * γ), -β / (α * δ - β * γ);
       -γ / (α * δ - β * γ), α / (α * δ - β * γ)] :
      Matrix (Fin 2) (Fin 2) ℝ) hr
  convert hh using 1
  ext k i j
  simp only [Fin.sum_univ_two, Matrix.add_apply, Matrix.smul_apply]
  fin_cases k
  · change P i j = δ / (α * δ - β * γ) * (α * P i j + β * Q i j) +
      (-β) / (α * δ - β * γ) * (γ * P i j + δ * Q i j)
    simp only [div_eq_mul_inv]
    linear_combination -(P i j) * (inv_mul_cancel₀ hcoord)
  · change Q i j = (-γ) / (α * δ - β * γ) * (α * P i j + β * Q i j) +
      α / (α * δ - β * γ) * (γ * P i j + δ * Q i j)
    simp only [div_eq_mul_inv]
    linear_combination -(Q i j) * (inv_mul_cancel₀ hcoord)

/-- The block normal form (10) in R49 §4, evaluated at one pencil point. -/
public def typeNSquareEllMatrix (C : Matrix (Fin 2) (Fin 2) ℝ)
    (ell : ℝ) (b U P : Fin 2 → ℝ) (k j m : ℝ) : BorderMatrix4 :=
  !![ell * C 0 0, ell * C 0 1, b 0, U 0;
     ell * C 1 0, ell * C 1 1, b 1, U 1;
     0, 0, ell, k;
     P 0, P 1, j, m]

/-- Formula (11). No invertibility assumption is needed for this identity. -/
public theorem typeNSquareEllMatrix_det (C : Matrix (Fin 2) (Fin 2) ℝ)
    (ell : ℝ) (b U P : Fin 2 → ℝ) (k j m : ℝ) :
    (typeNSquareEllMatrix C ell b U P k j m).det =
      ell * (ell * (ell * m - k * j) * C.det +
        dotProduct P (C.adjugate *ᵥ (k • b - ell • U))) := by
  rw [Matrix.det_succ_row_zero]
  norm_num [typeNSquareEllMatrix, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove, Matrix.det_fin_two, Matrix.adjugate_fin_two,
    Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  ring

/-- The scalar normal form (12) of R49 §5. -/
public def typeNSquareZeroMatrix (a b c d ell U V k P Q j m : ℝ) : BorderMatrix4 :=
  !![a, b, ell, U; c, d, 0, V; ell, 0, 0, k; P, Q, j, m]

/-- Formula (13), with total bottom-left border entries `P,Q`. -/
public theorem typeNSquareZeroMatrix_det (a b c d ell U V k P Q j m : ℝ) :
    (typeNSquareZeroMatrix a b c d ell U V k P Q j m).det =
      ell ^ 2 * V * Q + ell * (k * (d * P - c * Q) + j * (d * U - b * V)) -
        j * k * (a * d - b * c) - d * ell ^ 2 * m := by
  rw [Matrix.det_succ_row_zero]
  norm_num [typeNSquareZeroMatrix, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- Constant permutation moving the middle two coordinates to the last two. -/
private def squareCornerPermutation : BorderMatrix4 :=
  !![1, 0, 0, 0; 0, 0, 0, 1; 0, 1, 0, 0; 0, 0, 1, 0]

private theorem squareCornerPermutation_left_inverse :
    squareCornerPermutation.transpose * squareCornerPermutation = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [squareCornerPermutation, Matrix.mul_apply, Fin.sum_univ_four]

/-- A common zero corner on the middle two coordinates closes by the sealed
zero-corner theorem, after a constant permutation of rows and columns. -/
public theorem middle_zeroCorner_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), (i = 1 ∨ i = 2) → (j = 1 ∨ j = 2) → T k i j = 0) :
    HasRankLe T 8 := by
  let L := squareCornerPermutation
  let U : Tensor3 ℝ 4 4 4 := fun k ↦ L * T k * L.transpose
  have hu : HasRankLe U 8 := by
    apply zeroCorner_444_hasRankLe_eight
    intro k i j hi hj
    have h11 := hz k 1 1 (Or.inl rfl) (Or.inl rfl)
    have h12 := hz k 1 2 (Or.inl rfl) (Or.inr rfl)
    have h21 := hz k 2 1 (Or.inr rfl) (Or.inl rfl)
    have h22 := hz k 2 2 (Or.inr rfl) (Or.inr rfl)
    simp only [U, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four]
    fin_cases i <;> fin_cases j <;> simp_all [L, squareCornerPermutation]
  have hr := hasRankLe_mul_right L (hasRankLe_mul_left L.transpose hu)
  convert hr using 1
  funext k
  change T k = L.transpose * (L * T k * L.transpose) * L
  simp only [← Matrix.mul_assoc, show L.transpose * L = 1 from
    squareCornerPermutation_left_inverse, Matrix.one_mul]
  rw [Matrix.mul_assoc, squareCornerPermutation_left_inverse, Matrix.mul_one]

/-- The four-dimensional correction space `F` in R49 §1. -/
public def squareBorder (u v p q : ℝ) : BorderMatrix4 :=
  !![0, 0, 0, u; 0, 0, 0, v; 0, 0, 0, 0; p, q, 0, 0]

/-- Left factors of `E₁₄,E₂₄,E₄₁,E₄₂`. -/
public def squareBorderLeft : Fin 4 → BorderVector4 :=
  ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 0, 1], ![0, 0, 0, 1]]

/-- Right factors of the same four fixed matrix units. -/
public def squareBorderRight : Fin 4 → BorderVector4 :=
  ![![0, 0, 0, 1], ![0, 0, 0, 1], ![1, 0, 0, 0], ![0, 1, 0, 0]]

/-- All allowed border corrections lie in one fixed span of four outer products. -/
public theorem squareBorder_mem_span (u v p q : ℝ) :
    squareBorder u v p q ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i))) := by
  apply (Submodule.mem_span_range_iff_exists_fun ℝ).mpr
  refine ⟨![u, v, p, q], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [squareBorder, squareBorderLeft, squareBorderRight, Fin.sum_univ_four,
      vecMulVec, Matrix.sum_apply]

/-- Formula (3) specialized to the four fixed border units. The hypothesis
is an actual tensor decomposition bound for the corrected pencil. -/
public theorem squareBorder_pencil_hasRankLe_eight (A B : BorderMatrix4)
    (u v p q : Fin 2 → ℝ)
    (hp : HasRankLe (![A + squareBorder (u 0) (v 0) (p 0) (q 0),
      B + squareBorder (u 1) (v 1) (p 1) (q 1)] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe (![A, B, squareBorder 1 0 1 0, squareBorder 0 1 0 1] :
      Tensor3 ℝ 4 4 4) 8 := by
  exact border_principle_hasRankLe (s := 4)
    (![A, B, squareBorder 1 0 1 0, squareBorder 0 1 0 1] : Tensor3 ℝ 4 4 4)
    squareBorderLeft squareBorderRight _ _
    (squareBorder_mem_span 1 0 1 0) (squareBorder_mem_span 0 1 0 1)
    (squareBorder_mem_span (u 0) (v 0) (p 0) (q 0))
    (squareBorder_mem_span (u 1) (v 1) (p 1) (q 1)) hp

/-- Four-slice tensor for (12). Binary forms are represented by their two
coefficients, so the first two matrices are their evaluations at the coordinate
vectors. The last two matrices are `M₁,M₂` of R49 (2). -/
public def typeNSquareZeroTensor (a b c d ell U V k P Q j m : Fin 2 → ℝ) :
    Tensor3 ℝ 4 4 4 :=
  ![typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) (ell 0) (U 0) (V 0)
      (k 0) (P 0) (Q 0) (j 0) (m 0),
    typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) (ell 1) (U 1) (V 1)
      (k 1) (P 1) (Q 1) (j 1) (m 1),
    squareBorder 1 0 1 0, squareBorder 0 1 0 1]

/-- R49 §5, the identically-zero `(2,2)` entry branch, with arbitrary borders.
This conclusion needs neither regularity nor independence of the forms. -/
public theorem typeN_square_zero_entry_hasRankLe_eight
    (a b c ell U V k P Q j m : Fin 2 → ℝ) :
    HasRankLe (typeNSquareZeroTensor a b c 0 ell U V k P Q j m) 8 := by
  apply middle_zeroCorner_hasRankLe_eight
  intro t i j hi hj
  rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;>
    fin_cases t <;> simp [typeNSquareZeroTensor, typeNSquareZeroMatrix, squareBorder]

/-- Formula (16): the exact double-factor identity in §5.2(ii). -/
public theorem typeNSquareZeroMatrix_det_case_ii
    (a b ell U V k P Q m γ δ η : ℝ) :
    (typeNSquareZeroMatrix a b (γ * ell) (δ * ell) ell U V k P Q (η * ell) m).det =
      ell ^ 2 * (V * Q + k * (δ * P - γ * Q) + η * (δ * ell * U - b * V) -
        η * k * (a * δ - b * γ) - δ * ell * m) := by
  rw [typeNSquareZeroMatrix_det]
  ring

/-- Formula (17): the exact double-factor identity in §5.2(iv). -/
public theorem typeNSquareZeroMatrix_det_case_iv
    (a b c d ell U V P Q m κ η : ℝ) :
    (typeNSquareZeroMatrix a b c d ell U V (κ * ell) P Q (η * ell) m).det =
      ell ^ 2 * (V * Q + κ * (d * P - c * Q) + η * (d * U - b * V) -
        κ * η * (a * d - b * c) - d * m) := by
  rw [typeNSquareZeroMatrix_det]
  ring

/-- The triple-factor identity preceding (19), with arbitrary extensions of
`a,U,P,m` and arbitrary constants `v,q`; no specialization of `v,q` is used. -/
public theorem typeNSquareZeroMatrix_det_triple
    (a ell U P m β γ δ κ η v q : ℝ) :
    (typeNSquareZeroMatrix a (β * ell) (γ * ell) (δ * ell) ell U (v * ell)
      (κ * ell) P (q * ell) (η * ell) m).det =
      ell ^ 3 * (ell * (v - κ * γ) * (q - η * β) +
        δ * (κ * P + η * U - κ * η * a - m)) := by
  rw [typeNSquareZeroMatrix_det_case_iv]
  ring

/-- Formula (19): the triple-root residual at `σ`, using precisely the
hyperbola condition `U₀P₀=a₀m₀`. -/
public theorem typeNSquare_triple_residual (a U P m δ κ η : ℝ)
    (ha : a ≠ 0) (hh : U * P = a * m) :
    δ * (κ * P + η * U - κ * η * a - m) =
      -(δ / a) * (P - η * a) * (U - κ * a) := by
  apply (mul_left_cancel₀ ha)
  field_simp
  linear_combination δ * hh

/-- Audit #62's Schur correction uses exactly the row `eᵀ=(1,0)`.
Writing `z=B₀⁻¹a`, the skew row annihilates `z`, and the correction makes
the full pairing equal `m₀` while preserving the second row coordinate. -/
public theorem typeNSquare_schur_correction (z : Fin 2 → ℝ) (s δ₁ δ₂ m : ℝ)
    (hn : s * δ₁ * z 0 ≠ 0) :
    dotProduct ((s * δ₂) • ![-z 1, z 0] +
      (m / (s * δ₁ * z 0)) • (![1, 0] : Fin 2 → ℝ)) ((s * δ₁) • z) = m := by
  simp only [dotProduct, Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply,
    smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one]
  linear_combination div_mul_cancel₀ m hn

/-- The §4 branch `b(σ)=0`: its prescribed correction has an exact square
factor. Here `b=ell b₁` and `U=k b₁+s δ₁ a`. -/
public theorem typeNSquareEllMatrix_det_b_multiple
    (C : Matrix (Fin 2) (Fin 2) ℝ) (ell k j m s δ₁ δ₂ : ℝ)
    (b₁ a w : Fin 2 → ℝ) :
    (typeNSquareEllMatrix C ell (ell • b₁) (k • b₁ + (s * δ₁) • a)
      ((s * δ₂) • w) k j m).det =
      ell ^ 2 * ((ell * m - k * j) * C.det -
        s ^ 2 * δ₁ * δ₂ * dotProduct w (C.adjugate *ᵥ a)) := by
  rw [typeNSquareEllMatrix_det]
  simp [Matrix.det_fin_two, Matrix.adjugate_fin_two, Matrix.mulVec,
    dotProduct, Fin.sum_univ_two]
  ring

/-- The §4 branch `k(σ)=0`: `U=κ b+s δ₁ b₀` produces an exact square
factor without any assumption on the value of the other entries. -/
public theorem typeNSquareEllMatrix_det_k_multiple
    (C : Matrix (Fin 2) (Fin 2) ℝ) (ell κ j m s δ₁ δ₂ : ℝ)
    (b b₀ w : Fin 2 → ℝ) :
    (typeNSquareEllMatrix C ell b (κ • b + (s * δ₁) • b₀)
      ((s * δ₂) • w) (κ * ell) j m).det =
      ell ^ 2 * ((ell * m - κ * ell * j) * C.det -
        s ^ 2 * δ₁ * δ₂ * dotProduct w (C.adjugate *ᵥ b₀)) := by
  rw [typeNSquareEllMatrix_det]
  simp [Matrix.det_fin_two, Matrix.adjugate_fin_two, Matrix.mulVec,
    dotProduct, Fin.sum_univ_two]
  ring

/-- The hyperbola in (18) has a point avoiding both forbidden coordinates.
This is a finite exclusion argument over the infinite field of real numbers. -/
public theorem typeNSquare_exists_triple_values (a m κ η : ℝ) (ham : a * m ≠ 0) :
    ∃ U P : ℝ, U * P = a * m ∧ U ≠ κ * a ∧ P ≠ η * a := by
  obtain ⟨u, hu⟩ := Infinite.exists_notMem_finset ({0, κ * a, a * m / (η * a)} : Finset ℝ)
  have hu0 : u ≠ 0 := by
    intro h
    exact hu (by simp [h])
  have huκ : u ≠ κ * a := by
    intro h
    exact hu (by simp [h])
  have hup : u * (a * m / u) = a * m := by
    field_simp
  refine ⟨u, a * m / u, hup, huκ, ?_⟩
  intro hp
  rw [hp] at hup
  by_cases hη : η * a = 0
  · rw [hη, mul_zero] at hup
    exact ham hup.symm
  · have he : u = a * m / (η * a) := (eq_div_iff hη).mpr hup
    exact hu (by simp [he])

/-- The residual in (19) is nonzero under precisely the exclusions in (18). -/
public theorem typeNSquare_triple_residual_ne_zero (a U P m δ κ η : ℝ)
    (ha : a ≠ 0) (hδ : δ ≠ 0) (hh : U * P = a * m)
    (hU : U ≠ κ * a) (hP : P ≠ η * a) :
    δ * (κ * P + η * U - κ * η * a - m) ≠ 0 := by
  rw [typeNSquare_triple_residual a U P m δ κ η ha hh]
  exact mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr (div_ne_zero hδ ha))
    (sub_ne_zero.mpr hP)) (sub_ne_zero.mpr hU)

/-- At the exceptional triple-root point the hyperbola condition gives an
explicit rank-one factorization, including every zero row and column. -/
public theorem typeNSquareZeroMatrix_triple_outer (a U P m : ℝ)
    (ha : a ≠ 0) (hh : U * P = a * m) :
    typeNSquareZeroMatrix a 0 0 0 0 U 0 0 P 0 0 m =
      vecMulVec (![a, 0, 0, P] : BorderVector4) ![1, 0, 0, U / a] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeNSquareZeroMatrix, vecMulVec]
  all_goals field_simp [ha]
  nlinarith only [hh]

/-- The exact transpose exchange used to reduce §5.2(iii) to §5.2(ii). -/
public theorem typeNSquareZeroMatrix_transpose (a b c d ell U V k P Q j m : ℝ) :
    (typeNSquareZeroMatrix a b c d ell U V k P Q j m).transpose =
      typeNSquareZeroMatrix a c b d ell P Q j U V k m := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [typeNSquareZeroMatrix]

/-- The exact scaled cubic in the first branch of §4. Its value at the fixed
square-root point has a term linear in `s`, in addition to the quadratic
leading term away from that point. -/
public theorem typeNSquareEllMatrix_det_scaled
    (C : Matrix (Fin 2) (Fin 2) ℝ) (ell k j m s δ₁ δ₂ : ℝ)
    (b a w : Fin 2 → ℝ) :
    (typeNSquareEllMatrix C ell b ((s * δ₁) • a) ((s * δ₂) • w) k j m).det =
      ell * (ell * (ell * m - k * j) * C.det +
        s * δ₂ * k * dotProduct w (C.adjugate *ᵥ b) -
        s ^ 2 * δ₁ * δ₂ * ell * dotProduct w (C.adjugate *ᵥ a)) := by
  rw [typeNSquareEllMatrix_det]
  simp [Matrix.det_fin_two, Matrix.adjugate_fin_two, Matrix.mulVec,
    dotProduct, Fin.sum_univ_two]
  ring_nf
  simp

/-- At `ell=0,b=0`, the §4 matrix factors through a two-dimensional space.
This is the rank bound used at the proposed semisimple double root. -/
public theorem typeNSquareEllMatrix_rank_at_b_zero
    (C : Matrix (Fin 2) (Fin 2) ℝ) (U P : Fin 2 → ℝ) (k j m : ℝ) :
    (typeNSquareEllMatrix C 0 0 U P k j m).rank ≤ 2 := by
  let A : Matrix (Fin 4) (Fin 2) ℝ := !![U 0, 0; U 1, 0; k, 0; 0, 1]
  let B : Matrix (Fin 2) (Fin 4) ℝ := !![0, 0, 0, 1; P 0, P 1, j, m]
  have he : typeNSquareEllMatrix C 0 0 U P k j m = A * B := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [A, B, typeNSquareEllMatrix]
  rw [he]
  exact (Matrix.rank_mul_le_left A B).trans (by simpa using Matrix.rank_le_card_width A)


end Maxrank444.Real
