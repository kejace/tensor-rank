module

public import BMAsymptotics.TangentBlockLinearAlgebra
public import BMAsymptotics.TensorRankDimensionLower
public import TensorRankCore.Tensor3.BMAmplification
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-!
# Explicit Buczyński–Michałek bounds

A real regular seed in each format `3m` gives integral amplified bounds,
explicit error constants, and two-sided bounds on the exact maximal rank.
The seed existence statement is an explicit hypothesis throughout.
-/

@[expose] public section
noncomputable section
namespace BMAsymptotics

open TensorRankCore

/-- Seed scale, chosen just above the square root. -/
def bmParamM (n : ℕ) : ℕ := Nat.sqrt n + 1

/-- Cubical seed format. -/
def bmParamS (n : ℕ) : ℕ := 3 * bmParamM n

/-- Integral ceiling of the required amplification factor. -/
def bmParamK (n : ℕ) : ℕ := (n + bmParamS n - 1) / bmParamS n

/-- The exact integral amplified rank bound. -/
def bmUpperNat (n : ℕ) : ℕ :=
  (3 * (bmParamM n) ^ 2 + 2 * bmParamM n) * ((bmParamK n) ^ 2 + bmParamK n)

private theorem param_pos (n : ℕ) : 1 ≤ bmParamM n ∧ 0 < bmParamS n := by
  simp [bmParamM, bmParamS]

private theorem param_cover (n : ℕ) : n ≤ bmParamK n * bmParamS n := by
  have hs := (param_pos n).2
  have h := Nat.mod_lt (n + bmParamS n - 1) hs
  have he := Nat.mod_add_div (n + bmParamS n - 1) (bmParamS n)
  have he' : n + bmParamS n - 1 + 1 = n + bmParamS n := by omega
  unfold bmParamK
  nlinarith [he']

private theorem param_k_pos (n : ℕ) (hn : 1 ≤ n) : 1 ≤ bmParamK n := by
  have h := param_cover n
  by_contra hk
  have : bmParamK n = 0 := by omega
  simp [this] at h
  omega

/-- Amplification followed by coordinate projection, over the reals. -/
theorem bm_maxRankLe_real_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    (n : ℕ) (hn : 1 ≤ n) : MaxRankLe ℝ n n n (bmUpperNat n) := by
  obtain ⟨x, hx⟩ := hSeed (bmParamM n) (param_pos n).1
  have h := bm_amplification_real x hx (bmParamK n) (param_k_pos n hn)
  have hc := param_cover n
  apply maxRankLe_mono_format hc hc hc
  simpa [bmUpperNat, bmParamS, pow_two, Nat.mul_assoc] using h

/-- The same real seed bounds complex tensor rank. -/
theorem bm_maxRankLe_complex_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    (n : ℕ) (hn : 1 ≤ n) : MaxRankLe ℂ n n n (bmUpperNat n) := by
  obtain ⟨x, hx⟩ := hSeed (bmParamM n) (param_pos n).1
  have h := bm_amplification_complex x hx (bmParamK n) (param_k_pos n hn)
  have hc := param_cover n
  apply maxRankLe_mono_format hc hc hc
  simpa [bmUpperNat, bmParamS, pow_two, Nat.mul_assoc] using h

/-- Transfer of the amplified bound to every real closed field. -/
theorem bm_maxRankLe_realClosed_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    {R : Type*} [Field R] [IsRealClosed R]
    (n : ℕ) (hn : 1 ≤ n) : MaxRankLe R n n n (bmUpperNat n) := by
  obtain ⟨x, hx⟩ := hSeed (bmParamM n) (param_pos n).1
  have h := bm_amplification_realClosed R x hx (bmParamK n) (param_k_pos n hn)
  have hc := param_cover n
  apply maxRankLe_mono_format hc hc hc
  simpa [bmUpperNat, bmParamS, pow_two, Nat.mul_assoc] using h

private theorem param_k_mul_le (n : ℕ) :
    bmParamK n * bmParamS n ≤ n + bmParamS n := by
  have h := Nat.div_mul_le_self (n + bmParamS n - 1) (bmParamS n)
  exact h.trans (Nat.sub_le _ _)

/-- A polynomial form of the termwise amplification estimate. -/
private theorem amplification_estimate (N m k t : ℝ)
    (hN : 1 ≤ N) (hm : 0 < m) (hk : 0 ≤ k)
    (ht : 1 ≤ t) (htt : t ^ 2 = N) (htm : t ≤ m) (hmt : m ≤ t + 1)
    (hkN : k * (3 * m) ≤ N + 3 * m) :
    (3 * m ^ 2 + 2 * m) * (k ^ 2 + k) ≤
      N ^ 2 / 3 + (29 / 9 : ℝ) * N * t + 27 * N + 10 := by
  let q := N / (3 * m)
  have hq : 0 ≤ q := div_nonneg (by linarith) (by positivity)
  have hqeq : 3 * m * q = N := mul_div_cancel₀ N (by positivity)
  have hkq : k ≤ q + 1 := by nlinarith
  have hqt : q ≤ t / 3 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr htm) (by linarith : 0 ≤ t)]
  have hkk : k ^ 2 + k ≤ q ^ 2 + 3 * q + 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hkq) (by linarith : 0 ≤ q + 1 + k)]
  have hmain := mul_le_mul_of_nonneg_left hkk
    (by positivity : 0 ≤ 3 * m ^ 2 + 2 * m)
  have hid : (3 * m ^ 2 + 2 * m) * (q ^ 2 + 3 * q + 2) =
      N ^ 2 / 3 + 2 / 3 * N * q + 3 * m * N + 2 * N + 6 * m ^ 2 + 4 * m := by
    rw [← hqeq]
    ring
  rw [hid] at hmain
  have h1 : 2 / 3 * N * q ≤ 2 / 9 * N * t := by
    nlinarith [mul_nonneg (by linarith : 0 ≤ N) (sub_nonneg.mpr hqt)]
  have h2 : 3 * m * N ≤ 3 * N * t + 3 * N := by
    nlinarith [mul_nonneg (by linarith : 0 ≤ N) (sub_nonneg.mpr hmt)]
  have h3 : 6 * m ^ 2 ≤ 6 * N + 12 * t + 6 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hmt) (by linarith : 0 ≤ t + 1 + m)]
  have h4 : 4 * m ≤ 4 * t + 4 := by linarith
  have htN : t ≤ N := by nlinarith
  linarith

/-- Explicit real-valued upper bound for the integral amplification bound. -/
theorem bmUpperNat_le_asymptotic (n : ℕ) (hn : 1 ≤ n) :
    (bmUpperNat n : ℝ) ≤ (n : ℝ) ^ 2 / 3 +
      (29 / 9 : ℝ) * (n : ℝ) * Real.sqrt (n : ℝ) + 27 * (n : ℝ) + 10 := by
  have hN : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hm : (0 : ℝ) < bmParamM n := by exact_mod_cast (param_pos n).1
  have ht : (1 : ℝ) ≤ Real.sqrt (n : ℝ) := Real.one_le_sqrt.mpr hN
  have htm : Real.sqrt (n : ℝ) ≤ (bmParamM n : ℝ) := by
    simpa [bmParamM] using (Real.real_sqrt_le_nat_sqrt_succ (a := n))
  have hmt : (bmParamM n : ℝ) ≤ Real.sqrt (n : ℝ) + 1 := by
    simpa [bmParamM] using add_le_add_right (Real.nat_sqrt_le_real_sqrt (a := n)) 1
  have hkN : (bmParamK n : ℝ) * (3 * (bmParamM n : ℝ)) ≤
      (n : ℝ) + 3 * (bmParamM n : ℝ) := by
    exact_mod_cast param_k_mul_le n
  have h := amplification_estimate (n : ℝ) (bmParamM n) (bmParamK n)
    (Real.sqrt (n : ℝ)) hN hm (Nat.cast_nonneg _) ht
    (Real.sq_sqrt (Nat.cast_nonneg n)) htm hmt hkN
  simpa [bmUpperNat, Nat.cast_add, Nat.cast_mul, Nat.cast_pow] using h

/-- A single `n √n` error term, with an explicit constant. -/
theorem bmUpperNat_sub_third_sq_le (n : ℕ) (hn : 1 ≤ n) :
    (bmUpperNat n : ℝ) - (n : ℝ) ^ 2 / 3 ≤
      (362 / 9 : ℝ) * (n : ℝ) * Real.sqrt (n : ℝ) := by
  have h := bmUpperNat_le_asymptotic n hn
  have hN : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have ht : (1 : ℝ) ≤ Real.sqrt (n : ℝ) := Real.one_le_sqrt.mpr hN
  have hNt : (n : ℝ) ≤ (n : ℝ) * Real.sqrt (n : ℝ) := by nlinarith
  nlinarith

/-- The least uniform rank bound, which exists by coordinate decomposition. -/
def exactMaxRankNat (K : Type*) [CommRing K] (n : ℕ) : ℕ := by
  classical
  exact Nat.find ⟨n ^ 2, maxRankLe_trivial_sq K n⟩

/-- Every tensor has rank at most the exact maximal rank. -/
theorem exactMaxRankNat_spec (K : Type*) [CommRing K] (n : ℕ) :
    MaxRankLe K n n n (exactMaxRankNat K n) := by
  classical
  exact Nat.find_spec ⟨n ^ 2, maxRankLe_trivial_sq K n⟩

/-- Every uniform bound dominates the exact maximal rank. -/
theorem exactMaxRankNat_le_of_maxRankLe {K : Type*} [CommRing K] {n r : ℕ}
    (h : MaxRankLe K n n n r) : exactMaxRankNat K n ≤ r := by
  classical
  exact Nat.find_min' ⟨n ^ 2, maxRankLe_trivial_sq K n⟩ h

/-- Failure of a uniform bound gives a strict lower bound on maximal rank. -/
theorem lt_exactMaxRankNat_of_not_maxRankLe {K : Type*} [CommRing K] {n r : ℕ}
    (h : ¬ MaxRankLe K n n n r) : r < exactMaxRankNat K n := by
  by_contra hr
  exact h (fun T => hasRankLe_mono (exactMaxRankNat_spec K n T) (by omega))

/-- Any failed uniform bound is at most the exact maximal rank. -/
theorem le_exactMaxRankNat_of_not_maxRankLe {K : Type*} [CommRing K] {n r : ℕ}
    (h : ¬ MaxRankLe K n n n r) : r ≤ exactMaxRankNat K n :=
  (lt_exactMaxRankNat_of_not_maxRankLe h).le

/-- Uniform bounds are characterized by the least uniform bound. -/
theorem maxRankLe_iff_exactMaxRankNat_le {K : Type*} [CommRing K] {n r : ℕ} :
    MaxRankLe K n n n r ↔ exactMaxRankNat K n ≤ r :=
  ⟨exactMaxRankNat_le_of_maxRankLe,
    fun h T => hasRankLe_mono (exactMaxRankNat_spec K n T) h⟩

private theorem dimension_lower_cast {n r : ℕ} (hn : 1 ≤ n)
    (h : n ^ 3 ≤ r * (3 * n - 2)) :
    (n : ℝ) ^ 2 / 3 ≤ (r : ℝ) ∧
      (n : ℝ) ^ 3 / (3 * (n : ℝ) - 2) ≤ (r : ℝ) := by
  have hN : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hsub : 2 ≤ 3 * n := by omega
  have hc : (n : ℝ) ^ 3 ≤ (r : ℝ) * (3 * (n : ℝ) - 2) := by
    have hc := (Nat.cast_le (α := ℝ)).mpr h
    simpa only [Nat.cast_pow, Nat.cast_mul, Nat.cast_sub hsub, Nat.cast_ofNat] using hc
  have hmul : (n : ℝ) * (n : ℝ) ^ 2 ≤ (n : ℝ) * (3 * (r : ℝ)) := by
    nlinarith [Nat.cast_nonneg (α := ℝ) r]
  have hs : (n : ℝ) ^ 2 ≤ 3 * (r : ℝ) :=
    (mul_le_mul_iff_right₀ (by linarith : (0 : ℝ) < n)).mp hmul
  constructor
  · linarith
  · exact (div_le_iff₀ (by linarith : (0 : ℝ) < 3 * (n : ℝ) - 2)).mpr hc

/-- The sharper dimension-count lower bound over the reals. -/
theorem exactMaxRankNat_real_lower (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 3 / (3 * (n : ℝ) - 2) ≤ (exactMaxRankNat ℝ n : ℝ) :=
  (dimension_lower_cast hn (maxRankLe_real_lower hn (exactMaxRankNat_spec ℝ n))).2

/-- The sharper dimension-count lower bound over the complexes. -/
theorem exactMaxRankNat_complex_lower (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 3 / (3 * (n : ℝ) - 2) ≤ (exactMaxRankNat ℂ n : ℝ) :=
  (dimension_lower_cast hn (maxRankLe_complex_lower hn (exactMaxRankNat_spec ℂ n))).2

/-- The sharper dimension-count lower bound over every real closed field. -/
theorem exactMaxRankNat_realClosed_lower {R : Type*} [Field R] [IsRealClosed R]
    (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 3 / (3 * (n : ℝ) - 2) ≤ (exactMaxRankNat R n : ℝ) :=
  (dimension_lower_cast hn (maxRankLe_realClosed_lower hn (exactMaxRankNat_spec R n))).2

/-- Two-sided Buczyński–Michałek estimate over the reals. -/
theorem bm_asymptotic_real_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 2 / 3 ≤ (exactMaxRankNat ℝ n : ℝ) ∧
      (exactMaxRankNat ℝ n : ℝ) ≤ (n : ℝ) ^ 2 / 3 +
        (29 / 9 : ℝ) * (n : ℝ) * Real.sqrt (n : ℝ) + 27 * (n : ℝ) + 10 := by
  refine ⟨(dimension_lower_cast hn
    (maxRankLe_real_lower hn (exactMaxRankNat_spec ℝ n))).1, ?_⟩
  have h := exactMaxRankNat_le_of_maxRankLe (bm_maxRankLe_real_of_seed hSeed n hn)
  exact (Nat.cast_le.mpr h).trans (bmUpperNat_le_asymptotic n hn)

/-- Two-sided Buczyński–Michałek estimate over the complexes. -/
theorem bm_asymptotic_complex_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 2 / 3 ≤ (exactMaxRankNat ℂ n : ℝ) ∧
      (exactMaxRankNat ℂ n : ℝ) ≤ (n : ℝ) ^ 2 / 3 +
        (29 / 9 : ℝ) * (n : ℝ) * Real.sqrt (n : ℝ) + 27 * (n : ℝ) + 10 := by
  refine ⟨(dimension_lower_cast hn
    (maxRankLe_complex_lower hn (exactMaxRankNat_spec ℂ n))).1, ?_⟩
  have h := exactMaxRankNat_le_of_maxRankLe (bm_maxRankLe_complex_of_seed hSeed n hn)
  exact (Nat.cast_le.mpr h).trans (bmUpperNat_le_asymptotic n hn)

/-- Two-sided Buczyński–Michałek estimate over every real closed field. -/
theorem bm_asymptotic_realClosed_of_seed
    (hSeed : ∀ m : ℕ, 1 ≤ m → ∃ x : FactorSpace ℝ (3*m) (3*m) (3*m) (3*m*m+2*m),
      Function.Surjective (addMapDerivLin x))
    {R : Type*} [Field R] [IsRealClosed R] (n : ℕ) (hn : 1 ≤ n) :
    (n : ℝ) ^ 2 / 3 ≤ (exactMaxRankNat R n : ℝ) ∧
      (exactMaxRankNat R n : ℝ) ≤ (n : ℝ) ^ 2 / 3 +
        (29 / 9 : ℝ) * (n : ℝ) * Real.sqrt (n : ℝ) + 27 * (n : ℝ) + 10 := by
  refine ⟨(dimension_lower_cast hn
    (maxRankLe_realClosed_lower hn (exactMaxRankNat_spec R n))).1, ?_⟩
  have h := exactMaxRankNat_le_of_maxRankLe
    (bm_maxRankLe_realClosed_of_seed hSeed (R := R) n hn)
  exact (Nat.cast_le.mpr h).trans (bmUpperNat_le_asymptotic n hn)

end BMAsymptotics
