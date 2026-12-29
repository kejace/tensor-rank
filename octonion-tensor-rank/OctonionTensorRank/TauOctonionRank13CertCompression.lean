module

public import OctonionTensorRank.TauOctonionRank13CertInverse

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes Rank13Hermitian TensorRankCore.Krawczyk

set_option maxHeartbeats 400000
set_option maxRecDepth 10000

theorem ivCoefficient_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ))
    (a e : Fin 4) (imag : Bool) :
    let v := chart (x 0) (x 1)
    let c := nodeCoefficient v a e / (frameScale : ℂ)
    Contains (ivCoefficient t a e imag) (if imag then c.im else c.re) := by
  have h := isum_sound
    (fun j : Fin 5 => imul (ivK t j)
      (rational (if imag then (Rank13Data.syzygy a j e).2 else
        (Rank13Data.syzygy a j e).1) (10^96)))
    (fun j : Fin 5 => kappa (chart (x 0) (x 1)) j *
      ((if imag then (Rank13Data.syzygy a j e).2 else
        (Rank13Data.syzygy a j e).1 : ℤ) : ℝ) / 10^96)
    (fun j => by
      simpa only [mul_div_assoc, Int.cast_pow, Int.cast_ofNat] using imul_sound (ivK_sound t x hx j)
        (rational_sound (if imag then (Rank13Data.syzygy a j e).2 else
          (Rank13Data.syzygy a j e).1) (show (10^96 : ℤ) ≠ 0 by norm_num)))
  have he : (if imag then
        (nodeCoefficient (chart (x 0) (x 1)) a e / (frameScale : ℂ)).im else
        (nodeCoefficient (chart (x 0) (x 1)) a e / (frameScale : ℂ)).re) =
      ∑ j : Fin 5, kappa (chart (x 0) (x 1)) j *
        ((if imag then (Rank13Data.syzygy a j e).2 else
          (Rank13Data.syzygy a j e).1 : ℤ) : ℝ) / 10^96 := by
    cases imag <;> simp [nodeCoefficient, gaussianValue, Finset.sum_div]
    all_goals simp [frameScale]
  dsimp only
  rw [he]
  exact h

theorem ivQBlock_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) (a : Fin 4) :
    let v := chart (x 0) (x 1)
    ∀ j, Contains (ivQBlock t a j)
      (![ (quotientFirst v a).re, -(quotientFirst v a).im,
        (quotientLast v a).re, (quotientLast v a).im] j) := by
  dsimp only
  let v := chart (x 0) (x 1)
  have har := ivCoefficient_sound t x hx a 0 false
  have hai := ivCoefficient_sound t x hx a 0 true
  have hbr := ivCoefficient_sound t x hx a 3 false
  have hbi := ivCoefficient_sound t x hx a 3 true
  dsimp only at har hai hbr hbi
  simp only [Bool.false_eq_true, ↓reduceIte] at har hai hbr hbi
  have hv := ivV_sound t x hx
  have hd := iadd_sound (ipow_sound (hv 0) 2) (ipow_sound (hv 1) 2)
  have hp := quotientFirst_parts v a
  have hl := quotientLast_parts v a
  intro j
  fin_cases j
  · change Contains (ivQBlock t a 0) (quotientFirst v a).re
    rw [hp.1]
    exact idiv_sound (iadd_sound (imul_sound har (hv 0)) (imul_sound hai (hv 1))) hd
      (Or.inl (positive_checks t).2.2)
  · change Contains (ivQBlock t a 1) (-(quotientFirst v a).im)
    rw [hp.2]
    exact idiv_sound (isub_sound (imul_sound har (hv 1)) (imul_sound hai (hv 0))) hd
      (Or.inl (positive_checks t).2.2)
  · change Contains (ivQBlock t a 2) (quotientLast v a).re
    rw [hl.1]
    rw [neg_mul]
    exact idiv_sound
      (iadd_sound (ineg_sound (imul_sound hbr (hv 0))) (imul_sound hbi (hv 1))) hd
      (Or.inl (positive_checks t).2.2)
  · change Contains (ivQBlock t a 3) (quotientLast v a).im
    rw [hl.2]
    rw [neg_mul]
    exact idiv_sound
      (isub_sound (ineg_sound (imul_sound hbi (hv 0))) (imul_sound hbr (hv 1))) hd
      (Or.inl (positive_checks t).2.2)

theorem ivQ_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ j, Contains (ivQ t j) (Q_row (chart (x 0) (x 1)) j) := by
  intro j
  fin_cases j
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 0 0
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 0 1
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 0 2
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 0 3
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 2 0
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 2 1
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 2 2
  · simpa [ivQ, Q_row] using ivQBlock_sound t x hx 2 3

end OctonionTensorRank.Rank13Cert
