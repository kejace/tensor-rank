module

public import OctonionTensorRank.TauOctonionRank13Syzygy
import Mathlib.Tactic

/-! Real descent of the paired cubic quotients. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Hermitian

set_option maxHeartbeats 0

/-- The common frame scale is fixed exactly. -/
def frameScale : ℝ := 10 ^ 96

theorem frameScale_ne_zero : frameScale ≠ 0 := by norm_num [frameScale]

noncomputable def quotientFirst (v : Fin 3 → ℝ) (a : Fin 4) : ℂ :=
  nodeCoefficient v a 0 / (((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * frameScale)

noncomputable def quotientLast (v : Fin 3 → ℝ) (a : Fin 4) : ℂ :=
  nodeCoefficient v a 3 / ((-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * frameScale)

noncomputable def Q_row (v : Fin 3 → ℝ) : Fin 8 → ℝ :=
  ![(quotientFirst v 0).re, -(quotientFirst v 0).im,
    (quotientLast v 0).re, (quotientLast v 0).im,
    (quotientFirst v 2).re, -(quotientFirst v 2).im,
    (quotientLast v 2).re, (quotientLast v 2).im]

theorem gaussianValue_conj (c : Rank13Data.GaussianInt) :
    gaussianValue (Rank13Data.gconj c) = star (gaussianValue c) := by
  apply Complex.ext <;> simp [gaussianValue, Rank13Data.gconj]

theorem gaussianValue_neg (c : Rank13Data.GaussianInt) :
    gaussianValue (Rank13Data.gneg c) = -gaussianValue c := by
  apply Complex.ext <;> simp [gaussianValue, Rank13Data.gneg]

/-- Antipodal pairs exchange the endpoints with the cubic sign. -/
theorem nodeCoefficient_pair (v : Fin 3 → ℝ) (a : Fin 2) :
    nodeCoefficient v (if a = 0 then 1 else 3) 0 =
      star (nodeCoefficient v (if a = 0 then 0 else 2) 3) ∧
    nodeCoefficient v (if a = 0 then 1 else 3) 3 =
      -star (nodeCoefficient v (if a = 0 then 0 else 2) 0) := by
  fin_cases a <;> constructor <;>
    simp [nodeCoefficient, Rank13Data.syzygy_pair_0, Rank13Data.syzygy_pair_2,
      Rank13Data.cubicWedge, gaussianValue_conj, gaussianValue_neg,
      mul_comm]

/-- The paired linear quotient is minus the antipodal linear form. -/
theorem quotient_pair (v : Fin 3 → ℝ) (a : Fin 2) :
    quotientFirst v (if a = 0 then 1 else 3) =
      -star (quotientLast v (if a = 0 then 0 else 2)) ∧
    quotientLast v (if a = 0 then 1 else 3) =
      star (quotientFirst v (if a = 0 then 0 else 2)) := by
  have hc := nodeCoefficient_pair v a
  have hα : (starRingEnd ℂ) ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) =
      -(-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
    simp [add_comm]
  have hγ : (starRingEnd ℂ) (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) =
      -((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
    simp [add_comm]
  dsimp [quotientFirst, quotientLast]
  rw [hc.1, hc.2]
  constructor
  · rw [map_div₀, map_mul, hγ]
    simp only [Complex.conj_ofReal, neg_mul, div_neg, neg_neg]
    rfl
  · rw [map_div₀, map_mul, hα]
    simp only [Complex.conj_ofReal, neg_mul, div_neg, neg_div]
    rfl

theorem quotientFirst_scale (v : Fin 3 → ℝ) (a : Fin 4) :
    (frameScale : ℂ) * quotientFirst v a =
      nodeCoefficient v a 0 / ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
  rw [quotientFirst, div_mul_eq_div_div]
  exact mul_div_cancel₀ _ (Complex.ofReal_ne_zero.mpr frameScale_ne_zero)

theorem quotientLast_scale (v : Fin 3 → ℝ) (a : Fin 4) :
    (frameScale : ℂ) * quotientLast v a =
      nodeCoefficient v a 3 / (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
  rw [quotientLast, div_mul_eq_div_div]
  exact mul_div_cancel₀ _ (Complex.ofReal_ne_zero.mpr frameScale_ne_zero)

/-- The first quotient can be evaluated entirely in real rational arithmetic. -/
theorem quotientFirst_parts (v : Fin 3 → ℝ) (a : Fin 4) :
    let c := nodeCoefficient v a 0 / (frameScale : ℂ)
    (quotientFirst v a).re = (c.re * v 0 + c.im * v 1) / (v 0 ^ 2 + v 1 ^ 2) ∧
    -(quotientFirst v a).im = (c.re * v 1 - c.im * v 0) / (v 0 ^ 2 + v 1 ^ 2) := by
  have he : quotientFirst v a = (nodeCoefficient v a 0 / (frameScale : ℂ)) /
      ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
    dsimp [quotientFirst]
    rw [mul_comm _ (frameScale : ℂ), div_mul_eq_div_div]
  rw [he]
  dsimp
  constructor <;> simp [Complex.div_re, Complex.div_im, Complex.normSq_apply,
    pow_two] <;> ring

/-- The last quotient has the real signs dictated by the antipodal endpoint. -/
theorem quotientLast_parts (v : Fin 3 → ℝ) (a : Fin 4) :
    let c := nodeCoefficient v a 3 / (frameScale : ℂ)
    (quotientLast v a).re = (-c.re * v 0 + c.im * v 1) / (v 0 ^ 2 + v 1 ^ 2) ∧
    (quotientLast v a).im = (-c.im * v 0 - c.re * v 1) / (v 0 ^ 2 + v 1 ^ 2) := by
  have he : quotientLast v a = (nodeCoefficient v a 3 / (frameScale : ℂ)) /
      (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) := by
    dsimp [quotientLast]
    rw [mul_comm _ (frameScale : ℂ), div_mul_eq_div_div]
  rw [he]
  dsimp
  constructor <;> simp [Complex.div_re, Complex.div_im, Complex.normSq_apply,
    pow_two] <;> ring

end OctonionTensorRank.Rank13Hermitian
