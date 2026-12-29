module

public import OctonionTensorRank.TauOctonionRank13CertData
public import OctonionTensorRank.TauOctonionRank13Nodes

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem ratIv_sound (q : ℚ) : Contains (ratIv q) (q : ℝ) := by
  simpa [ratIv, Rat.cast_def] using rational_sound q.num
    (show (q.den : ℤ) ≠ 0 by exact_mod_cast q.den_nz)

theorem box_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ i, Contains (box t i) (x i) := by
  intro i
  have hl := (ratIv_sound (center t i - 1 / 10^24)).1
  have hu := (ratIv_sound (center t i + 1 / 10^24)).2
  have hi := abs_le.mp (hx i)
  dsimp only [box, Contains]
  push_cast at hl hu
  constructor <;> nlinarith [grid_real_pos]

theorem ivEval_sound (p : Poly) (a : Fin 2 → Iv) (x : Fin 2 → ℝ)
    (hx : ∀ i, Contains (a i) (x i)) : Contains (ivEval p a) (eval p x) := by
  induction p with
  | nil => simpa [ivEval, eval] using point_sound 0
  | cons m p ih =>
    have hm := imul_sound (ratIv_sound m.coeff)
      (imul_sound (ipow_sound (hx 0) m.xpow) (ipow_sound (hx 1) m.ypow))
    simpa only [ivEval, List.foldr_cons, eval, List.map_cons, List.sum_cons, mul_assoc]
      using iadd_sound hm ih

theorem aaPoly_eq (z : Fin 2 → ℝ) :
    eval aaPoly z = Rank13Hermitian.positiveAA (z 0) (z 1) := by
  norm_num [eval, aaPoly, Rank13Hermitian.positiveAA]
  ring

theorem nnPoly_eq (z : Fin 2 → ℝ) :
    eval nnPoly z = Rank13Hermitian.positiveNN (z 0) (z 1) := by
  norm_num [eval, nnPoly, Rank13Hermitian.positiveNN]
  ring

theorem ivV_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ i, Contains (ivV t i) (Rank13Hermitian.chart (x 0) (x 1) i) := by
  have hb := box_sound t x hx
  have h3 := rational_sound (1 : ℤ) (show (3 : ℤ) ≠ 0 by decide)
  have h2 := point_sound 2
  have h1 := point_sound (-1)
  intro i
  fin_cases i
  · simpa [ivV, Rank13Hermitian.chart, div_eq_mul_inv, mul_comm] using
      imul_sound h3 (isub_sound (iadd_sound h2 (imul_sound h2 (hb 0))) (hb 1))
  · simpa [ivV, Rank13Hermitian.chart, div_eq_mul_inv, mul_comm] using
      imul_sound h3 (iadd_sound (iadd_sound h1 (imul_sound h2 (hb 0)))
        (imul_sound h2 (hb 1)))
  · simpa [ivV, Rank13Hermitian.chart, div_eq_mul_inv, mul_comm] using
      imul_sound h3 (iadd_sound (isub_sound h2 (hb 0)) (imul_sound h2 (hb 1)))

/-- Every point of each certified box has all three required positive denominators. -/
theorem denominators_positive (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    let v := Rank13Hermitian.chart (x 0) (x 1)
    0 < Rank13Hermitian.aa (v 0) (v 1) (v 2) ∧
    0 < Rank13Hermitian.nn (v 0) (v 1) (v 2) ∧ 0 < v 0 ^ 2 + v 1 ^ 2 := by
  have hb := box_sound t x hx
  have ha := ivEval_sound aaPoly (box t) x hb
  have hn := ivEval_sound nnPoly (box t) x hb
  rw [aaPoly_eq, ← Rank13Hermitian.chart_aa] at ha
  rw [nnPoly_eq, ← Rank13Hermitian.chart_nn] at hn
  exact ⟨positive_of_lower ha (positive_checks t).1,
    positive_of_lower hn (positive_checks t).2.1,
    positive_of_lower (iadd_sound (ipow_sound (ivV_sound t x hx 0) 2)
      (ipow_sound (ivV_sound t x hx 1) 2)) (positive_checks t).2.2⟩

end OctonionTensorRank.Rank13Cert
