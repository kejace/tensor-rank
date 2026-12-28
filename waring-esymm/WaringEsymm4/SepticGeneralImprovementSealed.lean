module

public import WaringEsymm4.OddBorderRankComplete
import WaringEsymm4.SepticGeneralImprovement
import WaringEsymm4.OddBorderRankSharpLandmark
import WaringEsymm4.OddBorderRankSharp
import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem
import all WaringEsymm4.OddBorderRankNormalizedGrowth
import WaringEsymm4.KruskalKatonaColonBounds
import Mathlib.Tactic

/-!
The cutoff and border-apolar extraction interfaces for the septic improvement.
The remaining combinatorial input is recorded explicitly in the final theorem.
-/

namespace WaringEsymm4
open BorderApolarity QModule
open scoped Classical

private theorem septic_budget_eq {n : ℕ} (hn : 3 ≤ n) :
    n * (n - 3) / 2 = Nat.choose n 2 - n := by
  have hc : 2 * Nat.choose n 2 = (n - 1) * n := by
    simpa [Nat.descFactorial_succ, Nat.factorial] using
      (Nat.descFactorial_eq_factorial_mul_choose n 2).symm
  have hm := Nat.mul_le_mul_right n (show 2 ≤ n - 1 by omega)
  have hcn : n ≤ Nat.choose n 2 := by nlinarith
  have he : n * (n - 3) = 2 * (Nat.choose n 2 - n) := by
    have h1 : n - 1 = n - 3 + 2 := by omega
    have h2 := Nat.sub_add_cancel hcn
    rw [h1] at hc
    nlinarith
  rw [he, Nat.mul_div_cancel_left _ (by omega : 0 < 2)]

private theorem septic_tail_test (w n : ℕ) :
    ballotTailCount 3 w ≤ 1 + n + Nat.choose n 2 ↔
      Nat.choose (w + 1) 4 ≤ Nat.choose (w + 1) 3 + (1 + n + Nat.choose n 2) := by
  unfold ballotTailCount
  split_ifs with hw
  · have hc : Nat.choose (w + 1) 4 ≤ Nat.choose (w + 1) 3 := by
      have hr := Nat.choose_succ_right_eq (w + 1) 3
      have hm := Nat.mul_le_mul_left (Nat.choose (w + 1) 3)
        (show w + 1 - 3 ≤ 4 by omega)
      nlinarith
    omega
  · norm_num only [Nat.reduceAdd, Nat.reduceMul] at *
    omega

private theorem septic_cutoff_eq {n : ℕ} (hn : 40 ≤ n) :
    ballotCutoff 3 n (1 + n + Nat.choose n 2) = septicW n := by
  classical
  apply Nat.le_antisymm
  · apply Finset.sup_le
    intro w hw
    dsimp only [id]
    obtain ⟨hwr, hwt⟩ := Finset.mem_filter.mp hw
    have hwr := Finset.mem_range.mp hwr
    apply Finset.le_max'
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),
      by omega, (septic_tail_test w n).mp hwt⟩
  · have hm := Finset.max'_mem
      ((Finset.range (n + 1)).filter fun w => w ≤ n - 4 ∧
        Nat.choose (w + 1) 4 ≤ Nat.choose (w + 1) 3 + (1 + n + Nat.choose n 2))
      (show _ from ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),
        by norm_num [Nat.choose]⟩⟩)
    obtain ⟨_, hw, ht⟩ := Finset.mem_filter.mp hm
    apply Finset.le_sup (f := id)
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),
      (septic_tail_test _ n).mpr ht⟩

private theorem septic_W_pos {n : ℕ} (hn : 40 ≤ n) : 1 ≤ septicW n := by
  apply Finset.le_max'
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by
    constructor
    · omega
    · norm_num [Nat.choose]⟩

private theorem septic_sharp_budget (n : ℕ) :
    sharpOddBudget 3 n = 1 + n + Nat.choose n 2 := by
  simp [sharpOddBudget, Finset.sum_range_succ]

private theorem septic_missing_enlarge {n c m M : ℕ} (hn : 40 ≤ n)
    (hm : m ≤ c) (hc : c ≤ n * (n - 3) / 2)
    (h : Nat.choose n 3 - Nat.choose n 2 + c ≤ M + septicW n * (c - m)) :
    Nat.choose n 3 - Nat.choose n 2 + n * (n - 3) / 2 ≤
      M + septicW n * (n * (n - 3) / 2 - m) := by
  have hw := septic_W_pos hn
  have hsub : n * (n - 3) / 2 - m = (c - m) + (n * (n - 3) / 2 - c) := by
    omega
  have hmul := Nat.mul_le_mul_right (n * (n - 3) / 2 - c) hw
  rw [hsub, Nat.mul_add]
  omega

private theorem septic_extract_missing {n r : ℕ} (hn : 40 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7))
    (hr : r ≤ Nat.choose n 3 + n * (n - 3) / 2) :
    ∃ L : Set (Monomial n), UpperClosed L ∧
      (survivors (layer n 4) L).card ≤ n * (n - 3) / 2 ∧
      Nat.choose n 3 - Nat.choose n 2 + n * (n - 3) / 2 ≤
        (survivors (layer n 5) L).card +
          septicW n * (n * (n - 3) / 2 - (survivors (layer n 4) L).card) := by
  classical
  have hsf : Fintype.card {a : ExpDeg n 3 // isSquarefreeExp a} = Nat.choose n 3 :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by omega))).trans (card_kSub _ _)
  have htotal := Fintype.card_subtype_compl (@isSquarefreeExp n 3)
  rw [hsf] at htotal
  have hle := Fintype.card_subtype_le (@isSquarefreeExp n 3)
  rw [hsf] at hle
  have hprev := squarefree_prev_le_nonsquarefree (n := n) (k := 3) (by omega)
  norm_num only [Nat.reduceSub] at hprev
  have hdim : r ≤ Fintype.card (OrderedExp n 3) := by
    rw [septic_budget_eq (by omega)] at hr
    change r ≤ Fintype.card (ExpDeg n 3)
    omega
  obtain ⟨I, L, hI, hdimI, ha, _, hmul, _, hM, _⟩ :=
    exists_exactHilbert_initial_Q_monomial_ideal (D := 5) hb
  let F (m : Fin 6) := squarefreeLeadingFamily (I m)
  have hF (m : Fin 6) : F m ⊆ leadingSquarefreeApolar n 7 m.val :=
    squarefreeLeadingFamily_subset_apolar (I m) (ha m (by have := m.isLt; omega))
  have hp (m : Fin 6) (hm : 3 ≤ m.val) :
      (survivors (layer n m.val) (generated L)).card + Nat.choose n m.val =
        r + (F m).card := by
    rw [generated_card L hmul m, hM]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (I m)
    rw [hdimI, Nat.min_eq_left (hdim.trans (orderedExp_card_mono (by omega) hm))] at hid
    exact hid
  have hF3 : F ⟨3, by omega⟩ = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro S hS
    have hh := hF ⟨3, by omega⟩ hS
    change S ∈ leadingSquarefreeApolar n (2 * 3 + 1) 3 at hh
    rw [low_leading_empty (k := 3) (by omega) (by omega : 7 ≤ n)] at hh
    exact Finset.notMem_empty S hh
  have hbase := hp ⟨3, by omega⟩ (by change 3 ≤ 3; omega)
  rw [hF3, Finset.card_empty, add_zero] at hbase
  change (survivors (layer n 3) (generated L)).card + Nat.choose n 3 = r at hbase
  have hkr : Nat.choose n 3 ≤ r := by omega
  let c := r - Nat.choose n 3
  have hrc : Nat.choose n 3 + c = r := Nat.add_sub_of_le hkr
  have hcc : c ≤ n * (n - 3) / 2 := by omega
  let a : Fin 6 := ⟨4, by omega⟩
  let b : Fin 6 := ⟨5, by omega⟩
  let E := ballotFamily n 7 4
  let E' := ballotFamily n 7 5
  have hBE : F a ⊆ E := by
    rw [show E = leadingSquarefreeApolar n 7 4 from
      (leadingSquarefreeApolar_eq_ballotFamily (by omega) (by omega) (by omega)).symm]
    exact hF a
  have hEE : upperShadow 4 E = E' := by
    ext S
    simp only [upperShadow, Finset.mem_filter, Finset.mem_powersetCard,
      Finset.subset_univ, true_and]
    exact (ballotFamily_upperShadow (by omega) (by omega) (by omega : 7 ≤ n) S).symm
  have hc : E.card + Nat.choose n 3 = Nat.choose n 4 := by
    simpa only [show 7 - 4 = 3 by omega] using
      (ballot_card_add (n := n) (D := 7) (d := 4) (by omega) (by omega) (by omega))
  have hc' : E'.card + Nat.choose n 2 = Nat.choose n 5 := by
    simpa only [show 7 - 5 = 2 by omega] using
      (ballot_card_add (n := n) (D := 7) (d := 5) (by omega) (by omega) (by omega))
  have hpa := hp a (by dsimp [a]; omega)
  have hpb := hp b (by dsimp [b]; omega)
  change (survivors (layer n 4) (generated L)).card + Nat.choose n 4 =
    r + (F a).card at hpa
  change (survivors (layer n 5) (generated L)).card + Nat.choose n 5 =
    r + (F b).card at hpb
  rw [← hrc] at hpa hpb
  have hbudget : (E \ F a).card ≤ 1 + n + Nat.choose n 2 := by
    rw [Finset.card_sdiff_of_subset hBE]
    have hcard := Finset.card_le_card hBE
    have hcc' : c ≤ Nat.choose n 2 - n := by
      rwa [septic_budget_eq (by omega)] at hcc
    omega
  have hloss := ballot_sharp_shadow_deletion_unshifted (F a) hBE hbudget
  rw [septic_cutoff_eq hn] at hloss
  have hBshadow : upperShadow 4 (F a) ⊆ F b :=
    squarefreeLeadingFamily_upperShadow _ _
      (fun i p hp => hI a (by dsimp [a]; omega) i p hp)
  obtain ⟨hm, hmissing⟩ := odd_sharp_equation_of_shadow (k := 3) (by omega) (by omega)
    (F a) E (F b) E' hBE hEE hBshadow hc hc' hpa hpb hloss
  exact ⟨generated L, generated_upper L, hm.trans hcc,
    septic_missing_enlarge hn hm hcc hmissing⟩

private theorem septic_survivor_divisor {n d D : ℕ}
    {L : Set (Monomial n)} (hL : UpperClosed L) {u v : Monomial n}
    (hv : v ∈ survivors (layer n D) L) (hd : degree u = d)
    (hQ : InQ u) (huv : u ≤ v) : u ∈ survivors (layer n d) L := by
  classical
  obtain ⟨_, hvL⟩ := Finset.mem_filter.mp hv
  exact Finset.mem_filter.mpr ⟨mem_layer.mpr ⟨hd, hQ⟩,
    fun huL => hvL (hL huL huv)⟩

private theorem septic_decrement_degree {n : ℕ} (v : Monomial n) (i : Fin n)
    (hi : 0 < v i) :
    degree (Function.update v i (v i - 1)) + 1 = degree v := by
  have hh : ∀ j, Function.update v i (v i - 1) j + (if j = i then 1 else 0) = v j := by
    intro j
    by_cases hj : j = i
    · subst j
      simp
      omega
    · simp [hj]
  simpa [degree, Finset.sum_add_distrib] using
    congrArg (fun w : Monomial n => ∑ j, w j) (funext hh)

private theorem septic_survivor_decrement {n d : ℕ}
    {L : Set (Monomial n)} (hL : UpperClosed L) {v : Monomial n}
    (hv : v ∈ survivors (layer n (d + 1)) L) (i : Fin n)
    (hi : 0 < v i) (hQ : InQ (Function.update v i (v i - 1))) :
    Function.update v i (v i - 1) ∈ survivors (layer n d) L := by
  classical
  have hd := (mem_layer.mp (Finset.mem_filter.mp hv).1).1
  have he := septic_decrement_degree v i hi
  apply septic_survivor_divisor hL hv (by omega) hQ
  intro j
  by_cases hj : j = i <;> simp [hj]

private theorem septic_unique_square {n : ℕ} {v : Monomial n}
    (hv : InQ v) (hmixed : ¬ ∃ i j, i ≠ j ∧ 2 ≤ v i ∧ 2 ≤ v j) :
    ∃! i, 2 ≤ v i := by
  obtain ⟨i, hi⟩ := hv
  refine ⟨i, hi, ?_⟩
  intro j hj
  by_contra hji
  exact hmixed ⟨j, i, hji, hj, hi⟩

private theorem septic_quintic_budget_of_rows {n m h M5_single X : ℕ}
    (hn : 40 ≤ n) (hh : h ≤ m) (hm : m ≤ n * (n - 3) / 2)
    (p l e : Fin n → ℕ)
    (hp : ∀ i, p i ≤ 1) (hl : ∀ i, l i ≤ n - 1)
    (he : ∀ i, e i ≤ Nat.choose (n - 1) 2)
    (hsum : ∑ i, (p i + l i + e i) = m - h)
    (hrows : M5_single ≤ ∑ i, rowQuinticCap (p i) (l i) (e i))
    (hX₁ : X ≤ n * h) (hX₂ : X ≤ m - h) :
    6 * (n + 1) * (M5_single + X) ≤ n * (2 * n + 1) * m := by
  have hi (i : Fin n) : p i + l i + e i ≤ n * (n - 3) / 2 := by
    have hsingle : p i + l i + e i ≤ ∑ j, (p j + l j + e j) :=
      Finset.single_le_sum (fun j _ => Nat.zero_le (p j + l j + e j)) (Finset.mem_univ i)
    rw [hsum] at hsingle
    omega
  have hs : 6 * M5_single ≤ (2 * n - 5) * (m - h) := calc
    6 * M5_single ≤ 6 * ∑ i, rowQuinticCap (p i) (l i) (e i) :=
      Nat.mul_le_mul_left _ hrows
    _ = ∑ i, 6 * rowQuinticCap (p i) (l i) (e i) := Finset.mul_sum ..
    _ ≤ ∑ i, (2 * n - 5) * (p i + l i + e i) :=
      Finset.sum_le_sum fun i _ =>
        septic_row_growth_bound (by omega) (hp i) (hl i) (he i) (hi i)
    _ = (2 * n - 5) * (m - h) := by rw [← Finset.mul_sum, hsum]
  exact septic_global_quintic_bound hh hm hs (le_min hX₁ hX₂)

/-- The extracted border-apolar obstruction, with its remaining monomial
growth input explicit. This does not assert the unconditional septic bound. -/
public theorem esymm_seven_borderRank_ge_of_40_of_quintic_growth {n r : ℕ}
    (hn : 40 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7))
    (hgrowth : ∀ L : Set (Monomial n), UpperClosed L →
      (survivors (layer n 4) L).card ≤ n * (n - 3) / 2 →
      6 * (n + 1) * (survivors (layer n 5) L).card ≤
        n * (2 * n + 1) * (survivors (layer n 4) L).card) :
    Nat.choose n 3 + n * (n - 3) / 2 + 1 ≤ r := by
  by_contra hr
  have hr' : r ≤ Nat.choose n 3 + n * (n - 3) / 2 := by omega
  obtain ⟨L, hL, hm, hmissing⟩ := septic_extract_missing hn hb hr'
  exact septic_missing_family_contradiction hn hm hmissing (hgrowth L hL hm)

end WaringEsymm4
