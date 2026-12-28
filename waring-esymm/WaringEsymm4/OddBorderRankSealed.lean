module

public import WaringEsymm4.OddBorderRankTheorem

/-!
Verified ingredients for the ballot witness: right-to-left pairing, the
missed-pair pigeonhole argument, and cancellation of the signed disjoint-support
sum. The leading-family identification and odd border-rank bound are not yet
established in this file.
-/

@[expose] public section
namespace WaringEsymm4
open BorderApolarity
open scoped Classical symmDiff

private theorem nested_choice {α : Type*} [DecidableEq α] (m : ℕ)
    (C : Fin m → Finset α)
    (hC : ∀ i j, i ≤ j → C j ⊆ C i)
    (hc : ∀ j, m - j.val ≤ (C j).card) :
    ∃ b : Fin m → α, Function.Injective b ∧ ∀ j, b j ∈ C j := by
  induction m with
  | zero => exact ⟨Fin.elim0, fun i => Fin.elim0 i, fun j => Fin.elim0 j⟩
  | succ m ih =>
    obtain ⟨z, hz⟩ := Finset.card_pos.mp (show 0 < (C (Fin.last m)).card by
      have := hc (Fin.last m)
      simp only [Fin.val_last] at this
      omega)
    obtain ⟨b, hb, hmem⟩ := ih (fun j => (C j.castSucc).erase z)
      (fun i j hij => Finset.erase_subset_erase z (hC _ _ (by simpa using hij)))
      (fun j => by
        have := hc j.castSucc
        have := Finset.pred_card_le_card_erase (s := C j.castSucc) (a := z)
        simp only [Fin.val_castSucc] at *
        omega)
    refine ⟨Fin.snoc b z, Fin.snoc_injective_of_injective hb ?_, ?_⟩
    · rintro ⟨j, hj⟩
      exact (Finset.mem_erase.mp (hmem j)).1 hj
    · intro j
      refine Fin.lastCases ?_ (fun i => ?_) j
      · simpa using hz
      · simpa using (Finset.mem_erase.mp (hmem i)).2

private theorem sorted_rank {n d : ℕ} (S : Finset (Fin n)) (hc : S.card = d)
    (j : Fin d) : (S.filter fun x => x < S.orderEmbOfFin hc j).card = j.val := by
  classical
  have he : (Finset.Iio j).image (S.orderEmbOfFin hc) =
      S.filter (fun x => x < S.orderEmbOfFin hc j) := by
    ext x
    constructor
    · rintro hx
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
      exact Finset.mem_filter.mpr ⟨S.orderEmbOfFin_mem hc i,
        (S.orderEmbOfFin hc).strictMono (Finset.mem_Iio.mp hi)⟩
    · intro hx
      obtain ⟨hxS, hxj⟩ := Finset.mem_filter.mp hx
      let i := (S.orderIsoOfFin hc).symm ⟨x, hxS⟩
      have hi : S.orderEmbOfFin hc i = x := congrArg Subtype.val
        ((S.orderIsoOfFin hc).apply_symm_apply ⟨x, hxS⟩)
      exact Finset.mem_image.mpr ⟨i, Finset.mem_Iio.mpr
        ((S.orderEmbOfFin hc).lt_iff_lt.mp (hi ▸ hxj)), hi⟩
  rw [← he, Finset.card_image_of_injective _ (S.orderEmbOfFin hc).injective]
  exact Fin.card_Iio j

private theorem sorted_corank {n d : ℕ} (S : Finset (Fin n)) (hc : S.card = d)
    (j : Fin d) : (S.filter fun x => S.orderEmbOfFin hc j < x).card =
      d - 1 - j.val := by
  classical
  have he : (Finset.Ioi j).image (S.orderEmbOfFin hc) =
      S.filter (fun x => S.orderEmbOfFin hc j < x) := by
    ext x
    constructor
    · rintro hx
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
      exact Finset.mem_filter.mpr ⟨S.orderEmbOfFin_mem hc i,
        (S.orderEmbOfFin hc).strictMono (Finset.mem_Ioi.mp hi)⟩
    · intro hx
      obtain ⟨hxS, hxj⟩ := Finset.mem_filter.mp hx
      let i := (S.orderIsoOfFin hc).symm ⟨x, hxS⟩
      have hi : S.orderEmbOfFin hc i = x := congrArg Subtype.val
        ((S.orderIsoOfFin hc).apply_symm_apply ⟨x, hxS⟩)
      exact Finset.mem_image.mpr ⟨i, Finset.mem_Ioi.mpr
        ((S.orderEmbOfFin hc).lt_iff_lt.mp (hi ▸ hxj)), hi⟩
  rw [← he, Finset.card_image_of_injective _ (S.orderEmbOfFin hc).injective]
  exact Fin.card_Ioi j

/-- Distinct complementary partners, all strictly to the right of the first
`D - d + 1` sorted members of a ballot support. -/
public theorem exists_ballot_pairing {n D d : ℕ}
    (hhigh : D < 2 * d) (hdD : d ≤ D) (hDn : D ≤ n)
    {S : Finset (Fin n)} (hS : S ∈ ballotFamily n D d) :
    ∃ b : Fin (D - d + 1) → Fin n, Function.Injective b ∧
      ∀ j, b j ∉ S ∧
        S.orderEmbOfFin (mem_ballotFamily.mp hS).1
          ⟨j.val, by have := j.isLt; omega⟩ < b j := by
  classical
  obtain ⟨hc, hballot⟩ := mem_ballotFamily.mp hS
  let s := S.orderEmbOfFin hc
  let a (j : Fin (D - d + 1)) := s ⟨j.val, by have := j.isLt; omega⟩
  let C (j : Fin (D - d + 1)) := Finset.Ioi (a j) \ S
  have hcard (j : Fin (D - d + 1)) : D - d + 1 - j.val ≤ (C j).card := by
    have hr := sorted_rank S hc (⟨j.val, by have := j.isLt; omega⟩ : Fin d)
    have ht := sorted_corank S hc (⟨j.val, by have := j.isLt; omega⟩ : Fin d)
    have hb := hballot (a j) (S.orderEmbOfFin_mem hc _)
    have hi : S ∩ Finset.Ioi (a j) = S.filter (fun x => a j < x) := by
      ext x
      simp only [Finset.mem_inter, Finset.mem_Ioi, Finset.mem_filter]
    have ha := (a j).isLt
    have hj := j.isLt
    dsimp only [C]
    rw [Finset.card_sdiff, hi, ht, Fin.card_Ioi]
    change (S.filter fun x => x < a j).card = j.val at hr
    rw [hr] at hb
    dsimp only
    omega
  obtain ⟨b, hb, hmem⟩ := nested_choice (D - d + 1) C
    (fun i j hij => by
      apply Finset.sdiff_subset_sdiff_left
      intro x hx
      apply Finset.mem_Ioi.mpr
      exact lt_of_le_of_lt (s.monotone (by simpa using hij)) (Finset.mem_Ioi.mp hx))
    hcard
  refine ⟨b, hb, fun j => ?_⟩
  have hj := Finset.mem_sdiff.mp (hmem j)
  exact ⟨hj.2, Finset.mem_Ioi.mp hj.1⟩

/-- A set smaller than a disjoint collection of pairs misses one entire pair. -/
public theorem exists_pair_avoiding {n m : ℕ} (S B : Finset (Fin n))
    (a b : Fin m → Fin n) (ha : Function.Injective a) (hb : Function.Injective b)
    (haS : ∀ j, a j ∈ S) (hbS : ∀ j, b j ∉ S) (hB : B.card < m) :
    ∃ j, a j ∉ B ∧ b j ∉ B := by
  classical
  by_contra! h
  let f (j : Fin m) : B := ⟨if a j ∈ B then a j else b j, by
    split_ifs with hj
    · exact hj
    · exact h j hj⟩
  have hf : Function.Injective f := by
    intro i j hij
    have he := congrArg Subtype.val hij
    change (if a i ∈ B then a i else b i) =
      (if a j ∈ B then a j else b j) at he
    split_ifs at he with hi hj hj
    · exact ha he
    · exact False.elim (hbS j (he ▸ haS i))
    · exact False.elim (hbS i (he.symm ▸ haS j))
    · exact hb he
  have hc := Fintype.card_le_of_injective f hf
  simp only [Fintype.card_fin, Fintype.card_coe] at hc
  omega

/-- Cancellation under toggling one choice in a finite signed expansion. -/
public theorem sum_eq_zero_of_toggle {m : ℕ} (j : Fin m)
    (f : Finset (Fin m) → ℂ)
    (hf : ∀ T, f (T ∆ {j}) = -f T) : (∑ T, f T) = 0 := by
  classical
  apply Finset.sum_ninvolution (fun T => T ∆ {j})
  · intro T
    rw [hf, add_neg_cancel]
  · intro T _ he
    have hh := Finset.ext_iff.mp he j
    simp only [Finset.mem_symmDiff, Finset.mem_singleton, true_and, not_true,
      and_false, false_or] at hh
    tauto
  · intro T
    exact Finset.mem_univ _
  · intro T
    exact symmDiff_symmDiff_cancel_right {j} T

private theorem sign_toggle {m : ℕ} (j : Fin m) (T : Finset (Fin m)) :
    (-1 : ℂ) ^ (T ∆ {j}).card = -((-1 : ℂ) ^ T.card) := by
  classical
  by_cases hj : j ∈ T
  · have he : T ∆ {j} = T.erase j := by
      ext i
      simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_erase]
      grind
    have hc := Finset.card_erase_add_one hj
    have hh := congrArg (fun q : ℕ => (-1 : ℂ) ^ q) hc
    rw [pow_succ] at hh
    rw [he]
    linear_combination -hh
  · have he : T ∆ {j} = insert j T := by
      ext i
      simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_insert]
      grind
    rw [he, Finset.card_insert_of_notMem hj, pow_succ]
    ring

/-- The finite signed expansion cancels whenever its other factor is invariant
under toggling one pair. -/
public theorem signed_sum_eq_zero_of_toggle {m : ℕ} (j : Fin m)
    (g : Finset (Fin m) → ℂ) (hg : ∀ T, g (T ∆ {j}) = g T) :
    (∑ T, (-1 : ℂ) ^ T.card * g T) = 0 := by
  apply sum_eq_zero_of_toggle j
  intro T
  rw [sign_toggle, hg, neg_mul]

/-- Support of one term in the expansion of a product of paired differences. -/
noncomputable def pairedChoiceSupport {n m : ℕ} (R : Finset (Fin n))
    (a b : Fin m → Fin n) (T : Finset (Fin m)) : Finset (Fin n) :=
  R ∪ Finset.univ.image (fun j => if j ∈ T then b j else a j)

private theorem pairedChoice_disjoint_iff {n m : ℕ} (R B : Finset (Fin n))
    (a b : Fin m → Fin n) (T : Finset (Fin m)) :
    Disjoint (pairedChoiceSupport R a b T) B ↔
      Disjoint R B ∧ ∀ j, (if j ∈ T then b j else a j) ∉ B := by
  simp [pairedChoiceSupport, Finset.disjoint_left]

/-- The signed disjoint-support contraction of a product of disjoint paired
differences is zero against every support smaller than the number of pairs. -/
public theorem paired_signed_disjoint_sum_eq_zero {n m : ℕ}
    (S R B : Finset (Fin n)) (a b : Fin m → Fin n)
    (ha : Function.Injective a) (hb : Function.Injective b)
    (haS : ∀ j, a j ∈ S) (hbS : ∀ j, b j ∉ S) (hB : B.card < m) :
    (∑ T : Finset (Fin m), (-1 : ℂ) ^ T.card *
      if Disjoint (pairedChoiceSupport R a b T) B then 1 else 0) = 0 := by
  classical
  obtain ⟨j, haj, hbj⟩ := exists_pair_avoiding S B a b ha hb haS hbS hB
  apply signed_sum_eq_zero_of_toggle j
  intro T
  have he : Disjoint (pairedChoiceSupport R a b (T ∆ {j})) B ↔
      Disjoint (pairedChoiceSupport R a b T) B := by
    rw [pairedChoice_disjoint_iff, pairedChoice_disjoint_iff]
    apply and_congr_right
    intro _
    apply forall_congr'
    intro i
    by_cases hi : i = j
    · subst i
      split_ifs <;> simp [haj, hbj]
    · have hm : i ∈ T ∆ {j} ↔ i ∈ T := by
        simp [Finset.mem_symmDiff, hi]
      simp only [hm]
  simp only [he]

/-- Every choice support has the original cardinality when the remainder is
obtained by deleting the left endpoints from the original support. -/
public theorem pairedChoiceSupport_card {n m : ℕ} (S : Finset (Fin n))
    (a b : Fin m → Fin n) (ha : Function.Injective a) (hb : Function.Injective b)
    (haS : ∀ j, a j ∈ S) (hbS : ∀ j, b j ∉ S) (T : Finset (Fin m)) :
    (pairedChoiceSupport (S \ Finset.univ.image a) a b T).card = S.card := by
  classical
  let f (j : Fin m) := if j ∈ T then b j else a j
  have hf : Function.Injective f := by
    intro i j he
    change (if i ∈ T then b i else a i) = (if j ∈ T then b j else a j) at he
    split_ifs at he with hi hj hj
    · exact hb he
    · exact False.elim (hbS i (he.symm ▸ haS j))
    · exact False.elim (hbS j (he ▸ haS i))
    · exact ha he
  have hsub : Finset.univ.image a ⊆ S := by
    intro x hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hx
    exact haS j
  have hdis : Disjoint (S \ Finset.univ.image a) (Finset.univ.image f) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨hxS, hxa⟩ := Finset.mem_sdiff.mp hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hy
    by_cases hj : j ∈ T
    · exact hbS j (by simpa [f, hj] using hxS)
    · exact hxa (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, by simp [f, hj]⟩)
  change ((S \ Finset.univ.image a) ∪ Finset.univ.image f).card = S.card
  rw [Finset.card_union_of_disjoint hdis, Finset.card_sdiff_of_subset hsub,
    Finset.card_image_of_injective _ ha, Finset.card_image_of_injective _ hf]
  have hm := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ ha] at hm
  omega

end WaringEsymm4

