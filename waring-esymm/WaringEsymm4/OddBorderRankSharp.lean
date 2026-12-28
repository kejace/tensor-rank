module

public import WaringEsymm4.BallotLeadingFamilyTheorem
public import WaringEsymm4.OddBorderRankNormalizedGrowth
public import Mathlib.Combinatorics.SetFamily.Compression.UV

/-!
# Shifted ballot families and the sharp odd-degree numerical endgame

All indices are zero based. The cutoff budget is explicit: this permits both
W19's sum budget and the smaller strict plateau budget from Audit 24.
-/

@[expose] public section
namespace WaringEsymm4
open QModule LogBorder BorderApolarity
open scoped Classical

/-- Closure under replacing an index by a smaller unused index. -/
def IsShifted {n : ℕ} (F : Finset (Finset (Fin n))) : Prop :=
  ∀ S ∈ F, ∀ j ∈ S, ∀ i : Fin n, i < j → i ∉ S → insert i (S.erase j) ∈ F

/-- The actual ballot leading family is shifted, in every degree. -/
public theorem ballotFamily_shifted (n D d : ℕ) : IsShifted (ballotFamily n D d) := by
  classical
  intro S hS j hj i hij hi
  obtain ⟨hc, hb⟩ := mem_ballotFamily.mp hS
  have hpos := Finset.card_pos.mpr (show S.Nonempty from ⟨j, hj⟩)
  apply mem_ballotFamily.mpr
  refine ⟨by rw [Finset.card_insert_of_notMem (by simp [hi]), Finset.card_erase_of_mem hj, hc]; omega, ?_⟩
  intro a ha
  rcases Finset.mem_insert.mp ha with hai | ha
  · subst a
    let U := S.filter (fun b => i ≤ b)
    have hU : U.Nonempty := ⟨j, Finset.mem_filter.mpr ⟨hj, le_of_lt hij⟩⟩
    let b := U.min' hU
    have hbU : b ∈ U := Finset.min'_mem U hU
    obtain ⟨hbS, hib⟩ := Finset.mem_filter.mp hbU
    have hsub : (S.filter fun c => c < b) ⊆
        ((insert i (S.erase j)).filter fun c => c < i) := by
      intro c hc
      obtain ⟨hcS, hcb⟩ := Finset.mem_filter.mp hc
      have hci : c < i := by
        by_contra h
        have hcU : c ∈ U := Finset.mem_filter.mpr ⟨hcS, le_of_not_gt h⟩
        exact (not_lt_of_ge (Finset.min'_le U c hcU)) hcb
      exact Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem
        (Finset.mem_erase.mpr ⟨by intro h; subst c; exact (not_lt_of_ge (le_of_lt hij)) hci, hcS⟩), hci⟩
    have := hb b hbS
    have := Finset.card_le_card hsub
    have : i.val ≤ b.val := hib
    omega
  · obtain ⟨haj, haS⟩ := Finset.mem_erase.mp ha
    have hr : (S.filter fun c => c < a).card ≤
        ((insert i (S.erase j)).filter fun c => c < a).card := by
      by_cases hja : j < a
      · have hia : i < a := hij.trans hja
        have hjf : j ∈ S.filter (fun c => c < a) := Finset.mem_filter.mpr ⟨hj, hja⟩
        have he : ((insert i (S.erase j)).filter fun c => c < a) =
            insert i ((S.filter fun c => c < a).erase j) := by ext c; simp; grind
        rw [he, Finset.card_insert_of_notMem (by simp [hi]),
          Finset.card_erase_of_mem hjf]
        omega
      · apply Finset.card_le_card
        intro c hc
        obtain ⟨hcS, hca⟩ := Finset.mem_filter.mp hc
        exact Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem
          (Finset.mem_erase.mpr ⟨by intro h; subst c; exact hja hca, hcS⟩), hca⟩
    have := hb a haS
    omega

/-- Ordinary singleton compression, retaining collisions. -/
noncomputable def shiftCompress {n : ℕ} (i j : Fin n)
    (F : Finset (Finset (Fin n))) : Finset (Finset (Fin n)) :=
  UV.compression {i} {j} F

private theorem compress_singleton {n : ℕ} (i j : Fin n) (S : Finset (Fin n))
    (_hij : i ≠ j) : UV.compress {i} {j} S =
      if j ∈ S ∧ i ∉ S then insert i (S.erase j) else S := by
  classical
  unfold UV.compress
  simp only [Finset.disjoint_singleton_left, Finset.singleton_subset_iff]
  by_cases hj : j ∈ S <;> by_cases hi : i ∈ S <;> simp [hi, hj]
  ext a
  simp
  grind

/-- Singleton compression preserves cardinality, including collisions. -/
public theorem shiftCompress_card {n : ℕ} (i j : Fin n)
    (F : Finset (Finset (Fin n))) : (shiftCompress i j F).card = F.card :=
  UV.card_compression _ _ _

/-- Compression preserves containment in every shifted family. -/
public theorem shiftCompress_subset {n : ℕ} {E F : Finset (Finset (Fin n))}
    (hE : IsShifted E) (hFE : F ⊆ E) {i j : Fin n} (hij : i < j) :
    shiftCompress i j F ⊆ E := by
  classical
  intro S hS
  rcases UV.mem_compression.mp hS with hS | ⟨_, T, hT, rfl⟩
  · exact hFE hS.1
  · rw [compress_singleton i j T (ne_of_lt hij)]
    split_ifs with h
    · exact hE T (hFE hT) j h.1 i hij h.2
    · exact hFE hT

/-- In particular compression preserves the actual ballot leading family. -/
public theorem shiftCompress_subset_ballotFamily {n D d : ℕ}
    {F : Finset (Finset (Fin n))} (hF : F ⊆ ballotFamily n D d)
    {i j : Fin n} (hij : i < j) : shiftCompress i j F ⊆ ballotFamily n D d :=
  shiftCompress_subset (ballotFamily_shifted _ _ _) hF hij

/-- Direct upper-shadow containment under singleton compression. -/
public theorem upperShadow_shiftCompress_subset {n d : ℕ}
    (F : Finset (Finset (Fin n))) (i j : Fin n) (hij : i < j) :
    upperShadow d (shiftCompress i j F) ⊆ shiftCompress i j (upperShadow d F) := by
  classical
  have hij' := ne_of_lt hij
  have hraw := compress_singleton i j
  have hmem (U S : Finset (Fin n)) (hUc : U.card = d + 1)
      (hS : S ∈ F) (hSU : S ⊆ U) : U ∈ upperShadow d F :=
    Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hUc⟩,
      S, hS, hSU⟩
  intro U hU
  obtain ⟨hUc, S, hS, hSU⟩ := Finset.mem_filter.mp hU
  have hUc := (Finset.mem_powersetCard.mp hUc).2
  apply UV.mem_compression.mpr
  by_cases hUF : U ∈ upperShadow d F
  · refine Or.inl ⟨hUF, ?_⟩
    rw [hraw U hij']
    split_ifs with hUshift
    swap
    · exact hUF
    have hiS : i ∉ S := fun h => hUshift.2 (hSU h)
    have hs : S ∈ F ∧ UV.compress {i} {j} S ∈ F := by
      rcases UV.mem_compression.mp hS with hs | ⟨hs, T, hT, he⟩
      · exact hs
      · rw [hraw T hij'] at he
        split_ifs at he with hTshift
        · have : i ∈ S := by rw [← he]; simp
          exact (hiS this).elim
        · exact (hs (he ▸ hT)).elim
    have hsub : UV.compress {i} {j} S ⊆ insert i (U.erase j) := by
      rw [hraw S hij']
      split_ifs with hSshift
      · intro a ha
        simp only [Finset.mem_insert, Finset.mem_erase] at ha ⊢
        rcases ha with rfl | ⟨haj, ha⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨haj, hSU ha⟩
      · have hjS : j ∉ S := by tauto
        intro a ha
        exact Finset.mem_insert_of_mem (Finset.mem_erase.mpr
          ⟨by intro he; exact hjS (he ▸ ha), hSU ha⟩)
    apply hmem _ _ _ hs.2 hsub
    simp [Finset.card_erase_of_mem hUshift.1, hUshift.2, hUc]
  · refine Or.inr ⟨hUF, ?_⟩
    have hsNot : S ∉ F := fun hs => hUF (hmem U S hUc hs hSU)
    obtain ⟨_, T, hT, he⟩ := (UV.mem_compression.mp hS).resolve_left (by tauto)
    rw [hraw T hij'] at he
    have hTshift : j ∈ T ∧ i ∉ T := by
      by_contra h
      rw [ite_eq_right h] at he
      exact hsNot (he ▸ hT)
    rw [ite_eq_left hTshift] at he
    have hiU : i ∈ U := hSU (by rw [← he]; simp)
    have hjU : j ∉ U := by
      intro hjU
      apply hUF
      apply hmem U T hUc hT
      intro a ha
      by_cases haj : a = j
      · simpa [haj] using hjU
      · apply hSU
        rw [← he]
        simp [ha, haj]
    let V := insert j (U.erase i)
    have hVc : V.card = d + 1 := by
      simp [V, hjU, Finset.card_erase_of_mem hiU, hUc]
    refine ⟨V, hmem V T hVc hT ?_, ?_⟩
    · intro a ha
      by_cases haj : a = j
      · simp [V, haj]
      · have haS : a ∈ S := by rw [← he]; simp [ha, haj]
        have hai : a ≠ i := by intro h; exact hTshift.2 (h ▸ ha)
        exact Finset.mem_insert_of_mem (Finset.mem_erase.mpr ⟨hai, hSU haS⟩)
    · rw [hraw V hij', ite_eq_left]
      · ext a
        simp [V]
        grind
      · simp [V, hjU, hij']

/-- Singleton compression cannot increase the upper-shadow cardinality. -/
public theorem upperShadow_shiftCompress_card_le {n d : ℕ}
    (F : Finset (Finset (Fin n))) (i j : Fin n) (hij : i < j) :
    (upperShadow d (shiftCompress i j F)).card ≤ (upperShadow d F).card := by
  exact (Finset.card_le_card (upperShadow_shiftCompress_subset F i j hij)).trans
    (shiftCompress_card _ _ _).le

/-- The well-founded compression measure: the sum of all indices. -/
def familyEnergy {n : ℕ} (F : Finset (Finset (Fin n))) : ℕ :=
  ∑ S ∈ F, ∑ x ∈ S, x.val

private theorem shiftCompress_sum {n : ℕ} (i j : Fin n)
    (F : Finset (Finset (Fin n))) (f : Finset (Fin n) → ℕ) :
    (∑ S ∈ shiftCompress i j F, f S) =
      (∑ S ∈ F.filter (fun S => UV.compress {i} {j} S ∈ F), f S) +
      ∑ S ∈ F.filter (fun S => UV.compress {i} {j} S ∉ F),
        f (UV.compress {i} {j} S) := by
  classical
  unfold shiftCompress UV.compression
  rw [Finset.sum_union UV.compress_disjoint, Finset.filter_image,
    Finset.sum_image UV.compress_injOn]

/-- Every nontrivial downward compression strictly decreases the index sum. -/
public theorem shiftCompress_energy_lt {n : ℕ} (F : Finset (Finset (Fin n)))
    (i j : Fin n) (hij : i < j) {S : Finset (Fin n)} (hS : S ∈ F)
    (hmove : UV.compress {i} {j} S ∉ F) :
    familyEnergy (shiftCompress i j F) < familyEnergy F := by
  classical
  let f : Finset (Fin n) → ℕ := fun S => ∑ x ∈ S, x.val
  have hlt (T : Finset (Fin n)) (hT : T ∈ F)
      (hTm : UV.compress {i} {j} T ∉ F) : f (UV.compress {i} {j} T) < f T := by
    have hshift : j ∈ T ∧ i ∉ T := by
      by_contra h
      rw [compress_singleton i j T (ne_of_lt hij), ite_eq_right h] at hTm
      exact hTm hT
    rw [compress_singleton i j T (ne_of_lt hij), ite_eq_left hshift]
    change (∑ x ∈ insert i (T.erase j), x.val) < ∑ x ∈ T, x.val
    rw [Finset.sum_insert (by simp [hshift.2])]
    have he := Finset.sum_erase_add T (fun x : Fin n => x.val) hshift.1
    have hijv : i.val < j.val := hij
    omega
  change (∑ T ∈ shiftCompress i j F, f T) < ∑ T ∈ F, f T
  rw [shiftCompress_sum]
  have hsum : (∑ T ∈ F.filter (fun T => UV.compress {i} {j} T ∉ F),
      f (UV.compress {i} {j} T)) <
      ∑ T ∈ F.filter (fun T => UV.compress {i} {j} T ∉ F), f T := by
    apply Finset.sum_lt_sum
    · intro T hT
      obtain ⟨hT, hTm⟩ := Finset.mem_filter.mp hT
      exact (hlt T hT hTm).le
    · exact ⟨S, Finset.mem_filter.mpr ⟨hS, hmove⟩, hlt S hS hmove⟩
  have he := Finset.sum_filter_add_sum_filter_not F
    (fun T => UV.compress {i} {j} T ∈ F) f
  omega

/-- A changed compression always strictly decreases the well-founded measure. -/
public theorem shiftCompress_energy_lt_of_ne {n : ℕ} (F : Finset (Finset (Fin n)))
    (i j : Fin n) (hij : i < j) (hne : shiftCompress i j F ≠ F) :
    familyEnergy (shiftCompress i j F) < familyEnergy F := by
  classical
  have hex : ∃ S ∈ F, UV.compress {i} {j} S ∉ F := by
    by_contra h
    push Not at h
    apply hne
    apply Finset.eq_of_subset_of_card_le
    · intro S hS
      rcases UV.mem_compression.mp hS with hs | ⟨_, T, hT, rfl⟩
      · exact hs.1
      · exact h T hT
    · rw [shiftCompress_card]
  obtain ⟨S, hS, hmove⟩ := hex
  exact shiftCompress_energy_lt F i j hij hS hmove

/-- Repeated compression terminates at a shifted subfamily without increasing shadow. -/
public theorem exists_shifted_subfamily_le_upperShadow {n D d : ℕ}
    (F : Finset (Finset (Fin n))) (hF : F ⊆ ballotFamily n D d) :
    ∃ F' : Finset (Finset (Fin n)), F' ⊆ ballotFamily n D d ∧
      IsShifted F' ∧ F'.card = F.card ∧
      (upperShadow d F').card ≤ (upperShadow d F).card := by
  classical
  generalize he : familyEnergy F = q
  induction q using Nat.strong_induction_on generalizing F with
  | ind q ih =>
    by_cases hshift : IsShifted F
    · exact ⟨F, hF, hshift, rfl, le_rfl⟩
    · simp only [IsShifted, not_forall] at hshift
      obtain ⟨S, hS, j, hj, i, hij, hi, hnew⟩ := hshift
      have hm : UV.compress {i} {j} S ∉ F := by
        rwa [compress_singleton i j S (ne_of_lt hij), ite_eq_left ⟨hj, hi⟩]
      have hlt : familyEnergy (shiftCompress i j F) < q := by
        rw [← he]
        exact shiftCompress_energy_lt F i j hij hS hm
      obtain ⟨F', hF', hs, hc, hu⟩ := ih _ hlt (shiftCompress i j F)
        (shiftCompress_subset_ballotFamily hF hij) rfl
      refine ⟨F', hF', hs, hc.trans (shiftCompress_card _ _ _), ?_⟩
      exact hu.trans (upperShadow_shiftCompress_card_le F i j hij)

/-- The largest-element deletion is a witness for every shifted upper shadow. -/
public theorem shifted_erase_max_mem {n d : ℕ} {F : Finset (Finset (Fin n))}
    (hF : IsShifted F) (hcard : ∀ S ∈ F, S.card = d)
    {U : Finset (Fin n)} (hU : U ∈ upperShadow d F)
    (hne : U.Nonempty) : U.erase (U.max' hne) ∈ F := by
  classical
  obtain ⟨hUc, S, hS, hSU⟩ := Finset.mem_filter.mp hU
  have hUc := (Finset.mem_powersetCard.mp hUc).2
  have hSc := hcard S hS
  have hdiff : (U \ S).Nonempty := by
    apply Finset.card_pos.mp
    rw [Finset.card_sdiff_of_subset hSU, hUc, hSc]
    omega
  obtain ⟨i, hi⟩ := hdiff
  obtain ⟨hiU, hiS⟩ := Finset.mem_sdiff.mp hi
  have heq : insert i S = U := by
    apply Finset.eq_of_subset_of_card_le (Finset.insert_subset hiU hSU)
    simp [hiS, hSc, hUc]
  let j := U.max' hne
  have hjU : j ∈ U := Finset.max'_mem U hne
  by_cases hij : i = j
  · subst i
    change U.erase j ∈ F
    rw [← heq]
    simpa [hiS] using hS
  · have hji : i < j := lt_of_le_of_ne (Finset.le_max' U i hiU) hij
    have hjS : j ∈ S := by rw [← heq] at hjU; simpa [Ne.symm hij] using hjU
    have hs := hF S hS j hjS i hji hiS
    have hh : insert i (S.erase j) = U.erase j := by
      rw [← heq, Finset.erase_insert_of_ne hij]
    rwa [hh] at hs

/-- Extensions whose new element is strictly larger than every old element. -/
noncomputable def canonicalExtensions {n : ℕ} (S : Finset (Fin n)) :
    Finset (Finset (Fin n)) :=
  ((Finset.univ : Finset (Fin n)).filter fun x => ∀ a ∈ S, a < x).image
    (fun x => insert x S)

private theorem canonicalExtensions_card {n : ℕ} (S : Finset (Fin n))
    (hne : S.Nonempty) :
    (canonicalExtensions S).card = n - 1 - (S.max' hne).val := by
  classical
  have he : ((Finset.univ : Finset (Fin n)).filter fun x => ∀ a ∈ S, a < x) =
      Finset.Ioi (S.max' hne) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_Ioi]
    constructor
    · intro h; exact h _ (Finset.max'_mem S hne)
    · intro h a ha; exact (Finset.le_max' S a ha).trans_lt h
  unfold canonicalExtensions
  rw [Finset.card_image_of_injOn, he, Fin.card_Ioi]
  intro x hx y hy hxy
  have hxS : x ∉ S := by
    intro h; exact (lt_irrefl x) ((Finset.mem_filter.mp hx).2 x h)
  have hyS : y ∉ S := by
    intro h; exact (lt_irrefl y) ((Finset.mem_filter.mp hy).2 y h)
  change insert x S = insert y S at hxy
  have : x ∈ insert y S := by rw [← hxy]; simp
  simpa [hxS] using this

private theorem canonicalExtensions_disjoint {n : ℕ} {S T : Finset (Fin n)}
    (hne : S ≠ T) : Disjoint (canonicalExtensions S) (canonicalExtensions T) := by
  classical
  apply Finset.disjoint_left.mpr
  intro U hUS hUT
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hUS
  obtain ⟨y, hy, heq⟩ := Finset.mem_image.mp hUT
  have hx := (Finset.mem_filter.mp hx).2
  have hy := (Finset.mem_filter.mp hy).2
  have hxy : x = y := by
    have hxmem : x ∈ insert y T := by rw [heq]; simp
    have hymem : y ∈ insert x S := by rw [← heq]; simp
    rcases Finset.mem_insert.mp hxmem with h | h
    · exact h
    rcases Finset.mem_insert.mp hymem with h' | h'
    · exact h'.symm
    exact (lt_asymm (hx y h') (hy x h)).elim
  subst y
  have hxS : x ∉ S := fun h => (lt_irrefl x) (hx x h)
  have hxT : x ∉ T := fun h => (lt_irrefl x) (hy x h)
  have := congrArg (fun V => V.erase x) heq
  simp [hxS, hxT] at this
  exact hne this.symm

/-- Exact upper-shadow enumeration by canonical witnesses. -/
public theorem shifted_upperShadow_eq_biUnion {n d : ℕ}
    (F : Finset (Finset (Fin n))) (hF : IsShifted F)
    (hc : ∀ S ∈ F, S.card = d) :
    upperShadow d F = F.biUnion canonicalExtensions := by
  classical
  ext U
  constructor
  · intro hU
    have hUc := (Finset.mem_powersetCard.mp (Finset.mem_filter.mp hU).1).2
    have hne : U.Nonempty := Finset.card_pos.mp (by omega)
    let x := U.max' hne
    have hx : x ∈ U := Finset.max'_mem U hne
    apply Finset.mem_biUnion.mpr
    refine ⟨U.erase x, shifted_erase_max_mem hF hc hU hne, ?_⟩
    apply Finset.mem_image.mpr
    refine ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, Finset.insert_erase hx⟩
    intro a ha
    obtain ⟨hax, haU⟩ := Finset.mem_erase.mp ha
    exact lt_of_le_of_ne (Finset.le_max' U a haU) hax
  · intro hU
    obtain ⟨S, hS, hUS⟩ := Finset.mem_biUnion.mp hU
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hUS
    have hxS : x ∉ S := fun h => (lt_irrefl x) ((Finset.mem_filter.mp hx).2 x h)
    exact Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr
      ⟨Finset.subset_univ _, by simp [hxS, hc S hS]⟩,
      S, hS, Finset.subset_insert _ _⟩

/-- The number of possible strictly larger new indices. -/
noncomputable def shadowWeight {n : ℕ} (S : Finset (Fin n)) : ℕ :=
  if h : S.Nonempty then n - 1 - (S.max' h).val else 0

/-- The shifted upper-shadow formula, with zero-based maxima. -/
public theorem shifted_upperShadow_card {n d : ℕ}
    (F : Finset (Finset (Fin n))) (hd : 1 ≤ d) (hF : IsShifted F)
    (hc : F ⊆ Finset.univ.powersetCard d) :
    (upperShadow d F).card = ∑ S ∈ F, shadowWeight S := by
  classical
  have hcard : ∀ S ∈ F, S.card = d := fun S hS => (Finset.mem_powersetCard.mp (hc hS)).2
  rw [shifted_upperShadow_eq_biUnion F hF hcard, Finset.card_biUnion]
  · apply Finset.sum_congr rfl
    intro S hS
    have hne : S.Nonempty := Finset.card_pos.mp (by have := hcard S hS; omega)
    simpa [shadowWeight, hne] using canonicalExtensions_card S hne
  · intro S hS T hT hST
    exact canonicalExtensions_disjoint hST

/-- Subtracting exact shadow formulas leaves exactly the missing-family weights. -/
public theorem shifted_upperShadow_deletion_eq {n d : ℕ}
    (F E : Finset (Finset (Fin n))) (hd : 1 ≤ d)
    (hF : IsShifted F) (hE : IsShifted E) (hFE : F ⊆ E)
    (hc : E ⊆ Finset.univ.powersetCard d) :
    (upperShadow d E).card - (upperShadow d F).card =
      ∑ S ∈ E \ F, shadowWeight S := by
  rw [shifted_upperShadow_card E hd hE hc,
    shifted_upperShadow_card F hd hF (hFE.trans hc)]
  have := Finset.sum_sdiff (f := @shadowWeight n) hFE
  omega

/-- A shifted family is closed under separated downward replacements. -/
public theorem IsShifted.mem_of_separated {n : ℕ} {F : Finset (Finset (Fin n))}
    (hF : IsShifted F) (S T : Finset (Fin n)) (hc : S.card = T.card)
    (hsep : ∀ a ∈ S \ T, ∀ b ∈ T \ S, a < b) (hT : T ∈ F) : S ∈ F := by
  classical
  generalize he : (S \ T).card = q
  induction q using Nat.strong_induction_on generalizing T with
  | ind q ih =>
    by_cases hST : S ⊆ T
    · have : S = T := Finset.eq_of_subset_of_card_le hST (by omega)
      simpa [this] using hT
    · have hdiff : (S \ T).Nonempty := by
        simpa [Finset.sdiff_nonempty] using hST
      obtain ⟨a, ha⟩ := hdiff
      obtain ⟨haS, haT⟩ := Finset.mem_sdiff.mp ha
      have hdiff' : (T \ S).Nonempty := by
        apply Finset.card_pos.mp
        have := Finset.card_sdiff_comm hc
        have := Finset.card_pos.mpr (show (S \ T).Nonempty from ⟨a, ha⟩)
        omega
      obtain ⟨b, hb⟩ := hdiff'
      obtain ⟨hbT, hbS⟩ := Finset.mem_sdiff.mp hb
      let T' := insert a (T.erase b)
      have hT' : T' ∈ F := hF T hT b hbT a (hsep a ha b hb) haT
      have hc' : S.card = T'.card := by
        change S.card = (insert a (T.erase b)).card
        rw [Finset.card_insert_of_notMem (by simp [haT]), Finset.card_erase_of_mem hbT]
        have := Finset.card_pos.mpr (show T.Nonempty from ⟨b, hbT⟩)
        omega
      have hd : S \ T' = (S \ T).erase a := by
        ext c
        simp [T']
        grind
      have hlt : (S \ T').card < q := by
        rw [hd, Finset.card_erase_of_mem ha]
        have := Finset.card_pos.mpr (show (S \ T).Nonempty from ⟨a, ha⟩)
        omega
      apply ih (S \ T').card hlt T' hc' _ hT' rfl
      intro c hc d hd
      apply hsep c _ d _
      · simp only [T', Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase] at hc
        exact Finset.mem_sdiff.mpr ⟨hc.1, by grind⟩
      · simp only [T', Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase] at hd
        exact Finset.mem_sdiff.mpr ⟨by grind, hd.2⟩

/-- The cardinality of the translated ballot tail. -/
def ballotTailCount (k w : ℕ) : ℕ :=
  if w + 1 ≤ 2 * k + 1 then 0 else
    Nat.choose (w + 1) (k + 1) - Nat.choose (w + 1) k

/-- A missing set forces an entire translated ballot tail to be missing. -/
public theorem missing_ballot_tail_card_le {n k : ℕ}
    (F : Finset (Finset (Fin n))) (hF : IsShifted F)
    {S : Finset (Fin n)}
    (hS : S ∈ ballotFamily n (2 * k + 1) (k + 1) \ F) :
    ballotTailCount k (shadowWeight S) ≤
      (ballotFamily n (2 * k + 1) (k + 1) \ F).card := by
  classical
  obtain ⟨hSL, hSF⟩ := Finset.mem_sdiff.mp hS
  have hSc := (mem_ballotFamily.mp hSL).1
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  let x := (S.max' hne).val
  let w := n - 1 - x
  have hx : x < n := (S.max' hne).isLt
  have hnx : x + (w + 1) = n := by dsimp [w]; omega
  have hw : shadowWeight S = w := by simp [shadowWeight, hne, w, x]
  rw [hw]
  unfold ballotTailCount
  split_ifs with hsmall
  · exact Nat.zero_le _
  have hlarge : 2 * k + 1 ≤ w + 1 := by omega
  let f : Fin (w + 1) → Fin n := fun a => ⟨x + a.val, by have := a.isLt; omega⟩
  have hf : Function.Injective f := by
    intro a b hab
    apply Fin.ext
    have := congrArg Fin.val hab
    dsimp [f] at this
    omega
  have hr (T : Finset (Fin (w + 1))) (a : Fin (w + 1)) :
      ((T.image f).filter fun b => b < f a).card =
        (T.filter fun b => b < a).card := by
    rw [Finset.filter_image]
    have he : (fun b : Fin (w + 1) => f b < f a) = (fun b => b < a) := by
      funext b
      apply propext
      change x + b.val < x + a.val ↔ b.val < a.val
      omega
    simp only [he, Finset.card_image_of_injective _ hf]
  have hmap (T : Finset (Fin (w + 1)))
      (hT : T ∈ ballotFamily (w + 1) (2 * k + 1) (k + 1)) :
      T.image f ∈ ballotFamily n (2 * k + 1) (k + 1) \ F := by
    obtain ⟨hTc, hTb⟩ := mem_ballotFamily.mp hT
    have hIc : (T.image f).card = k + 1 := by
      rw [Finset.card_image_of_injective _ hf, hTc]
    apply Finset.mem_sdiff.mpr
    constructor
    · apply mem_ballotFamily.mpr
      refine ⟨hIc, ?_⟩
      intro a ha
      obtain ⟨a, haT, rfl⟩ := Finset.mem_image.mp ha
      rw [hr]
      have := hTb a haT
      change x + a.val + 1 ≤ n - (2 * k + 1) +
        2 * (T.filter fun b => b < a).card
      omega
    · intro hTF
      apply hSF
      apply hF.mem_of_separated S (T.image f) (by omega) _ hTF
      intro a ha b hb
      obtain ⟨haS, haT⟩ := Finset.mem_sdiff.mp ha
      obtain ⟨hbT, hbS⟩ := Finset.mem_sdiff.mp hb
      obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hbT
      have haMax := Finset.le_max' S a haS
      have hle : a.val ≤ x + c.val := by change a.val ≤ x at haMax; omega
      apply lt_of_le_of_ne (show a ≤ f c from hle)
      intro heq
      exact hbS (heq ▸ haS)
  have hsub : (ballotFamily (w + 1) (2 * k + 1) (k + 1)).image
      (fun T => T.image f) ⊆ ballotFamily n (2 * k + 1) (k + 1) \ F := by
    intro T hT
    obtain ⟨U, hU, rfl⟩ := Finset.mem_image.mp hT
    exact hmap U hU
  have hcount := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (Finset.image_injective hf),
    ballotFamily_card (by omega) (by omega) hlarge] at hcount
  simpa [show 2 * k + 1 - (k + 1) = k by omega] using hcount

/-- The sharp deletion estimate once every missing weight is bounded. -/
public theorem ballot_shadow_deletion_of_weights {n k W : ℕ}
    (F : Finset (Finset (Fin n))) (hF : IsShifted F)
    (hFE : F ⊆ ballotFamily n (2 * k + 1) (k + 1))
    (hW : ∀ S ∈ ballotFamily n (2 * k + 1) (k + 1) \ F, shadowWeight S ≤ W) :
    (upperShadow (k + 1) (ballotFamily n (2 * k + 1) (k + 1))).card -
      (upperShadow (k + 1) F).card ≤
        W * (ballotFamily n (2 * k + 1) (k + 1) \ F).card := by
  rw [shifted_upperShadow_deletion_eq F _ (by omega) hF
    (ballotFamily_shifted _ _ _) hFE (by
      intro S hS; exact (Finset.mem_filter.mp hS).1)]
  calc
    _ ≤ ∑ S ∈ ballotFamily n (2 * k + 1) (k + 1) \ F, W :=
      Finset.sum_le_sum hW
    _ = _ := by simp [Nat.mul_comm]

/-- W19's sharp shadow deletion bound from a missing-family cutoff. -/
public theorem ballot_sharp_shadow_deletion {n k W : ℕ}
    (F : Finset (Finset (Fin n))) (hF : IsShifted F)
    (hFE : F ⊆ ballotFamily n (2 * k + 1) (k + 1))
    (hcut : ∀ w, W < w →
      (ballotFamily n (2 * k + 1) (k + 1) \ F).card < ballotTailCount k w) :
    (upperShadow (k + 1) (ballotFamily n (2 * k + 1) (k + 1))).card -
      (upperShadow (k + 1) F).card ≤
        W * (ballotFamily n (2 * k + 1) (k + 1) \ F).card := by
  apply ballot_shadow_deletion_of_weights F hF hFE
  intro S hS
  by_contra h
  have := hcut (shadowWeight S) (by omega)
  have := missing_ballot_tail_card_le F hF hS
  omega

/-- Finite inverse-binomial cutoff, for any chosen missing-family budget. -/
noncomputable def ballotCutoff (k n C : ℕ) : ℕ :=
  ((Finset.range (n - k)).filter fun w => ballotTailCount k w ≤ C).sup id

/-- The cutoff contains the weight of every missing member within budget. -/
public theorem missing_shadowWeight_le_cutoff {n k C : ℕ}
    (F : Finset (Finset (Fin n))) (hF : IsShifted F)
    (hbudget : (ballotFamily n (2 * k + 1) (k + 1) \ F).card ≤ C)
    {S : Finset (Fin n)} (hS : S ∈ ballotFamily n (2 * k + 1) (k + 1) \ F) :
    shadowWeight S ≤ ballotCutoff k n C := by
  classical
  have hc := (mem_ballotFamily.mp (Finset.mem_sdiff.mp hS).1).1
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  have hsub : S ⊆ Finset.Iic (S.max' hne) := by
    intro a ha; exact Finset.mem_Iic.mpr (Finset.le_max' S a ha)
  have hmax := Finset.card_le_card hsub
  rw [Fin.card_Iic, hc] at hmax
  have hlt := (S.max' hne).isLt
  apply Finset.le_sup (f := id)
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_range.mpr ?_, (missing_ballot_tail_card_le F hF hS).trans hbudget⟩
  simp only [dite_eq_left hne]
  omega

/-- The sharp estimate holds for the original family before compression. -/
public theorem ballot_sharp_shadow_deletion_unshifted {n k C : ℕ}
    (F : Finset (Finset (Fin n)))
    (hFE : F ⊆ ballotFamily n (2 * k + 1) (k + 1))
    (hbudget : (ballotFamily n (2 * k + 1) (k + 1) \ F).card ≤ C) :
    (upperShadow (k + 1) (ballotFamily n (2 * k + 1) (k + 1))).card -
      (upperShadow (k + 1) F).card ≤
        ballotCutoff k n C * (ballotFamily n (2 * k + 1) (k + 1) \ F).card := by
  obtain ⟨F', hF', hs, hc, hu⟩ := exists_shifted_subfamily_le_upperShadow F hFE
  have hmissing : (ballotFamily n (2 * k + 1) (k + 1) \ F').card =
      (ballotFamily n (2 * k + 1) (k + 1) \ F).card := by
    rw [Finset.card_sdiff_of_subset hF', Finset.card_sdiff_of_subset hFE, hc]
  have hb : (ballotFamily n (2 * k + 1) (k + 1) \ F').card ≤ C := by
    rwa [hmissing]
  have hd := ballot_shadow_deletion_of_weights F' hs hF'
    (fun S hS => missing_shadowWeight_le_cutoff F' hs hb hS)
  rw [hmissing] at hd
  omega

/-- Natural ceiling division, using the usual positive-denominator formula. -/
def ceilDiv (a d : ℕ) : ℕ := (a + d - 1) / d

/-- The sharp bonus with an explicit missing-tail cutoff. -/
def sharpOddBonus (k n W : ℕ) : ℕ :=
  ceilDiv (k * (Nat.choose n k - Nat.choose n (k - 1)))
    (max (n - 1) (k * (W - 1)))

/-- The numerical endgame works also for quintics and for a zero tail cutoff. -/
public theorem odd_sharp_numerical {n k c m M W : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n) (hm : m ≤ c)
    (hlower : Nat.choose n k - Nat.choose n (k - 1) + c ≤ M + W * (c - m))
    (hgrowth : k * M ≤ (n + k - 1) * m) : sharpOddBonus k n W ≤ c := by
  have hs : c - m + m = c := Nat.sub_add_cancel hm
  have hscale := Nat.mul_le_mul_left k hlower
  have hden : 0 < max (n - 1) (k * (W - 1)) := by omega
  have hbound : k * (Nat.choose n k - Nat.choose n (k - 1)) ≤
      max (n - 1) (k * (W - 1)) * c := by
    have ha : n + k - 1 = (n - 1) + k := by omega
    by_cases h : k * W ≤ n + k - 1
    · have hdiff := Nat.mul_le_mul_right (c - m) h
      have hid : (n + k - 1) * (c - m) + (n + k - 1) * m =
          (n + k - 1) * c := by rw [← Nat.mul_add, hs]
      have hmax := Nat.mul_le_mul_right c (le_max_left (n - 1) (k * (W - 1)))
      nlinarith
    · have hw : 1 ≤ W := by
        by_contra hh
        have hz : W = 0 := by omega
        simp [hz] at h
      have he : W - 1 + 1 = W := by omega
      have hdiff := Nat.mul_le_mul_right m (show n + k - 1 ≤ k * W by omega)
      have hid : k * W * (c - m) + k * W * m = k * W * c := by
        rw [← Nat.mul_add, hs]
      have hmax := Nat.mul_le_mul_right c (le_max_right (n - 1) (k * (W - 1)))
      have hid' : k * W * c = k * (W - 1) * c + k * c := by
        conv_lhs => rw [← he]
        ring
      nlinarith
  unfold sharpOddBonus ceilDiv
  apply (Nat.div_le_iff_le_mul_add_pred hden).mpr
  omega

/-- Plateau identities transport an arbitrary sharp shadow-loss bound. -/
public theorem odd_sharp_equation_of_shadow {n k c m M W : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (B E B_next E_next : Finset (Finset (Fin n))) (hBE : B ⊆ E)
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : m + Nat.choose n (k + 1) = Nat.choose n k + c + B.card)
    (hplateau_next : M + Nat.choose n (k + 2) = Nat.choose n k + c + B_next.card)
    (hloss : (upperShadow (k + 1) E).card - (upperShadow (k + 1) B).card ≤
      W * (E \ B).card) :
    m ≤ c ∧ Nat.choose n k - Nat.choose n (k - 1) + c ≤ M + W * (c - m) := by
  have hBC := Finset.card_le_card hBE
  have hm : m ≤ c := by omega
  have hmissing : (E \ B).card = c - m := by
    rw [Finset.card_sdiff_of_subset hBE]; omega
  have hmono : upperShadow (k + 1) B ⊆ upperShadow (k + 1) E := by
    intro S hS
    obtain ⟨hc, T, hT, hTS⟩ := Finset.mem_filter.mp hS
    exact Finset.mem_filter.mpr ⟨hc, T, hBE hT, hTS⟩
  have hshadow_le := Finset.card_le_card hmono
  have hnext_le := Finset.card_le_card hBshadow
  have hchoose : Nat.choose n (k - 1) ≤ Nat.choose n k := by
    have hc := Nat.choose_succ_right_eq n (k - 1)
    rw [show k - 1 + 1 = k by omega] at hc
    have ha : k ≤ n - (k - 1) := by omega
    have hb := Nat.mul_le_mul_left (Nat.choose n (k - 1)) ha
    nlinarith
  rw [hshadow, hmissing] at hloss
  rw [hshadow] at hshadow_le
  exact ⟨hm, by omega⟩

/-- The sharp bound for compatible layers with an explicit shadow-loss estimate.
The combinatorial cutoff theorem supplies this estimate for shifted ballot layers. -/
public theorem odd_sharp_bound_of_shadow {n k c W : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (B E B_next E_next : Finset (Finset (Fin n))) (hBE : B ⊆ E)
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : (survivors (layer n (k + 1)) L).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + B.card)
    (hplateau_next : (survivors (layer n (k + 2)) L).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card)
    (hloss : (upperShadow (k + 1) E).card - (upperShadow (k + 1) B).card ≤
      W * (E \ B).card) :
    Nat.choose n k + sharpOddBonus k n W ≤ Nat.choose n k + c := by
  obtain ⟨hm, hlow⟩ := odd_sharp_equation_of_shadow hk hn B E B_next E_next
    hBE hshadow hBshadow hcard hcard_next hplateau hplateau_next hloss
  exact Nat.add_le_add_left (odd_sharp_numerical hk hn hm hlow
    (q_module_normalized_growth n k (by omega) L hL)) _

/-- W19's sharp engine for compatible ballot layers, without a shiftedness
assumption on the supplied leading family. The budget can be tightened freely. -/
public theorem odd_sharp_bound_of_compatible_layers_with_budget {n k c C : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (B E B_next E_next : Finset (Finset (Fin n)))
    (hBE : B ⊆ E) (hE : E = ballotFamily n (2 * k + 1) (k + 1))
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : (survivors (layer n (k + 1)) L).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + B.card)
    (hplateau_next : (survivors (layer n (k + 2)) L).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card)
    (hbudget : (E \ B).card ≤ C) :
    Nat.choose n k + sharpOddBonus k n (ballotCutoff k n C) ≤ Nat.choose n k + c := by
  apply odd_sharp_bound_of_shadow hk hn L hL B E B_next E_next hBE hshadow hBshadow
    hcard hcard_next hplateau hplateau_next
  subst E
  exact ballot_sharp_shadow_deletion_unshifted B hBE hbudget

private theorem choose_two_mul (n : ℕ) :
    2 * Nat.choose n 2 = (n - 1) * n := by
  simpa [Nat.descFactorial_succ, Nat.factorial] using
    (Nat.descFactorial_eq_factorial_mul_choose n 2).symm

private theorem choose_three_mul (n : ℕ) :
    6 * Nat.choose n 3 = (n - 2) * ((n - 1) * n) := by
  simpa [Nat.descFactorial_succ, Nat.factorial] using
    (Nat.descFactorial_eq_factorial_mul_choose n 3).symm

private theorem choose_four_mul (n : ℕ) :
    24 * Nat.choose n 4 = (n - 3) * ((n - 2) * ((n - 1) * n)) := by
  simpa [Nat.descFactorial_succ, Nat.factorial] using
    (Nat.descFactorial_eq_factorial_mul_choose n 4).symm

/-- The positive cubic certificate behind the quintic cutoff. -/
public theorem ballotTailCount_two_gt {w : ℕ} (hw : 6 ≤ w) :
    2 * w - 1 < ballotTailCount 2 w := by
  generalize ht : w - 6 = t
  have he : w = t + 6 := by omega
  subst w
  have h2 := choose_two_mul (t + 7)
  have h3 := choose_three_mul (t + 7)
  have hr := Nat.choose_succ_right_eq (t + 7) 2
  norm_num at hr
  have hs1 : t + 7 - 1 = t + 6 := by omega
  have hs2 : t + 7 - 2 = t + 5 := by omega
  rw [hs1] at h2 h3
  rw [hs2] at h3
  have hge : Nat.choose (t + 7) 2 ≤ Nat.choose (t + 7) 3 := by nlinarith
  have hd := Nat.sub_add_cancel hge
  have hp : 0 < t ^ 3 + 15 * t ^ 2 + 56 * t + 18 := by positivity
  simp only [ballotTailCount, show ¬t + 6 + 1 ≤ 2 * 2 + 1 by omega, ite_false]
  change 2 * (t + 6) - 1 < Nat.choose (t + 7) 3 - Nat.choose (t + 7) 2
  rw [show 2 * (t + 6) - 1 = 2 * t + 11 by omega]
  nlinarith

/-- The positive quartic certificate for the audit's smaller budget.
At w = 13 + t its coefficients are 1, 46, 671, 3170, 192. -/
public theorem ballotTailCount_three_gt {w : ℕ} (hw : 13 ≤ w) :
    Nat.choose (3 * w - 3) 2 - 1 < ballotTailCount 3 w := by
  generalize ht : w - 13 = t
  have he : w = t + 13 := by omega
  subst w
  have h2 := choose_two_mul (3 * (t + 13) - 3)
  have h3 := choose_three_mul (t + 14)
  have h4 := choose_four_mul (t + 14)
  have hr := Nat.choose_succ_right_eq (t + 14) 3
  norm_num at hr
  have hs1 : t + 14 - 1 = t + 13 := by omega
  have hs2 : t + 14 - 2 = t + 12 := by omega
  have hs3 : t + 14 - 3 = t + 11 := by omega
  rw [hs1, hs2] at h3 h4
  rw [hs3] at h4
  have hge : Nat.choose (t + 14) 3 ≤ Nat.choose (t + 14) 4 := by nlinarith
  have hd := Nat.sub_add_cancel hge
  have hh : 3 * (t + 13) - 3 = 3 * t + 36 := by omega
  rw [hh, show 3 * t + 36 - 1 = 3 * t + 35 by omega] at h2
  have hc : 1 ≤ Nat.choose (3 * (t + 13) - 3) 2 := by
    have : 0 < (3 * t + 35) * (3 * t + 36) := by positivity
    rw [← hh] at h2
    nlinarith
  have hd2 := Nat.sub_add_cancel hc
  have hp : 0 < t ^ 4 + 46 * t ^ 3 + 671 * t ^ 2 + 3170 * t + 192 := by positivity
  simp only [ballotTailCount, show ¬t + 13 + 1 ≤ 2 * 3 + 1 by omega, ite_false]
  change Nat.choose (3 * (t + 13) - 3) 2 - 1 <
    Nat.choose (t + 14) 4 - Nat.choose (t + 14) 3
  rw [hh] at *
  nlinarith

/-- The original W19 budget already gives the quintic cutoff from n = 9. -/
public theorem odd_sharp_k2_cutoff {n : ℕ} (hn : 9 ≤ n) :
    2 * ballotCutoff 2 n (n + 1) ≤ n + 1 := by
  classical
  have hbound : ballotCutoff 2 n (n + 1) ≤ (n + 1) / 2 := by
    apply Finset.sup_le
    intro w hw
    obtain ⟨_, htail⟩ := Finset.mem_filter.mp hw
    dsimp only [id]
    by_contra h
    have hlarge : 6 ≤ w := by omega
    have ht := ballotTailCount_two_gt hlarge
    omega
  omega

/-- The strict plateau budget yields the septic cutoff already at n = 36. -/
public theorem odd_sharp_k3_cutoff {n : ℕ} (hn : 36 ≤ n) :
    3 * ballotCutoff 3 n (Nat.choose n 2 - 1) ≤ n + 2 := by
  classical
  have hbound : ballotCutoff 3 n (Nat.choose n 2 - 1) ≤ (n + 2) / 3 := by
    apply Finset.sup_le
    intro w hw
    obtain ⟨_, htail⟩ := Finset.mem_filter.mp hw
    dsimp only [id]
    by_contra h
    have hlarge : 13 ≤ w := by omega
    have hle : n ≤ 3 * w - 3 := by omega
    have hc := Nat.choose_le_choose 2 hle
    have ht := ballotTailCount_three_gt hlarge
    omega
  omega

/-- When the cutoff is below normalized growth, the denominator is exactly n-1. -/
public theorem sharpOddBonus_eq_normalized {n k W : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n) (hW : k * W ≤ n + k - 1) :
    sharpOddBonus k n W = ceilDiv (k * (Nat.choose n k - Nat.choose n (k - 1))) (n - 1) := by
  have hden : k * (W - 1) ≤ n - 1 := by
    by_cases hw : W = 0
    · simp [hw]
    · have he : W - 1 + 1 = W := by omega
      have he' : k * W = k * (W - 1) + k := by
        conv_lhs => rw [← he]
        ring
      omega
  simp [sharpOddBonus, max_eq_left hden]

/-- The sharp quintic bonus is at least n-2 for every n ≥ 9. -/
public theorem odd_sharp_k2_ge_nine {n : ℕ} (hn : 9 ≤ n) :
    n - 2 ≤ sharpOddBonus 2 n (ballotCutoff 2 n (n + 1)) := by
  rw [sharpOddBonus_eq_normalized (by omega) (by omega) (odd_sharp_k2_cutoff hn)]
  unfold ceilDiv
  apply (Nat.le_div_iff_mul_le (by omega : 0 < n - 1)).mpr
  norm_num only [Nat.reduceSub, Nat.choose_one_right]
  have h2 := choose_two_mul n
  have hge : n ≤ Nat.choose n 2 := by
    have hm := Nat.mul_le_mul_right n (show 2 ≤ n - 1 by omega)
    nlinarith
  have hd := Nat.sub_add_cancel hge
  have hn1 : n - 1 + 1 = n := by omega
  have hn2 : n - 2 + 2 = n := by omega
  have hn3 : 2 * (Nat.choose n 2 - n) + (n - 1) - 1 =
      2 * (Nat.choose n 2 - n) + n - 2 := by omega
  rw [hn3]
  generalize ht : n - 2 = t at *
  have he : n = t + 2 := by omega
  subst n
  norm_num at *
  nlinarith

/-- The audit's strict plateau budget gives the septic bonus from n = 36. -/
public theorem odd_sharp_k3_ge_36 {n : ℕ} (hn : 36 ≤ n) :
    n * (n - 5) / 2 ≤ sharpOddBonus 3 n (ballotCutoff 3 n (Nat.choose n 2 - 1)) := by
  rw [sharpOddBonus_eq_normalized (by omega) (by omega) (odd_sharp_k3_cutoff hn)]
  unfold ceilDiv
  apply (Nat.le_div_iff_mul_le (by omega : 0 < n - 1)).mpr
  norm_num
  have h2 := choose_two_mul n
  have h3 := choose_three_mul n
  have hr := Nat.choose_succ_right_eq n 2
  have hge : Nat.choose n 2 ≤ Nat.choose n 3 := by
    have hm := Nat.mul_le_mul_left (Nat.choose n 2) (show 3 ≤ n - 2 by omega)
    nlinarith
  have hd := Nat.sub_add_cancel hge
  have hq := Nat.div_mul_le_self (n * (n - 5)) 2
  have hq' := Nat.mul_le_mul_right (n - 1) hq
  have hn1 : n - 1 + 1 = n := by omega
  have hn2 : n - 2 + 2 = n := by omega
  have hn5 : n - 5 + 5 = n := by omega
  generalize ht : n - 5 = t at *
  have he : n = t + 5 := by omega
  subst n
  norm_num at *
  nlinarith

/-- An integer floor root, specified using a finite supremum. -/
noncomputable def sharpFloorRoot (d a : ℕ) : ℕ :=
  ((Finset.range (a + 1)).filter fun r => r ^ d ≤ a).sup id

private theorem le_sharpFloorRoot {d a r : ℕ} (hd : 0 < d) (h : r ^ d ≤ a) :
    r ≤ sharpFloorRoot d a := by
  classical
  apply Finset.le_sup (f := id)
  refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_, h⟩
  by_cases hr : r = 0
  · omega
  · have hh : r ≤ r ^ d := le_self_pow (by omega) (by omega)
    omega

/-- The radical formula (R), with a freely chosen cardinality budget. -/
noncomputable def sharpOddRadical (k n C : ℕ) : ℕ :=
  min (n - k - 1) (max (3 * k)
    (k - 1 + sharpFloorRoot (k + 1) (2 * (k + 1).factorial * C)))

/-- The elementary power estimate underlying (R). -/
public theorem ballotTailCount_power_bound {k w C : ℕ}
    (hk : 2 ≤ k) (hw : 3 * k + 1 ≤ w) (hC : ballotTailCount k w ≤ C) :
    (w - k + 1) ^ (k + 1) ≤ 2 * (k + 1).factorial * C := by
  have hr := Nat.choose_succ_right_eq (w + 1) k
  have hcoef : 2 * (k + 1) ≤ w + 1 - k := by omega
  have hm := Nat.mul_le_mul_left (Nat.choose (w + 1) k) hcoef
  have hdouble : 2 * Nat.choose (w + 1) k ≤ Nat.choose (w + 1) (k + 1) := by
    have hh : (k + 1) * (2 * Nat.choose (w + 1) k) ≤
        (k + 1) * Nat.choose (w + 1) (k + 1) := by nlinarith
    exact Nat.le_of_mul_le_mul_left hh (by omega)
  have hge : Nat.choose (w + 1) k ≤ Nat.choose (w + 1) (k + 1) := by omega
  have hd := Nat.sub_add_cancel hge
  have hsmall : ¬w + 1 ≤ 2 * k + 1 := by omega
  simp only [ballotTailCount, ite_eq_right hsmall] at hC
  have hbin : Nat.choose (w + 1) (k + 1) ≤ 2 * C := by omega
  have hp := Nat.pow_sub_le_descFactorial (w + 1) (k + 1)
  rw [Nat.descFactorial_eq_factorial_mul_choose] at hp
  have he : w + 1 + 1 - (k + 1) = w - k + 1 := by omega
  rw [he] at hp
  have hm' := Nat.mul_le_mul_left (k + 1).factorial hbin
  nlinarith

/-- The finite inverse-binomial cutoff is bounded by the closed radical formula. -/
public theorem ballotCutoff_le_radical {k n C : ℕ} (hk : 2 ≤ k) :
    ballotCutoff k n C ≤ sharpOddRadical k n C := by
  classical
  apply Finset.sup_le
  intro w hw
  obtain ⟨hwr, hC⟩ := Finset.mem_filter.mp hw
  have hwr := Finset.mem_range.mp hwr
  dsimp only [id]
  apply le_min (by omega)
  by_cases hsmall : w ≤ 3 * k
  · exact hsmall.trans (le_max_left _ _)
  · have hp := ballotTailCount_power_bound hk (by omega : 3 * k + 1 ≤ w) hC
    have hr := le_sharpFloorRoot (by omega : 0 < k + 1) hp
    have he : w = k - 1 + (w - k + 1) := by omega
    have : w ≤ k - 1 + sharpFloorRoot (k + 1) (2 * (k + 1).factorial * C) := by omega
    exact this.trans (le_max_right _ _)

/-- W19's original budget, independent of any Waring upper bound. -/
def sharpOddBudget (k n : ℕ) : ℕ := ∑ j ∈ Finset.range k, Nat.choose n j

private theorem sharpOddBudget_le_pow {k n : ℕ} (hn : 0 < n) :
    sharpOddBudget k n ≤ k * n ^ (k - 1) := by
  unfold sharpOddBudget
  calc
    _ ≤ ∑ j ∈ Finset.range k, n ^ (k - 1) := by
      apply Finset.sum_le_sum
      intro j hj
      have hj := Finset.mem_range.mp hj
      calc
        Nat.choose n j ≤ n.descFactorial j := by
          rw [Nat.choose_eq_descFactorial_div_factorial]
          exact Nat.div_le_self _ _
        _ ≤ n ^ j := Nat.descFactorial_le_pow n j
        _ ≤ n ^ (k - 1) := Nat.pow_le_pow_right hn (by omega)
    _ = _ := by simp

/-- The inverse-binomial cutoff is eventually below normalized growth.
This is a fully discrete version of the o(n) argument in (T∞). -/
public theorem odd_sharp_eventually_normalized (k : ℕ) (hk : 2 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀,
      k * ballotCutoff k n (sharpOddBudget k n) ≤ n + k - 1 := by
  classical
  let a := (2 * k) ^ (k + 1) * (2 * (k + 1).factorial * k)
  refine ⟨3 * k * k + a + 2, ?_⟩
  intro n hn
  have hnpos : 0 < n := by omega
  have hnk : n + k - 1 + 1 = n + k := by omega
  have hbudget := sharpOddBudget_le_pow (k := k) hnpos
  have hpoint (w : ℕ) (hw : w ∈ (Finset.range (n - k)).filter
      (fun w => ballotTailCount k w ≤ sharpOddBudget k n)) :
      w ≤ (n + k - 1) / k := by
    apply (Nat.le_div_iff_mul_le (by omega : 0 < k)).mpr
    obtain ⟨hwr, hC⟩ := Finset.mem_filter.mp hw
    by_cases hsmall : w ≤ 3 * k
    · have hm := Nat.mul_le_mul_left k hsmall
      nlinarith
    · by_contra hbad
      have hp := ballotTailCount_power_bound hk (by omega : 3 * k + 1 ≤ w) hC
      let t := w - k + 1
      have ht : t + k = w + 1 := by dsimp [t]; omega
      have hmul := congrArg (fun z => k * z) ht
      have htn : n ≤ 2 * k * t := by nlinarith
      have hpow : n ^ (k + 1) ≤ a * n ^ (k - 1) := by
        calc
          _ ≤ (2 * k * t) ^ (k + 1) := Nat.pow_le_pow_left htn _
          _ = (2 * k) ^ (k + 1) * t ^ (k + 1) := mul_pow _ _ _
          _ ≤ (2 * k) ^ (k + 1) * (2 * (k + 1).factorial * sharpOddBudget k n) :=
            Nat.mul_le_mul_left _ hp
          _ ≤ (2 * k) ^ (k + 1) * (2 * (k + 1).factorial * (k * n ^ (k - 1))) :=
            Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hbudget)
          _ = _ := by dsimp [a]; ring
      have he : n ^ (k + 1) = n ^ (k - 1) * n ^ 2 := by
        rw [← pow_add]
        congr 1
        omega
      rw [he, Nat.mul_comm a] at hpow
      have hsquare := Nat.le_of_mul_le_mul_left hpow (Nat.pow_pos hnpos)
      nlinarith
  have hcut : ballotCutoff k n (sharpOddBudget k n) ≤ (n + k - 1) / k :=
    Finset.sup_le hpoint
  calc
    _ ≤ k * ((n + k - 1) / k) := Nat.mul_le_mul_left k hcut
    _ ≤ _ := by simpa [Nat.mul_comm] using Nat.div_mul_le_self (n + k - 1) k

/-- For all sufficiently large n the sharp engine has exactly the (T∞) bonus. -/
public theorem odd_sharp_eventual_bonus (k : ℕ) (hk : 2 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀,
      sharpOddBonus k n (ballotCutoff k n (sharpOddBudget k n)) =
        ceilDiv (k * (Nat.choose n k - Nat.choose n (k - 1))) (n - 1) := by
  obtain ⟨N₀, hN⟩ := odd_sharp_eventually_normalized k hk
  refine ⟨max N₀ (2 * k + 1), ?_⟩
  intro n hn
  exact sharpOddBonus_eq_normalized hk (by omega) (hN n (by omega))

/-- The proposed bonus is always below the previous squarefree layer. -/
public theorem sharpOddBonus_le_choose_prev {k n : ℕ} (hk : 2 ≤ k)
    (hn : 2 * k + 1 ≤ n) (W : ℕ) : sharpOddBonus k n W ≤ Nat.choose n (k - 1) := by
  have hr := Nat.choose_succ_right_eq n (k - 1)
  rw [show k - 1 + 1 = k by omega] at hr
  have ha : k ≤ n - (k - 1) := by omega
  have hm := Nat.mul_le_mul_left (Nat.choose n (k - 1)) ha
  have hge : Nat.choose n (k - 1) ≤ Nat.choose n k := by nlinarith
  have hd := Nat.sub_add_cancel hge
  have ha' : n - (k - 1) ≤ n - 1 + k := by omega
  have hm' := Nat.mul_le_mul_left (Nat.choose n (k - 1)) ha'
  have hmax := Nat.mul_le_mul_right (Nat.choose n (k - 1))
    (le_max_left (n - 1) (k * (W - 1)))
  have hbound : k * (Nat.choose n k - Nat.choose n (k - 1)) ≤
      max (n - 1) (k * (W - 1)) * Nat.choose n (k - 1) := by nlinarith
  unfold sharpOddBonus ceilDiv
  apply (Nat.div_le_iff_le_mul_add_pred (by omega : 0 < max (n - 1) (k * (W - 1)))).mpr
  omega

/-- The complete budget-free compatible-layer version of (T).
If c is already large the bound is automatic; otherwise the strict plateau
budget supplies the missing-family budget. No Waring upper bound is used. -/
public theorem odd_sharp_bound_of_compatible_layers {n k c : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (B E B_next E_next : Finset (Finset (Fin n)))
    (hBE : B ⊆ E) (hE : E = ballotFamily n (2 * k + 1) (k + 1))
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : (survivors (layer n (k + 1)) L).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + B.card)
    (hplateau_next : (survivors (layer n (k + 2)) L).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card) :
    Nat.choose n k + sharpOddBonus k n (ballotCutoff k n (sharpOddBudget k n)) ≤
      Nat.choose n k + c := by
  by_cases hc : c < Nat.choose n (k - 1)
  · apply odd_sharp_bound_of_compatible_layers_with_budget hk hn L hL B E B_next E_next
      hBE hE hshadow hBshadow hcard hcard_next hplateau hplateau_next
    have hmissing : (E \ B).card ≤ c := by
      rw [Finset.card_sdiff_of_subset hBE]
      have := Finset.card_le_card hBE
      omega
    have hbudget : Nat.choose n (k - 1) ≤ sharpOddBudget k n := by
      apply Finset.single_le_sum (fun j _ => Nat.zero_le (Nat.choose n j))
      exact Finset.mem_range.mpr (by omega)
    omega
  · exact Nat.add_le_add_left ((sharpOddBonus_le_choose_prev hk hn _).trans (by omega)) _

/-- The audit's smaller budget is automatic below the proposed bound.
This is the compatible-layer engine used by the n = 36 septic threshold. -/
public theorem odd_sharp_bound_of_compatible_layers_strict_budget {n k c : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n)
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (B E B_next E_next : Finset (Finset (Fin n)))
    (hBE : B ⊆ E) (hE : E = ballotFamily n (2 * k + 1) (k + 1))
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : (survivors (layer n (k + 1)) L).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + B.card)
    (hplateau_next : (survivors (layer n (k + 2)) L).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card) :
    Nat.choose n k + sharpOddBonus k n (ballotCutoff k n (Nat.choose n (k - 1) - 1)) ≤
      Nat.choose n k + c := by
  by_cases hc : c < Nat.choose n (k - 1)
  · apply odd_sharp_bound_of_compatible_layers_with_budget hk hn L hL B E B_next E_next
      hBE hE hshadow hBshadow hcard hcard_next hplateau hplateau_next
    have hmissing : (E \ B).card ≤ c := by
      rw [Finset.card_sdiff_of_subset hBE]
      have := Finset.card_le_card hBE
      omega
    omega
  · exact Nat.add_le_add_left ((sharpOddBonus_le_choose_prev hk hn _).trans (by omega)) _

private theorem power_gap_le (a b r : ℕ) (hab : a ≤ b) :
    b ^ (r + 1) ≤ a ^ (r + 1) + (r + 1) * (b - a) * b ^ r := by
  induction r with
  | zero => simp; omega
  | succ r ih =>
    have hp := Nat.pow_le_pow_left hab (r + 1)
    have hm := Nat.mul_le_mul_left (b - a) hp
    have he : b * a ^ (r + 1) = a ^ (r + 1 + 1) + (b - a) * a ^ (r + 1) := by
      rw [pow_succ]
      have hs : a + (b - a) = b := Nat.add_sub_of_le hab
      calc
        _ = (a + (b - a)) * a ^ (r + 1) := by rw [hs, pow_succ]
        _ = _ := by ring
    calc
      b ^ (r + 1 + 1) = b * b ^ (r + 1) := by rw [pow_succ]; ring
      _ ≤ b * (a ^ (r + 1) + (r + 1) * (b - a) * b ^ r) := Nat.mul_le_mul_left b ih
      _ = a ^ (r + 1 + 1) + (b - a) * a ^ (r + 1) +
          (r + 1) * (b - a) * b ^ (r + 1) := by rw [Nat.mul_add, he, pow_succ]; ring
      _ ≤ a ^ (r + 1 + 1) + (b - a) * b ^ (r + 1) +
          (r + 1) * (b - a) * b ^ (r + 1) := by omega
      _ = _ := by ring

private theorem choose_le_power (n j : ℕ) : Nat.choose n j ≤ n ^ j := by
  calc
    _ ≤ n.descFactorial j := by
      rw [Nat.choose_eq_descFactorial_div_factorial]
      exact Nat.div_le_self _ _
    _ ≤ _ := Nat.descFactorial_le_pow n j

/-- An explicit leading-coefficient estimate for the previous binomial layer. -/
public theorem choose_prev_power_error {k n : ℕ} (hk : 2 ≤ k) (hn : k ≤ n) :
    n ^ (k - 1) ≤ (k - 1).factorial * Nat.choose n (k - 1) +
      (k - 1) * (k - 2) * n ^ (k - 2) := by
  have he : k - 2 + 1 = k - 1 := by omega
  have hgap := power_gap_le (n + 1 - (k - 1)) n (k - 2) (by omega)
  rw [he] at hgap
  have hlow := Nat.pow_sub_le_descFactorial n (k - 1)
  rw [Nat.descFactorial_eq_factorial_mul_choose] at hlow
  have hdiff : n - (n + 1 - (k - 1)) = k - 2 := by omega
  rw [hdiff] at hgap
  omega

private theorem le_ceilDiv_mul {a d : ℕ} (hd : 0 < d) : a ≤ d * ceilDiv a d := by
  have hr := Nat.mod_lt (a + d - 1) hd
  have he := Nat.mod_add_div (a + d - 1) d
  unfold ceilDiv
  omega

/-- Enlarging the cutoff can only weaken the bonus. -/
public theorem sharpOddBonus_antitone {k n W V : ℕ} (hn : 2 ≤ n) (hWV : W ≤ V) :
    sharpOddBonus k n V ≤ sharpOddBonus k n W := by
  let a := k * (Nat.choose n k - Nat.choose n (k - 1))
  let d := max (n - 1) (k * (W - 1))
  let e := max (n - 1) (k * (V - 1))
  have hd : 0 < d := by dsimp [d]; omega
  have he : 0 < e := by dsimp [e]; omega
  have hde : d ≤ e := max_le_max le_rfl
    (Nat.mul_le_mul_left k (Nat.sub_le_sub_right hWV 1))
  have hb := le_ceilDiv_mul (a := a) hd
  have hm := Nat.mul_le_mul_right (ceilDiv a d) hde
  change (a + e - 1) / e ≤ ceilDiv a d
  apply (Nat.div_le_iff_le_mul_add_pred he).mpr
  omega

/-- The closed radical bonus is a valid weakening of the inverse-binomial bonus. -/
public theorem sharpOddBonus_radical_le {k n C : ℕ} (hk : 2 ≤ k) (hn : 2 ≤ n) :
    sharpOddBonus k n (sharpOddRadical k n C) ≤ sharpOddBonus k n (ballotCutoff k n C) :=
  sharpOddBonus_antitone hn (ballotCutoff_le_radical hk)

/-- Normalized growth loses only a bounded multiple of n^(k-2) from the
previous binomial layer. -/
public theorem normalized_bonus_prev_error {k n : ℕ} (hk : 2 ≤ k)
    (hn : 2 * k + 1 ≤ n) :
    Nat.choose n (k - 1) ≤
      ceilDiv (k * (Nat.choose n k - Nat.choose n (k - 1))) (n - 1) +
        4 * k * n ^ (k - 2) := by
  let P := Nat.choose n (k - 1)
  let B := ceilDiv (k * (Nat.choose n k - P)) (n - 1)
  have hr := Nat.choose_succ_right_eq n (k - 1)
  rw [show k - 1 + 1 = k by omega] at hr
  have hcoef := Nat.mul_le_mul_left P (show k ≤ n - (k - 1) by omega)
  have hge : P ≤ Nat.choose n k := by dsimp [P] at *; nlinarith
  have hd := Nat.sub_add_cancel hge
  have hceil : k * (Nat.choose n k - P) ≤ (n - 1) * B := le_ceilDiv_mul (by omega)
  have hsub := congrArg (fun z => z * P)
    (show n - (k - 1) + (k - 1) = n by omega)
  have hsub' := congrArg (fun z => z * P) (show k - 1 + 1 = k by omega)
  have hn1 := congrArg (fun z => z * P) (show n - 1 + 1 = n by omega)
  have hbalance : (n - 1) * P ≤ (n - 1) * B + (2 * k) * P := by
    dsimp [P] at *
    nlinarith
  have hp : P ≤ n * n ^ (k - 2) := by
    have he : n ^ (k - 1) = n * n ^ (k - 2) := by
      rw [← pow_succ']
      congr 1
      omega
    exact (choose_le_power n (k - 1)).trans_eq he
  have hn2 : n ≤ 2 * (n - 1) := by omega
  have hco : (2 * k) * P ≤ (n - 1) * (4 * k * n ^ (k - 2)) := by
    calc
      _ ≤ (2 * k) * (n * n ^ (k - 2)) := Nat.mul_le_mul_left _ hp
      _ ≤ (2 * k) * ((2 * (n - 1)) * n ^ (k - 2)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hn2)
      _ = _ := by ring
  have hh : (n - 1) * P ≤ (n - 1) * (B + 4 * k * n ^ (k - 2)) := by nlinarith
  exact Nat.le_of_mul_le_mul_left hh (by omega)

/-- Explicit, factorial-scaled error bounds for the asymptotically exact
bonus coefficient. These two inequalities express n^(k-1)/(k-1)! + O_k(n^(k-2))
without choosing an analytic asymptotics library. They apply to any bonus
between the sharp lower bound and the inherited sum upper bound. -/
public theorem odd_sharp_asymptotic_sandwich (k : ℕ) (hk : 2 ≤ k) :
    ∃ C N₀ : ℕ, ∀ n ≥ N₀, ∀ b : ℕ,
      sharpOddBonus k n (ballotCutoff k n (sharpOddBudget k n)) ≤ b →
      b ≤ sharpOddBudget k n →
      (k - 1).factorial * b ≤ n ^ (k - 1) + C * n ^ (k - 2) ∧
      n ^ (k - 1) ≤ (k - 1).factorial * b + C * n ^ (k - 2) := by
  obtain ⟨N₀, hN⟩ := odd_sharp_eventual_bonus k hk
  let C := (k - 1).factorial * (5 * k) + (k - 1) * (k - 2)
  refine ⟨C, max N₀ (2 * k + 1), ?_⟩
  intro n hn b hlow hupp
  rw [hN n (by omega)] at hlow
  have hn' : 2 * k + 1 ≤ n := by omega
  have hprev := normalized_bonus_prev_error hk hn'
  have hpower := choose_prev_power_error hk (by omega : k ≤ n)
  have hlowmul := Nat.mul_le_mul_left (k - 1).factorial (hprev.trans
    (Nat.add_le_add_right hlow _))
  have hupper : sharpOddBudget k n ≤ Nat.choose n (k - 1) + (k - 1) * n ^ (k - 2) := by
    have he : k - 1 + 1 = k := by omega
    have hs := sharpOddBudget_le_pow (k := k - 1) (by omega : 0 < n)
    change (∑ j ∈ Finset.range k, Nat.choose n j) ≤ _
    conv_lhs => rw [← he, Finset.sum_range_succ]
    have he' : k - 1 - 1 = k - 2 := by omega
    simp only [sharpOddBudget, he'] at hs
    omega
  have hbin : (k - 1).factorial * Nat.choose n (k - 1) ≤ n ^ (k - 1) := by
    rw [← Nat.descFactorial_eq_factorial_mul_choose]
    exact Nat.descFactorial_le_pow _ _
  have huppmul := Nat.mul_le_mul_left (k - 1).factorial (hupp.trans hupper)
  have hC1 : (k - 1).factorial * (k - 1) ≤ C := by
    have hm := Nat.mul_le_mul_left (k - 1).factorial (show k - 1 ≤ 5 * k by omega)
    dsimp [C]
    omega
  have hC2 : (k - 1).factorial * (4 * k) + (k - 1) * (k - 2) ≤ C := by dsimp [C]; nlinarith
  have hm1 := Nat.mul_le_mul_right (n ^ (k - 2)) hC1
  have hm2 := Nat.mul_le_mul_right (n ^ (k - 2)) hC2
  constructor <;> nlinarith

end WaringEsymm4
