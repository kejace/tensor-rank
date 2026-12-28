module

public import Maxrank444.Real.LeafRTransportSealed

/-!
# Elementary algebra for full-cokernel transport

The diagonal boost below treats signed diagonal graph parameters. It does
not require a positivity convention for singular values. The last section
records the canonical rank-two skew net and the orientation constraint on
special-linear congruences.

This file supplies algebraic steps, not the full-cokernel field: arbitrary
definite-net and rank-two-net congruence, and the subsequent ovaloid geometry,
remain separate obligations.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open AxisOvaloid
open scoped BigOperators

/-- A diagonal graph in the left/right quaternion splitting. -/
def diagonalSkewGraph (s w : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  quatL (fun i => s i * w i) + quatR w

/-- The right-quaternion coefficients after a diagonal congruence. -/
def boostWeights (a b c d : ℝ) (s : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![a * b * (1 + s 0), a * c * (1 + s 1), a * d * (1 + s 2)]

/-- Entrywise algebra for all three boosts simultaneously. -/
public theorem diagonalSkewGraph_congruence
    (a b c d : ℝ) (s w : Fin 3 → ℝ)
    (h₁ : a * b * (1 + s 0) = c * d * (1 - s 0))
    (h₂ : a * c * (1 + s 1) = b * d * (1 - s 1))
    (h₃ : a * d * (1 + s 2) = b * c * (1 - s 2)) :
    (Matrix.diagonal ![a, b, c, d])ᵀ * diagonalSkewGraph s w *
      Matrix.diagonal ![a, b, c, d] =
      quatR (fun i => boostWeights a b c d s i * w i) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [diagonalSkewGraph, boostWeights, quatL, quatR, leftQuat,
      rightQuat, quaternionRi, quaternionRj, quaternionRk,
      Matrix.mul_apply, Fin.sum_univ_four] <;>
    nlinarith [congrArg (fun t : ℝ => t * w 0) h₁,
      congrArg (fun t : ℝ => t * w 1) h₂,
      congrArg (fun t : ℝ => t * w 2) h₃]

/-- The positive scalar associated to a signed graph coordinate. -/
def skewBoostRatio (s : ℝ) : ℝ := Real.sqrt ((1 - s) / (1 + s))

public theorem skewBoostRatio_pos (s : ℝ) (hlo : -1 < s) (hhi : s < 1) :
    0 < skewBoostRatio s := by
  exact Real.sqrt_pos.mpr (div_pos (by linarith) (by linarith))

/-- The square identity used to cancel the left-quaternion part. -/
public theorem skewBoostRatio_sq (s : ℝ) (hlo : -1 < s) (hhi : s < 1) :
    skewBoostRatio s ^ 2 * (1 + s) = 1 - s := by
  have hden : 0 < 1 + s := by linarith
  have hnum : 0 < 1 - s := by linarith
  rw [skewBoostRatio, Real.sq_sqrt (le_of_lt (div_pos hnum hden))]
  exact div_mul_cancel₀ _ (ne_of_gt hden)

/-- A convenient square-root construction of four diagonal entries. -/
def skewBoostEntries (r : Fin 3 → ℝ) : Fin 4 → ℝ :=
  let a := Real.sqrt (r 0 * r 1 * r 2)
  ![a, r 0 / a, r 1 / a, r 2 / a]

public theorem skewBoostEntries_pos (r : Fin 3 → ℝ) (hr : ∀ i, 0 < r i) :
    ∀ i, 0 < skewBoostEntries r i := by
  have ha : 0 < Real.sqrt (r 0 * r 1 * r 2) :=
    Real.sqrt_pos.mpr (mul_pos (mul_pos (hr 0) (hr 1)) (hr 2))
  intro i
  fin_cases i
  · exact ha
  · exact div_pos (hr 0) ha
  · exact div_pos (hr 1) ha
  · exact div_pos (hr 2) ha

/-- The three prescribed products, and determinant one, of the boost. -/
public theorem skewBoostEntries_products (r : Fin 3 → ℝ) (hr : ∀ i, 0 < r i) :
    let v := skewBoostEntries r
    v 0 * v 1 = r 0 ∧ v 0 * v 2 = r 1 ∧ v 0 * v 3 = r 2 ∧
    v 2 * v 3 * r 0 = 1 ∧ v 1 * v 3 * r 1 = 1 ∧
    v 1 * v 2 * r 2 = 1 ∧ v 0 * v 1 * v 2 * v 3 = 1 := by
  have hp : 0 < r 0 * r 1 * r 2 := mul_pos (mul_pos (hr 0) (hr 1)) (hr 2)
  have ha : Real.sqrt (r 0 * r 1 * r 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr hp)
  have hs := Real.sq_sqrt (le_of_lt hp)
  dsimp [skewBoostEntries]
  generalize he : Real.sqrt (r 0 * r 1 * r 2) = a at *
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · field_simp [ha]
  · field_simp [ha]
  · field_simp [ha]
  · field_simp [ha]
    nlinarith
  · field_simp [ha]
    nlinarith
  · field_simp [ha]
    nlinarith
  · field_simp [ha]
    nlinarith

/-- The simultaneous cancellation identity in one coordinate. -/
private theorem boost_cancel (r s u : ℝ) (hr : r ≠ 0)
    (hs : r ^ 2 * (1 + s) = 1 - s) (hu : u * r = 1) :
    r * (1 + s) = u * (1 - s) := by
  apply mul_right_cancel₀ hr
  nlinarith [congrArg (fun t : ℝ => t * (1 - s)) hu]

/-- Every signed diagonal strict contraction is killed by one positive
diagonal matrix in `SL₄(ℝ)`. -/
public theorem diagonalSkewGraph_exists_SL4_boost
    (s : Fin 3 → ℝ) (hs : ∀ i, -1 < s i ∧ s i < 1) :
    ∃ (D : Matrix (Fin 4) (Fin 4) ℝ) (t : Fin 3 → ℝ),
      D.det = 1 ∧ (∀ i, 0 < D i i) ∧ (∀ i, 0 < t i) ∧
      ∀ w, Dᵀ * diagonalSkewGraph s w * D = quatR (fun i => t i * w i) := by
  let r : Fin 3 → ℝ := fun i => skewBoostRatio (s i)
  have hr : ∀ i, 0 < r i := fun i => skewBoostRatio_pos _ (hs i).1 (hs i).2
  let v := skewBoostEntries r
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, hdet⟩ := skewBoostEntries_products r hr
  have hv : ∀ i, 0 < v i := skewBoostEntries_pos r hr
  have hc₁ : v 0 * v 1 * (1 + s 0) = v 2 * v 3 * (1 - s 0) := by
    rw [h₁]
    exact boost_cancel _ _ _ (ne_of_gt (hr 0))
      (skewBoostRatio_sq _ (hs 0).1 (hs 0).2) h₄
  have hc₂ : v 0 * v 2 * (1 + s 1) = v 1 * v 3 * (1 - s 1) := by
    rw [h₂]
    exact boost_cancel _ _ _ (ne_of_gt (hr 1))
      (skewBoostRatio_sq _ (hs 1).1 (hs 1).2) h₅
  have hc₃ : v 0 * v 3 * (1 + s 2) = v 1 * v 2 * (1 - s 2) := by
    rw [h₃]
    exact boost_cancel _ _ _ (ne_of_gt (hr 2))
      (skewBoostRatio_sq _ (hs 2).1 (hs 2).2) h₆
  refine ⟨Matrix.diagonal v, boostWeights (v 0) (v 1) (v 2) (v 3) s,
    ?_, ?_, ?_, ?_⟩
  · simpa [Matrix.det_diagonal, Fin.prod_univ_four, mul_assoc] using hdet
  · intro i
    simpa using hv i
  · intro i
    fin_cases i
    · exact mul_pos (mul_pos (hv 0) (hv 1)) (by linarith [(hs 0).1])
    · exact mul_pos (mul_pos (hv 0) (hv 2)) (by linarith [(hs 1).1])
    · exact mul_pos (mul_pos (hv 0) (hv 3)) (by linarith [(hs 2).1])
  · intro w
    have he : v = ![v 0, v 1, v 2, v 3] := by
      ext i; fin_cases i <;> rfl
    conv_lhs => rw [he]
    exact diagonalSkewGraph_congruence _ _ _ _ s w hc₁ hc₂ hc₃

/-- The diagonal boost is onto the entire right-quaternion space; its
coefficient rescaling loses no directions. -/
public theorem diagonalSkewGraph_congruence_range
    (s : Fin 3 → ℝ) (hs : ∀ i, -1 < s i ∧ s i < 1) :
    ∃ D : Matrix (Fin 4) (Fin 4) ℝ, D.det = 1 ∧
      Set.range (fun w => Dᵀ * diagonalSkewGraph s w * D) = Set.range quatR := by
  obtain ⟨D, t, hD, _, ht, he⟩ := diagonalSkewGraph_exists_SL4_boost s hs
  refine ⟨D, hD, Set.ext fun K => ?_⟩
  constructor
  · rintro ⟨w, rfl⟩
    exact ⟨fun i => t i * w i, (he w).symm⟩
  · rintro ⟨w, rfl⟩
    refine ⟨fun i => w i / t i, ?_⟩
    change Dᵀ * diagonalSkewGraph s (fun i => w i / t i) * D = quatR w
    rw [he]
    congr 1
    ext i
    exact mul_div_cancel₀ _ (ne_of_gt (ht i))

/-- Pfaffian on a signed diagonal graph. -/
public theorem diagonalSkewGraph_pfaffian (s w : Fin 3 → ℝ) :
    pfaffian4 (diagonalSkewGraph s w) =
      (s 0 ^ 2 - 1) * w 0 ^ 2 + (s 1 ^ 2 - 1) * w 1 ^ 2 +
        (s 2 ^ 2 - 1) * w 2 ^ 2 := by
  rw [diagonalSkewGraph, pfaffian4_quatL_add_quatR]
  simp only [generalSkewNorm]
  ring

/-- A graph with signed parameters in `(-1,1)` has negative Pfaffian
at every nonzero member. -/
public theorem diagonalSkewGraph_pfaffian_neg
    (s : Fin 3 → ℝ) (hs : ∀ i, -1 < s i ∧ s i < 1)
    (w : Fin 3 → ℝ) (hw : w ≠ 0) : pfaffian4 (diagonalSkewGraph s w) < 0 := by
  have hn (i : Fin 3) : s i ^ 2 - 1 < 0 := by
    nlinarith [mul_pos (by linarith [(hs i).1] : 0 < 1 + s i)
      (by linarith [(hs i).2] : 0 < 1 - s i)]
  have hle (i : Fin 3) : (s i ^ 2 - 1) * w i ^ 2 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (hn i).le (sq_nonneg _)
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hw
  have hlt : (s i ^ 2 - 1) * w i ^ 2 < 0 :=
    mul_neg_of_neg_of_pos (hn i) (sq_pos_of_ne_zero hi)
  rw [diagonalSkewGraph_pfaffian]
  fin_cases i <;> dsimp at * <;> linarith [hle 0, hle 1, hle 2]

/-- Negative Pfaffian on a diagonal graph forces the exact signed bounds
needed by the square-root construction. -/
public theorem diagonalSkewGraph_parameters_of_negative
    (s : Fin 3 → ℝ)
    (hs : ∀ w, w ≠ 0 → pfaffian4 (diagonalSkewGraph s w) < 0) :
    ∀ i, -1 < s i ∧ s i < 1 := by
  intro i
  have hn : (Pi.single i 1 : Fin 3 → ℝ) ≠ 0 := by
    intro h
    have he := congrFun h i
    simp at he
  have h := hs (Pi.single i 1) hn
  rw [diagonalSkewGraph_pfaffian] at h
  fin_cases i <;> dsimp at * <;> norm_num [Pi.single_apply] at h <;> exact abs_lt.mp h

/-- The signed diagonal case of definite-skew congruence, expressed solely
in terms of negativity of the Pfaffian restriction. -/
public theorem negative_diagonalSkewGraph_congruent_quatR
    (s : Fin 3 → ℝ)
    (hs : ∀ w, w ≠ 0 → pfaffian4 (diagonalSkewGraph s w) < 0) :
    ∃ D : Matrix (Fin 4) (Fin 4) ℝ, D.det = 1 ∧
      Set.range (fun w => Dᵀ * diagonalSkewGraph s w * D) = Set.range quatR :=
  diagonalSkewGraph_congruence_range s (diagonalSkewGraph_parameters_of_negative s hs)

/-- Pfaffian sign is preserved by special-linear congruence. -/
public theorem SL4_preserves_pfaffian
    (P K : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det = 1) (hK : Kᵀ = -K) :
    pfaffian4 (Pᵀ * K * P) = pfaffian4 K := by
  rw [pfaffian4_congruence P K hK, hP, one_mul]

/-- Normalizing a specified skew matrix to the first right-quaternion
generator fixes the determinant of the change of coordinates. -/
public theorem quatR_first_normalization_determinant
    (P K : Matrix (Fin 4) (Fin 4) ℝ) (hK : Kᵀ = -K)
    (he : Pᵀ * K * P = quatR ![1, 0, 0]) :
    P.det * pfaffian4 K = -1 := by
  rw [← pfaffian4_congruence P K hK, he]
  norm_num [pfaffian4, quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk]

/-- Positive and negative definite Pfaffian planes require opposite
orientations. In particular, the left plane cannot be sent to the right
plane by an element of `SL₄(ℝ)`. -/
public theorem quatL_not_SL4_congruent_quatR
    (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det = 1) :
    Pᵀ * quatL ![1, 0, 0] * P ≠ quatR ![1, 0, 0] := by
  intro he
  have hK : (quatL ![1, 0, 0])ᵀ = -quatL ![1, 0, 0] := leftQuat_skew 1 0 0
  have h := quatR_first_normalization_determinant P _ hK he
  norm_num [hP, pfaffian4, quatL, leftQuat] at h

/-- A basis-independent decomposition supplied by the existing six-entry
skew representation. -/
public theorem skew_exists_quaternion_coordinates
    (K : Matrix (Fin 4) (Fin 4) ℝ) (hK : Kᵀ = -K) :
    ∃ p w : Fin 3 → ℝ, K = quatL p + quatR w := by
  obtain ⟨u, v, w, p, q, r, he⟩ := skew_eq_rightQuat_add_leftQuat K hK
  exact ⟨![p, q, r], ![u, v, w], by simpa [quatL, quatR, add_comm] using he⟩

/-- The left and right summands meet only at zero. -/
public theorem quaternion_coordinates_unique
    (p w p' w' : Fin 3 → ℝ)
    (he : quatL p + quatR w = quatL p' + quatR w') : p = p' ∧ w = w' := by
  have h01 := congrArg (fun K => K 0 1) he
  have h02 := congrArg (fun K => K 0 2) he
  have h03 := congrArg (fun K => K 0 3) he
  have h12 := congrArg (fun K => K 1 2) he
  have h13 := congrArg (fun K => K 1 3) he
  have h23 := congrArg (fun K => K 2 3) he
  simp [quatL, quatR, leftQuat, rightQuat, quaternionRi, quaternionRj,
    quaternionRk] at h01 h02 h03 h12 h13 h23
  constructor <;> ext i <;> fin_cases i <;> dsimp at * <;> linarith

/-- The canonical rank-two skew net. -/
def canonicalRankTwoSkew (μ ν η : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  μ • skewA + ν • skewB + η • skewD

/-- Pfaffian rank two, with radical the `skewA` coordinate. -/
public theorem canonicalRankTwoSkew_pfaffian (μ ν η : ℝ) :
    pfaffian4 (canonicalRankTwoSkew μ ν η) = -(ν ^ 2 + η ^ 2) := by
  simp [canonicalRankTwoSkew, pfaffian4, skewA, skewB, skewD]
  ring

/-- The same exact identity at the determinant level. -/
public theorem canonicalRankTwoSkew_det (μ ν η : ℝ) :
    (canonicalRankTwoSkew μ ν η).det = (ν ^ 2 + η ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [canonicalRankTwoSkew, skewA, skewB, skewD,
    Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- The singular locus in coefficient space is exactly one line. -/
public theorem canonicalRankTwoSkew_det_zero_iff (μ ν η : ℝ) :
    (canonicalRankTwoSkew μ ν η).det = 0 ↔ ν = 0 ∧ η = 0 := by
  rw [canonicalRankTwoSkew_det]
  constructor
  · intro h
    have hz : ν ^ 2 + η ^ 2 = 0 := (sq_eq_zero_iff).mp h
    constructor <;> nlinarith [sq_nonneg ν, sq_nonneg η]
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- Coordinate independence of the three canonical skew generators. -/
public theorem canonicalRankTwoSkew_eq_zero_iff (μ ν η : ℝ) :
    canonicalRankTwoSkew μ ν η = 0 ↔ μ = 0 ∧ ν = 0 ∧ η = 0 := by
  constructor
  · intro h
    have h23 := congrArg (fun K => K 2 3) h
    have h02 := congrArg (fun K => K 0 2) h
    have h03 := congrArg (fun K => K 0 3) h
    simpa [canonicalRankTwoSkew, skewA, skewB, skewD] using And.intro h23 (And.intro h02 h03)
  · rintro ⟨rfl, rfl, rfl⟩
    simp [canonicalRankTwoSkew]

/-- Every nonzero singular member kills precisely the fixed two-plane. -/
public theorem canonicalRankTwoSkew_singular_kernel
    (μ ν η : ℝ) (hdet : (canonicalRankTwoSkew μ ν η).det = 0)
    (hne : canonicalRankTwoSkew μ ν η ≠ 0) (x : Fin 4 → ℝ) :
    canonicalRankTwoSkew μ ν η *ᵥ x = 0 ↔ x 2 = 0 ∧ x 3 = 0 := by
  obtain ⟨rfl, rfl⟩ := (canonicalRankTwoSkew_det_zero_iff μ ν η).mp hdet
  have hμ : μ ≠ 0 := by
    intro h
    exact hne ((canonicalRankTwoSkew_eq_zero_iff _ _ _).mpr ⟨h, rfl, rfl⟩)
  constructor
  · intro he
    have h2 := congrFun he 2
    have h3 := congrFun he 3
    simp [canonicalRankTwoSkew, skewA, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four] at h2 h3
    exact ⟨h3.resolve_left hμ, h2.resolve_left hμ⟩
  · rintro ⟨h2, h3⟩
    ext i
    fin_cases i <;> simp [canonicalRankTwoSkew, skewA, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, h2, h3]

/-- The canonical Pfaffian is semidefinite in the chosen orientation. -/
public theorem canonicalRankTwoSkew_pfaffian_nonpos (μ ν η : ℝ) :
    pfaffian4 (canonicalRankTwoSkew μ ν η) ≤ 0 := by
  rw [canonicalRankTwoSkew_pfaffian]
  nlinarith [sq_nonneg ν, sq_nonneg η]

/-- The block form after fixing the radical plane and removing its
upper-left skew entry. -/
def rankTwoCrossBlock (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, C 0 0, C 0 1;
    0, 0, C 1 0, C 1 1;
    -C 0 0, -C 1 0, 0, d;
    -C 0 1, -C 1 1, -d, 0]

/-- The block form is skew for every cross block. -/
public theorem rankTwoCrossBlock_skew (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    (rankTwoCrossBlock C d)ᵀ = -rankTwoCrossBlock C d := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock]

/-- R62 (4.1): only the cross block contributes to the Pfaffian. -/
public theorem rankTwoCrossBlock_pfaffian (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    pfaffian4 (rankTwoCrossBlock C d) = -C.det := by
  simp [pfaffian4, rankTwoCrossBlock, Matrix.det_fin_two]
  ring

/-- The determinant of the block form is the square of the cross-block
determinant, independently of the lower-right skew coefficient. -/
public theorem rankTwoCrossBlock_det (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    (rankTwoCrossBlock C d).det = C.det ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [rankTwoCrossBlock, Matrix.det_fin_three, Matrix.det_fin_two,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- Subtracting a multiple of the radical generator removes the entire
lower-right skew block. -/
public theorem rankTwoCrossBlock_remove_skewA
    (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    rankTwoCrossBlock C d - d • skewA = rankTwoCrossBlock C 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock, skewA]

/-- The real complex-number division plane gives exactly the canonical
three-generator net, including its radical generator. -/
public theorem rankTwoCrossBlock_complex_plane (μ ν η : ℝ) :
    rankTwoCrossBlock !![ν, η; -η, ν] μ = canonicalRankTwoSkew μ ν η := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rankTwoCrossBlock, canonicalRankTwoSkew, skewA, skewB, skewD]

/-- Every nonzero cross block in the canonical division plane is invertible. -/
public theorem rankTwoCrossBlock_complex_det_pos (ν η : ℝ)
    (hne : ν ≠ 0 ∨ η ≠ 0) :
    0 < (!![ν, η; -η, ν] : Matrix (Fin 2) (Fin 2) ℝ).det := by
  rw [Matrix.det_fin_two]
  change 0 < ν * ν - η * (-η)
  rcases hne with hν | hη
  · nlinarith [sq_pos_of_ne_zero hν, sq_nonneg η]
  · nlinarith [sq_nonneg ν, sq_pos_of_ne_zero hη]

/-- A nonradical member of the canonical net has strictly positive
determinant, as required by the division-plane normalization. -/
public theorem canonicalRankTwoSkew_det_pos (μ ν η : ℝ) (hne : ν ≠ 0 ∨ η ≠ 0) :
    0 < (canonicalRankTwoSkew μ ν η).det := by
  rw [canonicalRankTwoSkew_det]
  apply sq_pos_of_ne_zero
  intro h
  have hz : ν = 0 ∧ η = 0 := by constructor <;> nlinarith [sq_nonneg ν, sq_nonneg η]
  exact hne.elim (fun hν => hν hz.1) (fun hη => hη hz.2)

end Maxrank444.Real
