module

public import WaringEsymm4.ExactCactusRankComplete
public import WaringEsymm4.QuinticExactAllGeSix
public import WaringEsymm4.SexticSevenBorderRankGe46Sealed
public import WaringEsymm4.SexticEightBorderRankGe67Sealed
public import WaringEsymm4.SexticNineGe94Theorem
public import WaringEsymm4.SexticTenGe129Theorem
public import WaringEsymm4.OddBorderRankSharpLandmark
public import WaringEsymm4.SepticGeneralImprovementFinal
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Main Theorems: Waring, Cactus, and Complex Border Waring Ranks of Elementary Symmetric Polynomials

This root module assembles the unconditional main theorems:
- `WaringEsymm4.exactWaringRank_esymm_even` and `WaringEsymm4.exact_waringRank_esymm_odd`:
  exact weighted (and over `ℂ`, unweighted) Waring ranks of `σ_{d, n}` for all `d ≥ 2`, `n ≥ d`,
  over any field `K` of characteristic zero.
- `WaringEsymm4.exact_cactusRank_esymm_all`: matching saturated apolar-scheme (cactus rank) lower
  bounds for all `D ≥ 2`, `n ≥ D`, over any field `K` of characteristic zero.
- `WaringEsymm4.exactBorderWaringRank_esymm_four_complex`: exact complex border Waring rank
  `C(n, 2) + 2` for `σ_{4, n}` (`n ≥ 4`).
- `WaringEsymm4.esymm_five_borderRank_exact_all_ge_six`: exact complex border Waring rank
  `C(n, 2) + n + 1` for `σ_{5, n}` (`n ≥ 6`).
- `WaringEsymm4.esymm_six_borderRank_ge`, `WaringEsymm4.esymm_six_nine_borderRank_ge_94`,
  `WaringEsymm4.esymm_six_ten_borderRank_ge_129`: unconditional complex border Waring rank lower
  bounds for sextics, including `brk_ℂ(σ_{6, 7}) ≥ 46`, `brk_ℂ(σ_{6, 8}) ≥ 67`,
  `brk_ℂ(σ_{6, 9}) ≥ 94` and `brk_ℂ(σ_{6, 10}) ≥ 129`.
- `WaringEsymm4.esymm_eight_borderRank_ge`: uniform quartic-removal bound `brk_ℂ(σ_{8, n}) ≥ C(n, 4) + 14`.
- `WaringEsymm4.esymm_seven_borderRank_ge_of_36`, `WaringEsymm4.esymm_odd_borderRank_eventually_sharp`,
  `WaringEsymm4.esymm_odd_borderRank_asymptotic_exact`: sharp odd-degree complex border rank bounds
  and exact second-order asymptotics.
-/

@[expose] public section

namespace WaringEsymm4

open MvPolynomial

/-- Over any field `K` of characteristic zero, for all `k ≥ 1` and `n ≥ 2 * k`,
the exact weighted Waring rank of `σ_{2k, n}` equals `evenEsymmRank n k`. -/
theorem exactWaringRank_esymm_even {K : Type*} [Field K] [CharZero K] {k n : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactWaringRank (2 * k) (evenEsymmRank n k) (esymm (Fin n) K (2 * k)) := by
  rw [evenEsymmRank_eq_U_even (by omega) hk]
  exact exact_waringRank_esymm_even K hk hn

/-- Over any algebraically closed field `K` of characteristic zero, for all `k ≥ 1` and `n ≥ 2 * k`,
the exact unweighted Waring rank of `σ_{2k, n}` equals `evenEsymmRank n k`. -/
theorem exactWaringRank_esymm_even_algClosed {K : Type*} [Field K] [CharZero K] [IsAlgClosed K]
    {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactUnweightedWaringRank (2 * k) (evenEsymmRank n k) (esymm (Fin n) K (2 * k)) :=
  (exactWaringRank_iff_exactUnweightedWaringRank (by omega)).1 (exactWaringRank_esymm_even hk hn)

/-- Over `ℂ`, for all `k ≥ 1` and `n ≥ 2 * k`, the exact unweighted Waring rank
of `σ_{2k, n}` equals `evenEsymmRank n k`. -/
theorem exactWaringRank_esymm_even_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactUnweightedWaringRank (2 * k) (evenEsymmRank n k) (esymm (Fin n) ℂ (2 * k)) :=
  exactWaringRank_esymm_even_algClosed hk hn

/-- Over `ℂ`, for all `k ≥ 1` and `n ≥ 2 * k + 1`, the exact unweighted Waring rank
of `σ_{2k+1, n}` equals `∑ j ∈ Finset.range (k + 1), Nat.choose n j`. -/
theorem exactWaringRank_esymm_odd_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    ExactUnweightedWaringRank (2 * k + 1) (∑ j ∈ Finset.range (k + 1), Nat.choose n j)
      (esymm (Fin n) ℂ (2 * k + 1)) :=
  (exactWaringRank_iff_exactUnweightedWaringRank (by omega)).1
    (exact_waringRank_esymm_odd ℂ hk hn)

/-- Over `ℂ` and every `n ≥ 4`, the exact complex border Waring rank of `σ_{4, n}`
equals `Nat.choose n 2 + 2`. -/
theorem exactBorderWaringRank_esymm_four_complex {n : ℕ} (hn : 4 ≤ n) :
    ExactBorderWaringRankℂ 4 (Nat.choose n 2 + 2) (esymm (Fin n) ℂ 4) := by
  have hupper : HasUnweightedWaringDecomp 4 (Nat.choose n 2 + 2) (esymm (Fin n) ℂ 4) := by
    simpa [evenEsymmRank_two] using
      (exactWaringRank_esymm_even_complex (k := 2) (by decide) (by omega : 4 ≤ n)).1
  exact ⟨WaringEsymm4.HasUnweightedWaringDecomp.toBorderℂ hupper,
    fun _ hr => not_hasBorderWaringDecompℂ_esymm_four hn hr⟩

/-- Over `ℂ` and every `n ≥ 6`, the exact complex border Waring rank of `σ_{5, n}`
equals `Nat.choose n 2 + n + 1`. -/
theorem exactBorderWaringRank_esymm_five_complex {n : ℕ} (hn : 6 ≤ n) :
    ExactBorderWaringRankℂ 5 (Nat.choose n 2 + n + 1) (esymm (Fin n) ℂ 5) :=
  esymm_five_borderRank_exact_all_ge_six hn

end WaringEsymm4
