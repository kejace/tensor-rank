module

public import Maxrank444.Real.SingularPlaneTypeNSquares
import Mathlib.Tactic

/-!
# Common-square zero-core certificates

The border-to-rank implication below requires a proved corrected-pencil bound.
The algebraic certificates in this file do not assert uniform existence of a
regular real-diagonalizable correction. That existence, including the analytic
root-separation steps of R49 §5.1, remains open in this module.

The public certificates cover the following algebraic parts of R49 §5:
* the identically zero `(2,2)` entry and the border-rank implication;
* rank-two factorizations for zero, image, row, and Schur-complement cases;
* the exceptional triple-root values, rank bound, and nonzero residual;
* the first-order value choice and the four-way scalar-value exhaustion.

In particular, `typeN_square_d_eq_zero_hasRankLe_eight` is not established here.
A determinant factorization and a rank bound at a proposed repeated root do
not alone provide the projective eigenframe required by the border theorem.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Adding a border changes precisely the four free entries. -/
public theorem typeNSquareZeroMatrix_add_border
    (a b c d ell U V k P Q j m u v p q : ℝ) :
    typeNSquareZeroMatrix a b c d ell U V k P Q j m + squareBorder u v p q =
      typeNSquareZeroMatrix a b c d ell (U + u) (V + v) k (P + p) (Q + q) j m := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [typeNSquareZeroMatrix, squareBorder]


/-- A corrected-pencil decomposition is sufficient for the original tensor. -/
public theorem typeN_square_zero_of_corrected_pencil
    (a b c d ell k j m U V P Q : Fin 2 → ℝ)
    (hp : HasRankLe
      (![typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) (ell 0)
          (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0),
         typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) (ell 1)
          (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1)] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe (typeNSquareZeroTensor a b c d ell 0 0 k 0 0 j m) 8 := by
  apply squareBorder_pencil_hasRankLe_eight
    (u := U) (v := V) (p := P) (q := Q)
  simpa only [typeNSquareZeroMatrix_add_border, Pi.zero_apply, zero_add] using hp


/-- The identically zero entry branch needs no independence assumption. -/
public theorem typeN_square_d_zero_hasRankLe_eight
    (a b c d k j m : Fin 2 → ℝ) (hd : d = 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  subst d
  exact typeN_square_zero_entry_hasRankLe_eight a b c ![0, 1] 0 0 k 0 0 j m


/-- At the fixed root in §5.2(ii), proportional bottom-left rows give
an explicit factorization through a two-dimensional space. -/
public theorem typeNSquareZeroMatrix_case_ii_rank
    (a b U V k m t : ℝ) :
    (typeNSquareZeroMatrix a b 0 0 0 U V k (t * a) (t * b) 0 m).rank ≤ 2 := by
  let L : Matrix (Fin 4) (Fin 2) ℝ := !![1, U; 0, V; 0, k; t, m]
  let R : Matrix (Fin 2) (Fin 4) ℝ := !![a, b, 0, 0; 0, 0, 0, 1]
  have he : typeNSquareZeroMatrix a b 0 0 0 U V k (t * a) (t * b) 0 m = L * R := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [L, R, typeNSquareZeroMatrix]
  rw [he]
  exact (Matrix.rank_mul_le_left L R).trans (by simpa using Matrix.rank_le_card_width L)


/-- The zero top-left block at the fixed root factors through two columns,
with arbitrary border entries and either value of `k,j`. -/
public theorem typeNSquareZeroMatrix_zero_block_rank
    (U V k P Q j m : ℝ) :
    (typeNSquareZeroMatrix 0 0 0 0 0 U V k P Q j m).rank ≤ 2 := by
  let L : Matrix (Fin 4) (Fin 2) ℝ := !![U, 0; V, 0; k, 0; 0, 1]
  let R : Matrix (Fin 2) (Fin 4) ℝ := !![0, 0, 0, 1; P, Q, j, m]
  have he : typeNSquareZeroMatrix 0 0 0 0 0 U V k P Q j m = L * R := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [L, R, typeNSquareZeroMatrix]
  rw [he]
  exact (Matrix.rank_mul_le_left L R).trans (by simpa using Matrix.rank_le_card_width L)


/-- A vanishing Schur complement, expressed without division, supplies the
rank-two certificate needed in the invertible-block branch of §5.2(iv). -/
public theorem typeNSquareZeroMatrix_schur_rank
    (a b c d U V x y : ℝ) :
    (typeNSquareZeroMatrix a b c d 0 U V 0
      (x * a + y * c) (x * b + y * d) 0 (x * U + y * V)).rank ≤ 2 := by
  let L : Matrix (Fin 4) (Fin 2) ℝ := !![1, 0; 0, 1; 0, 0; x, y]
  let R : Matrix (Fin 2) (Fin 4) ℝ := !![a, b, 0, U; c, d, 0, V]
  have he : typeNSquareZeroMatrix a b c d 0 U V 0
      (x * a + y * c) (x * b + y * d) 0 (x * U + y * V) = L * R := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [L, R, typeNSquareZeroMatrix]
  rw [he]
  exact (Matrix.rank_mul_le_left L R).trans (by simpa using Matrix.rank_le_card_width L)


/-- A rank-one block and a border column in its image give rank at most two,
without any invertibility or nonzero-coordinate hypotheses. -/
public theorem typeNSquareZeroMatrix_image_rank
    (x y p q s P Q m : ℝ) :
    (typeNSquareZeroMatrix (x * p) (x * q) (y * p) (y * q)
      0 (s * x) (s * y) 0 P Q 0 m).rank ≤ 2 := by
  let L : Matrix (Fin 4) (Fin 2) ℝ := !![x, 0; y, 0; 0, 0; 0, 1]
  let R : Matrix (Fin 2) (Fin 4) ℝ := !![p, q, 0, s; P, Q, 0, m]
  have he : typeNSquareZeroMatrix (x * p) (x * q) (y * p) (y * q)
      0 (s * x) (s * y) 0 P Q 0 m = L * R := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;>
      simp [L, R, typeNSquareZeroMatrix, mul_comm]
  rw [he]
  exact (Matrix.rank_mul_le_left L R).trans (by simpa using Matrix.rank_le_card_width L)


/-- The row-space version of the rank-one-block certificate follows by the
exact transpose exchange in the sealed API. -/
public theorem typeNSquareZeroMatrix_row_rank
    (x y p q s U V m : ℝ) :
    (typeNSquareZeroMatrix (x * p) (x * q) (y * p) (y * q)
      0 U V 0 (s * p) (s * q) 0 m).rank ≤ 2 := by
  rw [← Matrix.rank_transpose, typeNSquareZeroMatrix_transpose]
  simpa only [mul_comm] using typeNSquareZeroMatrix_image_rank p q x y s U V m


/-- The case-(iii) certificate uses the transpose of case (ii), and imposes
no assumptions on the names or independence of the binary forms. -/
public theorem typeNSquareZeroMatrix_case_iii_rank
    (a c P Q j m t : ℝ) :
    (typeNSquareZeroMatrix a 0 c 0 0 (t * a) (t * c) 0 P Q j m).rank ≤ 2 := by
  rw [← Matrix.rank_transpose, typeNSquareZeroMatrix_transpose]
  exact typeNSquareZeroMatrix_case_ii_rank a c P Q j m t


/-- The exceptional triple-root point has rank at most one, with every
zero row and column certified by its explicit outer product. -/
public theorem typeNSquareZeroMatrix_triple_rank
    (a U P m : ℝ) (ha : a ≠ 0) (hh : U * P = a * m) :
    (typeNSquareZeroMatrix a 0 0 0 0 U 0 0 P 0 0 m).rank ≤ 1 := by
  rw [typeNSquareZeroMatrix_triple_outer a U P m ha hh]
  exact Matrix.rank_vecMulVec_le _ _


/-- The exceptional triple-root values exist simultaneously with the
rank-one certificate and the nonzero residual, with no genericity assumption. -/
public theorem typeNSquareZero_exists_triple_certificate
    (a m δ κ η : ℝ) (ham : a * m ≠ 0) (hδ : δ ≠ 0) :
    ∃ U P : ℝ, U * P = a * m ∧ U ≠ κ * a ∧ P ≠ η * a ∧
      (typeNSquareZeroMatrix a 0 0 0 0 U 0 0 P 0 0 m).rank ≤ 1 ∧
      δ * (κ * P + η * U - κ * η * a - m) ≠ 0 := by
  obtain ⟨U, P, hh, hU, hP⟩ := typeNSquare_exists_triple_values a m κ η ham
  have ha : a ≠ 0 := (mul_ne_zero_iff.mp ham).1
  exact ⟨U, P, hh, hU, hP, typeNSquareZeroMatrix_triple_rank a U P m ha hh,
    typeNSquare_triple_residual_ne_zero a U P m δ κ η ha hδ hh hU hP⟩


/-- A real projective eigenframe for any corrected pencil closes the border
argument, including repeated eigenvalues and a root at infinity. -/
public theorem squareBorder_projective_realFrame_hasRankLe_eight
    (A B S : BorderMatrix4) (u v p q : Fin 2 → ℝ)
    (e : Fin 4 → ℝ) (α β γ δ : ℝ)
    (hcoord : α * δ - β * γ ≠ 0)
    (hG : (α • (A + squareBorder (u 0) (v 0) (p 0) (q 0)) +
      β • (B + squareBorder (u 1) (v 1) (p 1) (q 1))).det ≠ 0)
    (hS : S.det ≠ 0)
    (he : S⁻¹ * (α • (A + squareBorder (u 0) (v 0) (p 0) (q 0)) +
      β • (B + squareBorder (u 1) (v 1) (p 1) (q 1)))⁻¹ *
      (γ • (A + squareBorder (u 0) (v 0) (p 0) (q 0)) +
      δ • (B + squareBorder (u 1) (v 1) (p 1) (q 1))) * S = diagonal e) :
    HasRankLe (![A, B, squareBorder 1 0 1 0, squareBorder 0 1 0 1] :
      Tensor3 ℝ 4 4 4) 8 := by
  apply squareBorder_pencil_hasRankLe_eight A B u v p q
  exact projective_pencil_realDiag_hasRankLe_four _ _ S e α β γ δ hcoord hG hS he


/-- The coefficient conditions (15) are exactly the vanishing of the
first-order functional in all four free border values. -/
public theorem typeNSquareZero_first_order_vanish_iff (b c d k j : ℝ) :
    (∀ U V P Q : ℝ, k * (d * P - c * Q) + j * (d * U - b * V) = 0) ↔
      k * d = 0 ∧ k * c = 0 ∧ j * d = 0 ∧ j * b = 0 := by
  constructor
  · intro h
    exact ⟨by simpa using h 0 0 1 0,
      by simpa using h 0 0 0 1,
      by simpa using h 1 0 0 0,
      by simpa using h 0 1 0 0⟩
  · rintro ⟨hkd, hkc, hjd, hjb⟩ U V P Q
    linear_combination P * hkd - Q * hkc + U * hjd - V * hjb


/-- Vanishing of the first-order functional forces the constant term to
vanish as well; this justifies passing from §5.1 to §5.2. -/
public theorem typeNSquareZero_constant_vanish
    (a b c d k j : ℝ) (hkd : k * d = 0) (hkc : k * c = 0) :
    -j * k * (a * d - b * c) = 0 := by
  linear_combination -j * a * hkd + j * b * hkc


/-- A binary form vanishing at `σ=(1,0)` is a scalar multiple of `ell`.
Here forms are coefficient vectors, so `ell` is `![0,1]`. -/
public theorem typeNSquareZero_form_multiple (f : Fin 2 → ℝ) (hf : f 0 = 0) :
    f = (f 1) • (![0, 1] : Fin 2 → ℝ) := by
  ext i
  fin_cases i <;> simp [hf]


/-- Independence supplies both exclusions used in §5.2(iv), when `k`
vanishes at the fixed root. -/
public theorem typeNSquareZero_independent_at_fixed_root
    (k m : Fin 2 → ℝ) (hkm : k 0 * m 1 - k 1 * m 0 ≠ 0)
    (hk : k 0 = 0) : k 1 ≠ 0 ∧ m 0 ≠ 0 := by
  constructor
  · intro h
    apply hkm
    simp [hk, h]
  · intro h
    apply hkm
    simp [hk, h]


/-- The choice in §5.1b can be made with both scaled entries nonzero.
Four concrete evaluations suffice, avoiding an appeal to genericity. -/
public theorem typeNSquareZero_exists_first_order_values
    (b c d k j : ℝ)
    (hn : ¬ (k * d = 0 ∧ k * c = 0 ∧ j * d = 0 ∧ j * b = 0)) :
    ∃ U V P Q : ℝ, V * Q ≠ 0 ∧
      k * (d * P - c * Q) + j * (d * U - b * V) ≠ 0 := by
  by_contra! h
  apply hn
  have h₀ := h 0 1 0 1 (by norm_num)
  have hP := h 0 1 1 1 (by norm_num)
  have hU := h 1 1 0 1 (by norm_num)
  have hV := h 0 2 0 1 (by norm_num)
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hP - h₀
  · linear_combination hV - 2 * h₀
  · linear_combination hU - h₀
  · linear_combination h₀ - hV


/-- Audit #62's prescribed proportional row in case (ii), for `b₀ ≠ 0`.
The row is linear in the scale, as required for the limiting quadratic. -/
public theorem typeNSquareZeroMatrix_case_ii_b_ne_zero_rank
    (a b U V k Q m : ℝ) (hb : b ≠ 0) :
    (typeNSquareZeroMatrix a b 0 0 0 U V k ((a / b) * Q) Q 0 m).rank ≤ 2 := by
  have hP : (Q / b) * a = (a / b) * Q := by ring
  have hQ : (Q / b) * b = Q := div_mul_cancel₀ Q hb
  simpa only [hP, hQ] using typeNSquareZeroMatrix_case_ii_rank a b U V k m (Q / b)


/-- In the exceptional `b₀=0,a₀≠0` subcase of (ii), `Q₀=0`
ensures rank at most two for every value of `P₀`. -/
public theorem typeNSquareZeroMatrix_case_ii_b_zero_rank
    (a U V k P m : ℝ) (ha : a ≠ 0) :
    (typeNSquareZeroMatrix a 0 0 0 0 U V k P 0 0 m).rank ≤ 2 := by
  simpa only [div_mul_cancel₀ P ha, mul_zero] using
    typeNSquareZeroMatrix_case_ii_rank a 0 U V k m (P / a)


/-- The invertible-block Schur pairing gives the rank-two certificate in
scalar coordinates; no limiting argument is used for this implication. -/
public theorem typeNSquareZeroMatrix_invertible_block_rank
    (a b c d U V P Q m : ℝ) (hΔ : a * d - b * c ≠ 0)
    (hh : P * (d * U - b * V) + Q * (a * V - c * U) = (a * d - b * c) * m) :
    (typeNSquareZeroMatrix a b c d 0 U V 0 P Q 0 m).rank ≤ 2 := by
  let x := (d * P - c * Q) / (a * d - b * c)
  let y := (a * Q - b * P) / (a * d - b * c)
  have hP : x * a + y * c = P := by
    dsimp [x, y]
    simp only [div_eq_mul_inv]
    linear_combination P * (inv_mul_cancel₀ hΔ)
  have hQ : x * b + y * d = Q := by
    dsimp [x, y]
    simp only [div_eq_mul_inv]
    linear_combination Q * (inv_mul_cancel₀ hΔ)
  have hm : x * U + y * V = m := by
    dsimp [x, y]
    simp only [div_eq_mul_inv]
    linear_combination (a * d - b * c)⁻¹ * hh + m * (inv_mul_cancel₀ hΔ)
  simpa only [hP, hQ, hm] using typeNSquareZeroMatrix_schur_rank a b c d U V x y


/-- Conditions (15) split exhaustively into the four scalar-value branches
of §5.2. The vanishing block entries are consequences, rather than added
hypotheses for any of the branches. -/
public theorem typeNSquareZero_four_value_branches
    (b c d k j : ℝ)
    (hkd : k * d = 0) (hkc : k * c = 0)
    (hjd : j * d = 0) (hjb : j * b = 0) :
    (k ≠ 0 ∧ j ≠ 0 ∧ b = 0 ∧ c = 0 ∧ d = 0) ∨
    (k ≠ 0 ∧ j = 0 ∧ c = 0 ∧ d = 0) ∨
    (k = 0 ∧ j ≠ 0 ∧ b = 0 ∧ d = 0) ∨
    (k = 0 ∧ j = 0) := by
  by_cases hk : k = 0
  · by_cases hj : j = 0
    · exact Or.inr (Or.inr (Or.inr ⟨hk, hj⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨hk, hj,
        (mul_eq_zero.mp hjb).resolve_left hj, (mul_eq_zero.mp hjd).resolve_left hj⟩))
  · by_cases hj : j = 0
    · exact Or.inr (Or.inl ⟨hk, hj,
        (mul_eq_zero.mp hkc).resolve_left hk, (mul_eq_zero.mp hkd).resolve_left hk⟩)
    · exact Or.inl ⟨hk, hj, (mul_eq_zero.mp hjb).resolve_left hj,
        (mul_eq_zero.mp hkc).resolve_left hk, (mul_eq_zero.mp hkd).resolve_left hk⟩


/-- The proportionality constant for the nonzero `d` branches is nonzero.
This is the `δ ≠ 0` hypothesis used in the triple residual certificate. -/
public theorem typeNSquareZero_nonzero_form_multiple
    (d : Fin 2 → ℝ) (hd : d ≠ 0) (hd₀ : d 0 = 0) :
    ∃ δ : ℝ, δ ≠ 0 ∧ d = δ • (![0, 1] : Fin 2 → ℝ) := by
  refine ⟨d 1, ?_, typeNSquareZero_form_multiple d hd₀⟩
  intro h
  apply hd
  ext i
  fin_cases i <;> simp [hd₀, h]


end Maxrank444.Real
