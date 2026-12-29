module

public import RealComon444.Defs
public import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# Seven-point Fourier decompositions

The Fourier calculation is performed over the complex numbers, and real
coordinates are recovered using conjugation.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore ComplexConjugate

/-- Coordinate linear forms. -/
def fourierBasis {n : ℕ} (a : Fin n) : Fin n → ℝ := fun i => if i = a then 1 else 0

/-- The symmetric tensor of `t(x²-y²)+2zxy`. -/
noncomputable def ruledNTensor : Tensor3 ℝ 4 4 4 :=
  (1 / 6 : ℝ) • symProd3 (fourierBasis 3) (fourierBasis 0) (fourierBasis 0) -
  (1 / 6 : ℝ) • symProd3 (fourierBasis 3) (fourierBasis 1) (fourierBasis 1) +
  (1 / 3 : ℝ) • symProd3 (fourierBasis 2) (fourierBasis 0) (fourierBasis 1)

/-- The primitive seventh root used in the Fourier calculation. -/
noncomputable def sevenRoot : ℂ := Complex.exp (2 * Real.pi * Complex.I / 7)

theorem sevenRoot_pow_seven : sevenRoot ^ 7 = 1 := by
  rw [sevenRoot, ← Complex.exp_mul_natCast]
  have h : (2 * (Real.pi : ℂ) * Complex.I / 7) * (7 : ℕ) =
      2 * (Real.pi : ℂ) * Complex.I * (7 : ℕ) / 7 := by ring
  rw [h]
  exact (Complex.exp_two_pi_mul_I_mul_div_eq_one_iff (by decide : 7 ≠ 0)).2 (by decide)

theorem sevenRoot_pow_ne_one (m : ℕ) (hm : ¬ 7 ∣ m) : sevenRoot ^ m ≠ 1 := by
  rw [sevenRoot, ← Complex.exp_mul_natCast]
  have h : (2 * (Real.pi : ℂ) * Complex.I / 7) * m =
      2 * (Real.pi : ℂ) * Complex.I * m / 7 := by ring
  rw [h]
  intro he
  exact hm ((Complex.exp_two_pi_mul_I_mul_div_eq_one_iff (N := 7) (k := m) (by decide)).mp he)

/-- A character evaluated on the seven sample points. -/
noncomputable def sevenWave (m : ℕ) (k : Fin 7) : ℂ := sevenRoot ^ (k.val * m)

theorem sevenWave_mul (m n : ℕ) (k : Fin 7) :
    sevenWave m k * sevenWave n k = sevenWave (m + n) k := by
  simp [sevenWave, Nat.mul_add, pow_add]

theorem sum_sevenWave (m : ℕ) :
    ∑ k : Fin 7, sevenWave m k = if 7 ∣ m then 7 else 0 := by
  classical
  by_cases hm : 7 ∣ m
  · obtain ⟨q, rfl⟩ := hm
    have hw : ∀ k : Fin 7, sevenWave (7 * q) k = 1 := by
      intro k
      rw [sevenWave, show k.val * (7 * q) = 7 * (k.val * q) by ring, pow_mul,
        sevenRoot_pow_seven, one_pow]
    simp [hw]
  · simp only [hm, ↓reduceIte]
    have hgeom := geom_sum_mul (sevenRoot ^ m) 7
    have hpow : (sevenRoot ^ m) ^ 7 = 1 := by
      rw [← pow_mul, Nat.mul_comm m 7, pow_mul, sevenRoot_pow_seven, one_pow]
    rw [hpow, sub_self] at hgeom
    have hz := (mul_eq_zero.mp hgeom).resolve_right (sub_ne_zero.mpr (sevenRoot_pow_ne_one m hm))
    rw [show (∑ k : Fin 7, sevenWave m k) = ∑ k ∈ Finset.range 7, (sevenRoot ^ m) ^ k from
      by simpa only [sevenWave, ← pow_mul, Nat.mul_comm] using
        Fin.sum_univ_eq_sum_range (fun k => (sevenRoot ^ m) ^ k) 7]
    exact hz

/-- Scalar multiples of characters; multiplication adds their frequencies. -/
noncomputable def sevenTerm (c : ℂ) (m : ℕ) (k : Fin 7) : ℂ := c * sevenWave m k

theorem sevenTerm_mul (a b : ℂ) (m n : ℕ) (k : Fin 7) :
    sevenTerm a m k * sevenTerm b n k = sevenTerm (a * b) (m + n) k := by
  unfold sevenTerm
  rw [mul_mul_mul_comm, sevenWave_mul]

theorem sum_sevenTerm (c : ℂ) (m : ℕ) :
    ∑ k : Fin 7, sevenTerm c m k = c * (if 7 ∣ m then 7 else 0) := by
  simp [sevenTerm, ← Finset.mul_sum, sum_sevenWave]

/-- Complex expressions for the four real Fourier coordinates. -/
noncomputable def sevenComplexVector (k : Fin 7) : Fin 4 → ℂ :=
  ![sevenTerm (1/2) 1 k + sevenTerm (1/2) 6 k,
    sevenTerm (-Complex.I/2) 1 k + sevenTerm (Complex.I/2) 6 k,
    sevenTerm (-Complex.I/2) 2 k + sevenTerm (Complex.I/2) 5 k,
    sevenTerm (1/2) 2 k + sevenTerm (1/2) 5 k]

theorem sevenComplexVector_moment (k i j : Fin 4) :
    (ruledNTensor k i j : ℂ) = (4 / 21 : ℂ) *
      ∑ l : Fin 7, sevenComplexVector l i * sevenComplexVector l j * sevenComplexVector l k := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp only [sevenComplexVector, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val, Fin.reduceFinMk,
      add_mul, mul_add, sevenTerm_mul, Finset.sum_add_distrib, sum_sevenTerm] <;>
    norm_num [ruledNTensor, symProd3, fourierBasis] <;> ring_nf <;>
    norm_num [Complex.I_sq]

theorem conj_sevenRoot : conj sevenRoot = sevenRoot ^ 6 := by
  have hz : sevenRoot ≠ 0 := Complex.exp_ne_zero _
  apply mul_right_cancel₀ hz
  rw [← pow_succ, sevenRoot_pow_seven]
  unfold sevenRoot
  rw [← Complex.exp_conj, ← Complex.exp_add]
  have h : conj (2 * (Real.pi : ℂ) * Complex.I / 7) +
      2 * (Real.pi : ℂ) * Complex.I / 7 = 0 := by
    simp only [map_div₀, map_mul, Complex.conj_ofReal, map_ofNat, Complex.conj_I]
    ring
  rw [h, Complex.exp_zero]

/-- Real cosine and sine coordinates of the first two harmonics. -/
noncomputable def sevenVector (k : Fin 7) : Fin 4 → ℝ :=
  ![(sevenWave 1 k).re, (sevenWave 1 k).im,
    (sevenWave 2 k).im, (sevenWave 2 k).re]

theorem conj_sevenWave (m : ℕ) (k : Fin 7) :
    conj (sevenWave m k) = sevenWave (6 * m) k := by
  simp only [sevenWave, map_pow, conj_sevenRoot, ← pow_mul]
  congr 1
  ring

theorem sevenWave_mod (m : ℕ) (k : Fin 7) :
    sevenWave m k = sevenWave (m % 7) k := by
  unfold sevenWave
  rw [pow_eq_pow_mod (k.val * m) sevenRoot_pow_seven,
    pow_eq_pow_mod (k.val * (m % 7)) sevenRoot_pow_seven]
  congr 1
  simp [Nat.mul_mod]

theorem sevenVector_complex (k : Fin 7) (i : Fin 4) :
    (sevenVector k i : ℂ) = sevenComplexVector k i := by
  have h₁ := Complex.add_conj (sevenWave 1 k)
  have h₂ := Complex.sub_conj (sevenWave 1 k)
  have h₃ := Complex.add_conj (sevenWave 2 k)
  have h₄ := Complex.sub_conj (sevenWave 2 k)
  simp only [conj_sevenWave] at h₁ h₂ h₃ h₄
  rw [sevenWave_mod 12 k] at h₃ h₄
  norm_num only [Complex.ofReal_mul, Complex.ofReal_ofNat, Nat.reduceMod] at h₁ h₂ h₃ h₄
  fin_cases i <;> simp only [sevenVector, sevenComplexVector, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val, Fin.reduceFinMk, sevenTerm]
  · linear_combination -h₁ / 2
  · linear_combination (norm := (ring_nf; norm_num [Complex.I_sq])) Complex.I * h₂ / 2
  · linear_combination (norm := (ring_nf; norm_num [Complex.I_sq])) Complex.I * h₄ / 2
  · linear_combination -h₃ / 2

/-- The seven Fourier cubes give a real symmetric decomposition of `N`. -/
theorem hasSymRankLe_ruledNTensor_seven : HasSymRankLe ruledNTensor 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨fun _ => 4 / 21, sevenVector, fun k i j => ?_⟩
  apply Complex.ofReal_injective
  simp only [Complex.ofReal_sum, Complex.ofReal_mul, Complex.ofReal_div,
    Complex.ofReal_ofNat, sevenVector_complex, ← Finset.mul_sum]
  exact sevenComplexVector_moment k i j

/-- The five-variable cubic `N+s(x²+y²+z²+t²)`. -/
noncomputable def g7Tensor : Tensor3 ℝ 5 5 5 :=
  (1 / 6 : ℝ) • symProd3 (fourierBasis 3) (fourierBasis 0) (fourierBasis 0) -
  (1 / 6 : ℝ) • symProd3 (fourierBasis 3) (fourierBasis 1) (fourierBasis 1) +
  (1 / 3 : ℝ) • symProd3 (fourierBasis 2) (fourierBasis 0) (fourierBasis 1) +
  (1 / 6 : ℝ) • (symProd3 (fourierBasis 4) (fourierBasis 0) (fourierBasis 0) +
    symProd3 (fourierBasis 4) (fourierBasis 1) (fourierBasis 1) +
    symProd3 (fourierBasis 4) (fourierBasis 2) (fourierBasis 2) +
    symProd3 (fourierBasis 4) (fourierBasis 3) (fourierBasis 3))

/-- Fourier coordinates with the fifth coordinate `s/2`. -/
noncomputable def sevenShiftedComplexVector (k : Fin 7) : Fin 5 → ℂ :=
  ![sevenTerm (1/2) 1 k + sevenTerm (1/2) 6 k,
    sevenTerm (-Complex.I/2) 1 k + sevenTerm (Complex.I/2) 6 k,
    sevenTerm (-Complex.I/2) 2 k + sevenTerm (Complex.I/2) 5 k,
    sevenTerm (1/2) 2 k + sevenTerm (1/2) 5 k, sevenTerm (1/2) 0 k]

set_option maxHeartbeats 800000 in
theorem sevenShiftedComplexVector_moment (k i j : Fin 5) :
    (g7Tensor k i j : ℂ) = (4 / 21 : ℂ) *
      (∑ l : Fin 7, sevenShiftedComplexVector l i *
        sevenShiftedComplexVector l j * sevenShiftedComplexVector l k) -
      (1 / 6 : ℂ) * ((fourierBasis 4 i : ℂ) * (fourierBasis 4 j : ℂ) *
        (fourierBasis 4 k : ℂ)) := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp only [sevenShiftedComplexVector, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val, Fin.reduceFinMk, add_mul, mul_add, sevenTerm_mul,
      Finset.sum_add_distrib, sum_sevenTerm] <;>
    norm_num [g7Tensor, symProd3, fourierBasis] <;> ring_nf <;>
    norm_num [Complex.I_sq]

/-- The real shifted Fourier forms. -/
noncomputable def sevenShiftedVector (k : Fin 7) : Fin 5 → ℝ :=
  Fin.lastCases (1/2) (sevenVector k)

theorem sevenShiftedVector_complex (k : Fin 7) (i : Fin 5) :
    (sevenShiftedVector k i : ℂ) = sevenShiftedComplexVector k i := by
  refine Fin.lastCases ?_ (fun i => ?_) i
  · change ((1/2 : ℝ) : ℂ) = sevenTerm (1/2) 0 k
    norm_num [sevenTerm, sevenWave]
  · rw [sevenShiftedVector, Fin.lastCases_castSucc, sevenVector_complex]
    fin_cases i <;> rfl

/-- Seven shifted Fourier cubes and the correction `-s³/6`. -/
theorem hasSymRankLe_g7Tensor_eight : HasSymRankLe g7Tensor 8 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨Fin.lastCases (-1/6) (fun _ => 4/21),
    Fin.lastCases (fourierBasis 4) sevenShiftedVector, fun k i j => ?_⟩
  apply Complex.ofReal_injective
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_castSucc, Fin.lastCases_last, Complex.ofReal_add,
    Complex.ofReal_sum, Complex.ofReal_mul, sevenShiftedVector_complex,
    Complex.ofReal_div, Complex.ofReal_neg, Complex.ofReal_ofNat, Complex.ofReal_one]
  rw [← Finset.mul_sum]
  convert sevenShiftedComplexVector_moment k i j using 1; ring

/-- Exponential and trigonometric descriptions of a sampled harmonic agree. -/
theorem sevenWave_exp (m : ℕ) (k : Fin 7) :
    sevenWave m k = Complex.exp ((m * (2 * Real.pi * k.val / 7) : ℝ) * Complex.I) := by
  rw [sevenWave, sevenRoot, ← Complex.exp_mul_natCast]
  congr 1
  push_cast
  ring

/-- The coefficient vectors in the seven-cube formula are exactly Fable's forms. -/
theorem sevenVector_trig (k : Fin 7) : sevenVector k =
    ![Real.cos (2 * Real.pi * k.val / 7), Real.sin (2 * Real.pi * k.val / 7),
      Real.sin (4 * Real.pi * k.val / 7), Real.cos (4 * Real.pi * k.val / 7)] := by
  have h : (2 : ℝ) * (2 * Real.pi * k.val / 7) = 4 * Real.pi * k.val / 7 := by ring
  funext i
  fin_cases i <;> simp only [sevenVector, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val, Fin.reduceFinMk, sevenWave_exp, Complex.exp_ofReal_mul_I_re,
    Complex.exp_ofReal_mul_I_im, Nat.cast_ofNat, Nat.cast_one, one_mul, h]

theorem sum_cos_seven (m : ℕ) (h₁ : 1 ≤ m) (h₆ : m ≤ 6) :
    ∑ k : Fin 7, Real.cos (m * (2 * Real.pi * k.val / 7)) = 0 := by
  have hm : ¬ 7 ∣ m := by omega
  have h := congrArg Complex.re (sum_sevenWave m)
  simp only [hm, ↓reduceIte, Complex.zero_re, Complex.re_sum, sevenWave_exp,
    Complex.exp_ofReal_mul_I_re] at h
  exact h

theorem sum_sin_seven (m : ℕ) (h₁ : 1 ≤ m) (h₆ : m ≤ 6) :
    ∑ k : Fin 7, Real.sin (m * (2 * Real.pi * k.val / 7)) = 0 := by
  have hm : ¬ 7 ∣ m := by omega
  have h := congrArg Complex.im (sum_sevenWave m)
  simp only [hm, ↓reduceIte, Complex.zero_im, Complex.im_sum, sevenWave_exp,
    Complex.exp_ofReal_mul_I_im] at h
  exact h

/-- Check the specified polynomial convention directly. -/
theorem ruledNTensor_polynomial (X : Fin 4 → ℝ) :
    (∑ k, ∑ i, ∑ j, ruledNTensor k i j * X i * X j * X k) =
      X 3 * (X 0 ^ 2 - X 1 ^ 2) + 2 * X 2 * X 0 * X 1 := by
  simp [ruledNTensor, symProd3, fourierBasis, Fin.sum_univ_succ]
  ring

/-- Check the five-variable polynomial convention, with `s` in coordinate four. -/
theorem g7Tensor_polynomial (X : Fin 5 → ℝ) :
    (∑ k, ∑ i, ∑ j, g7Tensor k i j * X i * X j * X k) =
      X 3*(X 0^2-X 1^2)+2*X 2*X 0*X 1+
        X 4*(X 0^2+X 1^2+X 2^2+X 3^2) := by
  simp [g7Tensor, symProd3, fourierBasis, Fin.sum_univ_succ]
  ring

/-- The shifted forms have exactly the `s/2` coefficient of the eight-cube formula. -/
theorem sevenShiftedVector_trig (k : Fin 7) : sevenShiftedVector k =
    ![Real.cos (2 * Real.pi * k.val / 7), Real.sin (2 * Real.pi * k.val / 7),
      Real.sin (4 * Real.pi * k.val / 7), Real.cos (4 * Real.pi * k.val / 7), 1/2] := by
  funext i
  refine Fin.lastCases ?_ (fun i => ?_) i
  · rfl
  · rw [sevenShiftedVector, Fin.lastCases_castSucc, sevenVector_trig]
    fin_cases i <;> rfl

/-- Symmetry also follows directly from the certified seven-cube decomposition. -/
theorem isSymmetric_ruledNTensor : IsSymmetric ruledNTensor :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_ruledNTensor_seven

/-- Symmetry of the five-variable tensor. -/
theorem isSymmetric_g7Tensor : IsSymmetric g7Tensor :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_g7Tensor_eight

end RealComon444
