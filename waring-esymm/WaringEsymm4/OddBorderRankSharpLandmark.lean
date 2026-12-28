module
public import WaringEsymm4.OddBorderRankComplete
public import WaringEsymm4.OddBorderRankSharp
import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem
import WaringEsymm4.GeneralUpperBounds
import all WaringEsymm4.OddBorderRankNormalizedGrowth
/-! W19 sharp odd border bounds. Implementation imports reuse the checked
finite-to-upward-closed bridge and polynomial dimension estimates. -/
@[expose] public section
namespace WaringEsymm4
open BorderApolarity QModule
open scoped Classical
private theorem sharp_ge_budget {k n r C : ℕ} (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n) (hC : Nat.choose n (k - 1) - 1 ≤ C)
    (hb : HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1))) :
    Nat.choose n k + sharpOddBonus k n (ballotCutoff k n C) ≤ r := by
  classical
  by_cases hr : Nat.choose n k + Nat.choose n (k - 1) ≤ r
  · exact (Nat.add_le_add_left (sharpOddBonus_le_choose_prev hk hn _) _).trans hr
  have hsf : Fintype.card {a : ExpDeg n k // isSquarefreeExp a} = Nat.choose n k :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by omega))).trans (card_kSub _ _)
  have htotal := Fintype.card_subtype_compl (@isSquarefreeExp n k)
  rw [hsf] at htotal
  have hle := Fintype.card_subtype_le (@isSquarefreeExp n k)
  rw [hsf] at hle
  have hprev := squarefree_prev_le_nonsquarefree (n := n) hk
  have hdim : r ≤ Fintype.card (OrderedExp n k) := by
    change r ≤ Fintype.card (ExpDeg n k); omega
  obtain ⟨I, L, hI, hdimI, ha, hL, hmul, _, hM, _⟩ :=
    exists_exactHilbert_initial_Q_monomial_ideal (D := k + 2) hb
  let F (m : Fin (k + 3)) := squarefreeLeadingFamily (I m)
  have hF (m : Fin (k + 3)) : F m ⊆ leadingSquarefreeApolar n (2 * k + 1) m.val :=
    squarefreeLeadingFamily_subset_apolar (I m) (ha m (by have := m.isLt; omega))
  have hp (m : Fin (k + 3)) (hm : k ≤ m.val) :
      (survivors (layer n m.val) (generated L)).card + Nat.choose n m.val = r + (F m).card := by
    rw [generated_card L hmul m, hM]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (I m)
    rw [hdimI, Nat.min_eq_left (hdim.trans (orderedExp_card_mono (by omega) hm))] at hid
    exact hid
  have hFk : F ⟨k, by omega⟩ = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro S hS
    have hh := hF ⟨k, by omega⟩ hS
    rw [low_leading_empty (by omega) hn] at hh
    exact Finset.notMem_empty S hh
  have hbase := hp ⟨k, by omega⟩ (by change k ≤ k; omega)
  rw [hFk, Finset.card_empty, add_zero] at hbase
  change (survivors (layer n k) (generated L)).card + Nat.choose n k = r at hbase
  have hkr : Nat.choose n k ≤ r := by omega
  let c := r - Nat.choose n k
  have hrc : Nat.choose n k + c = r := Nat.add_sub_of_le hkr
  let a : Fin (k + 3) := ⟨k + 1, by omega⟩
  let b : Fin (k + 3) := ⟨k + 2, by omega⟩
  let E := ballotFamily n (2 * k + 1) (k + 1)
  let E' := ballotFamily n (2 * k + 1) (k + 2)
  have hBE : F a ⊆ E := by
    rw [show E = leadingSquarefreeApolar n (2 * k + 1) (k + 1) from
      (leadingSquarefreeApolar_eq_ballotFamily (by omega) (by omega) hn).symm]
    exact hF a
  have hEE : upperShadow (k + 1) E = E' := by
    ext S
    simp only [upperShadow, Finset.mem_filter, Finset.mem_powersetCard,
      Finset.subset_univ, true_and]
    exact (ballotFamily_upperShadow (by omega) (by omega) hn S).symm
  have hc : E.card + Nat.choose n k = Nat.choose n (k + 1) := by
    simpa only [show 2 * k + 1 - (k + 1) = k by omega] using
      (ballot_card_add (n := n) (D := 2 * k + 1) (d := k + 1) (by omega) (by omega) hn)
  have hc' : E'.card + Nat.choose n (k - 1) = Nat.choose n (k + 2) := by
    simpa only [show 2 * k + 1 - (k + 2) = k - 1 by omega] using
      (ballot_card_add (n := n) (D := 2 * k + 1) (d := k + 2) (by omega) (by omega) hn)
  have hpa := hp a (by dsimp [a]; omega)
  have hpb := hp b (by dsimp [b]; omega)
  change (survivors (layer n (k + 1)) (generated L)).card + Nat.choose n (k + 1) = r + (F a).card at hpa
  change (survivors (layer n (k + 2)) (generated L)).card + Nat.choose n (k + 2) = r + (F b).card at hpb
  rw [← hrc] at hpa hpb
  have hbudget : (E \ F a).card ≤ C := by
    rw [Finset.card_sdiff_of_subset hBE]
    have := Finset.card_le_card hBE
    omega
  have hh := odd_sharp_bound_of_compatible_layers_with_budget hk hn
    (generated L) (generated_upper L) (F a) E (F b) E' hBE rfl hEE
    (squarefreeLeadingFamily_upperShadow _ _ (fun i p hp => hI a (by dsimp [a]; omega) i p hp))
    hc hc' hpa hpb hbudget
  simpa only [hrc] using hh

/-- (T): the inverse-binomial bound for every admissible odd degree. -/
public theorem esymm_odd_borderRank_sharp_ge {k n r : ℕ} (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1))) :
    Nat.choose n k + sharpOddBonus k n (ballotCutoff k n (sharpOddBudget k n)) ≤ r := by
  apply sharp_ge_budget hk hn _ hb
  have : Nat.choose n (k - 1) ≤ sharpOddBudget k n :=
    Finset.single_le_sum (fun j _ => Nat.zero_le (Nat.choose n j))
      (Finset.mem_range.mpr (by omega))
  omega

/-- (R): the closed radical weakening of (T). -/
public theorem esymm_odd_borderRank_radical_ge {k n r : ℕ} (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1))) :
    Nat.choose n k + sharpOddBonus k n (sharpOddRadical k n (sharpOddBudget k n)) ≤ r :=
  (Nat.add_le_add_left (sharpOddBonus_radical_le hk (by omega)) _).trans
    (esymm_odd_borderRank_sharp_ge hk hn hb)

public theorem esymm_five_borderRank_ge_of_nine {n r : ℕ} (hn : 9 ≤ n)
    (hb : HasBorderWaringDecompℂ 5 r (MvPolynomial.esymm (Fin n) ℂ 5)) : Nat.choose n 2 + (n - 2) ≤ r :=
  (Nat.add_le_add_left (odd_sharp_k2_ge_nine hn) _).trans
    (sharp_ge_budget (by omega) (by omega)
      (by simp only [Nat.reduceSub, Nat.choose_one_right]; omega) hb)

public theorem esymm_seven_borderRank_ge_of_36 {n r : ℕ} (hn : 36 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) : Nat.choose n 3 + n * (n - 5) / 2 ≤ r :=
  (Nat.add_le_add_left (odd_sharp_k3_ge_36 hn) _).trans
    (sharp_ge_budget (by omega) (by omega) (by exact le_rfl) hb)

/-- (T∞): eventually the sharp bound is exactly normalized growth. -/
public theorem esymm_odd_borderRank_eventually_sharp (k : ℕ) (hk : 2 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀, ∀ r,
      HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) →
      Nat.choose n k + ceilDiv (k * (Nat.choose n k - Nat.choose n (k - 1))) (n - 1) ≤ r := by
  obtain ⟨N, hN⟩ := odd_sharp_eventual_bonus k hk
  refine ⟨max N (2 * k + 1), ?_⟩
  intro n hn r hb
  simpa only [hN n (by omega)] using esymm_odd_borderRank_sharp_ge hk (by omega) hb

/-- (A): the actual border rank is bounded above by the odd Waring sum;
its bonus is n^(k-1)/(k-1)! with an explicit-order error O_k(n^(k-2)). -/
public theorem esymm_odd_borderRank_asymptotic_exact (k : ℕ) (hk : 2 ≤ k) :
    ∃ C N₀ : ℕ, ∀ n ≥ N₀, ∃ r : ℕ,
      ExactBorderWaringRankℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) ∧
      r ≤ ∑ j ∈ Finset.range (k + 1), Nat.choose n j ∧
      (k - 1).factorial * (r - Nat.choose n k) ≤ n ^ (k - 1) + C * n ^ (k - 2) ∧
      n ^ (k - 1) ≤ (k - 1).factorial * (r - Nat.choose n k) + C * n ^ (k - 2) := by
  classical
  obtain ⟨C, N, hN⟩ := odd_sharp_asymptotic_sandwich k hk
  refine ⟨C, max N (2 * k + 1), ?_⟩
  intro n hn
  have hu : U_odd n (k + 1) = Nat.choose n k + sharpOddBudget k n := by
    simp [U_odd, sharpOddBudget, Finset.sum_range_succ, Nat.add_comm]
  have hupper : HasBorderWaringDecompℂ (2 * k + 1) (U_odd n (k + 1))
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) := by
    simpa only [show 2 * (k + 1) - 1 = 2 * k + 1 by omega] using
      hasBorderWaringDecompℂ_esymm_odd_general (k + 1) n (by omega) (by omega)
  have hex : ∃ r, HasBorderWaringDecompℂ (2 * k + 1) r
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) := ⟨_, hupper⟩
  have hb := Nat.find_spec hex
  have hr := Nat.find_min' hex hupper
  have hl := esymm_odd_borderRank_sharp_ge hk (by omega) hb
  have hs := hN n (by omega) (Nat.find hex - Nat.choose n k)
    (by omega) (by rw [hu] at hr; omega)
  exact ⟨Nat.find hex, ⟨hb, fun s hs => Nat.find_min hex hs⟩, hr, hs⟩

end WaringEsymm4
