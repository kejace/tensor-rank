module

public import WaringEsymm4.QuinticConstantOneBound
public import WaringEsymm4.OddBorderRankComplete
public import WaringEsymm4.OddBorderRankSharp
public import WaringEsymm4.QuinticExact22Landmark
public import WaringEsymm4.ExactWaringAllKN

import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem
import all WaringEsymm4.OddBorderRankNormalizedGrowth
import all WaringEsymm4.OddBorderRankSharp

/-! W20: the unconditional constant-one quintic border-rank sandwich for n ≥ 11.
The six-variable endpoint is recorded separately; dimensions 7–10 are not asserted. -/

@[expose] public section
namespace WaringEsymm4
open BorderApolarity QModule MvPolynomial QuinticConstantOne
open scoped Classical

private theorem constant_one_cutoff {n : ℕ} (hn : 11 ≤ n) :
    ballotCutoff 2 n (n + 1) ≤ (n - 1) / 2 := by
  apply Finset.sup_le
  intro w hw
  obtain ⟨_, htail⟩ := Finset.mem_filter.mp hw
  change w ≤ (n - 1) / 2
  by_contra h
  have hw6 : 6 ≤ w := by omega
  have hnw : n ≤ 2 * w := by omega
  have h2 := choose_two_mul (w + 1)
  have h3 := choose_three_mul (w + 1)
  have hs : w - 1 + 1 = w := by omega
  have he : w + 1 - 1 = w := by omega
  have he' : w + 1 - 2 = w - 1 := by omega
  rw [he] at h2 h3
  rw [he'] at h3
  have hge : Nat.choose (w + 1) 2 ≤ Nat.choose (w + 1) 3 := by nlinarith
  have hd := Nat.sub_add_cancel hge
  simp only [ballotTailCount, show ¬w + 1 ≤ 2 * 2 + 1 by omega, ite_false] at htail
  have hgap : 6 * (2 * w + 2) ≤ (w + 1) * w * (w - 4) := by
    have hz : w - 6 + 6 = w := by omega
    generalize w - 6 = z at *
    have he4 : w - 4 = z + 2 := by omega
    rw [he4, show w = z + 6 by omega]
    nlinarith [Nat.zero_le (z ^ 3), Nat.zero_le (z ^ 2)]
  have hs4 : w - 4 + 4 = w := by omega
  nlinarith

/-- Every complex border decomposition of the elementary quintic has at least
`choose n 2 + n` summands once `n ≥ 11`. -/
public theorem esymm_five_borderRank_ge_of_eleven {n r : ℕ} (hn : 11 ≤ n)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5)) :
    Nat.choose n 2 + n ≤ r := by
  classical
  by_contra! hr
  have hb := hb.pad (by decide) (show r ≤ Nat.choose n 2 + n - 1 by omega)
  suffices ∀ r, r = Nat.choose n 2 + n - 1 →
      HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5) → False by
    exact this _ rfl hb
  intro r hr hb
  let k : ℕ := 2
  have hk : 2 ≤ k := by decide
  have hn' : 2 * k + 1 ≤ n := by dsimp [k]; omega
  have hsf : Fintype.card {a : ExpDeg n k // isSquarefreeExp a} = Nat.choose n k :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by omega))).trans (card_kSub _ _)
  have htotal := Fintype.card_subtype_compl (@isSquarefreeExp n k)
  rw [hsf] at htotal
  have hle := Fintype.card_subtype_le (@isSquarefreeExp n k)
  rw [hsf] at hle
  have hprev := squarefree_prev_le_nonsquarefree (n := n) hk
  have hdim : r ≤ Fintype.card (OrderedExp n k) := by
    change r ≤ Fintype.card (ExpDeg n k)
    simp only [k, Nat.reduceSub, Nat.choose_one_right] at hprev htotal hle ⊢
    omega
  obtain ⟨I, L, hI, hdimI, ha, hL, hmul, _, hM, _⟩ :=
    exists_exactHilbert_initial_Q_monomial_ideal (D := k + 2) hb
  let F (m : Fin (k + 3)) := squarefreeLeadingFamily (I m)
  have hF (m : Fin (k + 3)) : F m ⊆ leadingSquarefreeApolar n (2 * k + 1) m.val :=
    squarefreeLeadingFamily_subset_apolar (I m) (ha m (by have := m.isLt; omega))
  have hp (m : Fin (k + 3)) (hm : k ≤ m.val) :
      (survivors (layer n m.val) (generated L)).card + Nat.choose n m.val =
        r + (F m).card := by
    rw [generated_card L hmul m, hM]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (I m)
    rw [hdimI, Nat.min_eq_left (hdim.trans (orderedExp_card_mono (by omega) hm))] at hid
    exact hid
  let a : Fin (k + 3) := ⟨k + 1, by omega⟩
  let b : Fin (k + 3) := ⟨k + 2, by omega⟩
  let E := ballotFamily n (2 * k + 1) (k + 1)
  let E' := ballotFamily n (2 * k + 1) (k + 2)
  have hBE : F a ⊆ E := by
    rw [show E = leadingSquarefreeApolar n (2 * k + 1) (k + 1) from
      (leadingSquarefreeApolar_eq_ballotFamily (by omega) (by omega) hn').symm]
    exact hF a
  have hEE : upperShadow (k + 1) E = E' := by
    ext S
    simp only [upperShadow, Finset.mem_filter, Finset.mem_powersetCard,
      Finset.subset_univ, true_and]
    exact (ballotFamily_upperShadow (by omega) (by omega) hn' S).symm
  have hc : E.card + Nat.choose n k = Nat.choose n (k + 1) := by
    simpa only [show 2 * k + 1 - (k + 1) = k by omega] using
      (ballot_card_add (n := n) (D := 2 * k + 1) (d := k + 1) (by omega) (by omega) hn')
  have hc' : E'.card + n = Nat.choose n (k + 2) := by
    simpa [E', k] using
      (ballot_card_add (n := n) (D := 5) (d := 4) (by omega) (by omega) (by omega))
  have hpa := hp a (by dsimp [a]; omega)
  have hpb := hp b (by dsimp [b]; omega)
  have hbudget : (E \ F a).card ≤ n + 1 := by
    rw [Finset.card_sdiff_of_subset hBE]
    have := Finset.card_le_card hBE
    change (survivors (layer n 3) (generated L)).card + Nat.choose n 3 =
      r + (F a).card at hpa
    change E.card + Nat.choose n 2 = Nat.choose n 3 at hc
    omega
  have hloss := ballot_sharp_shadow_deletion_unshifted (F a) hBE hbudget
  have hrc : Nat.choose n k + (n - 1) = r := by dsimp [k]; omega
  rw [← hrc] at hpa hpb
  obtain ⟨hm, hlow⟩ := odd_sharp_equation_of_shadow hk hn' (F a) E (F b) E'
    hBE hEE
    (squarefreeLeadingFamily_upperShadow _ _
      (fun i p hp => hI a (by dsimp [a]; omega) i p hp))
    hc (by simpa [k] using hc') hpa hpb hloss
  have hq := q4_survivors_le_one_add_choose (generated L) (generated_upper L)
  have hnum := quintic_constant_one_contradiction hn (constant_one_cutoff hn) hm
  have hchoose : n ≤ Nat.choose n 2 := by
    have h := choose_two_mul n
    have hs : n - 1 + 1 = n := by omega
    nlinarith
  dsimp [k, a, b] at hlow hm hnum
  simp only [Nat.choose_one_right] at hlow
  omega

/-- The constant-one interval contains the border rank: every decomposition
has length at least its lower endpoint, and the upper endpoint is attained. -/
public theorem esymm_five_borderRank_constant_one_sandwich {n : ℕ} (hn : 11 ≤ n) :
    (∀ r, HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5) →
      Nat.choose n 2 + n ≤ r) ∧
    HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n + 1) (esymm (Fin n) ℂ 5) := by
  refine ⟨fun _ hb => esymm_five_borderRank_ge_of_eleven hn hb, ?_⟩
  convert hasBorderWaringDecompℂ_esymm_odd_general 3 n (by decide) (by omega) using 1
  simp [U_odd, Finset.sum_range_succ, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]


end WaringEsymm4
