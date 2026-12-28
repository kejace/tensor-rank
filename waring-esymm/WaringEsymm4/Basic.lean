module

public import TensorRankCore.SymmetricTensor.Waring
public import Mathlib.Data.Nat.Choose.Basic

/-!
# Shared definitions and rank formulas for elementary symmetric polynomials

Re-exports the domain-independent Waring decomposition and multinomial-coefficient API from
`TensorRankCore.SymmetricTensor.Waring`, and defines the elementary-symmetric rank formulas
`evenEsymmRank` and `parityBinomSum`.
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial

export TensorRankCore
  (linearForm HasWaringDecomp ExactWaringRank HasUnweightedWaringDecomp ExactUnweightedWaringRank
    hasWaringDecomp_iff_hasUnweightedWaringDecomp exactWaringRank_iff_exactUnweightedWaringRank
    coeff_X_mul_eq coeff_linearForm_pow_eq_zero_of_sum_ne factorial_mul_coeff_linearForm_pow
    indicatorFinsupp indicatorFinsupp_apply indicatorFinsupp_eq_iff coeff_esymm_eq esymm_ne_zero)

/-! ### Exact rank formula and parity binomial sum -/

/-- Exact Waring rank formula for even-degree elementary symmetric polynomials `σ_{2k, n}`
(`k ≥ 2`, `n ≥ 2k`): `Nat.choose n k + 2 * ∑ i ∈ Finset.range (k - 1), Nat.choose (n - 1) i`. -/
def evenEsymmRank (n k : ℕ) : ℕ :=
  Nat.choose n k + 2 * ∑ i ∈ Finset.range (k - 1), Nat.choose (n - 1) i

/-- Alternating-parity binomial sum `P_t(n) = ∑_{a ≥ 0, t - 2a ≥ 0} C(n, t - 2a)`. -/
def parityBinomSum (n : ℕ) : ℕ → ℕ
  | 0 => 1
  | 1 => n
  | t + 2 => Nat.choose n (t + 2) + parityBinomSum n t

/-- By summing Pascal's identity along one parity, `P_t(n) = ∑_{i = 0}^{t} C(n - 1, i)`
for every `n ≥ 1` and `t : ℕ`. -/
lemma parityBinomSum_eq_sum_choose {n : ℕ} (hn : 1 ≤ n) :
    ∀ t : ℕ, parityBinomSum n t = ∑ i ∈ Finset.range (t + 1), Nat.choose (n - 1) i
  | 0 => by simp [parityBinomSum]
  | 1 => by
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      simp [parityBinomSum, Finset.sum_range_succ]
      omega
  | t + 2 => by
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have ih := parityBinomSum_eq_sum_choose hn t
      simp only [parityBinomSum, Nat.add_sub_cancel] at ih ⊢
      rw [ih]
      have h1 : ∑ i ∈ Finset.range (t + 2 + 1), Nat.choose m i =
          (∑ i ∈ Finset.range (t + 1), Nat.choose m i) + Nat.choose m (t + 1) +
            Nat.choose m (t + 2) := by
        rw [Finset.sum_range_succ, Finset.sum_range_succ]
      rw [h1, show t + 2 = (t + 1) + 1 by omega, Nat.choose_succ_succ]
      simp only [Nat.succ_eq_add_one]
      omega

/-- Connection between `evenEsymmRank n k` and `parityBinomSum n (k - 2)` for `k ≥ 2, n ≥ 1`. -/
lemma evenEsymmRank_eq_choose_add_two_mul_parity {n k : ℕ} (hk : 2 ≤ k) (hn : 1 ≤ n) :
    evenEsymmRank n k = Nat.choose n k + 2 * parityBinomSum n (k - 2) := by
  unfold evenEsymmRank
  rw [parityBinomSum_eq_sum_choose hn (k - 2)]
  have hsub : k - 2 + 1 = k - 1 := by omega
  rw [hsub]

/-- Quartic specialization: `evenEsymmRank n 2 = Nat.choose n 2 + 2`. -/
lemma evenEsymmRank_two (n : ℕ) : evenEsymmRank n 2 = Nat.choose n 2 + 2 := by
  simp [evenEsymmRank]

/-- Sextic specialization: `evenEsymmRank n 3 = Nat.choose n 3 + 2 * n` for `n ≥ 1`. -/
lemma evenEsymmRank_three {n : ℕ} (hn : 1 ≤ n) : evenEsymmRank n 3 = Nat.choose n 3 + 2 * n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp [evenEsymmRank, Finset.sum_range_succ]
  omega

/-- Equivalent binomial-sum form: `evenEsymmRank n k + C(n - 1, k - 1) = ∑_{i=0}^k C(n, i)`
for all `k ≥ 2` and `n ≥ 1`. -/
lemma evenEsymmRank_add_choose_eq_sum_choose {n k : ℕ} (hk : 2 ≤ k) (hn : 1 ≤ n) :
    evenEsymmRank n k + Nat.choose (n - 1) (k - 1) =
      ∑ i ∈ Finset.range (k + 1), Nat.choose n i := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hsum : ∀ t : ℕ,
      (∑ i ∈ Finset.range (t + 1), Nat.choose (m + 1) i) =
        2 * (∑ i ∈ Finset.range t, Nat.choose m i) + Nat.choose m t := by
    intro t
    induction t with
    | zero => simp
    | succ t ih =>
      rw [Finset.sum_range_succ, ih, Finset.sum_range_succ, Nat.choose_succ_succ]
      simp only [Nat.succ_eq_add_one]
      omega
  rw [hsum k]
  unfold evenEsymmRank
  obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k - 2, by omega⟩
  have hsub : t + 2 - 1 = t + 1 := by omega
  simp only [Nat.add_sub_cancel, hsub]
  have hsr : ∑ i ∈ Finset.range (t + 2), Nat.choose m i =
      (∑ i ∈ Finset.range (t + 1), Nat.choose m i) + Nat.choose m (t + 1) :=
    Finset.sum_range_succ _ _
  have hch : Nat.choose (m + 1) (t + 2) = Nat.choose m (t + 1) + Nat.choose m (t + 2) := by
    simpa [Nat.succ_eq_add_one] using Nat.choose_succ_succ m (t + 1)
  rw [hsr, hch]
  omega

end WaringEsymm4
