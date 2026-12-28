module

public import WaringEsymm4.QuinticExact78910Colon
public import WaringEsymm4.QuinticConstantOneLandmark
public import WaringEsymm4.QuinticExact22Landmark

import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem
import all WaringEsymm4.QuinticExact78910Colon
import all WaringEsymm4.QuinticConstantOneBound

set_option maxHeartbeats 0
set_option maxRecDepth 16384

namespace WaringEsymm4
open BorderApolarity QModule MvPolynomial QuinticConstantOne QuinticExact78910Colon
open scoped Classical

-- A computable weight and the separated upward cone used for finite certificates.
private def wt {n : ℕ} (S : Finset (Fin n)) := n - 1 - S.sup Fin.val
private def cone {n : ℕ} (S : Finset (Fin n)) :=
  (ballotFamily n 5 3).filter fun T =>
    S.card = T.card ∧ ∀ a ∈ S \ T, ∀ b ∈ T \ S, a < b

private theorem wt_eq {n : ℕ} {S : Finset (Fin n)} (h : S.Nonempty) :
    wt S = shadowWeight S := by
  have he : S.sup Fin.val = (S.max' h).val := le_antisymm
    (Finset.sup_le fun a ha => Finset.le_max' S a ha)
    (Finset.le_sup (f := Fin.val) (Finset.max'_mem S h))
  simp [wt, shadowWeight, h, he]

private theorem cone_missing {n : ℕ} (F : Finset (Finset (Fin n)))
    (hf : IsShifted F) {S : Finset (Fin n)} (hs : S ∉ F) :
    cone S ⊆ ballotFamily n 5 3 \ F := by
  intro T ht
  obtain ⟨ht, hc, hsep⟩ := Finset.mem_filter.mp ht
  exact Finset.mem_sdiff.mpr ⟨ht, fun hh => hs (hf.mem_of_separated S T hc hsep hh)⟩

private theorem finite_certificate {n : ℕ} (hlo : 7 ≤ n) (hhi : n ≤ 10) :
    ∀ S ∈ ballotFamily n 5 3,
      (4 ≤ wt S → 11 ≤ (cone S).card) ∧
      ∃ T ∈ cone S, wt T < 3 := by
  interval_cases n <;> decide +kernel

private theorem small_shadow_loss {n : ℕ} (hlo : 7 ≤ n) (hhi : n ≤ 10)
    (F : Finset (Finset (Fin n))) (hFE : F ⊆ ballotFamily n 5 3)
    (hb : (ballotFamily n 5 3 \ F).card ≤ n) :
    (upperShadow 3 (ballotFamily n 5 3)).card - (upperShadow 3 F).card ≤
      3 * (ballotFamily n 5 3 \ F).card ∧
    ((ballotFamily n 5 3 \ F).Nonempty →
      (upperShadow 3 (ballotFamily n 5 3)).card - (upperShadow 3 F).card <
        3 * (ballotFamily n 5 3 \ F).card) := by
  obtain ⟨G, hG, hg, hc, hu⟩ := exists_shifted_subfamily_le_upperShadow F hFE
  have he : (ballotFamily n 5 3 \ G).card = (ballotFamily n 5 3 \ F).card := by
    rw [Finset.card_sdiff_of_subset hG, Finset.card_sdiff_of_subset hFE, hc]
  have hw (S) (hs : S ∈ ballotFamily n 5 3 \ G) : shadowWeight S ≤ 3 := by
    have hh := finite_certificate hlo hhi S (Finset.mem_sdiff.mp hs).1
    have hn := Finset.card_le_card (cone_missing G hg (Finset.mem_sdiff.mp hs).2)
    have hne : S.Nonempty := Finset.card_pos.mp (by
      have := (mem_ballotFamily.mp (Finset.mem_sdiff.mp hs).1).1; omega)
    rw [← wt_eq hne]
    by_contra h
    have := hh.1 (by omega)
    omega
  have hd := shifted_upperShadow_deletion_eq (d := 3) G (ballotFamily n 5 3) (by decide)
    hg (ballotFamily_shifted _ _ _) hG (by intro S hs; exact (Finset.mem_filter.mp hs).1)
  have hs := Finset.sum_le_sum hw
  simp only [Finset.sum_const, smul_eq_mul] at hs
  constructor
  · omega
  · intro hnon
    obtain ⟨S, hS⟩ := Finset.card_pos.mp (show 0 < (ballotFamily n 5 3 \ G).card by
      rw [he]; exact Finset.card_pos.mpr hnon)
    obtain ⟨T, ht, hwt⟩ := (finite_certificate hlo hhi S (Finset.mem_sdiff.mp hS).1).2
    have ht' := cone_missing G hg (Finset.mem_sdiff.mp hS).2 ht
    have hne : T.Nonempty := Finset.card_pos.mp (by
      have := (mem_ballotFamily.mp (Finset.mem_sdiff.mp ht').1).1; omega)
    rw [wt_eq hne] at hwt
    have hs' := Finset.sum_lt_sum hw ⟨T, ht', hwt⟩
    simp only [Finset.sum_const, smul_eq_mul] at hs'
    omega

private theorem no_small_endpoint {n : ℕ} (hlo : 7 ≤ n) (hhi : n ≤ 10)
    (hb : HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n) (esymm (Fin n) ℂ 5)) :
    False := by
  classical
  obtain ⟨E⟩ := exists_initialExactData (D := n + 6) hb
  let L := E.L
  have hmul := (initial_monomial_ideal _ (gradedIdeal_inter_Q E.I E.graded)).2
  have hM (m : Fin (n + 6 + 1)) := initial_intersection_survivors (E.I m) (Q_monoms n m.val)
  have hp (m : Fin (n + 6 + 1)) (hm : 2 ≤ m.val) :
      (survivors (layer n m.val) (generated L)).card + Nat.choose n m.val =
        (Nat.choose n 2 + n) + (squarefreeLeadingFamily (E.I m)).card := by
    rw [generated_card L hmul m]
    dsimp only [L, InitialExactData.L, Q]
    rw [hM m]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (E.I m)
    rw [E.hilbert_eq, Nat.min_eq_left (endpoint_card (by omega) hhi _ hm)] at hid
    exact hid
  let a : Fin (n + 6 + 1) := ⟨3, by omega⟩
  let b : Fin (n + 6 + 1) := ⟨4, by omega⟩
  let F := squarefreeLeadingFamily (E.I a)
  let B := squarefreeLeadingFamily (E.I b)
  let A := ballotFamily n 5 3
  let A' := ballotFamily n 5 4
  have hFA : F ⊆ A := by
    rw [show A = leadingSquarefreeApolar n 5 3 from
      (leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)).symm]
    exact squarefreeLeadingFamily_subset_apolar (E.I a) (E.apolar a (by dsimp [a]; omega))
  have hBA : B ⊆ A' := by
    rw [show A' = leadingSquarefreeApolar n 5 4 from
      (leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)).symm]
    exact squarefreeLeadingFamily_subset_apolar (E.I b) (E.apolar b (by dsimp [b]; omega))
  have hAA : upperShadow 3 A = A' := by
    ext S
    simp only [upperShadow, Finset.mem_filter, Finset.mem_powersetCard,
      Finset.subset_univ, true_and]
    exact (ballotFamily_upperShadow (by decide) (by decide) (by omega) S).symm
  have hc : A.card + Nat.choose n 2 = Nat.choose n 3 :=
    ballot_card_add (by decide) (by decide) (by omega)
  have hc' : A'.card + n = Nat.choose n 4 := by
    simpa [A'] using
      (ballot_card_add (n := n) (D := 5) (d := 4) (by decide) (by decide) (by omega))
  have hpa := hp a (by dsimp [a]; omega)
  have hpb := hp b (by dsimp [b]; omega)
  change (survivors (layer n 3) (generated L)).card + Nat.choose n 3 =
    Nat.choose n 2 + n + F.card at hpa
  change (survivors (layer n 4) (generated L)).card + Nat.choose n 4 =
    Nat.choose n 2 + n + B.card at hpb
  have hdiff : (A \ F).card + (survivors (layer n 3) (generated L)).card = n := by
    rw [Finset.card_sdiff_of_subset hFA]
    have := Finset.card_le_card hFA
    omega
  have hloss := small_shadow_loss hlo hhi F hFA (by change (A \ F).card ≤ n; omega)
  have hFB : upperShadow 3 F ⊆ B :=
    squarefreeLeadingFamily_upperShadow _ _ (fun i p hp => E.graded a (by dsimp [a]; omega) i p hp)
  have hshadow := Finset.card_le_card hFB
  rw [hAA] at hloss
  change A'.card - (upperShadow 3 F).card ≤ 3 * (A \ F).card ∧
    ((A \ F).Nonempty → A'.card - (upperShadow 3 F).card < 3 * (A \ F).card) at hloss
  have hbcard := Finset.card_le_card hBA
  have hlower : Nat.choose n 2 ≤ (survivors (layer n 4) (generated L)).card +
      (A'.card - (upperShadow 3 F).card) := by omega
  have hq := q4_survivors_le_one_add_choose (generated L) (generated_upper L)
  have hm : (survivors (layer n 3) (generated L)).card = n := by
    by_contra hh
    have hlt : (survivors (layer n 3) (generated L)).card < n := by omega
    have hnon : (A \ F).Nonempty := Finset.card_pos.mp (by omega)
    have hs := hloss.2 hnon
    by_cases hz : (survivors (layer n 3) (generated L)).card = 0
    · have hz4 := q4_survivors_eq_zero (generated L) (generated_upper L) hz
      have hnum : 3 * n ≤ Nat.choose n 2 := by
        interval_cases n <;> norm_num [Nat.choose]
      omega
    · have hnum : 1 + Nat.choose (survivors (layer n 3) (generated L)).card 2 +
          3 * (n - (survivors (layer n 3) (generated L)).card) < Nat.choose n 2 := by
        generalize (survivors (layer n 3) (generated L)).card = m at *
        have hmpos : 1 ≤ m := by omega
        interval_cases n <;> interval_cases m <;> norm_num [Nat.choose]
      omega
  have hzero : (A \ F).card = 0 := by omega
  have hquartic : Nat.choose n 2 ≤ (survivors (layer n 4) (generated L)).card := by
    have := hloss.1
    omega
  let G := cubicGraph (generated L)
  have hgcard : G.card = n := (cubicGraph_card _).trans hm
  have hcap := q4_survivors_le_P4 (generated L) (generated_upper L) G (by
    intro i j; simp [G, cubicGraph])
  have hrows : (occupiedRows G).card < 2 := by
    by_contra hh
    have := P4_lt_choose_of_two_rows (by omega) G hgcard (by omega)
    omega
  obtain ⟨p, hp⟩ := Finset.card_pos.mp (show 0 < G.card by omega)
  have hsingle : ∀ i, i ≠ p.1 → ∀ j, cubic i j ∈ generated L := by
    intro i hi j
    by_contra hh
    have hij : (i, j) ∈ G := by simp [G, cubicGraph, hh]
    have hpi : p.1 ∈ occupiedRows G := Finset.mem_image.mpr ⟨p, hp, rfl⟩
    have hii : i ∈ occupiedRows G := Finset.mem_image.mpr ⟨(i,j), hij, rfl⟩
    have htwo : ({i, p.1} : Finset (Fin n)) ⊆ occupiedRows G := by
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact hii
      · simpa only [Finset.mem_singleton.mp hk] using hpi
    have := Finset.card_le_card htwo
    simp [hi] at this
    omega
  apply false_of_other_rows_removed_small_quintic (by omega) hhi E p.1
  intro i hi j
  apply (generated_mem L hmul a (orderedArc i j)).mp
  have he : (fun k => ((orderedArc i j).1 k : ℕ)) = cubic i j := by
    funext k
    simp only [orderedArc, mulExponent, cubic, unit]
    split_ifs <;> omega
  rw [he]
  exact hsingle i hi j

/-- The four small endpoints exclude every shorter decomposition by padding. -/
private theorem small_exact_lower {n r : ℕ} (hlo : 7 ≤ n) (hhi : n ≤ 10)
    (hr : r < Nat.choose n 2 + n + 1)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5)) : False :=
  no_small_endpoint hlo hhi (hb.pad (by decide) (by omega))

/-- The elementary quintic in seven variables has complex border Waring rank 29. -/
public theorem esymm_five_seven_borderRank_exact_29 :
    HasBorderWaringDecompℂ 5 29 (esymm (Fin 7) ℂ 5) ∧
      ∀ r < 29, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 7) ℂ 5) := by
  refine ⟨QuinticExact78910.esymm_five_seven_borderRank_le_29, ?_⟩
  intro r hr hb
  exact small_exact_lower (by decide) (by decide) (by norm_num [Nat.choose]; omega) hb

/-- The elementary quintic in eight variables has complex border Waring rank 37. -/
public theorem esymm_five_eight_borderRank_exact_37 :
    HasBorderWaringDecompℂ 5 37 (esymm (Fin 8) ℂ 5) ∧
      ∀ r < 37, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 8) ℂ 5) := by
  refine ⟨QuinticExact78910.esymm_five_eight_borderRank_le_37, ?_⟩
  intro r hr hb
  exact small_exact_lower (by decide) (by decide) (by norm_num [Nat.choose]; omega) hb

/-- The elementary quintic in nine variables has complex border Waring rank 46. -/
public theorem esymm_five_nine_borderRank_exact_46 :
    HasBorderWaringDecompℂ 5 46 (esymm (Fin 9) ℂ 5) ∧
      ∀ r < 46, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 9) ℂ 5) := by
  refine ⟨QuinticExact78910.esymm_five_nine_borderRank_le_46, ?_⟩
  intro r hr hb
  exact small_exact_lower (by decide) (by decide) (by norm_num [Nat.choose]; omega) hb

/-- The elementary quintic in ten variables has complex border Waring rank 56. -/
public theorem esymm_five_ten_borderRank_exact_56 :
    HasBorderWaringDecompℂ 5 56 (esymm (Fin 10) ℂ 5) ∧
      ∀ r < 56, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 10) ℂ 5) := by
  refine ⟨QuinticExact78910.esymm_five_ten_borderRank_le_56, ?_⟩
  intro r hr hb
  exact small_exact_lower (by decide) (by decide) (by norm_num [Nat.choose]; omega) hb

/-- The constant-one quintic sandwich in every dimension at least six. -/
public theorem esymm_five_borderRank_constant_one_all_ge_six {n : ℕ} (hn : 6 ≤ n) :
    (∀ r, HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5) →
      Nat.choose n 2 + n ≤ r) ∧
    HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n + 1) (esymm (Fin n) ℂ 5) := by
  refine ⟨?_, QuinticExact78910.quintic_borderRank_upper (by omega)⟩
  intro r hb
  by_cases hlarge : 11 ≤ n
  · exact esymm_five_borderRank_ge_of_eleven hlarge hb
  by_cases hsix : n = 6
  · subst n
    have hh := esymm_five_six_borderRank_ge_22 r
    norm_num [Nat.choose] at ⊢
    by_contra h
    exact hh (by omega) hb
  · by_contra h
    exact small_exact_lower (by omega) (by omega) (by omega) hb


end WaringEsymm4
