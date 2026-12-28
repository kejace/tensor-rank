module

public import WaringEsymm4.OddBorderRankSealed

/-!
Explicit signed ballot witnesses identify the actual squarefree apolar leading
family. Extending the extracted finite monomial pieces by divisibility then
supplies the normalized-growth argument for the unconditional odd-degree bound.
-/

@[expose] public section
namespace WaringEsymm4
open BorderApolarity
open scoped Classical
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
attribute [local instance 2000] expDegLinearOrder

private def sf {n d : ℕ} (hd : 1 ≤ d) (S : Finset (Fin n)) (hc : S.card = d) :
    OrderedExp n d := ((squarefreeExpEquivKSub hd).symm ⟨S, hc⟩).1

private theorem sf_val {n d : ℕ} (hd : 1 ≤ d) (S : Finset (Fin n))
    (hc : S.card = d) (i : Fin n) : ( (sf hd S hc).1 i : ℕ) = if i ∈ S then 1 else 0 := by
  simp only [sf, squarefreeExpEquivKSub, Equiv.symm, Equiv.coe_fn_mk]
  split_ifs <;> rfl

private theorem sf_squarefree {n d : ℕ} (hd : 1 ≤ d) (S : Finset (Fin n))
    (hc : S.card = d) : isSquarefreeExp (sf hd S hc) :=
  ((squarefreeExpEquivKSub hd).symm ⟨S, hc⟩).2

private theorem sf_support {n d : ℕ} (hd : 1 ≤ d) (S : Finset (Fin n))
    (hc : S.card = d) : exponentSupport (sf hd S hc) = S := by
  ext i
  simp [exponentSupport, sf_val]

private theorem contraction_entry {n D d q : ℕ} (h : d + q = D)
    (α : OrderedExp n d) (β : OrderedExp n q) :
    (∏ i, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (MvPolynomial.esymm (Fin n) ℂ D).coeff
        (expDegToFinsupp α + expDegToFinsupp β) =
      if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i, ((α.1 i : ℕ) + (β.1 i : ℕ))) = D := by
    rw [Finset.sum_add_distrib, α.2, β.2, h]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  split_ifs with hp
  · rw [mul_one]
    apply Finset.prod_eq_one
    intro i _
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hp i) with hi | hi <;> simp [hi]
  · exact mul_zero _

private theorem sf_entry {n D d q : ℕ} (h : d + q = D) (hd : 1 ≤ d)
    (S : Finset (Fin n)) (hc : S.card = d) (β : OrderedExp n q)
    (hb : isSquarefreeExp β) :
    (∏ i, ((((sf hd S hc).1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (MvPolynomial.esymm (Fin n) ℂ D).coeff
        (expDegToFinsupp (sf hd S hc) + expDegToFinsupp β) =
      if Disjoint S (exponentSupport β) then 1 else 0 := by
  rw [contraction_entry h]
  congr 1
  rw [Finset.disjoint_left]
  simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and, sf_val]
  apply propext
  constructor
  · intro hh i hi he
    have := hh i
    simp [hi, he] at this
  · intro hh i
    have := hb i
    by_cases hi : i ∈ S
    · have := hh hi
      simp only [hi, ite_true]
      omega
    · simp only [hi, ite_false, zero_add]
      assumption

set_option allowUnsafeReducibility true in
attribute [local semireducible] OrderedExp

section Pairing
variable {n d m : ℕ} (hd : 1 ≤ d) (S : Finset (Fin n)) (hc : S.card = d)
  (a b : Fin m → Fin n) (ha : Function.Injective a) (hb : Function.Injective b)
  (haS : ∀ j, a j ∈ S) (hbS : ∀ j, b j ∉ S)

private noncomputable def choiceExp (T : Finset (Fin m)) : OrderedExp n d :=
  sf hd (pairedChoiceSupport (S \ Finset.univ.image a) a b T)
    ((pairedChoiceSupport_card S a b ha hb haS hbS T).trans hc)

/-- Signed expansion of the paired squarefree differences. -/
private noncomputable def ballotWitness : HomogPoly (K := ℂ) n d :=
  ∑ T : Finset (Fin m), (-1 : ℂ) ^ T.card •
    Pi.single (choiceExp hd S hc a b ha hb haS hbS T) 1

include haS in
private theorem choice_empty : pairedChoiceSupport (S \ Finset.univ.image a) a b ∅ = S := by
  have hs : Finset.univ.image a ⊆ S := by
    intro x hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hx
    exact haS j
  simp [pairedChoiceSupport, Finset.sdiff_union_of_subset hs]

include ha haS hbS in
private theorem left_mem_choice (T : Finset (Fin m)) (j : Fin m) :
    a j ∈ pairedChoiceSupport (S \ Finset.univ.image a) a b T ↔ j ∉ T := by
  simp only [pairedChoiceSupport, Finset.mem_union, Finset.mem_sdiff, Finset.mem_image,
    Finset.mem_univ, true_and]
  constructor
  · rintro (⟨_, hn⟩ | ⟨i, hi⟩)
    · exact False.elim (hn ⟨j, rfl⟩)
    · split_ifs at hi with h
      · exact False.elim (hbS i (hi.symm ▸ haS j))
      · exact ha hi ▸ h
  · intro hj
    exact Or.inr ⟨j, by simp [hj]⟩

private theorem choice_le (hab : ∀ j, a j < b j) (T : Finset (Fin m)) :
    choiceExp hd S hc a b ha hb haS hbS T ≤ sf hd S hc := by
  apply le_of_not_gt
  intro hlt
  change Pi.Lex (· < ·) (· < ·) _ _ at hlt
  obtain ⟨i, heq, hlt⟩ := hlt
  simp only [choiceExp, sf_val] at heq hlt
  change (if i ∈ S then (1 : ℕ) else 0) <
    (if i ∈ pairedChoiceSupport (S \ Finset.univ.image a) a b T then 1 else 0) at hlt
  have hiS : i ∉ S := by
    intro hi
    simp only [hi, ite_true] at hlt
    split_ifs at hlt <;> omega
  have hiC : i ∈ pairedChoiceSupport (S \ Finset.univ.image a) a b T := by
    by_contra hi; simp [hi] at hlt
  obtain hi | hi := Finset.mem_union.mp hiC
  · exact hiS (Finset.mem_sdiff.mp hi).1
  · obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hi
    have hjT : j ∈ T := by
      by_contra hn
      simp [hn] at hj
      exact hiS (hj ▸ haS j)
    have hbi : b j = i := by simpa [hjT] using hj
    have haj : a j < i := hbi ▸ hab j
    have he := heq (a j) haj
    have hn := (left_mem_choice S a b ha haS hbS T j).not.mpr (not_not.mpr hjT)
    simp [haS j, hn] at he

private theorem witness_at : ballotWitness hd S hc a b ha hb haS hbS (sf hd S hc) = 1 := by
  classical
  unfold ballotWitness
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single ∅]
  · have he : choiceExp hd S hc a b ha hb haS hbS ∅ = sf hd S hc := by
      apply Subtype.ext
      funext i
      apply Fin.ext
      simp only [choiceExp, sf_val, choice_empty S a b haS]
    simp [he]
  · intro T _ hT
    have he : choiceExp hd S hc a b ha hb haS hbS T ≠ sf hd S hc := by
      intro he
      have hs := congrArg exponentSupport he
      simp only [choiceExp, sf_support] at hs
      obtain ⟨j, hj⟩ := Finset.nonempty_iff_ne_empty.mpr hT
      have hm := (left_mem_choice S a b ha haS hbS T j).mp (hs.symm ▸ haS j)
      exact hm hj
    simp [he]
  · simp

private theorem witness_greater (hab : ∀ j, a j < b j) (α : OrderedExp n d)
    (hα : sf hd S hc < α) : ballotWitness hd S hc a b ha hb haS hbS α = 0 := by
  classical
  unfold ballotWitness
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  apply Finset.sum_eq_zero
  intro T _
  have he : choiceExp hd S hc a b ha hb haS hbS T ≠ α := by
    intro he
    exact (not_lt_of_ge (choice_le hd S hc a b ha hb haS hbS hab T)) (he.symm ▸ hα)
  simp [he]

private theorem witness_apolar {D : ℕ} (hdD : d ≤ D) (hm : m = D - d + 1) :
    ballotWitness hd S hc a b ha hb haS hbS ∈ squarefreeApolar n D d := by
  classical
  constructor
  · intro α hα
    unfold ballotWitness
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    apply Finset.sum_eq_zero
    intro T _
    have he : choiceExp hd S hc a b ha hb haS hbS T ≠ α := by
      intro he
      obtain ⟨i, hi⟩ := hα
      have hh := sf_squarefree hd
        (pairedChoiceSupport (S \ Finset.univ.image a) a b T)
        ((pairedChoiceSupport_card S a b ha hb haS hbS T).trans hc) i
      change ((choiceExp hd S hc a b ha hb haS hbS T).1 i : ℕ) ≤ 1 at hh
      rw [he] at hh
      omega
    simp [he]
  · intro β
    have hexpand : apolarPair (ballotWitness hd S hc a b ha hb haS hbS)
        (MvPolynomial.esymm (Fin n) ℂ D) β =
        ∑ T : Finset (Fin m), (-1 : ℂ) ^ T.card *
          ((∏ i, ((((choiceExp hd S hc a b ha hb haS hbS T).1 i : ℕ) +
            (β.1 i : ℕ)).factorial : ℂ)) *
          (MvPolynomial.esymm (Fin n) ℂ D).coeff
            (expDegToFinsupp (choiceExp hd S hc a b ha hb haS hbS T) +
              expDegToFinsupp β)) := by
      simp only [apolarPair, ballotWitness, Finset.sum_apply, Pi.smul_apply,
        smul_eq_mul, Finset.sum_mul]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro T _
      simp [Pi.single_apply, mul_ite, ite_mul]
    rw [hexpand]
    by_cases hβ : isSquarefreeExp β
    · simp only [choiceExp, sf_entry (Nat.add_sub_of_le hdD) hd _ _ β hβ]
      apply paired_signed_disjoint_sum_eq_zero S _ _ a b ha hb haS hbS
      have hcard : (exponentSupport β).card = D - d := by
        have hv (i : Fin n) : (β.1 i : ℕ) = if (β.1 i : ℕ) = 1 then 1 else 0 := by
          have := hβ i
          split_ifs <;> omega
        have hs := β.2
        have heq : (∑ i, (β.1 i : ℕ)) = ∑ i, if (β.1 i : ℕ) = 1 then 1 else 0 :=
          Finset.sum_congr rfl (fun i _ => hv i)
        rw [heq] at hs
        simpa [exponentSupport, Finset.sum_boole] using hs
      omega
    · apply Finset.sum_eq_zero
      intro T _
      rw [contraction_entry (Nat.add_sub_of_le hdD)]
      have hh : ¬ ∀ i, ((choiceExp hd S hc a b ha hb haS hbS T).1 i : ℕ) +
          (β.1 i : ℕ) ≤ 1 := by
        intro hh
        exact hβ (fun i => by have := hh i; omega)
      simp [hh]

end Pairing

private theorem ballot_subset_leading {n D d : ℕ}
    (hhigh : D < 2 * d) (hdD : d ≤ D) (hDn : D ≤ n) :
    ballotFamily n D d ⊆ leadingSquarefreeApolar n D d := by
  intro S hS
  have hd : 1 ≤ d := by omega
  have hc := (mem_ballotFamily.mp hS).1
  obtain ⟨b, hb, hpair⟩ := exists_ballot_pairing hhigh hdD hDn hS
  let a (j : Fin (D - d + 1)) : Fin n := S.orderEmbOfFin hc ⟨j.val, by omega⟩
  have ha : Function.Injective a := by
    intro i j hij
    exact Fin.ext (congrArg (fun x : Fin d => x.val) ((S.orderEmbOfFin hc).injective hij))
  have haS : ∀ j, a j ∈ S := fun j => S.orderEmbOfFin_mem hc _
  have hbS : ∀ j, b j ∉ S := fun j => (hpair j).1
  apply Finset.mem_image.mpr
  refine ⟨sf hd S hc, ?_, sf_support hd S hc⟩
  apply (mem_leadingIndices _ _).mpr
  exact ⟨ballotWitness hd S hc a b ha hb haS hbS,
    witness_apolar hd S hc a b ha hb haS hbS hdD rfl,
    by rw [witness_at]; exact one_ne_zero,
    witness_greater hd S hc a b ha hb haS hbS (fun j => (hpair j).2)⟩

set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp

private theorem sum_squarefree {n d : ℕ} (hd : 1 ≤ d) (f : OrderedExp n d → ℂ)
    (hf : ∀ α, ¬ isSquarefreeExp α → f α = 0) :
    (∑ α, f α) = ∑ S : KSub n d, f (sf hd S.1 S.2) := by
  classical
  let e := squarefreeExpEquivKSub (n := n) hd
  have hh := Fintype.sum_subtype_add_sum_subtype (fun α : OrderedExp n d =>
    isSquarefreeExp α) f
  have hz : (∑ α : {α : OrderedExp n d // ¬ isSquarefreeExp α}, f α.1) = 0 :=
    Finset.sum_eq_zero (fun α _ => hf α.1 α.2)
  rw [hz, add_zero] at hh
  rw [← hh]
  exact (e.symm.sum_comp (fun α => f α.1)).symm

set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private def testExp {n q : ℕ} (U : KSub n q) : OrderedExp n q :=
  ⟨fun i => ⟨if i ∈ U.1 then 1 else 0, by
    split_ifs with hi
    · have := Finset.card_pos.mpr ⟨i, hi⟩; rw [U.2] at this; omega
    · omega⟩, by simp [U.2]⟩

private theorem testExp_squarefree {n q : ℕ} (U : KSub n q) :
    isSquarefreeExp (testExp U) := by
  intro i
  change (if i ∈ U.1 then 1 else 0) ≤ 1
  split_ifs <;> omega

private theorem testExp_support {n q : ℕ} (U : KSub n q) :
    exponentSupport (testExp U) = U.1 := by
  ext i
  simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and]
  change (if i ∈ U.1 then (1 : ℕ) else 0) = 1 ↔ i ∈ U.1
  split_ifs <;> simp_all
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp

private theorem apolar_finrank_le {n D d : ℕ} (hd : 1 ≤ d) (hdD : d ≤ D) :
    Module.finrank ℂ (squarefreeApolar n D d) ≤
      Module.finrank ℂ (LinearMap.ker (squarefreeDisjointMatrix n d (D - d)).mulVecLin) := by
  classical
  let f : squarefreeApolar n D d →ₗ[ℂ] (KSub n d → ℂ) :=
    { toFun := fun p S => p.1 (sf hd S.1 S.2)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hf (p : squarefreeApolar n D d) : f p ∈
      LinearMap.ker (squarefreeDisjointMatrix n d (D - d)).mulVecLin := by
    ext U
    change (∑ S : KSub n d, (if Disjoint S.1 U.1 then (1 : ℂ) else 0) *
      p.1 (sf hd S.1 S.2)) = 0
    have hh := p.2.2 (testExp U)
    unfold apolarPair at hh
    have hsum := sum_squarefree hd (fun α : OrderedExp n d => p.1 α *
      ((∏ i, (((α.1 i : ℕ) + ((testExp U).1 i : ℕ)).factorial : ℂ)) *
        (MvPolynomial.esymm (Fin n) ℂ D).coeff
          (expDegToFinsupp α + expDegToFinsupp (testExp U)))) (by
      intro α hα
      rw [p.2.1 α (by simpa only [isSquarefreeExp, not_forall, not_le] using hα), zero_mul])
    have hh' := hsum.symm.trans (show _ = 0 from by
      convert hh using 1
      apply Finset.sum_congr
      · ext α; simp
      · intro α _; rfl)
    simp only [sf_entry (Nat.add_sub_of_le hdD) hd _ _ _ (testExp_squarefree U),
      testExp_support] at hh'
    simpa only [mul_comm] using hh'
  let g := f.codRestrict _ hf
  apply LinearMap.finrank_le_finrank_of_injective (f := g)
  intro p q he
  apply Subtype.ext
  funext α
  by_cases hα : isSquarefreeExp α
  · let S := (squarefreeExpEquivKSub hd) ⟨α, hα⟩
    have heα : sf hd S.1 S.2 = α := congrArg Subtype.val
      ((squarefreeExpEquivKSub hd).symm_apply_apply ⟨α, hα⟩)
    have hh := congrArg (fun x => x.1 S) he
    change p.1 (sf hd S.1 S.2) = q.1 (sf hd S.1 S.2) at hh
    simpa only [heα] using hh
  · obtain ⟨i, hi⟩ : ∃ i, 1 < (α.1 i : ℕ) := by
      simpa only [isSquarefreeExp, not_forall, not_le] using hα
    rw [p.2.1 α ⟨i, hi⟩, q.2.1 α ⟨i, hi⟩]

set_option allowUnsafeReducibility true in
attribute [local semireducible] OrderedExp

/-- The actual squarefree apolar leading supports are exactly the ballot supports. -/
public theorem leadingSquarefreeApolar_eq_ballotFamily {n D d : ℕ}
    (hhigh : D < 2 * d) (hdD : d ≤ D) (hDn : D ≤ n) :
    leadingSquarefreeApolar n D d = ballotFamily n D d := by
  apply Eq.symm
  apply Finset.eq_of_subset_of_card_le (ballot_subset_leading hhigh hdD hDn)
  rw [leadingSquarefreeApolar_card, ballotFamily_card hhigh hdD hDn]
  exact (apolar_finrank_le (by omega) hdD).trans (le_of_eq
    (squarefreeDisjointMatrix_nullity (by omega) (by omega)))

open QModule

private theorem finite_upward {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (a b : Fin (D + 1)) (u : OrderedExp n a.val) (v : OrderedExp n b.val)
    (hu : u ∈ L a) (huv : ∀ i, (u.1 i : ℕ) ≤ (v.1 i : ℕ)) : v ∈ L b := by
  have aux : ∀ t (a b : Fin (D + 1)), b.val ≤ a.val + t →
      ∀ (u : OrderedExp n a.val) (v : OrderedExp n b.val),
      u ∈ L a → (∀ i, (u.1 i : ℕ) ≤ (v.1 i : ℕ)) → v ∈ L b := by
    intro t
    induction t with
    | zero =>
      intro a b hab u v hu huv
      have hle : a.val ≤ b.val := by simpa only [degree, u.2, v.2] using degree_mono huv
      have he : a = b := Fin.ext (by omega)
      subst b
      have he := eq_of_le_of_degree_eq huv (u.2.trans v.2.symm)
      have huv : u = v := by
        apply Subtype.ext
        funext i
        exact Fin.ext (congrFun he i)
      simpa [huv] using hu
    | succ t ih =>
      intro a b hab u v hu huv
      by_cases heq : a = b
      · subst b
        have he := eq_of_le_of_degree_eq huv (u.2.trans v.2.symm)
        have he' : u = v := by
          apply Subtype.ext
          funext i
          exact Fin.ext (congrFun he i)
        simpa [he'] using hu
      · obtain ⟨i, hi⟩ : ∃ i, (u.1 i : ℕ) < (v.1 i : ℕ) := by
          by_contra! h
          have he := le_antisymm (degree_mono huv) (degree_mono h)
          exact heq (Fin.ext (by simpa only [degree, u.2, v.2] using he))
        have hlt : a.val < b.val := by
          have hle : a.val ≤ b.val := by simpa only [degree, u.2, v.2] using degree_mono huv
          exact lt_of_le_of_ne hle (fun he => heq (Fin.ext he))
        apply ih ⟨a.val + 1, by omega⟩ b (by change b.val ≤ a.val + 1 + t; omega) (mulExponent i u) v
          (hmul a (by omega) i u hu)
        intro j
        change (u.1 j : ℕ) + (if j = i then 1 else 0) ≤ (v.1 j : ℕ)
        split_ifs with hj
        · subst j; omega
        · simpa using huv j
  exact aux b.val a b (by omega) u v hu huv

private def generated {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)) : Set (Monomial n) :=
  {v | ∃ (m : Fin (D + 1)) (u : OrderedExp n m.val), u ∈ L m ∧
    ∀ i, (u.1 i : ℕ) ≤ v i}

private theorem generated_upper {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)) : UpperClosed (generated L) := by
  rintro u v ⟨m, w, hw, hwu⟩ huv
  exact ⟨m, w, hw, fun i => (hwu i).trans (huv i)⟩

private theorem generated_mem {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (m : Fin (D + 1)) (u : OrderedExp n m.val) :
    (fun i => (u.1 i : ℕ)) ∈ generated L ↔ u ∈ L m := by
  constructor
  · rintro ⟨a, v, hv, hvu⟩
    exact finite_upward L hmul a m v u hv hvu
  · intro hu
    exact ⟨m, u, hu, fun _ => le_rfl⟩

private theorem generated_card {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (m : Fin (D + 1)) :
    (survivors (layer n m.val) (generated L)).card = (Q_monoms n m.val \ L m).card := by
  classical
  symm
  apply Finset.card_bij (fun u _ => fun i => (u.1 i : ℕ))
  · intro u hu
    obtain ⟨huQ, huL⟩ := Finset.mem_sdiff.mp hu
    apply Finset.mem_filter.mpr
    refine ⟨mem_layer.mpr ⟨u.2, ?_⟩, ?_⟩
    · simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, InQ, isSquarefreeExp, not_forall, not_le, Nat.succ_le_iff] using huQ
    · exact fun h => huL ((generated_mem L hmul m u).mp h)
  · intro u _ v _ he
    apply Subtype.ext
    funext i
    exact Fin.ext (congrFun he i)
  · intro v hv
    obtain ⟨hv, hvg⟩ := Finset.mem_filter.mp hv
    obtain ⟨hd, hQ⟩ := mem_layer.mp hv
    let u : OrderedExp n m.val := ⟨fun i => ⟨v i, by
      have hi : v i ≤ degree v := Finset.single_le_sum (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
      omega⟩, hd⟩
    refine ⟨u, Finset.mem_sdiff.mpr ⟨?_, ?_⟩, rfl⟩
    · simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, InQ, isSquarefreeExp, not_forall, not_le, Nat.succ_le_iff] using hQ
    · intro hu
      exact hvg ((generated_mem L hmul m u).mpr hu)

private theorem low_leading_empty {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    leadingSquarefreeApolar n (2 * k + 1) k = ∅ := by
  have hinj : Function.Injective (squarefreeDisjointMatrix n k (k + 1)).mulVecLin := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    apply rectangular_disjoint_rows_independent (by omega : k ≤ k + 1) (by omega : (k + 1) + k ≤ n) v
    intro S
    have hh := congrFun hv S
    simpa only [Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct,
      squarefreeDisjointMatrix, disjoint_comm, Pi.zero_apply] using hh
  have hle := apolar_finrank_le (n := n) (D := 2 * k + 1) (d := k) hk (by omega)
  rw [show 2 * k + 1 - k = k + 1 by omega, LinearMap.ker_eq_bot.mpr hinj,
    finrank_bot] at hle
  apply Finset.card_eq_zero.mp
  rw [leadingSquarefreeApolar_card]
  exact Nat.eq_zero_of_le_zero hle

private theorem ballot_card_add {n D d : ℕ}
    (hhigh : D < 2 * d) (hdD : d ≤ D) (hDn : D ≤ n) :
    (ballotFamily n D d).card + Nat.choose n (D - d) = Nat.choose n d := by
  have hle := (squarefreeDisjointMatrix n d (D - d)).rank_le_card_width
  rw [squarefreeDisjointMatrix_rank (by omega) (by omega), card_kSub] at hle
  rw [ballotFamily_card hhigh hdD hDn]
  exact Nat.sub_add_cancel hle

/-- W18's odd-degree lower bound for every `k ≥ 3` and `n ≥ 2k + 1`. -/
public theorem esymm_odd_borderRank_ge {k n r : ℕ} (hk : 3 ≤ k) (hn : 2 * k + 1 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k + 1) r
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1))) :
    Nat.choose n k + oddBorderBonus k n ≤ r := by
  classical
  by_contra! hr
  obtain ⟨F, L, hL, hmul, hF, hdeg, hshadow, hplateau⟩ :=
    exists_odd_squarefree_leading_families hk hn hb hr
  have hFk : F ⟨k, by omega⟩ = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro S hS
    have hh := hF ⟨k, by omega⟩ hS
    rw [low_leading_empty (by omega) hn] at hh
    exact Finset.notMem_empty S hh
  have hbase := hplateau ⟨k, by omega⟩ (by change k ≤ k; omega)
  rw [hFk, Finset.card_empty, add_zero] at hbase
  change (Q_monoms n k \ L ⟨k, by omega⟩).card + Nat.choose n k = r at hbase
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
  have hE : E ⊆ Finset.univ.powersetCard (k + 1) := by
    intro S hS
    exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, (mem_ballotFamily.mp hS).1⟩
  have hEE : upperShadow (k + 1) E = E' := by
    ext S
    simp only [upperShadow, Finset.mem_filter, Finset.mem_powersetCard,
      Finset.subset_univ, true_and]
    exact (ballotFamily_upperShadow (by omega) (by omega) hn S).symm
  have hcard : E.card + Nat.choose n k = Nat.choose n (k + 1) := by
    have hh := ballot_card_add (n := n) (D := 2 * k + 1) (d := k + 1)
      (by omega) (by omega) hn
    simpa only [show 2 * k + 1 - (k + 1) = k by omega] using hh
  have hcard' : E'.card + Nat.choose n (k - 1) = Nat.choose n (k + 2) := by
    have hh := ballot_card_add (n := n) (D := 2 * k + 1) (d := k + 2)
      (by omega) (by omega) hn
    simpa only [show 2 * k + 1 - (k + 2) = k - 1 by omega] using hh
  have hp : (survivors (layer n (k + 1)) (generated L)).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + (F a).card := by
    change (survivors (layer n a.val) (generated L)).card + Nat.choose n a.val =
      Nat.choose n k + c + (F a).card
    rw [generated_card L hmul a, hrc]
    exact hplateau a (by dsimp [a]; omega)
  have hp' : (survivors (layer n (k + 2)) (generated L)).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + (F b).card := by
    change (survivors (layer n b.val) (generated L)).card + Nat.choose n b.val =
      Nat.choose n k + c + (F b).card
    rw [generated_card L hmul b, hrc]
    exact hplateau b (by dsimp [b]; omega)
  have hh := odd_bound_of_compatible_layers hk hn (generated L) (generated_upper L)
    (F a) E (F b) E' hBE hE hEE (hshadow a (by dsimp [a]; omega)) hcard hcard' hp hp'
  rw [hrc] at hh
  omega

end WaringEsymm4



