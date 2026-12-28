module

public import WaringEsymm4.QuinticExact78910Landmark

import WaringEsymm4.QuinticWeightFiltration
import WaringEsymm4.BorderApolarityExactHilbert
import WaringEsymm4.OddBorderRankSharp
import WaringEsymm4.QuinticConstantOneBound

import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem
import all WaringEsymm4.QuinticConstantOneBound

/-!
# Exact Complex Border Waring Rank of `σ_{5, n}` for All `n ≥ 6`

This file seals W24's landmark infinite family theorem:
for every `n ≥ 6`, the complex border Waring rank of the elementary symmetric quintic
`esymm (Fin n) ℂ 5` is exact and equals `Nat.choose n 2 + n + 1`.

In particular, `brk_ℂ(σ_{5, 11}) = 67`.

The proof combines:
- the already-sealed small exact landmarks `n = 6, 7, 8, 9, 10`,
- the inherited upper bound `Nat.choose n 2 + n + 1` for all `n ≥ 5`,
- full-row forcing `M_3 = n, M_4 = Nat.choose n 2` for all `n ≥ 11` via the ballot-shadow
  cutoff `W ≤ (n - 2) / 2` (`n ≥ 12`) and `W ≤ 5` with strict shadow loss at `M_3 = 0` (`n = 11`),
- and W24 §3's weight-filtration obstruction `QuinticWeightFiltration.false_of_full_row_quintic_endpoint`.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4

open BorderApolarity QModule MvPolynomial QuinticConstantOne QuinticWeightFiltration
open scoped Classical

private theorem choose_two_mul_local (m : ℕ) : 2 * Nat.choose m 2 = m * (m - 1) := by
  cases m with
  | zero => simp
  | succ m =>
    simpa [Nat.choose_one_right, Nat.mul_comm] using (Nat.add_one_mul_choose_eq m 1).symm

private theorem choose_three_mul_local (m : ℕ) : 6 * Nat.choose m 3 = m * (m - 1) * (m - 2) := by
  cases m with
  | zero => simp
  | succ m =>
    have h1 := Nat.add_one_mul_choose_eq m 2
    have h2 := choose_two_mul_local m
    change (m + 1) * Nat.choose m 2 = Nat.choose (m + 1) 3 * 3 at h1
    have h3 : (m + 1) - 1 = m := by omega
    have h4 : (m + 1) - 2 = m - 1 := by omega
    rw [h3, h4]
    nlinarith

private theorem ballotTailCount_two_eq_mul (w : ℕ) (hw : 6 ≤ w) :
    6 * ballotTailCount 2 w = (w + 1) * w * (w - 4) := by
  have h2 := choose_two_mul_local (w + 1)
  have h3 := choose_three_mul_local (w + 1)
  have he1 : w + 1 - 1 = w := by omega
  have he2 : w + 1 - 2 = w - 1 := by omega
  have hs1 : w - 1 + 1 = w := by omega
  have hs4 : w - 4 + 4 = w := by omega
  rw [he1] at h2 h3
  rw [he2] at h3
  have hge : Nat.choose (w + 1) 2 ≤ Nat.choose (w + 1) 3 := by nlinarith
  have hd := Nat.sub_add_cancel hge
  simp only [ballotTailCount, show ¬ w + 1 ≤ 2 * 2 + 1 by omega, ite_false]
  nlinarith

private theorem cutoff_ge_twelve {n : ℕ} (hn : 12 ≤ n) :
    ballotCutoff 2 n n ≤ (n - 2) / 2 := by
  apply Finset.sup_le
  intro w hw
  obtain ⟨_, htail⟩ := Finset.mem_filter.mp hw
  change w ≤ (n - 2) / 2
  by_contra h
  have hw6 : 6 ≤ w := by omega
  have hnw : n ≤ 2 * w + 1 := by omega
  have hmul := ballotTailCount_two_eq_mul w hw6
  have hgap : 6 * (2 * w + 1) < (w + 1) * w * (w - 4) := by
    have hz : w - 6 + 6 = w := by omega
    generalize w - 6 = z at *
    have hw_eq : w = z + 6 := by omega
    have hw4 : w - 4 = z + 2 := by omega
    rw [hw4, hw_eq]
    nlinarith [Nat.zero_le (z ^ 3), Nat.zero_le (z ^ 2)]
  omega

private theorem cutoff_eleven : ballotCutoff 2 11 11 ≤ 5 := by
  apply Finset.sup_le
  intro w hw
  obtain ⟨_, htail⟩ := Finset.mem_filter.mp hw
  change w ≤ 5
  by_contra h
  have hw6 : 6 ≤ w := by omega
  have hmul := ballotTailCount_two_eq_mul w hw6
  have hge : 84 ≤ (w + 1) * w * (w - 4) := by
    have h1 : 7 * 6 ≤ (w + 1) * w := Nat.mul_le_mul (by omega) hw6
    have h2 : 7 * 6 * 2 ≤ (w + 1) * w * (w - 4) := Nat.mul_le_mul h1 (by omega)
    exact h2
  omega

private theorem ge_twelve_convexity {n W m : ℕ} (hn : 12 ≤ n)
    (hW : W ≤ (n - 2) / 2) (hm : m ≤ n - 1) :
    1 + Nat.choose m 2 + W * (n - m) < Nat.choose n 2 := by
  have hcn := choose_two_mul_local n
  have hcm := choose_two_mul_local m
  have hw : 2 * W ≤ n - 2 := by omega
  have hmul := Nat.mul_le_mul_right (n - m) hw
  have hn1 : n - 1 + 1 = n := by omega
  have hn2 : n - 2 + 2 = n := by omega
  have hnm : n - m + m = n := by omega
  have hm_case : m * (m - 1) ≤ m * m := Nat.mul_le_mul_left m (Nat.sub_le m 1)
  have hsub : m - 1 + 1 = m ∨ m = 0 := by omega
  rcases hsub with hsub | rfl
  · have hpos := Nat.zero_le (m * (n - 1 - m))
    have hgap : n - 1 - m + m = n - 1 := by omega
    nlinarith
  · simp only [Nat.choose, Nat.sub_zero]
    nlinarith

private theorem eleven_zero_shadow_strict (G : Finset (Finset (Fin 11)))
    (hG : G ⊆ ballotFamily 11 5 3) (hGs : IsShifted G)
    (hcard : (ballotFamily 11 5 3 \ G).card = 11) :
    (upperShadow 3 (ballotFamily 11 5 3)).card - (upperShadow 3 G).card < 55 := by
  have hle5 : ∀ S ∈ ballotFamily 11 5 3 \ G, shadowWeight S ≤ 5 := fun S hS =>
    (missing_shadowWeight_le_cutoff G hGs (by simpa using hcard.le) hS).trans cutoff_eleven
  have hex_lt : ∃ T ∈ ballotFamily 11 5 3 \ G, shadowWeight T < 5 := by
    by_contra hall
    push Not at hall
    let five : Fin 11 := ⟨5, by decide⟩
    have hmax_eq : ∀ S ∈ ballotFamily 11 5 3 \ G,
        ∃ hne : S.Nonempty, S.max' hne = five := by
      intro S hS
      have hSc := (mem_ballotFamily.mp (Finset.mem_sdiff.mp hS).1).1
      have hne : S.Nonempty := Finset.card_pos.mp (by omega)
      refine ⟨hne, Fin.ext ?_⟩
      have h1 := hle5 S hS
      have h2 := hall S hS
      simp only [shadowWeight, hne, dite_true] at h1 h2
      have hlt := (S.max' hne).isLt
      change (S.max' hne).val = 5
      omega
    let f : Finset (Fin 11) → Finset (Fin 11) := fun S => S.erase five
    have hinj : Set.InjOn f ↑(ballotFamily 11 5 3 \ G) := by
      intro S hS T hT heq
      have hS' : S ∈ ballotFamily 11 5 3 \ G := hS
      have hT' : T ∈ ballotFamily 11 5 3 \ G := hT
      obtain ⟨hneS, hmaxS⟩ := hmax_eq S hS'
      obtain ⟨hneT, hmaxT⟩ := hmax_eq T hT'
      have h5S : five ∈ S := hmaxS ▸ Finset.max'_mem S hneS
      have h5T : five ∈ T := hmaxT ▸ Finset.max'_mem T hneT
      rw [← Finset.insert_erase h5S, ← Finset.insert_erase h5T]
      exact congrArg (insert five) heq
    have hsub : (ballotFamily 11 5 3 \ G).image f ⊆ (Finset.Iio five).powersetCard 2 := by
      intro U hU
      obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hU
      obtain ⟨hneS, hmaxS⟩ := hmax_eq S hS
      have hSc := (mem_ballotFamily.mp (Finset.mem_sdiff.mp hS).1).1
      have h5S : five ∈ S := hmaxS ▸ Finset.max'_mem S hneS
      refine Finset.mem_powersetCard.mpr ⟨?_, by rw [Finset.card_erase_of_mem h5S, hSc]⟩
      intro x hx
      obtain ⟨hx5, hxS⟩ := Finset.mem_erase.mp hx
      apply Finset.mem_Iio.mpr
      have hle := Finset.le_max' S x hxS
      rw [hmaxS] at hle
      exact lt_of_le_of_ne hle hx5
    have hle := Finset.card_le_card hsub
    rw [Finset.card_image_of_injOn hinj, hcard, Finset.card_powersetCard, Fin.card_Iio] at hle
    norm_num [five, Nat.choose] at hle
  have hdel := shifted_upperShadow_deletion_eq (d := 3) G (ballotFamily 11 5 3) (by decide)
    hGs (ballotFamily_shifted _ _ _) hG (fun S hS => (Finset.mem_filter.mp hS).1)
  have hlt := Finset.sum_lt_sum hle5 hex_lt
  simp only [Finset.sum_const, smul_eq_mul, hcard] at hlt
  omega

private theorem card_orderedExp_two_ge (n : ℕ) :
    Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n 2) := by
  classical
  let s1 : Finset (OrderedExp n 2) := Finset.univ.filter fun α => isSquarefreeExp α
  let s2 : Finset (OrderedExp n 2) := Finset.univ.filter fun α => ¬ isSquarefreeExp α
  have hdisj : Disjoint s1 s2 := Finset.disjoint_filter.mpr fun _ _ h hn => hn h
  have hunion : s1 ∪ s2 = Finset.univ :=
    Finset.filter_union_filter_not_eq (fun α : OrderedExp n 2 => isSquarefreeExp α) Finset.univ
  have hsum : s1.card + s2.card = Fintype.card (OrderedExp n 2) := by
    rw [← Finset.card_union_of_disjoint hdisj, hunion, Finset.card_univ]
  have hsf : s1.card = Nat.choose n 2 := by
    rw [← card_kSub n 2]
    symm
    apply Finset.card_bij (fun S _ => sf (by decide) S.1 S.2)
    · intro S _; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, sf_squarefree (by decide) S.1 S.2⟩
    · intro S1 _ S2 _ he
      apply Subtype.ext
      have := congrArg exponentSupport he
      simpa [sf_support] using this
    · intro α hα
      have hsf := (Finset.mem_filter.mp hα).2
      let S : KSub n 2 := squarefreeExpEquivKSub (by decide) ⟨α, hsf⟩
      refine ⟨S, Finset.mem_univ _, ?_⟩
      exact congrArg Subtype.val ((squarefreeExpEquivKSub (by decide)).symm_apply_apply ⟨α, hsf⟩)
  let sq : Fin n → OrderedExp n 2 := fun i =>
    ⟨fun j => ⟨if j = i then 2 else 0, by split_ifs <;> omega⟩, by simp⟩
  have hsq_inj : Function.Injective sq := by
    intro i j hij
    have h := congrArg (fun x : OrderedExp n 2 => (x.1 i : ℕ)) hij
    simp only [sq, ite_true] at h
    by_contra hne
    simp [hne] at h
  have hsq_sub : Finset.univ.image sq ⊆ s2 := by
    intro α hα
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hα
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun h => by have := h i; simp [sq] at this⟩
  have hns : n ≤ s2.card := by
    have h := Finset.card_le_card hsq_sub
    rwa [Finset.card_image_of_injective _ hsq_inj, Finset.card_univ, Fintype.card_fin] at h
  omega

/-- Exclusion of the candidate rank `Nat.choose n 2 + n` for all `n ≥ 11`. -/
private theorem no_endpoint_ge_eleven {n : ℕ} (hn : 11 ≤ n)
    (hb : HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n) (esymm (Fin n) ℂ 5)) :
    False := by
  obtain ⟨I, hI, hdim, ha⟩ := exists_exactHilbert_borderApolar_ideal (D := 5) hb
  let L (m : Fin 6) := leadingIndices (I m ⊓ Q (K := ℂ) n m.val)
  have hmul := (initial_monomial_ideal _ (gradedIdeal_inter_Q I hI)).2
  have hM (m : Fin 6) := initial_intersection_survivors (I m) (Q_monoms n m.val)
  have hp (m : Fin 6) (hm : 2 ≤ m.val) :
      (survivors (layer n m.val) (generated L)).card + Nat.choose n m.val =
        (Nat.choose n 2 + n) + (squarefreeLeadingFamily (I m)).card := by
    rw [generated_card L hmul m]
    dsimp only [L, Q]
    rw [hM m]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (I m)
    have hle : Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n m.val) :=
      (card_orderedExp_two_ge n).trans (orderedExp_card_mono (by omega) hm)
    rw [hdim, Nat.min_eq_left hle] at hid
    exact hid
  let a3 : Fin 6 := ⟨3, by decide⟩
  let a4 : Fin 6 := ⟨4, by decide⟩
  let F := squarefreeLeadingFamily (I a3)
  let B := squarefreeLeadingFamily (I a4)
  let A := ballotFamily n 5 3
  let A' := ballotFamily n 5 4
  have hFA : F ⊆ A := by
    rw [show A = leadingSquarefreeApolar n 5 3 from
      (leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)).symm]
    exact squarefreeLeadingFamily_subset_apolar (I a3) (ha a3 (by decide))
  have hBA : B ⊆ A' := by
    rw [show A' = leadingSquarefreeApolar n 5 4 from
      (leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)).symm]
    exact squarefreeLeadingFamily_subset_apolar (I a4) (ha a4 (by decide))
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
  have hpa := hp a3 (by decide)
  have hpb := hp a4 (by decide)
  change (survivors (layer n 3) (generated L)).card + Nat.choose n 3 =
    Nat.choose n 2 + n + F.card at hpa
  change (survivors (layer n 4) (generated L)).card + Nat.choose n 4 =
    Nat.choose n 2 + n + B.card at hpb
  have hdiff : (A \ F).card + (survivors (layer n 3) (generated L)).card = n := by
    rw [Finset.card_sdiff_of_subset hFA]
    have := Finset.card_le_card hFA
    omega
  have hFB : upperShadow 3 F ⊆ B :=
    squarefreeLeadingFamily_upperShadow _ _ (fun i p hp => hI a3 (by decide) i p hp)
  have hshadow := Finset.card_le_card hFB
  have hbcard := Finset.card_le_card hBA
  have hlower : Nat.choose n 2 ≤ (survivors (layer n 4) (generated L)).card +
      (A'.card - (upperShadow 3 F).card) := by omega
  have hq := q4_survivors_le_one_add_choose (generated L) (generated_upper L)
  have hloss := ballot_sharp_shadow_deletion_unshifted F hFA (by omega : (A \ F).card ≤ n)
  rw [hAA] at hloss
  change A'.card - (upperShadow 3 F).card ≤ ballotCutoff 2 n n * (A \ F).card at hloss
  have hm : (survivors (layer n 3) (generated L)).card = n := by
    by_contra hne
    have hlt : (survivors (layer n 3) (generated L)).card ≤ n - 1 := by omega
    by_cases h12 : 12 ≤ n
    · have hW := cutoff_ge_twelve h12
      have hconv := ge_twelve_convexity h12 hW hlt
      have hsub : (A \ F).card = n - (survivors (layer n 3) (generated L)).card := by omega
      rw [hsub] at hloss
      omega
    · have hn11 : n = 11 := by omega
      subst hn11
      have hW := cutoff_eleven
      by_cases hz : (survivors (layer 11 3) (generated L)).card = 0
      · have hz4 := q4_survivors_eq_zero (generated L) (generated_upper L) hz
        obtain ⟨G, hG, hGs, hGc, hGu⟩ := exists_shifted_subfamily_le_upperShadow F hFA
        have hGdiff : (ballotFamily 11 5 3 \ G).card = 11 := by
          rw [Finset.card_sdiff_of_subset hG, hGc, ← Finset.card_sdiff_of_subset hFA]
          omega
        have hstrict := eleven_zero_shadow_strict G hG hGs hGdiff
        rw [hAA] at hstrict
        norm_num [Nat.choose] at hlower
        omega
      · have hsub : (A \ F).card = 11 - (survivors (layer 11 3) (generated L)).card := by omega
        rw [hsub] at hloss
        have hmul5 : ballotCutoff 2 11 11 * (11 - (survivors (layer 11 3) (generated L)).card) ≤
            5 * (11 - (survivors (layer 11 3) (generated L)).card) :=
          Nat.mul_le_mul_right _ hW
        have hnum : 1 + Nat.choose (survivors (layer 11 3) (generated L)).card 2 +
            5 * (11 - (survivors (layer 11 3) (generated L)).card) < Nat.choose 11 2 := by
          generalize (survivors (layer 11 3) (generated L)).card = m at *
          have hmpos : 1 ≤ m := by omega
          interval_cases m <;> norm_num [Nat.choose]
        omega
  have hzero : (A \ F).card = 0 := by omega
  have hM4_ge : Nat.choose n 2 ≤ (survivors (layer n 4) (generated L)).card := by
    rw [hzero, Nat.mul_zero] at hloss
    omega
  have hM4_eq : (survivors (layer n 4) (generated L)).card = Nat.choose n 2 := by omega
  let G := cubicGraph (generated L)
  have hgcard : G.card = n := (cubicGraph_card _).trans hm
  have hcap := q4_survivors_le_P4 (generated L) (generated_upper L) G (fun i j => by
    simp [G, cubicGraph])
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
    have hii : i ∈ occupiedRows G := Finset.mem_image.mpr ⟨(i, j), hij, rfl⟩
    have htwo : ({i, p.1} : Finset (Fin n)) ⊆ occupiedRows G := by
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact hii
      · simpa only [Finset.mem_singleton.mp hk] using hpi
    have := Finset.card_le_card htwo
    simp [hi] at this
    omega
  have hfull : ∀ u : OrderedExp n 3, (∃ i, i ≠ p.1 ∧ 2 ≤ (u.1 i : ℕ)) → u ∈ L a3 := by
    intro u ⟨i, hia, hi2⟩
    apply (generated_mem L hmul a3 u).mp
    obtain ⟨j, hj⟩ := QuinticExact78910.exists_arc_divisor (fun k => (u.1 k : ℕ))
      (by simpa [degree] using u.2.ge) i hi2
    have hle : cubic i j ≤ fun k => (u.1 k : ℕ) := by
      intro k
      have hk := hj k
      simp only [QuinticExact78910.arc, cubic, unit] at hk ⊢
      by_cases h1 : k = i <;> by_cases h2 : k = j <;> simp [h1, h2] at hk ⊢ <;> omega
    exact generated_upper L (hsingle i hia j) hle
  have hM3_card : (Q_monoms n 3 \ L a3).card = n := by
    rw [← generated_card L hmul a3]; exact hm
  have hM4_card : (Q_monoms n 4 \ L a4).card = Nat.choose n 2 := by
    rw [← generated_card L hmul a4]; exact hM4_eq
  exact false_of_full_row_quintic_endpoint (by omega) I hI hdim ha p.1 hfull hM3_card hM4_card

/-- Every complex border Waring decomposition of `esymm (Fin n) ℂ 5` (`n ≥ 6`)
has rank at least `Nat.choose n 2 + n + 1`. -/
public theorem esymm_five_borderRank_ge_all_ge_six {n : ℕ} (hn : 6 ≤ n) :
    ∀ r < Nat.choose n 2 + n + 1, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5) := by
  intro r hr hb
  by_cases h11 : 11 ≤ n
  · exact no_endpoint_ge_eleven h11 (hb.pad (by decide) (by omega))
  · interval_cases n
    · exact esymm_five_six_borderRank_ge_22 r (by norm_num [Nat.choose] at hr; omega) hb
    · exact esymm_five_seven_borderRank_exact_29.2 r (by norm_num [Nat.choose] at hr; omega) hb
    · exact esymm_five_eight_borderRank_exact_37.2 r (by norm_num [Nat.choose] at hr; omega) hb
    · exact esymm_five_nine_borderRank_exact_46.2 r (by norm_num [Nat.choose] at hr; omega) hb
    · exact esymm_five_ten_borderRank_exact_56.2 r (by norm_num [Nat.choose] at hr; omega) hb

/-- **W24 Landmark Exact Quintic Border Rank Theorem (All `n ≥ 6`):**
for every `n ≥ 6`, the complex border Waring rank of `esymm (Fin n) ℂ 5` is
exactly `Nat.choose n 2 + n + 1`. -/
public theorem esymm_five_borderRank_exact_all_ge_six {n : ℕ} (hn : 6 ≤ n) :
    HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n + 1) (esymm (Fin n) ℂ 5) ∧
      ∀ r < Nat.choose n 2 + n + 1, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5) :=
  ⟨QuinticExact78910.quintic_borderRank_upper (by omega),
    esymm_five_borderRank_ge_all_ge_six hn⟩

/-- **Corollary:** the elementary quintic in eleven variables has exact complex border
Waring rank 67. -/
public theorem esymm_five_eleven_borderRank_exact_67 :
    HasBorderWaringDecompℂ 5 67 (esymm (Fin 11) ℂ 5) ∧
      ∀ r < 67, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 11) ℂ 5) := by
  simpa [Nat.choose] using esymm_five_borderRank_exact_all_ge_six (n := 11) (by decide)


end WaringEsymm4
