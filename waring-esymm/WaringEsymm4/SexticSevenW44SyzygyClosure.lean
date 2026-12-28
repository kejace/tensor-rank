module

public import WaringEsymm4.SexticSevenW44WeightedBridge
import WaringEsymm4.SexticSevenW18Final
import WaringEsymm4.SexticSevenW18Theorem

/-!
# W44 weighted bridge, `M₄ = 24` forcing, and syzygy closure

This module seals the full-row exclusion for `S : SaturatedTheoremKData 7 45`
under `38 ≤ moduleDimension S 5`:
1. Weighted pivot identification (`U k`), deletion balance, and binary exclusion.
2. Quartic dimension forcing (`M₄ = 24`, `B₄ = E₄`) and quintic counts `(B2)`, `(C')`.
3. Filtered syzygy exclusions (W44 Thm 6.1, Prop. 6.2, Thm 6.4).
4. Cell-switching descent excluding all five open cells (W44 Thm 7.1) and full rows.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW44SyzygyClosure

open Finset MvPolynomial BorderApolarity QModule FormulaFourProfileCapacity
open QuinticExact78910 InitialIdealAndLocalSaturationBridge
open SexticEightAndNineBridge SexticNineUnconditional94
open SexticSevenGe46Theorem SexticSevenCellSwitchingCore
open SexticSevenW44WeightsAndChains SexticSevenW44Census
open SexticSevenFiveCellsKill SexticSevenW44RestrictedKill
open SexticSevenW44WeightedBridge
open SexticSevenW18Final SexticSevenW18Sealed SexticSevenW18Theorem

private theorem single_mem_coord {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U : Finset ι) (a : ι) (ha : a ∈ U) :
    Pi.single a (1 : ℂ) ∈ coordinateSpace (K := ℂ) U := by
  intro b hb
  rw [Pi.single_apply, ite_eq_right]
  intro h; subst h; exact hb ha

/-! ## 1. Factored squarefree apolar forms and weighted leading pivots -/
section Pivots

private instance instDecidableIsSquarefreeExp {n d : ℕ} (a : OrderedExp n d) :
    Decidable (isSquarefreeExp a) :=
  inferInstanceAs (Decidable (∀ i, (a.1 i : ℕ) ≤ 1))

private noncomputable def sfSpace (d : ℕ) : Submodule ℂ (HomogPoly (K := ℂ) 7 d) :=
  coordinateSpace (univ.filter fun a : OrderedExp 7 d => isSquarefreeExp a)

private noncomputable def apolarSfSpace (d : ℕ) : Submodule ℂ (HomogPoly (K := ℂ) 7 d) :=
  apolarIdeal 6 (esymm (Fin 7) ℂ 6) d ⊓ sfSpace d

private def sfOrdered {d : ℕ} (S : Finset (Fin 7)) (hS : S.card = d) : OrderedExp 7 d :=
  ⟨fun i => ⟨if h : i ∈ S then 1 else 0, by
    split_ifs with h
    · have : 1 ≤ S.card := Finset.one_le_card.mpr ⟨i, h⟩; omega
    · omega⟩, by
    have : (∑ i : Fin 7, (if i ∈ S then (1 : ℕ) else 0)) = S.card := by simp
    exact this.trans hS⟩

private theorem exponentVector_sfOrdered {d : ℕ} (S : Finset (Fin 7)) (hS : S.card = d) :
    exponentVector (sfOrdered S hS) = sf S := by
  funext i; simp [exponentVector, sfOrdered, sf]

private theorem sfOrdered_isSquarefree {d : ℕ} (S : Finset (Fin 7)) (hS : S.card = d) :
    isSquarefreeExp (sfOrdered S hS) := by
  intro i; change (if i ∈ S then 1 else 0) ≤ 1; split_ifs <;> omega

private theorem finrank_apolarSfSpace {d : ℕ} (hd : d ≤ 6) :
    Module.finrank ℂ (apolarSfSpace d) =
      Nat.choose 7 d - catalecticantRankEsymm 7 6 d := by
  have hdisj : Disjoint (Q (K := ℂ) 7 d) (sfSpace d) := by
    rw [disjoint_iff]
    apply le_antisymm _ bot_le
    intro p ⟨hpQ, hpS⟩
    change p = 0; funext a
    by_cases h : isSquarefreeExp a
    · exact hpQ a (by simp [Q_monoms, h])
    · exact hpS a (by simp [h])
  have htop : Q (K := ℂ) 7 d ⊔ sfSpace d = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    have hsum := Submodule.finrank_sup_add_finrank_inf_eq (Q (K := ℂ) 7 d) (sfSpace d)
    rw [hdisj.eq_bot, finrank_bot, add_zero] at hsum
    have hQ : Module.finrank ℂ (Q (K := ℂ) 7 d) = (Q_monoms 7 d).card := by
      rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
    have hS : Module.finrank ℂ (sfSpace d) =
        (univ.filter (fun a : OrderedExp 7 d => isSquarefreeExp a)).card := by
      rw [sfSpace, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
    let : ∀ a : OrderedExp 7 d, Decidable (¬ isSquarefreeExp a) :=
      fun a => @instDecidableNot _ (instDecidableIsSquarefreeExp a)
    have htot := card_filter_add_card_filter_not (s := (univ : Finset (OrderedExp 7 d)))
      (fun a => isSquarefreeExp a)
    have hV : Module.finrank ℂ (HomogPoly (K := ℂ) 7 d) = Fintype.card (OrderedExp 7 d) := by
      simp [HomogPoly]
    have hQeq : (Q_monoms 7 d).card =
        (univ.filter fun a : OrderedExp 7 d => ¬ isSquarefreeExp a).card := by
      congr 1; ext a; simp [Q_monoms]
    rw [hsum, hQ, hQeq, hS, hV]
    simpa only [Nat.add_comm, card_univ] using htot
  have hmod : Q (K := ℂ) 7 d ⊔ apolarSfSpace d = apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := by
    rw [apolarSfSpace, inf_comm (apolarIdeal _ _ _),
      ← sup_inf_assoc_of_le (sfSpace d) (Q_le_apolarIdeal_esymm hd), htop, top_inf_eq]
  have hinf : Q (K := ℂ) 7 d ⊓ apolarSfSpace d = ⊥ :=
    le_bot_iff.mp ((inf_le_inf_left _ inf_le_right).trans hdisj.eq_bot.le)
  have h1 := Submodule.finrank_sup_add_finrank_inf_eq (Q (K := ℂ) 7 d) (apolarSfSpace d)
  rw [hmod, hinf, finrank_bot, add_zero] at h1
  have hqQ := (Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hqQ
  have hqA := (apolarIdeal 6 (esymm (Fin 7) ℂ 6) d).finrank_quotient_add_finrank
  rw [apolarIdeal_esymm_codim hd (by decide : 6 ≤ 7)] at hqA
  omega

private def varRank : Fin 7 → ℕ := ![0, 1, 2, 6, 5, 4, 3]

private theorem varRank_lt_iff (t : Fin 5) (a b : Fin 7) :
    varRank b < varRank a →
      w44Weights t b < w44Weights t a ∨ (w44Weights t b = w44Weights t a ∧ a < b) := by
  fin_cases t <;> fin_cases a <;> fin_cases b <;> decide

private structure PairSplit (d r : ℕ) where
  G : Finset (Fin 7)
  a : Fin r → Fin 7
  b : Fin r → Fin 7
  hGcard : G.card + r = d
  hdisjG : ∀ i, a i ∉ G ∧ b i ∉ G
  hpair : ∀ i, a i ≠ b i
  hdisj : ∀ i j, i ≠ j → a i ≠ a j ∧ a i ≠ b j ∧ b i ≠ b j

private def PairSplit.pick {d r : ℕ} (P : PairSplit d r) (ε : Fin r → Bool) (i : Fin r) : Fin 7 :=
  if ε i then P.b i else P.a i

private theorem PairSplit.pick_inj {d r : ℕ} (P : PairSplit d r) (ε : Fin r → Bool) :
    Function.Injective (P.pick ε) := by
  intro i j h; by_contra hne
  have hd := P.hdisj i j hne; have hd' := P.hdisj j i (Ne.symm hne)
  dsimp [PairSplit.pick] at h; split_ifs at h
  · exact hd.2.2 h
  · exact hd'.2.1 h.symm
  · exact hd.2.1 h
  · exact hd.1 h

private def PairSplit.supp {d r : ℕ} (P : PairSplit d r) (ε : Fin r → Bool) : Finset (Fin 7) :=
  P.G ∪ univ.image (P.pick ε)

private theorem PairSplit.supp_card {d r : ℕ} (P : PairSplit d r) (ε : Fin r → Bool) :
    (P.supp ε).card = d := by
  have hdj : Disjoint P.G (univ.image (P.pick ε)) := by
    rw [disjoint_left]; intro x hx hy
    obtain ⟨i, _, rfl⟩ := mem_image.mp hy
    dsimp [PairSplit.pick] at hx; split_ifs at hx
    · exact (P.hdisjG i).2 hx
    · exact (P.hdisjG i).1 hx
  rw [PairSplit.supp, card_union_of_disjoint hdj, card_image_of_injective _ (P.pick_inj ε),
    card_univ, Fintype.card_fin, P.hGcard]

private def PairSplit.exp {d r : ℕ} (P : PairSplit d r) (ε : Fin r → Bool) : OrderedExp 7 d :=
  sfOrdered (P.supp ε) (P.supp_card ε)

private theorem PairSplit.exp_inj {d r : ℕ} (P : PairSplit d r) : Function.Injective P.exp := by
  intro ε₁ ε₂ h; funext i
  have hsupp : P.supp ε₁ = P.supp ε₂ := by
    ext x
    have hx := congrArg (fun a : OrderedExp 7 d => (a.1 x : ℕ)) h
    change (if _ : x ∈ P.supp ε₁ then 1 else 0) = (if _ : x ∈ P.supp ε₂ then 1 else 0) at hx
    split_ifs at hx <;> simp_all
  have hmem : P.pick ε₁ i ∈ P.supp ε₂ :=
    hsupp ▸ mem_union_right _ (mem_image.mpr ⟨i, mem_univ _, rfl⟩)
  rcases mem_union.mp hmem with hG | hI
  · dsimp [PairSplit.pick] at hG; split_ifs at hG
    · exact ((P.hdisjG i).2 hG).elim
    · exact ((P.hdisjG i).1 hG).elim
  · obtain ⟨j, _, hj⟩ := mem_image.mp hI
    have hij : j = i := by
      by_contra hne
      have hd := P.hdisj j i hne; have hd' := P.hdisj i j (Ne.symm hne)
      dsimp [PairSplit.pick] at hj; split_ifs at hj
      · exact hd.2.2 hj
      · exact hd'.2.1 hj.symm
      · exact hd.2.1 hj
      · exact hd.1 hj
    subst hij
    cases h1 : ε₁ j <;> cases h2 : ε₂ j <;>
      simp only [PairSplit.pick, h1, h2, ite_true] at hj
    · rfl
    · exact (P.hpair j hj.symm).elim
    · exact (P.hpair j hj).elim
    · rfl

private noncomputable def PairSplit.poly {d r : ℕ} (P : PairSplit d r) :
    HomogPoly (K := ℂ) 7 d :=
  ∑ ε : Fin r → Bool, (∏ i : Fin r, if ε i then (-1 : ℂ) else 1) • Pi.single (P.exp ε) (1 : ℂ)

/-- Purely computable integer coefficient evaluator on exponent vectors. -/
private def PairSplit.polyInt {d r : ℕ} (P : PairSplit d r) (m : Exponent) : ℤ :=
  ∑ ε : Fin r → Bool, if sf (P.supp ε) = m then (∏ i : Fin r, if ε i then (-1 : ℤ) else 1) else 0

private theorem PairSplit.poly_eq_intCast {d r : ℕ} (P : PairSplit d r) (a : OrderedExp 7 d) :
    P.poly a = (P.polyInt (exponentVector a) : ℂ) := by
  classical
  simp only [PairSplit.poly, PairSplit.polyInt, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Pi.single_apply, Int.cast_sum, Int.cast_ite, Int.cast_prod, Int.cast_zero]
  apply sum_congr rfl; intro ε _
  have heq : (a = P.exp ε) ↔ (sf (P.supp ε) = exponentVector a) := by
    rw [← exponentVector_sfOrdered (P.supp ε) (P.supp_card ε)]
    exact ⟨fun h => by rw [h]; rfl, fun h => (exponentVector_injective h).symm⟩
  by_cases h : sf (P.supp ε) = exponentVector a
  · rw [ite_eq_left (heq.mpr h), ite_eq_left h, mul_one]
    apply prod_congr rfl; intro i _; split_ifs <;> simp
  · rw [ite_eq_right (mt heq.mp h), ite_eq_right h, mul_zero]

private theorem PairSplit.poly_mem_apolarSfSpace {d r : ℕ} (P : PairSplit d r)
    (hd : d ≤ 6) (hdr : 6 - d < r) : P.poly ∈ apolarSfSpace d := by
  classical
  refine ⟨(mem_apolarIdeal_iff _ _).mpr ?_, ?_⟩
  · intro c
    change pairEvaluation c P.poly = 0
    rw [PairSplit.poly, map_sum]; simp only [map_smul, smul_eq_mul]
    change (∑ ε : Fin r → Bool, (∏ i : Fin r, if ε i then (-1 : ℂ) else 1) *
      apolarPair (Pi.single (P.exp ε) 1) (esymm (Fin 7) ℂ 6) c) = 0
    simp_rw [pair_single_esymm (m := d) (q := 6 - d) (by omega)]
    by_cases hG : ∃ g ∈ P.G, 1 ≤ (c.1 g : ℕ)
    · obtain ⟨g, hgG, hgc⟩ := hG
      apply sum_eq_zero; intro ε _
      have hnot : ¬ ∀ k, ((P.exp ε).1 k : ℕ) + (c.1 k : ℕ) ≤ 1 := by
        intro hall
        have hk := hall g
        have hgm : g ∈ P.supp ε := mem_union_left _ hgG
        change (if _ : g ∈ P.supp ε then 1 else 0) + (c.1 g : ℕ) ≤ 1 at hk
        rw [dite_eq_left hgm] at hk; omega
      simp [hnot]
    · have hex : ∃ i : Fin r, (c.1 (P.a i) : ℕ) = 0 ∧ (c.1 (P.b i) : ℕ) = 0 := by
        by_contra! hall
        have hpos : ∀ i : Fin r, 1 ≤ (c.1 (P.a i) : ℕ) + (c.1 (P.b i) : ℕ) := by
          intro i; by_cases ha : (c.1 (P.a i) : ℕ) = 0
          · have := hall i ha; omega
          · omega
        let f : Fin r ⊕ Fin r → Fin 7 := Sum.elim P.a P.b
        have hf : Function.Injective f := by
          rintro (i | i) (j | j) h <;> dsimp [f] at h
          · by_contra hne; exact (P.hdisj i j (fun e => hne (congrArg Sum.inl e))).1 h
          · by_cases hij : i = j
            · subst hij; exact (P.hpair i h).elim
            · exact ((P.hdisj i j hij).2.1 h).elim
          · by_cases hij : i = j
            · subst hij; exact (P.hpair i h.symm).elim
            · exact ((P.hdisj j i (Ne.symm hij)).2.1 h.symm).elim
          · by_contra hne; exact (P.hdisj i j (fun e => hne (congrArg Sum.inr e))).2.2 h
        have hsum_le : ∑ s : Fin r ⊕ Fin r, (c.1 (f s) : ℕ) ≤ ∑ k : Fin 7, (c.1 k : ℕ) := by
          have h1 := sum_le_sum_of_subset (f := fun k : Fin 7 => (c.1 k : ℕ))
            (subset_univ (univ.image f))
          rwa [sum_image (fun x _ y _ h => hf h)] at h1
        rw [Fintype.sum_sum_type] at hsum_le
        dsimp only [f, Sum.elim_inl, Sum.elim_inr] at hsum_le
        have hge : r ≤ (∑ i : Fin r, (c.1 (P.a i) : ℕ)) + ∑ i : Fin r, (c.1 (P.b i) : ℕ) := by
          rw [← sum_add_distrib]
          calc r = ∑ _i : Fin r, 1 := by simp
            _ ≤ _ := sum_le_sum fun i _ => hpos i
        have hcdeg : ∑ k : Fin 7, (c.1 k : ℕ) = 6 - d := c.2
        omega
      obtain ⟨i₀, hi0a, hi0b⟩ := hex
      let flip : (Fin r → Bool) → (Fin r → Bool) := fun ε => Function.update ε i₀ (!ε i₀)
      have hinv : ∀ ε, flip (flip ε) = ε := by
        intro ε; funext i; by_cases hi : i = i₀
        · subst hi; simp [flip]
        · simp [flip, hi]
      have hsign : ∀ ε, (∏ i, if flip ε i then (-1 : ℂ) else 1) =
          -(∏ i, if ε i then (-1 : ℂ) else 1) := by
        intro ε
        rw [← mul_prod_erase univ _ (mem_univ i₀), ← mul_prod_erase univ _ (mem_univ i₀)]
        have hrest : ∏ i ∈ univ.erase i₀, (if flip ε i then (-1 : ℂ) else 1) =
            ∏ i ∈ univ.erase i₀, (if ε i then (-1 : ℂ) else 1) :=
          prod_congr rfl fun i hi => by simp [flip, (mem_erase.mp hi).1]
        rw [hrest]; cases h : ε i₀ <;> simp [flip, h]
      have hcond : ∀ ε, (∀ k, ((P.exp (flip ε)).1 k : ℕ) + (c.1 k : ℕ) ≤ 1) ↔
          (∀ k, ((P.exp ε).1 k : ℕ) + (c.1 k : ℕ) ≤ 1) := by
        intro ε; apply forall_congr'; intro k
        by_cases hka : k = P.a i₀
        · subst hka; simp only [hi0a, add_zero]
          exact iff_of_true (sfOrdered_isSquarefree _ _ _) (sfOrdered_isSquarefree _ _ _)
        · by_cases hkb : k = P.b i₀
          · subst hkb; simp only [hi0b, add_zero]
            exact iff_of_true (sfOrdered_isSquarefree _ _ _) (sfOrdered_isSquarefree _ _ _)
          · have hmem : k ∈ P.supp (flip ε) ↔ k ∈ P.supp ε := by
              simp only [PairSplit.supp, mem_union, mem_image, mem_univ, true_and]
              apply or_congr_right; apply exists_congr; intro i
              by_cases hi : i = i₀
              · subst hi; constructor <;> intro h <;>
                  (cases he : ε i <;> simp [PairSplit.pick, flip, he] at h <;>
                    first | exact (hka h.symm).elim | exact (hkb h.symm).elim)
              · simp [PairSplit.pick, flip, hi]
            simp only [PairSplit.exp, sfOrdered, hmem]
      let term : (Fin r → Bool) → ℂ := fun ε =>
        (∏ i, if ε i then (-1 : ℂ) else 1) *
        if ∀ k, ((P.exp ε).1 k : ℕ) + (c.1 k : ℕ) ≤ 1 then 1 else 0
      have hneg : ∀ ε, term (flip ε) = -term ε := by
        intro ε; dsimp only [term]; rw [hsign ε]
        have hite : (if ∀ k, ((P.exp (flip ε)).1 k : ℕ) + (c.1 k : ℕ) ≤ 1 then (1 : ℂ) else 0) =
            (if ∀ k, ((P.exp ε).1 k : ℕ) + (c.1 k : ℕ) ≤ 1 then 1 else 0) := by
          simp only [hcond ε]
        rw [hite]; ring
      have hsum : ∑ ε, term ε = -∑ ε, term ε := by
        calc ∑ ε, term ε = ∑ ε, term (flip ε) :=
              (Equiv.sum_comp ⟨flip, flip, hinv, hinv⟩ term).symm
          _ = ∑ ε, -term ε := sum_congr rfl fun ε _ => hneg ε
          _ = -∑ ε, term ε := by rw [Finset.sum_neg_distrib]
      have htwo : (2 : ℂ) * ∑ ε, term ε = 0 := by linear_combination hsum
      exact (mul_eq_zero.mp htwo).resolve_left (by norm_num)
  · rw [PairSplit.poly]
    exact Submodule.sum_mem _ fun ε _ => Submodule.smul_mem _ _
      (single_mem_coord _ _ (mem_filter.mpr ⟨mem_univ _, sfOrdered_isSquarefree _ _⟩))

private theorem PairSplit.exp_lt_false {d r : ℕ} (t : Fin 5) (P : PairSplit d r)
    (hord : ∀ i, varRank (P.b i) < varRank (P.a i))
    (ε : Fin r → Bool) (hε : ε ≠ fun _ => false) :
    (ord_t t d).lt (P.exp ε) (P.exp fun _ => false) := by
  have hwt (η : Fin r → Bool) :
      weight t (exponentVector (P.exp η)) =
        (∑ g ∈ P.G, w44Weights t g) + ∑ i : Fin r, w44Weights t (P.pick η i) := by
    rw [PairSplit.exp, exponentVector_sfOrdered]
    have hsum : weight t (sf (P.supp η)) = ∑ x ∈ P.supp η, w44Weights t x := by
      simp [weight, sf]
    have hdj : Disjoint P.G (univ.image (P.pick η)) := by
      rw [disjoint_left]; intro x hx hy
      obtain ⟨i, _, rfl⟩ := mem_image.mp hy
      dsimp [PairSplit.pick] at hx; split_ifs at hx
      · exact (P.hdisjG i).2 hx
      · exact (P.hdisjG i).1 hx
    rw [hsum, PairSplit.supp, sum_union hdj, sum_image (fun i _ j _ h => P.pick_inj η h)]
  have hle_i (i : Fin r) : w44Weights t (P.pick ε i) ≤ w44Weights t (P.a i) := by
    cases h : ε i
    · simp [PairSplit.pick, h]
    · simp only [PairSplit.pick, h, ite_true]
      rcases varRank_lt_iff t _ _ (hord i) with hlt | ⟨heq, _⟩
      · exact hlt.le
      · exact heq.le
  rw [ord_t_lt_iff]
  by_cases hstrict : ∃ i : Fin r, ε i = true ∧ w44Weights t (P.b i) < w44Weights t (P.a i)
  · left
    obtain ⟨i₀, hi₀, hlt⟩ := hstrict
    rw [hwt ε, hwt (fun _ => false)]
    apply Nat.add_lt_add_left
    exact sum_lt_sum (fun i _ => hle_i i) ⟨i₀, mem_univ _, by simpa [PairSplit.pick, hi₀] using hlt⟩
  · right
    push Not at hstrict
    have heq_i (i : Fin r) : w44Weights t (P.pick ε i) = w44Weights t (P.a i) := by
      cases h : ε i
      · simp [PairSplit.pick, h]
      · exact le_antisymm (hle_i i) (by simpa [PairSplit.pick, h] using hstrict i h)
    constructor
    · rw [hwt ε, hwt (fun _ => false)]; congr 1
      exact sum_congr rfl fun i _ => by simpa [PairSplit.pick] using heq_i i
    · let F := univ.filter fun i : Fin r => ε i = true
      have hF : F.Nonempty := by
        by_contra hn; apply hε; funext i
        cases h : ε i
        · rfl
        · exact (hn ⟨i, mem_filter.mpr ⟨mem_univ _, h⟩⟩).elim
      let Sa := F.image P.a
      let k₀ := Sa.min' (hF.image _)
      obtain ⟨i₀, hi₀F, hk₀⟩ := mem_image.mp (min'_mem Sa (hF.image _))
      have hi₀ : ε i₀ = true := (mem_filter.mp hi₀F).2
      have hk₀_in : k₀ ∈ P.supp (fun _ => false) := by
        rw [show k₀ = P.a i₀ from hk₀.symm]
        exact mem_union_right _ (mem_image.mpr ⟨i₀, mem_univ _, rfl⟩)
      have hk₀_out : k₀ ∉ P.supp ε := by
        intro hm; rcases mem_union.mp hm with hG | hI
        · exact (P.hdisjG i₀).1 (hk₀.symm ▸ hG)
        · obtain ⟨i, _, hi⟩ := mem_image.mp hI
          by_cases hii₀ : i = i₀
          · subst i; simp only [PairSplit.pick, hi₀, ite_true] at hi
            exact P.hpair i₀ (hk₀.trans hi.symm)
          · have hd := P.hdisj i₀ i (Ne.symm hii₀)
            dsimp [PairSplit.pick] at hi; split_ifs at hi
            · exact hd.2.1 (hk₀.trans hi.symm)
            · exact hd.1 (hk₀.trans hi.symm)
      have hagree : ∀ x : Fin 7, x < k₀ → (x ∈ P.supp ε ↔ x ∈ P.supp (fun _ => false)) := by
        intro x hx
        simp only [PairSplit.supp, mem_union, mem_image, mem_univ, true_and]
        apply or_congr_right; apply exists_congr; intro i
        cases h : ε i
        · simp [PairSplit.pick, h]
        · have hai : k₀ ≤ P.a i := min'_le Sa _ (mem_image.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, h⟩, rfl⟩)
          have hlt_ab : P.a i < P.b i := by
            rcases varRank_lt_iff t _ _ (hord i) with hlt | ⟨_, hlt⟩
            · exact (not_lt_of_ge (hstrict i h) hlt).elim
            · exact hlt
          simp only [PairSplit.pick, h, ite_true]
          exact iff_of_false (ne_of_gt (lt_of_lt_of_le hx (hai.trans hlt_ab.le)))
            (ne_of_gt (lt_of_lt_of_le hx hai))
      change toLex (fun x => ((P.exp ε).1 x : ℕ)) < toLex (fun x => ((P.exp (fun _ => false)).1 x : ℕ))
      refine ⟨k₀, ?_, ?_⟩
      · intro x hx
        change (if _ : x ∈ P.supp ε then 1 else 0) = (if _ : x ∈ P.supp (fun _ => false) then 1 else 0)
        simp only [hagree x hx]
      · change (if _ : k₀ ∈ P.supp ε then 1 else 0) < (if _ : k₀ ∈ P.supp (fun _ => false) then 1 else 0)
        simp [hk₀_out, hk₀_in]

private theorem PairSplit.exp_mem_weightedLeading {d r : ℕ} (t : Fin 5) (P : PairSplit d r)
    (hd : d ≤ 6) (hdr : 6 - d < r) (hord : ∀ i, varRank (P.b i) < varRank (P.a i)) :
    P.exp (fun _ => false) ∈ weightedLeading t d (apolarSfSpace d) := by
  classical
  let _ := ord_t t d
  apply (mem_leadingIndices (apolarSfSpace d) _).mpr
  refine ⟨P.poly, P.poly_mem_apolarSfSpace hd hdr, ?_, ?_⟩
  · rw [PairSplit.poly, Finset.sum_apply]
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    rw [sum_eq_single (fun _ => false)]
    · simp
    · intro ε _ hne; simp [(P.exp_inj.ne hne).symm]
    · simp
  · intro c hc
    rw [PairSplit.poly, Finset.sum_apply]
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    apply sum_eq_zero; intro ε _
    by_cases hε : ε = fun _ => false
    · subst hε; simp [ne_of_gt hc]
    · have hne : c ≠ P.exp ε := ne_of_gt (lt_trans (P.exp_lt_false t hord ε hε) hc)
      simp [hne]

private def greedyG (r : ℕ) (S : Finset (Fin 7)) : Finset (Fin 7) :=
  (([0, 1, 2, 6, 5, 4, 3] : List (Fin 7)).filter (· ∈ S)).take (7 - 2 * r) |>.toFinset

private def greedyA (r : ℕ) (S : Finset (Fin 7)) (i : Fin r) : Fin 7 :=
  ((([0, 1, 2, 6, 5, 4, 3] : List (Fin 7)).filter (· ∈ S)).drop (7 - 2 * r))[i.val]?.getD 0

private def greedyB (r : ℕ) (S : Finset (Fin 7)) (i : Fin r) : Fin 7 :=
  (([0, 1, 2, 6, 5, 4, 3] : List (Fin 7)).filter (· ∉ S))[i.val]?.getD 0

private theorem pivot_greedy_valid (k : Fin 3) :
    ∀ S ∈ pivotSupports k.castSucc,
      let r := 3 - k.val
      let G := greedyG r S
      let a := greedyA r S
      let b := greedyB r S
      G.card + r = k.val + 4 ∧
      (∀ i, a i ∉ G ∧ b i ∉ G) ∧
      (∀ i, a i ≠ b i) ∧
      (∀ i j, i ≠ j → a i ≠ a j ∧ a i ≠ b j ∧ b i ≠ b j) ∧
      (∀ i, varRank (b i) < varRank (a i)) ∧
      G ∪ univ.image a = S := by
  fin_cases k <;> decide +kernel

private theorem weightedLeading_apolarSfSpace_eq_U (t : Fin 5) (k : Fin 3) :
    (weightedLeading t (k.val + 4) (apolarSfSpace (k.val + 4))).image exponentVector =
      U k.castSucc := by
  classical
  have hsub : U k.castSucc ⊆
      (weightedLeading t (k.val + 4) (apolarSfSpace (k.val + 4))).image exponentVector := by
    intro m hm
    obtain ⟨S, hS, rfl⟩ := mem_image.mp hm
    obtain ⟨hc, hdg, hp, hdj, hord, hsup⟩ := pivot_greedy_valid k S hS
    let P : PairSplit (k.val + 4) (3 - k.val) :=
      ⟨greedyG (3 - k.val) S, greedyA (3 - k.val) S, greedyB (3 - k.val) S, hc, hdg, hp, hdj⟩
    have hlead := P.exp_mem_weightedLeading t (by omega) (by omega) hord
    refine mem_image.mpr ⟨P.exp (fun _ => false), hlead, ?_⟩
    rw [PairSplit.exp, exponentVector_sfOrdered]
    have hs : P.supp (fun _ => false) = S := by
      change greedyG (3 - k.val) S ∪ univ.image (P.pick fun _ => false) = S
      have hpick : P.pick (fun _ => false) = greedyA (3 - k.val) S := by funext i; rfl
      rw [hpick]; exact hsup
    rw [hs]
  have hcardU : (U k.castSucc).card =
      Nat.choose 7 (k.val + 4) - catalecticantRankEsymm 7 6 (k.val + 4) := by
    fin_cases k <;> decide +kernel
  have hcardW : ((weightedLeading t (k.val + 4) (apolarSfSpace (k.val + 4))).image exponentVector).card =
      Nat.choose 7 (k.val + 4) - catalecticantRankEsymm 7 6 (k.val + 4) := by
    rw [card_image_of_injective _ exponentVector_injective, weightedLeading_card,
      finrank_apolarSfSpace (by omega)]
  exact (eq_of_subset_of_card_le hsub (by omega)).symm

end Pivots

/-! ## 2. Weighted deletion balance and weighted binary exclusion -/
section WeightedBridge

private def initialQExponents_t (t : Fin 5) (S : SaturatedTheoremKData 7 45) : Set Exponent :=
  {m | ∃ d, ∃ a ∈ weightedLeading t d (S.fullI d ⊓ Q (K := ℂ) 7 d), exponentVector a = m}

private theorem mem_initialQExponents_t (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    {d : ℕ} (a : OrderedExp 7 d) :
    exponentVector a ∈ initialQExponents_t t S ↔
      a ∈ weightedLeading t d (S.fullI d ⊓ Q (K := ℂ) 7 d) := by
  constructor
  · rintro ⟨e, b, hb, he⟩
    have hed : e = d := by simpa only [exponentVector_degree] using congrArg degree he
    subst e; exact exponentVector_injective he ▸ hb
  · intro ha; exact ⟨d, a, ha, rfl⟩

private theorem initialQExponents_t_upperClosed (t : Fin 5) (S : SaturatedTheoremKData 7 45) :
    UpperClosed (initialQExponents_t t S) := by
  rintro u v ⟨d, a, ha, rfl⟩ huv
  classical
  let w : Exponent := fun i => v i - exponentVector a i
  have hsource : ∃ p ∈ S.fullI d ⊓ Q (K := ℂ) 7 d, p a ≠ 0 ∧
      ∀ b, (ord_t t d).lt a b → p b = 0 := by
    let _ := ord_t t d; exact (mem_leadingIndices _ a).mp ha
  obtain ⟨p, hp, hpa, hmax⟩ := hsource
  have hlead : addExpTo rfl (orderedVector w) a ∈
      weightedLeading t (d + degree w) (S.fullI (d + degree w) ⊓ Q (K := ℂ) 7 (d + degree w)) := by
    let _ := ord_t t (d + degree w)
    apply (mem_leadingIndices _ _).mpr
    refine ⟨mulMonomialTo rfl (orderedVector w) p, ?_, ?_, ?_⟩
    · exact mulMonomialTo_mem_of_isGradedIdeal
        (I := fun j : Fin (d + degree w + 1) => S.fullI j.val ⊓ Q (K := ℂ) 7 j.val)
        (fun j _ i q hq => ⟨S.fullGraded j.val i q hq.1, Q_mulCoordinate i q hq.2⟩)
        rfl le_rfl (orderedVector w) hp
    · simpa only [mulMonomialTo_image] using hpa
    · intro b hb
      simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
      apply sum_eq_zero; intro c _
      split_ifs with hcb
      · exact hmax c ((ord_t_add_lt_iff t (orderedVector w) a c).mp (hcb.symm ▸ hb))
      · rfl
  refine ⟨d + degree w, addExpTo rfl (orderedVector w) a, hlead, ?_⟩
  funext i; change exponentVector a i + (v i - exponentVector a i) = v i
  exact Nat.add_sub_of_le (huv i)

private theorem restricted_InC_mem_Q (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (m : Exponent) (hm : InC t m) :
    m ∈ initialQExponents_t t S := by
  obtain ⟨c, hc, hcm⟩ := hm
  have h3 := (mem_initialExponents_t t S (arcIndex c)).mp (restricted_cubic_mem t S hrows c hc)
  have hQ3 : S.fullI 3 ⊓ Q (K := ℂ) 7 3 = S.fullI 3 := inf_eq_left.mpr (extracted_cubic_le_Q S)
  exact initialQExponents_t_upperClosed t S ⟨3, arcIndex c, hQ3.symm ▸ h3, rfl⟩ hcm

theorem restricted_cubic_leading_eq (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) :
    weightedLeading t 3 (S.fullI 3) = ((w44Stratum t)ᶜ).image arcIndex := by
  classical
  have hsub : ((w44Stratum t)ᶜ).image arcIndex ⊆ weightedLeading t 3 (S.fullI 3) := by
    intro a ha
    obtain ⟨c, hc, rfl⟩ := mem_image.mp ha
    exact (mem_initialExponents_t t S (arcIndex c)).mp
      (restricted_cubic_mem t S hrows c (mem_compl.mp hc))
  have hcard1 : (((w44Stratum t)ᶜ).image arcIndex).card = 39 := by
    rw [card_image_of_injective _ arcIndex_injective, card_compl,
      w44_all_46_covered_switches_verified.1 t]
    simp [Fintype.card_prod, Fintype.card_fin]
  have hcard2 : (weightedLeading t 3 (S.fullI 3)).card = 39 := by
    rw [weightedLeading_card]
    have hq := (S.fullI 3).finrank_quotient_add_finrank
    rw [extracted_hilbert_eq_rank S le_rfl le_rfl] at hq
    have h3 := (Q (K := ℂ) 7 3).finrank_quotient_add_finrank
    rw [finrank_quotient_Q_eq_choose] at h3
    have hQdim : Module.finrank ℂ (Q (K := ℂ) 7 3) = 49 := by
      rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace,
        Q_monoms_eq_arcs, card_image_of_injective _ arcIndex_injective, card_univ]
      simp [Fintype.card_prod, Fintype.card_fin]
    have hH : Module.finrank ℂ (HomogPoly (K := ℂ) 7 3) = 84 := by
      have hc : Nat.choose 7 3 = 35 := by decide
      rw [hc, hQdim] at h3; omega
    omega
  exact (eq_of_subset_of_card_le hsub (by omega)).symm

theorem restricted_cubic_iff (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (i j : Fin 7) :
    (i, j) ∈ w44Stratum t ↔ rowCubic i j ∉ initialExponents_t t S := by
  change (i, j) ∈ w44Stratum t ↔ exponentVector (arcIndex (i, j)) ∉ initialExponents_t t S
  rw [mem_initialExponents_t, restricted_cubic_leading_eq t S hrows]
  simp [arcIndex_injective.eq_iff]

private theorem weighted_deletions_eq_Q (t : Fin 5) (S : SaturatedTheoremKData 7 45) (k : ℕ) :
    deletions t (initialExponents_t t S) k = deletions t (initialQExponents_t t S) k := by
  classical
  ext m
  simp only [mem_deletions]
  apply and_congr_right
  intro hmN
  obtain ⟨hd, hns, hnc⟩ := (mem_N_iff t k m).mp hmN
  let a : OrderedExp 7 (k + 3) := ⟨fun i => ⟨m i, by
    have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
    omega⟩, hd⟩
  have ha : exponentVector a = m := rfl
  rw [← ha, mem_initialExponents_t, mem_initialQExponents_t]
  constructor
  · intro hlead
    have hsource : ∃ p ∈ S.fullI (k + 3), p a ≠ 0 ∧ ∀ b, (ord_t t (k + 3)).lt a b → p b = 0 := by
      let _ := ord_t t (k + 3); exact (mem_leadingIndices _ a).mp hlead
    obtain ⟨p, hp, hpa, hmax⟩ := hsource
    let e : HomogPoly (K := ℂ) 7 (k + 3) := fun b => if isSquarefreeExp b then p b else 0
    let q : HomogPoly (K := ℂ) 7 (k + 3) := fun b => if isSquarefreeExp b then 0 else p b
    have hp_eq : p = e + q := by funext b; dsimp [e, q]; split_ifs <;> simp
    have hqQ : q ∈ Q (K := ℂ) 7 (k + 3) := by
      intro b hb; have hsf : isSquarefreeExp b := by simpa [Q_monoms] using hb
      simp [q, hsf]
    have he_zero : e = 0 := by
      by_contra hne
      obtain ⟨u, hu_ne, hu_max⟩ : ∃ u, e u ≠ 0 ∧ ∀ b, (ord_t t (k + 3)).lt u b → e b = 0 := by
        let _ := ord_t t (k + 3); exact exists_leading_coordinate e hne
      have hu_sf : isSquarefreeExp u := by by_contra h; simp [e, h] at hu_ne
      have hpu : p u ≠ 0 := by simpa [e, hu_sf] using hu_ne
      have hwt_le : weight t (exponentVector u) ≤ weight t m := by
        by_contra hgt
        exact hpu (hmax u ((ord_t_lt_iff t a u).mpr (Or.inl (by rw [ha]; omega))))
      rcases k with _ | k'
      · exact hpu (extracted_cubic_le_Q S hp u (by simp [Q_monoms, hu_sf]))
      · by_cases hk3 : k' < 3
        · have heE : e ∈ apolarSfSpace (k' + 4) := by
            refine ⟨?_, fun b hb => ?_⟩
            · have hpe : e = p - q := by rw [hp_eq, add_sub_cancel_right]
              rw [hpe]
              exact (apolarIdeal 6 (esymm (Fin 7) ℂ 6) (k' + 4)).sub_mem
                ((mem_apolarIdeal_iff _ p).mpr (S.apolar (k' + 4) (by omega) p hp))
                (Q_le_apolarIdeal_esymm (by omega) hqQ)
            · have hnsb : ¬ isSquarefreeExp b := fun h => hb (mem_filter.mpr ⟨mem_univ _, h⟩)
              simp [e, hnsb]
          have hu_lead : u ∈ weightedLeading t (k' + 4) (apolarSfSpace (k' + 4)) := by
            let _ := ord_t t (k' + 4)
            exact (mem_leadingIndices _ u).mpr ⟨e, heE, hu_ne, hu_max⟩
          have huU : exponentVector u ∈ U ⟨k', by omega⟩ := by
            have h := weightedLeading_apolarSfSpace_eq_U t ⟨k', hk3⟩
            exact h ▸ mem_image.mpr ⟨u, hu_lead, rfl⟩
          have hd' : total m = (⟨k', by omega⟩ : Fin 4).val + 4 := by change total m = k' + 4; omega
          have hdom := dom_U t ⟨k', by omega⟩ (exponentVector u) m huU hd' hns hnc
          omega
        · by_cases hk3' : k' = 3
          · subst hk3'
            have huU : exponentVector u ∈ U 3 := by
              have hall : ∀ i : Fin 7, (u.1 i : ℕ) = 1 := by
                intro i; by_contra h1
                have hle1 : (u.1 i : ℕ) ≤ 1 := hu_sf i
                have h0 : (u.1 i : ℕ) = 0 := by omega
                have hs : ∑ j : Fin 7, (u.1 j : ℕ) ≤ 6 := by
                  rw [← add_sum_erase _ _ (mem_univ i), h0, zero_add]
                  exact (sum_le_sum fun j _ => hu_sf j).trans (by simp)
                have := u.2; omega
              have heq : exponentVector u = sf univ := by
                funext i; simp [exponentVector, sf, hall i]
              rw [heq]; exact mem_image.mpr ⟨univ, by decide, rfl⟩
            have hdom := dom_U t 3 (exponentVector u) m huU (by omega) hns hnc
            omega
          · have hs : ∑ i : Fin 7, (u.1 i : ℕ) ≤ 7 :=
              (sum_le_sum fun i _ => hu_sf i).trans (by simp)
            have := u.2; omega
    have hpQ : p ∈ S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3) :=
      ⟨hp, by rw [hp_eq, he_zero, zero_add]; exact hqQ⟩
    let _ := ord_t t (k + 3)
    exact (mem_leadingIndices _ a).mpr ⟨p, hpQ, hpa, hmax⟩
  · intro hlead
    let _ := ord_t t (k + 3)
    exact leadingIndices_mono inf_le_left hlead

/-- Weighted deletion balance in every degree `k + 3`. -/
public theorem weighted_deletion_balance (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (k : ℕ) :
    (N t k).card - (deletions t (initialExponents_t t S) k).card =
      moduleDimension S (k + 3) := by
  classical
  rw [weighted_deletions_eq_Q]
  have he : standards t (initialQExponents_t t S) k =
      (Q_monoms 7 (k + 3) \ weightedLeading t (k + 3)
        (S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3))).image exponentVector := by
    ext m
    simp only [mem_standards, mem_N_iff, mem_image, mem_sdiff]
    constructor
    · rintro ⟨⟨hd, hns, _⟩, hn⟩
      let a : OrderedExp 7 (k + 3) := ⟨fun i => ⟨m i, by
        have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
        omega⟩, hd⟩
      refine ⟨a, ⟨mem_filter.mpr ⟨mem_univ _, (exponentVector_inQ a).mp hns⟩,
        fun h => hn ⟨k + 3, a, h, rfl⟩⟩, rfl⟩
    · rintro ⟨a, ⟨hQ, hnot⟩, rfl⟩
      have hns := (exponentVector_inQ a).mpr (mem_filter.mp hQ).2
      have hn : exponentVector a ∉ initialQExponents_t t S := by rwa [mem_initialQExponents_t]
      exact ⟨⟨exponentVector_degree a, hns,
        fun hc => hn (restricted_InC_mem_Q t S hrows _ hc)⟩, hn⟩
  have hsub : weightedLeading t (k + 3) (S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3)) ⊆
      Q_monoms 7 (k + 3) := by
    intro a ha
    have hsource : ∃ p ∈ S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3), p a ≠ 0 := by
      let _ := ord_t t (k + 3)
      obtain ⟨p, hp, hpa, _⟩ := (mem_leadingIndices _ a).mp ha
      exact ⟨p, hp, hpa⟩
    obtain ⟨p, hp, hpa⟩ := hsource
    by_contra hnot
    exact hpa (hp.2 a hnot)
  have hs : (standards t (initialQExponents_t t S) k).card = moduleDimension S (k + 3) := by
    rw [he, card_image_of_injective _ exponentVector_injective,
      card_sdiff_of_subset hsub, weightedLeading_card]
    have hQ : Module.finrank ℂ (Q (K := ℂ) 7 (k + 3)) = (Q_monoms 7 (k + 3)).card := by
      rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
    have hcomap : Module.finrank ℂ ((S.fullI (k + 3)).comap (Q (K := ℂ) 7 (k + 3)).subtype) =
        Module.finrank ℂ (S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3) : Submodule ℂ _) := by
      have heq : (S.fullI (k + 3)).comap (Q (K := ℂ) 7 (k + 3)).subtype =
          (S.fullI (k + 3) ⊓ Q (K := ℂ) 7 (k + 3)).comap (Q (K := ℂ) 7 (k + 3)).subtype := by
        ext p; exact (and_iff_left p.property).symm
      rw [heq]
      exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
    have hq := ((S.fullI (k + 3)).comap (Q (K := ℂ) 7 (k + 3)).subtype).finrank_quotient_add_finrank
    change moduleDimension S (k + 3) + _ = _ at hq
    omega
  have hp := deletion_partition t (initialQExponents_t t S) k
  omega

private theorem ord_t_addExpTo_lt_iff (t : Fin 5) {m k N : ℕ} (h : m + k = N)
    (α : OrderedExp 7 k) (u w : OrderedExp 7 m) :
    (ord_t t N).lt (addExpTo h α u) (addExpTo h α w) ↔ (ord_t t m).lt u w := by
  have hvec (x : OrderedExp 7 m) :
      exponentVector (addExpTo h α x) = exponentVector x + exponentVector α := rfl
  rw [ord_t_lt_iff, ord_t_lt_iff, hvec, hvec, weight_add, weight_add]
  simp only [Nat.add_lt_add_iff_right, Nat.add_right_cancel_iff,
    (addExpTo_strictMono h α).lt_iff_lt]

private theorem weighted_leading_satAt_subset_monomSatAt (t : Fin 5) {N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val))
    (m : Fin (N + 1)) :
    weightedLeading t m.val (satAt I m) ⊆
      monomSatAt (weightedLeading t N (degPiece I N le_rfl)) m := by
  classical
  intro u hu
  rw [mem_monomSatAt]
  intro α
  have hsource : ∃ p ∈ satAt I m, p u ≠ 0 ∧ ∀ b, (ord_t t m.val).lt u b → p b = 0 := by
    let _ := ord_t t m.val; exact (mem_leadingIndices _ u).mp hu
  obtain ⟨p, hp, hpu, hmax⟩ := hsource
  let _ := ord_t t N
  apply (mem_leadingIndices _ _).mpr
  refine ⟨mulMonomialTo (by omega) α p, (mem_satAt I m p).mp hp α,
    by simpa only [mulMonomialTo_image] using hpu, ?_⟩
  intro v hv
  simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
  apply sum_eq_zero; intro w _
  split_ifs with hwv
  · exact hmax w ((ord_t_addExpTo_lt_iff t (by omega) α u w).mp (hwv.symm ▸ hv))
  · rfl

private theorem weighted_hilbert_monomSatAt_le_satAt (t : Fin 5) {N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val))
    (m : Fin (N + 1)) :
    (univ \ monomSatAt (weightedLeading t N (degPiece I N le_rfl)) m).card ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ satAt I m) := by
  classical
  have h1 : (univ \ weightedLeading t m.val (satAt I m)).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ satAt I m) := by
    have hq := (satAt I m).finrank_quotient_add_finrank
    have hv : Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val) = Fintype.card (OrderedExp 7 m.val) := by
      simp [HomogPoly]
    rw [card_sdiff_of_subset (subset_univ _), card_univ, weightedLeading_card]
    omega
  rw [← h1]
  exact card_le_card (sdiff_subset_sdiff Subset.rfl
    (weighted_leading_satAt_subset_monomSatAt t I m))

private theorem weighted_survivors_eq_hilbert (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    (survivors (fullLayer 7 d) (initialExponents_t t S)).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ S.fullI d) := by
  classical
  have he : survivors (fullLayer 7 d) (initialExponents_t t S) =
      (univ \ weightedLeading t d (S.fullI d)).image exponentVector := by
    ext u
    constructor
    · intro hu
      obtain ⟨hd, hnot⟩ := mem_filter.mp hu
      obtain ⟨a, _, rfl⟩ := mem_image.mp hd
      exact mem_image.mpr ⟨a, mem_sdiff.mpr ⟨mem_univ _, fun h => hnot ⟨d, a, h, rfl⟩⟩, rfl⟩
    · intro hu
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
      exact mem_filter.mpr ⟨mem_fullLayer.mpr (exponentVector_degree a),
        fun h => (mem_sdiff.mp ha).2 ((mem_initialExponents_t t S a).mp h)⟩
  rw [he, card_image_of_injective _ exponentVector_injective]
  have hq := (S.fullI d).finrank_quotient_add_finrank
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) 7 d) = Fintype.card (OrderedExp 7 d) := by
    simp [HomogPoly]
  rw [card_sdiff_of_subset (subset_univ _), card_univ, weightedLeading_card]
  omega

/-- Weighted binary exclusion (W44 Prop. 6.3): no binary quartic lies in `initialExponents_t t S`. -/
public theorem weighted_binary_saturation_exclusion (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (hrows : RestrictedRows t S)
    (b : Exponent) (hb : Binary b) (hbd : total b = 4)
    (hbL : b ∈ initialExponents_t t S) : False := by
  classical
  let L := initialExponents_t t S
  have hL : UpperClosed L := initialExponents_t_upperClosed t S
  have hG : ∀ i j, (i, j) ∈ w44Stratum t ↔ rowCubic i j ∉ L := restricted_cubic_iff t S hrows
  let D := S.N + 22
  let T := survivors (fullLayer 7 D) L
  have hD : 21 < D := by dsimp [D]; omega
  have hlong : ∀ u : Exponent, 21 < degree u → 4 ≤ u (binaryRay u) := by
    intro u hd
    have hex : ∃ i, 4 ≤ u i := by
      by_contra! hn
      have hs := sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin 7))) => Nat.le_of_lt_succ (hn i))
      have : degree u ≤ 21 := by simpa [degree] using hs
      omega
    simp only [binaryRay, dite_eq_left hex]
    exact Classical.choose_spec hex
  have hdata : ∀ u ∈ T, degree (binaryCompress u) = 6 ∧
      ∀ i, u i = binaryCompress u i + if i = binaryRay u then D - 6 else 0 := by
    intro u hu
    have hd := mem_fullLayer.mp (mem_filter.mp hu).1
    have hr := hlong u (by omega)
    have hloc := SexticSevenW44Census.dehom_localStandard L hL _ hG
      (binaryRay u) u (mem_filter.mp hu).2 (by omega)
    have hn := binary_dehom_avoids L hL b u hbL hbd (mem_filter.mp hu).2 hr
    have h6 : degree (SexticSevenW44Census.dehom (binaryRay u) u) ≤ 6 :=
      binary_local_degree_le_six t b hb hbd _ _ ⟨hloc, hn⟩
    have he := SexticSevenW44Census.degree_dehom (binaryRay u) u
    have heq : binaryCompress u = fun i => SexticSevenW44Census.dehom (binaryRay u) u i +
        if i = binaryRay u then 6 - degree (SexticSevenW44Census.dehom (binaryRay u) u) else 0 := by
      funext i; by_cases hi : i = binaryRay u <;> simp [binaryCompress, SexticSevenW44Census.dehom, hi]
    constructor
    · rw [heq]; simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
      change degree (SexticSevenW44Census.dehom (binaryRay u) u) +
        (6 - degree (SexticSevenW44Census.dehom (binaryRay u) u)) = 6
      omega
    · intro i
      by_cases hi : i = binaryRay u
      · subst i; simp only [binaryCompress, ite_true]; omega
      · simp [binaryCompress, hi]
  have hsub := compression_image_subset S.hN (show S.N ≤ D by dsimp [D]; omega)
    (weightedLeading t S.N (degPiece S.I S.N le_rfl)) T binaryCompress
    (fun u hu => ⟨binaryRay u, hdata u hu⟩) (by
      intro u hu v hdiv hv
      exact (mem_filter.mp hu).2 (hL ⟨S.N, v, hv, rfl⟩ hdiv))
  have hc := card_le_card hsub
  rw [card_image_of_injOn (binary_compression_injective t L hL hG b hb hbd hbL D hD),
    card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = 45 := by
    rw [weighted_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank S le_rfl (by dsimp [D]; omega)
  change T.card ≤ _ at hc
  rw [ht] at hc
  have hsat := weighted_hilbert_monomSatAt_le_satAt t S.I ⟨6, by have := S.hN; omega⟩
  rw [extracted_satAt_eq S] at hsat
  exact extracted_exclusion_of_saturated_six_bound S le_rfl (hc.trans hsat)

end WeightedBridge

/-! ## 3. Quartic forcing (`M₄ = 24`, `B₄ = E₄`) and quintic counts `(B2)`, `(C')` -/
section QuarticForcingAndCounts

private def packExp (m : Exponent) : ℕ :=
  m 0 + 8 * (m 1 + 8 * (m 2 + 8 * (m 3 + 8 * (m 4 + 8 * (m 5 + 8 * m 6)))))

private def unpackExp (n : ℕ) : Exponent :=
  ![n % 8, (n / 8) % 8, (n / 64) % 8, (n / 512) % 8,
    (n / 4096) % 8, (n / 32768) % 8, (n / 262144) % 8]

private def pow8 : Fin 7 → ℕ := ![1, 8, 64, 512, 4096, 32768, 262144]

private theorem unpack_pack (m : Exponent) (hm : ∀ i, m i < 8) :
    unpackExp (packExp m) = m := by
  have h0 := hm 0; have h1 := hm 1; have h2 := hm 2; have h3 := hm 3
  have h4 := hm 4; have h5 := hm 5; have h6 := hm 6
  funext i; fin_cases i <;> simp [unpackExp, packExp] <;> omega

private theorem pack_times (m : Exponent) (i : Fin 7) :
    packExp (times m i) = packExp m + pow8 i := by
  fin_cases i <;> simp [packExp, times, pow8] <;> omega

private def coordAt (n : ℕ) (i : Fin 7) : ℕ := (n / pow8 i) % 8

private theorem coordAt_eq_unpack (n : ℕ) (i : Fin 7) : coordAt n i = unpackExp n i := by
  fin_cases i <;> simp [coordAt, unpackExp, pow8]

private def stratumList : Fin 5 → List W44Arc :=
  ![[(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(1,2)],
    [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(2,0)],
    [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(2,1)],
    [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(2,2)],
    [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(2,6)]]

private def leadingArcList (t : Fin 5) : List W44Arc :=
  ((List.finRange 7).flatMap fun i => (List.finRange 7).map fun j => (i, j)).filter
    fun a => decide (a ∉ stratumList t)

private def inCPack (t : Fin 5) (n : ℕ) : Bool :=
  (leadingArcList t).any fun a =>
    let c1 := coordAt n a.1
    if a.1 = a.2 then decide (3 ≤ c1) else decide (2 ≤ c1 && 1 ≤ coordAt n a.2)

private theorem inCPack_iff (t : Fin 5) (m : Exponent) (hm : ∀ i, m i < 8) :
    inCPack t (packExp m) = true ↔ InC t m := by
  have hst : ∀ a : W44Arc, a ∈ stratumList t ↔ a ∈ w44Stratum t := by fin_cases t <;> decide
  have hlead : ∀ a : W44Arc, a ∈ leadingArcList t ↔ a ∉ w44Stratum t := by
    intro a; simp [leadingArcList, hst]
  have hcoord (i : Fin 7) : coordAt (packExp m) i = m i := by
    rw [coordAt_eq_unpack, unpack_pack m hm]
  simp only [inCPack, List.any_eq_true, hlead, InC, arc_le_iff, hcoord]
  apply exists_congr; intro a
  by_cases ha : a.1 = a.2
  · simp [ha]; omega
  · simp [ha]

private def layerPack (t : Fin 5) : ℕ → List ℕ
  | 0 => (stratumList t).map fun a => packExp (w44Exponent a)
  | k + 1 =>
      (((layerPack t k).flatMap fun n => (List.finRange 7).map (fun i => n + pow8 i)).filter
        fun n => !inCPack t n).dedup

private theorem layerPack_nodup (t : Fin 5) (k : ℕ) : (layerPack t k).Nodup := by
  cases k with
  | zero => fin_cases t <;> decide
  | succ k => exact List.nodup_dedup _

private theorem mem_layerPack_iff (t : Fin 5) (k : ℕ) (hk : k ≤ 3) (n : ℕ) :
    n ∈ layerPack t k ↔ ∃ m ∈ N t k, packExp m = n := by
  induction k generalizing n with
  | zero =>
    have hst : ∀ a : W44Arc, a ∈ stratumList t ↔ a ∈ w44Stratum t := by fin_cases t <;> decide
    simp only [layerPack, List.mem_map, N, cubicStandards, mem_image, hst]
    constructor
    · rintro ⟨a, ha, rfl⟩; exact ⟨w44Exponent a, ⟨a, ha, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩; exact ⟨a, ha, rfl⟩
  | succ k ih =>
    have hlt8 (m : Exponent) (hm : total m ≤ 7) (i : Fin 7) : m i < 8 := by
      have : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i); omega
    simp only [layerPack, List.mem_dedup, List.mem_filter, List.mem_flatMap,
      List.mem_map, List.mem_finRange, true_and, Bool.not_eq_true']
    constructor
    · rintro ⟨⟨u, hu, i, rfl⟩, hnc⟩
      obtain ⟨m, hmN, rfl⟩ := (ih (by omega) u).mp hu
      have hdeg : total (times m i) ≤ 7 := by
        rw [times_eq_add, total_add, total_singleton, total_of_mem_N t k m hmN]; omega
      rw [← pack_times] at hnc ⊢
      have hnc' : ¬ InC t (times m i) := by
        intro hc; exact Bool.false_ne_true (hnc.symm.trans ((inCPack_iff t _ (hlt8 _ hdeg)).mpr hc))
      exact ⟨times m i, (mem_N_succ t k _).mpr ⟨hnc', m, hmN, i, rfl⟩, rfl⟩
    · rintro ⟨m, hmN, rfl⟩
      obtain ⟨hnc, u, huN, i, rfl⟩ := (mem_N_succ t k m).mp hmN
      have hdeg : total (times u i) ≤ 7 := by
        rw [times_eq_add, total_add, total_singleton, total_of_mem_N t k u huN]; omega
      refine ⟨⟨packExp u, (ih (by omega) _).mpr ⟨u, huN, rfl⟩, i, (pack_times u i).symm⟩, ?_⟩
      cases h : inCPack t (packExp (times u i))
      · rfl
      · exact (hnc ((inCPack_iff t _ (hlt8 _ hdeg)).mp h)).elim

private theorem layerPack_unpack_mem (t : Fin 5) (k : ℕ) (hk : k ≤ 3) (n : ℕ)
    (hn : n ∈ layerPack t k) : unpackExp n ∈ N t k ∧ packExp (unpackExp n) = n := by
  obtain ⟨m, hmN, rfl⟩ := (mem_layerPack_iff t k hk n).mp hn
  have hlt : ∀ i, m i < 8 := fun i => by
    have : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
    have := total_of_mem_N t k m hmN; omega
  rw [unpack_pack m hlt]; exact ⟨hmN, rfl⟩

private def isBinaryPack (n : ℕ) : Bool := decide (n < 64)

private theorem isBinaryPack_iff (m : Exponent) (hm : ∀ i, m i < 8) :
    isBinaryPack (packExp m) = true ↔ Binary m := by
  have h0 := hm 0; have h1 := hm 1; have h2 := hm 2; have h3 := hm 3
  have h4 := hm 4; have h5 := hm 5; have h6 := hm 6
  rw [isBinaryPack, decide_eq_true_eq, packExp]
  constructor
  · intro h i hi
    have hm2 : m 2 = 0 := by omega
    have hm3 : m 3 = 0 := by omega
    have hm4 : m 4 = 0 := by omega
    have hm5 : m 5 = 0 := by omega
    have hm6 : m 6 = 0 := by omega
    fin_cases i <;>
      first | exact absurd hi (by decide) | exact hm2 | exact hm3 | exact hm4 | exact hm5 | exact hm6
  · intro h
    have h2' : m 2 = 0 := h 2 (by decide)
    have h3' : m 3 = 0 := h 3 (by decide)
    have h4' : m 4 = 0 := h 4 (by decide)
    have h5' : m 5 = 0 := h 5 (by decide)
    have h6' : m 6 = 0 := h 6 (by decide)
    omega

private def nbPack (t : Fin 5) : List ℕ :=
  (layerPack t 1).filter fun n => !isBinaryPack n

private theorem nbPack_nodup (t : Fin 5) : (nbPack t).Nodup := (layerPack_nodup t 1).filter _

private def nibblePop : ℕ → ℕ
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 2 | 4 => 1 | 5 => 2 | 6 => 2 | 7 => 3
  | 8 => 1 | 9 => 2 | 10 => 2 | 11 => 3 | 12 => 2 | 13 => 3 | 14 => 3 | _ => 4

private def popcount : ℕ → ℕ → ℕ
  | 0, _ => 0
  | fuel + 1, n => nibblePop (n % 16) + popcount fuel (n / 16)

private theorem popcount_eq_card_filter (fuel n : ℕ) :
    popcount fuel n = ((Finset.range (4 * fuel)).filter fun i => n.testBit i).card := by
  induction fuel generalizing n with
  | zero => simp [popcount]
  | succ fuel ih =>
    have hlow : ∀ r : Fin 16,
        nibblePop r.val = ((Finset.range 4).filter fun i => r.val.testBit i).card := by
      decide +kernel
    have hsplit : (Finset.range (4 * (fuel + 1))).filter (fun i => n.testBit i) =
        ((Finset.range 4).filter (fun i => (n % 16).testBit i)) ∪
        (((Finset.range (4 * fuel)).filter (fun i => (n / 16).testBit i)).image (· + 4)) := by
      ext i
      simp only [mem_union, mem_filter, mem_range, mem_image]
      constructor
      · rintro ⟨hi, hb⟩
        by_cases h4 : i < 4
        · left; refine ⟨h4, ?_⟩
          have hmod : (n % 2 ^ 4).testBit i = n.testBit i := by
            rw [Nat.testBit_mod_two_pow]; simp [h4]
          exact hmod.trans hb
        · right; refine ⟨i - 4, ⟨by omega, ?_⟩, by omega⟩
          change (n / 2 ^ 4).testBit (i - 4) = true
          rw [Nat.testBit_div_two_pow, show (i - 4) + 4 = i by omega]; exact hb
      · rintro (⟨h4, hb⟩ | ⟨j, ⟨hj, hb⟩, rfl⟩)
        · refine ⟨by omega, ?_⟩
          have hmod : (n % 2 ^ 4).testBit i = n.testBit i := by
            rw [Nat.testBit_mod_two_pow]; simp [h4]
          exact hmod.symm.trans hb
        · refine ⟨by omega, ?_⟩
          change (n / 2 ^ 4).testBit j = true at hb
          rw [Nat.testBit_div_two_pow] at hb; exact hb
    have hdisj : Disjoint
        ((Finset.range 4).filter (fun i => (n % 16).testBit i))
        (((Finset.range (4 * fuel)).filter (fun i => (n / 16).testBit i)).image (· + 4)) := by
      rw [disjoint_left]; intro i hi hj
      have h1 := mem_range.mp (mem_filter.mp hi).1
      obtain ⟨j, _, rfl⟩ := mem_image.mp hj; omega
    rw [hsplit, card_union_of_disjoint hdisj,
      card_image_of_injective _ (fun a b h => by omega),
      popcount, ih (n / 16), hlow ⟨n % 16, Nat.mod_lt n (by decide)⟩]

private def bitSubN (L : List ℕ) (mask : ℕ) (S : Finset Exponent) : Prop :=
  ∀ i, mask.testBit i = true → ∃ hi : i < L.length, unpackExp L[i] ∈ S

private theorem bitSubN_zero (L : List ℕ) (S : Finset Exponent) : bitSubN L 0 S := by
  intro i hi; simp at hi

private theorem bitSubN_or {L : List ℕ} {a b : ℕ} {S : Finset Exponent}
    (ha : bitSubN L a S) (hb : bitSubN L b S) : bitSubN L (a ||| b) S := by
  intro i hi; rw [Nat.testBit_or, Bool.or_eq_true] at hi
  rcases hi with h | h
  · exact ha i h
  · exact hb i h

private theorem popcount_le_card_of_bitSubN {L : List ℕ} (hnd : L.Nodup)
    (hpack : ∀ n ∈ L, packExp (unpackExp n) = n)
    {fuel mask : ℕ} {S : Finset Exponent} (hsub : bitSubN L mask S) :
    popcount fuel mask ≤ S.card := by
  classical
  rw [popcount_eq_card_filter]
  apply card_le_card_of_injOn (fun i => if h : i < L.length then unpackExp L[i] else 0)
  · intro i hi; obtain ⟨hli, hmem⟩ := hsub i (mem_filter.mp hi).2; simpa [hli] using hmem
  · intro i hi j hj heq
    obtain ⟨hli, _⟩ := hsub i (mem_filter.mp hi).2
    obtain ⟨hlj, _⟩ := hsub j (mem_filter.mp hj).2
    simp only [hli, hlj, dite_true] at heq
    have hL : L[i] = L[j] := by
      rw [← hpack L[i] (List.getElem_mem hli), ← hpack L[j] (List.getElem_mem hlj), heq]
    have hinj := List.nodup_iff_injective_getElem.mp hnd
    exact congrArg Fin.val (hinj (show L[(⟨i, hli⟩ : Fin L.length).val] =
      L[(⟨j, hlj⟩ : Fin L.length).val] from hL))

private def listMaskN (L : List ℕ) (P : ℕ → Bool) : ℕ :=
  (L.zipIdx).foldl (fun acc p => if P p.1 then acc ||| (1 <<< p.2) else acc) 0

private theorem bitSubN_listMaskN (L : List ℕ) (P : ℕ → Bool)
    (S : Finset Exponent) (hP : ∀ x ∈ L, P x = true → unpackExp x ∈ S) :
    bitSubN L (listMaskN L P) S := by
  suffices ∀ (xs : List (ℕ × ℕ)) (acc : ℕ),
      (∀ p ∈ xs, ∃ hi : p.2 < L.length, L[p.2] = p.1) →
      bitSubN L acc S →
      bitSubN L (xs.foldl (fun a p => if P p.1 then a ||| (1 <<< p.2) else a) acc) S by
    apply this (L.zipIdx) 0 _ (bitSubN_zero L S)
    intro p hp
    have hlt : p.2 < L.length := by have := (List.mem_zipIdx hp).2.1; omega
    exact ⟨hlt, by simpa using (List.mem_zipIdx hp).2.2.symm⟩
  intro xs
  induction xs with
  | nil => intro acc _ hacc; exact hacc
  | cons p ps ih =>
    intro acc hxs hacc
    simp only [List.foldl_cons]
    apply ih (if P p.1 then acc ||| (1 <<< p.2) else acc)
      (fun q hq => hxs q (List.mem_cons_of_mem p hq))
    split_ifs with hp
    · apply bitSubN_or hacc
      intro i hi
      have hpow : (1 <<< p.2).testBit i = decide (p.2 = i) := by
        rw [Nat.shiftLeft_eq, one_mul, Nat.testBit_two_pow]
      rw [hpow, decide_eq_true_eq] at hi; subst i
      obtain ⟨hlt, hget⟩ := hxs p List.mem_cons_self
      exact ⟨hlt, hget.symm ▸ hP p.1 (hget ▸ List.getElem_mem hlt) hp⟩
    · exact hacc

private def shadow5MaskN (L5 : List ℕ) (u : ℕ) : ℕ :=
  listMaskN L5 (fun v => (List.finRange 7).any fun j => decide (u + pow8 j = v))

private def allCombsExceed5 : ℕ → ℕ → ℕ → List ℕ → Bool
  | k, budget, acc, ms =>
    if budget < popcount 13 acc then true
    else match k, ms with
    | 0, _ => false
    | _ + 1, [] => true
    | k + 1, m :: rest =>
        allCombsExceed5 k budget (acc ||| m) rest &&
        allCombsExceed5 (k + 1) budget acc rest

private theorem allCombsExceed5_sound {L : List ℕ} (hnd : L.Nodup)
    (hpack : ∀ n ∈ L, packExp (unpackExp n) = n)
    {budget : ℕ} {S D : Finset Exponent}
    (pairs : List (ℕ × ℕ)) (hsub : ∀ p ∈ pairs, unpackExp p.1 ∈ D → bitSubN L p.2 S) :
    ∀ k acc, bitSubN L acc S →
      k ≤ (pairs.filter fun p => decide (unpackExp p.1 ∈ D)).length →
      allCombsExceed5 k budget acc (pairs.map Prod.snd) = true →
      budget < S.card := by
  induction pairs with
  | nil =>
    intro k acc hacc hk hchk
    cases k with
    | zero =>
      unfold allCombsExceed5 at hchk
      split_ifs at hchk with hlt
      exact hlt.trans_le (popcount_le_card_of_bitSubN hnd hpack hacc)
    | succ k => simp at hk
  | cons p ps ih =>
    intro k acc hacc hk hchk
    simp only [List.map_cons] at hchk
    unfold allCombsExceed5 at hchk
    split_ifs at hchk with hlt
    · exact hlt.trans_le (popcount_le_card_of_bitSubN hnd hpack hacc)
    · cases k with
      | zero => simp at hchk
      | succ k =>
        rw [Bool.and_eq_true] at hchk
        have hsub' : ∀ q ∈ ps, unpackExp q.1 ∈ D → bitSubN L q.2 S :=
          fun q hq => hsub q (List.mem_cons_of_mem p hq)
        by_cases hpD : unpackExp p.1 ∈ D
        · have hk' : k ≤ (ps.filter fun q => decide (unpackExp q.1 ∈ D)).length := by
            simp [hpD] at hk; omega
          exact ih hsub' k (acc ||| p.2)
            (bitSubN_or hacc (hsub p List.mem_cons_self hpD)) hk' hchk.1
        · have hk' : k + 1 ≤ (ps.filter fun q => decide (unpackExp q.1 ∈ D)).length := by
            simpa [hpD] using hk
          exact ih hsub' (k + 1) acc hacc hk' hchk.2

private theorem filter_map_fst {α β : Type*} (l : List α) (f : α → β) (p : α → Bool) :
    ((l.map fun x => (x, f x)).filter fun q => p q.1).length = (l.filter p).length := by
  rw [List.filter_map, List.length_map]; rfl

private theorem map_snd_pair {α β : Type*} (l : List α) (f : α → β) :
    (l.map fun x => (x, f x)).map Prod.snd = l.map f := by
  rw [List.map_map]; rfl

private def checkM4Le23 (t : Fin 5) : Bool :=
  let L5 := layerPack t 2
  allCombsExceed5 ((![4, 3, 2, 3, 2] : Fin 5 → ℕ) t) (quinticBudget t) 0
    ((nbPack t).map (shadow5MaskN L5))

private theorem checkM4Le23_eq (t : Fin 5) :
    checkM4Le23 t = allCombsExceed5 ((![4, 3, 2, 3, 2] : Fin 5 → ℕ) t) (quinticBudget t) 0
      ((nbPack t).map (shadow5MaskN (layerPack t 2))) := rfl

set_option maxHeartbeats 2000000 in
private theorem nonbinary_M4_le_23_cert (t : Fin 5) : checkM4Le23 t = true := by
  fin_cases t <;> decide +kernel

private theorem layerPack_card_eq_N_card (t : Fin 5) (k : ℕ) (hk : k ≤ 3) :
    (N t k).card = (layerPack t k).length := by
  classical
  have hbij : (layerPack t k).toFinset.image unpackExp = N t k := by
    ext m; simp only [mem_image, List.mem_toFinset]
    constructor
    · rintro ⟨n, hn, rfl⟩; exact (layerPack_unpack_mem t k hk n hn).1
    · intro hmN
      have hlt : ∀ i, m i < 8 := fun i => by
        have : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
        have := total_of_mem_N t k m hmN; omega
      exact ⟨packExp m, (mem_layerPack_iff t k hk _).mpr ⟨m, hmN, rfl⟩, unpack_pack m hlt⟩
  rw [← hbij, card_image_of_injOn, List.toFinset_card_of_nodup (layerPack_nodup t k)]
  intro a ha b hb heq
  rw [← (layerPack_unpack_mem t k hk a (List.mem_toFinset.mp ha)).2,
      ← (layerPack_unpack_mem t k hk b (List.mem_toFinset.mp hb)).2, heq]

set_option maxHeartbeats 2000000 in
private theorem quintic_capacities (t : Fin 5) :
    (N t 2).card = (![49, 47, 46, 47, 46] : Fin 5 → ℕ) t := by
  rw [layerPack_card_eq_N_card t 2 (by decide)]
  fin_cases t <;> decide +kernel

set_option maxHeartbeats 2000000 in
private theorem sextic_capacities (t : Fin 5) :
    (N t 3).card = (![66, 63, 62, 63, 62] : Fin 5 → ℕ) t := by
  rw [layerPack_card_eq_N_card t 3 (by decide)]
  fin_cases t <;> decide +kernel

/-- Under `RestrictedRows` and `M₅ ≥ 38`, binary exclusion forces `M₄ = 24`. -/
public theorem weighted_quartic_dimension_eq_24 (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (hrows : RestrictedRows t S)
    (h5 : 38 ≤ moduleDimension S 5) : moduleDimension S 4 = 24 := by
  classical
  have hM5 : moduleDimension S 5 = 38 := (quintic_dimensions S h5).1
  have hM4_le : moduleDimension S 4 ≤ 24 := by
    have h := (extracted_rank45_dimensions S).2.1
    have hb := (extracted_apolar_bounds S).1
    omega
  by_contra hne
  have hdel4 := weighted_deletion_balance t S hrows 1
  have hdel5 := weighted_deletion_balance t S hrows 2
  change (N t 1).card - (deletions t (initialExponents_t t S) 1).card = moduleDimension S 4 at hdel4
  change (N t 2).card - (deletions t (initialExponents_t t S) 2).card = moduleDimension S 5 at hdel5
  have hcap4 := quartic_capacities t
  have hcap5 := quintic_capacities t
  have hcard5 : (deletions t (initialExponents_t t S) 2).card = quinticBudget t := by
    have hqb : quinticBudget t = (![49, 47, 46, 47, 46] : Fin 5 → ℕ) t - 38 := by
      fin_cases t <;> decide
    omega
  have hcard4 : (![4, 3, 2, 3, 2] : Fin 5 → ℕ) t ≤
      (deletions t (initialExponents_t t S) 1).card := by
    have h4 : (![4, 3, 2, 3, 2] : Fin 5 → ℕ) t =
        (![27, 26, 25, 26, 25] : Fin 5 → ℕ) t - 23 := by fin_cases t <;> decide
    omega
  let D := deletions t (initialExponents_t t S) 1
  have hDsub : D ⊆ (nbPack t).toFinset.image unpackExp := by
    intro m hm
    obtain ⟨hmN, hmL⟩ := (mem_deletions _ _ _ _).mp hm
    have hlt : ∀ i, m i < 8 := fun i => by
      have : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
      have := total_of_mem_N t 1 m hmN; omega
    have hnb : ¬ Binary m := fun hbin =>
      weighted_binary_saturation_exclusion t S hrows m hbin (total_of_mem_N t 1 m hmN) hmL
    refine mem_image.mpr ⟨packExp m, ?_, unpack_pack m hlt⟩
    rw [List.mem_toFinset, nbPack, List.mem_filter, Bool.not_eq_true']
    refine ⟨(mem_layerPack_iff t 1 (by decide) _).mpr ⟨m, hmN, rfl⟩, ?_⟩
    cases h : isBinaryPack (packExp m)
    · rfl
    · exact (hnb ((isBinaryPack_iff m hlt).mp h)).elim
  let pairs := (nbPack t).map fun u => (u, shadow5MaskN (layerPack t 2) u)
  have hflt : (pairs.filter fun p => decide (unpackExp p.1 ∈ D)).length = D.card := by
    have h1 : (pairs.filter fun p => decide (unpackExp p.1 ∈ D)).length =
        ((nbPack t).filter fun u => decide (unpackExp u ∈ D)).length :=
      filter_map_fst (nbPack t) (shadow5MaskN (layerPack t 2)) (fun u => decide (unpackExp u ∈ D))
    rw [h1, ← List.toFinset_card_of_nodup ((nbPack_nodup t).filter _)]
    have hinj : Set.InjOn unpackExp (((nbPack t).filter fun u => decide (unpackExp u ∈ D)).toFinset) := by
      intro a ha b hb heq
      have ha1 := (List.mem_filter.mp (List.mem_toFinset.mp ha)).1
      have hb1 := (List.mem_filter.mp (List.mem_toFinset.mp hb)).1
      have hpa := (layerPack_unpack_mem t 1 (by decide) a (List.mem_filter.mp ha1).1).2
      have hpb := (layerPack_unpack_mem t 1 (by decide) b (List.mem_filter.mp hb1).1).2
      rw [← hpa, ← hpb, heq]
    rw [← card_image_of_injOn hinj]
    congr 1; ext m; simp only [mem_image, List.mem_toFinset, List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro ⟨u, ⟨_, huD⟩, rfl⟩; exact huD
    · intro hmD
      obtain ⟨u, hu, rfl⟩ := mem_image.mp (hDsub hmD)
      exact ⟨u, ⟨List.mem_toFinset.mp hu, hmD⟩, rfl⟩
  have hchk : allCombsExceed5 ((![4, 3, 2, 3, 2] : Fin 5 → ℕ) t) (quinticBudget t) 0
      (pairs.map Prod.snd) = true := by
    rw [map_snd_pair (nbPack t) (shadow5MaskN (layerPack t 2)), ← checkM4Le23_eq]
    exact nonbinary_M4_le_23_cert t
  have hlt := allCombsExceed5_sound
    (S := deletions t (initialExponents_t t S) 2) (D := D) (layerPack_nodup t 2)
    (fun n hn => (layerPack_unpack_mem t 2 (by decide) n hn).2) pairs
    (fun p hp hpD => by
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hp
      dsimp only at hpD ⊢
      have hu1 := (layerPack_unpack_mem t 1 (by decide) u (List.mem_filter.mp hu).1).2
      unfold shadow5MaskN
      exact bitSubN_listMaskN (layerPack t 2) _ _ fun v hv hP => by
        obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP
        have hv_eq : times (unpackExp u) j = unpackExp v := by
          have hlt_t : ∀ i, times (unpackExp u) j i < 8 := fun i => by
            have h1 : times (unpackExp u) j i ≤ total (times (unpackExp u) j) :=
              single_le_sum (fun l _ => Nat.zero_le _) (mem_univ i)
            have hdeg : total (unpackExp u) = 4 :=
              total_of_mem_N t 1 _ (layerPack_unpack_mem t 1 (by decide) u (List.mem_filter.mp hu).1).1
            have htot : total (times (unpackExp u) j) = total (unpackExp u) + 1 := by
              rw [times_eq_add, total_add, total_singleton]
            omega
          rw [← unpack_pack _ hlt_t, pack_times, hu1, of_decide_eq_true hj]
        rw [← hv_eq]
        exact (mem_deletions _ _ _ _).mpr ⟨hv_eq ▸ (layerPack_unpack_mem t 2 (by decide) v hv).1,
          initialExponents_t_upperClosed t S ((mem_deletions _ _ _ _).mp hpD).2
            (fun i => by simp [times])⟩)
    ((![4, 3, 2, 3, 2] : Fin 5 → ℕ) t) 0 (bitSubN_zero _ _) (by rw [hflt]; exact hcard4) hchk
  omega

/-- Once `M₄ = 24`, the quartic squarefree normal-form space `B₄` equals `E₄`. -/
public theorem weighted_quartic_sup_Q_eq_apolar (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (hrows : RestrictedRows t S)
    (h5 : 38 ≤ moduleDimension S 5) :
    S.fullI 4 ⊔ Q (K := ℂ) 7 4 = apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4 :=
  quartic_sup_Q_eq_apolar S (weighted_quartic_dimension_eq_24 t S hrows h5)

private theorem restricted_row_data (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (d : ℕ) (_hd : 4 ≤ d) :
    ∃ τ : W44Arc → W44Arc → ℂ,
      (∀ c s, w44Covered t c s → τ c s = 0) ∧
      (∀ c, c ∉ w44Stratum t → ∀ r : Exponent,
        let v : Exponent → HomogPoly (K := ℂ) 7 d := fun m =>
          if h : total m = d ∧ (∃ i, 2 ≤ m i) then
            Pi.single ⟨fun i => ⟨m i, by
              have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
              omega⟩, h.1⟩ (1 : ℂ)
          else 0
        v (w44Exponent c + r) - ∑ s ∈ w44Stratum t, τ c s • v (w44Exponent s + r) ∈
          S.fullI d ⊓ Q (K := ℂ) 7 d) := by
  classical
  obtain ⟨tail, hrel, hadm, _⟩ := hrows
  refine ⟨fun c s => -tail c (arcIndex s), ?_, ?_⟩
  · intro c s hcov
    have hc : c ∉ w44Stratum t := by
      obtain ⟨i, ht, hci, _⟩ := (w44_all_46_covered_switches_verified.2.2.2 t c s).mp hcov
      have hv := (w44_all_46_covered_switches_verified.2.1 i).1
      rwa [ht, hci] at hv
    by_contra hne
    obtain ⟨s', _, hs', hncov⟩ := hadm c hc (arcIndex s) (neg_ne_zero.mp hne)
    exact hncov (arcIndex_injective hs' ▸ hcov)
  · intro c hc r
    dsimp only
    let v : Exponent → HomogPoly (K := ℂ) 7 d := fun m =>
      if h : total m = d ∧ (∃ i, 2 ≤ m i) then
        Pi.single ⟨fun i => ⟨m i, by
          have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
          omega⟩, h.1⟩ (1 : ℂ)
      else 0
    by_cases hdeg : total (w44Exponent c + r) = d
    · have hdeg_r : 3 + total r = d := by rwa [total_add, total_arc] at hdeg
      have hp3 : Pi.single (arcIndex c) (1 : ℂ) + tail c ∈ S.fullI 3 ⊓ Q (K := ℂ) 7 3 :=
        ⟨hrel c hc, extracted_cubic_le_Q S (hrel c hc)⟩
      have htail_eq : tail c = ∑ s ∈ w44Stratum t, tail c (arcIndex s) • Pi.single (arcIndex s) (1 : ℂ) := by
        funext b
        rw [Finset.sum_apply]; simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
        by_cases hb : tail c b = 0
        · rw [hb]; symm; apply sum_eq_zero; intro s _
          by_cases hs : b = arcIndex s
          · rw [ite_eq_left hs, ← hs, hb, zero_mul]
          · rw [ite_eq_right hs, mul_zero]
        · obtain ⟨s₀, hs₀, rfl, _⟩ := hadm c hc b hb
          rw [sum_eq_single s₀]
          · simp
          · intro s _ hne; simp [arcIndex_injective.ne hne.symm]
          · intro h; exact (h hs₀).elim
      have hmul := mulMonomialTo_mem_of_isGradedIdeal
        (I := fun j : Fin (d + 1) => S.fullI j.val ⊓ Q (K := ℂ) 7 j.val)
        (fun j _ i p hp => ⟨S.fullGraded j.val i p hp.1, Q_mulCoordinate i p hp.2⟩)
        hdeg_r le_rfl (orderedVector r) hp3
      have hmul_single (a : OrderedExp 7 3) :
          mulMonomialTo hdeg_r (orderedVector r) (Pi.single a (1 : ℂ)) =
            Pi.single (addExpTo hdeg_r (orderedVector r) a) (1 : ℂ) := by
        funext b; simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
        rw [sum_eq_single a]
        · by_cases h : addExpTo hdeg_r (orderedVector r) a = b
          · rw [ite_eq_left h, ite_eq_left rfl, ite_eq_left h.symm]
          · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]
        · intro w _ hw; rw [ite_eq_right hw]; simp
        · intro h; exact (h (mem_univ _)).elim
      have hstep (x : W44Arc) :
          mulMonomialTo hdeg_r (orderedVector r) (Pi.single (arcIndex x) (1 : ℂ)) =
            v (w44Exponent x + r) := by
        have hx_deg : total (w44Exponent x + r) = d := by rw [total_add, total_arc]; exact hdeg_r
        have hx_ns : ∃ i, 2 ≤ (w44Exponent x + r) i := by
          refine ⟨x.1, ?_⟩; change 2 ≤ w44Exponent x x.1 + r x.1; simp [w44Exponent]; omega
        rw [hmul_single (arcIndex x)]
        dsimp only [v]; rw [dite_eq_left ⟨hx_deg, hx_ns⟩]
        congr 1
      have hsame : mulMonomialTo hdeg_r (orderedVector r) (Pi.single (arcIndex c) (1 : ℂ) + tail c) =
          v (w44Exponent c + r) - ∑ s ∈ w44Stratum t, (-tail c (arcIndex s)) • v (w44Exponent s + r) := by
        conv_lhs => rw [htail_eq]
        rw [map_add, map_sum, hstep c, sub_eq_add_neg, ← Finset.sum_neg_distrib]
        congr 1; apply sum_congr rfl; intro s _; rw [map_smul, hstep s, neg_smul, neg_neg]
      exact hsame ▸ hmul
    · have hzero_s (x : W44Arc) : v (w44Exponent x + r) = 0 := by
        have hne : total (w44Exponent x + r) ≠ d := by rw [total_add, total_arc] at hdeg ⊢; exact hdeg
        dsimp only [v]; rw [dite_eq_right (fun h => hne h.1)]
      have hz : v (w44Exponent c + r) -
          ∑ s ∈ w44Stratum t, (-tail c (arcIndex s)) • v (w44Exponent s + r) = 0 := by
        rw [hzero_s c, sum_eq_zero (fun s _ => by rw [hzero_s s, smul_zero]), sub_zero]
      change v (w44Exponent c + r) -
          ∑ s ∈ w44Stratum t, (-tail c (arcIndex s)) • v (w44Exponent s + r) ∈ S.fullI d ⊓ Q (K := ℂ) 7 d
      rw [hz]; exact Submodule.zero_mem _

private theorem reduce_Q_to_N (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (d : ℕ) (hd : 4 ≤ d) (q : HomogPoly (K := ℂ) 7 d)
    (hq : q ∈ Q (K := ℂ) 7 d) :
    ∃ q' : HomogPoly (K := ℂ) 7 d, q - q' ∈ S.fullI d ⊓ Q (K := ℂ) 7 d ∧
      ∀ a, q' a ≠ 0 → exponentVector a ∈ N t (d - 3) := by
  classical
  obtain ⟨τ, hzero, hrow⟩ := restricted_row_data t S hrows d hd
  let v : Exponent → HomogPoly (K := ℂ) 7 d := fun m =>
    if h : total m = d ∧ (∃ i, 2 ≤ m i) then
      Pi.single ⟨fun i => ⟨m i, by
        have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
        omega⟩, h.1⟩ (1 : ℂ)
    else 0
  let J : Submodule ℂ (HomogPoly (K := ℂ) 7 d) := S.fullI d ⊓ Q (K := ℂ) 7 d
  have hspan_q : q ∈ J ⊔ Submodule.span ℂ (v '' {u | total u = d ∧ ¬ InC t u}) := by
    have hq_sum : q = ∑ a ∈ Q_monoms 7 d, q a • Pi.single a (1 : ℂ) := by
      funext b; rw [Finset.sum_apply]; simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      by_cases hb : b ∈ Q_monoms 7 d
      · rw [sum_eq_single b]
        · simp
        · intro a _ hne; simp [hne.symm]
        · intro h; exact (h hb).elim
      · rw [hq b hb]; symm; exact sum_eq_zero fun a ha => by
          simp [show b ≠ a from fun h => hb (h.symm ▸ ha)]
    rw [hq_sum]
    refine Submodule.sum_mem _ fun a ha => Submodule.smul_mem _ _ ?_
    have hns : ∃ i, 2 ≤ exponentVector a i := (exponentVector_inQ a).mpr (mem_filter.mp ha).2
    have hva : v (exponentVector a) = Pi.single a (1 : ℂ) := by
      dsimp only [v]; rw [dite_eq_left ⟨exponentVector_degree a, hns⟩]
      congr 1
    rw [← hva]
    exact normal_form_span t d hd v J τ hzero hrow
      (fun u hu => by dsimp only [v]; rw [dite_eq_right (fun h => hu h.1)])
      (exponentVector a) (exponentVector_degree a)
  obtain ⟨h, hh, q', hq', hsum⟩ := Submodule.mem_sup.mp hspan_q
  refine ⟨q', ?_, ?_⟩
  · have heq : q - q' = h := by rw [← hsum, add_sub_cancel_right]
    exact heq.symm ▸ hh
  · have hsupp : q' ∈ coordinateSpace (K := ℂ) (univ.filter fun a : OrderedExp 7 d =>
        exponentVector a ∈ N t (d - 3)) := by
      revert hq'
      apply Submodule.span_le.mpr
      rintro _ ⟨u, ⟨hud, hunc⟩, rfl⟩
      by_cases hns : ∃ i, 2 ≤ u i
      · dsimp only [v]; rw [dite_eq_left ⟨hud, hns⟩]
        exact single_mem_coord _ _ (mem_filter.mpr ⟨mem_univ _,
          (mem_N_iff t (d - 3) u).mpr ⟨by omega, hns, hunc⟩⟩)
      · dsimp only [v]; rw [dite_eq_right (fun h => hns h.2)]; exact Submodule.zero_mem _
    intro a ha; by_contra hnot
    exact ha (hsupp a (fun hm => hnot (mem_filter.mp hm).2))

private theorem U_subset_initialExponents_t (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (k : Fin 3)
    (hfull : S.fullI (k.val + 4) ⊔ Q (K := ℂ) 7 (k.val + 4) =
      apolarIdeal 6 (esymm (Fin 7) ℂ 6) (k.val + 4)) :
    ∀ u ∈ U k.castSucc, u ∈ initialExponents_t t S := by
  classical
  intro u hu
  rw [← weightedLeading_apolarSfSpace_eq_U t k] at hu
  obtain ⟨a, ha, rfl⟩ := mem_image.mp hu
  have hsource : ∃ e ∈ apolarSfSpace (k.val + 4), e a ≠ 0 ∧
      ∀ b, (ord_t t (k.val + 4)).lt a b → e b = 0 := by
    let _ := ord_t t (k.val + 4); exact (mem_leadingIndices _ a).mp ha
  obtain ⟨e, he, hea, hemax⟩ := hsource
  obtain ⟨q, hqQ, heq⟩ := apolar_lift S (k.val + 4) hfull e he.1
  obtain ⟨q', hdiff, hsupp⟩ := reduce_Q_to_N t S hrows (k.val + 4) (by omega) q hqQ
  have hmem : e + q' ∈ S.fullI (k.val + 4) := by
    have : e + q' = (e + q) - (q - q') := by abel
    rw [this]; exact (S.fullI (k.val + 4)).sub_mem heq hdiff.1
  have huU : exponentVector a ∈ U k.castSucc := by
    rw [← weightedLeading_apolarSfSpace_eq_U t k]; exact mem_image.mpr ⟨a, ha, rfl⟩
  have hq'_zero : ∀ b, (ord_t t (k.val + 4)).le a b → q' b = 0 := by
    intro b hb; by_contra hne
    have hbN := hsupp b hne
    have h1 : k.val + 4 - 3 = k.val + 1 := by omega
    rw [h1] at hbN
    obtain ⟨_, hns, hnc⟩ := (mem_N_iff t (k.val + 1) _).mp hbN
    have hlt := dom_U t k.castSucc (exponentVector a) (exponentVector b) huU
      (exponentVector_degree b) hns hnc
    let _ := ord_t t (k.val + 4)
    rcases eq_or_lt_of_le hb with rfl | hgt
    · omega
    · rw [ord_t_lt_iff] at hgt; rcases hgt with h | ⟨h, _⟩ <;> omega
  rw [mem_initialExponents_t]
  let _ := ord_t t (k.val + 4)
  apply (mem_leadingIndices _ a).mpr
  refine ⟨e + q', hmem, by simp [hq'_zero a le_rfl, hea],
    fun b hb => by simp [hemax b hb, hq'_zero b (le_of_lt hb)]⟩

/-- The six quintics `y₀² y₂ z_p z_q`. -/
def primeQuintics : Finset Exponent :=
  (zLayer 2).image fun m => sf {0} + sf {0} + sf {2} + m

private def primeQuinticList : List Exponent :=
  [![2,0,1,1,1,0,0], ![2,0,1,1,0,1,0], ![2,0,1,1,0,0,1],
   ![2,0,1,0,1,1,0], ![2,0,1,0,1,0,1], ![2,0,1,0,0,1,1]]

private theorem primeQuinticList_exact : primeQuinticList.toFinset = primeQuintics := by
  decide +kernel

private def u4PackList : List ℕ :=
  [sf {3,4,5,6}, sf {2,3,5,6}, sf {2,3,4,6}, sf {2,3,4,5},
   sf {1,3,5,6}, sf {1,3,4,6}, sf {1,3,4,5}, sf {1,2,3,5}, sf {1,2,3,4},
   sf {0,3,5,6}, sf {0,3,4,6}, sf {0,3,4,5}, sf {0,2,3,5}, sf {0,2,3,4}].map packExp

private def u5PackList : List ℕ :=
  [sf {2,3,4,5,6}, sf {1,3,4,5,6}, sf {1,2,3,5,6}, sf {1,2,3,4,6}, sf {1,2,3,4,5},
   sf {0,3,4,5,6}, sf {0,2,3,5,6}, sf {0,2,3,4,6}, sf {0,2,3,4,5},
   sf {0,1,3,5,6}, sf {0,1,3,4,6}, sf {0,1,3,4,5}, sf {0,1,2,3,5}, sf {0,1,2,3,4}].map packExp

private def masks4Of6N (L5 : List ℕ) : List ℕ :=
  let ms := (primeQuinticList.map packExp).map fun u => listMaskN L5 (fun v => decide (v = u))
  (List.finRange 6).flatMap fun i =>
    (List.finRange 6).flatMap fun j =>
      if i.val < j.val then
        let rest := (List.finRange 6).filter fun k => k ≠ i && k ≠ j
        [rest.foldl (fun acc k => acc ||| ms[k.val]?.getD 0) 0]
      else []

private def maskU4N (L5 : List ℕ) : ℕ :=
  listMaskN L5 (fun v => u4PackList.any fun u => (List.finRange 7).any fun j => decide (u + pow8 j = v))

private def maskU5N (L6 : List ℕ) : ℕ :=
  listMaskN L6 (fun v => u5PackList.any fun u => (List.finRange 7).any fun j => decide (u + pow8 j = v))

private def mask6OfShU4AndB2N (L5 L6 : List ℕ) : ℕ :=
  let shU4 := L5.filter fun v => u4PackList.any fun u => (List.finRange 7).any fun j => decide (u + pow8 j = v)
  let base := packExp ![2, 0, 0, 0, 1, 1, 1] :: shU4
  listMaskN L6 (fun v => base.any fun w => (List.finRange 7).any fun j => decide (w + pow8 j = v))

private def shadow6MaskN (t : Fin 5) (L6 : List ℕ) (u : ℕ) : ℕ :=
  let s1 := ((List.finRange 7).map fun j => u + pow8 j).filter fun w => !inCPack t w
  listMaskN L6 (fun v => s1.any fun w => (List.finRange 7).any fun j => decide (w + pow8 j = v))

private def allCombsCheck56 (b5 b6 : ℕ) (p4s : List ℕ) : ℕ → ℕ → ℕ → List (ℕ × ℕ) → Bool
  | k, acc5, acc6, ms =>
    if b5 < popcount 13 acc5 then true
    else match k, ms with
    | 0, _ => (b6 < popcount 18 acc6) && p4s.all (fun pm => b5 < popcount 13 (acc5 ||| pm))
    | _ + 1, [] => true
    | k + 1, (m5, m6) :: rest =>
        allCombsCheck56 b5 b6 p4s k (acc5 ||| m5) (acc6 ||| m6) rest &&
        allCombsCheck56 b5 b6 p4s (k + 1) acc5 acc6 rest

private theorem allCombsCheck56_sound {L5 L6 : List ℕ} (hnd5 : L5.Nodup) (hnd6 : L6.Nodup)
    (hp5 : ∀ n ∈ L5, packExp (unpackExp n) = n) (hp6 : ∀ n ∈ L6, packExp (unpackExp n) = n)
    {b5 b6 : ℕ} {p4s : List ℕ} {S5 S6 D : Finset Exponent}
    (hS5 : S5.card ≤ b5)
    (pairs : List (ℕ × (ℕ × ℕ)))
    (hsub : ∀ p ∈ pairs, unpackExp p.1 ∈ D → bitSubN L5 p.2.1 S5 ∧ bitSubN L6 p.2.2 S6) :
    ∀ k acc5 acc6, bitSubN L5 acc5 S5 → bitSubN L6 acc6 S6 →
      k ≤ (pairs.filter fun p => decide (unpackExp p.1 ∈ D)).length →
      allCombsCheck56 b5 b6 p4s k acc5 acc6 (pairs.map Prod.snd) = true →
      b6 < S6.card ∧ ∀ pm ∈ p4s, bitSubN L5 pm S5 → False := by
  induction pairs with
  | nil =>
    intro k acc5 acc6 ha5 ha6 hk hchk
    cases k with
    | zero =>
      unfold allCombsCheck56 at hchk
      split_ifs at hchk with hlt
      · exact absurd (hlt.trans_le (popcount_le_card_of_bitSubN hnd5 hp5 ha5)) (by omega)
      · rw [Bool.and_eq_true, List.all_eq_true] at hchk
        refine ⟨(of_decide_eq_true hchk.1).trans_le (popcount_le_card_of_bitSubN hnd6 hp6 ha6), ?_⟩
        intro pm hpm hpmS
        have hlt2 : b5 < popcount 13 (acc5 ||| pm) := of_decide_eq_true (hchk.2 pm hpm)
        exact absurd (hlt2.trans_le (popcount_le_card_of_bitSubN hnd5 hp5 (bitSubN_or ha5 hpmS))) (by omega)
    | succ k => simp at hk
  | cons p ps ih =>
    intro k acc5 acc6 ha5 ha6 hk hchk
    simp only [List.map_cons] at hchk
    unfold allCombsCheck56 at hchk
    split_ifs at hchk with hlt
    · exact absurd (hlt.trans_le (popcount_le_card_of_bitSubN hnd5 hp5 ha5)) (by omega)
    · cases k with
      | zero =>
        rw [Bool.and_eq_true, List.all_eq_true] at hchk
        refine ⟨(of_decide_eq_true hchk.1).trans_le (popcount_le_card_of_bitSubN hnd6 hp6 ha6), ?_⟩
        intro pm hpm hpmS
        have hlt2 : b5 < popcount 13 (acc5 ||| pm) := of_decide_eq_true (hchk.2 pm hpm)
        exact absurd (hlt2.trans_le (popcount_le_card_of_bitSubN hnd5 hp5 (bitSubN_or ha5 hpmS))) (by omega)
      | succ k =>
        rw [Bool.and_eq_true] at hchk
        have hsub' : ∀ q ∈ ps, unpackExp q.1 ∈ D → bitSubN L5 q.2.1 S5 ∧ bitSubN L6 q.2.2 S6 :=
          fun q hq => hsub q (List.mem_cons_of_mem p hq)
        by_cases hpD : unpackExp p.1 ∈ D
        · have hk' : k ≤ (ps.filter fun q => decide (unpackExp q.1 ∈ D)).length := by
            simp [hpD] at hk; omega
          have hp := hsub p List.mem_cons_self hpD
          exact ih hsub' k (acc5 ||| p.2.1) (acc6 ||| p.2.2)
            (bitSubN_or ha5 hp.1) (bitSubN_or ha6 hp.2) hk' hchk.1
        · have hk' : k + 1 ≤ (ps.filter fun q => decide (unpackExp q.1 ∈ D)).length := by
            simpa [hpD] using hk
          exact ih hsub' (k + 1) acc5 acc6 ha5 ha6 hk' hchk.2

private def checkB2CPrime (t : Fin 5) : Bool :=
  let L5 := layerPack t 2
  let L6 := layerPack t 3
  allCombsCheck56 (quinticBudget t) ((![22, 19, 18, 19, 18] : Fin 5 → ℕ) t) (masks4Of6N L5)
    ((![3, 2, 1, 2, 1] : Fin 5 → ℕ) t) (maskU4N L5)
    (maskU5N L6 ||| mask6OfShU4AndB2N L5 L6)
    ((nbPack t).map fun u => (shadow5MaskN L5 u, shadow6MaskN t L6 u))

private theorem checkB2CPrime_eq (t : Fin 5) :
    checkB2CPrime t = allCombsCheck56 (quinticBudget t) ((![22, 19, 18, 19, 18] : Fin 5 → ℕ) t)
      (masks4Of6N (layerPack t 2)) ((![3, 2, 1, 2, 1] : Fin 5 → ℕ) t) (maskU4N (layerPack t 2))
      (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3))
      ((nbPack t).map fun u => (shadow5MaskN (layerPack t 2) u, shadow6MaskN t (layerPack t 3) u)) := rfl

set_option maxHeartbeats 4000000 in
private theorem b2_cprime_cert (t : Fin 5) : checkB2CPrime t = true := by
  fin_cases t <;> decide +kernel

private theorem weighted_B2_and_C_prime (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    ![2, 0, 0, 0, 1, 1, 1] ∉ deletions t (initialExponents_t t S) 2 ∧
    (primeQuintics.filter fun m => m ∈ deletions t (initialExponents_t t S) 2).card ≤ 3 := by
  classical
  have hM4 := weighted_quartic_dimension_eq_24 t S hrows h5
  obtain ⟨hM5, hb5, hM6, _⟩ := quintic_dimensions S h5
  have hL := initialExponents_t_upperClosed t S
  have hU4 : ∀ u ∈ U 0, u ∈ initialExponents_t t S :=
    U_subset_initialExponents_t t S hrows 0 (quartic_sup_Q_eq_apolar S hM4)
  have hU5 : ∀ u ∈ U 1, u ∈ initialExponents_t t S :=
    U_subset_initialExponents_t t S hrows 1
      (extracted_sup_Q_eq_apolar S 5 (by decide)
        (by norm_num [catalecticantRankEsymm, Nat.choose]; omega))
  have hu4_unpack : ∀ n ∈ u4PackList, unpackExp n ∈ U 0 ∧ packExp (unpackExp n) = n := by
    decide +kernel
  have hu5_unpack : ∀ n ∈ u5PackList, unpackExp n ∈ U 1 ∧ packExp (unpackExp n) = n := by
    decide +kernel
  have hdel4 := weighted_deletion_balance t S hrows 1
  have hdel5 := weighted_deletion_balance t S hrows 2
  have hdel6 := weighted_deletion_balance t S hrows 3
  change (N t 1).card - (deletions t (initialExponents_t t S) 1).card = moduleDimension S 4 at hdel4
  change (N t 2).card - (deletions t (initialExponents_t t S) 2).card = moduleDimension S 5 at hdel5
  change (N t 3).card - (deletions t (initialExponents_t t S) 3).card = moduleDimension S 6 at hdel6
  have hcap4 := quartic_capacities t
  have hcap5 := quintic_capacities t
  have hcap6 := sextic_capacities t
  have hcard4 : (deletions t (initialExponents_t t S) 1).card = (![3, 2, 1, 2, 1] : Fin 5 → ℕ) t := by
    have : (![3, 2, 1, 2, 1] : Fin 5 → ℕ) t = (![27, 26, 25, 26, 25] : Fin 5 → ℕ) t - 24 := by
      fin_cases t <;> decide
    omega
  have hcard5 : (deletions t (initialExponents_t t S) 2).card = quinticBudget t := by
    have : quinticBudget t = (![49, 47, 46, 47, 46] : Fin 5 → ℕ) t - 38 := by
      fin_cases t <;> decide
    omega
  have hcard6 : (deletions t (initialExponents_t t S) 3).card = (![22, 19, 18, 19, 18] : Fin 5 → ℕ) t := by
    have : (![22, 19, 18, 19, 18] : Fin 5 → ℕ) t = (![66, 63, 62, 63, 62] : Fin 5 → ℕ) t - 44 := by
      fin_cases t <;> decide
    omega
  let D4 := deletions t (initialExponents_t t S) 1
  let D5 := deletions t (initialExponents_t t S) 2
  let D6 := deletions t (initialExponents_t t S) 3
  have hDsub : D4 ⊆ (nbPack t).toFinset.image unpackExp := by
    intro m hm
    obtain ⟨hmN, hmL⟩ := (mem_deletions _ _ _ _).mp hm
    have hlt : ∀ i, m i < 8 := fun i => by
      have : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
      have := total_of_mem_N t 1 m hmN; omega
    have hnb : ¬ Binary m := fun hbin =>
      weighted_binary_saturation_exclusion t S hrows m hbin (total_of_mem_N t 1 m hmN) hmL
    refine mem_image.mpr ⟨packExp m, ?_, unpack_pack m hlt⟩
    rw [List.mem_toFinset, nbPack, List.mem_filter, Bool.not_eq_true']
    refine ⟨(mem_layerPack_iff t 1 (by decide) _).mpr ⟨m, hmN, rfl⟩, ?_⟩
    cases h : isBinaryPack (packExp m)
    · rfl
    · exact (hnb ((isBinaryPack_iff m hlt).mp h)).elim
  have htimes_unpack {u v : ℕ} {j : Fin 7} (hu : packExp (unpackExp u) = u)
      (hdeg : total (unpackExp u) ≤ 6) (heq : u + pow8 j = v) :
      times (unpackExp u) j = unpackExp v := by
    have hlt : ∀ i, times (unpackExp u) j i < 8 := fun i => by
      have h1 : times (unpackExp u) j i ≤ total (times (unpackExp u) j) :=
        single_le_sum (fun l _ => Nat.zero_le _) (mem_univ i)
      have htot : total (times (unpackExp u) j) = total (unpackExp u) + 1 := by
        rw [times_eq_add, total_add, total_singleton]
      omega
    rw [← unpack_pack _ hlt, pack_times, hu, heq]
  let pairs := (nbPack t).map fun u => (u, (shadow5MaskN (layerPack t 2) u, shadow6MaskN t (layerPack t 3) u))
  have hflt : (pairs.filter fun p => decide (unpackExp p.1 ∈ D4)).length = D4.card := by
    have h1 : (pairs.filter fun p => decide (unpackExp p.1 ∈ D4)).length =
        ((nbPack t).filter fun u => decide (unpackExp u ∈ D4)).length :=
      filter_map_fst (nbPack t)
        (fun u => (shadow5MaskN (layerPack t 2) u, shadow6MaskN t (layerPack t 3) u))
        (fun u => decide (unpackExp u ∈ D4))
    rw [h1, ← List.toFinset_card_of_nodup ((nbPack_nodup t).filter _)]
    have hinj : Set.InjOn unpackExp (((nbPack t).filter fun u => decide (unpackExp u ∈ D4)).toFinset) := by
      intro a ha b hb heq
      have hpa := (layerPack_unpack_mem t 1 (by decide) a (List.mem_filter.mp (List.mem_filter.mp (List.mem_toFinset.mp ha)).1).1).2
      have hpb := (layerPack_unpack_mem t 1 (by decide) b (List.mem_filter.mp (List.mem_filter.mp (List.mem_toFinset.mp hb)).1).1).2
      rw [← hpa, ← hpb, heq]
    rw [← card_image_of_injOn hinj]
    congr 1; ext m; simp only [mem_image, List.mem_toFinset, List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro ⟨u, ⟨_, huD⟩, rfl⟩; exact huD
    · intro hmD; obtain ⟨u, hu, rfl⟩ := mem_image.mp (hDsub hmD)
      exact ⟨u, ⟨List.mem_toFinset.mp hu, hmD⟩, rfl⟩
  have hpair_sub (S6 : Finset Exponent) (hD6sub : D6 ⊆ S6) :
      ∀ p ∈ pairs, unpackExp p.1 ∈ D4 →
        bitSubN (layerPack t 2) p.2.1 D5 ∧ bitSubN (layerPack t 3) p.2.2 S6 := by
    intro p hp hpD
    obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hp
    dsimp only at hpD ⊢
    have hu_mem := layerPack_unpack_mem t 1 (by decide) u (List.mem_filter.mp hu).1
    have hu_deg : total (unpackExp u) = 4 := total_of_mem_N t 1 _ hu_mem.1
    have huL : unpackExp u ∈ initialExponents_t t S := ((mem_deletions _ _ _ _).mp hpD).2
    constructor
    · unfold shadow5MaskN
      exact bitSubN_listMaskN (layerPack t 2) _ _ fun v hv hP => by
        obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP
        have hveq := htimes_unpack hu_mem.2 (by omega) (of_decide_eq_true hj)
        exact (mem_deletions _ _ _ _).mpr ⟨(layerPack_unpack_mem t 2 (by decide) v hv).1,
          hveq ▸ hL huL (fun k => by simp [times])⟩
    · unfold shadow6MaskN; dsimp only
      exact bitSubN_listMaskN (layerPack t 3) _ _ fun v hv hP => by
        obtain ⟨w, hw, hP2⟩ := List.any_eq_true.mp hP
        obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP2
        obtain ⟨hw1, _⟩ := List.mem_filter.mp hw
        obtain ⟨i, _, rfl⟩ := List.mem_map.mp hw1
        have hw_eq := htimes_unpack hu_mem.2 (by omega) (rfl : u + pow8 i = u + pow8 i)
        have hw_pack : packExp (unpackExp (u + pow8 i)) = u + pow8 i := by
          rw [← hw_eq, pack_times, hu_mem.2]
        have hw_deg : total (unpackExp (u + pow8 i)) = 5 := by
          rw [← hw_eq, times_eq_add, total_add, total_singleton, hu_deg]
        have hv_eq := htimes_unpack hw_pack (by omega) (of_decide_eq_true hj)
        have hvL : unpackExp v ∈ initialExponents_t t S := by
          rw [← hv_eq, ← hw_eq]
          have hwL : times (unpackExp u) i ∈ initialExponents_t t S :=
            hL huL (fun k => by simp [times])
          exact hL hwL (fun k => by simp [times])
        exact hD6sub ((mem_deletions _ _ _ _).mpr ⟨(layerPack_unpack_mem t 3 (by decide) v hv).1, hvL⟩)
  have hmaskU4 : bitSubN (layerPack t 2) (maskU4N (layerPack t 2)) D5 := by
    unfold maskU4N
    exact bitSubN_listMaskN (layerPack t 2) _ _ fun v hv hP => by
      obtain ⟨u, hu, hP2⟩ := List.any_eq_true.mp hP
      obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP2
      have h1 := hu4_unpack u hu
      have hdeg : total (unpackExp u) = 4 := by
        have : ∀ m ∈ U 0, total m = 4 := by decide +kernel
        exact this _ h1.1
      have hv_eq := htimes_unpack h1.2 (by omega) (of_decide_eq_true hj)
      exact (mem_deletions _ _ _ _).mpr ⟨(layerPack_unpack_mem t 2 (by decide) v hv).1,
        hv_eq ▸ hL (hU4 _ h1.1) (fun k => by simp [times])⟩
  have hmaskU5 : bitSubN (layerPack t 3) (maskU5N (layerPack t 3)) D6 := by
    unfold maskU5N
    exact bitSubN_listMaskN (layerPack t 3) _ _ fun v hv hP => by
      obtain ⟨u, hu, hP2⟩ := List.any_eq_true.mp hP
      obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP2
      have h1 := hu5_unpack u hu
      have hdeg : total (unpackExp u) = 5 := by
        have : ∀ m ∈ U 1, total m = 5 := by decide +kernel
        exact this _ h1.1
      have hv_eq := htimes_unpack h1.2 (by omega) (of_decide_eq_true hj)
      exact (mem_deletions _ _ _ _).mpr ⟨(layerPack_unpack_mem t 3 (by decide) v hv).1,
        hv_eq ▸ hL (hU5 _ h1.1) (fun k => by simp [times])⟩
  have hchk : allCombsCheck56 (quinticBudget t) ((![22, 19, 18, 19, 18] : Fin 5 → ℕ) t)
      (masks4Of6N (layerPack t 2)) ((![3, 2, 1, 2, 1] : Fin 5 → ℕ) t) (maskU4N (layerPack t 2))
      (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3))
      (pairs.map Prod.snd) = true := by
    rw [map_snd_pair (nbPack t)
      (fun u => (shadow5MaskN (layerPack t 2) u, shadow6MaskN t (layerPack t 3) u)),
      ← checkB2CPrime_eq]
    exact b2_cprime_cert t
  constructor
  · intro hb2
    have hmask6 : bitSubN (layerPack t 3)
        (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3)) D6 := by
      apply bitSubN_or hmaskU5
      unfold mask6OfShU4AndB2N; dsimp only
      exact bitSubN_listMaskN (layerPack t 3) _ _ fun v hv hP => by
        obtain ⟨w, hw, hP2⟩ := List.any_eq_true.mp hP
        obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hP2
        have hw_info : unpackExp w ∈ initialExponents_t t S ∧ packExp (unpackExp w) = w ∧
            total (unpackExp w) = 5 := by
          rcases List.mem_cons.mp hw with rfl | hw'
          · have huw : unpackExp (packExp ![2, 0, 0, 0, 1, 1, 1]) = ![2, 0, 0, 0, 1, 1, 1] := by decide
            rw [huw]; exact ⟨((mem_deletions _ _ _ _).mp hb2).2, rfl, by decide⟩
          · obtain ⟨hw5, hwP⟩ := List.mem_filter.mp hw'
            obtain ⟨u, hu, hP3⟩ := List.any_eq_true.mp hwP
            obtain ⟨i, _, hi⟩ := List.any_eq_true.mp hP3
            have h1 := hu4_unpack u hu
            have hdeg : total (unpackExp u) = 4 := by
              have : ∀ m ∈ U 0, total m = 4 := by decide +kernel
              exact this _ h1.1
            have hw_eq := htimes_unpack h1.2 (by omega) (of_decide_eq_true hi)
            have hw_mem := layerPack_unpack_mem t 2 (by decide) w hw5
            exact ⟨hw_eq ▸ hL (hU4 _ h1.1) (fun k => by simp [times]), hw_mem.2,
              total_of_mem_N t 2 _ hw_mem.1⟩
        have hv_eq := htimes_unpack hw_info.2.1 (by omega) (of_decide_eq_true hj)
        exact (mem_deletions _ _ _ _).mpr ⟨(layerPack_unpack_mem t 3 (by decide) v hv).1,
          hv_eq ▸ hL hw_info.1 (fun k => by simp [times])⟩
    have hres := allCombsCheck56_sound (layerPack_nodup t 2) (layerPack_nodup t 3)
      (fun n hn => (layerPack_unpack_mem t 2 (by decide) n hn).2)
      (fun n hn => (layerPack_unpack_mem t 3 (by decide) n hn).2)
      hcard5.le pairs (hpair_sub D6 Subset.rfl)
      ((![3, 2, 1, 2, 1] : Fin 5 → ℕ) t) (maskU4N (layerPack t 2))
      (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3))
      hmaskU4 hmask6 (by rw [hflt]; exact hcard4.ge) hchk
    have hres1 : (![22, 19, 18, 19, 18] : Fin 5 → ℕ) t < D6.card := hres.1
    change D6.card = (![22, 19, 18, 19, 18] : Fin 5 → ℕ) t at hcard6
    omega
  · by_contra hgt
    push Not at hgt
    let P := primeQuintics.filter fun m => m ∈ D5
    have hPcard : 4 ≤ P.card := by change 3 < P.card at hgt; omega
    obtain ⟨Q4, hQ4sub, hQ4card⟩ := exists_subset_card_eq hPcard
    have hcompl_card : (primeQuintics \ Q4).card = 2 := by
      have hp6 : primeQuintics.card = 6 := by decide +kernel
      rw [card_sdiff_of_subset (hQ4sub.trans (filter_subset _ _)), hp6, hQ4card]
    obtain ⟨x, y, hxy, hpair⟩ := card_eq_two.mp hcompl_card
    have hidx (z : Exponent) (hz : z ∈ primeQuintics) : ∃ i : Fin 6, primeQuinticList[i.val] = z := by
      rw [← primeQuinticList_exact, List.mem_toFinset] at hz
      obtain ⟨i, hi, hget⟩ := List.mem_iff_getElem.mp hz
      exact ⟨⟨i, hi⟩, hget⟩
    have hxP : x ∈ primeQuintics :=
      (mem_sdiff.mp (hpair.symm ▸ (by simp : x ∈ ({x, y} : Finset Exponent)))).1
    have hyP : y ∈ primeQuintics :=
      (mem_sdiff.mp (hpair.symm ▸ (by simp : y ∈ ({x, y} : Finset Exponent)))).1
    obtain ⟨i, hi⟩ := hidx x hxP
    obtain ⟨j, hj⟩ := hidx y hyP
    have hij : i ≠ j := fun h => hxy (hi.symm.trans (h ▸ hj))
    let a : Fin 6 := if i < j then i else j
    let b : Fin 6 := if i < j then j else i
    have hab : a.val < b.val := by
      dsimp [a, b]; rcases lt_or_gt_of_ne hij with h | h
      · simp [h]
      · simp [h, not_lt.mpr h.le]
    let ms := (primeQuinticList.map packExp).map fun u => listMaskN (layerPack t 2) (fun v => decide (v = u))
    let rest := (List.finRange 6).filter fun k => k ≠ a && k ≠ b
    let pm := rest.foldl (fun acc k => acc ||| ms[k.val]?.getD 0) 0
    have hpm_mem : pm ∈ masks4Of6N (layerPack t 2) := by
      simp only [masks4Of6N, List.mem_flatMap, List.mem_finRange, true_and]
      exact ⟨a, b, by simp [hab, pm, rest, ms]⟩
    have hpm_sub : bitSubN (layerPack t 2) pm D5 := by
      suffices ∀ (ks : List (Fin 6)) (acc : ℕ),
          (∀ k ∈ ks, k ≠ a ∧ k ≠ b) → bitSubN (layerPack t 2) acc D5 →
          bitSubN (layerPack t 2) (ks.foldl (fun a k => a ||| ms[k.val]?.getD 0) acc) D5 by
        apply this rest 0 _ (bitSubN_zero _ _)
        intro k hk
        have h := (List.mem_filter.mp hk).2
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h; exact h
      intro ks
      induction ks with
      | nil => intro acc _ hacc; exact hacc
      | cons k ks ih =>
        intro acc hks hacc
        simp only [List.foldl_cons]
        apply ih (acc ||| ms[k.val]?.getD 0) (fun q hq => hks q (List.mem_cons_of_mem k hq))
        apply bitSubN_or hacc
        have hne_ab := hks k List.mem_cons_self
        have hklen : k.val < primeQuinticList.length := k.isLt
        have hk_get : ms[k.val]?.getD 0 =
            listMaskN (layerPack t 2) (fun v => decide (v = packExp primeQuinticList[k.val])) := by
          simp [ms, List.getElem?_eq_getElem hklen]
        rw [hk_get]
        exact bitSubN_listMaskN (layerPack t 2) _ _ fun v _ hP => by
          have hv : v = packExp primeQuinticList[k.val] := of_decide_eq_true hP
          subst v
          have hup_all : ∀ k' : Fin 6,
              unpackExp (packExp primeQuinticList[k'.val]) = primeQuinticList[k'.val] := by
            intro k'; fin_cases k' <;> decide
          rw [hup_all k]
          have hmem_pq : primeQuinticList[k.val] ∈ primeQuintics := by
            rw [← primeQuinticList_exact, List.mem_toFinset]; exact List.getElem_mem _
          have hnot_xy : primeQuinticList[k.val] ∉ ({x, y} : Finset Exponent) := by
            have hnd : primeQuinticList.Nodup := by decide
            have hinj := List.nodup_iff_injective_getElem.mp hnd
            intro hxy'
            rcases mem_insert.mp hxy' with he | he
            · have hki : k = i := Fin.ext (congrArg Fin.val (hinj
                (a₁ := ⟨k.val, k.isLt⟩) (a₂ := ⟨i.val, i.isLt⟩) (he.trans hi.symm)))
              dsimp [a, b] at hne_ab; split_ifs at hne_ab <;>
                first | exact hne_ab.1 hki | exact hne_ab.2 hki
            · have hkj : k = j := Fin.ext (congrArg Fin.val (hinj
                (a₁ := ⟨k.val, k.isLt⟩) (a₂ := ⟨j.val, j.isLt⟩) ((mem_singleton.mp he).trans hj.symm)))
              dsimp [a, b] at hne_ab; split_ifs at hne_ab <;>
                first | exact hne_ab.1 hkj | exact hne_ab.2 hkj
          have hinQ4 : primeQuinticList[k.val] ∈ Q4 := by
            by_contra hn; exact hnot_xy (hpair ▸ mem_sdiff.mpr ⟨hmem_pq, hn⟩)
          exact (mem_filter.mp (hQ4sub hinQ4)).2
    have hmask6_triv : bitSubN (layerPack t 3)
        (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3)) (N t 3) :=
      bitSubN_or
        (by unfold maskU5N
            exact bitSubN_listMaskN (layerPack t 3) _ _ fun v hv _ =>
              (layerPack_unpack_mem t 3 (by decide) v hv).1)
        (by unfold mask6OfShU4AndB2N; dsimp only
            exact bitSubN_listMaskN (layerPack t 3) _ _ fun v hv _ =>
              (layerPack_unpack_mem t 3 (by decide) v hv).1)
    have hres := allCombsCheck56_sound (layerPack_nodup t 2) (layerPack_nodup t 3)
      (fun n hn => (layerPack_unpack_mem t 2 (by decide) n hn).2)
      (fun n hn => (layerPack_unpack_mem t 3 (by decide) n hn).2)
      hcard5.le pairs (hpair_sub (N t 3) fun _ hm => ((mem_deletions _ _ _ _).mp hm).1)
      ((![3, 2, 1, 2, 1] : Fin 5 → ℕ) t) (maskU4N (layerPack t 2))
      (maskU5N (layerPack t 3) ||| mask6OfShU4AndB2N (layerPack t 2) (layerPack t 3)) hmaskU4
      hmask6_triv (by rw [hflt]; exact hcard4.ge) hchk
    exact hres.2 pm hpm_mem hpm_sub

public theorem weighted_B2 (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    ![2, 0, 0, 0, 1, 1, 1] ∉ deletions t (initialExponents_t t S) 2 :=
  (weighted_B2_and_C_prime t S hrows h5).1

public theorem weighted_C_prime (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    (primeQuintics.filter fun m => m ∈ deletions t (initialExponents_t t S) 2).card ≤ 3 :=
  (weighted_B2_and_C_prime t S hrows h5).2

end QuarticForcingAndCounts

/-! ## 4. Filtered syzygy exclusions (W44 Thm 6.1, Prop. 6.2, Thm 6.4) -/
section SyzygyExclusion

private def zVar (j : Fin 4) : Fin 7 := ⟨j.val + 3, by omega⟩

private def topQuarticExp : Fin 6 → OrderedExp 7 4 :=
  ![⟨![2,0,0,1,1,0,0], by decide⟩, ⟨![2,0,0,1,0,1,0], by decide⟩,
    ⟨![2,0,0,1,0,0,1], by decide⟩, ⟨![2,0,0,0,1,1,0], by decide⟩,
    ⟨![2,0,0,0,1,0,1], by decide⟩, ⟨![2,0,0,0,0,1,1], by decide⟩]

private def primeQuarticExp : Fin 4 → OrderedExp 7 4 :=
  ![⟨![2,0,1,1,0,0,0], by decide⟩, ⟨![2,0,1,0,1,0,0], by decide⟩,
    ⟨![2,0,1,0,0,1,0], by decide⟩, ⟨![2,0,1,0,0,0,1], by decide⟩]

private def tripleQuinticExp : Fin 4 → OrderedExp 7 5 :=
  ![⟨![2,0,0,1,1,1,0], by decide⟩, ⟨![2,0,0,1,1,0,1], by decide⟩,
    ⟨![2,0,0,1,0,1,1], by decide⟩, ⟨![2,0,0,0,1,1,1], by decide⟩]

private def primeQuinticExp : Fin 6 → OrderedExp 7 5 :=
  ![⟨![2,0,1,1,1,0,0], by decide⟩, ⟨![2,0,1,1,0,1,0], by decide⟩,
    ⟨![2,0,1,1,0,0,1], by decide⟩, ⟨![2,0,1,0,1,1,0], by decide⟩,
    ⟨![2,0,1,0,1,0,1], by decide⟩, ⟨![2,0,1,0,0,1,1], by decide⟩]

private def y0TripleExp : Fin 4 → OrderedExp 7 4 :=
  ![⟨![1,0,0,1,1,1,0], by decide⟩, ⟨![1,0,0,1,1,0,1], by decide⟩,
    ⟨![1,0,0,1,0,1,1], by decide⟩, ⟨![1,0,0,0,1,1,1], by decide⟩]

private def y0y2PairExp : Fin 6 → OrderedExp 7 4 :=
  ![⟨![1,0,1,1,1,0,0], by decide⟩, ⟨![1,0,1,1,0,1,0], by decide⟩,
    ⟨![1,0,1,1,0,0,1], by decide⟩, ⟨![1,0,1,0,1,1,0], by decide⟩,
    ⟨![1,0,1,0,1,0,1], by decide⟩, ⟨![1,0,1,0,0,1,1], by decide⟩]

private theorem topQuarticExp_weight (t : Fin 5) (p : Fin 6) :
    weight t (exponentVector (topQuarticExp p)) = levels t 2 := by
  fin_cases t <;> fin_cases p <;> decide

private theorem primeQuarticExp_weight (t : Fin 5) (j : Fin 4) :
    weight t (exponentVector (primeQuarticExp j)) = levels t 3 := by
  fin_cases t <;> fin_cases j <;> decide

private theorem tripleQuinticExp_weight (t : Fin 5) (T : Fin 4) :
    weight t (exponentVector (tripleQuinticExp T)) = levels t 4 := by
  fin_cases t <;> fin_cases T <;> decide

private theorem primeQuinticExp_weight (t : Fin 5) (p : Fin 6) :
    weight t (exponentVector (primeQuinticExp p)) = levels t 5 := by
  fin_cases t <;> fin_cases p <;> decide

private theorem tripleQuinticExp_mem_N (t : Fin 5) (T : Fin 4) :
    exponentVector (tripleQuinticExp T) ∈ N t 2 := by
  rw [mem_N_iff]; fin_cases t <;> fin_cases T <;> decide

private theorem primeQuinticExp_mem_N (t : Fin 5) (p : Fin 6) :
    exponentVector (primeQuinticExp p) ∈ N t 2 := by
  rw [mem_N_iff]; fin_cases t <;> fin_cases p <;> decide

private theorem tripleQuinticExp_injective : Function.Injective tripleQuinticExp := by
  intro a b h; fin_cases a <;> fin_cases b <;>
    first | rfl | exact absurd (congrArg exponentVector h) (by decide)

private theorem primeQuinticExp_injective : Function.Injective primeQuinticExp := by
  intro a b h; fin_cases a <;> fin_cases b <;>
    first | rfl | exact absurd (congrArg exponentVector h) (by decide)

private theorem y0TripleExp_injective : Function.Injective y0TripleExp := by
  intro a b h; fin_cases a <;> fin_cases b <;>
    first | rfl | exact absurd (congrArg exponentVector h) (by decide)

private theorem y0y2PairExp_injective : Function.Injective y0y2PairExp := by
  intro a b h; fin_cases a <;> fin_cases b <;>
    first | rfl | exact absurd (congrArg exponentVector h) (by decide)

private noncomputable def embedV3 (u : Fin 4 → ℂ) : HomogPoly (K := ℂ) 7 5 :=
  ∑ T : Fin 4, u T • Pi.single (tripleQuinticExp T) (1 : ℂ)

private noncomputable def embedKprime (q : Fin 6 → ℂ) : HomogPoly (K := ℂ) 7 5 :=
  ∑ p : Fin 6, q p • Pi.single (primeQuinticExp p) (1 : ℂ)

private noncomputable def embedY0Triple (u : Fin 4 → ℂ) : HomogPoly (K := ℂ) 7 4 :=
  ∑ T : Fin 4, u T • Pi.single (y0TripleExp T) (1 : ℂ)

private noncomputable def embedY0Y2Pair (q : Fin 6 → ℂ) : HomogPoly (K := ℂ) 7 4 :=
  ∑ p : Fin 6, q p • Pi.single (y0y2PairExp p) (1 : ℂ)

private def IsTopWeight (t : Fin 5) (S : SaturatedTheoremKData 7 45) (d w : ℕ)
    (f : HomogPoly (K := ℂ) 7 d) : Prop :=
  ∃ p ∈ S.fullI d, (∀ a, w < weight t (exponentVector a) → p a = 0) ∧
    (∀ a, weight t (exponentVector a) = w → p a = f a)

private theorem inC_isTopWeight_Q (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) {d : ℕ} (hd : 4 ≤ d) (a : OrderedExp 7 d)
    (ha : InC t (exponentVector a)) :
    ∃ p ∈ S.fullI d ⊓ Q (K := ℂ) 7 d,
      (∀ b, weight t (exponentVector a) < weight t (exponentVector b) → p b = 0) ∧
      (∀ b, weight t (exponentVector b) = weight t (exponentVector a) →
        p b = (Pi.single a (1 : ℂ) : HomogPoly (K := ℂ) 7 d) b) := by
  classical
  obtain ⟨τ, hzero, hrow⟩ := restricted_row_data t S hrows d hd
  let v : Exponent → HomogPoly (K := ℂ) 7 d := fun m =>
    if h : total m = d ∧ (∃ i, 2 ≤ m i) then
      Pi.single ⟨fun i => ⟨m i, by
        have hi : m i ≤ total m := single_le_sum (fun j _ => Nat.zero_le _) (mem_univ i)
        omega⟩, h.1⟩ (1 : ℂ)
    else 0
  have hns_a : ∃ i, 2 ≤ exponentVector a i := by
    obtain ⟨c, _, hdiv⟩ := ha
    exact ⟨c.1, (show 2 ≤ w44Exponent c c.1 by simp [w44Exponent]).trans (hdiv c.1)⟩
  have hlow := leading_relation_lowers t v (S.fullI d ⊓ Q (K := ℂ) 7 d) τ hzero hrow
    (exponentVector a) ha (by change 4 ≤ degree (exponentVector a); rw [exponentVector_degree]; exact hd)
  have hva : v (exponentVector a) = Pi.single a (1 : ℂ) := by
    dsimp only [v]; rw [dite_eq_left ⟨exponentVector_degree a, hns_a⟩]
    congr 1
  rw [hva] at hlow
  obtain ⟨p, hp, r, hr, hsum⟩ := Submodule.mem_sup.mp hlow
  have hr_zero : ∀ b, weight t (exponentVector a) ≤ weight t (exponentVector b) → r b = 0 := by
    have hmem : r ∈ coordinateSpace (K := ℂ) (univ.filter fun b : OrderedExp 7 d =>
        weight t (exponentVector b) < weight t (exponentVector a)) := by
      revert hr
      apply Submodule.span_le.mpr
      rintro _ ⟨u, hu, rfl⟩
      by_cases hcond : total u = d ∧ (∃ i, 2 ≤ u i)
      · dsimp only [v]; rw [dite_eq_left hcond]
        exact single_mem_coord _ _ (mem_filter.mpr ⟨mem_univ _, hu⟩)
      · dsimp only [v]; rw [dite_eq_right hcond]; exact Submodule.zero_mem _
    intro b hb
    exact hmem b (by simp only [mem_filter, mem_univ, true_and, not_lt]; exact hb)
  refine ⟨p, hp, ?_, ?_⟩
  · intro b hb
    have h1 := congrFun hsum b
    have hne : b ≠ a := fun h => by subst h; omega
    simp only [Pi.add_apply, Pi.single_apply, hne, ite_false, hr_zero b hb.le, add_zero] at h1
    exact h1
  · intro b hb
    have h1 := congrFun hsum b
    simp only [Pi.add_apply, hr_zero b hb.symm.le, add_zero] at h1
    exact h1

private theorem strip_inC_topWeight (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) {d w : ℕ} (hd : 4 ≤ d)
    (p : HomogPoly (K := ℂ) 7 d) (hp : p ∈ S.fullI d)
    (hle : ∀ a, w < weight t (exponentVector a) → p a = 0) :
    ∃ p' ∈ S.fullI d, (p ∈ Q (K := ℂ) 7 d → p' ∈ Q (K := ℂ) 7 d) ∧
      (∀ a, w < weight t (exponentVector a) → p' a = 0) ∧
      (∀ a, weight t (exponentVector a) = w →
        p' a = if InC t (exponentVector a) then 0 else p a) := by
  classical
  let Cw := univ.filter fun a : OrderedExp 7 d =>
    weight t (exponentVector a) = w ∧ InC t (exponentVector a)
  choose g hgIQ hgle hgeq using fun (a : OrderedExp 7 d) (ha : a ∈ Cw) =>
    inC_isTopWeight_Q t S hrows hd a (mem_filter.mp ha).2.2
  let corr : HomogPoly (K := ℂ) 7 d := ∑ a : Cw, p a.1 • g a.1 a.2
  have hcorrI : corr ∈ S.fullI d :=
    Submodule.sum_mem _ fun a _ => (S.fullI d).smul_mem _ (hgIQ a.1 a.2).1
  have hcorrQ : corr ∈ Q (K := ℂ) 7 d :=
    Submodule.sum_mem _ fun a _ => (Q (K := ℂ) 7 d).smul_mem _ (hgIQ a.1 a.2).2
  refine ⟨p - corr, (S.fullI d).sub_mem hp hcorrI,
    fun hpQ => (Q (K := ℂ) 7 d).sub_mem hpQ hcorrQ, ?_, ?_⟩
  · intro b hb
    have hc : corr b = 0 := by
      dsimp only [corr]; rw [Finset.sum_apply]
      exact sum_eq_zero fun a _ => by
        rw [Pi.smul_apply, smul_eq_mul, hgle a.1 a.2 b (by rw [(mem_filter.mp a.2).2.1]; exact hb),
          mul_zero]
    simp [hle b hb, hc]
  · intro b hb
    have hc : corr b = if InC t (exponentVector b) then p b else 0 := by
      dsimp only [corr]; rw [Finset.sum_apply]
      have hterm (a : Cw) : (p a.1 • g a.1 a.2) b = if a.1 = b then p b else 0 := by
        rw [Pi.smul_apply, smul_eq_mul, hgeq a.1 a.2 b (hb.trans (mem_filter.mp a.2).2.1.symm),
          Pi.single_apply]
        by_cases h : a.1 = b
        · subst h; simp
        · simp [h, Ne.symm h]
      simp_rw [hterm]
      by_cases hbc : InC t (exponentVector b)
      · have hbm : b ∈ Cw := mem_filter.mpr ⟨mem_univ _, hb, hbc⟩
        rw [ite_eq_left hbc, sum_eq_single ⟨b, hbm⟩]
        · simp
        · intro a _ hne; simp [Subtype.ext_iff.not.mp hne]
        · simp
      · rw [ite_eq_right hbc]
        exact sum_eq_zero fun a _ => by
          have hne : a.1 ≠ b := fun h => hbc (h ▸ (mem_filter.mp a.2).2.2)
          simp [hne]
    simp only [Pi.sub_apply, hc]
    split_ifs <;> ring

private theorem isTopWeight_strip_inC (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) {d w : ℕ} (hd : 4 ≤ d)
    (p : HomogPoly (K := ℂ) 7 d) (hp : p ∈ S.fullI d)
    (hle : ∀ a, w < weight t (exponentVector a) → p a = 0)
    (f : HomogPoly (K := ℂ) 7 d)
    (hagree : ∀ a, weight t (exponentVector a) = w → ¬ InC t (exponentVector a) → p a = f a)
    (hfinC : ∀ a, weight t (exponentVector a) = w → InC t (exponentVector a) → f a = 0) :
    IsTopWeight t S d w f := by
  obtain ⟨p', hp', _, hle', heq'⟩ := strip_inC_topWeight t S hrows hd p hp hle
  refine ⟨p', hp', hle', fun a ha => ?_⟩
  rw [heq' a ha]; split_ifs with hc
  · exact (hfinC a ha hc).symm
  · exact hagree a ha hc

private theorem exists_quartic_normalForm (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (a : OrderedExp 7 4) (haN : exponentVector a ∈ N t 1)
    (haL : exponentVector a ∈ initialExponents_t t S) :
    ∃ K ∈ S.fullI 4 ⊓ Q (K := ℂ) 7 4,
      (∀ b, K b ≠ 0 → exponentVector b ∈ N t 1) ∧
      (∀ b, weight t (exponentVector a) < weight t (exponentVector b) → K b = 0) ∧
      K a ≠ 0 := by
  classical
  have haQ : a ∈ weightedLeading t 4 (S.fullI 4 ⊓ Q (K := ℂ) 7 4) := by
    have h1 : exponentVector a ∈ deletions t (initialExponents_t t S) 1 :=
      (mem_deletions _ _ _ _).mpr ⟨haN, haL⟩
    rw [weighted_deletions_eq_Q] at h1
    exact (mem_initialQExponents_t t S a).mp ((mem_deletions _ _ _ _).mp h1).2
  have hsource : ∃ p ∈ S.fullI 4 ⊓ Q (K := ℂ) 7 4, p a ≠ 0 ∧
      ∀ b, (ord_t t 4).lt a b → p b = 0 := by
    let _ := ord_t t 4; exact (mem_leadingIndices _ a).mp haQ
  obtain ⟨p, hp, hpa, hmax⟩ := hsource
  have hle : ∀ b, weight t (exponentVector a) < weight t (exponentVector b) → p b = 0 :=
    fun b hb => hmax b ((ord_t_lt_iff t a b).mpr (Or.inl hb))
  obtain ⟨q1, hq1I, hq1Q', hq1le, hq1eq⟩ :=
    strip_inC_topWeight t S hrows (by decide : 4 ≤ 4) p hp.1 hle
  have hq1Q : q1 ∈ Q (K := ℂ) 7 4 := hq1Q' hp.2
  suffices ∀ (W : ℕ) (r : HomogPoly (K := ℂ) 7 4), r ∈ S.fullI 4 ⊓ Q (K := ℂ) 7 4 →
      (∀ b, weight t (exponentVector a) < weight t (exponentVector b) → r b = 0) →
      (∀ b, W < weight t (exponentVector b) → r b ≠ 0 → ¬ InC t (exponentVector b)) →
      ∃ K ∈ S.fullI 4 ⊓ Q (K := ℂ) 7 4,
        (∀ b, K b ≠ 0 → exponentVector b ∈ N t 1) ∧
        (∀ b, weight t (exponentVector a) < weight t (exponentVector b) → K b = 0) ∧
        (∀ b, W < weight t (exponentVector b) → K b = r b) by
    rcases hM : weight t (exponentVector a) with _ | M'
    · refine ⟨q1, ⟨hq1I, hq1Q⟩, ?_, fun b hb => hq1le b (hM.symm ▸ hb), ?_⟩
      · intro b hb
        have hns : ∃ i, 2 ≤ exponentVector b i := by
          by_contra h; exact hb (hq1Q b (by simp [Q_monoms, (exponentVector_inQ b).not.mp h]))
        have hw0 : weight t (exponentVector b) = 0 := by
          by_contra hne; exact hb (hq1le b (by rw [hM]; exact Nat.pos_of_ne_zero hne))
        have hnc : ¬ InC t (exponentVector b) := by
          intro hc; have := hq1eq b (hw0.trans hM.symm); rw [ite_eq_left hc] at this; exact hb this
        exact (mem_N_iff t 1 _).mpr ⟨exponentVector_degree b, hns, hnc⟩
      · rw [hq1eq a rfl, ite_eq_right ((mem_N_iff t 1 _).mp haN).2.2]; exact hpa
    · obtain ⟨K, hKI, hKN, hKle, hKgt⟩ := this M' q1 ⟨hq1I, hq1Q⟩ hq1le (by
        intro b hb hne hc
        by_cases hgt : weight t (exponentVector a) < weight t (exponentVector b)
        · exact hne (hq1le b hgt)
        · have heq : weight t (exponentVector b) = weight t (exponentVector a) := by omega
          have := hq1eq b heq; rw [ite_eq_left hc] at this; exact hne this)
      refine ⟨K, hKI, hKN, fun b hb => hKle b (hM.symm ▸ hb), ?_⟩
      rw [hKgt a (by omega), hq1eq a rfl, ite_eq_right ((mem_N_iff t 1 _).mp haN).2.2]
      exact hpa
  intro W
  induction W with
  | zero =>
    intro r hr hrle hnc
    refine ⟨r, hr, ?_, hrle, fun _ _ => rfl⟩
    intro b hb
    have hpos : 0 < weight t (exponentVector b) := by
      have hsum : total (exponentVector b) = 4 := exponentVector_degree b
      obtain ⟨i, hi⟩ := exists_positive_coordinate (exponentVector b) (by omega)
      have hwi : 0 < w44Weights t i := by fin_cases t <;> fin_cases i <;> decide
      have hle1 : exponentVector b i * w44Weights t i ≤ weight t (exponentVector b) :=
        single_le_sum (f := fun j => exponentVector b j * w44Weights t j)
          (fun j _ => Nat.zero_le _) (mem_univ i)
      have hprod : 0 < exponentVector b i * w44Weights t i := Nat.mul_pos hi hwi
      omega
    have hns : ∃ i, 2 ≤ exponentVector b i := by
      by_contra h; exact hb (hr.2 b (by simp [Q_monoms, (exponentVector_inQ b).not.mp h]))
    exact (mem_N_iff t 1 _).mpr ⟨exponentVector_degree b, hns, hnc b hpos hb⟩
  | succ W ihW =>
    intro r hr hrle hnc
    let CW := univ.filter fun b : OrderedExp 7 4 =>
      weight t (exponentVector b) = W + 1 ∧ InC t (exponentVector b)
    choose g hgIQ hgle hgeq using fun (b : OrderedExp 7 4) (hb : b ∈ CW) =>
      inC_isTopWeight_Q t S hrows (by decide : 4 ≤ 4) b (mem_filter.mp hb).2.2
    let corr : HomogPoly (K := ℂ) 7 4 := ∑ b : CW, r b.1 • g b.1 b.2
    have hcorr : corr ∈ S.fullI 4 ⊓ Q (K := ℂ) 7 4 :=
      ⟨Submodule.sum_mem _ fun b _ => (S.fullI 4).smul_mem _ (hgIQ b.1 b.2).1,
       Submodule.sum_mem _ fun b _ => (Q (K := ℂ) 7 4).smul_mem _ (hgIQ b.1 b.2).2⟩
    have hcorr_gt : ∀ c, W + 1 < weight t (exponentVector c) → corr c = 0 := by
      intro c hc; dsimp only [corr]; rw [Finset.sum_apply]
      exact sum_eq_zero fun b _ => by
        rw [Pi.smul_apply, smul_eq_mul, hgle b.1 b.2 c (by rw [(mem_filter.mp b.2).2.1]; exact hc),
          mul_zero]
    have hcorr_eq : ∀ c, weight t (exponentVector c) = W + 1 →
        corr c = if InC t (exponentVector c) then r c else 0 := by
      intro c hc; dsimp only [corr]; rw [Finset.sum_apply]
      have hterm (b : CW) : (r b.1 • g b.1 b.2) c = if b.1 = c then r c else 0 := by
        rw [Pi.smul_apply, smul_eq_mul, hgeq b.1 b.2 c (hc.trans (mem_filter.mp b.2).2.1.symm),
          Pi.single_apply]
        by_cases h : b.1 = c
        · subst h; simp
        · simp [h, Ne.symm h]
      simp_rw [hterm]
      by_cases hcc : InC t (exponentVector c)
      · have hcm : c ∈ CW := mem_filter.mpr ⟨mem_univ _, hc, hcc⟩
        rw [ite_eq_left hcc, sum_eq_single ⟨c, hcm⟩]
        · simp
        · intro b _ hne; simp [Subtype.ext_iff.not.mp hne]
        · simp
      · rw [ite_eq_right hcc]
        exact sum_eq_zero fun b _ => by
          have hne : b.1 ≠ c := fun h => hcc (h ▸ (mem_filter.mp b.2).2.2)
          simp [hne]
    obtain ⟨K, hKI, hKN, hKle, hKgt⟩ := ihW (r - corr)
      ((S.fullI 4 ⊓ Q (K := ℂ) 7 4).sub_mem hr hcorr)
      (fun c hc => by
        have h1 := hrle c hc
        by_cases hcw : W + 1 < weight t (exponentVector c)
        · simp [h1, hcorr_gt c hcw]
        · by_cases heq : weight t (exponentVector c) = W + 1
          · rw [Pi.sub_apply, hcorr_eq c heq, h1]; split_ifs <;> simp
          · have hcorr0 : corr = 0 := by
              dsimp only [corr]
              exact sum_eq_zero fun b _ => by
                rw [hrle b.1 (by rw [(mem_filter.mp b.2).2.1]; omega), zero_smul]
            simp [h1, hcorr0])
      (fun c hc hne hcc => by
        by_cases hgt : W + 1 < weight t (exponentVector c)
        · rw [Pi.sub_apply, hcorr_gt c hgt, sub_zero] at hne
          exact hnc c hgt hne hcc
        · have heq : weight t (exponentVector c) = W + 1 := by omega
          rw [Pi.sub_apply, hcorr_eq c heq, ite_eq_left hcc, sub_self] at hne
          exact hne rfl)
    refine ⟨K, hKI, hKN, hKle, fun c hc => ?_⟩
    rw [hKgt c (by omega), Pi.sub_apply, hcorr_gt c hc, sub_zero]

private def V3 (t : Fin 5) (S : SaturatedTheoremKData 7 45) : Submodule ℂ (Fin 4 → ℂ) where
  carrier := {u | IsTopWeight t S 5 (levels t 4) (embedV3 u)}
  zero_mem' := ⟨0, (S.fullI 5).zero_mem, fun _ _ => rfl, fun _ _ => by simp [embedV3]⟩
  add_mem' := by
    rintro u v ⟨p, hp, hple, hpeq⟩ ⟨q, hq, hqle, hqeq⟩
    refine ⟨p + q, (S.fullI 5).add_mem hp hq, fun a ha => by simp [hple a ha, hqle a ha],
      fun a ha => by simp [hpeq a ha, hqeq a ha, embedV3, add_smul, sum_add_distrib]⟩
  smul_mem' := by
    rintro c u ⟨p, hp, hple, hpeq⟩
    refine ⟨c • p, (S.fullI 5).smul_mem c hp, fun a ha => by simp [hple a ha], fun a ha => ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul, hpeq a ha, embedV3, Finset.sum_apply,
      Finset.mul_sum, mul_assoc]

private def Kprime (t : Fin 5) (S : SaturatedTheoremKData 7 45) : Submodule ℂ (Fin 6 → ℂ) where
  carrier := {q | IsTopWeight t S 5 (levels t 5) (embedKprime q)}
  zero_mem' := ⟨0, (S.fullI 5).zero_mem, fun _ _ => rfl, fun _ _ => by simp [embedKprime]⟩
  add_mem' := by
    rintro u v ⟨p, hp, hple, hpeq⟩ ⟨q, hq, hqle, hqeq⟩
    refine ⟨p + q, (S.fullI 5).add_mem hp hq, fun a ha => by simp [hple a ha, hqle a ha],
      fun a ha => by simp [hpeq a ha, hqeq a ha, embedKprime, add_smul, sum_add_distrib]⟩
  smul_mem' := by
    rintro c u ⟨p, hp, hple, hpeq⟩
    refine ⟨c • p, (S.fullI 5).smul_mem c hp, fun a ha => by simp [hple a ha], fun a ha => ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul, hpeq a ha, embedKprime, Finset.sum_apply,
      Finset.mul_sum, mul_assoc]

private theorem finrank_V3_le_three (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    Module.finrank ℂ (V3 t S) ≤ 3 := by
  classical
  let ord4 : LinearOrder (Fin 4) := LinearOrder.lift' tripleQuinticExp tripleQuinticExp_injective
  let _ := ord4
  rw [← leadingMonomials_card_eq_finrank (V3 t S)]
  have hsub : leadingIndices (V3 t S) ⊆ univ.erase 3 := by
    intro T hT
    refine mem_erase.mpr ⟨?_, mem_univ _⟩
    intro hT3; subst hT3
    obtain ⟨u, hu, hu3, humax⟩ := (mem_leadingIndices (V3 t S) 3).mp hT
    obtain ⟨p, hp, hple, hpeq⟩ := hu
    have hlead : tripleQuinticExp 3 ∈ weightedLeading t 5 (S.fullI 5) := by
      let _ := ord_t t 5
      apply (mem_leadingIndices (S.fullI 5) _).mpr
      refine ⟨p, hp, ?_, ?_⟩
      · rw [hpeq _ (tripleQuinticExp_weight t 3)]
        simp [embedV3, Finset.sum_apply, Pi.single_apply, tripleQuinticExp_injective.eq_iff, hu3]
      · intro b hb
        rw [ord_t_lt_iff] at hb
        rcases hb with hlt | ⟨heq, hlex⟩
        · exact hple b (by rwa [tripleQuinticExp_weight t 3] at hlt)
        · rw [hpeq b (heq.symm.trans (tripleQuinticExp_weight t 3)), embedV3, Finset.sum_apply]
          simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
          apply sum_eq_zero; intro S' _
          split_ifs with hS'
          · subst b; simp [humax S' hlex]
          · simp
    have hv3 : exponentVector (tripleQuinticExp 3) = ![2, 0, 0, 0, 1, 1, 1] := by decide
    exact weighted_B2 t S hrows h5 ((mem_deletions _ _ _ _).mpr
      ⟨hv3 ▸ tripleQuinticExp_mem_N t 3, hv3 ▸ (mem_initialExponents_t t S (tripleQuinticExp 3)).mpr hlead⟩)
  exact (card_le_card hsub).trans (by decide)

private theorem finrank_Kprime_le_three (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    Module.finrank ℂ (Kprime t S) ≤ 3 := by
  classical
  let ord6 : LinearOrder (Fin 6) := LinearOrder.lift' primeQuinticExp primeQuinticExp_injective
  let _ := ord6
  rw [← leadingMonomials_card_eq_finrank (Kprime t S)]
  have hsub : (leadingIndices (Kprime t S)).image (fun p => exponentVector (primeQuinticExp p)) ⊆
      primeQuintics.filter (fun m => m ∈ deletions t (initialExponents_t t S) 2) := by
    intro m hm
    obtain ⟨idx, hidx, rfl⟩ := mem_image.mp hm
    obtain ⟨q, hq, hqidx, hqmax⟩ := (mem_leadingIndices (Kprime t S) idx).mp hidx
    obtain ⟨p, hp, hple, hpeq⟩ := hq
    have hlead : primeQuinticExp idx ∈ weightedLeading t 5 (S.fullI 5) := by
      let _ := ord_t t 5
      apply (mem_leadingIndices (S.fullI 5) _).mpr
      refine ⟨p, hp, ?_, ?_⟩
      · rw [hpeq _ (primeQuinticExp_weight t idx)]
        simp [embedKprime, Finset.sum_apply, Pi.single_apply, primeQuinticExp_injective.eq_iff, hqidx]
      · intro b hb
        rw [ord_t_lt_iff] at hb
        rcases hb with hlt | ⟨heq, hlex⟩
        · exact hple b (by rwa [primeQuinticExp_weight t idx] at hlt)
        · rw [hpeq b (heq.symm.trans (primeQuinticExp_weight t idx)), embedKprime, Finset.sum_apply]
          simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
          apply sum_eq_zero; intro S' _
          split_ifs with hS'
          · subst b; simp [hqmax S' hlex]
          · simp
    apply mem_filter.mpr
    refine ⟨?_, (mem_deletions _ _ _ _).mpr ⟨primeQuinticExp_mem_N t idx,
      (mem_initialExponents_t t S (primeQuinticExp idx)).mpr hlead⟩⟩
    rw [← primeQuinticList_exact, List.mem_toFinset]
    fin_cases idx <;> decide
  have hc := card_le_card hsub
  rw [card_image_of_injective _ (fun a b h => primeQuinticExp_injective (exponentVector_injective h))] at hc
  exact hc.trans (weighted_C_prime t S hrows h5)

/-! ### The `z`-algebra maps `zL`, `zD`, `mulZ1`, `mulZ2` and explicit `(F3)` lifts -/

private def zL : (Fin 4 → ℂ) →ₗ[ℂ] (Fin 6 → ℂ) where
  toFun ν := ![ν 0 + ν 1, ν 0 + ν 2, ν 0 + ν 3, ν 1 + ν 2, ν 1 + ν 3, ν 2 + ν 3]
  map_add' x y := by funext i; fin_cases i <;> simp <;> ring
  map_smul' c x := by funext i; fin_cases i <;> simp <;> ring

private def zD : (Fin 6 → ℂ) →ₗ[ℂ] (Fin 4 → ℂ) where
  toFun q := ![q 0 + q 1 + q 3, q 0 + q 2 + q 4, q 1 + q 2 + q 5, q 3 + q 4 + q 5]
  map_add' x y := by funext i; fin_cases i <;> simp <;> ring
  map_smul' c x := by funext i; fin_cases i <;> simp <;> ring

private def mulZ1 (j : Fin 4) (ν : Fin 4 → ℂ) : Fin 6 → ℂ :=
  match j with
  | 0 => ![ν 1, ν 2, ν 3, 0, 0, 0]
  | 1 => ![ν 0, 0, 0, ν 2, ν 3, 0]
  | 2 => ![0, ν 0, 0, ν 1, 0, ν 3]
  | 3 => ![0, 0, ν 0, 0, ν 1, ν 2]

private noncomputable def mulZ2 (j : Fin 4) (q : Fin 6 → ℂ) : Fin 4 → ℂ :=
  w44Lemma611Matrix q j

private theorem zD_comp_zL_inj : Function.Injective (zD.comp zL) := by
  rw [injective_iff_map_eq_zero]
  intro ν h
  have h0 : (ν 0 + ν 1) + (ν 0 + ν 2) + (ν 1 + ν 2) = 0 := by simpa [zD, zL] using congrFun h 0
  have h1 : (ν 0 + ν 1) + (ν 0 + ν 3) + (ν 1 + ν 3) = 0 := by simpa [zD, zL] using congrFun h 1
  have h2 : (ν 0 + ν 2) + (ν 0 + ν 3) + (ν 2 + ν 3) = 0 := by simpa [zD, zL] using congrFun h 2
  have h3 : (ν 1 + ν 2) + (ν 1 + ν 3) + (ν 2 + ν 3) = 0 := by simpa [zD, zL] using congrFun h 3
  funext i; fin_cases i
  · change ν 0 = 0; linear_combination (h0 + h1 + h2 - 2 * h3) / 6
  · change ν 1 = 0; linear_combination (h0 + h1 - 2 * h2 + h3) / 6
  · change ν 2 = 0; linear_combination (h0 - 2 * h1 + h2 + h3) / 6
  · change ν 3 = 0; linear_combination (-2 * h0 + h1 + h2 + h3) / 6

private theorem zD_mulZ1 (j : Fin 4) (ν : Fin 4 → ℂ) :
    zD (mulZ1 j ν) = mulZ2 j (zL ν) := by
  fin_cases j <;> funext T <;> fin_cases T <;>
    simp [zD, zL, mulZ1, mulZ2, w44Lemma611Matrix]

private def g0Vec : Fin 6 → ℂ := ![1, -1, 0, 0, -1, 1]
private def h0Vec : Fin 6 → ℂ := ![1, 0, -1, -1, 0, 1]

private def K3Sub : Submodule ℂ (Fin 4 → ℂ) where
  carrier := {u | u 0 + u 1 + u 2 + u 3 = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    change x 0 + x 1 + x 2 + x 3 = 0 at hx
    change y 0 + y 1 + y 2 + y 3 = 0 at hy
    change (x 0 + y 0) + (x 1 + y 1) + (x 2 + y 2) + (x 3 + y 3) = 0
    linear_combination hx + hy
  smul_mem' := by
    intro c x hx
    change x 0 + x 1 + x 2 + x 3 = 0 at hx
    change c * x 0 + c * x 1 + c * x 2 + c * x 3 = 0
    linear_combination c * hx

private theorem mem_K3Sub (u : Fin 4 → ℂ) : u ∈ K3Sub ↔ u 0 + u 1 + u 2 + u 3 = 0 := Iff.rfl

private theorem zD_eq_zero_of_mulZ2_mem_K3 (q : Fin 6 → ℂ)
    (h : ∀ j : Fin 4, mulZ2 j q ∈ K3Sub) : zD q = 0 := by
  have h0 : q 3 + q 4 + q 5 + 0 = 0 := by simpa [mem_K3Sub, mulZ2, w44Lemma611Matrix] using h 0
  have h1 : q 1 + q 2 + 0 + q 5 = 0 := by simpa [mem_K3Sub, mulZ2, w44Lemma611Matrix] using h 1
  have h2 : q 0 + 0 + q 2 + q 4 = 0 := by simpa [mem_K3Sub, mulZ2, w44Lemma611Matrix] using h 2
  have h3 : 0 + q 0 + q 1 + q 3 = 0 := by simpa [mem_K3Sub, mulZ2, w44Lemma611Matrix] using h 3
  funext T; fin_cases T <;> simp only [zD, LinearMap.coe_mk, AddHom.coe_mk, Pi.zero_apply]
  · change q 0 + q 1 + q 3 = 0; linear_combination h3
  · change q 0 + q 2 + q 4 = 0; linear_combination h2
  · change q 1 + q 2 + q 5 = 0; linear_combination h1
  · change q 3 + q 4 + q 5 = 0; linear_combination h0

private theorem ker_zD_eq_span : LinearMap.ker zD = Submodule.span ℂ {g0Vec, h0Vec} := by
  apply le_antisymm
  · intro q hq
    have h0 : q 0 + q 1 + q 3 = 0 := by simpa [zD] using congrFun hq 0
    have h1 : q 0 + q 2 + q 4 = 0 := by simpa [zD] using congrFun hq 1
    have h2 : q 1 + q 2 + q 5 = 0 := by simpa [zD] using congrFun hq 2
    have h3 : q 3 + q 4 + q 5 = 0 := by simpa [zD] using congrFun hq 3
    have heq : q = (-q 4) • g0Vec + (-q 3) • h0Vec := by
      funext i; fin_cases i <;> simp [g0Vec, h0Vec]
      · linear_combination (h0 + h1 - h2 + h3) / 2
      · linear_combination (h0 - h1 + h2 - h3) / 2
      · linear_combination (-h0 + h1 + h2 - h3) / 2
      · linear_combination h3
    rw [heq]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  · rw [Submodule.span_le]
    intro v hv; rcases hv with rfl | rfl <;>
      (change zD _ = 0; funext T; fin_cases T <;> simp [zD, g0Vec, h0Vec])

private theorem finrank_ker_zD : Module.finrank ℂ (LinearMap.ker zD) = 2 := by
  have hi : LinearIndependent ℂ (![g0Vec, h0Vec] : Fin 2 → Fin 6 → ℂ) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc i
    have h4 := congrFun hc 4; have h3 := congrFun hc 3
    simp [Fin.sum_univ_two, g0Vec, h0Vec] at h4 h3
    fin_cases i <;> [exact h4; exact h3]
  have hr : Set.range (![g0Vec, h0Vec] : Fin 2 → Fin 6 → ℂ) = {g0Vec, h0Vec} := by
    ext x; simp [or_comm]
  rw [ker_zD_eq_span, ← hr, finrank_span_eq_card hi]; simp

private theorem lift_quartic_pairSplit (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (hM4 : moduleDimension S 4 = 24)
    (P : PairSplit 4 3) :
    ∃ Γ ∈ S.fullI 4, ∀ a : OrderedExp 7 4,
      levels t 1 ≤ weight t (exponentVector a) → Γ a = P.poly a := by
  obtain ⟨q, hqQ, hlift⟩ := quartic_lift S hM4 P.poly
    (P.poly_mem_apolarSfSpace (by decide) (by decide)).1
  obtain ⟨q', hdiff, hsupp⟩ := reduce_Q_to_N t S hrows 4 (by decide) q hqQ
  refine ⟨P.poly + q', by
    have : P.poly + q' = (P.poly + q) - (q - q') := by abel
    rw [this]; exact (S.fullI 4).sub_mem hlift hdiff.1, ?_⟩
  intro a ha
  have hq0 : q' a = 0 := by
    by_contra hne
    obtain ⟨hd, hns, hnc⟩ := (mem_N_iff t 1 _).mp (hsupp a hne)
    have hlt := quartic_below_lambda_prime t (exponentVector a) hd hns hnc
    omega
  simp [hq0]

private def splitG0 : PairSplit 4 3 :=
  ⟨{0}, ![2, 3, 4], ![1, 6, 5], by decide, by decide, by decide, by decide⟩

private def splitH0 : PairSplit 4 3 :=
  ⟨{0}, ![2, 3, 4], ![1, 5, 6], by decide, by decide, by decide, by decide⟩

private def splitU1 : PairSplit 4 3 :=
  ⟨{0}, ![3, 4, 5], ![2, 1, 6], by decide, by decide, by decide, by decide⟩

private def splitU2 : PairSplit 4 3 :=
  ⟨{0}, ![3, 5, 4], ![2, 1, 6], by decide, by decide, by decide, by decide⟩

private def splitU3 : PairSplit 4 3 :=
  ⟨{0}, ![4, 5, 3], ![2, 1, 6], by decide, by decide, by decide, by decide⟩

private theorem mulCoordinate_zero_triple (t : Fin 5) (Γ : HomogPoly (K := ℂ) 7 4)
    (u : Fin 4 → ℂ) (a : OrderedExp 7 5)
    (h0 : ∀ b, weight t (exponentVector b) = levels t 0 → Γ b = embedY0Triple u b)
    (ha : weight t (exponentVector a) = levels t 4) :
    mulCoordinate 0 Γ a = embedV3 u a := by
  classical
  have hlev : levels t 4 = levels t 0 + w44Weights t 0 := by fin_cases t <;> decide
  have hmap (T : Fin 4) : mulExponent 0 (y0TripleExp T) = tripleQuinticExp T := by
    fin_cases T <;> exact exponentVector_injective (by decide)
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hex : ∃ b : OrderedExp 7 4, mulExponent 0 b = a
  · obtain ⟨b, rfl⟩ := hex
    rw [sum_eq_single b]
    · simp only [ite_true]
      have hwt : weight t (exponentVector (mulExponent 0 b)) =
          weight t (exponentVector b) + w44Weights t 0 := by
        change weight t (times (exponentVector b) 0) = _; exact weight_times t _ 0
      rw [h0 b (by omega), embedY0Triple, embedV3, Finset.sum_apply, Finset.sum_apply]
      apply sum_congr rfl; intro T _
      simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      have heq : (mulExponent 0 b = tripleQuinticExp T) ↔ (b = y0TripleExp T) := by
        rw [← hmap T]; exact (mulExponent_strictMono 0).injective.eq_iff
      simp [heq]
    · intro c _ hne; simp [(mulExponent_strictMono 0).injective.ne hne]
    · simp
  · push Not at hex
    rw [sum_eq_zero fun b _ => by simp [hex b]]; symm
    rw [embedV3, Finset.sum_apply]
    exact sum_eq_zero fun T _ => by
      simp [show a ≠ tripleQuinticExp T from fun h => hex (y0TripleExp T) ((hmap T).trans h.symm)]

private theorem mulCoordinate_zero_pair (t : Fin 5) (Γ : HomogPoly (K := ℂ) 7 4)
    (η : Fin 6 → ℂ) (a : OrderedExp 7 5)
    (h1 : ∀ b, weight t (exponentVector b) = levels t 1 → Γ b = embedY0Y2Pair η b)
    (ha : weight t (exponentVector a) = levels t 5) :
    mulCoordinate 0 Γ a = embedKprime η a := by
  classical
  have hlev : levels t 5 = levels t 1 + w44Weights t 0 := by fin_cases t <;> decide
  have hmap (p : Fin 6) : mulExponent 0 (y0y2PairExp p) = primeQuinticExp p := by
    fin_cases p <;> exact exponentVector_injective (by decide)
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hex : ∃ b : OrderedExp 7 4, mulExponent 0 b = a
  · obtain ⟨b, rfl⟩ := hex
    rw [sum_eq_single b]
    · simp only [ite_true]
      have hwt : weight t (exponentVector (mulExponent 0 b)) =
          weight t (exponentVector b) + w44Weights t 0 := by
        change weight t (times (exponentVector b) 0) = _; exact weight_times t _ 0
      rw [h1 b (by omega), embedY0Y2Pair, embedKprime, Finset.sum_apply, Finset.sum_apply]
      apply sum_congr rfl; intro p _
      simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      have heq : (mulExponent 0 b = primeQuinticExp p) ↔ (b = y0y2PairExp p) := by
        rw [← hmap p]; exact (mulExponent_strictMono 0).injective.eq_iff
      simp [heq]
    · intro c _ hne; simp [(mulExponent_strictMono 0).injective.ne hne]
    · simp
  · push Not at hex
    rw [sum_eq_zero fun b _ => by simp [hex b]]; symm
    rw [embedKprime, Finset.sum_apply]
    exact sum_eq_zero fun p _ => by
      simp [show a ≠ primeQuinticExp p from fun h => hex (y0y2PairExp p) ((hmap p).trans h.symm)]

private theorem ker_zD_le_Kprime (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (hM4 : moduleDimension S 4 = 24) :
    LinearMap.ker zD ≤ Kprime t S := by
  rw [ker_zD_eq_span, Submodule.span_le]
  have hcheck (P : PairSplit 4 3) (vInt : Fin 6 → ℤ) (v : Fin 6 → ℂ)
      (hv : ∀ p, v p = (vInt p : ℂ))
      (hhigh : ∀ ε : Fin 3 → Bool, weight t (sf (P.supp ε)) ≤ levels t 1)
      (hmatch : ∀ ε : Fin 3 → Bool, weight t (sf (P.supp ε)) = levels t 1 →
        ∃ p : Fin 6, sf (P.supp ε) = exponentVector (y0y2PairExp p))
      (hcoeff : ∀ p : Fin 6, P.polyInt (exponentVector (y0y2PairExp p)) = vInt p) :
      v ∈ Kprime t S := by
    obtain ⟨Γ, hΓI, hΓeq⟩ := lift_quartic_pairSplit t S hrows hM4 P
    have hΓ1 : ∀ b, weight t (exponentVector b) = levels t 1 → Γ b = embedY0Y2Pair v b := by
      intro b hb
      rw [hΓeq b hb.ge]
      by_cases hp : ∃ p : Fin 6, b = y0y2PairExp p
      · obtain ⟨p, rfl⟩ := hp
        rw [P.poly_eq_intCast, hcoeff p, ← hv p, embedY0Y2Pair, Finset.sum_apply]
        simp [Pi.single_apply, y0y2PairExp_injective.eq_iff]
      · push Not at hp
        have h0 : P.polyInt (exponentVector b) = 0 := sum_eq_zero fun ε _ => by
          split_ifs with he
          · obtain ⟨p, hpe⟩ := hmatch ε (he.symm ▸ hb)
            exact (hp p (exponentVector_injective (he.symm.trans hpe))).elim
          · rfl
        rw [P.poly_eq_intCast, h0, Int.cast_zero]; symm
        rw [embedY0Y2Pair, Finset.sum_apply]
        exact sum_eq_zero fun p _ => by simp [hp p]
    refine ⟨mulCoordinate 0 Γ, S.fullGraded 4 0 Γ hΓI, ?_, fun a ha =>
      mulCoordinate_zero_pair t Γ v a hΓ1 ha⟩
    intro a ha
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    exact sum_eq_zero fun b _ => by
      split_ifs with hba
      · subst a
        have hwt : weight t (exponentVector (mulExponent 0 b)) =
            weight t (exponentVector b) + w44Weights t 0 := by
          change weight t (times (exponentVector b) 0) = _; exact weight_times t _ 0
        have hlev : levels t 5 = levels t 1 + w44Weights t 0 := by fin_cases t <;> decide
        rw [hΓeq b (by omega), P.poly_eq_intCast]
        have h0 : P.polyInt (exponentVector b) = 0 := sum_eq_zero fun ε _ => by
          split_ifs with he
          · have := hhigh ε; rw [he] at this; omega
          · rfl
        simp [h0]
      · rfl
  intro v hv
  rcases hv with rfl | rfl
  · exact hcheck splitG0 ![1, -1, 0, 0, -1, 1] g0Vec (by intro p; fin_cases p <;> simp [g0Vec])
      (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
      (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
      (by decide +kernel)
  · exact hcheck splitH0 ![1, 0, -1, -1, 0, 1] h0Vec (by intro p; fin_cases p <;> simp [h0Vec])
      (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
      (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
      (by decide +kernel)

private theorem exists_K3_lift (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (hM4 : moduleDimension S 4 = 24)
    (u : Fin 4 → ℂ) (hu : u ∈ K3Sub) :
    ∃ (Γ : HomogPoly (K := ℂ) 7 4) (η : Fin 6 → ℂ),
      Γ ∈ S.fullI 4 ∧ zD η = -u ∧
      (∀ a, levels t 0 < weight t (exponentVector a) → Γ a = 0) ∧
      (∀ a, weight t (exponentVector a) = levels t 0 → Γ a = embedY0Triple u a) ∧
      (∀ a, levels t 1 < weight t (exponentVector a) → weight t (exponentVector a) < levels t 0 →
        Γ a = 0) ∧
      (∀ a, weight t (exponentVector a) = levels t 1 → Γ a = embedY0Y2Pair η a) := by
  have hbasis (P : PairSplit 4 3) (uInt : Fin 4 → ℤ) (ηInt : Fin 6 → ℤ)
      (ub : Fin 4 → ℂ) (ηb : Fin 6 → ℂ)
      (hub : ∀ T, ub T = (uInt T : ℂ)) (hηb : ∀ p, ηb p = (ηInt p : ℂ))
      (hhi : ∀ ε : Fin 3 → Bool, weight t (sf (P.supp ε)) ≤ levels t 0)
      (hgap : ∀ ε : Fin 3 → Bool, ¬ (levels t 1 < weight t (sf (P.supp ε)) ∧
        weight t (sf (P.supp ε)) < levels t 0))
      (hm0 : ∀ ε : Fin 3 → Bool, weight t (sf (P.supp ε)) = levels t 0 →
        ∃ T : Fin 4, sf (P.supp ε) = exponentVector (y0TripleExp T))
      (hm1 : ∀ ε : Fin 3 → Bool, weight t (sf (P.supp ε)) = levels t 1 →
        ∃ p : Fin 6, sf (P.supp ε) = exponentVector (y0y2PairExp p))
      (hc0 : ∀ T : Fin 4, P.polyInt (exponentVector (y0TripleExp T)) = uInt T)
      (hc1 : ∀ p : Fin 6, P.polyInt (exponentVector (y0y2PairExp p)) = ηInt p) :
      ∃ Γ ∈ S.fullI 4,
        (∀ a, levels t 0 < weight t (exponentVector a) → Γ a = 0) ∧
        (∀ a, weight t (exponentVector a) = levels t 0 → Γ a = embedY0Triple ub a) ∧
        (∀ a, levels t 1 < weight t (exponentVector a) → weight t (exponentVector a) < levels t 0 →
          Γ a = 0) ∧
        (∀ a, weight t (exponentVector a) = levels t 1 → Γ a = embedY0Y2Pair ηb a) := by
    have h10 : levels t 1 ≤ levels t 0 := by fin_cases t <;> decide
    obtain ⟨Γ, hΓI, hΓeq⟩ := lift_quartic_pairSplit t S hrows hM4 P
    refine ⟨Γ, hΓI, ?_, ?_, ?_, ?_⟩
    · intro a ha
      rw [hΓeq a (h10.trans ha.le), P.poly_eq_intCast]
      have h0 : P.polyInt (exponentVector a) = 0 := sum_eq_zero fun ε _ => by
        split_ifs with he
        · have := hhi ε; rw [he] at this; omega
        · rfl
      simp [h0]
    · intro a ha
      rw [hΓeq a (ha ▸ h10)]
      by_cases hT : ∃ T : Fin 4, a = y0TripleExp T
      · obtain ⟨T, rfl⟩ := hT
        rw [P.poly_eq_intCast, hc0 T, ← hub T, embedY0Triple, Finset.sum_apply]
        simp [Pi.single_apply, y0TripleExp_injective.eq_iff]
      · push Not at hT
        have h0 : P.polyInt (exponentVector a) = 0 := sum_eq_zero fun ε _ => by
          split_ifs with he
          · obtain ⟨T, hTe⟩ := hm0 ε (he.symm ▸ ha)
            exact (hT T (exponentVector_injective (he.symm.trans hTe))).elim
          · rfl
        rw [P.poly_eq_intCast, h0, Int.cast_zero]; symm
        rw [embedY0Triple, Finset.sum_apply]
        exact sum_eq_zero fun T _ => by simp [hT T]
    · intro a ha1 ha0
      rw [hΓeq a ha1.le, P.poly_eq_intCast]
      have h0 : P.polyInt (exponentVector a) = 0 := sum_eq_zero fun ε _ => by
        split_ifs with he
        · exact (hgap ε ⟨he.symm ▸ ha1, he.symm ▸ ha0⟩).elim
        · rfl
      simp [h0]
    · intro a ha
      rw [hΓeq a ha.ge]
      by_cases hp : ∃ p : Fin 6, a = y0y2PairExp p
      · obtain ⟨p, rfl⟩ := hp
        rw [P.poly_eq_intCast, hc1 p, ← hηb p, embedY0Y2Pair, Finset.sum_apply]
        simp [Pi.single_apply, y0y2PairExp_injective.eq_iff]
      · push Not at hp
        have h0 : P.polyInt (exponentVector a) = 0 := sum_eq_zero fun ε _ => by
          split_ifs with he
          · obtain ⟨p, hpe⟩ := hm1 ε (he.symm ▸ ha)
            exact (hp p (exponentVector_injective (he.symm.trans hpe))).elim
          · rfl
        rw [P.poly_eq_intCast, h0, Int.cast_zero]; symm
        rw [embedY0Y2Pair, Finset.sum_apply]
        exact sum_eq_zero fun p _ => by simp [hp p]
  let u1 : Fin 4 → ℂ := ![1, -1, 0, 0]; let η1 : Fin 6 → ℂ := ![0, 0, 0, -1, 1, 0]
  let u2 : Fin 4 → ℂ := ![1, 0, -1, 0]; let η2 : Fin 6 → ℂ := ![0, 0, 0, -1, 0, 1]
  let u3 : Fin 4 → ℂ := ![1, 0, 0, -1]; let η3 : Fin 6 → ℂ := ![0, -1, 0, 0, 0, 1]
  have hD1 : zD η1 = -u1 := by funext T; fin_cases T <;> simp [zD, η1, u1]
  have hD2 : zD η2 = -u2 := by funext T; fin_cases T <;> simp [zD, η2, u2]
  have hD3 : zD η3 = -u3 := by funext T; fin_cases T <;> simp [zD, η3, u3]
  obtain ⟨Γ1, hΓ1I, hΓ1hi, hΓ10, hΓ1g, hΓ11⟩ := hbasis splitU1 ![1, -1, 0, 0] ![0, 0, 0, -1, 1, 0]
    u1 η1 (by intro T; fin_cases T <;> simp [u1]) (by intro p; fin_cases p <;> simp [η1])
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by decide +kernel) (by decide +kernel)
  obtain ⟨Γ2, hΓ2I, hΓ2hi, hΓ20, hΓ2g, hΓ21⟩ := hbasis splitU2 ![1, 0, -1, 0] ![0, 0, 0, -1, 0, 1]
    u2 η2 (by intro T; fin_cases T <;> simp [u2]) (by intro p; fin_cases p <;> simp [η2])
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by decide +kernel) (by decide +kernel)
  obtain ⟨Γ3, hΓ3I, hΓ3hi, hΓ30, hΓ3g, hΓ31⟩ := hbasis splitU3 ![1, 0, 0, -1] ![0, -1, 0, 0, 0, 1]
    u3 η3 (by intro T; fin_cases T <;> simp [u3]) (by intro p; fin_cases p <;> simp [η3])
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by intro ε; fin_cases t <;> revert ε <;> decide +kernel)
    (by decide +kernel) (by decide +kernel)
  have hu_eq : u = (-u 1) • u1 + (-u 2) • u2 + (-u 3) • u3 := by
    have hs := (mem_K3Sub u).mp hu
    funext T; fin_cases T <;> simp [u1, u2, u3]
    linear_combination hs
  let Γ := (-u 1) • Γ1 + (-u 2) • Γ2 + (-u 3) • Γ3
  let η := (-u 1) • η1 + (-u 2) • η2 + (-u 3) • η3
  refine ⟨Γ, η,
    (S.fullI 4).add_mem ((S.fullI 4).add_mem ((S.fullI 4).smul_mem _ hΓ1I)
      ((S.fullI 4).smul_mem _ hΓ2I)) ((S.fullI 4).smul_mem _ hΓ3I),
    by simp only [η, map_add, map_smul, hD1, hD2, hD3]
       conv_rhs => rw [hu_eq]
       simp [smul_neg]; abel,
    fun a ha => by simp [Γ, hΓ1hi a ha, hΓ2hi a ha, hΓ3hi a ha],
    fun a ha => by
      simp only [Γ, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hΓ10 a ha, hΓ20 a ha, hΓ30 a ha]
      conv_rhs => rw [hu_eq]
      simp [embedY0Triple, Finset.sum_apply, add_smul, mul_smul, sum_add_distrib, Finset.mul_sum],
    fun a ha1 ha0 => by simp [Γ, hΓ1g a ha1 ha0, hΓ2g a ha1 ha0, hΓ3g a ha1 ha0],
    fun a ha => by
      simp only [Γ, η, Pi.add_apply, Pi.smul_apply, smul_eq_mul, hΓ11 a ha, hΓ21 a ha, hΓ31 a ha]
      simp [embedY0Y2Pair, Finset.sum_apply, add_smul, mul_smul, sum_add_distrib, Finset.mul_sum]⟩

private theorem V3_eq_K3Sub (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) :
    V3 t S = K3Sub := by
  have hM4 := weighted_quartic_dimension_eq_24 t S hrows h5
  have hle : K3Sub ≤ V3 t S := by
    intro u hu
    obtain ⟨Γ, _, hΓI, _, hΓhi, hΓ0, _, _⟩ := exists_K3_lift t S hrows hM4 u hu
    refine ⟨mulCoordinate 0 Γ, S.fullGraded 4 0 Γ hΓI, ?_,
      fun a ha => mulCoordinate_zero_triple t Γ u a hΓ0 ha⟩
    intro a ha
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    exact sum_eq_zero fun b _ => by
      split_ifs with hba
      · subst a
        have hwt : weight t (exponentVector (mulExponent 0 b)) =
            weight t (exponentVector b) + w44Weights t 0 := by
          change weight t (times (exponentVector b) 0) = _; exact weight_times t _ 0
        have hlev : levels t 4 = levels t 0 + w44Weights t 0 := by fin_cases t <;> decide
        exact hΓhi b (by omega)
      · rfl
  have hfinK3 : Module.finrank ℂ K3Sub = 3 := by
    let u1 : Fin 4 → ℂ := ![1, -1, 0, 0]
    let u2 : Fin 4 → ℂ := ![1, 0, -1, 0]
    let u3 : Fin 4 → ℂ := ![1, 0, 0, -1]
    have hi : LinearIndependent ℂ (![u1, u2, u3] : Fin 3 → Fin 4 → ℂ) := by
      rw [Fintype.linearIndependent_iff]; intro c hc i
      have h1 := congrFun hc 1; have h2 := congrFun hc 2; have h3 := congrFun hc 3
      simp [Fin.sum_univ_three, u1, u2, u3] at h1 h2 h3
      fin_cases i <;> [exact h1; exact h2; exact h3]
    have hsp : K3Sub = Submodule.span ℂ (Set.range (![u1, u2, u3] : Fin 3 → Fin 4 → ℂ)) := by
      apply le_antisymm
      · intro u hu
        have heq : u = (-u 1) • u1 + (-u 2) • u2 + (-u 3) • u3 := by
          have hs := (mem_K3Sub u).mp hu
          funext T; fin_cases T <;> simp [u1, u2, u3]
          linear_combination hs
        rw [heq]
        exact Submodule.add_mem _ (Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩)))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨2, rfl⟩))
      · rw [Submodule.span_le]; rintro _ ⟨i, rfl⟩
        fin_cases i <;> simp [mem_K3Sub, u1, u2, u3]
    rw [hsp, finrank_span_eq_card hi]; simp
  exact (Submodule.eq_of_le_of_finrank_le hle
    ((finrank_V3_le_three t S hrows h5).trans hfinK3.ge)).symm

private theorem matrix_rank_le_finrank_of_rows_mem {m n : ℕ}
    (M : Matrix (Fin m) (Fin n) ℂ) (W : Submodule ℂ (Fin n → ℂ))
    (hrows : ∀ i, M i ∈ W) : M.rank ≤ Module.finrank ℂ W := by
  rw [← Matrix.rank_transpose]
  apply Submodule.finrank_mono
  rintro _ ⟨v, rfl⟩
  have heq : M.transpose.mulVecLin v = ∑ i : Fin m, v i • M i := by
    funext j; simp [Matrix.vecMul, dotProduct, mul_comm]
  rw [heq]
  exact Submodule.sum_mem _ fun i _ => W.smul_mem _ (hrows i)

private def derivZ (j : Fin 4) (g : Fin 6 → ℂ) : Fin 4 → ℂ :=
  match j with
  | 0 => ![0, g 0, g 1, g 2]
  | 1 => ![g 0, 0, g 3, g 4]
  | 2 => ![g 1, g 3, 0, g 5]
  | 3 => ![g 2, g 4, g 5, 0]

private theorem mul_z_topQuartic_identity (j : Fin 4) (g : Fin 6 → ℂ) (a : OrderedExp 7 5) :
    (∑ p : Fin 6, if mulExponent (zVar j) (topQuarticExp p) = a then g p else 0) =
      embedV3 (mulZ2 j g) a +
      ∑ k : Fin 4, derivZ j g k *
        (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) a := by
  classical
  have heq : (∑ p : Fin 6, g p • (Pi.single (mulExponent (zVar j) (topQuarticExp p)) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)) =
      embedV3 (mulZ2 j g) +
      ∑ k : Fin 4, derivZ j g k •
        (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) := by
    fin_cases j
    · change (∑ p : Fin 6, g p • (Pi.single (mulExponent (zVar 0) (topQuarticExp p)) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)) =
        embedV3 (mulZ2 0 g) + ∑ k : Fin 4, derivZ 0 g k •
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar 0, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)
      have e0 : mulExponent (zVar 0) (topQuarticExp 0) = mulExponent 0 (mulExponent (zVar 1) (arcIndex (zVar 0, 0))) := exponentVector_injective (by decide)
      have e1 : mulExponent (zVar 0) (topQuarticExp 1) = mulExponent 0 (mulExponent (zVar 2) (arcIndex (zVar 0, 0))) := exponentVector_injective (by decide)
      have e2 : mulExponent (zVar 0) (topQuarticExp 2) = mulExponent 0 (mulExponent (zVar 3) (arcIndex (zVar 0, 0))) := exponentVector_injective (by decide)
      have e3 : mulExponent (zVar 0) (topQuarticExp 3) = tripleQuinticExp 0 := exponentVector_injective (by decide)
      have e4 : mulExponent (zVar 0) (topQuarticExp 4) = tripleQuinticExp 1 := exponentVector_injective (by decide)
      have e5 : mulExponent (zVar 0) (topQuarticExp 5) = tripleQuinticExp 2 := exponentVector_injective (by decide)
      simp only [Fin.sum_univ_six, Fin.sum_univ_four, embedV3, mulZ2, w44Lemma611Matrix,
        derivZ, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        zero_smul, zero_add, add_zero, e0, e1, e2, e3, e4, e5]; abel
    · change (∑ p : Fin 6, g p • (Pi.single (mulExponent (zVar 1) (topQuarticExp p)) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)) =
        embedV3 (mulZ2 1 g) + ∑ k : Fin 4, derivZ 1 g k •
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar 1, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)
      have e0 : mulExponent (zVar 1) (topQuarticExp 0) = mulExponent 0 (mulExponent (zVar 0) (arcIndex (zVar 1, 0))) := exponentVector_injective (by decide)
      have e1 : mulExponent (zVar 1) (topQuarticExp 1) = tripleQuinticExp 0 := exponentVector_injective (by decide)
      have e2 : mulExponent (zVar 1) (topQuarticExp 2) = tripleQuinticExp 1 := exponentVector_injective (by decide)
      have e3 : mulExponent (zVar 1) (topQuarticExp 3) = mulExponent 0 (mulExponent (zVar 2) (arcIndex (zVar 1, 0))) := exponentVector_injective (by decide)
      have e4 : mulExponent (zVar 1) (topQuarticExp 4) = mulExponent 0 (mulExponent (zVar 3) (arcIndex (zVar 1, 0))) := exponentVector_injective (by decide)
      have e5 : mulExponent (zVar 1) (topQuarticExp 5) = tripleQuinticExp 3 := exponentVector_injective (by decide)
      simp only [Fin.sum_univ_six, Fin.sum_univ_four, embedV3, mulZ2, w44Lemma611Matrix,
        derivZ, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        zero_smul, add_zero, e0, e1, e2, e3, e4, e5]; abel
    · change (∑ p : Fin 6, g p • (Pi.single (mulExponent (zVar 2) (topQuarticExp p)) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)) =
        embedV3 (mulZ2 2 g) + ∑ k : Fin 4, derivZ 2 g k •
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar 2, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)
      have e0 : mulExponent (zVar 2) (topQuarticExp 0) = tripleQuinticExp 0 := exponentVector_injective (by decide)
      have e1 : mulExponent (zVar 2) (topQuarticExp 1) = mulExponent 0 (mulExponent (zVar 0) (arcIndex (zVar 2, 0))) := exponentVector_injective (by decide)
      have e2 : mulExponent (zVar 2) (topQuarticExp 2) = tripleQuinticExp 2 := exponentVector_injective (by decide)
      have e3 : mulExponent (zVar 2) (topQuarticExp 3) = mulExponent 0 (mulExponent (zVar 1) (arcIndex (zVar 2, 0))) := exponentVector_injective (by decide)
      have e4 : mulExponent (zVar 2) (topQuarticExp 4) = tripleQuinticExp 3 := exponentVector_injective (by decide)
      have e5 : mulExponent (zVar 2) (topQuarticExp 5) = mulExponent 0 (mulExponent (zVar 3) (arcIndex (zVar 2, 0))) := exponentVector_injective (by decide)
      simp only [Fin.sum_univ_six, Fin.sum_univ_four, embedV3, mulZ2, w44Lemma611Matrix,
        derivZ, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        zero_smul, add_zero, e0, e1, e2, e3, e4, e5]; abel
    · change (∑ p : Fin 6, g p • (Pi.single (mulExponent (zVar 3) (topQuarticExp p)) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)) =
        embedV3 (mulZ2 3 g) + ∑ k : Fin 4, derivZ 3 g k •
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar 3, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5)
      have e0 : mulExponent (zVar 3) (topQuarticExp 0) = tripleQuinticExp 1 := exponentVector_injective (by decide)
      have e1 : mulExponent (zVar 3) (topQuarticExp 1) = tripleQuinticExp 2 := exponentVector_injective (by decide)
      have e2 : mulExponent (zVar 3) (topQuarticExp 2) = mulExponent 0 (mulExponent (zVar 0) (arcIndex (zVar 3, 0))) := exponentVector_injective (by decide)
      have e3 : mulExponent (zVar 3) (topQuarticExp 3) = tripleQuinticExp 3 := exponentVector_injective (by decide)
      have e4 : mulExponent (zVar 3) (topQuarticExp 4) = mulExponent 0 (mulExponent (zVar 1) (arcIndex (zVar 3, 0))) := exponentVector_injective (by decide)
      have e5 : mulExponent (zVar 3) (topQuarticExp 5) = mulExponent 0 (mulExponent (zVar 2) (arcIndex (zVar 3, 0))) := exponentVector_injective (by decide)
      simp only [Fin.sum_univ_six, Fin.sum_univ_four, embedV3, mulZ2, w44Lemma611Matrix,
        derivZ, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
        zero_smul, add_zero, e0, e1, e2, e3, e4, e5]; abel
  have h1 := congrFun heq a
  simpa [Finset.sum_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply, eq_comm] using h1

private theorem mul_z_primeQuartic_nonInC (t : Fin 5) (j : Fin 4) (ν : Fin 4 → ℂ)
    (a : OrderedExp 7 5) (hnc : ¬ InC t (exponentVector a)) :
    (∑ k : Fin 4, if mulExponent (zVar j) (primeQuarticExp k) = a then ν k else 0) =
      embedKprime (mulZ1 j ν) a := by
  classical
  have hinC_jj : InC t (exponentVector (mulExponent (zVar j) (primeQuarticExp j))) := by
    refine ⟨(zVar j, 0), by fin_cases t <;> fin_cases j <;> decide, by fin_cases j <;> decide⟩
  have heq : (∑ k : Fin 4, if k = j then (0 : ℂ) else
        if mulExponent (zVar j) (primeQuarticExp k) = a then ν k else 0) =
      embedKprime (mulZ1 j ν) a := by
    fin_cases j
    · have m1 : mulExponent (zVar 0) (primeQuarticExp 1) = primeQuinticExp 0 := exponentVector_injective (by decide)
      have m2 : mulExponent (zVar 0) (primeQuarticExp 2) = primeQuinticExp 1 := exponentVector_injective (by decide)
      have m3 : mulExponent (zVar 0) (primeQuarticExp 3) = primeQuinticExp 2 := exponentVector_injective (by decide)
      simp [Fin.sum_univ_four, Fin.sum_univ_six, embedKprime, mulZ1, m1, m2, m3,
        Finset.sum_apply, Pi.single_apply, eq_comm]
    · have m0 : mulExponent (zVar 1) (primeQuarticExp 0) = primeQuinticExp 0 := exponentVector_injective (by decide)
      have m2 : mulExponent (zVar 1) (primeQuarticExp 2) = primeQuinticExp 3 := exponentVector_injective (by decide)
      have m3 : mulExponent (zVar 1) (primeQuarticExp 3) = primeQuinticExp 4 := exponentVector_injective (by decide)
      simp [Fin.sum_univ_four, Fin.sum_univ_six, embedKprime, mulZ1, m0, m2, m3,
        Finset.sum_apply, Pi.single_apply, eq_comm]
    · have m0 : mulExponent (zVar 2) (primeQuarticExp 0) = primeQuinticExp 1 := exponentVector_injective (by decide)
      have m1 : mulExponent (zVar 2) (primeQuarticExp 1) = primeQuinticExp 3 := exponentVector_injective (by decide)
      have m3 : mulExponent (zVar 2) (primeQuarticExp 3) = primeQuinticExp 5 := exponentVector_injective (by decide)
      simp [Fin.sum_univ_four, Fin.sum_univ_six, embedKprime, mulZ1, m0, m1, m3,
        Finset.sum_apply, Pi.single_apply, eq_comm]
    · have m0 : mulExponent (zVar 3) (primeQuarticExp 0) = primeQuinticExp 2 := exponentVector_injective (by decide)
      have m1 : mulExponent (zVar 3) (primeQuarticExp 1) = primeQuinticExp 4 := exponentVector_injective (by decide)
      have m2 : mulExponent (zVar 3) (primeQuarticExp 2) = primeQuinticExp 5 := exponentVector_injective (by decide)
      simp [Fin.sum_univ_four, Fin.sum_univ_six, embedKprime, mulZ1, m0, m1, m2,
        Finset.sum_apply, Pi.single_apply, eq_comm]
  rw [← heq]
  apply sum_congr rfl; intro k _
  split_ifs with hkj hma
  · subst hkj; subst hma; exact (hnc hinC_jj).elim
  · rfl
  · rfl
  · rfl

private theorem mul_z_normalForm_weights (t : Fin 5) (K : HomogPoly (K := ℂ) 7 4)
    (hKN : ∀ b, K b ≠ 0 → exponentVector b ∈ N t 1)
    (hKle : ∀ b, levels t 2 < weight t (exponentVector b) → K b = 0)
    (j : Fin 4) :
    (∀ a, levels t 4 < weight t (exponentVector a) → mulCoordinate (zVar j) K a = 0) ∧
    (∀ a, weight t (exponentVector a) = levels t 4 →
      mulCoordinate (zVar j) K a =
        ∑ p : Fin 6, if mulExponent (zVar j) (topQuarticExp p) = a then K (topQuarticExp p) else 0) ∧
    (∀ a, levels t 5 < weight t (exponentVector a) → weight t (exponentVector a) < levels t 4 →
      mulCoordinate (zVar j) K a = 0) ∧
    (∀ a, weight t (exponentVector a) = levels t 5 → ¬ InC t (exponentVector a) →
      mulCoordinate (zVar j) K a =
        ∑ k : Fin 4, if mulExponent (zVar j) (primeQuarticExp k) = a then K (primeQuarticExp k) else 0) := by
  classical
  have hwz : w44Weights t (zVar j) = w44Weights t 3 := z_weight t (zVar j) (by dsimp [zVar]; omega)
  have hL4 : levels t 4 = levels t 2 + w44Weights t 3 := by fin_cases t <;> decide
  have hL5 : levels t 5 = levels t 3 + w44Weights t 3 := by fin_cases t <;> decide
  have hmul_wt (b : OrderedExp 7 4) :
      weight t (exponentVector (mulExponent (zVar j) b)) =
        weight t (exponentVector b) + w44Weights t 3 := by
    change weight t (times (exponentVector b) (zVar j)) = _
    rw [weight_times, hwz]
  have hmu := quartic_mu_windows t
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a ha
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    exact sum_eq_zero fun b _ => by
      split_ifs with hb
      · subst a; rw [hmul_wt] at ha; exact hKle b (by omega)
      · rfl
  · intro a ha
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    have htop_eq : ∀ b : OrderedExp 7 4, exponentVector b ∈ topQuartics → ∃ p : Fin 6, b = topQuarticExp p := by
      intro b hb
      have : topQuartics = (univ : Finset (Fin 6)).image (fun p => exponentVector (topQuarticExp p)) := by
        decide +kernel
      rw [this] at hb; obtain ⟨p, _, hp⟩ := mem_image.mp hb
      exact ⟨p, exponentVector_injective hp.symm⟩
    have hzero_off : ∀ b : OrderedExp 7 4, mulExponent (zVar j) b = a →
        (∀ p : Fin 6, b ≠ topQuarticExp p) → K b = 0 := by
      intro b hba hne; by_contra hKb
      have hwb : weight t (exponentVector b) = levels t 2 := by rw [← hba, hmul_wt] at ha; omega
      have hb_in : exponentVector b ∈ (N t 1).filter (fun m => weight t m = levels t 2) :=
        mem_filter.mpr ⟨hKN b hKb, hwb⟩
      rw [hmu.1] at hb_in
      obtain ⟨p, rfl⟩ := htop_eq b hb_in
      exact hne p rfl
    rw [← sum_subset (subset_univ (univ.image topQuarticExp))]
    · rw [sum_image (fun p _ q _ h => by
        fin_cases p <;> fin_cases q <;> first | rfl | exact absurd (congrArg exponentVector h) (by decide))]
    · intro b _ hb_not
      split_ifs with hba
      · exact hzero_off b hba (fun p hp => hb_not (mem_image.mpr ⟨p, mem_univ _, hp.symm⟩))
      · rfl
  · intro a ha5 ha4
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    exact sum_eq_zero fun b _ => by
      split_ifs with hba
      · by_contra hKb
        rw [← hba, hmul_wt] at ha5 ha4
        have hb_in : exponentVector b ∈ (N t 1).filter
            (fun m => levels t 3 < weight t m ∧ weight t m < levels t 2) :=
          mem_filter.mpr ⟨hKN b hKb, by omega, by omega⟩
        rw [hmu.2.1] at hb_in; simp at hb_in
      · rfl
  · intro a ha hnc
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    have hprime_eq : ∀ b : OrderedExp 7 4, exponentVector b ∈ primeQuartics → ∃ k : Fin 4, b = primeQuarticExp k := by
      intro b hb
      have : primeQuartics = (univ : Finset (Fin 4)).image (fun k => exponentVector (primeQuarticExp k)) := by
        decide +kernel
      rw [this] at hb; obtain ⟨k, _, hk⟩ := mem_image.mp hb
      exact ⟨k, exponentVector_injective hk.symm⟩
    have hzero_off : ∀ b : OrderedExp 7 4, mulExponent (zVar j) b = a →
        (∀ k : Fin 4, b ≠ primeQuarticExp k) → K b = 0 := by
      intro b hba hne; by_contra hKb
      have hwb : weight t (exponentVector b) = levels t 3 := by rw [← hba, hmul_wt] at ha; omega
      have hb_in : exponentVector b ∈ (N t 1).filter (fun m => weight t m = levels t 3) :=
        mem_filter.mpr ⟨hKN b hKb, hwb⟩
      rw [hmu.2.2] at hb_in
      rcases mem_union.mp hb_in with hp | he
      · obtain ⟨k, rfl⟩ := hprime_eq b hp; exact hne k rfl
      · split_ifs at he with ht0
        · subst ht0
          have hbe : exponentVector b = ![0, 3, 1, 0, 0, 0, 0] := mem_singleton.mp he
          have ha_inC : InC 0 (exponentVector a) := by
            rw [← hba]; change InC 0 (times (exponentVector b) (zVar j))
            rw [hbe]; exact extra_prime_times_z (zVar j) (by dsimp [zVar]; omega)
          exact hnc ha_inC
        · simp at he
    rw [← sum_subset (subset_univ (univ.image primeQuarticExp))]
    · rw [sum_image (fun k _ l _ h => by
        fin_cases k <;> fin_cases l <;> first | rfl | exact absurd (congrArg exponentVector h) (by decide))]
    · intro b _ hb_not
      split_ifs with hba
      · exact hzero_off b hba (fun k hk => hb_not (mem_image.mpr ⟨k, mem_univ _, hk.symm⟩))
      · rfl

/-- W44 Theorem 6.1: no top quartic `y₀² z_p z_q` belongs to `deletions t (initialExponents_t t S) 1`. -/
public theorem weighted_topQuartic_excluded (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (hrows : RestrictedRows t S)
    (h5 : 38 ≤ moduleDimension S 5)
    (m : Exponent) (hm : m ∈ deletions t (initialExponents_t t S) 1)
    (htop : m ∈ topQuartics) : False := by
  classical
  have hM4 := weighted_quartic_dimension_eq_24 t S hrows h5
  have htop_mem : ∃ p₀ : Fin 6, exponentVector (topQuarticExp p₀) = m := by
    have : topQuartics = (univ : Finset (Fin 6)).image (fun p => exponentVector (topQuarticExp p)) := by
      decide +kernel
    rw [this] at htop; obtain ⟨p₀, _, hp₀⟩ := mem_image.mp htop; exact ⟨p₀, hp₀⟩
  obtain ⟨p₀, rfl⟩ := htop_mem
  obtain ⟨K, hKI, hKN, hKle', hKp₀⟩ := exists_quartic_normalForm t S hrows (topQuarticExp p₀)
    ((mem_deletions _ _ _ _).mp hm).1 ((mem_deletions _ _ _ _).mp hm).2
  have hKle : ∀ b, levels t 2 < weight t (exponentVector b) → K b = 0 := by
    simpa only [topQuarticExp_weight t p₀] using hKle'
  let g : Fin 6 → ℂ := fun p => K (topQuarticExp p)
  let ν : Fin 4 → ℂ := fun k => K (primeQuarticExp k)
  have hgne : g ≠ 0 := fun h => hKp₀ (congrFun h p₀)
  have hV3 := V3_eq_K3Sub t S hrows h5
  have hgD : zD g = 0 := by
    apply zD_eq_zero_of_mulZ2_mem_K3
    intro j
    rw [← hV3]
    have hmz := mul_z_normalForm_weights t K hKN hKle j
    apply isTopWeight_strip_inC t S hrows (by decide : 4 ≤ 5) (mulCoordinate (zVar j) K)
      (S.fullGraded 4 (zVar j) K hKI.1) hmz.1 (embedV3 (mulZ2 j g))
    · intro a ha hnc
      rw [hmz.2.1 a ha, mul_z_topQuartic_identity j g a]
      have hcorr0 : (∑ k : Fin 4, derivZ j g k *
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) a) = 0 := by
        apply sum_eq_zero; intro k _
        have hinC : InC t (exponentVector (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0))))) := by
          refine ⟨(zVar j, 0), by fin_cases t <;> fin_cases j <;> decide, ?_⟩
          intro i; change w44Exponent (zVar j, 0) i ≤ (w44Exponent (zVar j, 0) i + _) + _; omega
        have hne : a ≠ mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0))) :=
          fun h => hnc (h ▸ hinC)
        simp [Pi.single_eq_of_ne hne]
      rw [hcorr0, add_zero]
    · intro a _ hinc
      rw [embedV3, Finset.sum_apply]
      exact sum_eq_zero fun T _ => by
        have hne : a ≠ tripleQuinticExp T := fun h =>
          ((mem_N_iff t 2 _).mp (tripleQuinticExp_mem_N t T)).2.2 (h ▸ hinc)
        simp [hne]
  have ⟨tail, hrel, hadm, _⟩ := hrows
  have hstep3 : ∀ j : Fin 4, ∃ η : Fin 6 → ℂ, zD η = -mulZ2 j g ∧ η - mulZ1 j ν ∈ Kprime t S := by
    intro j
    have huK3 : mulZ2 j g ∈ K3Sub := by
      rw [mem_K3Sub]
      have h0 : g 0 + g 1 + g 3 = 0 := by simpa [zD] using congrFun hgD 0
      have h1 : g 0 + g 2 + g 4 = 0 := by simpa [zD] using congrFun hgD 1
      have h2 : g 1 + g 2 + g 5 = 0 := by simpa [zD] using congrFun hgD 2
      have h3 : g 3 + g 4 + g 5 = 0 := by simpa [zD] using congrFun hgD 3
      fin_cases j <;> simp [mulZ2, w44Lemma611Matrix] <;>
        first | linear_combination h3 | linear_combination h2 | linear_combination h1 | linear_combination h0
    obtain ⟨Γ, η, hΓI, hηD, hΓhi, hΓ0, hΓg, hΓ1⟩ := exists_K3_lift t S hrows hM4 (mulZ2 j g) huK3
    refine ⟨η, hηD, ?_⟩
    have hc_not : (zVar j, 0) ∉ w44Stratum t := by fin_cases t <;> fin_cases j <;> decide
    let Cj : HomogPoly (K := ℂ) 7 3 := Pi.single (arcIndex (zVar j, 0)) (1 : ℂ) + tail (zVar j, 0)
    have hCjI : Cj ∈ S.fullI 3 := hrel (zVar j, 0) hc_not
    let Ccorr : HomogPoly (K := ℂ) 7 5 :=
      ∑ k : Fin 4, derivZ j g k • mulCoordinate 0 (mulCoordinate (zVar k) Cj)
    have hCcorrI : Ccorr ∈ S.fullI 5 :=
      Submodule.sum_mem _ fun k _ => (S.fullI 5).smul_mem _
        (S.fullGraded 4 0 _ (S.fullGraded 3 (zVar k) Cj hCjI))
    let X : HomogPoly (K := ℂ) 7 5 := mulCoordinate 0 Γ - mulCoordinate (zVar j) K + Ccorr
    have hXI : X ∈ S.fullI 5 :=
      (S.fullI 5).add_mem ((S.fullI 5).sub_mem (S.fullGraded 4 0 Γ hΓI)
        (S.fullGraded 4 (zVar j) K hKI.1)) hCcorrI
    have hCcorr_eval : ∀ a : OrderedExp 7 5, levels t 5 ≤ weight t (exponentVector a) →
        Ccorr a = ∑ k : Fin 4, derivZ j g k *
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) a := by
      intro a ha
      dsimp only [Ccorr, Cj]
      rw [Finset.sum_apply]; apply sum_congr rfl; intro k _
      rw [Pi.smul_apply, smul_eq_mul, map_add, map_add, mulCoordinate_single, mulCoordinate_single,
        Pi.add_apply]
      have htail0 : mulCoordinate 0 (mulCoordinate (zVar k) (tail (zVar j, 0))) a = 0 := by
        simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
        exact sum_eq_zero fun b _ => by
          split_ifs with hba
          · exact sum_eq_zero fun c _ => by
              split_ifs with hcb
              · by_contra hne
                obtain ⟨s, hs, rfl, hncov⟩ := hadm (zVar j, 0) hc_not c hne
                have hgam := admissible_tail_gamma t (zVar j) (by dsimp [zVar]; omega) s hs hncov
                have hwt_c : weight t (exponentVector (arcIndex s)) < levels t 7 := by
                  rw [arcIndex_vector]; change weight t (w44Exponent s) < levels t 7
                  rw [weight_arc]; exact hgam
                have hwt_a : weight t (exponentVector a) =
                    weight t (exponentVector (arcIndex s)) + w44Weights t 3 + w44Weights t 0 := by
                  rw [← hba, ← hcb]
                  change weight t (times (times (exponentVector (arcIndex s)) (zVar k)) 0) = _
                  rw [weight_times, weight_times, z_weight t (zVar k) (by dsimp [zVar]; omega)]
                have hlev : levels t 5 = levels t 7 + w44Weights t 3 + w44Weights t 0 := by
                  fin_cases t <;> decide
                omega
              · rfl
          · rfl
      rw [htail0, add_zero]
    have hL4_0 : levels t 4 = levels t 0 + w44Weights t 0 := by fin_cases t <;> decide
    have hL5_1 : levels t 5 = levels t 1 + w44Weights t 0 := by fin_cases t <;> decide
    have hΓ0_eval : ∀ a : OrderedExp 7 5, levels t 5 < weight t (exponentVector a) →
        mulCoordinate 0 Γ a = if weight t (exponentVector a) = levels t 4 then
          embedV3 (mulZ2 j g) a else 0 := by
      intro a ha
      split_ifs with hw4
      · exact mulCoordinate_zero_triple t Γ (mulZ2 j g) a hΓ0 hw4
      · simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
        exact sum_eq_zero fun b _ => by
          split_ifs with hba
          · subst a
            have hwt : weight t (exponentVector (mulExponent 0 b)) =
                weight t (exponentVector b) + w44Weights t 0 := by
              change weight t (times (exponentVector b) 0) = _; exact weight_times t _ 0
            by_cases hlt : weight t (exponentVector b) < levels t 0
            · exact hΓg b (by omega) hlt
            · exact hΓhi b (by omega)
          · rfl
    have hmz := mul_z_normalForm_weights t K hKN hKle j
    have hcorr_wt (k : Fin 4) :
        weight t (exponentVector (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0))))) = levels t 4 := by
      fin_cases t <;> fin_cases j <;> fin_cases k <;> decide
    have hX_le : ∀ a : OrderedExp 7 5, levels t 5 < weight t (exponentVector a) → X a = 0 := by
      intro a ha
      simp only [X, Pi.add_apply, Pi.sub_apply]
      rw [hΓ0_eval a ha, hCcorr_eval a ha.le]
      by_cases hw4 : weight t (exponentVector a) = levels t 4
      · rw [ite_eq_left hw4, hmz.2.1 a hw4, mul_z_topQuartic_identity j g a]; ring
      · rw [ite_eq_right hw4]
        have hkz : mulCoordinate (zVar j) K a = 0 := by
          by_cases hgt : levels t 4 < weight t (exponentVector a)
          · exact hmz.1 a hgt
          · exact hmz.2.2.1 a ha (by omega)
        have hcc0 : (∑ k : Fin 4, derivZ j g k *
            (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) a) = 0 :=
          sum_eq_zero fun k _ => by
            have hne : a ≠ mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0))) :=
              fun h => hw4 (h ▸ hcorr_wt k)
            simp [Pi.single_eq_of_ne hne]
        rw [hkz, hcc0]; ring
    apply isTopWeight_strip_inC t S hrows (by decide : 4 ≤ 5) X hXI hX_le (embedKprime (η - mulZ1 j ν))
    · intro a ha hnc
      simp only [X, Pi.add_apply, Pi.sub_apply]
      rw [mulCoordinate_zero_pair t Γ η a hΓ1 ha, hmz.2.2.2 a ha hnc,
        mul_z_primeQuartic_nonInC t j ν a hnc, hCcorr_eval a ha.ge]
      have h54 : levels t 5 ≠ levels t 4 := by fin_cases t <;> decide
      have hcc0 : (∑ k : Fin 4, derivZ j g k *
          (Pi.single (mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0)))) (1 : ℂ) : HomogPoly (K := ℂ) 7 5) a) = 0 :=
        sum_eq_zero fun k _ => by
          have hne : a ≠ mulExponent 0 (mulExponent (zVar k) (arcIndex (zVar j, 0))) :=
            fun h => h54 (ha.symm.trans (h ▸ hcorr_wt k))
          simp [Pi.single_eq_of_ne hne]
      rw [hcc0, add_zero]
      simp [embedKprime, Finset.sum_apply, sub_smul, sum_sub_distrib]
    · intro a _ hinc
      rw [embedKprime, Finset.sum_apply]
      exact sum_eq_zero fun p _ => by
        have hne : a ≠ primeQuinticExp p := fun h =>
          ((mem_N_iff t 2 _).mp (primeQuinticExp_mem_N t p)).2.2 (h ▸ hinc)
        simp [hne]
  choose η hηD hηK using hstep3
  have hrank : (w44Lemma611Matrix (g + zL ν)).rank ≤ 1 := by
    have hmap_dim : Module.finrank ℂ ((Kprime t S).map zD) ≤ 1 := by
      have hdom := LinearMap.finrank_range_add_finrank_ker (zD.domRestrict (Kprime t S))
      have hker_le : LinearMap.ker zD ≤ Kprime t S := ker_zD_le_Kprime t S hrows hM4
      have hker_dim : Module.finrank ℂ (LinearMap.ker (zD.domRestrict (Kprime t S))) = 2 := by
        have heq : LinearMap.ker (zD.domRestrict (Kprime t S)) =
            (LinearMap.ker zD).comap (Kprime t S).subtype := rfl
        rw [heq, (Submodule.comapSubtypeEquivOfLe hker_le).finrank_eq, finrank_ker_zD]
      have hrange_eq : LinearMap.range (zD.domRestrict (Kprime t S)) = (Kprime t S).map zD := by
        ext x; simp
      have hkp3 := finrank_Kprime_le_three t S hrows h5
      rw [hrange_eq, hker_dim] at hdom
      omega
    refine (matrix_rank_le_finrank_of_rows_mem (w44Lemma611Matrix (g + zL ν))
      ((Kprime t S).map zD) ?_).trans hmap_dim
    intro j
    refine ⟨-(η j - mulZ1 j ν), (Kprime t S).neg_mem (hηK j), ?_⟩
    rw [map_neg, map_sub, hηD j, zD_mulZ1 j ν]
    funext T; fin_cases j <;> fin_cases T <;>
      simp [mulZ2, w44Lemma611Matrix] <;> ring
  exact syzygy_contradiction zL zD zD_comp_zL_inj g ν hgne hgD hrank

/-- W44 Proposition 6.2: no prime quartic `y₀² y₂ z_p` belongs to `deletions t (initialExponents_t t S) 1`. -/
public theorem weighted_primeQuartic_excluded (t : Fin 5)
    (S : SaturatedTheoremKData 7 45) (hrows : RestrictedRows t S)
    (h5 : 38 ≤ moduleDimension S 5)
    (m : Exponent) (hm : m ∈ deletions t (initialExponents_t t S) 1)
    (hprime : m ∈ primeQuartics) : False := by
  classical
  have hM4 := weighted_quartic_dimension_eq_24 t S hrows h5
  have hprime_mem : ∃ k₀ : Fin 4, exponentVector (primeQuarticExp k₀) = m := by
    have : primeQuartics = (univ : Finset (Fin 4)).image (fun k => exponentVector (primeQuarticExp k)) := by
      decide +kernel
    rw [this] at hprime; obtain ⟨k₀, _, hk₀⟩ := mem_image.mp hprime; exact ⟨k₀, hk₀⟩
  obtain ⟨k₀, rfl⟩ := hprime_mem
  obtain ⟨K, hKI, hKN, hKle', hKk₀⟩ := exists_quartic_normalForm t S hrows (primeQuarticExp k₀)
    ((mem_deletions _ _ _ _).mp hm).1 ((mem_deletions _ _ _ _).mp hm).2
  have hKle3 : ∀ b, levels t 3 < weight t (exponentVector b) → K b = 0 := by
    simpa only [primeQuarticExp_weight t k₀] using hKle'
  have hKle2 : ∀ b, levels t 2 < weight t (exponentVector b) → K b = 0 :=
    fun b hb => hKle3 b ((show levels t 3 ≤ levels t 2 by fin_cases t <;> decide).trans_lt hb)
  let ν : Fin 4 → ℂ := fun k => K (primeQuarticExp k)
  have hνne : ν ≠ 0 := fun h => hKk₀ (congrFun h k₀)
  have hmul_mem (j : Fin 4) : mulZ1 j ν ∈ Kprime t S := by
    have hmz := mul_z_normalForm_weights t K hKN hKle2 j
    have hle5 : ∀ a : OrderedExp 7 5, levels t 5 < weight t (exponentVector a) →
        mulCoordinate (zVar j) K a = 0 := by
      intro a ha
      simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
      exact sum_eq_zero fun b _ => by
        split_ifs with hba
        · subst a
          have hwt : weight t (exponentVector (mulExponent (zVar j) b)) =
              weight t (exponentVector b) + w44Weights t 3 := by
            change weight t (times (exponentVector b) (zVar j)) = _
            rw [weight_times, z_weight t (zVar j) (by dsimp [zVar]; omega)]
          have hL5 : levels t 5 = levels t 3 + w44Weights t 3 := by fin_cases t <;> decide
          exact hKle3 b (by omega)
        · rfl
    apply isTopWeight_strip_inC t S hrows (by decide : 4 ≤ 5) (mulCoordinate (zVar j) K)
      (S.fullGraded 4 (zVar j) K hKI.1) hle5 (embedKprime (mulZ1 j ν))
    · intro a ha hnc
      rw [hmz.2.2.2 a ha hnc, mul_z_primeQuartic_nonInC t j ν a hnc]
    · intro a _ hinc
      rw [embedKprime, Finset.sum_apply]
      exact sum_eq_zero fun p _ => by
        have hne : a ≠ primeQuinticExp p := fun h =>
          ((mem_N_iff t 2 _).mp (primeQuinticExp_mem_N t p)).2.2 (h ▸ hinc)
        simp [hne]
  have hker := ker_zD_le_Kprime t S hrows hM4
  have hrows_mem : ∀ i : Fin 6, w44Lemma621Matrix ν i ∈ Kprime t S := by
    intro i; fin_cases i
    · have : w44Lemma621Matrix ν 0 = g0Vec := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, g0Vec]
      change w44Lemma621Matrix ν 0 ∈ Kprime t S
      rw [this]; exact hker (by rw [ker_zD_eq_span]; exact Submodule.subset_span (by simp))
    · have : w44Lemma621Matrix ν 1 = h0Vec := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, h0Vec]
      change w44Lemma621Matrix ν 1 ∈ Kprime t S
      rw [this]; exact hker (by rw [ker_zD_eq_span]; exact Submodule.subset_span (by simp))
    · have : w44Lemma621Matrix ν 2 = mulZ1 0 ν := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, mulZ1]
      change w44Lemma621Matrix ν 2 ∈ Kprime t S
      rw [this]; exact hmul_mem 0
    · have : w44Lemma621Matrix ν 3 = mulZ1 1 ν := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, mulZ1]
      change w44Lemma621Matrix ν 3 ∈ Kprime t S
      rw [this]; exact hmul_mem 1
    · have : w44Lemma621Matrix ν 4 = mulZ1 2 ν := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, mulZ1]
      change w44Lemma621Matrix ν 4 ∈ Kprime t S
      rw [this]; exact hmul_mem 2
    · have : w44Lemma621Matrix ν 5 = mulZ1 3 ν := by funext k; fin_cases k <;> simp [w44Lemma621Matrix, mulZ1]
      change w44Lemma621Matrix ν 5 ∈ Kprime t S
      rw [this]; exact hmul_mem 3
  have hle3 : (w44Lemma621Matrix ν).rank ≤ 3 :=
    (matrix_rank_le_finrank_of_rows_mem (w44Lemma621Matrix ν) (Kprime t S) hrows_mem).trans
      (finrank_Kprime_le_three t S hrows h5)
  have hge4 := w44_lemma621_dim_ge_four (by norm_num : (2 : ℂ) ≠ 0) ν hνne
  omega

/-- W44 Theorem 6.4: every restricted cell is excluded under `38 ≤ moduleDimension S 5`. -/
public theorem restricted_cell_excluded (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (h5 : 38 ≤ moduleDimension S 5) : False := by
  have hM4 := weighted_quartic_dimension_eq_24 t S hrows h5
  have hM5 := (quintic_dimensions S h5).1
  have hdel4 := weighted_deletion_balance t S hrows 1
  have hdel5 := weighted_deletion_balance t S hrows 2
  change (N t 1).card - (deletions t (initialExponents_t t S) 1).card = moduleDimension S 4 at hdel4
  change (N t 2).card - (deletions t (initialExponents_t t S) 2).card = moduleDimension S 5 at hdel5
  have hcap5 := quintic_capacities t
  have hL := initialExponents_t_upperClosed t S
  have hU4 : ∀ u ∈ U 0, u ∈ initialExponents_t t S :=
    U_subset_initialExponents_t t S hrows 0 (quartic_sup_Q_eq_apolar S hM4)
  have hcard5 : (deletions t (initialExponents_t t S) 2).card = quinticBudget t := by
    have : quinticBudget t = (![49, 47, 46, 47, 46] : Fin 5 → ℕ) t - 38 := by
      fin_cases t <;> decide
    omega
  have hbudget : (standardShadow t (deletions t (initialExponents_t t S) 1) ∪
      standardShadow t (U 0)).card ≤ quinticBudget t := by
    rw [← hcard5]
    exact shadow_union_budget t (initialExponents_t t S) hL 1 _ (U 0)
      (fun u hu => total_of_mem_N t 1 u ((mem_deletions _ _ _ _).mp hu).1)
      (by decide +kernel)
      (fun u hu => ((mem_deletions _ _ _ _).mp hu).2) hU4
  exact quartic_deletion_excluded t (deletions t (initialExponents_t t S) 1)
    (fun m hm => ((mem_deletions _ _ _ _).mp hm).1) (by omega) hbudget
    (fun m hm hbin => weighted_binary_saturation_exclusion t S hrows m hbin
      (total_of_mem_N t 1 m ((mem_deletions _ _ _ _).mp hm).1)
      ((mem_deletions _ _ _ _).mp hm).2)
    (weighted_topQuartic_excluded t S hrows h5)
    (weighted_primeQuartic_excluded t S hrows h5)

end SyzygyExclusion

/-! ## 5. Cell-switching descent and full-row exclusion (W44 Thm 7.1) -/
section CellSwitchingDescent

private theorem w44CubicLT_iff_ord_t (t : Fin 5) (s c : W44Arc) :
    w44CubicLT t s c ↔ (ord_t t 3).lt (arcIndex s) (arcIndex c) := by
  rw [ord_t_lt_iff]
  change (w44Weight t s < w44Weight t c ∨ w44Weight t s = w44Weight t c ∧
      ∃ i : Fin 7, w44Exponent s i < w44Exponent c i ∧
        ∀ j : Fin 7, j < i → w44Exponent s j = w44Exponent c j) ↔
    weight t (w44Exponent s) < weight t (w44Exponent c) ∨
      weight t (w44Exponent s) = weight t (w44Exponent c) ∧
        toLex (fun i => ((arcIndex s).1 i : ℕ)) < toLex (fun i => ((arcIndex c).1 i : ℕ))
  rw [weight_arc, weight_arc]
  apply or_congr Iff.rfl
  apply and_congr Iff.rfl
  constructor
  · rintro ⟨i, hlt, heq⟩; exact ⟨i, heq, hlt⟩
  · rintro ⟨i, heq, hlt⟩; exact ⟨i, hlt, heq⟩

private theorem mem_cellGraph_row {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V) (S : Finset ι)
    (τ : ι → ι → K) (c : ι) (hc : c ∉ S) :
    e c - ∑ s ∈ S, τ c s • e s ∈ cellGraph e S τ := by
  classical
  exact Submodule.subset_span (Finset.mem_image.mpr ⟨c, by simpa only [Finset.mem_compl] using hc, rfl⟩)

private theorem cellGraph_le_of_rows {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V) (S : Finset ι)
    (τ : ι → ι → K) (M : Submodule K V)
    (h : ∀ c ∉ S, e c - ∑ s ∈ S, τ c s • e s ∈ M) :
    cellGraph e S τ ≤ M := by
  classical
  rw [cellGraph, Submodule.span_le]
  intro x hx
  rw [Finset.mem_coe, Finset.mem_image] at hx
  rcases hx with ⟨c, hc, rfl⟩
  exact h c (Finset.mem_compl.mp hc)

private theorem restrictedRows_of_cellGraph (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (τ : W44Arc → W44Arc → ℂ)
    (hI : cubicK S = cellGraph cubicArcBasis (w44Stratum t) τ)
    (hzero : ∀ c s, w44Covered t c s → τ c s = 0) :
    RestrictedRows t S := by
  classical
  refine ⟨fun c => -∑ s ∈ w44Stratum t, τ c s • Pi.single (arcIndex s) (1 : ℂ), ?_, ?_, ?_⟩
  · intro c hc
    have hmem : cubicArcBasis c - ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s ∈ cubicK S := by
      rw [hI]; exact mem_cellGraph_row cubicArcBasis (w44Stratum t) τ c hc
    have hval : ((cubicArcBasis c - ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s : Q (K := ℂ) 7 3) :
        HomogPoly (K := ℂ) 7 3) ∈ S.fullI 3 := hmem.1
    have heq : ((cubicArcBasis c - ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s : Q (K := ℂ) 7 3) :
        HomogPoly (K := ℂ) 7 3) =
        Pi.single (arcIndex c) (1 : ℂ) + -∑ s ∈ w44Stratum t, τ c s • Pi.single (arcIndex s) (1 : ℂ) := by
      simp [cubicArcBasis_apply, arcVector, sub_eq_add_neg]
    exact heq ▸ hval
  · intro c hc b hb
    dsimp only at hb
    rw [Pi.neg_apply, Finset.sum_apply] at hb
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply, neg_ne_zero] at hb
    have hex : ∃ s ∈ w44Stratum t, τ c s * (if b = arcIndex s then (1 : ℂ) else 0) ≠ 0 := by
      by_contra! hall; exact hb (sum_eq_zero hall)
    obtain ⟨s, hs, hne⟩ := hex
    have hsb : b = arcIndex s := by by_contra h; simp [h] at hne
    have hτ : τ c s ≠ 0 := by intro h; simp [h] at hne
    exact ⟨s, hs, hsb.symm, fun hcov => hτ (hzero c s hcov)⟩
  · intro c hc b hle
    by_contra hne
    dsimp only at hne
    rw [Pi.neg_apply, Finset.sum_apply] at hne
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply, neg_ne_zero] at hne
    have hex : ∃ s ∈ w44Stratum t, τ c s * (if b = arcIndex s then (1 : ℂ) else 0) ≠ 0 := by
      by_contra! hall; exact hne (sum_eq_zero hall)
    obtain ⟨s, hs, hsne⟩ := hex
    have hsb : b = arcIndex s := by by_contra h; simp [h] at hsne
    have hτ : τ c s ≠ 0 := by intro h; simp [h] at hsne
    have hlt := (w44CubicLT_iff_ord_t t s c).mp (remaining_tail_lt t τ hzero c s hc hs hτ)
    let _ := ord_t t 3
    exact not_lt_of_ge (hsb ▸ hle) hlt

private theorem exists_tau_of_isCompl (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hcomp : IsCompl (cubicK S)
      (Submodule.span ℂ (cubicArcBasis '' (↑(w44Stratum t) : Set W44Arc)))) :
    ∃ τ : W44Arc → W44Arc → ℂ, cubicK S = cellGraph cubicArcBasis (w44Stratum t) τ := by
  classical
  let W := Submodule.span ℂ (cubicArcBasis '' (↑(w44Stratum t) : Set W44Arc))
  have hex (c : W44Arc) : ∃ k ∈ cubicK S, ∃ w ∈ W, k + w = cubicArcBasis c := by
    have ht : cubicArcBasis c ∈ cubicK S ⊔ W := hcomp.codisjoint.eq_top.symm ▸ trivial
    exact Submodule.mem_sup.mp ht
  choose k hk w hw hkw using hex
  let τ : W44Arc → W44Arc → ℂ := fun c s => cubicArcBasis.repr (w c) s
  have hw_eq (c : W44Arc) : w c = ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s := by
    have hmem : ∀ v ∈ W, v = ∑ s ∈ w44Stratum t, cubicArcBasis.repr v s • cubicArcBasis s := by
      intro v hv
      induction hv using Submodule.span_induction with
      | mem x hx =>
        obtain ⟨s, hs, rfl⟩ := hx
        rw [sum_eq_single s]
        · simp [Module.Basis.repr_self]
        · intro s' _ hne; simp [Module.Basis.repr_self, Finsupp.single_eq_of_ne hne]
        · intro h; exact (h hs).elim
      | zero => simp
      | add x y _ _ hx hy =>
        conv_lhs => rw [hx, hy]
        simp [map_add, add_smul, sum_add_distrib]
      | smul r x _ hx =>
        conv_lhs => rw [hx]
        simp [map_smul, mul_smul, smul_sum]
    exact hmem (w c) (hw c)
  have hle : cellGraph cubicArcBasis (w44Stratum t) τ ≤ cubicK S := by
    apply cellGraph_le_of_rows
    intro c _
    have : cubicArcBasis c - ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s = k c := by
      rw [← hw_eq c, ← hkw c, add_sub_cancel_right]
    exact this ▸ hk c
  have htop : cellGraph cubicArcBasis (w44Stratum t) τ ⊔ W = ⊤ := by
    apply top_unique
    rw [← cubicArcBasis.span_eq, Submodule.span_le]
    rintro _ ⟨c, rfl⟩
    change cubicArcBasis c ∈ cellGraph cubicArcBasis (w44Stratum t) τ ⊔ W
    by_cases hc : c ∈ w44Stratum t
    · exact Submodule.mem_sup_right (Submodule.subset_span ⟨c, hc, rfl⟩)
    · have h1 : cubicArcBasis c - ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s ∈
          cellGraph cubicArcBasis (w44Stratum t) τ :=
        mem_cellGraph_row cubicArcBasis (w44Stratum t) τ c hc
      have h2 : ∑ s ∈ w44Stratum t, τ c s • cubicArcBasis s ∈ W :=
        Submodule.sum_mem _ fun s hs => W.smul_mem _ (Submodule.subset_span ⟨s, hs, rfl⟩)
      have h3 := (cellGraph cubicArcBasis (w44Stratum t) τ ⊔ W).add_mem
        (Submodule.mem_sup_left h1) (Submodule.mem_sup_right h2)
      simpa only [sub_add_cancel] using h3
  refine ⟨τ, (Submodule.eq_of_le_of_finrank_le hle ?_).symm⟩
  have h1 := Submodule.finrank_sup_add_finrank_inf_eq (cubicK S) W
  rw [hcomp.codisjoint.eq_top, hcomp.disjoint.eq_bot, finrank_bot, add_zero] at h1
  have h2 := Submodule.finrank_sup_add_finrank_inf_eq (cellGraph cubicArcBasis (w44Stratum t) τ) W
  rw [htop] at h2
  have hinf : (cellGraph cubicArcBasis (w44Stratum t) τ ⊓ W) = ⊥ :=
    le_bot_iff.mp ((inf_le_inf_right W hle).trans hcomp.disjoint.eq_bot.le)
  rw [hinf, finrank_bot, add_zero] at h2
  omega

private theorem unpermute_cell (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (p : Equiv.Perm (Fin 7))
    (hcomp : IsCompl (cubicK S)
      (Submodule.span ℂ (cubicArcBasis ''
        (↑((w44Stratum t).image fun a => (p a.1, p a.2)) : Set W44Arc)))) :
    IsCompl (cubicK (permuteData p.symm S))
      (Submodule.span ℂ (cubicArcBasis '' (↑(w44Stratum t) : Set W44Arc))) := by
  classical
  have hspan_map (A : Finset W44Arc) :
      (Submodule.span ℂ (cubicArcBasis '' (↑A : Set W44Arc))).map (Q (K := ℂ) 7 3).subtype =
        coordinateSpace (K := ℂ) (A.image arcIndex) := by
    apply le_antisymm
    · rw [Submodule.map_span, Submodule.span_le]
      rintro _ ⟨_, ⟨e, he, rfl⟩, rfl⟩
      rw [cubicArcBasis_apply]
      exact single_mem_coord _ _ (mem_image.mpr ⟨e, he, rfl⟩)
    · intro q hq
      have hq_sum : q = ∑ a ∈ A.image arcIndex, q a • Pi.single a (1 : ℂ) := by
        funext b; rw [Finset.sum_apply]; simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
        by_cases hb : b ∈ A.image arcIndex
        · rw [sum_eq_single b]
          · simp
          · intro a _ hne; simp [hne.symm]
          · intro h; exact (h hb).elim
        · rw [hq b hb]; symm; exact sum_eq_zero fun a ha => by
            simp [show b ≠ a from fun h => hb (h.symm ▸ ha)]
      rw [hq_sum]
      refine Submodule.sum_mem _ fun a ha => Submodule.smul_mem _ _ ?_
      obtain ⟨e, he, rfl⟩ := mem_image.mp ha
      exact ⟨cubicArcBasis e, Submodule.subset_span ⟨e, he, rfl⟩, by simp [cubicArcBasis_apply, arcVector]⟩
  have hcubicK_map (T : SaturatedTheoremKData 7 45) :
      (cubicK T).map (Q (K := ℂ) 7 3).subtype = T.fullI 3 ⊓ Q (K := ℂ) 7 3 :=
    Submodule.map_comap_eq_of_le (by simp)
  let U := ((w44Stratum t).image fun a => (p a.1, p a.2)).image arcIndex
  have hdisj_amb : Disjoint (S.fullI 3 ⊓ Q (K := ℂ) 7 3) (coordinateSpace (K := ℂ) U) := by
    rw [← hcubicK_map S, ← hspan_map, disjoint_iff,
      ← Submodule.map_inf _ (Q (K := ℂ) 7 3).injective_subtype,
      hcomp.disjoint.eq_bot, Submodule.map_bot]
  have hsup_amb : (S.fullI 3 ⊓ Q (K := ℂ) 7 3) ⊔ coordinateSpace (K := ℂ) U = Q (K := ℂ) 7 3 := by
    rw [← hcubicK_map S, ← hspan_map, ← Submodule.map_sup, hcomp.codisjoint.eq_top,
      Submodule.map_top, Submodule.range_subtype]
  have hpc := permuteData_complement p.symm S 3 U hdisj_amb hsup_amb
  have himg : U.image (permuteExponent p.symm 3) = (w44Stratum t).image arcIndex := by
    ext b; simp only [U, mem_image]
    constructor
    · rintro ⟨_, ⟨_, ⟨a, ha, rfl⟩, rfl⟩, rfl⟩
      refine ⟨a, ha, ?_⟩
      apply Subtype.ext; funext i; apply Fin.ext
      change (if i = a.1 then 2 else 0) + (if i = a.2 then 1 else 0) =
        (if p i = p a.1 then 2 else 0) + (if p i = p a.2 then 1 else 0)
      simp
    · rintro ⟨a, ha, rfl⟩
      refine ⟨arcIndex (p a.1, p a.2), ⟨(p a.1, p a.2), ⟨a, ha, rfl⟩, rfl⟩, ?_⟩
      apply Subtype.ext; funext i; apply Fin.ext
      change (if p i = p a.1 then 2 else 0) + (if p i = p a.2 then 1 else 0) =
        (if i = a.1 then 2 else 0) + (if i = a.2 then 1 else 0)
      simp
  rw [himg] at hpc
  have hsub_inj := (Q (K := ℂ) 7 3).injective_subtype
  constructor
  · rw [disjoint_iff]
    apply le_antisymm _ bot_le
    intro x hx
    have h0 : (x : HomogPoly (K := ℂ) 7 3) = 0 := by
      have hm1 : (x : HomogPoly (K := ℂ) 7 3) ∈ (permuteData p.symm S).fullI 3 ⊓ Q (K := ℂ) 7 3 :=
        (hcubicK_map (permuteData p.symm S)) ▸ ⟨x, hx.1, rfl⟩
      have hm2 : (x : HomogPoly (K := ℂ) 7 3) ∈ coordinateSpace (K := ℂ) ((w44Stratum t).image arcIndex) :=
        (hspan_map (w44Stratum t)) ▸ ⟨x, hx.2, rfl⟩
      have hbot : (x : HomogPoly (K := ℂ) 7 3) ∈ (⊥ : Submodule ℂ (HomogPoly (K := ℂ) 7 3)) :=
        hpc.1.eq_bot ▸ ⟨hm1, hm2⟩
      exact hbot
    exact Subtype.ext h0
  · rw [codisjoint_iff]
    apply top_unique
    intro x _
    have hxQ : (x : HomogPoly (K := ℂ) 7 3) ∈
        ((permuteData p.symm S).fullI 3 ⊓ Q (K := ℂ) 7 3) ⊔
          coordinateSpace (K := ℂ) ((w44Stratum t).image arcIndex) :=
      hpc.2.symm ▸ x.property
    rw [← hcubicK_map, ← hspan_map, ← Submodule.map_sup] at hxQ
    obtain ⟨y, hy, hyx⟩ := hxQ
    exact (hsub_inj hyx) ▸ hy

/-- W44 Theorem 7.1: all five open cells are excluded under `38 ≤ moduleDimension S 5`. -/
public theorem five_open_cells_excluded (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5)
    (hcell : PermutedCell cubicArcBasis (cubicK S) t) : False := by
  suffices ∀ n : ℕ, ∀ t : Fin 5, t.val = n → ∀ S : SaturatedTheoremKData 7 45,
      38 ≤ moduleDimension S 5 → PermutedCell cubicArcBasis (cubicK S) t → False from
    this t.val t rfl S h5 hcell
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro t ht S h5 ⟨p, hcomp⟩
    let T := permuteData p.symm S
    have h5T : 38 ≤ moduleDimension T 5 := by rwa [permuteData_moduleDimension]
    have hcompT := unpermute_cell t S p hcomp
    obtain ⟨τ, hτ⟩ := exists_tau_of_isCompl t T hcompT
    have hzero : ∀ c s, w44Covered t c s → τ c s = 0 :=
      covered_tails_vanish_of_earlier_excluded cubicArcBasis (cubicK T) t τ hτ
        (fun u hu hcellU => ih u.val (by omega) u rfl T h5T hcellU)
    have hrows := restrictedRows_of_cellGraph t T τ hτ hzero
    exact restricted_cell_excluded t T hrows h5T

/-- Final W44 Full-Row Exclusion: under `38 ≤ moduleDimension S 5`, no full row can occur. -/
public theorem extracted_no_fullRow_of_M5 (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5) :
    ¬ (7 ∈ rowProfile (initialQExponents S)) := by
  intro hfull
  obtain ⟨t, hcell⟩ := fullRow_implies_five_open_cells S
    (SexticSevenProfile64Kill.exists_full_row _ hfull)
  exact five_open_cells_excluded t S h5 hcell

/-- Corollary matching the three-triple pinch output directly. -/
public theorem fullRow_excluded_of_three_triple_pinch (S : SaturatedTheoremKData 7 45)
    (hpinch : (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (12, 14, 6) ∨
      (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (13, 14, 6) ∨
      (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (14, 14, 6)) :
    ¬ (7 ∈ rowProfile (initialQExponents S)) := by
  have hb5 : idealDimension S 5 = 14 := by
    rcases hpinch with h | h | h <;> exact congrArg (fun x : ℕ × ℕ × ℕ => x.2.1) h
  have hM5 : 38 ≤ moduleDimension S 5 := by
    have h := (extracted_rank45_dimensions S).2.2.1; omega
  exact extracted_no_fullRow_of_M5 S hM5

end CellSwitchingDescent

end WaringEsymm4.SexticSevenW44SyzygyClosure
