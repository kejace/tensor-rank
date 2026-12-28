module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.R60ConeVertexAndR43Thm2Closure
import Maxrank444.Real.MaxRankReal443
import Mathlib.Tactic

/-!
Elementary mode-2 identities for the two-vertex case (2,3).
The coordinates are ordered `s, u, v, w`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
namespace TwoConeVertexMode2
open Matrix
open scoped BigOperators
set_option autoImplicit false
set_option maxHeartbeats 1600000

private theorem det_fin_four (A : Matrix (Fin 4) (Fin 4) ℝ) :
    A.det =
      A 0 0 * (A 1 1 * A 2 2 * A 3 3 - A 1 1 * A 2 3 * A 3 2 - A 1 2 * A 2 1 * A 3 3 +
               A 1 2 * A 2 3 * A 3 1 + A 1 3 * A 2 1 * A 3 2 - A 1 3 * A 2 2 * A 3 1) -
      A 0 1 * (A 1 0 * A 2 2 * A 3 3 - A 1 0 * A 2 3 * A 3 2 - A 1 2 * A 2 0 * A 3 3 +
               A 1 2 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 2 - A 1 3 * A 2 2 * A 3 0) +
      A 0 2 * (A 1 0 * A 2 1 * A 3 3 - A 1 0 * A 2 3 * A 3 1 - A 1 1 * A 2 0 * A 3 3 +
               A 1 1 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 1 - A 1 3 * A 2 1 * A 3 0) -
      A 0 3 * (A 1 0 * A 2 1 * A 3 2 - A 1 0 * A 2 2 * A 3 1 - A 1 1 * A 2 0 * A 3 2 +
               A 1 1 * A 2 2 * A 3 0 + A 1 2 * A 2 0 * A 3 1 - A 1 2 * A 2 1 * A 3 0) := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four]
  simp only [Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succ_zero_eq_one,
    Fin.succ_one_eq_two, Fin.succAbove, Fin.lt_def, Fin.val_zero, Fin.val_one, Fin.val_two]
  norm_num; ring


/-- Parameters after eliminating the `w` coefficients of the second quadratic. -/
structure Parameters where
  α : ℝ
  β : ℝ
  γ : ℝ
  δ : ℝ
  e : ℝ
  f : ℝ
  g : ℝ
  h : ℝ
  i : ℝ
  Lu : ℝ
  Lv : ℝ
  Lw : ℝ
  Ru : ℝ
  Rv : ℝ
  Rw : ℝ

namespace Parameters

/-- The normalized family from the rank-(2,3) border case. -/
def matrix (P : Parameters) (s u v w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![s + (P.α + P.γ) * u + P.δ * v + P.e * w,
      (P.β - P.δ) * u + P.f * w, P.Lu * u + P.Lv * v + P.Lw * w, u;
    P.α * v + P.g * w, s + P.γ * u + P.β * v + P.h * w,
      P.Ru * u + P.Rv * v + P.Rw * w, v;
    -P.g * u + P.i * v, (P.e - P.h - P.i) * u + P.f * v,
      s + (P.γ - P.Rw) * u + (P.δ + P.Lw) * v + (P.e - P.i) * w, 0;
    -v, u, w, 0]

/-- The four coefficient matrices of the family. -/
def tensor (P : Parameters) : Tensor3 ℝ 4 4 4 :=
  ![P.matrix 1 0 0 0, P.matrix 0 1 0 0, P.matrix 0 0 1 0, P.matrix 0 0 0 1]

def F (P : Parameters) (u v : ℝ) : ℝ :=
  P.g * u ^ 2 + (P.h - P.e) * u * v - P.f * v ^ 2

def G (P : Parameters) (u v : ℝ) : ℝ :=
  P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v - P.Lv * v ^ 2

def discF (P : Parameters) : ℝ := (P.h - P.e) ^ 2 + 4 * P.f * P.g

def discG (P : Parameters) : ℝ := (P.Rv - P.Lu) ^ 2 + 4 * P.Lv * P.Ru

/-- The coefficient of the last variable in the mode-2 determinant. -/
def linearCoefficient (P : Parameters) (a b c : ℝ) : ℝ :=
  c * (2 * P.α * a * c + 2 * P.β * b * c - 2 * P.δ * b * c -
    2 * P.e * a * b - 2 * P.f * b ^ 2 + 2 * P.g * a ^ 2 +
    2 * P.h * a * b + P.Lu * c ^ 2 - 2 * P.Lw * b * c +
    P.Rv * c ^ 2 + 2 * P.Rw * a * c)

theorem leaf_tensor (P : Parameters) (x : Fin 4 → ℝ) :
    leafMatrix P.tensor x = P.matrix (x 0) (x 1) (x 2) (x 3) := by
  ext j k
  fin_cases j <;> fin_cases k <;>
    simp [tensor, matrix, leafMatrix, Fin.sum_univ_four] <;> ring

theorem det_matrix (P : Parameters) (s u v w : ℝ) :
    (P.matrix s u v w).det = P.F u v * P.G u v := by
  rw [det_fin_four]
  simp [matrix, F, G]
  ring

/-- An explicit formula for the leaf in the column mode. -/
theorem leaf_mode2 (P : Parameters) (y : Fin 4 → ℝ) :
    leafMatrix (mode2 P.tensor) y =
      !![y 0, (P.α + P.γ) * y 0 + (P.β - P.δ) * y 1 + P.Lu * y 2 + y 3,
          P.δ * y 0 + P.Lv * y 2, P.e * y 0 + P.f * y 1 + P.Lw * y 2;
        y 1, P.γ * y 1 + P.Ru * y 2,
          P.α * y 0 + P.β * y 1 + P.Rv * y 2 + y 3,
          P.g * y 0 + P.h * y 1 + P.Rw * y 2;
        y 2, -P.g * y 0 + (P.e - P.h - P.i) * y 1 + (P.γ - P.Rw) * y 2,
          P.i * y 0 + P.f * y 1 + (P.δ + P.Lw) * y 2, (P.e - P.i) * y 2;
        0, y 1, -y 0, y 2] := by
  ext j k
  fin_cases j <;> fin_cases k <;>
    simp [mode2, modeB, tensor, matrix, leafMatrix, Fin.sum_univ_four] <;> ring

/-- Completing the square also gives the exact discriminant identity. -/
theorem completed_square (P : Parameters) (y : Fin 4 → ℝ) :
    4 * (y 2) ^ 2 * (leafMatrix (mode2 P.tensor) y).det =
      (2 * (y 2) ^ 2 * y 3 + P.linearCoefficient (y 0) (y 1) (y 2)) ^ 2 -
        (y 2) ^ 6 * P.discG := by
  rw [leaf_mode2, det_fin_four]
  simp [linearCoefficient, discG]
  ring

theorem det_at_zero_third (P : Parameters) (a b d : ℝ) :
    (leafMatrix (mode2 P.tensor) ![a, b, 0, d]).det = (P.F a b) ^ 2 := by
  rw [leaf_mode2, det_fin_four]
  simp [F]
  ring

theorem F_eq_zero_iff (P : Parameters) (hF : P.discF < 0) (a b : ℝ) :
    P.F a b = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro hz
    have hid : 4 * P.g * P.F a b =
        (2 * P.g * a + (P.h - P.e) * b) ^ 2 - P.discF * b ^ 2 := by
      dsimp [F, discF]; ring
    have hb : b = 0 := by
      by_contra hb
      have hn := mul_neg_of_neg_of_pos hF (sq_pos_of_ne_zero hb)
      rw [hz] at hid
      nlinarith [sq_nonneg (2 * P.g * a + (P.h - P.e) * b)]
    have hg : P.g ≠ 0 := by
      intro hg
      have hd := hF
      simp only [discF, hg, mul_zero, add_zero] at hd
      exact (not_lt_of_ge (sq_nonneg _)) hd
    refine ⟨?_, hb⟩
    have ha : P.g * a ^ 2 = 0 := by simpa [F, hb] using hz
    exact (sq_eq_zero_iff.mp ((mul_eq_zero.mp ha).resolve_left hg))
  · rintro ⟨rfl, rfl⟩
    simp [F]

theorem det_pos_of_third_ne_zero (P : Parameters) (hG : P.discG < 0)
    (y : Fin 4 → ℝ) (hy : y 2 ≠ 0) :
    0 < (leafMatrix (mode2 P.tensor) y).det := by
  have hc := P.completed_square y
  have h6 : 0 < (y 2) ^ 6 := by
    simpa only [← pow_mul] using pow_pos (sq_pos_of_ne_zero hy) 3
  have hp : 0 < -(y 2) ^ 6 * P.discG :=
    mul_pos_of_neg_of_neg (neg_neg_of_pos h6) hG
  have hs := sq_nonneg (2 * (y 2) ^ 2 * y 3 + P.linearCoefficient (y 0) (y 1) (y 2))
  have hm : 0 < 4 * (y 2) ^ 2 * (leafMatrix (mode2 P.tensor) y).det := by
    nlinarith
  exact pos_of_mul_pos_right hm (by positivity)

theorem det_nonneg (P : Parameters) (hG : P.discG < 0) (y : Fin 4 → ℝ) :
    0 ≤ (leafMatrix (mode2 P.tensor) y).det := by
  by_cases hy : y 2 = 0
  · have heq : y = ![y 0, y 1, 0, y 3] := by
      ext j; fin_cases j <;> simp [hy]
    rw [heq, det_at_zero_third]
    exact sq_nonneg _
  · exact (P.det_pos_of_third_ne_zero hG y hy).le

theorem det_eq_zero_iff (P : Parameters) (hF : P.discF < 0) (hG : P.discG < 0)
    (y : Fin 4 → ℝ) :
    (leafMatrix (mode2 P.tensor) y).det = 0 ↔ y 0 = 0 ∧ y 1 = 0 ∧ y 2 = 0 := by
  constructor
  · intro hz
    have hy : y 2 = 0 := by
      by_contra hy
      exact (P.det_pos_of_third_ne_zero hG y hy).ne' hz
    have heq : y = ![y 0, y 1, 0, y 3] := by
      ext j; fin_cases j <;> simp [hy]
    rw [heq, det_at_zero_third, sq_eq_zero_iff] at hz
    exact ⟨((P.F_eq_zero_iff hF _ _).mp hz).1,
      ((P.F_eq_zero_iff hF _ _).mp hz).2, hy⟩
  · rintro ⟨h0, h1, h2⟩
    have heq : y = ![0, 0, 0, y 3] := by
      ext j; fin_cases j <;> simp [h0, h1, h2]
    rw [heq, det_at_zero_third]
    simp [F]

/-- The real projective singular locus consists of the last coordinate ray. -/
theorem singleton_zero_cover (P : Parameters) (hF : P.discF < 0) (hG : P.discG < 0) :
    ∃ S : Finset (Fin 4 → ℝ), ∀ y : Fin 4 → ℝ, y ≠ 0 →
      (leafMatrix (mode2 P.tensor) y).det = 0 → ∃ z ∈ S, ∃ c : ℝ, y = c • z := by
  classical
  refine ⟨{![0, 0, 0, 1]}, ?_⟩
  intro y _ hz
  obtain ⟨h0, h1, h2⟩ := (P.det_eq_zero_iff hF hG y).mp hz
  refine ⟨![0, 0, 0, 1], Finset.mem_singleton_self _, y 3, ?_⟩
  ext j; fin_cases j <;> simp [h0, h1, h2]

/-- A positive leaf used for left normalization. -/
def base (P : Parameters) : Matrix (Fin 4) (Fin 4) ℝ :=
  leafMatrix (mode2 P.tensor) ![0, 0, 1, 0]

/-- The column mode normalized to contain the identity. -/
def normalized (P : Parameters) : Tensor3 ℝ 4 4 4 :=
  fun k => P.base⁻¹ * mode2 P.tensor k

theorem base_det_pos (P : Parameters) (hG : P.discG < 0) : 0 < P.base.det :=
  P.det_pos_of_third_ne_zero hG _ (by norm_num)

theorem leaf_normalized (P : Parameters) (y : Fin 4 → ℝ) :
    leafMatrix P.normalized y = P.base⁻¹ * leafMatrix (mode2 P.tensor) y := by
  simp [normalized, leafMatrix, Matrix.mul_sum]

theorem base_mul_leaf_normalized (P : Parameters) (hG : P.discG < 0)
    (y : Fin 4 → ℝ) :
    P.base * leafMatrix P.normalized y = leafMatrix (mode2 P.tensor) y := by
  rw [leaf_normalized, ← Matrix.mul_assoc,
    Matrix.mul_nonsing_inv P.base (isUnit_iff_ne_zero.mpr (P.base_det_pos hG).ne'),
    Matrix.one_mul]

theorem normalized_identity_mem (P : Parameters) (hG : P.discG < 0) :
    (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range P.normalized) := by
  rw [Submodule.mem_span_range_iff_exists_fun]
  refine ⟨![0, 0, 1, 0], ?_⟩
  change leafMatrix P.normalized _ = 1
  rw [leaf_normalized]
  exact Matrix.nonsing_inv_mul P.base (isUnit_iff_ne_zero.mpr (P.base_det_pos hG).ne')

theorem normalized_det_nonneg (P : Parameters) (hG : P.discG < 0) (y : Fin 4 → ℝ) :
    0 ≤ (leafMatrix P.normalized y).det := by
  rw [leaf_normalized, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  exact mul_nonneg (inv_nonneg.mpr (P.base_det_pos hG).le) (P.det_nonneg hG y)

theorem normalized_zero_cover (P : Parameters) (hF : P.discF < 0) (hG : P.discG < 0) :
    ∃ S : Finset (Fin 4 → ℝ), ∀ y : Fin 4 → ℝ, y ≠ 0 →
      (leafMatrix P.normalized y).det = 0 → ∃ z ∈ S, ∃ c : ℝ, y = c • z := by
  obtain ⟨S, hS⟩ := P.singleton_zero_cover hF hG
  refine ⟨S, fun y hy hz => hS y hy ?_⟩
  rw [← P.base_mul_leaf_normalized hG y, Matrix.det_mul, hz, mul_zero]

/-- The characteristic polynomial on the last ray after normalization. -/
theorem charpoly_last_ray (P : Parameters) (hG : P.discG < 0) (t : ℝ) :
    P.base.det * (leafMatrix P.normalized ![0, 0, 0, 1]).charpoly.eval t =
      P.base.det * t ^ 4 - (P.Lu + P.Rv) * t ^ 3 + t ^ 2 := by
  rw [Matrix.eval_charpoly, ← Matrix.det_mul]
  have heq : P.base * (Matrix.scalar (Fin 4) t -
      leafMatrix P.normalized ![0, 0, 0, 1]) =
      leafMatrix (mode2 P.tensor) ![0, 0, t, -1] := by
    rw [Matrix.mul_sub, P.base_mul_leaf_normalized hG]
    have hscalar : Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
      ext j k; fin_cases j <;> fin_cases k <;> simp [Matrix.scalar]
    rw [hscalar, Matrix.mul_smul, Matrix.mul_one]
    rw [base, leaf_mode2, leaf_mode2, leaf_mode2]
    ext j k; fin_cases j <;> fin_cases k <;> simp <;> ring
  rw [heq, base, leaf_mode2, leaf_mode2, det_fin_four, det_fin_four]
  simp
  ring

theorem base_discriminant (P : Parameters) :
    (P.Lu + P.Rv) ^ 2 - 4 * P.base.det = P.discG := by
  rw [base, leaf_mode2, det_fin_four]
  simp [discG]
  ring

/-- The strictly negative discriminant excludes everywhere-repeated normalization. -/
theorem normalized_not_ER (P : Parameters) (hG : P.discG < 0) :
    ¬ IsEverywhereRepeatedNormalized P.normalized := by
  intro hER
  obtain ⟨a, b, hab⟩ := hER.2 ![0, 0, 0, 1]
  have heval (t : ℝ) :
      P.base.det * (t ^ 2 + a * t + b) ^ 2 =
        P.base.det * t ^ 4 - (P.Lu + P.Rv) * t ^ 3 + t ^ 2 := by
    have ht := P.charpoly_last_ray hG t
    rw [hab] at ht
    simpa using ht
  have hb : b = 0 := by
    have hz := heval 0
    norm_num at hz
    exact hz.resolve_left (P.base_det_pos hG).ne'
  have hp := heval 1
  have hm := heval (-1)
  rw [hb] at hp hm
  norm_num at hp hm
  have ha : P.base.det * a ^ 2 = 1 := by nlinarith
  have hak : 2 * P.base.det * a = -(P.Lu + P.Rv) := by nlinarith
  have hk : (P.Lu + P.Rv) ^ 2 = 4 * P.base.det := by
    have hk' : P.Lu + P.Rv = -(2 * P.base.det * a) := by linarith
    calc
      (P.Lu + P.Rv) ^ 2 = (2 * P.base.det * a) ^ 2 := by rw [hk']; ring
      _ = 4 * P.base.det * (P.base.det * a ^ 2) := by ring
      _ = 4 * P.base.det := by rw [ha]; ring
  have hd := P.base_discriminant
  linarith

/-- Closure of the explicit rank-(2,3) family using a finite-zero handler. -/
theorem hasRankLe_eight_of_finite_handler (P : Parameters)
    (hF : P.discF < 0) (hG : P.discG < 0)
    (hFin : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      (∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix U x).det = 0 →
        ∃ s ∈ S, ∃ c : ℝ, x = c • s) →
      HasRankLe U 8) : HasRankLe P.tensor 8 := by
  have hn : HasRankLe P.normalized 8 := by
    by_cases hd : IsDegenerateSemidefinite P.normalized
    · exact degenerate_semidefinite_hasRankLe_eight _ hd
    · exact hFin _ (P.normalized_det_nonneg hG) (P.normalized_identity_mem hG)
        hd (P.normalized_not_ER hG) (P.normalized_zero_cover hF hG)
  apply (hasRankLe_mode2_iff P.tensor).mp
  have hback := hasRankLe_mul_left P.base hn
  convert hback using 1
  funext k
  dsimp [normalized]
  rw [← Matrix.mul_assoc,
    Matrix.mul_nonsing_inv P.base (isUnit_iff_ne_zero.mpr (P.base_det_pos hG).ne'),
    Matrix.one_mul]

/-- Pull the explicit-family closure back through invertible matrix operations. -/
theorem hasRankLe_eight_of_equivalent_family (P : Parameters)
    (T : Tensor3 ℝ 4 4 4) (L R C : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0) (hC : C.det ≠ 0)
    (heq : ∀ k, L * (∑ j, C k j • T j) * R = P.tensor k)
    (hF : P.discF < 0) (hG : P.discG < 0)
    (hFin : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      (∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix U x).det = 0 →
        ∃ s ∈ S, ∃ c : ℝ, x = c • s) →
      HasRankLe U 8) : HasRankLe T 8 := by
  have hfamily := P.hasRankLe_eight_of_finite_handler hF hG hFin
  have hmix : HasRankLe (fun k => ∑ j, C k j • T j) 8 := by
    have hback := hasRankLe_mul_right R⁻¹ (hasRankLe_mul_left L⁻¹ hfamily)
    convert hback using 1
    funext k
    rw [← heq k, ← Matrix.mul_assoc L⁻¹,
      Matrix.nonsing_inv_mul_cancel_left L _ (isUnit_iff_ne_zero.mpr hL),
      Matrix.mul_assoc, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR),
      Matrix.mul_one]
  have hback := hasRankLe_slice_map C⁻¹ hmix
  convert hback using 1
  funext k
  have hmul : (∑ j, C⁻¹ k j • (∑ l, C j l • T l)) =
      ∑ l, (C⁻¹ * C) k l • T l := by
    simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply, Finset.sum_smul]
    rw [Finset.sum_comm]
  rw [hmul, Matrix.nonsing_inv_mul C (isUnit_iff_ne_zero.mpr hC)]
  simp [Matrix.one_apply]

end Parameters
/-- The rank-one slice which closes case (2,2) after the last-direction
coefficients of `D`, `E`, `L`, and `R` have vanished. -/
theorem case22_rank_one_slice_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (H N : ℝ)
    (heq : leafMatrix T ![-H, 0, 0, 1] =
      Matrix.diagonal ![0, 0, N - H, 0]) : HasRankLe T 8 := by
  apply rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
    T ![-H, 0, 0, 1] (by intro hz; simpa using congrFun hz 3)
  change (leafMatrix T ![-H, 0, 0, 1]).rank ≤ 1
  rw [heq]
  have hout : (Matrix.diagonal ![0, 0, N - H, 0] : Matrix (Fin 4) (Fin 4) ℝ) =
      Matrix.vecMulVec ![0, 0, N - H, 0] ![0, 0, 1, 0] := by
    ext j k; fin_cases j <;> fin_cases k <;> simp [Matrix.diagonal, Matrix.vecMulVec]
  rw [hout]
  exact Matrix.rank_vecMulVec_le _ _

end TwoConeVertexMode2
end Maxrank444.Real
