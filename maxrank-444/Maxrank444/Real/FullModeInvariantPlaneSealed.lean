module

public import Maxrank444.Real.AtkinsonLloydPlaneClosureRank8
import Mathlib.Tactic

/-!
# Checked normalized alternating-border closure

This module proves the determinant factorization and Type I closure of the
normalized alternating-border family, with an arbitrary fourth slice.
It also identifies the normalized compression family with Type N.
The passage from an arbitrary singular three-space to these coordinates
is a separate obligation; no universal classification is asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Alternating borders after the two diagonal slice shifts. -/
public def sealedAlternatingPlane
    (a b p q r s c d e f g h t y z : ℝ) : BorderMatrix4 :=
  !![t + a*y, a*z, p*y + q*z, z;
     b*y, t + b*z, r*y + s*z, -y;
     c*y + d*z, e*y + f*z, t + g*y + h*z, 0;
     y, z, 0, 0]

/-- The first quadratic factor. -/
public def sealedAlternatingP (p q r s y z : ℝ) : ℝ :=
  p*y^2 + (r+q)*y*z + s*z^2

/-- The second quadratic factor. -/
public def sealedAlternatingQ (c d e f y z : ℝ) : ℝ :=
  e*y^2 + (f-c)*y*z - d*z^2

/-- Exact factorization, valid for every value of the base parameter. -/
public theorem sealedAlternatingPlane_det
    (a b p q r s c d e f g h t y z : ℝ) :
    (sealedAlternatingPlane a b p q r s c d e f g h t y z).det =
      sealedAlternatingP p q r s y z * sealedAlternatingQ c d e f y z := by
  simp [sealedAlternatingPlane, sealedAlternatingP, sealedAlternatingQ,
    Matrix.det_succ_row_zero, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]
  ring

/-- A homogeneous quadratic is zero precisely when its coefficients vanish. -/
public theorem sealedQuadratic_zero_iff (u v w : ℝ) :
    (∀ y z : ℝ, u*y^2 + v*y*z + w*z^2 = 0) ↔
      u = 0 ∧ v = 0 ∧ w = 0 := by
  constructor
  · intro hz
    have h0 := hz 1 0
    have h1 := hz 0 1
    have h2 := hz 1 1
    norm_num at h0 h1 h2
    exact ⟨h0, by linarith, h1⟩
  · rintro ⟨rfl, rfl, rfl⟩
    simp

/-- Cancellation is performed in the polynomial ring, including at zero. -/
public theorem sealedQuadratic_product_zero
    (u v w U V W : ℝ)
    (hz : ∀ y z : ℝ,
      (u*y^2 + v*y*z + w*z^2) * (U*y^2 + V*y*z + W*z^2) = 0) :
    (u = 0 ∧ v = 0 ∧ w = 0) ∨ (U = 0 ∧ V = 0 ∧ W = 0) := by
  open Polynomial in
    have hp : (C u + C v * X + C w * X^2 : ℝ[X]) *
        (C U + C V * X + C W * X^2) = 0 := by
      apply Polynomial.funext
      intro z
      simpa using hz 1 z
  rcases mul_eq_zero.mp hp with hp | hp
  · left
    exact ⟨by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 0) hp,
      by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 1) hp,
      by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 2) hp⟩
  · right
    exact ⟨by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 0) hp,
      by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 1) hp,
      by simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 2) hp⟩

/-- Every singular member of the normalized family has one zero factor. -/
public theorem sealedAlternatingPlane_factor_alternative
    (a b p q r s c d e f g h : ℝ)
    (hz : ∀ t y z : ℝ,
      (sealedAlternatingPlane a b p q r s c d e f g h t y z).det = 0) :
    (p = 0 ∧ r + q = 0 ∧ s = 0) ∨
      (e = 0 ∧ f - c = 0 ∧ -d = 0) := by
  apply sealedQuadratic_product_zero
  intro y z
  simpa only [sealedAlternatingPlane_det, sealedAlternatingP,
    sealedAlternatingQ, neg_mul, sub_eq_add_neg] using hz 0 y z

/-- Inverse of the row reduction in the zero second-factor branch. -/
public def sealedAlternatingLeft (a b c : ℝ) : BorderMatrix4 :=
  !![0, -1, a, 0; 1, 0, b, 0; 0, 0, c, 1; 0, 0, 1, 0]

/-- Swap the final two column directions. -/
public def sealedAlternatingRight : BorderMatrix4 :=
  !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0]

/-- The free column of the resulting Type I family. -/
public def sealedAlternatingBeta (p q r s g h : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![s, -r, 0; -q, p, 0; 0, 0, 0; h, -g, -1]

public theorem sealedAlternatingLeft_det (a b c : ℝ) :
    (sealedAlternatingLeft a b c).det = -1 := by
  simp [sealedAlternatingLeft, Matrix.det_succ_row_zero,
    Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]

public theorem sealedAlternatingRight_det : sealedAlternatingRight.det = -1 := by
  norm_num [sealedAlternatingRight, Matrix.det_succ_row_zero,
    Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]

/-- Entrywise Type I identity in the zero second-factor branch. -/
public theorem sealedAlternatingPlane_typeI
    (a b p q r s c g h t y z : ℝ) :
    sealedAlternatingPlane a b p q r s c 0 0 c g h t y z =
      sealedAlternatingLeft a b c *
        typeISlice psiStd (sealedAlternatingBeta p q r s g h) ![z, -y, -t] *
          sealedAlternatingRight := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sealedAlternatingPlane, sealedAlternatingLeft, sealedAlternatingRight,
      sealedAlternatingBeta, typeISlice, psiStd, crossMat, Matrix.mul_apply,
      Matrix.mulVec, dotProduct, Matrix.vecHead, Matrix.vecTail, Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

/-- The second-factor branch closes for arbitrary parameter vectors and G. -/
public theorem sealedAlternatingPlane_Q_hasRankLe_eight
    (a b p q r s c g h : ℝ) (t y z : Fin 3 → ℝ) (G : BorderMatrix4) :
    HasRankLe (![sealedAlternatingPlane a b p q r s c 0 0 c g h (t 0) (y 0) (z 0),
      sealedAlternatingPlane a b p q r s c 0 0 c g h (t 1) (y 1) (z 1),
      sealedAlternatingPlane a b p q r s c 0 0 c g h (t 2) (y 2) (z 2), G] :
        Tensor3 ℝ 4 4 4) 8 := by
  simp only [sealedAlternatingPlane_typeI]
  exact singularPlane_typeI_linear_hasRankLe_eight
    (sealedAlternatingLeft a b c) sealedAlternatingRight
    (by rw [sealedAlternatingLeft_det]; norm_num)
    (by rw [sealedAlternatingRight_det]; norm_num)
    psiStd (sealedAlternatingBeta p q r s g h) (fun k ↦ ![z k, -y k, -t k]) G

/-- Column sign correction used after transposition. -/
public def sealedAlternatingSign : BorderMatrix4 :=
  diagonal ![1, 1, 1, -1]

public theorem sealedAlternatingSign_sq :
    sealedAlternatingSign * sealedAlternatingSign = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [sealedAlternatingSign, Matrix.mul_apply, Fin.sum_univ_four]

/-- Transposition converts the first-factor branch to the second-factor branch.
The base parameter also changes; it remains an arbitrary ternary form. -/
public theorem sealedAlternatingPlane_transpose_P
    (a b r c d e f g h t y z : ℝ) :
    (sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h t y z).transpose =
      sealedAlternatingPlane (-b) a d (-c) f (-e) (-r) 0 0 (-r)
        (h-b) (a-g) (t+a*y+b*z) z (-y) * sealedAlternatingSign := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sealedAlternatingPlane, sealedAlternatingSign, Matrix.mul_apply,
      Fin.sum_univ_four] <;> ring

/-- The first-factor branch also closes with an arbitrary fourth slice. -/
public theorem sealedAlternatingPlane_P_hasRankLe_eight
    (a b r c d e f g h : ℝ) (t y z : Fin 3 → ℝ) (G : BorderMatrix4) :
    HasRankLe (![sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h (t 0) (y 0) (z 0),
      sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h (t 1) (y 1) (z 1),
      sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h (t 2) (y 2) (z 2), G] :
        Tensor3 ℝ 4 4 4) 8 := by
  have hb := sealedAlternatingPlane_Q_hasRankLe_eight
    (-b) a d (-c) f (-e) (-r) (h-b) (a-g)
    (fun k ↦ t k + a*y k + b*z k) z (fun k ↦ -y k)
    (G.transpose * sealedAlternatingSign)
  have ht := hasRankLe_mul_right sealedAlternatingSign hb
  have he : (fun k ↦
      (![sealedAlternatingPlane (-b) a d (-c) f (-e) (-r) 0 0 (-r)
          (h-b) (a-g) (t 0+a*y 0+b*z 0) (z 0) (-y 0),
        sealedAlternatingPlane (-b) a d (-c) f (-e) (-r) 0 0 (-r)
          (h-b) (a-g) (t 1+a*y 1+b*z 1) (z 1) (-y 1),
        sealedAlternatingPlane (-b) a d (-c) f (-e) (-r) 0 0 (-r)
          (h-b) (a-g) (t 2+a*y 2+b*z 2) (z 2) (-y 2),
        G.transpose * sealedAlternatingSign] : Tensor3 ℝ 4 4 4) k *
          sealedAlternatingSign) =
      (fun k ↦ (![sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h
          (t 0) (y 0) (z 0),
        sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h (t 1) (y 1) (z 1),
        sealedAlternatingPlane a b 0 (-r) r 0 c d e f g h (t 2) (y 2) (z 2), G] :
          Tensor3 ℝ 4 4 4) k |>.transpose) := by
    funext k
    fin_cases k
    · exact (sealedAlternatingPlane_transpose_P ..).symm
    · exact (sealedAlternatingPlane_transpose_P ..).symm
    · exact (sealedAlternatingPlane_transpose_P ..).symm
    · simp [Matrix.mul_assoc, sealedAlternatingSign_sq]
  rw [he] at ht
  simpa using hasRankLe_transpose ht

/-- Complete normalized alternating-border closure, including both factors. -/
public theorem sealedAlternatingPlane_hasRankLe_eight
    (a b p q r s c d e f g h : ℝ)
    (hz : ∀ t y z : ℝ,
      (sealedAlternatingPlane a b p q r s c d e f g h t y z).det = 0)
    (t y z : Fin 3 → ℝ) (G : BorderMatrix4) :
    HasRankLe (![sealedAlternatingPlane a b p q r s c d e f g h (t 0) (y 0) (z 0),
      sealedAlternatingPlane a b p q r s c d e f g h (t 1) (y 1) (z 1),
      sealedAlternatingPlane a b p q r s c d e f g h (t 2) (y 2) (z 2), G] :
        Tensor3 ℝ 4 4 4) 8 := by
  rcases sealedAlternatingPlane_factor_alternative a b p q r s c d e f g h hz with
    ⟨hp, hq, hs⟩ | ⟨he, hf, hd⟩
  · have hq' : q = -r := by linarith
    subst p; subst q; subst s
    exact sealedAlternatingPlane_P_hasRankLe_eight a b r c d e f g h t y z G
  · have hf' : f = c := by linarith
    have hd' : d = 0 := by linarith
    subst e; subst f; subst d
    exact sealedAlternatingPlane_Q_hasRankLe_eight a b p q r s c g h t y z G

/-- Read the eight free ternary forms from a normalized compression tensor. -/
public def sealedCompressionParams (T : Tensor3 ℝ 4 4 4) : TypeNParams where
  a k := T k.castSucc 0 2
  b k := T k.castSucc 0 3
  c k := T k.castSucc 1 2
  d k := T k.castSucc 1 3
  e k := T k.castSucc 2 2
  f k := T k.castSucc 2 3
  g k := T k.castSucc 3 2
  h k := T k.castSucc 3 3

set_option maxHeartbeats 1200000 in
/-- After border normalization, compression is literally Type N. -/
public theorem sealedCompression_eq_typeN
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (h0 : ∀ k : Fin 3, T k.castSucc 3 0 = if k = 0 then 1 else 0)
    (h1 : ∀ k : Fin 3, T k.castSucc 3 1 = if k = 1 then 1 else 0)
    (hG : T 3 = 1) : T = typeNTensor (sealedCompressionParams T) := by
  have hform (u : Fin 3 → ℝ) (k : Fin 3) :
      typeNForm u (Pi.single k 1) = u k := by
    simp [typeNForm, Pi.single_apply]
  have hslice (k : Fin 3) :
      T k.castSucc = typeNMatrix (sealedCompressionParams T) (Pi.single k 1) 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [typeNMatrix, hform, sealedCompressionParams, hz, h0, h1,
        Pi.single_apply, eq_comm]
  funext k
  fin_cases k
  · exact hslice 0
  · exact hslice 1
  · exact hslice 2
  · exact hG

/-- The normalized compression certificate lands in the existing constructor. -/
public theorem sealedCompression_rank8Form
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (h0 : ∀ k : Fin 3, T k.castSucc 3 0 = if k = 0 then 1 else 0)
    (h1 : ∀ k : Fin 3, T k.castSucc 3 1 = if k = 1 then 1 else 0)
    (hG : T 3 = 1) : SingularPlaneRank8Form T := by
  apply SingularPlaneRank8Form.typeN (sealedCompressionParams T)
  refine ⟨1, 1, 1, ?_⟩
  calc
    T = typeNTensor (sealedCompressionParams T) :=
      sealedCompression_eq_typeN T hz h0 h1 hG
    _ = typeNFinalImage 1 1 1 (typeNTensor (sealedCompressionParams T)) := by
      ext k i j
      simp [typeNFinalImage, Matrix.one_apply, ite_smul]

/-- In particular this coordinate compression has rank at most eight. -/
public theorem sealedCompression_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (h0 : ∀ k : Fin 3, T k.castSucc 3 0 = if k = 0 then 1 else 0)
    (h1 : ∀ k : Fin 3, T k.castSucc 3 1 = if k = 1 then 1 else 0)
    (hG : T 3 = 1) : HasRankLe T 8 := by
  exact singularPlane_rank8Form_hasRankLe_eight T
    (sealedCompression_rank8Form T hz h0 h1 hG)

/-- Exchange the two pairs of column coordinates. -/
public def sealedHalfSwap : BorderMatrix4 :=
  !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]

public theorem sealedHalfSwap_sq : sealedHalfSwap * sealedHalfSwap = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [sealedHalfSwap, Matrix.mul_apply, Fin.sum_univ_four]

/-- The incidence branch L contained in W has a zero-corner certificate
once the common basis and identity fourth slice have been chosen. -/
public theorem sealedIncidentCompression_rank8Form
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, 2 ≤ i.val → j.val < 2 →
      T k.castSucc i j = 0)
    (hG : T 3 = 1) : SingularPlaneRank8Form T := by
  have hall (k : Fin 4) (i j : Fin 4) (hi : 2 ≤ i.val) (hj : j.val < 2) :
      T k i j = 0 := by
    by_cases hk : k.val < 3
    · exact hz ⟨k.val, hk⟩ i j hi hj
    · have hk3 : k = 3 := by apply Fin.ext; simp; omega
      subst k
      rw [hG]
      fin_cases i <;> fin_cases j <;> simp_all
  let S : Tensor3 ℝ 4 4 4 := fun k ↦ T k * sealedHalfSwap
  apply SingularPlaneRank8Form.zeroCorner S
  · intro k i j hi hj
    fin_cases j
    · norm_num at hj
    · norm_num at hj
    · simpa [S, sealedHalfSwap, Matrix.mul_apply, Fin.sum_univ_four] using
        hall k i 0 hi (by decide)
    · simpa [S, sealedHalfSwap, Matrix.mul_apply, Fin.sum_univ_four] using
        hall k i 1 hi (by decide)
  · refine ⟨1, sealedHalfSwap, 1, ?_⟩
    ext k i j
    simp [typeNFinalImage, Matrix.one_apply, ite_smul, S, Matrix.mul_assoc,
      sealedHalfSwap_sq]

/-- Rank closure for the same incidence coordinates. -/
public theorem sealedIncidentCompression_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, 2 ≤ i.val → j.val < 2 →
      T k.castSucc i j = 0)
    (hG : T 3 = 1) : HasRankLe T 8 := by
  exact singularPlane_rank8Form_hasRankLe_eight T
    (sealedIncidentCompression_rank8Form T hz hG)

/-- The two nonzero row-border entries in complementary compression coordinates. -/
public def sealedCompressionBorder (T : Tensor3 ℝ 4 4 4) :
    Matrix (Fin 3) (Fin 2) ℝ :=
  fun k ↦ ![T k.castSucc 3 0, T k.castSucc 3 1]

/-- A dependent row border gives a literal common-kernel constructor. -/
public theorem sealedDependentCompression_rank8Form
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (hr : (sealedCompressionBorder T).rank ≤ 1) : SingularPlaneRank8Form T := by
  obtain ⟨a, b, hn, hab⟩ := twoColumn_rankOne_relation _ hr
  have hv : (![a, b, 0, 0] : Fin 4 → ℝ) ≠ 0 := by
    intro he
    rcases hn with ha | hb
    · exact ha (congrFun he 0)
    · exact hb (congrFun he 1)
  apply SingularPlaneRank8Form.commonKernel ![a, b, 0, 0] hv
  intro k
  ext i
  fin_cases i
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, hz]
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, hz]
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, hz]
  · simpa [sealedCompressionBorder, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, mul_comm] using hab k

/-- This dependent-border branch imposes no condition on the fourth slice. -/
public theorem sealedDependentCompression_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (hr : (sealedCompressionBorder T).rank ≤ 1) : HasRankLe T 8 := by
  exact singularPlane_rank8Form_hasRankLe_eight T
    (sealedDependentCompression_rank8Form T hz hr)

/-- Closed normalized forms in either auxiliary mode also suffice. -/
public theorem sealedNormalizedModes_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hs : SingularPlaneRank8Form T ∨ SingularPlaneRank8Form (mode2 T) ∨
      SingularPlaneRank8Form (mode3 T)) : HasRankLe T 8 := by
  exact full_mode_invariant_rank8Form_hasRankLe_eight T hs

end Maxrank444.Real
