module

public import WaringEsymm4.OddBorderRankComplete

import WaringEsymm4.SepticGeneralImprovementSealed
import WaringEsymm4.SepticGeneralImprovement
import WaringEsymm4.KruskalKatonaColonBounds
import Mathlib.Tactic

/-!
# Unconditional sharpened septic border Waring rank bound (`n ≥ 40`)

Completes the unconditional proof of Theorem 1.7:
`brk_ℂ(σ_{7, n}) ≥ C(n, 3) + n * (n - 3) / 2 + 1` for every `n ≥ 40`.

The algebraic extraction and numerical contradiction are supplied by
`SepticGeneralImprovementSealed` and `SepticGeneralImprovement`; this file
proves the quartic-to-quintic monomial survivor growth bound
`6 * (n + 1) * M_5 ≤ n * (2 * n + 1) * M_4` for upper-closed ideals with
`M_4 ≤ n * (n - 3) / 2` via single-repeated-variable row decomposition,
Kruskal–Katona (`card_triangles_le_kk2`), and two injections for mixed-square
quintics.
-/

namespace WaringEsymm4
open BorderApolarity QModule
open scoped Classical

/-! ### 1. Monomial support, downward closure, and single-row helpers -/

private def isMixedSquare {n : ℕ} (v : Monomial n) : Prop :=
  ∃ i j : Fin n, i ≠ j ∧ 2 ≤ v i ∧ 2 ≤ v j

private noncomputable def ones {n : ℕ} (v : Monomial n) : Finset (Fin n) :=
  Finset.univ.filter fun j => v j = 1

private noncomputable def supp {n : ℕ} (v : Monomial n) : Finset (Fin n) :=
  Finset.univ.filter fun j => 0 < v j

private def singleRowMonomial {n : ℕ} (i : Fin n) (k : ℕ)
    (S : Finset (Fin n)) : Monomial n :=
  fun j => if j = i then k else if j ∈ S then 1 else 0

private theorem survivor_divisor {n d D : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {u v : Monomial n}
    (hv : v ∈ survivors (layer n D) L) (hd : degree u = d)
    (hQ : InQ u) (huv : u ≤ v) : u ∈ survivors (layer n d) L := by
  obtain ⟨_, hvL⟩ := Finset.mem_filter.mp hv
  exact Finset.mem_filter.mpr ⟨mem_layer.mpr ⟨hd, hQ⟩, fun huL => hvL (hL huL huv)⟩

private theorem decrement_degree {n : ℕ} (v : Monomial n) (i : Fin n)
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

private theorem survivor_decrement {n d : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {v : Monomial n}
    (hv : v ∈ survivors (layer n (d + 1)) L) (i : Fin n)
    (hi : 0 < v i) (hQ : InQ (Function.update v i (v i - 1))) :
    Function.update v i (v i - 1) ∈ survivors (layer n d) L := by
  have hd := (mem_layer.mp (Finset.mem_filter.mp hv).1).1
  have he := decrement_degree v i hi
  apply survivor_divisor hL hv (by omega) hQ
  intro j
  by_cases hj : j = i <;> simp [hj]

private theorem singleRowMonomial_degree {n : ℕ} (i : Fin n) (k : ℕ)
    {S : Finset (Fin n)} (hi : i ∉ S) :
    degree (singleRowMonomial i k S) = k + S.card := by
  unfold degree
  rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ i)]
  have h0 : singleRowMonomial i k S i = k := by simp [singleRowMonomial]
  have h1 : ∑ j ∈ Finset.univ.erase i, singleRowMonomial i k S j =
      ∑ j ∈ Finset.univ.erase i, if j ∈ S then 1 else 0 :=
    Finset.sum_congr rfl fun j hj => by
      simp [singleRowMonomial, (Finset.mem_erase.mp hj).1]
  have hSsub : S ⊆ Finset.univ.erase i := fun j hj =>
    Finset.mem_erase.mpr ⟨fun h => hi (h ▸ hj), Finset.mem_univ j⟩
  rw [h0, h1, Finset.sum_boole, Finset.filter_mem_eq_inter,
    Finset.inter_eq_right.mpr hSsub]
  simp

private theorem singleRowMonomial_inQ {n : ℕ} (i : Fin n) {k : ℕ}
    (hk : 2 ≤ k) (S : Finset (Fin n)) : InQ (singleRowMonomial i k S) :=
  ⟨i, by simp [singleRowMonomial, hk]⟩

private theorem singleRowMonomial_not_mixed {n : ℕ} (i : Fin n) (k : ℕ)
    (S : Finset (Fin n)) : ¬ isMixedSquare (singleRowMonomial i k S) := by
  rintro ⟨a, b, hab, ha, hb⟩
  by_cases hai : a = i
  · subst hai
    have hbi : b ≠ a := Ne.symm hab
    simp only [singleRowMonomial, hbi, ite_false] at hb
    split_ifs at hb <;> omega
  · simp only [singleRowMonomial, hai, ite_false] at ha
    split_ifs at ha <;> omega

private theorem singleRowMonomial_ones {n : ℕ} (i : Fin n) {k : ℕ}
    (hk : 2 ≤ k) {S : Finset (Fin n)} (hi : i ∉ S) :
    ones (singleRowMonomial i k S) = S := by
  ext j
  simp only [ones, Finset.mem_filter, Finset.mem_univ, true_and]
  dsimp [singleRowMonomial]
  by_cases hj : j = i
  · subst hj
    simp only [ite_true]
    exact ⟨fun h => by omega, fun h => (hi h).elim⟩
  · simp only [hj, ite_false]
    split_ifs with h <;> simp [h]

private theorem eq_singleRowMonomial {n : ℕ} {v : Monomial n} {i : Fin n}
    (hi : 2 ≤ v i) (hm : ¬ isMixedSquare v) :
    v = singleRowMonomial i (v i) (ones v) := by
  funext j
  by_cases hj : j = i
  · simp [singleRowMonomial, hj]
  · have hvj : v j ≤ 1 := by
      by_contra h
      exact hm ⟨i, j, Ne.symm hj, hi, by omega⟩
    simp only [singleRowMonomial, hj, ite_false, ones, Finset.mem_filter,
      Finset.mem_univ, true_and]
    split_ifs with h <;> omega

private theorem ones_subset_erase {n : ℕ} {v : Monomial n} {i : Fin n}
    (hi : 2 ≤ v i) : ones v ⊆ Finset.univ.erase i := by
  intro j hj
  have hvj : v j = 1 := (Finset.mem_filter.mp hj).2
  refine Finset.mem_erase.mpr ⟨?_, Finset.mem_univ j⟩
  intro h
  subst h
  omega

private theorem singleRowMonomial_le {n : ℕ} (i : Fin n) {k₁ k₂ : ℕ}
    (hk : k₁ ≤ k₂) {S₁ S₂ : Finset (Fin n)} (hS : S₁ ⊆ S₂) :
    singleRowMonomial i k₁ S₁ ≤ singleRowMonomial i k₂ S₂ := by
  intro j
  dsimp [singleRowMonomial]
  split_ifs with h1 h2 h3
  · exact hk
  · exact le_rfl
  · exact (h3 (hS h2)).elim
  · exact Nat.zero_le _
  · exact le_rfl

private theorem degree_eq_val_add_ones_card {n : ℕ} {v : Monomial n} {i : Fin n}
    (hi : 2 ≤ v i) (hm : ¬ isMixedSquare v) :
    degree v = v i + (ones v).card := by
  have hi' : i ∉ ones v := fun h => by
    have := (Finset.mem_filter.mp h).2
    omega
  conv_lhs => rw [eq_singleRowMonomial hi hm]
  exact singleRowMonomial_degree i (v i) hi'

/-! ### 2. Mixed-square quintic structure and the two bounds on `X` -/

private theorem mixed_deg5_cases {n : ℕ} {v : Monomial n}
    (hd : degree v = 5) (hm : isMixedSquare v) :
    (∃ a b : Fin n, a ≠ b ∧ v a = 3 ∧ v b = 2 ∧
      ∀ k, k ≠ a → k ≠ b → v k = 0) ∨
    (∃ a b c : Fin n, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      v a = 2 ∧ v b = 2 ∧ v c = 1 ∧
      ∀ k, k ≠ a → k ≠ b → k ≠ c → v k = 0) := by
  obtain ⟨i, j, hij, hi, hj⟩ := hm
  have hsum_ij : v i + v j + ∑ k ∈ (Finset.univ.erase i).erase j, v k = 5 := by
    have h1 := Finset.add_sum_erase Finset.univ v (Finset.mem_univ i)
    have h2 := Finset.add_sum_erase (Finset.univ.erase i) v
      (Finset.mem_erase.mpr ⟨hij.symm, Finset.mem_univ j⟩)
    change ∑ k, v k = 5 at hd
    omega
  by_cases hbig : v i + v j = 5
  · left
    have hrest : ∑ k ∈ (Finset.univ.erase i).erase j, v k = 0 := by omega
    have hzero : ∀ k, k ≠ i → k ≠ j → v k = 0 := by
      intro k hki hkj
      have hkmem : k ∈ (Finset.univ.erase i).erase j :=
        Finset.mem_erase.mpr ⟨hkj, Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩⟩
      exact Finset.sum_eq_zero_iff.mp hrest k hkmem
    by_cases hi3 : v i = 3
    · exact ⟨i, j, hij, hi3, by omega, hzero⟩
    · exact ⟨j, i, hij.symm, by omega, by omega, fun k h1 h2 => hzero k h2 h1⟩
  · right
    have hi2 : v i = 2 := by omega
    have hj2 : v j = 2 := by omega
    have hrest : ∑ k ∈ (Finset.univ.erase i).erase j, v k = 1 := by omega
    have hex : ∃ c ∈ (Finset.univ.erase i).erase j, 0 < v c := by
      by_contra h
      push Not at h
      have hz : ∑ k ∈ (Finset.univ.erase i).erase j, v k = 0 :=
        Finset.sum_eq_zero fun k hk => Nat.eq_zero_of_le_zero (h k hk)
      omega
    obtain ⟨c, hc_mem, hc_pos⟩ := hex
    have hcj : c ≠ j := (Finset.mem_erase.mp hc_mem).1
    have hci : c ≠ i := (Finset.mem_erase.mp (Finset.mem_erase.mp hc_mem).2).1
    have hc_split := Finset.add_sum_erase ((Finset.univ.erase i).erase j) v hc_mem
    have hc1 : v c = 1 := by omega
    have hrest2 : ∑ k ∈ ((Finset.univ.erase i).erase j).erase c, v k = 0 := by omega
    refine ⟨i, j, c, hij, hci.symm, hcj.symm, hi2, hj2, hc1, ?_⟩
    intro k hki hkj hkc
    have hkmem : k ∈ ((Finset.univ.erase i).erase j).erase c :=
      Finset.mem_erase.mpr ⟨hkc, Finset.mem_erase.mpr ⟨hkj,
        Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩⟩⟩
    exact Finset.sum_eq_zero_iff.mp hrest2 k hkmem

private theorem exists_mixed_decrement {n : ℕ} {v : Monomial n}
    (hd : degree v = 5) (hm : isMixedSquare v) :
    ∃ k : Fin n, 0 < v k ∧ isMixedSquare (Function.update v k (v k - 1)) := by
  rcases mixed_deg5_cases hd hm with
    ⟨a, b, hab, ha, hb, _⟩ | ⟨a, b, c, hab, hac, hbc, ha, hb, hc, _⟩
  · refine ⟨a, by omega, a, b, hab, ?_, ?_⟩
    · simp [ha]
    · simp [hab.symm, hb]
  · refine ⟨c, by omega, a, b, hab, ?_, ?_⟩
    · simp [hac, ha]
    · simp [hbc, hb]

private theorem mixed_card_le_mul {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) :
    ((survivors (layer n 5) L).filter isMixedSquare).card ≤
      n * ((survivors (layer n 4) L).filter isMixedSquare).card := by
  let S₄ := survivors (layer n 4) L
  let H₄ := S₄.filter isMixedSquare
  let S₅ := survivors (layer n 5) L
  let X₅ := S₅.filter isMixedSquare
  by_cases hX : X₅ = ∅
  · change X₅.card ≤ n * H₄.card
    rw [hX, Finset.card_empty]
    exact Nat.zero_le _
  · obtain ⟨v₀, hv₀⟩ := Finset.nonempty_iff_ne_empty.mpr hX
    have hv₀_mix := (Finset.mem_filter.mp hv₀).2
    obtain ⟨i₀, _, _, _, _⟩ := hv₀_mix
    let g : Monomial n → Monomial n × Fin n := fun v =>
      if h : ∃ k : Fin n, 0 < v k ∧ isMixedSquare (Function.update v k (v k - 1)) then
        (Function.update v h.choose (v h.choose - 1), h.choose)
      else (v, i₀)
    have hsub : X₅.image g ⊆ H₄ ×ˢ (Finset.univ : Finset (Fin n)) := by
      intro p hp
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨hvS, hvM⟩ := Finset.mem_filter.mp hv
      have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
      have hex := exists_mixed_decrement hd hvM
      have hg : g v = (Function.update v hex.choose (v hex.choose - 1), hex.choose) := by
        simp [g, hex]
      rw [hg]
      obtain ⟨hpos, hmix⟩ := hex.choose_spec
      have hQ : InQ (Function.update v hex.choose (v hex.choose - 1)) := by
        obtain ⟨a, _, _, ha, _⟩ := hmix
        exact ⟨a, ha⟩
      exact Finset.mem_product.mpr ⟨Finset.mem_filter.mpr
        ⟨survivor_decrement hL hvS hex.choose hpos hQ, hmix⟩, Finset.mem_univ _⟩
    have hinj : Set.InjOn g X₅ := by
      intro v₁ hv₁ v₂ hv₂ heq
      obtain ⟨hv₁S, hv₁M⟩ := Finset.mem_filter.mp hv₁
      obtain ⟨hv₂S, hv₂M⟩ := Finset.mem_filter.mp hv₂
      have hex₁ := exists_mixed_decrement (mem_layer.mp (Finset.mem_filter.mp hv₁S).1).1 hv₁M
      have hex₂ := exists_mixed_decrement (mem_layer.mp (Finset.mem_filter.mp hv₂S).1).1 hv₂M
      simp only [g, hex₁, hex₂, dite_true, Prod.mk.injEq] at heq
      obtain ⟨hupd, hk⟩ := heq
      funext j
      by_cases hj : j = hex₁.choose
      · subst hj
        have hval := congrFun hupd hex₁.choose
        rw [← hk] at hval
        simp only [Function.update_self] at hval
        have h1 := hex₁.choose_spec.1
        have h2 := hex₂.choose_spec.1
        rw [← hk] at h2
        omega
      · have hval := congrFun hupd j
        rw [← hk] at hval
        simpa [Function.update_of_ne hj] using hval
    have hcard := Finset.card_le_card hsub
    rw [Finset.card_image_of_injOn hinj, Finset.card_product,
      Finset.card_univ, Fintype.card_fin, mul_comm] at hcard
    exact hcard

private theorem orderEmbOfFin_eq_of_eq {n k : ℕ} {s t : Finset (Fin n)}
    (hst : s = t) (hs : s.card = k) (ht : t.card = k) :
    s.orderEmbOfFin hs = t.orderEmbOfFin ht := by
  subst hst
  rfl

private noncomputable def mixedToSingle {n : ℕ} (v : Monomial n) : Monomial n :=
  if ∃ i, v i = 3 then
    if h2 : ∃ j, v j = 2 then Function.update v h2.choose 1 else v
  else if hs : (supp v).card = 3 then
    let e := (supp v).orderEmbOfFin hs
    if v (e 2) = 1 then Function.update v (e 1) 1
    else if v (e 0) = 1 then Function.update v (e 2) 1
    else Function.update v (e 0) 1
  else v

private theorem mixedToSingle_caseA {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {v : Monomial n}
    (hv : v ∈ (survivors (layer n 5) L).filter isMixedSquare)
    (h3 : ∃ i, v i = 3) :
    mixedToSingle v ∈ (survivors (layer n 4) L).filter (fun u => ¬ isMixedSquare u) ∧
    (∃ i, mixedToSingle v i = 3) ∧
    (∀ k, v k = if mixedToSingle v k = 1 then 2 else mixedToSingle v k) := by
  obtain ⟨hvS, hvM⟩ := Finset.mem_filter.mp hv
  have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
  rcases mixed_deg5_cases hd hvM with
    ⟨a, b, hab, ha, hb, hzero⟩ | ⟨a, b, c, _, _, _, ha, hb, hc, hzero⟩
  · have h2 : ∃ j, v j = 2 := ⟨b, hb⟩
    have hch : h2.choose = b := by
      have hvch := h2.choose_spec
      by_contra hne
      by_cases hca : h2.choose = a
      · rw [hca, ha] at hvch; omega
      · rw [hzero _ hca hne] at hvch; omega
    have hu : mixedToSingle v = Function.update v b 1 := by
      simp [mixedToSingle, h3, h2, hch]
    have huS : Function.update v b 1 ∈ survivors (layer n 4) L := by
      have hsub : 1 = v b - 1 := by omega
      rw [hsub]
      exact survivor_decrement hL hvS b (by omega) ⟨a, by simp [hab, ha]⟩
    have huNM : ¬ isMixedSquare (Function.update v b 1) := by
      rintro ⟨x, y, hxy, hx, hy⟩
      have hx_eq : x = a := by
        by_contra hxa
        by_cases hxb : x = b
        · subst hxb; simp at hx
        · simp [hxb, hzero x hxa hxb] at hx
      have hy_eq : y = a := by
        by_contra hya
        by_cases hyb : y = b
        · subst hyb; simp at hy
        · simp [hyb, hzero y hya hyb] at hy
      exact hxy (hx_eq.trans hy_eq.symm)
    refine ⟨?_, ⟨a, ?_⟩, ?_⟩
    · rw [hu]
      exact Finset.mem_filter.mpr ⟨huS, huNM⟩
    · rw [hu]; simp [hab, ha]
    · intro k
      rw [hu]
      by_cases hkb : k = b
      · subst hkb; simp [hb]
      · by_cases hka : k = a
        · subst hka; simp [hab, ha]
        · simp [hkb, hzero k hka hkb]
  · exfalso
    obtain ⟨i, hi⟩ := h3
    by_cases hia : i = a
    · subst hia; omega
    · by_cases hib : i = b
      · subst hib; omega
      · by_cases hic : i = c
        · subst hic; omega
        · rw [hzero i hia hib hic] at hi; omega

private theorem update_update_cancel {n : ℕ} (v : Monomial n) (j : Fin n) (a : ℕ)
    (hv : v j = a) : Function.update (Function.update v j 1) j a = v := by
  funext k
  by_cases hk : k = j
  · subst hk; simp [hv]
  · simp [hk]

private theorem caseB_step {n : ℕ} {L : Set (Monomial n)} (hL : UpperClosed L)
    {v : Monomial n} (hvS : v ∈ survivors (layer n 5) L)
    (hv_le2 : ∀ k, v k ≤ 2) {dec keep other : Fin n}
    (hdk : dec ≠ keep) (hdo : dec ≠ other)
    (hset : ({dec, keep, other} : Finset (Fin n)) = supp v)
    (hvd : v dec = 2) (hvk : v keep = 2) (hvo : v other = 1) :
    Function.update v dec 1 ∈ (survivors (layer n 4) L).filter (fun w => ¬ isMixedSquare w) ∧
    (¬ ∃ i, Function.update v dec 1 i = 3) ∧
    supp (Function.update v dec 1) = supp v := by
  have huS : Function.update v dec 1 ∈ survivors (layer n 4) L := by
    have h1 : 1 = v dec - 1 := by omega
    rw [h1]
    exact survivor_decrement hL hvS dec (by omega)
      ⟨keep, by rw [Function.update_of_ne hdk.symm, hvk]⟩
  have huNM : ¬ isMixedSquare (Function.update v dec 1) := by
    rintro ⟨x, y, hxy, hx, hy⟩
    have honly : ∀ z, 2 ≤ Function.update v dec 1 z → z = keep := by
      intro z hz
      by_contra hzk
      by_cases hzd : z = dec
      · subst hzd; rw [Function.update_self] at hz; omega
      · rw [Function.update_of_ne hzd] at hz
        by_cases hzo : z = other
        · subst hzo; omega
        · have hzn : z ∉ supp v := by
            rw [← hset]; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
          simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and] at hzn
          omega
    exact hxy ((honly x hx).trans (honly y hy).symm)
  have hu3 : ¬ ∃ i, Function.update v dec 1 i = 3 := by
    rintro ⟨i, hi⟩
    by_cases hid : i = dec
    · subst hid; rw [Function.update_self] at hi; omega
    · rw [Function.update_of_ne hid] at hi
      have := hv_le2 i; omega
  have hsu : supp (Function.update v dec 1) = supp v := by
    ext k
    simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases hkd : k = dec
    · subst hkd; rw [Function.update_self, hvd]; simp
    · rw [Function.update_of_ne hkd]
  exact ⟨Finset.mem_filter.mpr ⟨huS, huNM⟩, hu3, hsu⟩

private theorem triple_perm_bac {α : Type*} [DecidableEq α] (a b c : α) :
    ({b, a, c} : Finset α) = {a, b, c} := by
  ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto

private theorem triple_perm_cba {α : Type*} [DecidableEq α] (a b c : α) :
    ({c, b, a} : Finset α) = {a, b, c} := by
  ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto

private theorem triple_perm_acb {α : Type*} [DecidableEq α] (a b c : α) :
    ({a, c, b} : Finset α) = {a, b, c} := by
  ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto

private theorem mixedToSingle_caseB_of_emb {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {v : Monomial n}
    (hvS : v ∈ survivors (layer n 5) L)
    (h3 : ¬ ∃ i, v i = 3)
    (hsv : (supp v).card = 3)
    (e : Fin 3 ↪o Fin n) (he : e = (supp v).orderEmbOfFin hsv)
    (hsupp_e : ({e 0, e 1, e 2} : Finset (Fin n)) = supp v)
    (hv_le2 : ∀ k, v k ≤ 2)
    (hv0_pos : 0 < v (e 0)) (hv1_pos : 0 < v (e 1)) (hv2_pos : 0 < v (e 2))
    (hsum_e : v (e 0) + v (e 1) + v (e 2) = 5) :
    mixedToSingle v ∈ (survivors (layer n 4) L).filter (fun w => ¬ isMixedSquare w) ∧
    (¬ ∃ i, mixedToSingle v i = 3) ∧
    supp (mixedToSingle v) = supp v ∧
    (∃ hsu : (supp (mixedToSingle v)).card = 3,
      let e' := (supp (mixedToSingle v)).orderEmbOfFin hsu
      v = if mixedToSingle v (e' 0) = 2 then Function.update (mixedToSingle v) (e' 1) 2
          else if mixedToSingle v (e' 1) = 2 then Function.update (mixedToSingle v) (e' 2) 2
          else Function.update (mixedToSingle v) (e' 0) 2) := by
  have h01 : e 0 ≠ e 1 := e.injective.ne (by decide)
  have h02 : e 0 ≠ e 2 := e.injective.ne (by decide)
  have h12 : e 1 ≠ e 2 := e.injective.ne (by decide)
  have hv0_le := hv_le2 (e 0)
  have hv1_le := hv_le2 (e 1)
  have hv2_le := hv_le2 (e 2)
  have hu_def : mixedToSingle v =
      if v (e 2) = 1 then Function.update v (e 1) 1
      else if v (e 0) = 1 then Function.update v (e 2) 1
      else Function.update v (e 0) 1 := by
    unfold mixedToSingle
    simp only [h3, hsv, ite_false, dite_true, ← he]
  by_cases h21 : v (e 2) = 1
  · have hv0 : v (e 0) = 2 := by omega
    have hv1 : v (e 1) = 2 := by omega
    have hu_eq : mixedToSingle v = Function.update v (e 1) 1 := by
      simp only [hu_def, h21, ite_true]
    have hset : ({e 1, e 0, e 2} : Finset (Fin n)) = supp v :=
      (triple_perm_bac (e 0) (e 1) (e 2)).trans hsupp_e
    obtain ⟨hmem, hno3, hsu⟩ := caseB_step hL hvS hv_le2 h01.symm h12 hset hv1 hv0 h21
    rw [← hu_eq] at hmem hno3 hsu
    have hsu_card : (supp (mixedToSingle v)).card = 3 := by rw [hsu, hsv]
    refine ⟨hmem, hno3, hsu, hsu_card, ?_⟩
    dsimp only
    rw [(orderEmbOfFin_eq_of_eq hsu hsu_card hsv).trans he.symm, hu_eq]
    have hu0 : Function.update v (e 1) 1 (e 0) = 2 := by
      rw [Function.update_of_ne h01, hv0]
    simp only [hu0, ite_true]
    exact (update_update_cancel v (e 1) 2 hv1).symm
  · by_cases h01' : v (e 0) = 1
    · have hv1 : v (e 1) = 2 := by omega
      have hv2 : v (e 2) = 2 := by omega
      have hu_eq : mixedToSingle v = Function.update v (e 2) 1 := by
        simp only [hu_def, h21, h01', ite_false, ite_true]
      have hset : ({e 2, e 1, e 0} : Finset (Fin n)) = supp v :=
        (triple_perm_cba (e 0) (e 1) (e 2)).trans hsupp_e
      obtain ⟨hmem, hno3, hsu⟩ := caseB_step hL hvS hv_le2 h12.symm h02.symm hset hv2 hv1 h01'
      rw [← hu_eq] at hmem hno3 hsu
      have hsu_card : (supp (mixedToSingle v)).card = 3 := by rw [hsu, hsv]
      refine ⟨hmem, hno3, hsu, hsu_card, ?_⟩
      dsimp only
      rw [(orderEmbOfFin_eq_of_eq hsu hsu_card hsv).trans he.symm, hu_eq]
      have hu0 : Function.update v (e 2) 1 (e 0) ≠ 2 := by
        rw [Function.update_of_ne h02, h01']; decide
      have hu1 : Function.update v (e 2) 1 (e 1) = 2 := by
        rw [Function.update_of_ne h12, hv1]
      simp only [hu0, hu1, ite_false, ite_true]
      exact (update_update_cancel v (e 2) 2 hv2).symm
    · have hv1 : v (e 1) = 1 := by omega
      have hv0 : v (e 0) = 2 := by omega
      have hv2 : v (e 2) = 2 := by omega
      have hu_eq : mixedToSingle v = Function.update v (e 0) 1 := by
        simp only [hu_def, h21, h01', ite_false]
      have hset : ({e 0, e 2, e 1} : Finset (Fin n)) = supp v :=
        (triple_perm_acb (e 0) (e 1) (e 2)).trans hsupp_e
      obtain ⟨hmem, hno3, hsu⟩ := caseB_step hL hvS hv_le2 h02 h01 hset hv0 hv2 hv1
      rw [← hu_eq] at hmem hno3 hsu
      have hsu_card : (supp (mixedToSingle v)).card = 3 := by rw [hsu, hsv]
      refine ⟨hmem, hno3, hsu, hsu_card, ?_⟩
      dsimp only
      rw [(orderEmbOfFin_eq_of_eq hsu hsu_card hsv).trans he.symm, hu_eq]
      have hu0 : Function.update v (e 0) 1 (e 0) ≠ 2 := by
        rw [Function.update_self]; decide
      have hu1 : Function.update v (e 0) 1 (e 1) ≠ 2 := by
        rw [Function.update_of_ne h01.symm, hv1]; decide
      simp only [hu0, hu1, ite_false]
      exact (update_update_cancel v (e 0) 2 hv0).symm

private theorem mixedToSingle_caseB {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {v : Monomial n}
    (hv : v ∈ (survivors (layer n 5) L).filter isMixedSquare)
    (h3 : ¬ ∃ i, v i = 3) :
    mixedToSingle v ∈ (survivors (layer n 4) L).filter (fun w => ¬ isMixedSquare w) ∧
    (¬ ∃ i, mixedToSingle v i = 3) ∧
    supp (mixedToSingle v) = supp v ∧
    (∃ hsu : (supp (mixedToSingle v)).card = 3,
      let e := (supp (mixedToSingle v)).orderEmbOfFin hsu
      v = if mixedToSingle v (e 0) = 2 then Function.update (mixedToSingle v) (e 1) 2
          else if mixedToSingle v (e 1) = 2 then Function.update (mixedToSingle v) (e 2) 2
          else Function.update (mixedToSingle v) (e 0) 2) := by
  obtain ⟨hvS, hvM⟩ := Finset.mem_filter.mp hv
  have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
  rcases mixed_deg5_cases hd hvM with
    ⟨a, _, _, ha, _, _⟩ | ⟨a, b, c, hab, hac, hbc, ha, hb, hc, hzero⟩
  · exact (h3 ⟨a, ha⟩).elim
  · have hsupp_eq : supp v = {a, b, c} := by
      ext k
      simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and,
        Finset.mem_insert, Finset.mem_singleton]
      constructor
      · intro hk
        by_contra hne
        push Not at hne
        rw [hzero k hne.1 hne.2.1 hne.2.2] at hk
        omega
      · rintro (rfl | rfl | rfl) <;> omega
    have hsv : (supp v).card = 3 := by
      rw [hsupp_eq, Finset.card_insert_of_notMem (by simp [hab, hac]),
        Finset.card_pair hbc]
    let e := (supp v).orderEmbOfFin hsv
    have he0 : e 0 ∈ supp v := (supp v).orderEmbOfFin_mem hsv 0
    have he1 : e 1 ∈ supp v := (supp v).orderEmbOfFin_mem hsv 1
    have he2 : e 2 ∈ supp v := (supp v).orderEmbOfFin_mem hsv 2
    have h01 : e 0 ≠ e 1 := e.injective.ne (by decide)
    have h02 : e 0 ≠ e 2 := e.injective.ne (by decide)
    have h12 : e 1 ≠ e 2 := e.injective.ne (by decide)
    have hsupp_e : ({e 0, e 1, e 2} : Finset (Fin n)) = supp v := by
      apply Finset.eq_of_subset_of_card_le
      · intro k hk
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl | rfl <;> assumption
      · rw [hsv, Finset.card_insert_of_notMem (by simp [h01, h02]), Finset.card_pair h12]
    have hv_le2 : ∀ k, v k ≤ 2 := by
      intro k
      by_cases hka : k = a
      · subst hka; omega
      · by_cases hkb : k = b
        · subst hkb; omega
        · by_cases hkc : k = c
          · subst hkc; omega
          · rw [hzero k hka hkb hkc]; omega
    have hv0_pos : 0 < v (e 0) := (Finset.mem_filter.mp he0).2
    have hv1_pos : 0 < v (e 1) := (Finset.mem_filter.mp he1).2
    have hv2_pos : 0 < v (e 2) := (Finset.mem_filter.mp he2).2
    have hsum_e : v (e 0) + v (e 1) + v (e 2) = 5 := by
      have hs1 : ∑ k ∈ supp v, v k = degree v := by
        unfold degree
        exact Finset.sum_subset (Finset.subset_univ _) fun k _ hk => by
          simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and] at hk
          omega
      rw [← hsupp_e, Finset.sum_insert (by simp [h01, h02]),
        Finset.sum_pair h12] at hs1
      omega
    exact mixedToSingle_caseB_of_emb hL hvS h3 hsv e rfl hsupp_e hv_le2
      hv0_pos hv1_pos hv2_pos hsum_e

private theorem mixed_card_le_single {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) :
    ((survivors (layer n 5) L).filter isMixedSquare).card ≤
      ((survivors (layer n 4) L).filter (fun u => ¬ isMixedSquare u)).card := by
  let X₅ := (survivors (layer n 5) L).filter isMixedSquare
  let R₄ := (survivors (layer n 4) L).filter (fun u => ¬ isMixedSquare u)
  have hsub : X₅.image mixedToSingle ⊆ R₄ := by
    intro u hu
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
    by_cases h3 : ∃ i, v i = 3
    · exact (mixedToSingle_caseA hL hv h3).1
    · exact (mixedToSingle_caseB hL hv h3).1
  have hinj : Set.InjOn mixedToSingle (X₅ : Set (Monomial n)) := by
    intro v₁ hv₁ v₂ hv₂ heq
    by_cases h1 : ∃ i, v₁ i = 3
    · obtain ⟨_, h1_3, h1_rec⟩ := mixedToSingle_caseA hL hv₁ h1
      by_cases h2 : ∃ i, v₂ i = 3
      · obtain ⟨_, _, h2_rec⟩ := mixedToSingle_caseA hL hv₂ h2
        funext k
        rw [h1_rec k, h2_rec k, heq]
      · obtain ⟨_, h2_no3, _, _⟩ := mixedToSingle_caseB hL hv₂ h2
        exact (h2_no3 (heq ▸ h1_3)).elim
    · obtain ⟨_, h1_no3, _, hsu₁, h1_rec⟩ := mixedToSingle_caseB hL hv₁ h1
      by_cases h2 : ∃ i, v₂ i = 3
      · obtain ⟨_, h2_3, _⟩ := mixedToSingle_caseA hL hv₂ h2
        exact (h1_no3 (heq.symm ▸ h2_3)).elim
      · obtain ⟨_, _, _, hsu₂, h2_rec⟩ := mixedToSingle_caseB hL hv₂ h2
        have hsu_eq : supp (mixedToSingle v₁) = supp (mixedToSingle v₂) :=
          congrArg supp heq
        have he_eq := orderEmbOfFin_eq_of_eq hsu_eq hsu₁ hsu₂
        rw [h1_rec, h2_rec, he_eq, heq]
  have hcard := Finset.card_le_card hsub
  rwa [Finset.card_image_of_injOn hinj] at hcard

/-! ### 3. Row decomposition and global quintic growth -/

private theorem septic_quintic_growth {n : ℕ} (hn : 40 ≤ n)
    {L : Set (Monomial n)} (hL : UpperClosed L)
    (hm : (survivors (layer n 4) L).card ≤ n * (n - 3) / 2) :
    6 * (n + 1) * (survivors (layer n 5) L).card ≤
      n * (2 * n + 1) * (survivors (layer n 4) L).card := by
  let S₄ := survivors (layer n 4) L
  let H₄ := S₄.filter isMixedSquare
  let R₄ := S₄.filter (fun v => ¬ isMixedSquare v)
  let S₅ := survivors (layer n 5) L
  let X₅ := S₅.filter isMixedSquare
  let R₅ := S₅.filter (fun v => ¬ isMixedSquare v)
  have hS₄_split : H₄.card + R₄.card = S₄.card :=
    Finset.card_filter_add_card_filter_not (s := S₄) isMixedSquare
  have hS₅_split : X₅.card + R₅.card = S₅.card :=
    Finset.card_filter_add_card_filter_not (s := S₅) isMixedSquare
  have hh_le : H₄.card ≤ S₄.card := by omega
  -- Quartic row partition
  let R₄_row (i : Fin n) := R₄.filter fun v => 2 ≤ v i
  let P₄ (i : Fin n) := R₄.filter fun v => v i = 4
  let L₄ (i : Fin n) := R₄.filter fun v => v i = 3
  let E₄ (i : Fin n) := R₄.filter fun v => v i = 2
  let p (i : Fin n) := (P₄ i).card
  let l (i : Fin n) := (L₄ i).card
  let e (i : Fin n) := (E₄ i).card
  have hR₄_union : Finset.univ.biUnion R₄_row = R₄ := by
    ext v
    simp only [R₄_row, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_filter]
    constructor
    · rintro ⟨_, hv, _⟩; exact hv
    · intro hv
      have hQ := (mem_layer.mp (Finset.mem_filter.mp (Finset.mem_filter.mp hv).1).1).2
      obtain ⟨i, hi⟩ := hQ
      exact ⟨i, hv, hi⟩
  have hR₄_disj : Set.PairwiseDisjoint (↑(Finset.univ : Finset (Fin n))) R₄_row := by
    intro i _ j _ hij
    exact Finset.disjoint_left.mpr fun v hvi hvj =>
      (Finset.mem_filter.mp (Finset.mem_filter.mp hvi).1).2
        ⟨i, j, hij, (Finset.mem_filter.mp hvi).2, (Finset.mem_filter.mp hvj).2⟩
  have hR₄_row_card (i : Fin n) : (R₄_row i).card = p i + l i + e i := by
    have hdisj_PL : Disjoint (P₄ i) (L₄ i) := Finset.disjoint_left.mpr fun v h1 h2 => by
      have := (Finset.mem_filter.mp h1).2; have := (Finset.mem_filter.mp h2).2; omega
    have hdisj_PLE : Disjoint (P₄ i ∪ L₄ i) (E₄ i) := Finset.disjoint_left.mpr fun v h1 h2 => by
      have h2' := (Finset.mem_filter.mp h2).2
      rcases Finset.mem_union.mp h1 with h | h <;>
        (have := (Finset.mem_filter.mp h).2; omega)
    have hunion : R₄_row i = (P₄ i ∪ L₄ i) ∪ E₄ i := by
      ext v
      simp only [R₄_row, P₄, L₄, E₄, Finset.mem_union, Finset.mem_filter]
      constructor
      · rintro ⟨hv, hvi⟩
        have hd := (mem_layer.mp (Finset.mem_filter.mp (Finset.mem_filter.mp hv).1).1).1
        have hle : v i ≤ degree v :=
          Finset.single_le_sum (fun j _ => Nat.zero_le (v j)) (Finset.mem_univ i)
        have : v i = 4 ∨ v i = 3 ∨ v i = 2 := by omega
        rcases this with h | h | h
        · exact Or.inl (Or.inl ⟨hv, h⟩)
        · exact Or.inl (Or.inr ⟨hv, h⟩)
        · exact Or.inr ⟨hv, h⟩
      · rintro ((⟨hv, h⟩ | ⟨hv, h⟩) | ⟨hv, h⟩) <;> exact ⟨hv, by omega⟩
    rw [hunion, Finset.card_union_of_disjoint hdisj_PLE,
      Finset.card_union_of_disjoint hdisj_PL]
  have hsum_rows : ∑ i : Fin n, (p i + l i + e i) = S₄.card - H₄.card := by
    have hcard := Finset.card_biUnion hR₄_disj
    rw [hR₄_union] at hcard
    rw [show S₄.card - H₄.card = R₄.card by omega, hcard]
    exact Finset.sum_congr rfl fun i _ => (hR₄_row_card i).symm
  -- Neighbor sets and edge sets for each row `i`
  let N₁ (i : Fin n) := (Finset.univ.erase i).filter fun j =>
    singleRowMonomial i 3 {j} ∈ L₄ i
  let ℰ (i : Fin n) := ((Finset.univ.erase i).powersetCard 2).filter fun s =>
    singleRowMonomial i 2 s ∈ E₄ i
  have hN₁_card (i : Fin n) : (N₁ i).card = l i := by
    have himg : (N₁ i).image (fun j => singleRowMonomial i 3 {j}) = L₄ i := by
      ext v
      simp only [N₁, Finset.mem_image, Finset.mem_filter, Finset.mem_erase,
        Finset.mem_univ, and_true]
      constructor
      · rintro ⟨j, ⟨_, hj⟩, rfl⟩; exact hj
      · intro hv
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
        have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
        have hc1 : (ones v).card = 1 := by omega
        obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hc1
        have hji : j ≠ i := (Finset.mem_erase.mp (ones_subset_erase (by omega : 2 ≤ v i)
          (hj ▸ Finset.mem_singleton_self j))).1
        have hv_eq : singleRowMonomial i 3 {j} = v := by
          rw [← hj, ← hvi]
          exact (eq_singleRowMonomial (by omega : 2 ≤ v i) hvNM).symm
        exact ⟨j, ⟨hji, hv_eq.symm ▸ hv⟩, hv_eq⟩
    have hinj : Set.InjOn (fun j => singleRowMonomial i 3 {j}) (N₁ i) := by
      intro j₁ hj₁ j₂ hj₂ heq
      have h1 : i ∉ ({j₁} : Finset (Fin n)) := by
        simp [(Finset.mem_erase.mp (Finset.mem_filter.mp hj₁).1).1.symm]
      have h2 : i ∉ ({j₂} : Finset (Fin n)) := by
        simp [(Finset.mem_erase.mp (Finset.mem_filter.mp hj₂).1).1.symm]
      have hones := congrArg ones heq
      rw [singleRowMonomial_ones i (by omega) h1, singleRowMonomial_ones i (by omega) h2] at hones
      exact Finset.singleton_injective hones
    rw [← Finset.card_image_of_injOn hinj, himg]
  have hℰ_card (i : Fin n) : (ℰ i).card = e i := by
    have himg : (ℰ i).image (fun s => singleRowMonomial i 2 s) = E₄ i := by
      ext v
      simp only [ℰ, Finset.mem_image, Finset.mem_filter, Finset.mem_powersetCard]
      constructor
      · rintro ⟨s, ⟨_, hs⟩, rfl⟩; exact hs
      · intro hv
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
        have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
        have hv_eq : singleRowMonomial i 2 (ones v) = v := by
          rw [← hvi]
          exact (eq_singleRowMonomial (by omega : 2 ≤ v i) hvNM).symm
        exact ⟨ones v, ⟨⟨ones_subset_erase (by omega), by omega⟩, hv_eq.symm ▸ hv⟩, hv_eq⟩
    have hinj : Set.InjOn (fun s => singleRowMonomial i 2 s) (ℰ i) := by
      intro s₁ hs₁ s₂ hs₂ heq
      have h1 : i ∉ s₁ := fun h =>
        (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp (Finset.mem_filter.mp hs₁).1).1 h)).1 rfl
      have h2 : i ∉ s₂ := fun h =>
        (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp (Finset.mem_filter.mp hs₂).1).1 h)).1 rfl
      have hones := congrArg ones heq
      rwa [singleRowMonomial_ones i (by omega) h1, singleRowMonomial_ones i (by omega) h2] at hones
    rw [← Finset.card_image_of_injOn hinj, himg]
  have hp_le (i : Fin n) : p i ≤ 1 := by
    have hsub : P₄ i ⊆ {singleRowMonomial i 4 ∅} := by
      intro v hv
      obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
      obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
      have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
      have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
      have he0 : ones v = ∅ := Finset.card_eq_zero.mp (by omega)
      rw [Finset.mem_singleton, ← he0, ← hvi]
      exact eq_singleRowMonomial (by omega) hvNM
    exact (Finset.card_le_card hsub).trans (by simp)
  have hl_le (i : Fin n) : l i ≤ n - 1 := by
    rw [← hN₁_card i]
    calc
      (N₁ i).card ≤ (Finset.univ.erase i).card := Finset.card_le_card (Finset.filter_subset _ _)
      _ = n - 1 := by rw [Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ, Fintype.card_fin]
  have he_le (i : Fin n) : e i ≤ Nat.choose (n - 1) 2 := by
    rw [← hℰ_card i]
    calc
      (ℰ i).card ≤ ((Finset.univ.erase i).powersetCard 2).card :=
        Finset.card_le_card (Finset.filter_subset _ _)
      _ = Nat.choose (n - 1) 2 := by
        rw [Finset.card_powersetCard, Finset.card_erase_of_mem (Finset.mem_univ i),
          Finset.card_univ, Fintype.card_fin]
  -- Quintic single-row decomposition
  let R₅_row (i : Fin n) := R₅.filter fun v => 2 ≤ v i
  have hR₅_union : Finset.univ.biUnion R₅_row = R₅ := by
    ext v
    simp only [R₅_row, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_filter]
    constructor
    · rintro ⟨_, hv, _⟩; exact hv
    · intro hv
      have hQ := (mem_layer.mp (Finset.mem_filter.mp (Finset.mem_filter.mp hv).1).1).2
      obtain ⟨i, hi⟩ := hQ
      exact ⟨i, hv, hi⟩
  have hR₅_disj : Set.PairwiseDisjoint (↑(Finset.univ : Finset (Fin n))) R₅_row := by
    intro i _ j _ hij
    exact Finset.disjoint_left.mpr fun v hvi hvj =>
      (Finset.mem_filter.mp (Finset.mem_filter.mp hvi).1).2
        ⟨i, j, hij, (Finset.mem_filter.mp hvi).2, (Finset.mem_filter.mp hvj).2⟩
  have hR₅_row_le (i : Fin n) : (R₅_row i).card ≤ rowQuinticCap (p i) (l i) (e i) := by
    let Q5 := R₅.filter fun v => v i = 5
    let Q4 := R₅.filter fun v => v i = 4
    let Q3 := R₅.filter fun v => v i = 3
    let Q2 := R₅.filter fun v => v i = 2
    have hsub_all : R₅_row i ⊆ Q5 ∪ (Q4 ∪ (Q3 ∪ Q2)) := by
      intro v hv
      obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
      have hd := (mem_layer.mp (Finset.mem_filter.mp (Finset.mem_filter.mp hvR).1).1).1
      have hle : v i ≤ degree v :=
        Finset.single_le_sum (fun j _ => Nat.zero_le (v j)) (Finset.mem_univ i)
      simp only [Q5, Q4, Q3, Q2, Finset.mem_union, Finset.mem_filter]
      have : v i = 5 ∨ v i = 4 ∨ v i = 3 ∨ v i = 2 := by omega
      rcases this with h | h | h | h
      · exact Or.inl ⟨hvR, h⟩
      · exact Or.inr (Or.inl ⟨hvR, h⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hvR, h⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨hvR, h⟩))
    have hQ5 : Q5.card ≤ p i := by
      by_cases hne : Q5.Nonempty
      · obtain ⟨v₀, hv₀⟩ := hne
        obtain ⟨hv₀R, hv₀i⟩ := Finset.mem_filter.mp hv₀
        obtain ⟨hv₀S, hv₀NM⟩ := Finset.mem_filter.mp hv₀R
        have hmemP : singleRowMonomial i 4 ∅ ∈ P₄ i := by
          refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
            singleRowMonomial_not_mixed i 4 ∅⟩, by simp [singleRowMonomial]⟩
          apply survivor_divisor hL hv₀S (by simpa using singleRowMonomial_degree i 4 (Finset.notMem_empty i))
            (singleRowMonomial_inQ i (by omega) ∅)
          rw [eq_singleRowMonomial (by omega : 2 ≤ v₀ i) hv₀NM, hv₀i]
          exact singleRowMonomial_le i (by omega) (Finset.empty_subset _)
        have hsub5 : Q5 ⊆ {singleRowMonomial i 5 ∅} := by
          intro v hv
          obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
          obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
          have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
          have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
          have he0 : ones v = ∅ := Finset.card_eq_zero.mp (by omega)
          rw [Finset.mem_singleton, ← he0, ← hvi]
          exact eq_singleRowMonomial (by omega) hvNM
        have hcard5 : Q5.card ≤ 1 := (Finset.card_le_card hsub5).trans (by simp)
        have hp1 : 1 ≤ p i := Finset.card_pos.mpr ⟨_, hmemP⟩
        omega
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.card_empty]
        exact Nat.zero_le _
    have hQ4 : Q4.card ≤ p i * l i := by
      by_cases hne : Q4.Nonempty
      · obtain ⟨v₀, hv₀⟩ := hne
        obtain ⟨hv₀R, hv₀i⟩ := Finset.mem_filter.mp hv₀
        obtain ⟨hv₀S, hv₀NM⟩ := Finset.mem_filter.mp hv₀R
        have hmemP : singleRowMonomial i 4 ∅ ∈ P₄ i := by
          refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
            singleRowMonomial_not_mixed i 4 ∅⟩, by simp [singleRowMonomial]⟩
          apply survivor_divisor hL hv₀S (by simpa using singleRowMonomial_degree i 4 (Finset.notMem_empty i))
            (singleRowMonomial_inQ i (by omega) ∅)
          rw [eq_singleRowMonomial (by omega : 2 ≤ v₀ i) hv₀NM, hv₀i]
          exact singleRowMonomial_le i le_rfl (Finset.empty_subset _)
        have hp1 : 1 ≤ p i := Finset.card_pos.mpr ⟨_, hmemP⟩
        have hsub4 : Q4 ⊆ (N₁ i).image (fun j => singleRowMonomial i 4 {j}) := by
          intro v hv
          obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
          obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
          have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
          have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
          have hc1 : (ones v).card = 1 := by omega
          obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hc1
          have hji : j ≠ i := (Finset.mem_erase.mp (ones_subset_erase (by omega : 2 ≤ v i)
            (hj ▸ Finset.mem_singleton_self j))).1
          have hv_eq : v = singleRowMonomial i 4 {j} := by
            rw [← hj, ← hvi]
            exact eq_singleRowMonomial (by omega) hvNM
          have hmemL : singleRowMonomial i 3 {j} ∈ L₄ i := by
            refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
              singleRowMonomial_not_mixed i 3 {j}⟩, by simp [singleRowMonomial]⟩
            apply survivor_divisor hL hvS
              (by rw [singleRowMonomial_degree i 3 (by simp [hji.symm]), Finset.card_singleton])
              (singleRowMonomial_inQ i (by omega) {j})
            rw [hv_eq]
            exact singleRowMonomial_le i (by omega) Finset.Subset.rfl
          exact Finset.mem_image.mpr ⟨j, Finset.mem_filter.mpr
            ⟨Finset.mem_erase.mpr ⟨hji, Finset.mem_univ j⟩, hmemL⟩, hv_eq.symm⟩
        have hcard4 : Q4.card ≤ l i := by
          calc
            Q4.card ≤ ((N₁ i).image (fun j => singleRowMonomial i 4 {j})).card :=
              Finset.card_le_card hsub4
            _ ≤ (N₁ i).card := Finset.card_image_le
            _ = l i := hN₁_card i
        calc
          Q4.card ≤ 1 * l i := by simpa using hcard4
          _ ≤ p i * l i := Nat.mul_le_mul_right (l i) hp1
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.card_empty]
        exact Nat.zero_le _
    have hQ3 : Q3.card ≤ min (e i) (Nat.choose (l i) 2) := by
      have hinj3 : Set.InjOn ones (Q3 : Set (Monomial n)) := by
        intro v₁ hv₁ v₂ hv₂ heq
        obtain ⟨hv₁R, hv₁i⟩ := Finset.mem_filter.mp hv₁
        obtain ⟨hv₂R, hv₂i⟩ := Finset.mem_filter.mp hv₂
        rw [eq_singleRowMonomial (by omega : 2 ≤ v₁ i) (Finset.mem_filter.mp hv₁R).2,
          eq_singleRowMonomial (by omega : 2 ≤ v₂ i) (Finset.mem_filter.mp hv₂R).2,
          hv₁i, hv₂i, heq]
      have hcard3 : Q3.card = (Q3.image ones).card := (Finset.card_image_of_injOn hinj3).symm
      apply le_min
      · rw [hcard3, ← hℰ_card i]
        apply Finset.card_le_card
        intro s hs
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hs
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
        have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
        have hsub_er := ones_subset_erase (by omega : 2 ≤ v i)
        have hi_not : i ∉ ones v := fun h => (Finset.mem_erase.mp (hsub_er h)).1 rfl
        have hmemE : singleRowMonomial i 2 (ones v) ∈ E₄ i := by
          refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
            singleRowMonomial_not_mixed i 2 (ones v)⟩, by simp [singleRowMonomial]⟩
          apply survivor_divisor hL hvS
            (by rw [singleRowMonomial_degree i 2 hi_not]; omega)
            (singleRowMonomial_inQ i (by omega) (ones v))
          conv_rhs => rw [eq_singleRowMonomial (by omega : 2 ≤ v i) hvNM, hvi]
          exact singleRowMonomial_le i (by omega) Finset.Subset.rfl
        exact Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr ⟨hsub_er, by omega⟩, hmemE⟩
      · rw [hcard3, ← hN₁_card i, ← Finset.card_powersetCard]
        apply Finset.card_le_card
        intro s hs
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hs
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
        have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
        have hsub_er := ones_subset_erase (by omega : 2 ≤ v i)
        refine Finset.mem_powersetCard.mpr ⟨?_, by omega⟩
        intro j hj
        have hji : j ≠ i := (Finset.mem_erase.mp (hsub_er hj)).1
        refine Finset.mem_filter.mpr ⟨hsub_er hj, ?_⟩
        refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
          singleRowMonomial_not_mixed i 3 {j}⟩, by simp [singleRowMonomial]⟩
        apply survivor_divisor hL hvS
          (by rw [singleRowMonomial_degree i 3 (by simp [hji.symm]), Finset.card_singleton])
          (singleRowMonomial_inQ i (by omega) {j})
        conv_rhs => rw [eq_singleRowMonomial (by omega : 2 ≤ v i) hvNM, hvi]
        exact singleRowMonomial_le i le_rfl (Finset.singleton_subset_iff.mpr hj)
    have hQ2 : Q2.card ≤ T_kruskal (e i) := by
      have hinj2 : Set.InjOn ones (Q2 : Set (Monomial n)) := by
        intro v₁ hv₁ v₂ hv₂ heq
        obtain ⟨hv₁R, hv₁i⟩ := Finset.mem_filter.mp hv₁
        obtain ⟨hv₂R, hv₂i⟩ := Finset.mem_filter.mp hv₂
        rw [eq_singleRowMonomial (by omega : 2 ≤ v₁ i) (Finset.mem_filter.mp hv₁R).2,
          eq_singleRowMonomial (by omega : 2 ≤ v₂ i) (Finset.mem_filter.mp hv₂R).2,
          hv₁i, hv₂i, heq]
      rw [← Finset.card_image_of_injOn hinj2, T_kruskal, ← hℰ_card i]
      apply card_triangles_le_kk2 (ℰ i) (Q2.image ones)
      · intro t ht
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp ht
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hd := (mem_layer.mp (Finset.mem_filter.mp hvS).1).1
        have hones := degree_eq_val_add_ones_card (by omega : 2 ≤ v i) hvNM
        omega
      · intro t ht s hst hs2
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp ht
        obtain ⟨hvR, hvi⟩ := Finset.mem_filter.mp hv
        obtain ⟨hvS, hvNM⟩ := Finset.mem_filter.mp hvR
        have hsub_er : s ⊆ Finset.univ.erase i :=
          hst.trans (ones_subset_erase (by omega : 2 ≤ v i))
        have hi_not : i ∉ s := fun h => (Finset.mem_erase.mp (hsub_er h)).1 rfl
        have hmemE : singleRowMonomial i 2 s ∈ E₄ i := by
          refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨?_,
            singleRowMonomial_not_mixed i 2 s⟩, by simp [singleRowMonomial]⟩
          apply survivor_divisor hL hvS
            (by rw [singleRowMonomial_degree i 2 hi_not, hs2])
            (singleRowMonomial_inQ i (by omega) s)
          conv_rhs => rw [eq_singleRowMonomial (by omega : 2 ≤ v i) hvNM, hvi]
          exact singleRowMonomial_le i le_rfl hst
        exact Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr ⟨hsub_er, hs2⟩, hmemE⟩
    have hsplit : (R₅_row i).card ≤ Q5.card + Q4.card + Q3.card + Q2.card := by
      have h1 := Finset.card_le_card hsub_all
      have h2 := Finset.card_union_le Q5 (Q4 ∪ (Q3 ∪ Q2))
      have h3 := Finset.card_union_le Q4 (Q3 ∪ Q2)
      have h4 := Finset.card_union_le Q3 Q2
      omega
    unfold rowQuinticCap
    have hmul : p i * (1 + l i) = p i + p i * l i := by ring
    omega
  have hR₅_sum : R₅.card ≤ ∑ i : Fin n, rowQuinticCap (p i) (l i) (e i) := by
    have hcard := Finset.card_biUnion hR₅_disj
    rw [hR₅_union] at hcard
    rw [hcard]
    exact Finset.sum_le_sum fun i _ => hR₅_row_le i
  -- Combine via `septic_row_growth_bound` and `septic_global_quintic_bound`
  have hm' : S₄.card ≤ n * (n - 3) / 2 := hm
  have hi_budget (i : Fin n) : p i + l i + e i ≤ n * (n - 3) / 2 := by
    have hsingle : p i + l i + e i ≤ ∑ j : Fin n, (p j + l j + e j) :=
      Finset.single_le_sum (f := fun j => p j + l j + e j)
        (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
    rw [hsum_rows] at hsingle
    omega
  have hsingle_growth : 6 * R₅.card ≤ (2 * n - 5) * (S₄.card - H₄.card) := calc
    6 * R₅.card ≤ 6 * ∑ i : Fin n, rowQuinticCap (p i) (l i) (e i) :=
      Nat.mul_le_mul_left 6 hR₅_sum
    _ = ∑ i : Fin n, 6 * rowQuinticCap (p i) (l i) (e i) := Finset.mul_sum ..
    _ ≤ ∑ i : Fin n, (2 * n - 5) * (p i + l i + e i) :=
      Finset.sum_le_sum fun i _ =>
        septic_row_growth_bound (by omega) (hp_le i) (hl_le i) (he_le i) (hi_budget i)
    _ = (2 * n - 5) * (S₄.card - H₄.card) := by rw [← Finset.mul_sum, hsum_rows]
  have hX₁ : X₅.card ≤ n * H₄.card := mixed_card_le_mul hL
  have hX₂ : X₅.card ≤ S₄.card - H₄.card := by
    have h := mixed_card_le_single hL
    change X₅.card ≤ R₄.card at h
    omega
  have hglob := septic_global_quintic_bound hh_le hm hsingle_growth (le_min hX₁ hX₂)
  rw [show R₅.card + X₅.card = S₅.card by omega] at hglob
  exact hglob

/-! ### 4. Main Unconditional Theorem -/

/-- Unconditional sharpened complex border Waring rank lower bound for septics
`σ_{7, n}` (`n ≥ 40`): `brk_ℂ(σ_{7, n}) ≥ C(n, 3) + n * (n - 3) / 2 + 1`. -/
public theorem esymm_seven_borderRank_ge_of_40 {n r : ℕ} (hn : 40 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) :
    Nat.choose n 3 + n * (n - 3) / 2 + 1 ≤ r :=
  esymm_seven_borderRank_ge_of_40_of_quintic_growth hn hb fun _ hL hm =>
    septic_quintic_growth hn hL hm

end WaringEsymm4
