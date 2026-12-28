module

public import WaringEsymm4.SexticSevenGe46Theorem
public import WaringEsymm4.QuadraticMacaulayTheorem
public import WaringEsymm4.InitialIdealAndLocalSaturationBridge

/-!
Seven-variable shadow and ordinary Macaulay bridges.
The W15 contraction, harmonic-capacity, and refined Q-growth bounds are
not supplied by the ordinary Macaulay theorem. They remain explicit in
`extracted_three_triple_pinch` in the sealed extraction module.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenGrowthBounds
open Finset BorderApolarity QModule LogBorder SexticSevenGe46Theorem QuinticExact78910
open InitialIdealAndLocalSaturationBridge FormulaFourProfileCapacity
open KruskalKatonaShadowBridge

/-- Shadow commutes with an injective change of the ground labels. -/
theorem shadow_image_map {α β : Type*} [DecidableEq α] [DecidableEq β]
    (f : α ↪ β) (F : Finset (Finset α)) :
    Finset.shadow (F.image (Finset.map f)) =
      (Finset.shadow F).image (Finset.map f) := by
  ext t
  constructor
  · intro ht
    obtain ⟨v, hv, b, hb, rfl⟩ := Finset.mem_shadow_iff.mp ht
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hb
    exact Finset.mem_image.mpr ⟨s.erase a,
      Finset.erase_mem_shadow hs ha, Finset.map_erase f s a⟩
  · intro ht
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨s, hs, a, ha, rfl⟩ := Finset.mem_shadow_iff.mp hv
    rw [Finset.map_erase]
    exact Finset.erase_mem_shadow (Finset.mem_image.mpr ⟨s, hs, rfl⟩)
      (Finset.mem_map.mpr ⟨a, ha, rfl⟩)

/-- The sealed nine-label numerical theorem restricts to seven labels.
No enumeration of families of subsets is needed. -/
theorem binomialShadow_le_shadow {q : ℕ} (F : Finset (Finset (Fin 7)))
    (hF : (F : Set (Finset (Fin 7))).Sized q) (hq : 1 ≤ q) :
    SexticNineGe94.binomialShadow F.card q ≤ (Finset.shadow F).card := by
  let f : Fin 7 ↪ Fin 9 := ⟨fun i => ⟨i.val, by omega⟩,
    fun i j h => Fin.ext (congrArg (fun k : Fin 9 => k.val) h)⟩
  have hsize : (F.image (Finset.map f) : Set (Finset (Fin 9))).Sized q := by
    intro s hs
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hs
    simpa using hF ht
  have h := KruskalKatonaShadowBridge.binomialShadow_le_shadow _ hsize hq
  rwa [shadow_image_map,
    Finset.card_image_of_injective _ (Finset.map_injective f),
    Finset.card_image_of_injective _ (Finset.map_injective f)] at h

/-- Upward closure converts the lower shadow inequality to ideal growth. -/
theorem binomialShadow_le_upperShadow {d : ℕ}
    (B C : Finset (Finset (Fin 7))) (hd : d < 7)
    (hB : (B : Set (Finset (Fin 7))).Sized d)
    (hup : ∀ s ∈ B, ∀ t : Finset (Fin 7), s ⊆ t → t.card = d + 1 → t ∈ C) :
    SexticNineGe94.binomialShadow B.card (7 - d) ≤ C.card := by
  classical
  let F := B.image (fun s => sᶜ)
  have hF : (F : Set (Finset (Fin 7))).Sized (7 - d) := by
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
      have htc : sᶜ.card = 7 - d := by simp [Finset.card_compl, hsc]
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


/-- Squarefree ideal growth for the actual seven-variable extracted ideal. -/
theorem extracted_idealDimension_shadow_bound {r d : ℕ}
    (S : SaturatedTheoremKData 7 r) (hd : d < 7) :
    SexticNineGe94.binomialShadow (idealDimension S d) (7 - d) ≤
      idealDimension S (d + 1) := by
  let I := fun m : Fin (d + 2) => S.fullI m.val
  have hI : IsGradedIdeal I := fun m _ i p hp => S.fullGraded m.val i p hp
  have hh := binomialShadow_le_upperShadow
    (idealFaces I d) (idealFaces I (d + 1)) hd (idealFaces_sized I)
    (by
      intro s hs t hst htc
      simpa only [htc] using idealFaces_upward I hI hs hst)
  have he0 := idealFaces_card I (⟨d, by omega⟩ : Fin (d + 2))
  have he1 := idealFaces_card I (⟨d + 1, by omega⟩ : Fin (d + 2))
  change (idealFaces I d).card = idealDimension S d at he0
  change (idealFaces I (d + 1)).card = idealDimension S (d + 1) at he1
  rwa [he0, he1] at hh

/-- The first of the four pinch hypotheses is unconditional. -/
theorem extracted_hkk (S : SaturatedTheoremKData 7 45) :
    idealDimension S 4 ≤ 10 →
      SexticNineGe94.binomialShadow (idealDimension S 4) 3 ≤ idealDimension S 5 := by
  intro _
  exact extracted_idealDimension_shadow_bound S (by decide : 4 < 7)

/-- Actual nonsquarefree survivor dimensions for the global initial ideal. -/
theorem initialQ_survivors_eq_moduleDimension {r : ℕ}
    (S : SaturatedTheoremKData 7 r) (d : ℕ) :
    ((survivors (fullLayer 7 d) (initialQExponents S)).filter
      (fun m => ∃ i, 2 ≤ m i)).card = moduleDimension S d := by
  rw [initialQ_survivor_layer, Finset.card_image_of_injective _ exponentVector_injective]
  exact extracted_initial_survivors S d

/-- The Q layer is exactly the nonsquarefree part of the full layer. -/
theorem layer_eq_nonSquarefree (n d : ℕ) :
    layer n d = (fullLayer n d).filter (fun m => ∃ i, 2 ≤ m i) := by
  classical
  ext m
  simp only [mem_layer, Finset.mem_filter, mem_fullLayer, InQ]

/-- The cyclic-module decomposition therefore applies directly to extraction. -/
theorem initialQ_layer_card {r : ℕ} (S : SaturatedTheoremKData 7 r) (d : ℕ) :
    (survivors (layer 7 d) (initialQExponents S)).card = moduleDimension S d := by
  classical
  rw [layer_eq_nonSquarefree]
  have he : survivors ((fullLayer 7 d).filter (fun m => ∃ i, 2 ≤ m i))
      (initialQExponents S) =
      (survivors (fullLayer 7 d) (initialQExponents S)).filter
        (fun m => ∃ i, 2 ≤ m i) := by
    ext m
    simp only [survivors, Finset.mem_filter]
    tauto
  rw [he, initialQ_survivors_eq_moduleDimension]

/-- Ordinary Macaulay growth for Q from degree three to four. -/
theorem extracted_macaulay_three {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    moduleDimension S 4 ≤ macaulayUp (moduleDimension S 3) 1 := by
  have h := q_module_macaulayUp_step_one _ (initialQExponents_upperClosed S)
  rwa [initialQ_layer_card, initialQ_layer_card] at h

/-- Ordinary quadratic Macaulay growth for Q from degree four to five.
This bound is weaker than the refined W15 table `q45Max7`. -/
theorem extracted_macaulay_four {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    moduleDimension S 5 ≤ macaulayUp (moduleDimension S 4) 2 := by
  have hdown := (ordinaryCoShadow_bound_iff_downset_bound 7 2).mp
    (fun A hA => quadratic_macaulay_bound A hA)
  have h := q_module_macaulayUp_step_of_downset_bound (by decide : 1 ≤ 2)
    hdown _ (initialQExponents_upperClosed S)
  rwa [initialQ_layer_card, initialQ_layer_card] at h

/-- The cubic row profile counts the ten actual standard cubics. -/
theorem extracted_profile_sum (S : SaturatedTheoremKData 7 45) :
    (rowProfile (initialQExponents S)).sum = 10 := by
  rw [rowProfile_sum_eq_cubic_survivors, initialQ_survivors_eq_moduleDimension]
  exact (extracted_rank45_dimensions S).1

/-- Once the quintic lower bound is available the sealed sieve applies to
an actual initial ideal, rather than an abstract exponent set. -/
theorem extracted_profile_dichotomy_of_M5 (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5) :
    7 ∈ rowProfile (initialQExponents S) ∨
      rowProfile (initialQExponents S) = [6, 4, 0, 0, 0, 0, 0] := by
  apply SexticSevenFullRowPinchCore.sigma67_fullRow_or_profile64 _
    (initialQExponents_upperClosed S) (extracted_profile_sum S)
  rwa [initialQ_survivors_eq_moduleDimension]

/-- Full degree-five image forces the exact degree-six image using KK alone. -/
theorem extracted_b6_eq_six_of_b5_eq_fourteen
    (S : SaturatedTheoremKData 7 45) (h5 : idealDimension S 5 = 14) :
    idealDimension S 6 = 6 := by
  have h := extracted_idealDimension_shadow_bound S (d := 5) (by decide)
  rw [h5] at h
  have he : SexticNineGe94.binomialShadow 14 2 = 6 := by decide +kernel
  rw [he] at h
  exact le_antisymm (extracted_apolar_bounds S).2.2 h

/-- Exact quotient dimensions once the degree-five squarefree image is full. -/
theorem extracted_module_five_six_of_full_image
    (S : SaturatedTheoremKData 7 45) (h5 : idealDimension S 5 = 14) :
    moduleDimension S 5 = 38 ∧ moduleDimension S 6 = 44 := by
  have h6 := extracted_b6_eq_six_of_b5_eq_fourteen S h5
  obtain ⟨_, _, hM5, hM6⟩ := extracted_rank45_dimensions S
  constructor <;> omega

/-- The low-dimensional KK comparisons use only eleven scalar cases. -/
theorem low_quartic_obstruction : ∀ b : Fin 11,
    SexticSevenFullRowPinchCore.q45Max7 (10 + b.val) <
      24 + SexticNineGe94.binomialShadow b.val 3 := by
  decide +kernel

/-- Refined Q growth rules out every quartic ideal dimension at most ten. -/
theorem extracted_b4_ge_eleven_of_refined_growth
    (S : SaturatedTheoremKData 7 45)
    (hgrowth : moduleDimension S 5 ≤
      SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4)) :
    11 ≤ idealDimension S 4 := by
  by_contra hn
  have hb : idealDimension S 4 ≤ 10 := by omega
  have hkk := extracted_hkk S hb
  obtain ⟨_, h4, h5, _⟩ := extracted_rank45_dimensions S
  rw [h4, h5] at hgrowth
  have ht := low_quartic_obstruction ⟨idealDimension S 4, by omega⟩
  change SexticSevenFullRowPinchCore.q45Max7 (10 + idealDimension S 4) <
    24 + SexticNineGe94.binomialShadow (idealDimension S 4) 3 at ht
  omega

/-- Only the contraction bound and refined Q growth remain in this version
of the pinch. The degree-six step uses unconditional KK, without invoking
the stronger harmonic capacity table at its other entries. -/
theorem extracted_rank45_pinch_of_refined_growth_and_full_shadow
    (S : SaturatedTheoremKData 7 45)
    (hfull : 11 ≤ idealDimension S 4 → idealDimension S 5 = 14)
    (hgrowth : moduleDimension S 5 ≤
      SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4)) :
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (12, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (13, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (14, 14, 6) := by
  have h5 := hfull (extracted_b4_ge_eleven_of_refined_growth S hgrowth)
  have h6 := extracted_b6_eq_six_of_b5_eq_fourteen S h5
  apply extracted_three_triple_pinch S (extracted_hkk S) hfull _ hgrowth
  rw [h5, h6]
  decide +kernel

/-- Actual initial-graph dichotomy under precisely the two remaining
geometric inputs. The choice of initial order is the repository's fixed
ordered homogeneous basis. -/
theorem extracted_profile_dichotomy_of_refined_growth_and_full_shadow
    (S : SaturatedTheoremKData 7 45)
    (hfull : 11 ≤ idealDimension S 4 → idealDimension S 5 = 14)
    (hgrowth : moduleDimension S 5 ≤
      SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4)) :
    7 ∈ rowProfile (initialQExponents S) ∨
      rowProfile (initialQExponents S) = [6, 4, 0, 0, 0, 0, 0] := by
  have hb5 := hfull (extracted_b4_ge_eleven_of_refined_growth S hgrowth)
  have h5 := (extracted_rank45_dimensions S).2.2.1
  apply extracted_profile_dichotomy_of_M5 S
  omega

/-- At degree three the Q intersection is the whole cubic ideal. -/
theorem extracted_qIntersection_three {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    qIntersection S.fullI 3 = S.fullI 3 :=
  inf_eq_left.mpr (extracted_cubic_le_Q S)

end WaringEsymm4.SexticSevenGrowthBounds
