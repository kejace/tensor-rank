module

public import WaringEsymm4.KruskalKatonaShadowBridge
public import WaringEsymm4.InitialIdealAndLocalSaturationBridge

/-!
# The ten-variable sextic obstruction

A squarefree shadow inequality gives the sufficient bound `M₆ ≥ 44`.
Formula (4) then leaves the profiles `[8]` and `[7,1]`. At most eight
high survivors have local degree above five: their squarefree supports
are subsets of at most seven vertices and have size six or seven.
Compressing the remaining survivors gives `h_J(5) ≥ 120`, the exact input
to the sealed colon contradiction. This also handles the length-128
Boolean-cube boundary without requiring cubic Macaulay growth.
-/

namespace WaringEsymm4
open MvPolynomial
namespace SexticTenGe129Theorem
open SexticNineGe94
open MvPolynomial Finset BorderApolarity QModule LogBorder QuinticExact78910
open FormulaFourProfileCapacity InitialIdealAndLocalSaturationBridge
open KruskalKatonaShadowBridge SexticEightAndNineBridge
open scoped Classical
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem binary_le_iff (s t : Finset (Fin 10)) :
    (∑ i ∈ s, 2 ^ i.val) ≤ (∑ i ∈ t, 2 ^ i.val) ↔ toColex s ≤ toColex t := by
  simpa only [Finset.sum_image Fin.val_injective.injOn] using
    (Finset.geomSum_le_geomSum_iff_toColex_le_toColex
      (s := s.image Fin.val) (t := t.image Fin.val) (n := 2) (by decide)).trans
      (Finset.Colex.toColex_image_le_toColex_image Fin.val_strictMono)
private def layerPrefix (s : Finset (Fin 10)) : Finset (Finset (Fin 10)) :=
  (univ.powersetCard s.card).filter fun t =>
    (∑ i ∈ t, 2 ^ i.val) ≤ (∑ i ∈ s, 2 ^ i.val)
private theorem layerPrefix_eq (s : Finset (Fin 10)) :
    layerPrefix s = Finset.Colex.initSeg s := by
  ext t
  simp [layerPrefix, Finset.Colex.mem_initSeg, Finset.mem_powersetCard,
    binary_le_iff, eq_comm]
private theorem colex_rank_certificate : ∀ s : Finset (Fin 10), ∀ hs : s.Nonempty,
    (layerPrefix (s.erase (s.min' hs))).card =
      binomialShadow (layerPrefix s).card s.card := by
  decide +kernel
private theorem colex_certificate (s : Finset (Fin 10)) (hs : s.Nonempty) :
    (shadow (Finset.Colex.initSeg s)).card =
      binomialShadow (Finset.Colex.initSeg s).card s.card := by
  rw [Finset.Colex.shadow_initSeg hs]
  simpa only [layerPrefix_eq] using colex_rank_certificate s hs
private theorem card_colex_shadow_eq_binomialShadow {q : ℕ}
    (C : Finset (Finset (Fin 10))) (hC : Finset.Colex.IsInitSeg C q)
    (hq : 1 ≤ q) :
    (shadow C).card = binomialShadow C.card q := by
  obtain rfl | hne := C.eq_empty_or_nonempty
  · cases q <;> simp [binomialShadow]
  obtain ⟨s, hs, rfl⟩ := hC.exists_initSeg hne
  exact hs ▸ colex_certificate s (Finset.card_pos.mp (by omega))
private theorem binomialShadow_le_shadow {q : ℕ} (F : Finset (Finset (Fin 10)))
    (hF : (F : Set (Finset (Fin 10))).Sized q) (hq : 1 ≤ q) :
    binomialShadow F.card q ≤ (shadow F).card := by
  classical
  have hsub : F ⊆ (univ : Finset (Fin 10)).powersetCard q := by
    intro s hs
    exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hF hs⟩
  have hcard : F.card ≤ Nat.choose 10 q := by
    simpa using Finset.card_le_card hsub
  obtain ⟨C, hC, hCF⟩ := exists_colex_prefix hcard
  have hkk := Finset.kruskal_katona hF hCF.le hC
  rw [card_colex_shadow_eq_binomialShadow C hC hq, hCF] at hkk
  exact hkk
private theorem card_complementFamily {n : ℕ} (F : Finset (Finset (Fin n))) :
    (F.image (fun s => sᶜ)).card = F.card := by
  classical
  exact Finset.card_image_of_injective _ (fun s t h => compl_injective h)
private theorem binomialShadow_le_upperShadow {d : ℕ}
    (B C : Finset (Finset (Fin 10))) (hd : d < 10)
    (hB : (B : Set (Finset (Fin 10))).Sized d)
    (hup : ∀ s ∈ B, ∀ t : Finset (Fin 10), s ⊆ t → t.card = d + 1 → t ∈ C) :
    binomialShadow B.card (10 - d) ≤ C.card := by
  classical
  let F := B.image (fun s => sᶜ)
  have hF : (F : Set (Finset (Fin 10))).Sized (10 - d) := by
    intro t ht
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp ht
    simp [Finset.card_compl, hB hs]
  have hshadow := binomialShadow_le_shadow F hF (by omega)
  have hsub : shadow F ⊆ C.image (fun s => sᶜ) := by
    intro v hv
    obtain ⟨t, ht, hvt, hc⟩ := Finset.mem_shadow_iff_exists_mem_card_add_one.mp hv
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp ht
    have hsc := hB hs
    have hvc : vᶜ.card = d + 1 := by
      have htc : sᶜ.card = 10 - d := by simp [Finset.card_compl, hsc]
      have hsmall := Finset.card_le_univ v
      simp only [Fintype.card_fin] at hsmall
      rw [Finset.card_compl, Fintype.card_fin]
      omega
    have hinc : s ⊆ vᶜ := by simpa using Finset.compl_subset_compl.mpr hvt
    exact Finset.mem_image.mpr ⟨vᶜ, hup s hs vᶜ hinc hvc, compl_compl v⟩
  have hle := Finset.card_le_card hsub
  rw [card_complementFamily] at hle
  have he : F.card = B.card := card_complementFamily B
  rw [he] at hshadow
  exact hshadow.trans hle
private theorem extracted_hilbert_eq_rank {r : ℕ} (S : SaturatedTheoremKData 10 r)
    (hr : r ≤ 128) {d : ℕ} (hd : 3 ≤ d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 10 d ⧸ S.fullI d) = r := by
  rw [S.hilbert, min_eq_left]
  have hc : 128 ≤ Fintype.card (OrderedExp 10 3) := by
    have h := SexticNineUnconditional94.cubic_card_lower 10
    norm_num [Nat.choose] at h
    omega
  exact hr.trans (hc.trans (SexticNineUnconditional94.orderedExp_card_mono (by decide) hd))
private noncomputable def moduleDimension {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (Q (K := ℂ) 10 d ⧸ (S.fullI d).comap (Q (K := ℂ) 10 d).subtype)
private noncomputable def squarefreeDimension {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (HomogPoly (K := ℂ) 10 d ⧸ (S.fullI d ⊔ Q (K := ℂ) 10 d))
private noncomputable def idealDimension {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) : ℕ :=
  Nat.choose 10 d - squarefreeDimension S d
private theorem squarefreeDimension_le_choose {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) :
    squarefreeDimension S d ≤ Nat.choose 10 d := by
  have h := Submodule.finrank_mono
    (show Q (K := ℂ) 10 d ≤ S.fullI d ⊔ Q (K := ℂ) 10 d from le_sup_right)
  have hQ := (Q (K := ℂ) 10 d).finrank_quotient_add_finrank
  have hS := (S.fullI d ⊔ Q (K := ℂ) 10 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ
  unfold squarefreeDimension
  omega
private theorem idealDimension_add_squarefreeDimension {r : ℕ}
    (S : SaturatedTheoremKData 10 r) (d : ℕ) :
    idealDimension S d + squarefreeDimension S d = Nat.choose 10 d := by
  exact Nat.sub_add_cancel (squarefreeDimension_le_choose S d)
private theorem extracted_dimension_split {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) :
    squarefreeDimension S d + moduleDimension S d =
      Module.finrank ℂ (HomogPoly (K := ℂ) 10 d ⧸ S.fullI d) := by
  exact sqfreeQuotientDim_add_qQuotientDim (N := d) le_rfl
    (fun m => S.fullI m.val)
private theorem extracted_balance {r : ℕ} (S : SaturatedTheoremKData 10 r)
    (hr : r ≤ 128) {d : ℕ} (hd : 3 ≤ d) :
    r + idealDimension S d = Nat.choose 10 d + moduleDimension S d := by
  have hsplit := extracted_dimension_split S d
  rw [extracted_hilbert_eq_rank S hr hd] at hsplit
  have hb := idealDimension_add_squarefreeDimension S d
  omega
private theorem idealDimension_le_choose {r : ℕ} (S : SaturatedTheoremKData 10 r) (d : ℕ) :
    idealDimension S d ≤ Nat.choose 10 d := Nat.sub_le _ _
private theorem extracted_cubic_le_Q {r : ℕ} (S : SaturatedTheoremKData 10 r) :
    S.fullI 3 ≤ Q (K := ℂ) 10 3 := by
  rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (by decide) (by decide)]
  intro p hp
  exact (mem_apolarIdeal_iff _ p).mpr (S.apolar 3 (by decide) p hp)
private theorem extracted_idealDimension_three {r : ℕ} (S : SaturatedTheoremKData 10 r) :
    idealDimension S 3 = 0 := by
  have he : squarefreeDimension S 3 = Nat.choose 10 3 := by
    unfold squarefreeDimension
    rw [sup_eq_right.mpr (extracted_cubic_le_Q S), finrank_quotient_Q_eq_choose]
  simp [idealDimension, he]
private theorem extracted_cubic_dimension {r : ℕ} (S : SaturatedTheoremKData 10 r)
    (hr : r ≤ 128) :
    moduleDimension S 3 = r - 120 ∧ moduleDimension S 3 ≤ 8 ∧ 120 ≤ r := by
  have h := extracted_balance S hr (d := 3) le_rfl
  rw [extracted_idealDimension_three] at h
  norm_num [Nat.choose] at h
  omega
private theorem extracted_shadow_bound {D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 10 m.val))
    (hI : IsGradedIdeal I) (hd : d < 10) (_hD : d + 1 ≤ D) :
    binomialShadow (idealFaces I d).card (10 - d) ≤ (idealFaces I (d + 1)).card := by
  apply binomialShadow_le_upperShadow _ _ hd (idealFaces_sized I)
  intro s hs t hst htc
  have ht := idealFaces_upward I hI hs hst
  simpa only [htc] using ht
private theorem extracted_idealDimension_shadow_bound {r d : ℕ}
    (S : SaturatedTheoremKData 10 r) (hd : d < 10) :
    binomialShadow (idealDimension S d) (10 - d) ≤ idealDimension S (d + 1) := by
  let I := fun m : Fin (d + 2) => S.fullI m.val
  have hI : IsGradedIdeal I := fun m _ i p hp => S.fullGraded m.val i p hp
  have hh := extracted_shadow_bound I hI hd (by omega)
  have he0 := idealFaces_card I (⟨d, by omega⟩ : Fin (d + 2))
  have he1 := idealFaces_card I (⟨d + 1, by omega⟩ : Fin (d + 2))
  change (idealFaces I d).card = idealDimension S d at he0
  change (idealFaces I (d + 1)).card = idealDimension S (d + 1) at he1
  rwa [he0, he1] at hh
private theorem shadow_threshold : ∀ u : Fin 253,
    124 ≤ u.val → 126 ≤ binomialShadow u.val 5 := by decide +kernel
private theorem sixth_layer_lower (S : SaturatedTheoremKData 10 128) :
    44 ≤ moduleDimension S 6 := by
  have h5 := extracted_balance S le_rfl (d := 5) (by omega)
  have h6 := extracted_balance S le_rfl (d := 6) (by omega)
  have hb5 := idealDimension_le_choose S 5
  have hs5 := extracted_idealDimension_shadow_bound S (d := 5) (by omega)
  norm_num [Nat.choose] at h5 h6 hb5 hs5
  have ht : 126 ≤ binomialShadow (idealDimension S 5) 5 :=
    shadow_threshold ⟨idealDimension S 5, by omega⟩
      (show 124 ≤ idealDimension S 5 by omega)
  omega
private theorem profile_certificate :
    ∀ a ∈ SexticNineUnconditional94.weakPartitions 8 10 10,
      44 ≤ SexticTenGe129.profileCapacityTen 6 a →
      a = [8,0,0,0,0,0,0,0,0,0] ∨ a = [7,1,0,0,0,0,0,0,0,0] := by
  decide +kernel
private theorem extracted_profiles (S : SaturatedTheoremKData 10 128) :
    rowProfile (initialQExponents S) = [8,0,0,0,0,0,0,0,0,0] ∨
    rowProfile (initialQExponents S) = [7,1,0,0,0,0,0,0,0,0] := by
  have hsum : (rowProfile (initialQExponents S)).sum = 8 := by
    rw [rowProfile_sum_eq_cubic_survivors, initialQ_survivors_eq_finrank]
    exact (extracted_cubic_dimension S le_rfl).1
  have hmem : rowProfile (initialQExponents S) ∈
      SexticNineUnconditional94.weakPartitions 8 10 10 := by
    apply SexticNineUnconditional94.weakPartitions_complete _ hsum
      (rowProfile_length _) _ (rowProfile_sorted _)
    intro x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    exact Finset.card_le_univ _
  apply profile_certificate _ hmem
  have hc := card_nonSquarefree_survivors_le_profileCapacity_ten
    (d := 6) (initialQExponents S) (initialQExponents_upperClosed S)
  rw [initialQ_survivors_eq_finrank] at hc
  exact (sixth_layer_lower S).trans hc
private def localCubic (a i j : Fin 10) : Monomial 10 :=
  fun k => if k = a then 0 else (if k = i then 2 else 0) + if k = j then 1 else 0
private def LocalStandard (R : Fin 10 → Finset (Fin 10)) (a : Fin 10) (u : Monomial 10) : Prop :=
  u a = 0 ∧ ∀ i j, j ∉ R i → ¬ localCubic a i j ≤ u
private theorem full_row_local_squarefree (R : Fin 10 → Finset (Fin 10)) (a : Fin 10)
    (hempty : ∀ i, i ≠ a → R i = ∅) (u : Monomial 10)
    (hu : LocalStandard R a u) : ∀ i, u i ≤ 1 := by
  intro i
  by_cases hi : i = a
  · subst i
    exact hu.1.le.trans (by omega)
  · by_contra hn
    apply hu.2 i a (by simp [hempty i hi])
    intro k
    by_cases hka : k = a
    · simp [localCubic, hka]
    · by_cases hki : k = i
      · subst k
        simp [localCubic, hi]
        omega
      · simp [localCubic, hka, hki]
private def isolatedSquare (b : Fin 10) : Monomial 10 :=
  fun i => if i = b then 2 else 0
private theorem local_square_divides (a i : Fin 10) (u : Monomial 10)
    (hi : 2 ≤ u i) : localCubic a i a ≤ u := by
  intro k
  by_cases hka : k = a
  · simp [localCubic, hka]
  · by_cases hki : k = i
    · subst k
      simpa [localCubic, hka] using hi
    · simp [localCubic, hka, hki]
private theorem eight_one_local_shape (R : Fin 10 → Finset (Fin 10))
    (a b j : Fin 10) (hab : a ≠ b) (hrow : R b = {j})
    (hempty : ∀ i, i ≠ a → i ≠ b → R i = ∅)
    (u : Monomial 10) (hu : LocalStandard R a u) :
    (∀ i, u i ≤ 1) ∨ u = isolatedSquare b := by
  have hother : ∀ i, i ≠ b → u i ≤ 1 := by
    intro i hib
    by_cases hia : i = a
    · subst i
      exact hu.1.le.trans (by omega)
    · by_contra hn
      exact hu.2 i a (by simp [hempty i hia hib])
        (local_square_divides a i u (by omega))
  by_cases hb : u b ≤ 1
  · exact Or.inl (fun i => by by_cases hi : i = b; simpa [hi] using hb; exact hother i hi)
  · right
    have hja : j = a := by
      by_contra hn
      exact hu.2 b a (by simp [hrow, Ne.symm hn])
        (local_square_divides a b u (by omega))
    have hbb : u b ≤ 2 := by
      by_contra hn
      apply hu.2 b b (by simp [hrow, hja, hab.symm])
      intro k
      by_cases hka : k = a
      · simp [localCubic, hka]
      · by_cases hkb : k = b
        · subst k
          simp [localCubic, hka]
          omega
        · simp [localCubic, hka, hkb]
    have hzero : ∀ k, k ≠ b → u k = 0 := by
      intro k hkb
      by_cases hka : k = a
      · subst k
        exact hu.1
      · by_contra hn
        apply hu.2 b k (by simp [hrow, hja, hka])
        intro t
        by_cases hta : t = a
        · simp [localCubic, hta]
        · by_cases htb : t = b
          · subst t
            simp [localCubic, hta, Ne.symm hkb]
            omega
          · by_cases htk : t = k
            · subst t
              simp [localCubic, hta, hkb]
              omega
            · simp [localCubic, hta, htb, htk]
    funext k
    by_cases hkb : k = b
    · subst k
      simp only [isolatedSquare, ite_true]
      omega
    · simp [isolatedSquare, hkb, hzero k hkb]
private theorem singleton_row_local_field (R : Fin 10 → Finset (Fin 10))
    (b j : Fin 10) (hrow : R b = {j}) (u : Monomial 10)
    (hu : LocalStandard R b u) : j = b ∧ u = 0 := by
  have hj : j = b := by
    by_contra hn
    apply hu.2 b b (by simp [hrow, Ne.symm hn])
    intro k
    by_cases hk : k = b <;> simp [localCubic, hk]
  refine ⟨hj, ?_⟩
  funext i
  change u i = 0
  by_cases hi : i = b
  · subst i
    exact hu.1
  · by_contra hn
    apply hu.2 b i (by simp [hrow, hj, hi])
    intro k
    by_cases hkb : k = b
    · simp [localCubic, hkb]
    · by_cases hki : k = i
      · subst k
        simp [localCubic, hkb]
        omega
      · simp [localCubic, hkb, hki]
private theorem empty_row_no_local_standard (R : Fin 10 → Finset (Fin 10))
    (a : Fin 10) (ha : R a = ∅) (u : Monomial 10) : ¬ LocalStandard R a u := by
  intro hu
  apply hu.2 a a (by simp [ha])
  intro k
  by_cases hk : k = a <;> simp [localCubic, hk]
private def dehom (a : Fin 10) (u : Monomial 10) : Monomial 10 :=
  fun i => if i = a then 0 else u i
private theorem degree_dehom (a : Fin 10) (u : Monomial 10) :
    degree (dehom a u) + u a = degree u := by
  classical
  have he : u = fun i => dehom a u i + if i = a then u a else 0 := by
    funext i
    by_cases hi : i = a <;> simp [dehom, hi]
  conv_rhs => rw [he]
  simp [degree, Finset.sum_add_distrib]
private theorem dehom_localStandard (L : Set (Monomial 10)) (hL : UpperClosed L)
    (a : Fin 10) (u : Monomial 10) (hu : u ∉ L) (ha : 3 ≤ u a) :
    LocalStandard (rowSet L) a (dehom a u) := by
  classical
  refine ⟨by simp [dehom], ?_⟩
  intro i j hj hdiv
  have hc : rowCubic i j ∈ L := by simpa [rowSet] using hj
  apply hu (hL hc ?_)
  intro k
  by_cases hk : k = a
  · subst k
    dsimp [rowCubic]
    split_ifs <;> omega
  · simpa [rowCubic, localCubic, dehom, hk] using hdiv k
private theorem profile_local_shapes (L : Set (Monomial 10))
    (hp : rowProfile L = [8, 0, 0, 0, 0, 0, 0, 0, 0, 0] ∨
      rowProfile L = [7, 1, 0, 0, 0, 0, 0, 0, 0, 0]) :
    ∃ a b : Fin 10, a ≠ b ∧ ∀ c u,
      LocalStandard (rowSet L) c u →
      (c = a ∧ ((∀ i, u i ≤ 1) ∨ u = isolatedSquare b)) ∨
      (c = b ∧ u = 0) := by
  classical
  have hsum : ∑ i, rowSize L i = 8 := by
    rw [← rowProfile_sum_eq]
    rcases hp with hp | hp <;> rw [hp] <;> decide
  rcases hp with hp | hp
  · obtain ⟨a, _, ha⟩ := List.mem_map.mp
      (show 8 ∈ rowProfile L by rw [hp]; simp)
    obtain ⟨b, hba⟩ := exists_ne a
    have hempty : ∀ i, i ≠ a → rowSet L i = ∅ := by
      intro i hi
      have hle : rowSize L a + rowSize L i ≤ 8 := by
        calc
          _ = ∑ j ∈ ({a, i} : Finset (Fin 10)), rowSize L j := by simp [Ne.symm hi]
          _ ≤ ∑ j, rowSize L j := Finset.sum_le_sum_of_subset (by simp)
          _ = 8 := hsum
      exact Finset.card_eq_zero.mp (by change rowSize L i = 0; omega)
    refine ⟨a, b, Ne.symm hba, ?_⟩
    intro c u hu
    by_cases hc : c = a
    · subst c
      exact Or.inl ⟨rfl, Or.inl (full_row_local_squarefree _ a hempty u hu)⟩
    · exact (empty_row_no_local_standard _ c (hempty c hc) u hu).elim
  · obtain ⟨a, _, ha⟩ := List.mem_map.mp
      (show 7 ∈ rowProfile L by rw [hp]; simp)
    obtain ⟨b, _, hb⟩ := List.mem_map.mp
      (show 1 ∈ rowProfile L by rw [hp]; simp)
    have hab : a ≠ b := by intro h; subst b; omega
    obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hb
    have hempty : ∀ i, i ≠ a → i ≠ b → rowSet L i = ∅ := by
      intro i hia hib
      have hle : rowSize L a + rowSize L b + rowSize L i ≤ 8 := by
        calc
          _ = ∑ k ∈ ({a, b, i} : Finset (Fin 10)), rowSize L k := by
            simp [hab, Ne.symm hia, Ne.symm hib, Nat.add_assoc]
          _ ≤ ∑ k, rowSize L k := Finset.sum_le_sum_of_subset (by simp)
          _ = 8 := hsum
      exact Finset.card_eq_zero.mp (by change rowSize L i = 0; omega)
    refine ⟨a, b, hab, ?_⟩
    intro c u hu
    by_cases hca : c = a
    · subst c
      exact Or.inl ⟨rfl, eight_one_local_shape _ a b j hab hj hempty u hu⟩
    · by_cases hcb : c = b
      · subst c
        exact Or.inr ⟨rfl, (singleton_row_local_field _ b j hj u hu).2⟩
      · exact (empty_row_no_local_standard _ c (hempty c hca hcb) u hu).elim
private theorem cubic_initialQ_iff {r : ℕ} (S : SaturatedTheoremKData 10 r)
    (u : Monomial 10) (hd : degree u = 3) :
    u ∈ initialQExponents S ↔ u ∈ initialExponents S.fullI := by
  have he : qIntersection S.fullI 3 = S.fullI 3 :=
    inf_eq_left.mpr (extracted_cubic_le_Q S)
  constructor
  · rintro ⟨d, a, ha, rfl⟩
    exact ⟨d, a, leadingIndices_mono inf_le_left ha, rfl⟩
  · rintro ⟨d, a, ha, rfl⟩
    have hd' : d = 3 := (exponentVector_degree a).symm.trans hd
    subst d
    exact ⟨3, a, he.symm ▸ ha, rfl⟩
private theorem rowProfile_initialQ_eq {r : ℕ} (S : SaturatedTheoremKData 10 r) :
    rowProfile (initialQExponents S) = rowProfile (initialExponents S.fullI) := by
  have hrow : rowSet (initialQExponents S) = rowSet (initialExponents S.fullI) := by
    funext i
    ext j
    simp only [rowSet, Finset.mem_filter, Finset.mem_univ, true_and]
    exact not_congr (cubic_initialQ_iff S _ (rowCubic_degree i j))
  have hs : rowSize (initialQExponents S) = rowSize (initialExponents S.fullI) := by
    funext i
    simp only [rowSize, hrow]
  simp only [rowProfile, rowOrder, hs]
private def pure (a : Fin 10) (d : ℕ) : Monomial 10 := fun i => if i = a then d else 0

private theorem high_shape (L : Set (Monomial 10)) (hL : UpperClosed L)
    (a b : Fin 10)
    (hloc : ∀ c v, LocalStandard (rowSet L) c v →
      (c = a ∧ ((∀ i, v i ≤ 1) ∨ v = isolatedSquare b)) ∨ (c = b ∧ v = 0))
    {D : ℕ} (hD : 20 < D) (u : Monomial 10) (hu : u ∉ L) (hd : degree u = D) :
    (3 ≤ u a ∧ ((∀ i, dehom a u i ≤ 1) ∨ dehom a u = isolatedSquare b)) ∨
      u = pure b D := by
  obtain ⟨c, hc⟩ : ∃ c, 3 ≤ u c := by
    by_contra! hn
    have hle : degree u ≤ 20 := by
      calc
        _ ≤ ∑ _ : Fin 10, 2 := Finset.sum_le_sum (fun i _ => by have := hn i; omega)
        _ = 20 := by simp
    omega
  rcases hloc c (dehom c u) (dehom_localStandard L hL c u hu hc) with
    ⟨hca, hs⟩ | ⟨hcb, hz⟩
  · subst c
    exact Or.inl ⟨hc, hs⟩
  · subst c
    right
    have he := degree_dehom b u
    have hub : u b = D := by simpa [hz, degree] using he.trans hd
    funext i
    by_cases hi : i = b
    · subst i; simp [pure, hub]
    · have hh := congrFun hz i
      simpa [pure, dehom, hi] using hh
private def support (a : Fin 10) (u : Monomial 10) : Finset (Fin 10) :=
  Finset.univ.filter fun i => i ≠ a ∧ 0 < u i
private theorem support_spec (a : Fin 10) (u : Monomial 10)
    (hs : ∀ i, dehom a u i ≤ 1) :
    dehom a u = fun i => if i ∈ support a u then 1 else 0 := by
  funext i
  have hi := hs i
  by_cases ha : i = a
  · subst i; simp [dehom, support]
  · simp only [dehom, ha, ite_false] at hi ⊢
    simp only [support, Finset.mem_filter, Finset.mem_univ, true_and]
    split_ifs <;> omega
private theorem support_degree (a : Fin 10) (u : Monomial 10)
    (hs : ∀ i, dehom a u i ≤ 1) : degree (dehom a u) = (support a u).card := by
  rw [support_spec a u hs]
  simp [degree]
private theorem support_rows (L : Set (Monomial 10)) (hL : UpperClosed L)
    (a : Fin 10) (u : Monomial 10) (hu : u ∉ L) (ha : 3 ≤ u a) :
    a ∈ rowSet L a ∧ support a u ⊆ (rowSet L a).erase a := by
  have hrow : ∀ j, 0 < u j → j ∈ rowSet L a := by
    intro j hj
    simp only [rowSet, Finset.mem_filter, Finset.mem_univ, true_and]
    intro hn
    apply hu (hL hn ?_)
    intro i
    by_cases hi : i = a
    · subst i; dsimp [rowCubic]; split_ifs <;> omega
    · simp only [rowCubic, hi, ite_false, zero_add]
      split_ifs with hij
      · subst i; omega
      · exact Nat.zero_le _
  refine ⟨hrow a (by omega), ?_⟩
  intro j hj
  obtain ⟨_, hja, hj⟩ := Finset.mem_filter.mp hj
  exact Finset.mem_erase.mpr ⟨hja, hrow j hj⟩
private theorem support_injective (a : Fin 10) {D : ℕ} {u v : Monomial 10}
    (hu : degree u = D) (hv : degree v = D)
    (hsu : ∀ i, dehom a u i ≤ 1) (hsv : ∀ i, dehom a v i ≤ 1)
    (he : support a u = support a v) : u = v := by
  have hh : dehom a u = dehom a v := by rw [support_spec a u hsu, support_spec a v hsv, he]
  have hdu := degree_dehom a u
  have hdv := degree_dehom a v
  rw [hh] at hdu
  funext i
  by_cases hi : i = a
  · subst i; omega
  · have h := congrFun hh i
    simpa [dehom, hi] using h

private theorem tail_certificate (E : Finset (Fin 10)) (hE : E.card ≤ 7) :
    (E.powerset.filter (fun T => 5 < T.card)).card ≤ 8 := by
  have hc : (E.powerset.filter (fun T => 5 < T.card)).card ≤
      (insert ∅ (E.image (fun i => ({i} : Finset (Fin 10))))).card := by
    apply Finset.card_le_card_of_injOn (fun T => E \ T)
    · intro T hT
      obtain ⟨hT, ht⟩ := Finset.mem_filter.mp hT
      have hsub := Finset.mem_powerset.mp hT
      have hcard : (E \ T).card ≤ 1 := by
        rw [Finset.card_sdiff_of_subset hsub]
        omega
      by_cases hz : E \ T = ∅
      · simp [hz]
      · have heq : (E \ T).card = 1 := by
          have := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hz)
          omega
        obtain ⟨i, hi⟩ := Finset.card_eq_one.mp heq
        apply Finset.mem_insert_of_mem
        exact Finset.mem_image.mpr ⟨i, (Finset.mem_sdiff.mp
          (hi.symm ▸ Finset.mem_singleton_self i)).1, hi.symm⟩
    · intro T hT U hU he
      have hT' := Finset.mem_powerset.mp (Finset.mem_filter.mp hT).1
      have hU' := Finset.mem_powerset.mp (Finset.mem_filter.mp hU).1
      simpa only [Finset.sdiff_sdiff_eq_self hT', Finset.sdiff_sdiff_eq_self hU'] using
        congrArg (fun V => E \ V) he
  exact hc.trans ((Finset.card_insert_le _ _).trans
    ((Nat.add_le_add_right Finset.card_image_le 1).trans (by omega)))

private def homogenize (a : Fin 10) (u : Monomial 10) : Monomial 10 :=
  fun i => u i + if i = a then 5 - degree u else 0
private theorem homogenize_degree (a : Fin 10) (u : Monomial 10)
    (hd : degree u ≤ 5) : degree (homogenize a u) = 5 := by
  simp only [degree, homogenize, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  change degree u + (5 - degree u) = 5
  omega
private noncomputable def compress (a b : Fin 10) (D : ℕ) (u : Monomial 10) : Monomial 10 := by
  classical
  exact if u = pure b D then pure b 5 else
    homogenize a (dehom a u)
private theorem compress_spec (a b : Fin 10) (hab : a ≠ b) {D : ℕ} (hD : 5 ≤ D)
    (u : Monomial 10) (hd : degree u = D)
    (hs : (degree (dehom a u) ≤ 5 ∧ u b ≤ 2) ∨ u = pure b D) :
    ∃ c, degree (compress a b D u) = 5 ∧
      (∀ i, u i = compress a b D u i + if i = c then D - 5 else 0) ∧
      ((c = a ∧ compress a b D u b ≤ 2) ∨
        (c = b ∧ compress a b D u = pure b 5)) := by
  classical
  by_cases hp : u = pure b D
  · refine ⟨b, ?_, ?_, Or.inr ⟨rfl, ?_⟩⟩
    · simp [compress, hp, degree, pure]
    · intro i
      simp only [compress, hp, ite_true, pure]
      split_ifs <;> omega
    · simp [compress, hp]
  · have hh : degree (dehom a u) ≤ 5 ∧ u b ≤ 2 := hs.resolve_right hp
    have he := degree_dehom a u
    refine ⟨a, ?_, ?_, Or.inl ⟨rfl, ?_⟩⟩
    · simpa [compress, hp] using homogenize_degree a (dehom a u) hh.1
    · intro i
      by_cases hi : i = a
      · subst i
        simp only [compress, hp, ite_false, homogenize,
          dehom, ite_true, zero_add]
        omega
      · simp [compress, hp, homogenize, dehom, hi]
    · simpa [compress, hp, homogenize, dehom, hab.symm] using hh.2
private theorem compress_injOn (a b : Fin 10) (hab : a ≠ b) {D : ℕ} (hD : 5 ≤ D)
    (T : Finset (Monomial 10))
    (hT : ∀ u ∈ T, degree u = D ∧
      ((degree (dehom a u) ≤ 5 ∧ u b ≤ 2) ∨ u = pure b D)) :
    Set.InjOn (compress a b D) T := by
  intro u hu v hv he
  obtain ⟨c, _, hcu, hcl⟩ := compress_spec a b hab hD u (hT u hu).1 (hT u hu).2
  obtain ⟨e, _, hev, hel⟩ := compress_spec a b hab hD v (hT v hv).1 (hT v hv).2
  have hce : c = e := by
    rcases hcl with ⟨hc, hcb⟩ | ⟨hc, hcp⟩ <;>
      rcases hel with ⟨he', heb⟩ | ⟨he', hep⟩
    · exact hc.trans he'.symm
    · have hh := congrFun he b
      rw [hep] at hh
      simp only [pure, ite_true] at hh
      omega
    · have hh := congrFun he b
      rw [hcp] at hh
      simp only [pure, ite_true] at hh
      omega
    · exact hc.trans he'.symm
  subst e
  funext i
  have hh := congrFun he i
  have hu' := hcu i
  have hv' := hev i
  omega

private theorem local_transfer (S : SaturatedTheoremKData 10 128) :
    120 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 10 5 ⧸
      degPiece (satAt S.I) 5 (by have := S.hN; omega)) := by
  classical
  have hN := S.hN
  let L := initialExponents S.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ S.fullGraded
  obtain ⟨a, b, hab, hloc⟩ := profile_local_shapes L (by
    simpa only [rowProfile_initialQ_eq] using extracted_profiles S)
  let D := S.N + 32
  have hD : 20 < D := by dsimp [D]; omega
  let T := survivors (fullLayer 10 D) L
  have ht : T.card = 128 := by
    rw [initial_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank S le_rfl (by dsimp [D]; omega)
  have hT : ∀ u ∈ T, degree u = D ∧
      ((3 ≤ u a ∧ ((∀ i, dehom a u i ≤ 1) ∨ dehom a u = isolatedSquare b)) ∨
        u = pure b D) := by
    intro u hu
    obtain ⟨hd, hn⟩ := Finset.mem_filter.mp hu
    have hd' := mem_fullLayer.mp hd
    exact ⟨hd', high_shape L hL a b hloc hD u hn hd'⟩
  let G := T.filter fun u => degree (dehom a u) ≤ 5 ∨ u = pure b D
  let B := T.filter fun u => ¬ (degree (dehom a u) ≤ 5 ∨ u = pure b D)
  have hbad : ∀ u ∈ B, 3 ≤ u a ∧ ∀ i, dehom a u i ≤ 1 := by
    intro u hu
    obtain ⟨hu, hn⟩ := Finset.mem_filter.mp hu
    rcases (hT u hu).2 with ⟨ha, hs⟩ | hp
    · refine ⟨ha, hs.resolve_right ?_⟩
      intro he
      apply hn
      left
      simp [he, degree, isolatedSquare]
    · exact (hn (Or.inr hp)).elim
  have hb : B.card ≤ 8 := by
    by_cases hne : B.Nonempty
    · obtain ⟨u, hu⟩ := hne
      have hlo := (support_rows L hL a u (Finset.mem_filter.mp
        (Finset.mem_filter.mp hu).1).2 (hbad u hu).1).1
      have hsum : ∑ i, rowSize L i = 8 := by
        rw [← rowProfile_sum_eq]
        rcases extracted_profiles S with hp | hp <;>
          simpa [rowProfile_initialQ_eq] using congrArg List.sum hp
      have hrow : rowSize L a ≤ 8 := by
        rw [← hsum]; exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ a)
      have hE : ((rowSet L a).erase a).card ≤ 7 := by
        rw [Finset.card_erase_of_mem hlo]
        change rowSize L a - 1 ≤ 7
        omega
      apply le_trans (b := (((rowSet L a).erase a).powerset.filter
        (fun V => 5 < V.card)).card) _ (tail_certificate _ hE)
      apply Finset.card_le_card_of_injOn (support a)
      · intro v hv
        have hvT := (Finset.mem_filter.mp hv).1
        have hs := (support_rows L hL a v (Finset.mem_filter.mp hvT).2 (hbad v hv).1).2
        refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr hs, ?_⟩
        rw [← support_degree a v (hbad v hv).2]
        have hn := (Finset.mem_filter.mp hv).2
        omega
      · intro v hv w hw he
        exact support_injective a (hT v (Finset.mem_filter.mp hv).1).1
          (hT w (Finset.mem_filter.mp hw).1).1 (hbad v hv).2 (hbad w hw).2 he
    · simp [Finset.not_nonempty_iff_eq_empty.mp hne]
  have hg : 120 ≤ G.card := by
    have hc := T.card_filter_add_card_filter_not
      (fun u => degree (dehom a u) ≤ 5 ∨ u = pure b D)
    change G.card + B.card = T.card at hc
    omega
  have hG : ∀ u ∈ G, degree u = D ∧
      ((degree (dehom a u) ≤ 5 ∧ u b ≤ 2) ∨ u = pure b D) := by
    intro u hu
    obtain ⟨hu, hg⟩ := Finset.mem_filter.mp hu
    refine ⟨(hT u hu).1, ?_⟩
    rcases hg with hg | hp
    · rcases (hT u hu).2 with ⟨_, hs⟩ | hp
      · left
        refine ⟨hg, ?_⟩
        rcases hs with hs | hs
        · have hh := hs b
          simpa only [dehom, hab.symm, ite_false] using hh.trans (by omega)
        · have hh := congrFun hs b
          simpa [dehom, hab.symm, isolatedSquare] using hh.le
      · exact Or.inr hp
    · exact Or.inr hp
  have hsub := compression_image_subset (n := 10) (d := 5)
    (by omega : 5 ≤ S.N) (show S.N ≤ D by dsimp [D]; omega)
    (leadingIndices (degPiece S.I S.N le_rfl)) G (compress a b D)
    (fun u hu => by
      obtain ⟨c, hd, hrec, _⟩ := compress_spec a b hab (by dsimp [D]; omega)
        u (hG u hu).1 (hG u hu).2
      exact ⟨c, hd, hrec⟩)
    (fun u hu v hdiv hv => (Finset.mem_filter.mp (Finset.mem_filter.mp hu).1).2
      (hL ⟨S.N, v, hv, rfl⟩ hdiv))
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (compress_injOn a b hab (by dsimp [D]; omega) G hG),
    Finset.card_image_of_injective _ exponentVector_injective] at hc
  exact (hg.trans hc).trans (hilbert_monomSatAt_le_satAt S.I ⟨5, by omega⟩)

private theorem rank128_contradiction (S : SaturatedTheoremKData 10 128) : False := by
  have hN := S.hN
  have hI := SexticNineUnconditional94.extracted_graded S
  apply SexticTenGe129.sigma610_rank128_colon_contradiction_of_realizes S.hN
    S.I (satAt S.I) hI (satAt_graded S.I) (le_satAt hI)
    (extracted_hilbert_eq_rank S le_rfl le_rfl) (S.apolar 6 le_rfl)
    (fun p hp => (mem_apolarIdeal_iff _ p).mpr (S.apolar 5 (by omega) p hp))
    (SexticNineUnconditional94.extracted_hilbert_le S ⟨5, by omega⟩)
    (local_transfer S) (SexticNineUnconditional94.saturatedIdeal S)
    (coordinateSaturation_saturated _) (SexticNineUnconditional94.extracted_realizes_satAt S)

private theorem borderDecomp_pad {n d r r' : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hd : 0 < d)
    (hb : HasBorderWaringDecompℂ d r F) (hr : r ≤ r') :
    HasBorderWaringDecompℂ d r' F := by
  induction hr with
  | refl => exact hb
  | @step s _ ih =>
    obtain ⟨a, ha⟩ := ih
    refine ⟨fun m => Fin.lastCases 0 (a m), fun γ => ?_⟩
    simpa [Fin.sum_univ_castSucc, Fin.lastCases_castSucc, Fin.lastCases_last,
      zero_pow hd.ne'] using ha γ

end SexticTenGe129Theorem

/-- Every complex border Waring decomposition of the ten-variable sextic
has at least 129 terms. -/
public
theorem esymm_six_ten_borderRank_ge_129
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 10) ℂ 6)) :
    129 ≤ r := by
  by_contra hn
  have hb128 : HasBorderWaringDecompℂ 6 128 (esymm (Fin 10) ℂ 6) :=
    SexticTenGe129Theorem.borderDecomp_pad (by decide) hb (by omega)
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide : 2 ≤ 10) hb128
  exact SexticTenGe129Theorem.rank128_contradiction S


end WaringEsymm4
