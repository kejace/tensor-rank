module

public import WaringEsymm4.UnconditionalTheoremK
import WaringEsymm4.SexticEightW43CubicCover
import WaringEsymm4.SexticEightW46QBound
import WaringEsymm4.SexticEightW47FourLayerAlgebraic
import WaringEsymm4.SexticEightW48ThreeAnnihilator
import WaringEsymm4.SexticEightW49CubicRigidityBridge
import WaringEsymm4.SexticEightW54ChartCongruence
import WaringEsymm4.SexticSevenW18Theorem
import WaringEsymm4.KruskalKatonaShadowBridge
import WaringEsymm4.SexticSevenGrowthBounds
import WaringEsymm4.QuinticExact22Final
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.Tactic.Linarith

/-!
# The complex border Waring rank of the eight-variable sextic is at least 67

Seals `brk_ℂ(σ₆,₈) ≥ 67` unconditionally by combining:
1. Unconditional elimination of the three non-full-row W43 profiles `(7,3)`, `(7,2,1)`, `(7,1,1,1)`
   via 8-variable local compression, deg-4 binary exclusion, core quintic deletion shadows, and
   W47+W48 four-layer lower bounds — forcing a full cubic row and hence the unique `(8,2)` chart.
2. Coordinate transport `permuteData8` + weight-separated cubic reduction (`weight ≤ 6 < 8`) and
   the three-layer W46 quintic `Q`-bound (`layer14`, `layer12`, `layer11`) coupled with W47+W48
   (`L_w48`), forcing `M₄ = 32` (`b₄ = 36`, `b₅ ≥ 45`).
3. Construction of `MarkedM432Chart` at `M₄ = 32` and end-to-end exclusion through W49 cubic
   rigidity (`marked_m4_32_chart_eq_familyIdeal`) and W54 quotient exclusion
   (`w49_chart_excluded_in_quotient`, using `58 - b₅ ≤ 13 ≤ 17`).
-/

namespace WaringEsymm4

open Finset MvPolynomial BorderApolarity QModule QuinticExact78910
open FormulaFourProfileCapacity InitialIdealAndLocalSaturationBridge
open SexticNineUnconditional94 SexticEightCubicRigidity
open SexticEightFourLayerShadow
open SexticEightW43CubicCover SexticEightW46QBound SexticEightW47FourLayerAlgebraic
open SexticEightW48ThreeAnnihilator SexticEightW49CubicRigidityBridge
open SexticEightW54Lefschetz SexticEightW54ChartClosure SexticEightW54ChartSealed
open SexticEightW54ChartCongruence SexticSevenW18Sealed SexticSevenW18Theorem
open scoped BigOperators

section Helpers

/-! ### Section 1: 8-Variable Coordinate Transport & Local Compression Primitives -/

private noncomputable def dataOfFamily8
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) 8 d))
    (hI : IsFullGradedIdeal I)
    (hH : ∀ d, Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ I d) =
      min 66 (Fintype.card (OrderedExp 8 d)))
    (hAp : ∀ d, d ≤ 6 → ∀ p ∈ I d, ∀ b : OrderedExp 8 (6 - d),
      apolarPair p (esymm (Fin 8) ℂ 6) b = 0) :
    {S : SaturatedTheoremKData 8 66 // S.fullI = I} := Classical.choice (by
  classical
  let A := fullPolyIdeal I hI
  let B := coordinateSaturation A
  obtain ⟨N, hN, he, ht⟩ := exists_cutoff_polyIdealPiece_sat_eq
    (by decide : 2 ≤ 8) I A B (fullPolyIdeal_isHomogeneous I hI)
    (fullPolyIdeal_realizes I hI) hH rfl
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated B (coordinateSaturation_saturated A)
  obtain ⟨ℓ, hℓ⟩ := exists_regular_linear_of_saturated B (coordinateSaturation_saturated A)
  refine ⟨⟨⟨N, hN, I, hI, hH, hAp, c, ℓ, ?_, ?_, he, ht⟩, rfl⟩⟩
  · exact SexticEightAndNineBridge.isRegularQuadric_of_realizes B _ (fun _ _ => Iff.rfl) c hc 5
  · exact isRegularLinear_polyIdealPiece B ℓ hℓ N)

private noncomputable def permuteData8 (σ : Equiv.Perm (Fin 8))
    (D : SaturatedTheoremKData 8 66) : SaturatedTheoremKData 8 66 :=
  (dataOfFamily8
    (fun d => (D.fullI d).map (permuteCoefficients σ d).toLinearMap)
    (permuteFullGraded σ D.fullI D.fullGraded)
    (fun d => (permuteCoefficients_quotient_finrank σ (D.fullI d)).trans (D.hilbert d))
    (by
      rintro d hd _ ⟨p, hp, rfl⟩ b
      have he := permutePair σ p ((permuteExponent σ (6 - d)).symm b)
      rw [Equiv.apply_symm_apply] at he
      exact he.trans (D.apolar d hd p hp _))).val

private theorem permuteData8_fullI (σ : Equiv.Perm (Fin 8))
    (D : SaturatedTheoremKData 8 66) (d : ℕ) :
    (permuteData8 σ D).fullI d = (D.fullI d).map (permuteCoefficients σ d).toLinearMap :=
  congrFun (dataOfFamily8 _ _ _ _).property d

private def extras8 (G : Finset Arc8) (o : Fin 8) : Finset Arc8 := G.filter fun e => e.1 ≠ o
private def HasLine8 (G : Finset Arc8) (a b : Fin 8) : Prop :=
  a ≠ b ∧ (a, a) ∈ G ∧ (a, b) ∈ G ∧ (b, a) ∈ G ∧ (b, b) ∈ G
private def localCubic8 (a i j : Fin 8) : Monomial 8 :=
  fun k => if k = a then 0 else (if k = i then 2 else 0) + if k = j then 1 else 0
private def LocalStandard8 (G : Finset Arc8) (a : Fin 8) (u : Monomial 8) : Prop :=
  u a = 0 ∧ ∀ i j, localCubic8 a i j ≤ u → (i, j) ∈ G
private def localSupport8 (u : Monomial 8) : Finset (Fin 8) := univ.filter fun j => 0 < u j
private def dehom8 (a : Fin 8) (u : Monomial 8) : Monomial 8 := fun i => if i = a then 0 else u i
private def homog6 (c : Fin 8) (u : Monomial 8) : Monomial 8 :=
  fun i => if i = c then 6 - degree (dehom8 c u) else u i
private def IsBinaryPair (o b : Fin 8) (q : Monomial 8) : Prop :=
  ∀ i : Fin 8, i ≠ o → i ≠ b → q i = 0

private theorem degree_dehom8 (a : Fin 8) (u : Monomial 8) : degree (dehom8 a u) + u a = degree u := by
  have he : u = fun i => dehom8 a u i + if i = a then u a else 0 :=
    funext fun i => by by_cases hi : i = a <;> simp [dehom8, hi]
  conv_rhs => rw [he]
  simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]

private theorem homog6_spec (c : Fin 8) {Deg : ℕ} (hD : 6 ≤ Deg) (u : Monomial 8)
    (hdu : degree u = Deg) (hloc : degree (dehom8 c u) ≤ 6) :
    degree (homog6 c u) = 6 ∧ ∀ i, u i = homog6 c u i + if i = c then Deg - 6 else 0 := by
  have hde := degree_dehom8 c u
  refine ⟨?_, fun i => ?_⟩
  · have heq : homog6 c u = fun i => dehom8 c u i + if i = c then 6 - degree (dehom8 c u) else 0 :=
      funext fun i => by by_cases hi : i = c <;> simp [homog6, dehom8, hi]
    rw [heq]; simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
    change degree (dehom8 c u) + (6 - degree (dehom8 c u)) = 6; omega
  · by_cases hi : i = c
    · subst hi; simp only [homog6, ite_true]; omega
    · simp [homog6, hi]

private theorem homog6_eq_imp_eq (c : Fin 8) {u v : Monomial 8}
    (hdu : degree u = degree v) (h : homog6 c u = homog6 c v) : u = v := by
  have hdeu := degree_dehom8 c u; have hdev := degree_dehom8 c v
  have hde : dehom8 c u = dehom8 c v := funext fun i => by
    by_cases hi : i = c; · simp [dehom8, hi]
    · simpa [dehom8, homog6, hi] using congrFun h i
  funext i; by_cases hi : i = c
  · subst hi; rw [hde] at hdeu; omega
  · simpa [dehom8, hi] using congrFun hde i

private theorem dehom8_localStandard (L : Set (Monomial 8)) (hL : UpperClosed L)
    (G : Finset Arc8) (hG : ∀ i j, (i, j) ∈ G ↔ rowCubic i j ∉ L)
    (a : Fin 8) (u : Monomial 8) (hu : u ∉ L) (ha : 3 ≤ u a) :
    LocalStandard8 G a (dehom8 a u) := by
  refine ⟨by simp [dehom8], fun i j hdiv => (hG i j).mpr fun hc => hu (hL hc fun k => ?_)⟩
  by_cases hk : k = a; · subst k; dsimp [rowCubic]; split_ifs <;> omega
  · simpa [rowCubic, localCubic8, dehom8, hk] using hdiv k

private theorem local_arcs8 (G : Finset Arc8) (a : Fin 8) (u : Monomial 8)
    (hu : LocalStandard8 G a u) :
    (a, a) ∈ G ∧ (∀ j, 0 < u j → (a, j) ∈ G) ∧
    (∀ j, 2 ≤ u j → (j, a) ∈ G) ∧ (∀ j, 3 ≤ u j → (j, j) ∈ G) := by
  refine ⟨hu.2 a a (fun k => by by_cases hk : k = a <;> simp [localCubic8, hk]),
    fun j hj => hu.2 a j fun k => ?_, fun j hj => hu.2 j a fun k => ?_, fun j hj => hu.2 j j fun k => ?_⟩ <;>
  · by_cases hk : k = a; · simp [localCubic8, hk]
    · by_cases hkj : k = j; · subst hkj; simp [localCubic8, hk]; omega
      · simp [localCubic8, hk, hkj]

private theorem local_exponent_le_two8 (G : Finset Arc8) (hno : ∀ a b, ¬ HasLine8 G a b)
    (a : Fin 8) (u : Monomial 8) (hu : LocalStandard8 G a u) : ∀ j, u j ≤ 2 := fun j => by
  by_contra! hj; have hja : j ≠ a := fun h => by subst h; have := hu.1; omega
  obtain ⟨haa, hsupp, hret, hcube⟩ := local_arcs8 G a u hu
  exact hno a j ⟨hja.symm, haa, hsupp j (by omega), hret j (by omega), hcube j hj⟩

private theorem degree_eq_sum_localSupport8 (u : Monomial 8) :
    degree u = ∑ k ∈ localSupport8 u, u k :=
  (sum_subset (subset_univ _) fun k _ hk => by
    simp only [localSupport8, mem_filter, mem_univ, true_and, not_lt] at hk; omega).symm

private theorem saturation_contradiction_of_compress (D : SaturatedTheoremKData 8 66)
    (Deg : ℕ) (hN : D.N ≤ Deg) (hDeg : 6 ≤ Deg)
    (compress : Monomial 8 → Monomial 8)
    (hdata : ∀ u ∈ survivors (fullLayer 8 Deg) (initialExponents D.fullI),
      ∃ c : Fin 8, degree (compress u) = 6 ∧
        ∀ i, u i = compress u i + if i = c then Deg - 6 else 0)
    (hinj : Set.InjOn compress (survivors (fullLayer 8 Deg) (initialExponents D.fullI))) :
    False := by
  classical
  let L := initialExponents D.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ D.fullGraded
  let T := survivors (fullLayer 8 Deg) L
  have hc := card_le_card (compression_image_subset D.hN hN
    (leadingIndices (degPiece D.I D.N le_rfl)) T compress hdata
    (fun u hu v hdiv hv => (mem_filter.mp hu).2 (hL ⟨D.N, v, hv, rfl⟩ hdiv)))
  rw [card_image_of_injOn hinj, card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = 66 := by
    rw [initial_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank_eight D (by decide) (by omega)
  change T.card ≤ _ at hc; rw [ht] at hc
  have hsat := hilbert_monomSatAt_le_satAt D.I ⟨6, by have := D.hN; omega⟩
  rw [extracted_satAt_eq D] at hsat
  exact extracted_exclusion_of_saturated_six_bound_eight D (by decide) (hc.trans hsat)

private noncomputable def ray8 (u : Monomial 8) : Fin 8 :=
  if h : ∃ a : Fin 8, 8 ≤ u a then Classical.choose h else 0

private theorem ray8_long (u : Monomial 8) (hu : 56 < degree u) : 8 ≤ u (ray8 u) := by
  have hex : ∃ a : Fin 8, 8 ≤ u a := by
    by_contra! hn
    have hd : degree u ≤ 56 :=
      (sum_le_sum fun i _ => show u i ≤ 7 by have := hn i; omega).trans (by simp)
    omega
  simp only [ray8, dite_eq_left hex]; exact Classical.choose_spec hex

/-! ### Section 2: Unconditional Exclusion of Non-Full-Row Profiles (`(7,3)`, `(7,2,1)`, `(7,1,1,1)`) -/

/-- **No-line exclusion for `|extras8 G o| ≤ 3`**: kills `(7,1,1,1)` and all line-free `(7,3)`/`(7,2,1)` graphs. -/
private theorem exclusion_of_no_line8_extras_le_three (D : SaturatedTheoremKData 8 66)
    (o : Fin 8) (h3 : (extras8 (cubicGraph8 D) o).card ≤ 3)
    (hno : ∀ a b, ¬ HasLine8 (cubicGraph8 D) a b) : False := by
  classical
  let G := cubicGraph8 D; let L := initialExponents D.fullI
  change (extras8 G o).card ≤ 3 at h3
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ D.fullGraded
  have hsmall : (survivors (fullLayer 8 7) L).card < 128 := by
    rw [initial_survivors_eq_hilbert, extracted_hilbert_eq_rank_eight D (by decide) (by decide)]; omega
  have hloc_o : ∀ u, u ∉ L → 8 ≤ u o → LocalStandard8 G o (dehom8 o u) → degree (dehom8 o u) ≤ 6 := by
    intro u hu h8 hloc
    have ht := local_exponent_le_two8 G hno o _ hloc
    by_cases hsf : ∀ j, dehom8 o u j ≤ 1
    · have hc := SexticEightGe66.otherSupport_card_le_six L hL o u hu (by omega) hsmall
      have hle : degree (dehom8 o u) ≤ ∑ i : Fin 8, if i ∈ otherSupport o u then 1 else 0 :=
        sum_le_sum fun i _ => by
          by_cases hi : i = o; · subst hi; simp [dehom8]
          · have hi1 := hsf i; simp only [dehom8, hi, ite_false] at hi1 ⊢
            by_cases h1 : 1 ≤ u i <;> simp [otherSupport, hi, h1] <;> omega
      simp only [sum_boole, Nat.cast_id, filter_mem_eq_inter, univ_inter] at hle; omega
    · push Not at hsf; obtain ⟨j, hj⟩ := hsf
      have hjo : j ≠ o := fun h => by subst h; have := hloc.1; omega
      let f : Fin 8 → Arc8 := fun k => if k = j then (j, o) else (j, k)
      have hf : Set.InjOn f (localSupport8 (dehom8 o u)) := fun x hx y hy he => by
        have hxo : x ≠ o := fun h => by subst h; have := (mem_filter.mp hx).2; have := hloc.1; omega
        have hyo : y ≠ o := fun h => by subst h; have := (mem_filter.mp hy).2; have := hloc.1; omega
        dsimp [f] at he; split_ifs at he with hxj hyj hyj
        · exact hxj.trans hyj.symm
        · exact (hyo (congrArg Prod.snd he).symm).elim
        · exact (hxo (congrArg Prod.snd he)).elim
        · exact congrArg Prod.snd he
      have hs : (localSupport8 (dehom8 o u)).image f ⊆ extras8 G o := fun e he => by
        obtain ⟨k, hk, rfl⟩ := mem_image.mp he
        have hko : k ≠ o := fun h => by subst h; have := (mem_filter.mp hk).2; have := hloc.1; omega
        simp only [extras8, mem_filter]
        by_cases hkj : k = j
        · simp only [f, hkj, ite_true, ne_eq, hjo, not_false_eq_true, and_true]
          exact (local_arcs8 G o _ hloc).2.2.1 j hj
        · simp only [f, hkj, ite_false, ne_eq, hjo, not_false_eq_true, and_true]
          refine hloc.2 j k fun l => ?_
          by_cases hlo : l = o; · simp [localCubic8, hlo]
          · simp only [localCubic8, hlo, ite_false]
            by_cases hlj : l = j; · subst l; simp [Ne.symm hkj]; omega
            · by_cases hlk : l = k
              · subst l; have := (mem_filter.mp hk).2; simp [hkj]; omega
              · simp [hlj, hlk]
      have hc := card_le_card hs; rw [card_image_of_injOn hf] at hc
      have hd2 := (degree_eq_sum_localSupport8 _).symm ▸
        sum_le_sum fun k (_ : k ∈ localSupport8 (dehom8 o u)) => ht k
      simp only [sum_const, smul_eq_mul] at hd2; omega
  have hloc_off : ∀ a, a ≠ o → ∀ u, LocalStandard8 G a u →
      degree u ≤ 4 ∧ ((o, o) ∈ G → degree u ≤ 2) := by
    intro a hao u hu
    obtain ⟨haa_G, hsupp, hret, _⟩ := local_arcs8 G a u hu
    have ht := local_exponent_le_two8 G hno a u hu
    let T := (localSupport8 u).image fun j => (a, j)
    have hT : T ⊆ extras8 G o := fun e he => by
      obtain ⟨j, hj, rfl⟩ := mem_image.mp he; exact mem_filter.mpr ⟨hsupp j (mem_filter.mp hj).2, hao⟩
    have hcT : T.card = (localSupport8 u).card := card_image_of_injective _ fun _ _ h => congrArg Prod.snd h
    have haa : (a, a) ∉ T := fun h => by
      obtain ⟨j, hj, he⟩ := mem_image.mp h; have hja : j = a := congrArg Prod.snd he
      subst hja; have := (mem_filter.mp hj).2; have := hu.1; omega
    have hin : insert (a, a) T ⊆ extras8 G o := insert_subset (mem_filter.mpr ⟨haa_G, hao⟩) hT
    have hc2 : (localSupport8 u).card ≤ 2 := by
      have h := card_le_card hin; rw [card_insert_of_notMem haa, hcT] at h; omega
    have hdeg4 : degree u ≤ 4 := by
      have hd2 := (degree_eq_sum_localSupport8 u).symm ▸ sum_le_sum fun k (_ : k ∈ localSupport8 u) => ht k
      simp only [sum_const, smul_eq_mul] at hd2; omega
    refine ⟨hdeg4, fun hoo => ?_⟩
    by_cases h1 : ∀ j, u j ≤ 1
    · have hd1 := (degree_eq_sum_localSupport8 u).symm ▸ sum_le_sum fun k (_ : k ∈ localSupport8 u) => h1 k
      simp only [sum_const, smul_eq_mul, mul_one] at hd1; omega
    · push Not at h1; obtain ⟨j, hj⟩ := h1
      have hja : j ≠ a := fun h => by subst h; have := hu.1; omega
      have hjo : j ≠ o := fun h => by
        subst j; exact hno o a ⟨hao.symm, hoo, hret o hj, hsupp o (by omega), haa_G⟩
      have hnot : (j, a) ∉ insert (a, a) T := by
        simp only [mem_insert, Prod.mk.injEq, and_true]; rintro (h | h)
        · exact hja h
        · obtain ⟨k, _, he⟩ := mem_image.mp h; exact hja (congrArg Prod.fst he).symm
      have hsub := card_le_card (insert_subset (mem_filter.mpr ⟨hret j hj, hjo⟩) hin)
      change _ ≤ (extras8 G o).card at hsub
      rw [card_insert_of_notMem hnot, card_insert_of_notMem haa, hcT] at hsub
      have hcard1 : (localSupport8 u).card ≤ 1 := by omega
      have hd2 := (degree_eq_sum_localSupport8 u).symm ▸ sum_le_sum fun k (_ : k ∈ localSupport8 u) => ht k
      simp only [sum_const, smul_eq_mul] at hd2; omega
  let Deg := D.N + 64
  have hDegN : D.N ≤ Deg := by omega
  have hDeg6 : 6 ≤ Deg := by omega
  have hDeg56 : 56 < Deg := by omega
  let compress : Monomial 8 → Monomial 8 := fun u => homog6 (ray8 u) u
  apply saturation_contradiction_of_compress D Deg hDegN hDeg6 compress
  · intro u hu
    have hd : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hnot : u ∉ L := (mem_filter.mp hu).2; have h8 := ray8_long u (by omega)
    have hls := dehom8_localStandard L hL G (mem_cubicGraph8 D) (ray8 u) u hnot (by omega)
    have h6 : degree (dehom8 (ray8 u) u) ≤ 6 := by
      by_cases hro : ray8 u = o
      · rw [hro] at h8 hls ⊢; exact hloc_o u hnot h8 hls
      · exact (hloc_off (ray8 u) hro _ hls).1.trans (by omega)
    exact ⟨ray8 u, homog6_spec (ray8 u) hDeg6 u hd h6⟩
  · intro u hu v hv he
    have hdu : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hdv : degree v = Deg := mem_fullLayer.mp (mem_filter.mp hv).1
    have hlu := dehom8_localStandard L hL G (mem_cubicGraph8 D) (ray8 u) u
      (mem_filter.mp hu).2 (by have := ray8_long u (by omega); omega)
    have hlv := dehom8_localStandard L hL G (mem_cubicGraph8 D) (ray8 v) v
      (mem_filter.mp hv).2 (by have := ray8_long v (by omega); omega)
    have hruv : ray8 u = ray8 v := by
      by_contra hn
      have hcross (x y : Monomial 8)
          (hx : LocalStandard8 G (ray8 x) (dehom8 (ray8 x) x))
          (hy : LocalStandard8 G (ray8 y) (dehom8 (ray8 y) y))
          (heq : compress x = compress y) (hxy : ray8 x ≠ ray8 y) (hdeg2 : degree (dehom8 (ray8 y) y) ≤ 2) : False := by
        have hx2 := local_exponent_le_two8 G hno (ray8 x) _ hx (ray8 y)
        have hh := congrFun heq (ray8 y)
        simp only [compress, homog6, hxy.symm, ite_false, ite_true] at hh
        simp only [dehom8, hxy.symm, ite_false] at hx2; omega
      by_cases hoo : (o, o) ∈ G
      · by_cases hvo : ray8 v = o
        · exact hcross v u hlv hlu he.symm (Ne.symm hn) ((hloc_off _ (fun h => hn (h.trans hvo.symm)) _ hlu).2 hoo)
        · exact hcross u v hlu hlv he hn ((hloc_off _ hvo _ hlv).2 hoo)
      · have huo : ray8 u ≠ o := fun h => hoo (h ▸ (local_arcs8 G _ _ hlu).1)
        have hvo : ray8 v ≠ o := fun h => hoo (h ▸ (local_arcs8 G _ _ hlv).1)
        have hzero : degree (dehom8 (ray8 u) u) = 0 ∨ degree (dehom8 (ray8 v) v) = 0 := by
          by_contra! hne
          obtain ⟨ju, hju⟩ : ∃ j, 0 < dehom8 (ray8 u) u j := by
            by_contra! h0; exact hne.1 (sum_eq_zero fun j _ => Nat.eq_zero_of_le_zero (h0 j))
          obtain ⟨jv, hjv⟩ : ∃ j, 0 < dehom8 (ray8 v) v j := by
            by_contra! h0; exact hne.2 (sum_eq_zero fun j _ => Nat.eq_zero_of_le_zero (h0 j))
          have hju_ne : ju ≠ ray8 u := fun h => by subst h; have := hlu.1; omega
          have hjv_ne : jv ≠ ray8 v := fun h => by subst h; have := hlv.1; omega
          have h4sub : ({(ray8 u, ray8 u), (ray8 v, ray8 v), (ray8 u, ju), (ray8 v, jv)} : Finset Arc8) ⊆
              extras8 G o := by
            intro e he; simp only [mem_insert, mem_singleton] at he
            rcases he with rfl | rfl | rfl | rfl
            · exact mem_filter.mpr ⟨(local_arcs8 G _ _ hlu).1, huo⟩
            · exact mem_filter.mpr ⟨(local_arcs8 G _ _ hlv).1, hvo⟩
            · exact mem_filter.mpr ⟨(local_arcs8 G _ _ hlu).2.1 ju hju, huo⟩
            · exact mem_filter.mpr ⟨(local_arcs8 G _ _ hlv).2.1 jv hjv, hvo⟩
          have hc4 : ({(ray8 u, ray8 u), (ray8 v, ray8 v), (ray8 u, ju), (ray8 v, jv)} : Finset Arc8).card = 4 := by
            rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton] <;>
              simp [hn, Ne.symm hn, hju_ne.symm, hjv_ne.symm]
          have := card_le_card h4sub; omega
        rcases hzero with hu0 | hv0
        · exact hcross v u hlv hlu he.symm (Ne.symm hn) (by omega)
        · exact hcross u v hlu hlv he hn (by omega)
    exact homog6_eq_imp_eq (ray8 u) (by omega) (by simpa [compress, hruv] using he)

/-- **Unified degree-4 binary exclusion for both `(8,2)` (`|extras| = 2`) and line-containing
`(7,3)`/`(7,2,1)` graphs (`|extras| = 3`).** -/
private theorem binary_exclusion_deg4_line_extras_le_three (D : SaturatedTheoremKData 8 66)
    (o b : Fin 8) (hl : HasLine8 (cubicGraph8 D) o b)
    (h3 : (extras8 (cubicGraph8 D) o).card ≤ 3)
    (q : Monomial 8) (hq : IsBinaryPair o b q) (hqd : degree q = 4)
    (hqL : q ∈ initialExponents D.fullI) : False := by
  classical
  let G := cubicGraph8 D; let L := initialExponents D.fullI
  change (extras8 G o).card ≤ 3 at h3
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ D.fullGraded
  have hsmall : (survivors (fullLayer 8 7) L).card < 128 := by
    rw [initial_survivors_eq_hilbert, extracted_hilbert_eq_rank_eight D (by decide) (by decide)]; omega
  have hqsum : q o + q b = 4 := by
    have h := hqd; unfold degree at h
    rw [← add_sum_erase _ _ (mem_univ o), ← add_sum_erase _ _ (mem_erase.mpr ⟨hl.1.symm, mem_univ b⟩)] at h
    have hz : ∑ i ∈ (univ.erase o).erase b, q i = 0 :=
      sum_eq_zero fun i hi => hq i (mem_erase.mp (mem_erase.mp hi).2).1 (mem_erase.mp hi).1
    omega
  let rest : Finset Arc8 := (extras8 G o).filter fun e => e ≠ (b, o) ∧ e ≠ (b, b)
  have hrest_card : rest.card ≤ 1 := by
    have h2 : ({(b, o), (b, b)} : Finset Arc8) ⊆ extras8 G o := by
      intro e he; simp only [mem_insert, mem_singleton] at he
      rcases he with rfl | rfl
      · exact mem_filter.mpr ⟨hl.2.2.2.1, hl.1.symm⟩
      · exact mem_filter.mpr ⟨hl.2.2.2.2, hl.1.symm⟩
    have hc2 : ({(b, o), (b, b)} : Finset Arc8).card = 2 := card_pair (fun h => hl.1 (congrArg Prod.snd h))
    have hpart : extras8 G o = rest ∪ {(b, o), (b, b)} := by
      ext e; simp only [rest, mem_union, mem_filter, mem_insert, mem_singleton]
      exact ⟨fun he => if h1 : e = (b, o) then Or.inr (Or.inl h1) else if h2 : e = (b, b) then Or.inr (Or.inr h2)
          else Or.inl ⟨he, h1, h2⟩, fun h => h.elim And.left fun h => h2 (by simpa using h)⟩
    have hdisj : Disjoint rest {(b, o), (b, b)} := disjoint_left.mpr fun e he1 he2 => by
      simp only [rest, mem_filter] at he1; simp only [mem_insert, mem_singleton] at he2
      rcases he2 with rfl | rfl <;> [exact he1.2.1 rfl; exact he1.2.2 rfl]
    rw [hpart, card_union_of_disjoint hdisj, hc2] at h3; omega
  have hrest_uniq : ∀ e₁ e₂ : Arc8, e₁ ∈ extras8 G o → e₁ ≠ (b, o) → e₁ ≠ (b, b) →
      e₂ ∈ extras8 G o → e₂ ≠ (b, o) → e₂ ≠ (b, b) → e₁ = e₂ := fun e₁ e₂ h1 a1 b1 h2 a2 b2 =>
    card_le_one.mp hrest_card e₁ (mem_filter.mpr ⟨h1, a1, b1⟩) e₂ (mem_filter.mpr ⟨h2, a2, b2⟩)
  have hub_lt : ∀ u, u ∉ L → 8 ≤ u o → u b < q b := fun u hu h0 => by
    by_contra hge
    have hle : q ≤ u := fun i => by
      by_cases hio : i = o
      · rw [hio]; exact (by omega : q o ≤ 4).trans (by omega)
      · by_cases hib : i = b
        · rw [hib]; exact Nat.le_of_not_lt hge
        · rw [hq i hio hib]; exact Nat.zero_le _
    exact hu (hL hqL hle)
  have huo_lt : ∀ u, u ∉ L → 8 ≤ u b → u o < q o := fun u hu h1 => by
    by_contra hge
    have hle : q ≤ u := fun i => by
      by_cases hio : i = o
      · rw [hio]; exact Nat.le_of_not_lt hge
      · by_cases hib : i = b
        · rw [hib]; exact (by omega : q b ≤ 4).trans (by omega)
        · rw [hq i hio hib]; exact Nat.zero_le _
    exact hu (hL hqL hle)
  have hray_other : ∀ c u, c ≠ o → c ≠ b → u ∉ L → 8 ≤ u c → dehom8 c u = 0 := fun c u hco hcb hu hc8 => by
    have hloc := dehom8_localStandard L hL G (mem_cubicGraph8 D) c u hu (by omega)
    have hcc : (c, c) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G c _ hloc).1, hco⟩
    funext j; by_cases hjc : j = c; · simp [dehom8, hjc]
    · simp only [dehom8, hjc, ite_false, Pi.zero_apply]; by_contra hpos
      have hcj : (c, j) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G c _ hloc).2.1 j (by
        simp [dehom8, hjc]; omega), hco⟩
      have heq := hrest_uniq (c, c) (c, j) hcc (by simp [hcb]) (by simp [hcb])
        hcj (by simp [hcb]) (by simp [hcb])
      exact hjc (congrArg Prod.snd heq).symm
  have hray_b : ∀ u, u ∉ L → 8 ≤ u b →
      (∑ j ∈ (univ.erase o).erase b, u j) ≤ 1 ∧ degree (dehom8 b u) ≤ 4 := fun u hu hb8 => by
    have hloc := dehom8_localStandard L hL G (mem_cubicGraph8 D) b u hu (by omega)
    have hlt := huo_lt u hu hb8
    have hsum1 : ∑ j ∈ (univ.erase o).erase b, u j ≤ 1 := by
      by_cases hex : ∃ j ∈ (univ.erase o).erase b, 0 < u j
      · obtain ⟨j₀, hj₀, hpos⟩ := hex
        have hj0b : j₀ ≠ b := (mem_erase.mp hj₀).1
        have hj0o : j₀ ≠ o := (mem_erase.mp (mem_erase.mp hj₀).2).1
        have hbj0 : (b, j₀) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G b _ hloc).2.1 j₀ (by
          simp [dehom8, hj0b, hpos]), hl.1.symm⟩
        have hle1 : u j₀ ≤ 1 := by
          by_contra! h2
          have hj0b_G : (j₀, b) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G b _ hloc).2.2.1 j₀ (by
            simp [dehom8, hj0b]; omega), hj0o⟩
          have heq := hrest_uniq (b, j₀) (j₀, b) hbj0 (by simp [hj0o]) (by simp [hj0b])
            hj0b_G (by simp [hj0b]) (by simp [hj0b])
          exact hj0b (congrArg Prod.fst heq).symm
        have hoth : ∀ k ∈ (univ.erase o).erase b, k ≠ j₀ → u k = 0 := fun k hk hkj => by
          by_contra hk0
          have hkb : k ≠ b := (mem_erase.mp hk).1
          have hko : k ≠ o := (mem_erase.mp (mem_erase.mp hk).2).1
          have hbk : (b, k) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G b _ hloc).2.1 k (by
            simp [dehom8, hkb]; omega), hl.1.symm⟩
          have heq := hrest_uniq (b, j₀) (b, k) hbj0 (by simp [hj0o]) (by simp [hj0b])
            hbk (by simp [hko]) (by simp [hkb])
          exact hkj (congrArg Prod.snd heq).symm
        rw [sum_eq_single j₀ (fun k hk hkj => hoth k hk hkj) (fun h => (h hj₀).elim)]; exact hle1
      · push Not at hex; rw [sum_eq_zero fun j hj => Nat.eq_zero_of_le_zero (hex j hj)]; omega
    have hdeg : degree (dehom8 b u) = u o + ∑ j ∈ (univ.erase o).erase b, u j := by
      unfold degree
      rw [← add_sum_erase _ _ (mem_univ b), ← add_sum_erase _ _ (mem_erase.mpr ⟨hl.1, mem_univ o⟩)]
      have h1 : dehom8 b u b = 0 := by simp [dehom8]
      have h2 : dehom8 b u o = u o := by simp [dehom8, hl.1]
      have h3 : (univ.erase b).erase o = (univ.erase o).erase b := erase_right_comm
      rw [h1, zero_add, h2, h3]; congr 1
      exact sum_congr rfl fun j hj => by simp [dehom8, (mem_erase.mp hj).1]
    exact ⟨hsum1, by omega⟩
  have hray_o : ∀ u, u ∉ L → 8 ≤ u o → degree (dehom8 o u) ≤ 6 := fun u hu ho8 => by
    have hloc := dehom8_localStandard L hL G (mem_cubicGraph8 D) o u hu (by omega)
    by_cases hge2 : ∃ j, j ≠ o ∧ j ≠ b ∧ 2 ≤ u j
    · obtain ⟨j, hjo, hjb, hj2⟩ := hge2
      have hjo_G : (j, o) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G o _ hloc).2.2.1 j (by
        simp [dehom8, hjo]; omega), hjo⟩
      have hjle2 : u j ≤ 2 := by
        by_contra! h3
        have hjj : (j, j) ∈ extras8 G o := mem_filter.mpr ⟨(local_arcs8 G o _ hloc).2.2.2 j (by
          simp [dehom8, hjo]; omega), hjo⟩
        have heq := hrest_uniq (j, o) (j, j) hjo_G (by simp [hjb]) (by simp [hjb])
          hjj (by simp [hjb]) (by simp [hjb])
        exact hjo (congrArg Prod.snd heq).symm
      have hoth : ∀ k, k ≠ o → k ≠ j → u k = 0 := fun k hko hkj => by
        by_contra hk0
        have hjk : (j, k) ∈ extras8 G o := mem_filter.mpr ⟨hloc.2 j k fun l => by
          by_cases hlo : l = o; · simp [localCubic8, hlo]
          · simp only [localCubic8, hlo, ite_false, dehom8]
            by_cases hlj : l = j; · subst l; simp [Ne.symm hkj]; omega
            · by_cases hlk : l = k; · subst l; simp [hkj]; omega
              · simp [hlj, hlk], hjo⟩
        have heq := hrest_uniq (j, o) (j, k) hjo_G (by simp [hjb]) (by simp [hjb])
          hjk (by simp [hjb]) (by simp [hjb])
        exact hko (congrArg Prod.snd heq).symm
      have hdeg : degree (dehom8 o u) = u j := by
        unfold degree; rw [sum_eq_single j]
        · simp [dehom8, hjo]
        · intro k _ hkj; by_cases hko : k = o; · simp [dehom8, hko]
          · simp [dehom8, hko, hoth k hko hkj]
        · simp
      omega
    · push Not at hge2
      by_cases hb2 : 2 ≤ u b
      · have hlt := hub_lt u hu ho8
        have hsum1 : ∑ j ∈ (univ.erase o).erase b, u j ≤ 1 := by
          by_cases hex : ∃ j ∈ (univ.erase o).erase b, 0 < u j
          · obtain ⟨j₀, hj₀, hpos⟩ := hex
            have hj0b : j₀ ≠ b := (mem_erase.mp hj₀).1
            have hj0o : j₀ ≠ o := (mem_erase.mp (mem_erase.mp hj₀).2).1
            have hbj0 : (b, j₀) ∈ extras8 G o := mem_filter.mpr ⟨hloc.2 b j₀ fun l => by
              by_cases hlo : l = o; · simp [localCubic8, hlo]
              · simp only [localCubic8, hlo, ite_false, dehom8]
                by_cases hlb : l = b; · subst l; simp [hj0b.symm]; omega
                · by_cases hlj : l = j₀; · subst l; simp [hj0b]; omega
                  · simp [hlb, hlj], hl.1.symm⟩
            have hoth : ∀ k ∈ (univ.erase o).erase b, k ≠ j₀ → u k = 0 := fun k hk hkj => by
              by_contra hk0
              have hkb : k ≠ b := (mem_erase.mp hk).1
              have hko : k ≠ o := (mem_erase.mp (mem_erase.mp hk).2).1
              have hbk : (b, k) ∈ extras8 G o := mem_filter.mpr ⟨hloc.2 b k fun l => by
                by_cases hlo : l = o; · simp [localCubic8, hlo]
                · simp only [localCubic8, hlo, ite_false, dehom8]
                  by_cases hlb : l = b; · subst l; simp [hkb.symm]; omega
                  · by_cases hlk : l = k; · subst l; simp [hkb]; omega
                    · simp [hlb, hlk], hl.1.symm⟩
              have heq := hrest_uniq (b, j₀) (b, k) hbj0 (by simp [hj0o]) (by simp [hj0b])
                hbk (by simp [hko]) (by simp [hkb])
              exact hkj (congrArg Prod.snd heq).symm
            rw [sum_eq_single j₀ (fun k hk hkj => hoth k hk hkj) (fun h => (h hj₀).elim)]
            have := hge2 j₀ hj0o hj0b; omega
          · push Not at hex; rw [sum_eq_zero fun j hj => Nat.eq_zero_of_le_zero (hex j hj)]; omega
        have hdeg : degree (dehom8 o u) = u b + ∑ j ∈ (univ.erase o).erase b, u j := by
          unfold degree
          rw [← add_sum_erase _ _ (mem_univ o), ← add_sum_erase _ _ (mem_erase.mpr ⟨hl.1.symm, mem_univ b⟩)]
          have h1 : dehom8 o u o = 0 := by simp [dehom8]
          have h2 : dehom8 o u b = u b := by simp [dehom8, hl.1.symm]
          rw [h1, zero_add, h2]; congr 1
          exact sum_congr rfl fun j hj => by
            simp only [dehom8, (mem_erase.mp (mem_erase.mp hj).2).1, ite_false]
        omega
      · have hc := SexticEightGe66.otherSupport_card_le_six L hL o u hu (by omega) hsmall
        have hle : degree (dehom8 o u) ≤ ∑ i : Fin 8, if i ∈ otherSupport o u then 1 else 0 :=
          sum_le_sum fun i _ => by
            by_cases hio : i = o; · subst hio; simp [dehom8]
            · have hi1 : u i ≤ 1 := by
                by_cases hib : i = b; · subst hib; omega
                · have := hge2 i hio hib; omega
              by_cases h1 : 1 ≤ u i <;> simp [dehom8, otherSupport, hio, h1] <;> omega
        have hcard_eq : (∑ i : Fin 8, if i ∈ otherSupport o u then 1 else 0) = (otherSupport o u).card := by simp
        omega
  let Deg := D.N + 64
  have hDegN : D.N ≤ Deg := by omega
  have hDeg6 : 6 ≤ Deg := by omega
  have hDeg56 : 56 < Deg := by omega
  let compress : Monomial 8 → Monomial 8 := fun u => homog6 (ray8 u) u
  apply saturation_contradiction_of_compress D Deg hDegN hDeg6 compress
  · intro u hu
    have hd : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hnot : u ∉ L := (mem_filter.mp hu).2; have h8 := ray8_long u (by omega)
    have h6 : degree (dehom8 (ray8 u) u) ≤ 6 := by
      by_cases hro : ray8 u = o
      · rw [hro] at h8 ⊢; exact hray_o u hnot h8
      · by_cases hrb : ray8 u = b
        · rw [hrb] at h8 ⊢; exact (hray_b u hnot h8).2.trans (by omega)
        · rw [hray_other (ray8 u) u hro hrb hnot h8]; simp [degree]
    exact ⟨ray8 u, homog6_spec (ray8 u) hDeg6 u hd h6⟩
  · intro u hu v hv he
    have hdu : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hdv : degree v = Deg := mem_fullLayer.mp (mem_filter.mp hv).1
    have hnu : u ∉ L := (mem_filter.mp hu).2; have hnv : v ∉ L := (mem_filter.mp hv).2
    have h8u := ray8_long u (by omega); have h8v := ray8_long v (by omega)
    have hruv : ray8 u = ray8 v := by
      by_contra hn
      have hcross_other (x y : Monomial 8) (hny : y ∉ L) (h8y : 8 ≤ y (ray8 y))
          (hx0 : dehom8 (ray8 x) x = 0) (hxy : ray8 x ≠ ray8 y) (heq : compress x = compress y) : False := by
        have hh := congrFun heq (ray8 x)
        have hdeg0 : degree (0 : Monomial 8) = 0 := by simp [degree]
        simp only [compress, homog6, hx0, hdeg0, Nat.sub_zero, ite_true, hxy, ite_false] at hh
        have hy_le : y (ray8 x) ≤ 4 := by
          by_cases hyo : ray8 y = o
          · by_cases hxb : ray8 x = b
            · have := hub_lt y hny (hyo ▸ h8y); rw [hxb]; omega
            · by_contra! h5
              have hloc := dehom8_localStandard L hL G (mem_cubicGraph8 D) o y hny (by rw [← hyo]; omega)
              have hx_o : ray8 x ≠ o := hyo ▸ hxy
              have h3' : 3 ≤ dehom8 o y (ray8 x) := by simp [dehom8, hx_o]; omega
              have hxx := (local_arcs8 G o _ hloc).2.2.2 (ray8 x) h3'
              have hxo := (local_arcs8 G o _ hloc).2.2.1 (ray8 x) (by omega)
              have heq' := hrest_uniq (ray8 x, ray8 x) (ray8 x, o) (mem_filter.mpr ⟨hxx, hx_o⟩)
                (by simp [hxb]) (by simp [hxb]) (mem_filter.mpr ⟨hxo, hx_o⟩) (by simp [hxb]) (by simp [hxb])
              exact hx_o (congrArg Prod.snd heq')
          · by_cases hyb : ray8 y = b
            · have h4 := (hray_b y hny (hyb ▸ h8y)).2
              have := single_le_sum (f := dehom8 b y) (fun _ _ => Nat.zero_le _) (mem_univ (ray8 x))
              simpa [dehom8, hyb ▸ hxy] using this.trans h4
            · have h0 := hray_other (ray8 y) y hyo hyb hny h8y
              have := congrFun h0 (ray8 x); simp [dehom8, hxy] at this; omega
        omega
      have hcross_ob (x y : Monomial 8) (hnx : x ∉ L) (hny : y ∉ L)
          (hxo : ray8 x = o) (hyb : ray8 y = b) (h8x : 8 ≤ x o) (h8y : 8 ≤ y b)
          (heq : compress x = compress y) : False := by
        have hxblt := hub_lt x hnx h8x; have hyolt := huo_lt y hny h8y
        have hyz := (hray_b y hny h8y).1
        have hxz : ∑ j ∈ (univ.erase o).erase b, x j = ∑ j ∈ (univ.erase o).erase b, y j :=
          sum_congr rfl fun j hj => by
            have hjb := (mem_erase.mp hj).1; have hjo := (mem_erase.mp (mem_erase.mp hj).2).1
            have hc := congrFun heq j; simpa [compress, homog6, hxo, hyb, hjo, hjb] using hc
        have hdegx : degree (dehom8 o x) = x b + ∑ j ∈ (univ.erase o).erase b, x j := by
          unfold degree
          rw [← add_sum_erase _ _ (mem_univ o), ← add_sum_erase _ _ (mem_erase.mpr ⟨hl.1.symm, mem_univ b⟩)]
          simp only [dehom8, ite_true, hl.1.symm, ite_false, zero_add]; congr 1
          exact sum_congr rfl fun j hj => by
            simp only [(mem_erase.mp (mem_erase.mp hj).2).1, ite_false]
        have hc0 := congrFun heq o
        simp only [compress, homog6, hxo, hyb, hl.1, ↓reduceIte] at hc0
        omega
      by_cases huo : ray8 u = o
      · by_cases hvb : ray8 v = b
        · exact hcross_ob u v hnu hnv huo hvb (huo ▸ h8u) (hvb ▸ h8v) he
        · exact hcross_other v u hnu h8u (hray_other _ v (fun h => hn (huo.trans h.symm)) hvb hnv h8v) (Ne.symm hn) he.symm
      · by_cases hub : ray8 u = b
        · by_cases hvo : ray8 v = o
          · exact hcross_ob v u hnv hnu hvo hub (hvo ▸ h8v) (hub ▸ h8u) he.symm
          · exact hcross_other v u hnu h8u (hray_other _ v hvo (fun h => hn (hub.trans h.symm)) hnv h8v) (Ne.symm hn) he.symm
        · exact hcross_other u v hnv h8v (hray_other _ u huo hub hnu h8u) hn he
    exact homog6_eq_imp_eq (ray8 u) (by omega) (by simpa [compress, hruv] using he)

/-! #### Computable 11-Representative Certificate & Non-Full-Row Line Exclusion -/

private def compList : ℕ → ℕ → List (List ℕ)
  | 0, 0 => [[]]
  | 0, _ + 1 => []
  | n + 1, d => (List.range (d + 1)).flatMap fun a => (compList n (d - a)).map (a :: ·)

private theorem mem_compList_iff : ∀ n d l, l ∈ compList n d ↔ l.length = n ∧ l.sum = d
  | 0, 0, l => by cases l <;> simp [compList]
  | 0, d + 1, l => by cases l <;> simp [compList]
  | n + 1, d, l => by
    cases l with
    | nil => simp [compList]
    | cons a t =>
      simp only [compList, List.mem_flatMap, List.mem_range, List.mem_map, List.cons.injEq,
        List.length_cons, List.sum_cons]
      constructor
      · rintro ⟨a', ha', t', ht', rfl, rfl⟩
        have ⟨hlen, hsum⟩ := (mem_compList_iff n (d - a') t').mp ht'; omega
      · rintro ⟨hlen, hsum⟩
        exact ⟨a, by omega, t, (mem_compList_iff n (d - a) t).mpr ⟨by omega, by omega⟩, rfl, rfl⟩

private theorem nodup_compList : ∀ n d, (compList n d).Nodup
  | 0, 0 => by simp [compList]
  | 0, _ + 1 => by simp [compList]
  | n + 1, d => by
    rw [compList, List.nodup_flatMap]
    refine ⟨fun a _ => (nodup_compList n (d - a)).map fun _ _ h => List.cons.inj h |>.2, ?_⟩
    exact List.nodup_range.imp fun {a b} hab x hx1 hx2 => by
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp hx1
      obtain ⟨_, _, hcons⟩ := List.mem_map.mp hx2
      exact hab (List.cons.inj hcons).1.symm

private def listToMon8 (l : List ℕ) : Monomial 8 := fun i => l.getD i.val 0
private def mon8ToList (u : Monomial 8) : List ℕ := List.ofFn u

private theorem listToMon8_mon8ToList (u : Monomial 8) : listToMon8 (mon8ToList u) = u := by
  funext i; fin_cases i <;> rfl

private theorem mon8ToList_listToMon8 {l : List ℕ} (hl : l.length = 8) :
    mon8ToList (listToMon8 l) = l := by
  match l, hl with
  | [_, _, _, _, _, _, _, _], _ => rfl

private theorem listToMon8_injOn (d : ℕ) : Set.InjOn listToMon8 (compList 8 d).toFinset := by
  intro l1 h1 l2 h2 heq
  have hl1 := ((mem_compList_iff 8 d l1).mp (List.mem_toFinset.mp h1)).1
  have hl2 := ((mem_compList_iff 8 d l2).mp (List.mem_toFinset.mp h2)).1
  rw [← mon8ToList_listToMon8 hl1, ← mon8ToList_listToMon8 hl2, heq]

private theorem listToMon8_degree {l : List ℕ} (hl : l.length = 8) : degree (listToMon8 l) = l.sum := by
  have h1 : l = List.ofFn (listToMon8 l) := (mon8ToList_listToMon8 hl).symm
  conv_rhs => rw [h1]
  rw [List.sum_ofFn]; rfl

private theorem rowCubic_le_iff (i j : Fin 8) (u : Monomial 8) :
    rowCubic i j ≤ u ↔ (if i = j then 3 ≤ u i else 2 ≤ u i ∧ 1 ≤ u j) := by
  constructor
  · intro h
    by_cases hij : i = j
    · subst hij; simp only [ite_true]; simpa [rowCubic] using h i
    · simp only [hij, ite_false]
      exact ⟨by simpa [rowCubic, hij] using h i, by simpa [rowCubic, Ne.symm hij] using h j⟩
  · intro h k
    by_cases hij : i = j
    · subst hij; simp only [ite_true] at h
      by_cases hki : k = i
      · subst hki; simp [rowCubic]; omega
      · simp [rowCubic, hki]
    · simp only [hij, ite_false] at h
      by_cases hki : k = i; · subst hki; simp [rowCubic, hij]; omega
      · by_cases hkj : k = j; · subst hkj; simp [rowCubic, Ne.symm hij]; omega
        · simp [rowCubic, hki, hkj]

private def isBaseArcB (i j : Fin 8) : Bool :=
  (i == 0 && j != 7) || (i == 1 && (j == 0 || j == 1))
private def isArcB (c0 d0 i j : Fin 8) : Bool := isBaseArcB i j || (i == c0 && j == d0)
private def isStdList (arc : Fin 8 → Fin 8 → Bool) (l : List ℕ) : Bool :=
  (List.finRange 8).any (fun i => decide (2 ≤ l.getD i.val 0)) &&
  (List.finRange 8).all fun i => (List.finRange 8).all fun j =>
    !(if i == j then decide (3 ≤ l.getD i.val 0)
      else decide (2 ≤ l.getD i.val 0) && decide (1 ≤ l.getD j.val 0)) || arc i j

private theorem isStdList_iff (arc : Fin 8 → Fin 8 → Bool) (l : List ℕ) :
    isStdList arc l = true ↔
      (∃ i : Fin 8, 2 ≤ listToMon8 l i) ∧
      ∀ i j : Fin 8, rowCubic i j ≤ listToMon8 l → arc i j = true := by
  simp only [isStdList, Bool.and_eq_true, List.any_eq_true, List.mem_finRange, true_and,
    List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, listToMon8, rowCubic_le_iff]
  constructor
  · rintro ⟨h1, h2⟩; refine ⟨h1, fun i j hij => ?_⟩
    have := h2 i trivial j trivial
    by_cases h : i = j <;> simp_all
  · rintro ⟨h1, h2⟩; refine ⟨h1, fun i _ j _ => ?_⟩
    have := h2 i j
    by_cases h : i = j
    · simp_all [or_iff_not_imp_left]
    · simp only [h, beq_iff_eq, ↓reduceIte, Bool.and_eq_false_imp, decide_eq_true_eq,
        decide_eq_false_iff_not, not_le, or_iff_not_imp_left, not_imp, not_lt] at this ⊢
      intro hlt; exact this ⟨hlt.1, by omega⟩

private def baseList (d : ℕ) : List (List ℕ) := (compList 8 d).filter (isStdList isBaseArcB)
private def extList (c0 d0 : Fin 8) (d : ℕ) : List (List ℕ) :=
  (compList 8 d).filter fun l => isStdList (isArcB c0 d0) l && !isStdList isBaseArcB l
private def divList (u v : List ℕ) : Bool :=
  (List.finRange 8).all fun i => decide (u.getD i.val 0 ≤ v.getD i.val 0)

private theorem divList_iff (u v : List ℕ) : divList u v = true ↔ listToMon8 u ≤ listToMon8 v := by
  simp [divList, listToMon8, Pi.le_def]

private def rep11 : List (Fin 8 × Fin 8) :=
  [(1,2),(1,7),(2,0),(2,1),(2,2),(2,3),(2,7),(7,0),(7,1),(7,2),(7,7)]

private theorem exists_perm_rep11 (c0 d0 : Fin 8) (hc0 : c0 ≠ 0)
    (h10 : (c0, d0) ≠ (1, 0)) (h11 : (c0, d0) ≠ (1, 1)) :
    ∃ q : Equiv.Perm (Fin 8), q 0 = 0 ∧ q 1 = 1 ∧ q 7 = 7 ∧ (q c0, q d0) ∈ rep11 := by
  by_cases hc : c0 = 1 ∨ c0 = 7
  · by_cases hd : d0 = 0 ∨ d0 = 1 ∨ d0 = 7
    · refine ⟨1, rfl, rfl, rfl, ?_⟩
      rcases hc with rfl | rfl <;> rcases hd with rfl | rfl | rfl <;>
        first | exact (h10 rfl).elim | exact (h11 rfl).elim | decide
    · have hd0 : d0 ≠ 0 := fun h => hd (Or.inl h)
      have hd1 : d0 ≠ 1 := fun h => hd (Or.inr (Or.inl h))
      have hd7 : d0 ≠ 7 := fun h => hd (Or.inr (Or.inr h))
      refine ⟨Equiv.swap d0 2, Equiv.swap_apply_of_ne_of_ne hd0.symm (by decide),
        Equiv.swap_apply_of_ne_of_ne hd1.symm (by decide),
        Equiv.swap_apply_of_ne_of_ne hd7.symm (by decide), ?_⟩
      rw [Equiv.swap_apply_left]
      rcases hc with rfl | rfl
      · rw [Equiv.swap_apply_of_ne_of_ne hd1.symm (by decide)]; decide
      · rw [Equiv.swap_apply_of_ne_of_ne hd7.symm (by decide)]; decide
  · have hc1 : c0 ≠ 1 := fun h => hc (Or.inl h)
    have hc7 : c0 ≠ 7 := fun h => hc (Or.inr h)
    let q1 : Equiv.Perm (Fin 8) := Equiv.swap c0 2
    have hq1_0 : q1 0 = 0 := Equiv.swap_apply_of_ne_of_ne hc0.symm (by decide)
    have hq1_1 : q1 1 = 1 := Equiv.swap_apply_of_ne_of_ne hc1.symm (by decide)
    have hq1_7 : q1 7 = 7 := Equiv.swap_apply_of_ne_of_ne hc7.symm (by decide)
    have hq1_c : q1 c0 = 2 := Equiv.swap_apply_left c0 2
    let d1 := q1 d0
    by_cases hd1 : d1 = 0 ∨ d1 = 1 ∨ d1 = 2 ∨ d1 = 7
    · refine ⟨q1, hq1_0, hq1_1, hq1_7, ?_⟩
      rw [hq1_c]; change (2, d1) ∈ rep11
      rcases hd1 with h | h | h | h <;> rw [h] <;> decide
    · have h0 : d1 ≠ 0 := fun h => hd1 (Or.inl h)
      have h1 : d1 ≠ 1 := fun h => hd1 (Or.inr (Or.inl h))
      have h2 : d1 ≠ 2 := fun h => hd1 (Or.inr (Or.inr (Or.inl h)))
      have h7 : d1 ≠ 7 := fun h => hd1 (Or.inr (Or.inr (Or.inr h)))
      refine ⟨Equiv.swap d1 3 * q1, ?_, ?_, ?_, ?_⟩
      · simp [hq1_0, Equiv.swap_apply_of_ne_of_ne h0.symm (by decide : (0 : Fin 8) ≠ 3)]
      · simp [hq1_1, Equiv.swap_apply_of_ne_of_ne h1.symm (by decide : (1 : Fin 8) ≠ 3)]
      · simp [hq1_7, Equiv.swap_apply_of_ne_of_ne h7.symm (by decide : (7 : Fin 8) ≠ 3)]
      · simp only [Equiv.Perm.coe_mul, Function.comp_apply, hq1_c,
          Equiv.swap_apply_of_ne_of_ne h2.symm (by decide : (2 : Fin 8) ≠ 3)]
        change (2, Equiv.swap d1 3 d1) ∈ rep11
        rw [Equiv.swap_apply_left]; decide

private theorem base_counts_cert :
    (baseList 4).length = 25 ∧ (baseList 5).length = 46 ∧
    (baseList 4).all (fun l =>
      l.getD 7 0 == 0 &&
      (((List.finRange 6).all fun i => l.getD (i.val + 2) 0 == 0) ||
       ((l.getD 0 0 == 2 && l.getD 1 0 == 0 ||
         l.getD 0 0 == 2 && l.getD 1 0 == 1 ||
         l.getD 0 0 == 3 && l.getD 1 0 == 0) &&
        (List.finRange 5).all fun i => decide (l.getD (i.val + 2) 0 ≤ 1)))) = true := by
  decide +kernel

private theorem rep11_ext_cert :
    rep11.all (fun p =>
      let e4 := extList p.1 p.2 4
      let e5 := extList p.1 p.2 5
      decide (e4.length ≤ 2) &&
      (List.finRange 4).all fun mask =>
        let sub := (e4.zipIdx).filterMap fun (u, idx) =>
          if (mask.val >>> idx) % 2 == 1 then some u else none
        let del5 := e5.filter fun v => sub.any fun u => divList u v
        decide (e5.length - del5.length ≤
          (e4.length - sub.length) + (if e4.length = 2 ∧ sub.length = 0 then 1 else 0))) = true := by
  decide +kernel

private def sh2_5 (a : ℕ) : ℕ := [0, 3, 5, 6, 6, 8, 9, 9, 10, 10, 10].getD a 10
private def sh1_5 (k : ℕ) : ℕ := k * 5 - k * (k + 1) / 2

private def minLb5 (b4 : ℕ) : ℕ :=
  [0, 4, 7, 9, 10, 10, 13, 15, 16, 16, 18, 19, 19, 20, 20, 23, 25, 26, 26, 28, 29, 29,
   30, 30, 32, 33, 33, 34, 34, 37, 39, 40, 40, 42, 44, 45, 45, 46, 46, 47, 47, 48, 48].getD b4 48

private def minP0L (b4 : ℕ) : ℕ :=
  [0, 4, 7, 9, 10, 11, 14, 16, 17, 18, 20, 21, 22, 23, 24, 27, 29, 30, 31, 33, 34, 35,
   36, 37, 39, 40, 41, 42, 43, 46, 48, 49, 50, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62].getD b4 62

private theorem minLb5_le_L_w48 :
    ∀ p0 p1 d : Fin 15, minLb5 (p0.val + p1.val + d.val) ≤ L_w48 p0.val p1.val d.val := by
  decide +kernel

private theorem minP0L_le_p0_add_L_w48 :
    ∀ p0 p1 d : Fin 15, minP0L (p0.val + p1.val + d.val) ≤ p0.val + L_w48 p0.val p1.val d.val := by
  decide +kernel

private theorem sh2_5_eq_binomialShadow :
    ∀ a : Fin 11, sh2_5 a.val = SexticNineGe94.binomialShadow a.val 3 := by
  decide +kernel

private theorem sh2_5_lower (A : Finset (Finset (Fin 5))) (hA : ∀ P ∈ A, P.card = 2) :
    sh2_5 A.card ≤ ((univ : Finset (Fin 5)).powersetCard 3 |>.filter fun T => ∃ P ∈ A, P ⊆ T).card := by
  classical
  have hA_le : A.card ≤ 10 :=
    (card_le_card (show A ⊆ (univ : Finset (Fin 5)).powersetCard 2 from
      fun P hP => mem_powersetCard.mpr ⟨subset_univ _, hA P hP⟩)).trans (by simp [card_powersetCard]; decide)
  rw [sh2_5_eq_binomialShadow ⟨A.card, by omega⟩]
  let F : Finset (Finset (Fin 5)) := A.image fun P => Pᶜ
  let f : Fin 5 ↪ Fin 9 := ⟨fun i => ⟨i.val, by omega⟩, fun _ _ h => Fin.ext (by simpa using congrArg Fin.val h)⟩
  have hkk := KruskalKatonaShadowBridge.binomialShadow_le_shadow (F.image (Finset.map f))
    (fun s hs => by
      obtain ⟨t, ht, rfl⟩ := mem_image.mp hs; obtain ⟨P, hP, rfl⟩ := mem_image.mp ht
      simp [card_compl, hA P hP]) (by decide : 1 ≤ 3)
  rw [SexticSevenGrowthBounds.shadow_image_map, card_image_of_injective _ (Finset.map_injective f),
    card_image_of_injective _ (Finset.map_injective f)] at hkk
  have hFcard : F.card = A.card := card_image_of_injective _ compl_injective
  rw [hFcard] at hkk
  have hsub : (Finset.shadow F).image (fun U => Uᶜ) ⊆
      ((univ : Finset (Fin 5)).powersetCard 3).filter fun T => ∃ P ∈ A, P ⊆ T := by
    intro T hT; obtain ⟨U, hU, rfl⟩ := mem_image.mp hT
    obtain ⟨V, hVF, hUV, hUc⟩ := Finset.mem_shadow_iff_exists_mem_card_add_one.mp hU
    obtain ⟨P, hPA, rfl⟩ := mem_image.mp hVF
    have hVcard : Pᶜ.card = 3 := by rw [card_compl, Fintype.card_fin, hA P hPA]
    have hUcard : U.card = 2 := by omega
    refine mem_filter.mpr ⟨mem_powersetCard.mpr ⟨subset_univ _, by rw [card_compl, Fintype.card_fin, hUcard]⟩,
      P, hPA, by simpa using compl_subset_compl.mpr hUV⟩
  exact hkk.trans ((card_image_of_injective _ compl_injective).symm.le.trans (card_le_card hsub))

private theorem sh1_5_lower_cert :
    ∀ S : Finset (Fin 5),
      sh1_5 S.card ≤ ((univ : Finset (Fin 5)).powersetCard 2 |>.filter fun P => ∃ i ∈ S, i ∈ P).card := by
  decide +kernel

private theorem nonfull_line_kill_cert :
    ∀ ext : Fin 3, ∀ e : Fin 3, ∀ a : Fin 11, ∀ b : Fin 6, ∀ c : Fin 6,
      e.val ≤ ext.val →
      18 + a.val + b.val + c.val + e.val ≤ 25 + ext.val →
      10 + minLb5 (29 + ext.val - (a.val + b.val + c.val + e.val)) +
        (sh2_5 a.val + max a.val (sh1_5 b.val) + max a.val (sh1_5 c.val) + max b.val c.val + c.val) >
        46 + (ext.val - e.val) + (if ext.val = 2 ∧ e.val = 0 then 1 else 0) := by
  decide +kernel

/-- Generic helper for `rep11_ext_bound` (keeps `e4, e5` opaque so `whnf` never unfolds `compList`). -/
private theorem rep11_ext_bound_aux (e4 e5 : List (List ℕ))
    (hnd4 : e4.Nodup) (hnd5 : e5.Nodup)
    (hinj4 : Set.InjOn listToMon8 e4.toFinset) (hinj5 : Set.InjOn listToMon8 e5.toFinset)
    (hlen2 : e4.length ≤ 2)
    (hmasks : ∀ mask : Fin 4,
      let sub := (e4.zipIdx).filterMap fun (u, idx) => if (mask.val >>> idx) % 2 == 1 then some u else none
      let del5 := e5.filter fun v => sub.any fun u => divList u v
      e5.length - del5.length ≤
        (e4.length - sub.length) + (if e4.length = 2 ∧ sub.length = 0 then 1 else 0))
    (L' : Set (Monomial 8)) [DecidablePred (· ∈ L')] (hL'_up : UpperClosed L') :
    let ext4 := e4.toFinset.image listToMon8
    let ext5 := e5.toFinset.image listToMon8
    let delExt4 := ext4.filter (· ∈ L')
    let delExt5 := ext5.filter (· ∈ L')
    ext4.card ≤ 2 ∧
    ext5.card - delExt5.card ≤
      (ext4.card - delExt4.card) + (if ext4.card = 2 ∧ delExt4.card = 0 then 1 else 0) := by
  have hc4 : (e4.toFinset.image listToMon8).card = e4.length := by
    rw [card_image_of_injOn hinj4, List.toFinset_card_of_nodup hnd4]
  have hc5 : (e5.toFinset.image listToMon8).card = e5.length := by
    rw [card_image_of_injOn hinj5, List.toFinset_card_of_nodup hnd5]
  have hmask_ex : ∃ m : Fin 4,
      let sub := (e4.zipIdx).filterMap fun (u, idx) => if (m.val >>> idx) % 2 == 1 then some u else none
      sub.Nodup ∧ (∀ u, u ∈ sub ↔ u ∈ e4 ∧ listToMon8 u ∈ L') := by
    cases e4 with
    | nil => exact ⟨0, by simp⟩
    | cons u0 t0 =>
      cases t0 with
      | nil =>
        by_cases h0 : listToMon8 u0 ∈ L'
        · exact ⟨1, by simp [h0]⟩
        · exact ⟨0, by simp [h0]⟩
      | cons u1 t1 =>
        cases t1 with
        | nil =>
          have hne : u0 ≠ u1 := by intro h; subst h; simp at hnd4
          by_cases h0 : listToMon8 u0 ∈ L' <;> by_cases h1 : listToMon8 u1 ∈ L'
          · exact ⟨3, by simp [h0, h1, hne]⟩
          · refine ⟨1, ?_⟩
            dsimp only
            have hsub1 : (List.zipIdx [u0, u1]).filterMap
                (fun x => if ((1 : Fin 4).val >>> x.2) % 2 == 1 then some x.1 else none) = [u0] := by
              simp [List.zipIdx, List.filterMap]
            rw [hsub1]
            refine ⟨by simp, fun u => ⟨by rintro h; simp at h; subst h; exact ⟨by simp, h0⟩,
              by rintro ⟨hu, hL⟩; simp at hu ⊢; rcases hu with rfl | rfl; · rfl
                 · exact (h1 hL).elim⟩⟩
          · refine ⟨2, ?_⟩
            dsimp only
            have hsub2 : (List.zipIdx [u0, u1]).filterMap
                (fun x => if ((2 : Fin 4).val >>> x.2) % 2 == 1 then some x.1 else none) = [u1] := by
              simp [List.zipIdx, List.filterMap]
            rw [hsub2]
            refine ⟨by simp, fun u => ⟨by rintro h; simp at h; subst h; exact ⟨by simp, h1⟩,
              by rintro ⟨hu, hL⟩; simp at hu ⊢; rcases hu with rfl | rfl; · exact (h0 hL).elim
                 · rfl⟩⟩
          · exact ⟨0, by simp [h0, h1]⟩
        | cons _ _ => simp at hlen2
  obtain ⟨m, hsub_nd, hsub_iff⟩ := hmask_ex
  let sub := (e4.zipIdx).filterMap fun (u, idx) => if (m.val >>> idx) % 2 == 1 then some u else none
  let del5 := e5.filter fun v => sub.any fun u => divList u v
  have hdel4_eq : ((e4.toFinset.image listToMon8).filter (· ∈ L')).card = sub.length := by
    rw [← List.toFinset_card_of_nodup hsub_nd,
      ← card_image_of_injOn (hinj4.mono fun u hu => List.mem_toFinset.mpr ((hsub_iff u).mp (List.mem_toFinset.mp hu)).1)]
    congr 1; ext w; simp only [mem_filter, mem_image, List.mem_toFinset, hsub_iff]
    exact ⟨fun ⟨⟨u, hu1, heq⟩, hu2⟩ => ⟨u, ⟨hu1, heq ▸ hu2⟩, heq⟩,
      fun ⟨u, ⟨hu1, hu2⟩, heq⟩ => ⟨⟨u, hu1, heq⟩, heq ▸ hu2⟩⟩
  have hdel5_le : del5.length ≤ ((e5.toFinset.image listToMon8).filter (· ∈ L')).card := by
    rw [← List.toFinset_card_of_nodup (hnd5.filter _)]
    have hinj_d5 : Set.InjOn listToMon8 del5.toFinset :=
      hinj5.mono fun v hv => List.mem_toFinset.mpr (List.mem_of_mem_filter (List.mem_toFinset.mp hv))
    rw [← card_image_of_injOn hinj_d5]
    refine card_le_card fun w hw => ?_
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hw
    obtain ⟨hv5, hany⟩ := List.mem_filter.mp (List.mem_toFinset.mp hv)
    obtain ⟨u, hu, hdiv⟩ := List.any_eq_true.mp hany
    exact mem_filter.mpr ⟨mem_image.mpr ⟨v, List.mem_toFinset.mpr hv5, rfl⟩,
      hL'_up ((hsub_iff u).mp hu).2 ((divList_iff u v).mp hdiv)⟩
  have hm : e5.length - del5.length ≤
      (e4.length - sub.length) + (if e4.length = 2 ∧ sub.length = 0 then 1 else 0) := hmasks m
  dsimp only at hc4 hc5 hdel4_eq hdel5_le ⊢
  rw [hc4, hc5, hdel4_eq]; omega

private theorem rep11_ext_bound (c0 d0 : Fin 8) (hrep : (c0, d0) ∈ rep11)
    (L' : Set (Monomial 8)) [DecidablePred (· ∈ L')] (hL'_up : UpperClosed L') :
    let ext4 := (extList c0 d0 4).toFinset.image listToMon8
    let ext5 := (extList c0 d0 5).toFinset.image listToMon8
    let delExt4 := ext4.filter (· ∈ L')
    let delExt5 := ext5.filter (· ∈ L')
    ext4.card ≤ 2 ∧
    ext5.card - delExt5.card ≤
      (ext4.card - delExt4.card) + (if ext4.card = 2 ∧ delExt4.card = 0 then 1 else 0) := by
  have hcert := List.all_eq_true.mp rep11_ext_cert (c0, d0) hrep
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_finRange, true_implies] at hcert
  exact rep11_ext_bound_aux (extList c0 d0 4) (extList c0 d0 5)
    ((nodup_compList 8 4).filter _) ((nodup_compList 8 5).filter _)
    ((listToMon8_injOn 4).mono fun l hl => List.mem_toFinset.mpr (List.mem_of_mem_filter (List.mem_toFinset.mp hl)))
    ((listToMon8_injOn 5).mono fun l hl => List.mem_toFinset.mpr (List.mem_of_mem_filter (List.mem_toFinset.mp hl)))
    hcert.1 hcert.2 L' hL'_up

private def z5Core (i : Fin 5) : Fin 8 := ⟨i.val + 2, by omega⟩
private theorem z5Core_inj : Function.Injective z5Core := fun _ _ h =>
  Fin.ext (by have := congrArg Fin.val h; simp [z5Core] at this; omega)
private theorem z5Core_ne0 (i : Fin 5) : z5Core i ≠ 0 := fun h => by
  have := congrArg Fin.val h; simp [z5Core] at this
private theorem z5Core_ne1 (i : Fin 5) : z5Core i ≠ 1 := fun h => by
  have := congrArg Fin.val h; simp [z5Core] at this
private theorem z5Core_ne7 (i : Fin 5) : z5Core i ≠ 7 := fun h => by
  have := congrArg Fin.val h; simp [z5Core] at this; omega

private def baseGSet (d : ℕ) : Finset (Monomial 8) := (baseList d).toFinset.image listToMon8
private def mkCoreSet (a b : ℕ) (P : Finset (Fin 5)) : Monomial 8 := fun k =>
  if k = 0 then a else if k = 1 then b else
    if h : 2 ≤ k.val ∧ k.val < 7 then if (⟨k.val - 2, by omega⟩ : Fin 5) ∈ P then 1 else 0 else 0
private def mkCoreSingle (a b : ℕ) (i : Fin 5) : Monomial 8 := fun k =>
  if k = 0 then a else if k = 1 then b else if k = z5Core i then 1 else 0

private theorem degree_mkCoreSet (a b : ℕ) (P : Finset (Fin 5)) :
    degree (mkCoreSet a b P) = a + b + P.card := by
  unfold degree mkCoreSet; rw [Fin.sum_univ_eight]
  have hP : (∑ i : Fin 5, if i ∈ P then 1 else 0) = P.card := by simp
  rw [Fin.sum_univ_five] at hP; norm_num at hP ⊢; omega

private theorem degree_mkCoreSingle (a b : ℕ) (i : Fin 5) :
    degree (mkCoreSingle a b i) = a + b + 1 := by
  unfold degree mkCoreSingle; rw [Fin.sum_univ_eight]; fin_cases i <;> simp [z5Core]

private theorem mem_baseGSet_of_y0_ge2 {d : ℕ} (u : Monomial 8) (hd : degree u = d)
    (h0 : 2 ≤ u 0) (h1 : u 1 ≤ 1) (h7 : u 7 = 0) (hz : ∀ i : Fin 5, u (z5Core i) ≤ 1) :
    u ∈ baseGSet d := by
  have hl : mon8ToList u ∈ compList 8 d := (mem_compList_iff 8 d _).mpr
    ⟨by simp [mon8ToList], by rw [← listToMon8_degree (by simp [mon8ToList]), listToMon8_mon8ToList]; exact hd⟩
  refine mem_image.mpr ⟨mon8ToList u, List.mem_toFinset.mpr (List.mem_filter.mpr ⟨hl, (isStdList_iff _ _).mpr
    ⟨⟨0, by simpa [listToMon8_mon8ToList] using h0⟩, fun i j hle => ?_⟩⟩), listToMon8_mon8ToList u⟩
  rw [listToMon8_mon8ToList] at hle
  have hi2 : 2 ≤ u i := by have := hle i; dsimp [rowCubic] at this; split_ifs at this <;> omega
  have hj1 : 1 ≤ u j := by have := hle j; dsimp [rowCubic] at this; split_ifs at this <;> omega
  have hi0 : i = 0 := by
    by_contra hne; by_cases h1i : i = 1; · subst h1i; omega
    · by_cases h7i : i = 7; · subst h7i; omega
      · have hne0 : i.val ≠ 0 := fun h => hne (Fin.ext h)
        have hne1 : i.val ≠ 1 := fun h => h1i (Fin.ext h)
        have hne7 : i.val ≠ 7 := fun h => h7i (Fin.ext h)
        have hi8 := i.isLt
        have := hz ⟨i.val - 2, by omega⟩
        have heq : z5Core ⟨i.val - 2, by omega⟩ = i := Fin.ext (by simp [z5Core]; omega)
        rw [heq] at this; omega
  have hj7 : j ≠ 7 := fun h => by subst h; omega
  simp [isBaseArcB, hi0, hj7]

private theorem mkCoreSet_inj (a b : ℕ) : Function.Injective (mkCoreSet a b) := fun A B h => by
  ext x; have := congrFun h (z5Core x)
  have h27 : (2 : ℕ) ≤ (z5Core x).val ∧ (z5Core x).val < 7 := by simp [z5Core]; omega
  have hx : (⟨(z5Core x).val - 2, by omega⟩ : Fin 5) = x := Fin.ext (by simp [z5Core])
  simp only [mkCoreSet, z5Core_ne0, z5Core_ne1, ite_false, dite_eq_left h27] at this
  rw [hx] at this
  by_cases hxA : x ∈ A <;> by_cases hxB : x ∈ B <;> simp_all

private theorem mkCoreSingle_inj (a b : ℕ) : Function.Injective (mkCoreSingle a b) := fun i j h => by
  by_contra hne; have := congrFun h (z5Core i)
  simp [mkCoreSingle, z5Core_ne0, z5Core_ne1, z5Core_inj.ne hne] at this

private theorem nonfull_base4_del_eq (L' : Set (Monomial 8)) [DecidablePred (· ∈ L')]
    (hno_bin4 : ∀ u : Monomial 8, IsBinary8 u → degree u = 4 → u ∉ L') :
    let A4 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => mkCoreSet 2 0 P ∈ L'
    let B4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 2 1 i ∈ L'
    let C4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 3 0 i ∈ L'
    ((baseGSet 4).filter (· ∈ L')).card = A4.card + B4.card + C4.card := by
  let A4 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => mkCoreSet 2 0 P ∈ L'
  let B4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 2 1 i ∈ L'
  let C4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 3 0 i ∈ L'
  have hA_in : A4.image (mkCoreSet 2 0) ⊆ (baseGSet 4).filter (· ∈ L') := fun u hu => by
    obtain ⟨P, hP, rfl⟩ := mem_image.mp hu
    refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 2 0 P).trans (by rw [(mem_powersetCard.mp (mem_filter.mp hP).1).2]))
      (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
      (mem_filter.mp hP).2⟩
  have hB_in : B4.image (mkCoreSingle 2 1) ⊆ (baseGSet 4).filter (· ∈ L') := fun u hu => by
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hu
    refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ (degree_mkCoreSingle 2 1 i)
      (by simp [mkCoreSingle]) (by simp [mkCoreSingle]) (by simp [mkCoreSingle, (z5Core_ne7 i).symm])
      (fun j => by simp [mkCoreSingle, z5Core_ne0, z5Core_ne1]; split_ifs <;> omega), (mem_filter.mp hi).2⟩
  have hC_in : C4.image (mkCoreSingle 3 0) ⊆ (baseGSet 4).filter (· ∈ L') := fun u hu => by
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hu
    refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ (degree_mkCoreSingle 3 0 i)
      (by simp [mkCoreSingle]) (by simp [mkCoreSingle]) (by simp [mkCoreSingle, (z5Core_ne7 i).symm])
      (fun j => by simp [mkCoreSingle, z5Core_ne0, z5Core_ne1]; split_ifs <;> omega), (mem_filter.mp hi).2⟩
  have heq_set : (baseGSet 4).filter (· ∈ L') =
      A4.image (mkCoreSet 2 0) ∪ (B4.image (mkCoreSingle 2 1) ∪ C4.image (mkCoreSingle 3 0)) := by
    apply subset_antisymm _ (union_subset hA_in (union_subset hB_in hC_in))
    intro u hu; obtain ⟨huB, huL⟩ := mem_filter.mp hu
    obtain ⟨l, hl, rfl⟩ := mem_image.mp huB
    have hl_mem := List.mem_toFinset.mp hl
    have hdeg4 : degree (listToMon8 l) = 4 := by
      have hc := (mem_compList_iff 8 4 l).mp (List.mem_of_mem_filter hl_mem); rw [listToMon8_degree hc.1, hc.2]
    have hprop := List.all_eq_true.mp base_counts_cert.2.2 l hl_mem
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.all_eq_true, List.mem_finRange,
      true_implies, decide_eq_true_eq] at hprop
    obtain ⟨h7, hbin | ⟨h01, hz1⟩⟩ := hprop
    · exfalso; refine hno_bin4 (listToMon8 l) (fun i hi => ?_) hdeg4 huL
      have h := hbin ⟨i.val - 2, by omega⟩; dsimp only at h
      rw [Nat.sub_add_cancel hi] at h; exact h
    · let S : Finset (Fin 5) := univ.filter fun i => listToMon8 l (z5Core i) = 1
      have hSz : ∑ i : Fin 5, listToMon8 l (z5Core i) = S.card := by
        rw [card_filter]; refine sum_congr rfl fun i _ => ?_
        have hle : listToMon8 l (z5Core i) ≤ 1 := hz1 i
        split_ifs <;> omega
      have htot : listToMon8 l 0 + listToMon8 l 1 + S.card = 4 := by
        have hd := hdeg4; unfold degree at hd; rw [Fin.sum_univ_eight] at hd
        rw [Fin.sum_univ_five] at hSz
        change listToMon8 l 2 + listToMon8 l 3 + listToMon8 l 4 + listToMon8 l 5 + listToMon8 l 6 = S.card at hSz
        have h7' : listToMon8 l 7 = 0 := h7; omega
      rcases h01 with (⟨h0, h1⟩ | ⟨h0, h1⟩) | ⟨h0, h1⟩
      · have h0' : listToMon8 l 0 = 2 := h0; have h1' : listToMon8 l 1 = 0 := h1
        have hS2 : S.card = 2 := by omega
        have heq : listToMon8 l = mkCoreSet 2 0 S := funext fun k => by
          by_cases hk0 : k = 0; · subst hk0; exact h0
          · by_cases hk1 : k = 1; · subst hk1; exact h1
            · by_cases hk7 : k = 7; · subst hk7; exact h7
              · have hk0' : k.val ≠ 0 := fun h => hk0 (Fin.ext h)
                have hk1' : k.val ≠ 1 := fun h => hk1 (Fin.ext h)
                have hk7' : k.val ≠ 7 := fun h => hk7 (Fin.ext h)
                have hk8 := k.isLt
                have hk : 2 ≤ k.val ∧ k.val < 7 := by omega
                let idx : Fin 5 := ⟨k.val - 2, by omega⟩
                have hzk : z5Core idx = k := Fin.ext (by simp [z5Core, idx]; omega)
                have hle : listToMon8 l k ≤ 1 := hzk ▸ hz1 idx
                have hidx_eq : (⟨k.val - 2, by omega⟩ : Fin 5) = idx := rfl
                simp only [mkCoreSet, hk0, hk1, hk, ite_false, ↓reduceDIte, S, mem_filter, mem_univ, true_and]
                rw [hidx_eq, hzk]
                split_ifs <;> omega
        exact mem_union_left _ (mem_image.mpr ⟨S, mem_filter.mpr ⟨mem_powersetCard.mpr ⟨subset_univ _, hS2⟩, heq ▸ huL⟩, heq.symm⟩)
      · have h0' : listToMon8 l 0 = 2 := h0; have h1' : listToMon8 l 1 = 1 := h1
        have hS1 : S.card = 1 := by omega
        obtain ⟨i, hiS⟩ := card_eq_one.mp hS1
        have heq : listToMon8 l = mkCoreSingle 2 1 i := funext fun k => by
          by_cases hk0 : k = 0; · subst hk0; exact h0
          · by_cases hk1 : k = 1; · subst hk1; exact h1
            · by_cases hk7 : k = 7; · subst hk7; rw [show listToMon8 l 7 = 0 from h7]; simp [mkCoreSingle, (z5Core_ne7 i).symm]
              · have hk0' : k.val ≠ 0 := fun h => hk0 (Fin.ext h)
                have hk1' : k.val ≠ 1 := fun h => hk1 (Fin.ext h)
                have hk7' : k.val ≠ 7 := fun h => hk7 (Fin.ext h)
                have hk8 := k.isLt
                let idx : Fin 5 := ⟨k.val - 2, by omega⟩
                have hzk : z5Core idx = k := Fin.ext (by simp [z5Core, idx]; omega)
                have hle : listToMon8 l k ≤ 1 := hzk ▸ hz1 idx
                have hmem : idx ∈ S ↔ idx = i := by rw [hiS, mem_singleton]
                simp only [S, mem_filter, mem_univ, true_and, hzk] at hmem
                simp only [mkCoreSingle, hk0, hk1, ite_false]
                by_cases hki : k = z5Core i
                · have hidx : idx = i := z5Core_inj (hzk.trans hki)
                  rw [hmem.mpr hidx]; simp [hki]
                · have hidx : idx ≠ i := fun h => hki (hzk.symm.trans (congrArg z5Core h))
                  simp only [hki, ite_false]; omega
        exact mem_union_right _ (mem_union_left _ (mem_image.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, heq ▸ huL⟩, heq.symm⟩))
      · have h0' : listToMon8 l 0 = 3 := h0; have h1' : listToMon8 l 1 = 0 := h1
        have hS1 : S.card = 1 := by omega
        obtain ⟨i, hiS⟩ := card_eq_one.mp hS1
        have heq : listToMon8 l = mkCoreSingle 3 0 i := funext fun k => by
          by_cases hk0 : k = 0; · subst hk0; exact h0
          · by_cases hk1 : k = 1; · subst hk1; exact h1
            · by_cases hk7 : k = 7; · subst hk7; rw [show listToMon8 l 7 = 0 from h7]; simp [mkCoreSingle, (z5Core_ne7 i).symm]
              · have hk0' : k.val ≠ 0 := fun h => hk0 (Fin.ext h)
                have hk1' : k.val ≠ 1 := fun h => hk1 (Fin.ext h)
                have hk7' : k.val ≠ 7 := fun h => hk7 (Fin.ext h)
                have hk8 := k.isLt
                let idx : Fin 5 := ⟨k.val - 2, by omega⟩
                have hzk : z5Core idx = k := Fin.ext (by simp [z5Core, idx]; omega)
                have hle : listToMon8 l k ≤ 1 := hzk ▸ hz1 idx
                have hmem : idx ∈ S ↔ idx = i := by rw [hiS, mem_singleton]
                simp only [S, mem_filter, mem_univ, true_and, hzk] at hmem
                simp only [mkCoreSingle, hk0, hk1, ite_false]
                by_cases hki : k = z5Core i
                · have hidx : idx = i := z5Core_inj (hzk.trans hki)
                  rw [hmem.mpr hidx]; simp [hki]
                · have hidx : idx ≠ i := fun h => hki (hzk.symm.trans (congrArg z5Core h))
                  simp only [hki, ite_false]; omega
        exact mem_union_right _ (mem_union_right _ (mem_image.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, heq ▸ huL⟩, heq.symm⟩))
  have hd1 : Disjoint (A4.image (mkCoreSet 2 0)) (B4.image (mkCoreSingle 2 1) ∪ C4.image (mkCoreSingle 3 0)) :=
    disjoint_left.mpr fun u h1 h2 => by
      obtain ⟨_, _, rfl⟩ := mem_image.mp h1; simp only [mem_union, mem_image] at h2
      rcases h2 with ⟨_, _, he⟩ | ⟨_, _, he⟩
      · have := congrFun he 1; simp [mkCoreSet, mkCoreSingle] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
  have hd2 : Disjoint (B4.image (mkCoreSingle 2 1)) (C4.image (mkCoreSingle 3 0)) :=
    disjoint_left.mpr fun u h1 h2 => by
      obtain ⟨_, _, rfl⟩ := mem_image.mp h1; obtain ⟨_, _, he⟩ := mem_image.mp h2
      have := congrFun he 0; simp [mkCoreSingle] at this
  rw [heq_set, card_union_of_disjoint hd1, card_union_of_disjoint hd2,
    card_image_of_injective _ (mkCoreSet_inj 2 0),
    card_image_of_injective _ (mkCoreSingle_inj 2 1),
    card_image_of_injective _ (mkCoreSingle_inj 3 0)]
  change A4.card + (B4.card + C4.card) = A4.card + B4.card + C4.card
  omega

private theorem nonfull_base5_del_ge (L' : Set (Monomial 8)) [DecidablePred (· ∈ L')]
    (hL'_up : UpperClosed L') :
    let A4 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => mkCoreSet 2 0 P ∈ L'
    let B4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 2 1 i ∈ L'
    let C4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 3 0 i ∈ L'
    sh2_5 A4.card + max A4.card (sh1_5 B4.card) + max A4.card (sh1_5 C4.card) + max B4.card C4.card + C4.card ≤
      ((baseGSet 5).filter (· ∈ L')).card := by
  let A4 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => mkCoreSet 2 0 P ∈ L'
  let B4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 2 1 i ∈ L'
  let C4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 3 0 i ∈ L'
  let S_A5 := ((univ : Finset (Fin 5)).powersetCard 3).filter fun T => ∃ P ∈ A4, P ⊆ T
  let S_B5 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => P ∈ A4 ∨ ∃ i ∈ B4, i ∈ P
  let S_C5 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => P ∈ A4 ∨ ∃ i ∈ C4, i ∈ P
  let S_D5 := (univ : Finset (Fin 5)).filter fun i => i ∈ B4 ∨ i ∈ C4
  have hS_A5 : sh2_5 A4.card ≤ S_A5.card := sh2_5_lower A4 fun P hP => (mem_powersetCard.mp (mem_filter.mp hP).1).2
  have hS_B5 : max A4.card (sh1_5 B4.card) ≤ S_B5.card := max_le
    (card_le_card fun P hP => mem_filter.mpr ⟨(mem_filter.mp hP).1, Or.inl hP⟩)
    ((sh1_5_lower_cert B4).trans (card_le_card fun P hP => mem_filter.mpr ⟨(mem_filter.mp hP).1, Or.inr (mem_filter.mp hP).2⟩))
  have hS_C5 : max A4.card (sh1_5 C4.card) ≤ S_C5.card := max_le
    (card_le_card fun P hP => mem_filter.mpr ⟨(mem_filter.mp hP).1, Or.inl hP⟩)
    ((sh1_5_lower_cert C4).trans (card_le_card fun P hP => mem_filter.mpr ⟨(mem_filter.mp hP).1, Or.inr (mem_filter.mp hP).2⟩))
  have hS_D5 : max B4.card C4.card ≤ S_D5.card := max_le
    (card_le_card fun i hi => mem_filter.mpr ⟨mem_univ _, Or.inl hi⟩)
    (card_le_card fun i hi => mem_filter.mpr ⟨mem_univ _, Or.inr hi⟩)
  have hsub : S_A5.image (mkCoreSet 2 0) ∪ (S_B5.image (mkCoreSet 2 1) ∪
      (S_C5.image (mkCoreSet 3 0) ∪ (S_D5.image (mkCoreSingle 3 1) ∪ C4.image (mkCoreSingle 4 0)))) ⊆
      (baseGSet 5).filter (· ∈ L') := fun u hu => by
    simp only [mem_union, mem_image] at hu
    rcases hu with ⟨T, hT, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩
    · obtain ⟨hT3, P, hPA, hPT⟩ := mem_filter.mp hT
      refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 2 0 T).trans (by rw [(mem_powersetCard.mp hT3).2]))
        (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
        hL'_up (mem_filter.mp hPA).2 fun k => by dsimp [mkCoreSet]; split_ifs with h0 h1 h5 hP' hT' <;> first | omega | exact (hT' (hPT hP')).elim⟩
    · obtain ⟨hP2, hPA | ⟨i, hiB, hiP⟩⟩ := mem_filter.mp hP
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 2 1 P).trans (by rw [(mem_powersetCard.mp hP2).2]))
          (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hPA).2 fun k => by dsimp [mkCoreSet]; split_ifs <;> omega⟩
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 2 1 P).trans (by rw [(mem_powersetCard.mp hP2).2]))
          (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hiB).2 fun k => by
            by_cases hk0 : k = 0; · subst hk0; simp [mkCoreSingle, mkCoreSet]
            · by_cases hk1 : k = 1; · subst hk1; simp [mkCoreSingle, mkCoreSet]
              · by_cases hki : k = z5Core i
                · subst hki
                  have h27 : (2 : ℕ) ≤ (z5Core i).val ∧ (z5Core i).val < 7 := by simp [z5Core]; omega
                  have hi_eq : (⟨(z5Core i).val - 2, by omega⟩ : Fin 5) = i := Fin.ext (by simp [z5Core])
                  simp only [mkCoreSingle, mkCoreSet, z5Core_ne0, z5Core_ne1, ite_false, ite_true, dite_eq_left h27]
                  rw [hi_eq]; simp [hiP]
                · simp [mkCoreSingle, hk0, hk1, hki]⟩
    · obtain ⟨hP2, hPA | ⟨i, hiC, hiP⟩⟩ := mem_filter.mp hP
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 3 0 P).trans (by rw [(mem_powersetCard.mp hP2).2]))
          (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hPA).2 fun k => by dsimp [mkCoreSet]; split_ifs <;> omega⟩
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ ((degree_mkCoreSet 3 0 P).trans (by rw [(mem_powersetCard.mp hP2).2]))
          (by simp [mkCoreSet]) (by simp [mkCoreSet]) (by simp [mkCoreSet]) (fun i => by simp [mkCoreSet, z5Core]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hiC).2 fun k => by
            by_cases hk0 : k = 0; · subst hk0; simp [mkCoreSingle, mkCoreSet]
            · by_cases hk1 : k = 1; · subst hk1; simp [mkCoreSingle, mkCoreSet]
              · by_cases hki : k = z5Core i
                · subst hki
                  have h27 : (2 : ℕ) ≤ (z5Core i).val ∧ (z5Core i).val < 7 := by simp [z5Core]; omega
                  have hi_eq : (⟨(z5Core i).val - 2, by omega⟩ : Fin 5) = i := Fin.ext (by simp [z5Core])
                  simp only [mkCoreSingle, mkCoreSet, z5Core_ne0, z5Core_ne1, ite_false, ite_true, dite_eq_left h27]
                  rw [hi_eq]; simp [hiP]
                · simp [mkCoreSingle, hk0, hk1, hki]⟩
    · obtain ⟨_, hiB | hiC⟩ := mem_filter.mp hi
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ (degree_mkCoreSingle 3 1 i)
          (by simp [mkCoreSingle]) (by simp [mkCoreSingle]) (by simp [mkCoreSingle, (z5Core_ne7 i).symm])
          (fun j => by simp [mkCoreSingle, z5Core_ne0, z5Core_ne1]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hiB).2 fun k => by dsimp [mkCoreSingle]; split_ifs <;> omega⟩
      · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ (degree_mkCoreSingle 3 1 i)
          (by simp [mkCoreSingle]) (by simp [mkCoreSingle]) (by simp [mkCoreSingle, (z5Core_ne7 i).symm])
          (fun j => by simp [mkCoreSingle, z5Core_ne0, z5Core_ne1]; split_ifs <;> omega),
          hL'_up (mem_filter.mp hiC).2 fun k => by dsimp [mkCoreSingle]; split_ifs <;> omega⟩
    · refine mem_filter.mpr ⟨mem_baseGSet_of_y0_ge2 _ (degree_mkCoreSingle 4 0 i)
        (by simp [mkCoreSingle]) (by simp [mkCoreSingle]) (by simp [mkCoreSingle, (z5Core_ne7 i).symm])
        (fun j => by simp [mkCoreSingle, z5Core_ne0, z5Core_ne1]; split_ifs <;> omega),
        hL'_up (mem_filter.mp hi).2 fun k => by dsimp [mkCoreSingle]; split_ifs <;> omega⟩
  have hd_all :
      Disjoint (S_A5.image (mkCoreSet 2 0)) (S_B5.image (mkCoreSet 2 1) ∪ (S_C5.image (mkCoreSet 3 0) ∪ (S_D5.image (mkCoreSingle 3 1) ∪ C4.image (mkCoreSingle 4 0)))) ∧
      Disjoint (S_B5.image (mkCoreSet 2 1)) (S_C5.image (mkCoreSet 3 0) ∪ (S_D5.image (mkCoreSingle 3 1) ∪ C4.image (mkCoreSingle 4 0))) ∧
      Disjoint (S_C5.image (mkCoreSet 3 0)) (S_D5.image (mkCoreSingle 3 1) ∪ C4.image (mkCoreSingle 4 0)) ∧
      Disjoint (S_D5.image (mkCoreSingle 3 1)) (C4.image (mkCoreSingle 4 0)) := by
    refine ⟨disjoint_left.mpr fun u h1 h2 => ?_, disjoint_left.mpr fun u h1 h2 => ?_,
      disjoint_left.mpr fun u h1 h2 => ?_, disjoint_left.mpr fun u h1 h2 => ?_⟩
    · obtain ⟨_, _, rfl⟩ := mem_image.mp h1; simp only [mem_union, mem_image] at h2
      rcases h2 with ⟨_, _, he⟩ | ⟨_, _, he⟩ | ⟨_, _, he⟩ | ⟨_, _, he⟩
      · have := congrFun he 1; simp [mkCoreSet] at this
      · have := congrFun he 0; simp [mkCoreSet] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
    · obtain ⟨_, _, rfl⟩ := mem_image.mp h1; simp only [mem_union, mem_image] at h2
      rcases h2 with ⟨_, _, he⟩ | ⟨_, _, he⟩ | ⟨_, _, he⟩
      · have := congrFun he 0; simp [mkCoreSet] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
    · obtain ⟨_, _, rfl⟩ := mem_image.mp h1; simp only [mem_union, mem_image] at h2
      rcases h2 with ⟨_, _, he⟩ | ⟨_, _, he⟩
      · have := congrFun he 1; simp [mkCoreSet, mkCoreSingle] at this
      · have := congrFun he 0; simp [mkCoreSet, mkCoreSingle] at this
    · obtain ⟨_, _, rfl⟩ := mem_image.mp h1; obtain ⟨_, _, he⟩ := mem_image.mp h2
      have := congrFun he 0; simp [mkCoreSingle] at this
  have hc := card_le_card hsub
  rw [card_union_of_disjoint hd_all.1, card_union_of_disjoint hd_all.2.1,
    card_union_of_disjoint hd_all.2.2.1, card_union_of_disjoint hd_all.2.2.2,
    card_image_of_injective _ (mkCoreSet_inj 2 0), card_image_of_injective _ (mkCoreSet_inj 2 1),
    card_image_of_injective _ (mkCoreSet_inj 3 0), card_image_of_injective _ (mkCoreSingle_inj 3 1),
    card_image_of_injective _ (mkCoreSingle_inj 4 0)] at hc
  change sh2_5 A4.card + max A4.card (sh1_5 B4.card) + max A4.card (sh1_5 C4.card) + max B4.card C4.card + C4.card ≤
      ((baseGSet 5).filter (· ∈ L')).card
  omega

/-- **Line-containing non-full-row exclusion**: kills all 11 line-containing `(7,3)` and `(7,2,1)` graphs. -/
private theorem exclusion_of_line8_row7 (D : SaturatedTheoremKData 8 66)
    (o b m : Fin 8) (hrow7 : rowSize (initialQExponents D) o = 7)
    (hm : (o, m) ∉ cubicGraph8 D) (hl : HasLine8 (cubicGraph8 D) o b)
    (h3 : (extras8 (cubicGraph8 D) o).card = 3) : False := by
  classical
  have hmo : m ≠ o := fun h => hm (h ▸ hl.2.1)
  have hmb : m ≠ b := fun h => hm (h ▸ hl.2.2.1)
  obtain ⟨p0, hp0_all⟩ := Equiv.Perm.exists_extending_pair (![0, 1, 7] : Fin 3 → Fin 8) (![o, b, m] : Fin 3 → Fin 8)
    (by decide) (fun i j h => by
      fin_cases i <;> fin_cases j <;> simp at h ⊢ <;>
        first | exact hl.1 h | exact hl.1 h.symm | exact hmo h | exact hmo h.symm | exact hmb h | exact hmb h.symm)
  have hp0_0 : p0 0 = o := hp0_all 0
  have hp0_1 : p0 1 = b := hp0_all 1
  have hp0_7 : p0 7 = m := hp0_all 2
  have hrow0_D : rowSet (initialQExponents D) o = univ.erase m := by
    have hsub : rowSet (initialQExponents D) o ⊆ univ.erase m := fun x hx =>
      mem_erase.mpr ⟨fun hxm => hm (by simpa [cubicGraph8, hxm] using hx), mem_univ _⟩
    exact eq_of_subset_of_card_le hsub (by rw [card_erase_of_mem (mem_univ m), card_univ, Fintype.card_fin]; exact hrow7.ge)
  let G0 : Finset Arc8 := univ.filter fun e => (p0 e.1, p0 e.2) ∈ cubicGraph8 D
  have hG0_ex : (extras8 G0 0).card = 3 := by
    rw [← h3]; refine card_bij (fun e _ => (p0 e.1, p0 e.2)) ?_ ?_ ?_
    · intro e he; simp only [extras8, G0, mem_filter, mem_univ, true_and] at he ⊢
      exact ⟨he.1, fun h => he.2 (p0.injective (h.trans hp0_0.symm))⟩
    · intro _ _ _ _ h; exact Prod.ext (p0.injective (congrArg Prod.fst h)) (p0.injective (congrArg Prod.snd h))
    · intro e he; simp only [extras8, mem_filter] at he
      exact ⟨(p0.symm e.1, p0.symm e.2), mem_filter.mpr ⟨by simp [G0, he.1],
        fun h => he.2 (by rw [← hp0_0, ← h, p0.apply_symm_apply])⟩, by simp⟩
  have h2sub0 : ({(1, 0), (1, 1)} : Finset Arc8) ⊆ extras8 G0 0 := fun e he => by
    simp only [mem_insert, mem_singleton] at he
    rcases he with rfl | rfl
    · exact mem_filter.mpr ⟨by simp [G0, hp0_0, hp0_1, hl.2.2.2.1], by decide⟩
    · exact mem_filter.mpr ⟨by simp [G0, hp0_1, hl.2.2.2.2], by decide⟩
  obtain ⟨⟨c0', d0'⟩, hR0⟩ := card_eq_one.mp (show ((extras8 G0 0) \ {(1, 0), (1, 1)}).card = 1 by
    rw [card_sdiff_of_subset h2sub0, hG0_ex, card_pair (by decide : ((1 : Fin 8), (0 : Fin 8)) ≠ (1, 1))])
  have hcd0_mem : (c0', d0') ∈ (extras8 G0 0) \ {(1, 0), (1, 1)} := by rw [hR0]; simp
  obtain ⟨q, hq0, hq1, hq7, hrep⟩ := exists_perm_rep11 c0' d0'
    (mem_filter.mp (mem_sdiff.mp hcd0_mem).1).2
    (fun h => by simp [h] at hcd0_mem) (fun h => by simp [h] at hcd0_mem)
  have hq0s : q.symm 0 = 0 := (Equiv.symm_apply_eq q).mpr hq0.symm
  have hq1s : q.symm 1 = 1 := (Equiv.symm_apply_eq q).mpr hq1.symm
  have hq7s : q.symm 7 = 7 := (Equiv.symm_apply_eq q).mpr hq7.symm
  let c0 := q c0'; let d0 := q d0'
  let p : Equiv.Perm (Fin 8) := p0 * q.symm
  have hp0 : p 0 = o := by change p0 (q.symm 0) = o; rw [hq0s]; exact hp0_all 0
  have hp1 : p 1 = b := by change p0 (q.symm 1) = b; rw [hq1s]; exact hp0_all 1
  have hp7 : p 7 = m := by change p0 (q.symm 7) = m; rw [hq7s]; exact hp0_all 2
  let L' : Set (Monomial 8) := {u | (fun i => u (p.symm i)) ∈ initialQExponents D}
  have hL'_up : UpperClosed L' := fun u v hu huv =>
    initialQExponents_upperClosed D hu fun i => huv (p.symm i)
  have hG_iff : ∀ i j, rowCubic i j ∉ L' ↔ isArcB c0 d0 i j = true := fun i j => by
    have hrc : (fun k => rowCubic i j (p.symm k)) = rowCubic (p i) (p j) := funext fun k => by
      simp [rowCubic, Equiv.symm_apply_eq]
    have hD : rowCubic i j ∉ L' ↔ (p i, p j) ∈ cubicGraph8 D := by simp [L', hrc, cubicGraph8, rowSet]
    rw [hD]
    by_cases hi0 : i = 0
    · subst hi0; rw [hp0]
      simp only [cubicGraph8, mem_filter, mem_univ, true_and, hrow0_D, mem_erase, and_true,
        isArcB, isBaseArcB, beq_self_eq_true, Bool.true_and, bne_iff_ne, Bool.or_eq_true]
      have hc0_ne : c0 ≠ 0 := fun h => (mem_filter.mp (mem_sdiff.mp hcd0_mem).1).2 (q.injective (h.trans hq0.symm))
      simp [hc0_ne.symm, show p j ≠ m ↔ j ≠ 7 from ⟨fun h hj => h (hj ▸ hp7), fun h he => h (p.injective (he.trans hp7.symm))⟩]
    · have hG0_eq : (p i, p j) ∈ cubicGraph8 D ↔ (q.symm i, q.symm j) ∈ extras8 G0 0 := by
        simp [extras8, G0, p, show q.symm i ≠ 0 from fun h => hi0 (by rw [← hq0, ← h, q.apply_symm_apply])]
      rw [hG0_eq]; simp only [isArcB, isBaseArcB, hi0, beq_iff_eq, Bool.or_eq_true, Bool.and_eq_true]
      constructor
      · intro h
        by_cases h10 : (q.symm i, q.symm j) = (1, 0)
        · exact Or.inl (Or.inr ⟨by rw [← hq1, ← (Prod.mk.inj h10).1, q.apply_symm_apply],
            Or.inl (by rw [← hq0, ← (Prod.mk.inj h10).2, q.apply_symm_apply])⟩)
        · by_cases h11 : (q.symm i, q.symm j) = (1, 1)
          · exact Or.inl (Or.inr ⟨by rw [← hq1, ← (Prod.mk.inj h11).1, q.apply_symm_apply],
              Or.inr (by rw [← hq1, ← (Prod.mk.inj h11).2, q.apply_symm_apply])⟩)
          · right
            have hmem : (q.symm i, q.symm j) ∈ (extras8 G0 0) \ {(1, 0), (1, 1)} := mem_sdiff.mpr ⟨h, by simp [h10, h11]⟩
            rw [hR0, mem_singleton] at hmem
            exact ⟨by change i = q c0'; rw [← (Prod.mk.inj hmem).1, q.apply_symm_apply],
              by change j = q d0'; rw [← (Prod.mk.inj hmem).2, q.apply_symm_apply]⟩
      · rintro ((⟨h0, _⟩ | ⟨rfl, rfl | rfl⟩) | ⟨rfl, rfl⟩)
        · exact h0.elim
        · rw [hq1s, hq0s]; exact h2sub0 (by simp)
        · rw [hq1s]; exact h2sub0 (by simp)
        · simp [c0, d0, (mem_sdiff.mp hcd0_mem).1]
  have hsurv_card (d : ℕ) :
      ((QModule.survivors (fullLayer 8 d) L').filter (fun u => ∃ i, 2 ≤ u i)).card = moduleDimension8 D d := by
    rw [← initialQ_survivors_eq_moduleDimension8 D d]
    refine card_bij (fun u _ => fun i => u (p.symm i)) ?_ (fun _ _ _ _ h => funext fun i => by simpa using congrFun h (p i)) ?_
    · intro u hu; simp only [mem_filter, QModule.survivors, mem_fullLayer] at hu ⊢
      exact ⟨⟨(Equiv.sum_comp p.symm u).trans hu.1.1, hu.1.2⟩, let ⟨i, hi⟩ := hu.2; ⟨p i, by simpa using hi⟩⟩
    · intro u hu; simp only [mem_filter, QModule.survivors, mem_fullLayer] at hu
      exact ⟨fun i => u (p i), mem_filter.mpr ⟨mem_filter.mpr ⟨mem_fullLayer.mpr ((Equiv.sum_comp p u).trans hu.1.1),
        by simpa [L'] using hu.1.2⟩, let ⟨i, hi⟩ := hu.2; ⟨p.symm i, by simpa using hi⟩⟩, funext fun i => by simp⟩
  have hno_bin4 : ∀ u : Monomial 8, IsBinary8 u → degree u = 4 → u ∉ L' := fun u hub hud huL =>
    binary_exclusion_deg4_line_extras_le_three D o b hl (by omega) (fun i => u (p.symm i))
      (fun i hio hib => hub (p.symm i) (by
        have h0 : p.symm i ≠ 0 := fun h => hio (by rw [← hp0, ← h, p.apply_symm_apply])
        have h1 : p.symm i ≠ 1 := fun h => hib (by rw [← hp1, ← h, p.apply_symm_apply])
        omega))
      ((Equiv.sum_comp p.symm u).trans hud) (initialQExponents_subset_initialExponents D huL)
  let extG (d : ℕ) : Finset (Monomial 8) := (extList c0 d0 d).toFinset.image listToMon8
  let stdG (d : ℕ) : Finset (Monomial 8) := baseGSet d ∪ extG d
  have hdisj_be (d : ℕ) : Disjoint (baseGSet d) (extG d) := disjoint_left.mpr fun u h1 h2 => by
    obtain ⟨l1, hl1, rfl⟩ := mem_image.mp h1; obtain ⟨l2, hl2, heq⟩ := mem_image.mp h2
    have h1c := List.mem_filter.mp (List.mem_toFinset.mp hl1)
    have h2c := List.mem_filter.mp (List.mem_toFinset.mp hl2)
    have heq' : l1 = l2 := listToMon8_injOn d (List.mem_toFinset.mpr h1c.1) (List.mem_toFinset.mpr h2c.1) heq.symm
    subst heq'; simp [h1c.2] at h2c
  have hbase_card4 : (baseGSet 4).card = 25 := by
    have hinj4 : Set.InjOn listToMon8 (baseList 4).toFinset :=
      (listToMon8_injOn 4).mono fun l hl => List.mem_toFinset.mpr (List.mem_of_mem_filter (List.mem_toFinset.mp hl))
    have hnd4 : (baseList 4).Nodup := (nodup_compList 8 4).filter _
    rw [baseGSet, card_image_of_injOn hinj4, List.toFinset_card_of_nodup hnd4, base_counts_cert.1]
  have hbase_card5 : (baseGSet 5).card = 46 := by
    have hinj5 : Set.InjOn listToMon8 (baseList 5).toFinset :=
      (listToMon8_injOn 5).mono fun l hl => List.mem_toFinset.mpr (List.mem_of_mem_filter (List.mem_toFinset.mp hl))
    have hnd5 : (baseList 5).Nodup := (nodup_compList 8 5).filter _
    rw [baseGSet, card_image_of_injOn hinj5, List.toFinset_card_of_nodup hnd5, base_counts_cert.2.1]
  have hsurv_sub (d : ℕ) : (QModule.survivors (fullLayer 8 d) L').filter (fun u => ∃ i, 2 ≤ u i) ⊆ stdG d := fun u hu => by
    simp only [mem_filter, QModule.survivors, mem_fullLayer] at hu
    have hl_mem : mon8ToList u ∈ compList 8 d := (mem_compList_iff 8 d _).mpr
      ⟨by simp [mon8ToList], by rw [← listToMon8_degree (by simp [mon8ToList]), listToMon8_mon8ToList]; exact hu.1.1⟩
    have hstd_arc : isStdList (isArcB c0 d0) (mon8ToList u) = true := (isStdList_iff _ _).mpr
      ⟨by simpa [listToMon8_mon8ToList] using hu.2,
       fun i j hle => (hG_iff i j).mp fun hrc => hu.1.2 (hL'_up hrc (by simpa [listToMon8_mon8ToList] using hle))⟩
    by_cases hb : isStdList isBaseArcB (mon8ToList u) = true
    · exact mem_union_left _ (mem_image.mpr ⟨mon8ToList u, List.mem_toFinset.mpr (List.mem_filter.mpr ⟨hl_mem, hb⟩), listToMon8_mon8ToList u⟩)
    · exact mem_union_right _ (mem_image.mpr ⟨mon8ToList u, List.mem_toFinset.mpr (List.mem_filter.mpr ⟨hl_mem, by simp [hstd_arc, hb]⟩), listToMon8_mon8ToList u⟩)
  have hsurv_eq (d : ℕ) :
      ((QModule.survivors (fullLayer 8 d) L').filter (fun u => ∃ i, 2 ≤ u i)).card + ((stdG d).filter (· ∈ L')).card = (stdG d).card := by
    have hpart : (stdG d).filter (· ∉ L') = (QModule.survivors (fullLayer 8 d) L').filter (fun u => ∃ i, 2 ≤ u i) := by
      ext u; constructor
      · intro hu; obtain ⟨hstd, hnot⟩ := mem_filter.mp hu
        have hfl : u ∈ fullLayer 8 d ∧ ∃ i, 2 ≤ u i := by
          rcases mem_union.mp hstd with h | h <;>
          · obtain ⟨l, hl, rfl⟩ := mem_image.mp h
            have hf := List.mem_filter.mp (List.mem_toFinset.mp hl)
            have hc := (mem_compList_iff 8 d l).mp hf.1
            refine ⟨mem_fullLayer.mpr (by rw [listToMon8_degree hc.1, hc.2]), ?_⟩
            first | exact ((isStdList_iff _ l).mp hf.2).1 | exact ((isStdList_iff _ l).mp (Bool.and_eq_true _ _ |>.mp hf.2).1).1
        exact mem_filter.mpr ⟨mem_filter.mpr ⟨hfl.1, hnot⟩, hfl.2⟩
      · intro hu; exact mem_filter.mpr ⟨hsurv_sub d hu, (mem_filter.mp (mem_filter.mp hu).1).2⟩
    rw [← hpart, add_comm]; exact card_filter_add_card_filter_not _
  let A4 := ((univ : Finset (Fin 5)).powersetCard 2).filter fun P => mkCoreSet 2 0 P ∈ L'
  let B4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 2 1 i ∈ L'
  let C4 := (univ : Finset (Fin 5)).filter fun i => mkCoreSingle 3 0 i ∈ L'
  have hdelBase4_eq : ((baseGSet 4).filter (· ∈ L')).card = A4.card + B4.card + C4.card :=
    nonfull_base4_del_eq L' hno_bin4
  have hdelBase5_ge : sh2_5 A4.card + max A4.card (sh1_5 B4.card) + max A4.card (sh1_5 C4.card) +
      max B4.card C4.card + C4.card ≤ ((baseGSet 5).filter (· ∈ L')).card :=
    nonfull_base5_del_ge L' hL'_up
  obtain ⟨hext4_le2, hext5_bound⟩ := rep11_ext_bound c0 d0 hrep L' hL'_up
  change (extG 4).card ≤ 2 at hext4_le2
  change (extG 5).card - ((extG 5).filter (· ∈ L')).card ≤
    ((extG 4).card - ((extG 4).filter (· ∈ L')).card) +
      (if (extG 4).card = 2 ∧ ((extG 4).filter (· ∈ L')).card = 0 then 1 else 0) at hext5_bound
  have hdel4_split : ((stdG 4).filter (· ∈ L')).card = ((baseGSet 4).filter (· ∈ L')).card + ((extG 4).filter (· ∈ L')).card := by
    rw [filter_union, card_union_of_disjoint ((hdisj_be 4).mono (filter_subset _ _) (filter_subset _ _))]
  have hdel5_split : ((stdG 5).filter (· ∈ L')).card = ((baseGSet 5).filter (· ∈ L')).card + ((extG 5).filter (· ∈ L')).card := by
    rw [filter_union, card_union_of_disjoint ((hdisj_be 5).mono (filter_subset _ _) (filter_subset _ _))]
  have hstd4_c : (stdG 4).card = 25 + (extG 4).card := by rw [card_union_of_disjoint (hdisj_be 4), hbase_card4]
  have hstd5_c : (stdG 5).card = 46 + (extG 5).card := by rw [card_union_of_disjoint (hdisj_be 5), hbase_card5]
  have hM4_eq := hsurv_eq 4; rw [hsurv_card 4, hstd4_c, hdel4_split, hdelBase4_eq] at hM4_eq
  have hM5_eq := hsurv_eq 5; rw [hsurv_card 5, hstd5_c, hdel5_split] at hM5_eq
  obtain ⟨_, h4bal, h5bal, _, _, _⟩ := extracted_rank66_full_balance D
  have hM4_ge := (extracted_rank66_unconditional_ranges D).1
  obtain ⟨hsum4, hp0, hp1, hd⟩ := four_layer_dim_sum (saturated_map_sfProj8_le_E4 D)
  have hL48 := w47_w48_four_layer_bound (saturated_map_sfProj8_le_E4 D)
    ((D.fullI 5).map (sfProj8 5)) (saturated_map_sfProj8_mul D)
  change _ = SexticEightW47FourLayerAlgebraic.idealDimension8 D 4 at hsum4
  rw [← idealDimension8_eq_sfProj8_finrank D 4] at hsum4
  change _ ≤ SexticEightW47FourLayerAlgebraic.idealDimension8 D 5 at hL48
  rw [← idealDimension8_eq_sfProj8_finrank D 5] at hL48
  have hA4_le : A4.card ≤ 10 := (card_le_card (filter_subset _ _)).trans (by simp [card_powersetCard]; decide)
  have hB4_le : B4.card ≤ 5 := (card_le_card (filter_subset _ _)).trans (by simp)
  have hC4_le : C4.card ≤ 5 := (card_le_card (filter_subset _ _)).trans (by simp)
  have he4_le : ((extG 4).filter (· ∈ L')).card ≤ (extG 4).card := card_le_card (filter_subset _ _)
  have he5_le : ((extG 5).filter (· ∈ L')).card ≤ (extG 5).card := card_le_card (filter_subset _ _)
  have hLmin := minLb5_le_L_w48
    ⟨Module.finrank ℂ (layerPi0 ((D.fullI 4).map (sfProj8 4))), by omega⟩
    ⟨Module.finrank ℂ (layerPi1 ((D.fullI 4).map (sfProj8 4))), by omega⟩
    ⟨Module.finrank ℂ (layerBeta ((D.fullI 4).map (sfProj8 4))), by omega⟩
  have hkill := nonfull_line_kill_cert
    ⟨(extG 4).card, by omega⟩ ⟨((extG 4).filter (· ∈ L')).card, by omega⟩
    ⟨A4.card, by omega⟩ ⟨B4.card, by omega⟩ ⟨C4.card, by omega⟩ he4_le (by dsimp only; omega)
  dsimp only at hLmin hkill
  have hb4_eq : Module.finrank ℂ (layerPi0 ((D.fullI 4).map (sfProj8 4))) +
      Module.finrank ℂ (layerPi1 ((D.fullI 4).map (sfProj8 4))) +
      Module.finrank ℂ (layerBeta ((D.fullI 4).map (sfProj8 4))) =
      29 + (extG 4).card - (A4.card + B4.card + C4.card + ((extG 4).filter (· ∈ L')).card) := by omega
  rw [hb4_eq] at hLmin
  omega

/-- **Unconditional Full-Row Forcing**: Every `D : SaturatedTheoremKData 8 66` has `8 ∈ rowProfile`. -/
private theorem extracted_rank66_full_row_unconditional (D : SaturatedTheoremKData 8 66) :
    8 ∈ rowProfile (initialQExponents D) := by
  by_contra hnot
  have hfive := extracted_rank66_five_profiles D
  have h7 : 7 ∈ rowProfile (initialQExponents D) := by
    simp only [w43FiveProfiles, List.mem_cons, List.not_mem_nil, or_false] at hfive
    rcases hfive with h | h | h | h | h
    · exfalso; exact hnot (by rw [h]; decide)
    · exfalso; exact hnot (by rw [h]; decide)
    · rw [h]; decide
    · rw [h]; decide
    · rw [h]; decide
  obtain ⟨o, _, ho⟩ := List.mem_map.mp h7
  have h3 : (extras8 (cubicGraph8 D) o).card = 3 := by
    have he : (cubicGraph8 D).filter (fun e => e.1 = o) = (rowSet (initialQExponents D) o).image fun j => (o, j) := by
      ext e; simp only [cubicGraph8, mem_filter, mem_univ, true_and, mem_image]
      exact ⟨fun ⟨h1, h2⟩ => ⟨e.2, h2 ▸ h1, Prod.ext h2.symm rfl⟩, fun ⟨j, hj, heq⟩ => heq ▸ ⟨hj, rfl⟩⟩
    have hc := card_filter_add_card_filter_not (s := cubicGraph8 D) (fun e : Arc8 => e.1 = o)
    rw [he, card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h), cubicGraph8_card D] at hc
    change rowSize (initialQExponents D) o + (extras8 (cubicGraph8 D) o).card = 10 at hc; omega
  by_cases hline : ∃ a b, HasLine8 (cubicGraph8 D) a b
  · obtain ⟨a, b, hl⟩ := hline
    have hmeet : a = o ∨ b = o := by
      by_contra! hn
      have hc := card_le_card (show ({(a, a), (a, b), (b, a), (b, b)} : Finset Arc8) ⊆ extras8 (cubicGraph8 D) o by
        intro e he; simp only [mem_insert, mem_singleton] at he
        rcases he with rfl | rfl | rfl | rfl <;>
          exact mem_filter.mpr ⟨by first | exact hl.2.1 | exact hl.2.2.1 | exact hl.2.2.2.1 | exact hl.2.2.2.2,
            by first | exact hn.1 | exact hn.2⟩)
      have hf : ({(a, a), (a, b), (b, a), (b, b)} : Finset Arc8).card = 4 := by simp [hl.1, Ne.symm hl.1]
      omega
    obtain ⟨b', hlb'⟩ : ∃ b', HasLine8 (cubicGraph8 D) o b' := by
      rcases hmeet with rfl | rfl
      · exact ⟨b, hl⟩
      · exact ⟨a, hl.1.symm, hl.2.2.2.2, hl.2.2.2.1, hl.2.2.1, hl.2.1⟩
    obtain ⟨m, hm⟩ : ∃ m : Fin 8, (o, m) ∉ cubicGraph8 D := by
      by_contra! hall
      have h8 : rowSize (initialQExponents D) o = 8 := by
        have hset : rowSet (initialQExponents D) o = univ :=
          eq_univ_iff_forall.mpr fun j => by simpa [cubicGraph8] using hall j
        simp [rowSize, hset]
      omega
    exact exclusion_of_line8_row7 D o b' m ho hm hlb' h3
  · push Not at hline
    exact exclusion_of_no_line8_extras_le_three D o (by omega) hline

/-! ### Section 3: Weight-Separated Chart Reduction & Unconditional `M₄ = 32` via W46+W47+W48 -/

private theorem mem_Q_monoms_iff {d : ℕ} {α : OrderedExp 8 d} :
    α ∈ Q_monoms 8 d ↔ ¬ isSquarefreeExp α := by
  simp [Q_monoms]

private theorem inQ_of_mem_Q_monoms (d : ℕ) {α : OrderedExp 8 d} (h : α ∈ Q_monoms 8 d) :
    ∃ i : Fin 8, 2 ≤ exponentVector α i :=
  (exponentVector_inQ α).mpr (mem_Q_monoms_iff.mp h)

private theorem mem_Q_monoms_of_inQ (d : ℕ) {α : OrderedExp 8 d} (h : ∃ i : Fin 8, 2 ≤ exponentVector α i) :
    α ∈ Q_monoms 8 d :=
  mem_Q_monoms_iff.mpr ((exponentVector_inQ α).mp h)

private noncomputable def stdNOrdered (d : ℕ) : Finset (OrderedExp 8 d) := by
  classical exact (Q_monoms 8 d).filter fun α => standard (exponentVector α)

private theorem mem_stdNOrdered {d : ℕ} {α : OrderedExp 8 d} :
    α ∈ stdNOrdered d ↔ α ∈ Q_monoms 8 d ∧ standard (exponentVector α) := by
  classical exact mem_filter

private theorem stdNOrdered_Q (d : ℕ) {α : OrderedExp 8 d} (h : α ∈ stdNOrdered d) :
    α ∈ Q_monoms 8 d := (mem_stdNOrdered.mp h).1

private theorem stdNOrdered_std (d : ℕ) {α : OrderedExp 8 d} (h : α ∈ stdNOrdered d) :
    standard (exponentVector α) := (mem_stdNOrdered.mp h).2

private theorem mem_stdNOrdered_of (d : ℕ) {α : OrderedExp 8 d}
    (hQ : α ∈ Q_monoms 8 d) (hstd : standard (exponentVector α)) :
    α ∈ stdNOrdered d := mem_stdNOrdered.mpr ⟨hQ, hstd⟩

private theorem mem_N_iff {d : ℕ} {a : Exponent} :
    a ∈ N d ↔ (∑ i : Fin 8, a i = d) ∧ standard a ∧ nonsquarefree a := by
  unfold N degreeMonomials
  erw [Finset.mem_filter, Finset.Nat.mem_antidiagonalTuple]

private theorem mem_nonstandardMonomials_iff {d : ℕ} {a : Exponent} :
    a ∈ nonstandardMonomials d ↔ (∑ i : Fin 8, a i = d) ∧ ¬ standard a := by
  unfold nonstandardMonomials degreeMonomials
  erw [Finset.mem_filter, Finset.Nat.mem_antidiagonalTuple]

private theorem stdNOrdered_card (d : ℕ) : (stdNOrdered d).card = (N d).card := by
  classical
  refine card_bij (fun α _ => (exponentVector α : Exponent)) ?_ (fun _ _ _ _ h => exponentVector_injective h) ?_
  · intro α hα
    exact mem_N_iff.mpr ⟨exponentVector_degree α, stdNOrdered_std d hα, inQ_of_mem_Q_monoms d (stdNOrdered_Q d hα)⟩
  · intro a ha; obtain ⟨hsum, hstd, hns⟩ := mem_N_iff.mp ha
    let α : OrderedExp 8 d := ⟨fun i => ⟨a i, by
      have := single_le_sum (f := a) (fun _ _ => Nat.zero_le _) (mem_univ i); omega⟩, hsum⟩
    exact ⟨α, mem_stdNOrdered_of d (mem_Q_monoms_of_inQ d hns) hstd, rfl⟩

private theorem weight8_eq_weight (u : Monomial 8) : weight8 u = SexticEightCubicRigidity.weight u := rfl

private theorem weight8_add (u v : Monomial 8) : weight8 (fun i => u i + v i) = weight8 u + weight8 v := by
  unfold weight8; simp only [sum_add_distrib]; ring

private theorem weight8_std3_le_6 {α : OrderedExp 8 3} (hα : α ∈ stdNOrdered 3) :
    weight8 (exponentVector α) ≤ 6 := by
  rw [weight8_eq_weight]
  have hmem : (exponentVector α : Exponent) ∈ N 3 :=
    mem_N_iff.mpr ⟨exponentVector_degree α, stdNOrdered_std 3 hα, inQ_of_mem_Q_monoms 3 (stdNOrdered_Q 3 hα)⟩
  exact (le_sup (f := SexticEightCubicRigidity.weight) hmem).trans_eq w49_weight_separates_cubics.1

private theorem weight8_nonstd3_ge_8 {α : OrderedExp 8 3} (hnot : ¬ standard (exponentVector α)) :
    8 ≤ weight8 (exponentVector α) := by
  rw [weight8_eq_weight]
  have hmem : (exponentVector α : Exponent) ∈ nonstandardMonomials 3 :=
    mem_nonstandardMonomials_iff.mpr ⟨exponentVector_degree α, hnot⟩
  have hmin := min_le (mem_image_of_mem SexticEightCubicRigidity.weight hmem)
  rw [w49_weight_separates_cubics.2.1] at hmin
  exact WithTop.coe_le_coe.mp hmin

private theorem weight8_std4_le_10 {α : OrderedExp 8 4} (hα : α ∈ stdNOrdered 4) :
    weight8 (exponentVector α) ≤ 10 := by
  rw [weight8_eq_weight]
  have hmem : (exponentVector α : Exponent) ∈ N 4 :=
    mem_N_iff.mpr ⟨exponentVector_degree α, stdNOrdered_std 4 hα, inQ_of_mem_Q_monoms 4 (stdNOrdered_Q 4 hα)⟩
  exact (le_sup (f := SexticEightCubicRigidity.weight) hmem).trans_eq w49_higher_weight_extrema.1

private theorem weight8_std5_le_14 {α : OrderedExp 8 5} (hα : α ∈ stdNOrdered 5) :
    weight8 (exponentVector α) ≤ 14 := by
  rw [weight8_eq_weight]
  have hmem : (exponentVector α : Exponent) ∈ N 5 :=
    mem_N_iff.mpr ⟨exponentVector_degree α, stdNOrdered_std 5 hα, inQ_of_mem_Q_monoms 5 (stdNOrdered_Q 5 hα)⟩
  exact (le_sup (f := SexticEightCubicRigidity.weight) hmem).trans_eq w49_higher_weight_extrema.2.2.1

private theorem exists_nonstd_cubic_factor {d : ℕ} (hd : 3 ≤ d) {α : OrderedExp 8 d}
    (hnot : ¬ standard (exponentVector α)) :
    ∃ (γ : OrderedExp 8 3) (m : OrderedExp 8 (d - 3)),
      γ ∈ Q_monoms 8 3 ∧ ¬ standard (exponentVector γ) ∧
      addExpTo (Nat.add_sub_of_le hd) m γ = α := by
  classical
  unfold standard at hnot; push Not at hnot
  obtain ⟨i, j, hij, hle⟩ : ∃ i j : Fin 8, (2 ≤ i.val ∨ (i = 1 ∧ 2 ≤ j.val)) ∧ rowCubic i j ≤ exponentVector α := by
    by_cases hz : ∃ k : Fin 6, 2 ≤ exponentVector α (zIndex k)
    · obtain ⟨k, hk⟩ := hz
      obtain ⟨j, hj⟩ := exists_arc_divisor (exponentVector α) (by rw [exponentVector_degree]; omega) (zIndex k) hk
      exact ⟨zIndex k, j, Or.inl (by simp [zIndex]), hj⟩
    · push Not at hz; obtain ⟨h1, k, hk⟩ := hnot fun k => by have := hz k; omega
      refine ⟨1, zIndex k, Or.inr ⟨rfl, by simp [zIndex]⟩, fun t => ?_⟩
      by_cases ht1 : t = 1; · subst ht1; simp [rowCubic, (zIndex_ne_one k).symm]; omega
      · by_cases htz : t = zIndex k; · subst htz; simp [rowCubic, zIndex_ne_one k]; omega
        · simp [rowCubic, ht1, htz]
  let γ : OrderedExp 8 3 :=
    ⟨fun t => ⟨rowCubic i j t, by dsimp [rowCubic]; split_ifs <;> omega⟩, rowCubic_degree i j⟩
  have hm_sum : ∑ t : Fin 8, (exponentVector α t - rowCubic i j t) = d - 3 := by
    have hadd := sum_congr rfl fun t (_ : t ∈ univ) => Nat.sub_add_cancel (hle t)
    rw [sum_add_distrib] at hadd; change _ + degree (rowCubic i j) = degree (exponentVector α) at hadd
    rw [rowCubic_degree, exponentVector_degree] at hadd; omega
  let m : OrderedExp 8 (d - 3) :=
    ⟨fun t => ⟨exponentVector α t - rowCubic i j t, by
      have := single_le_sum (f := fun x => exponentVector α x - rowCubic i j x) (fun _ _ => Nat.zero_le _) (mem_univ t)
      omega⟩, hm_sum⟩
  refine ⟨γ, m, by simp [Q_monoms, ← exponentVector_inQ γ]; exact ⟨i, by simp [exponentVector, γ, rowCubic]⟩, ?_, ?_⟩
  · intro hstd; rcases hij with hi2 | ⟨rfl, hj2⟩
    · have := hstd.1 ⟨i.val - 2, by omega⟩
      have hzi : zIndex ⟨i.val - 2, by omega⟩ = i := Fin.ext (by simp [zIndex]; omega)
      rw [hzi] at this; simp [exponentVector, γ, rowCubic] at this; omega
    · have := hstd.2 (by simp [exponentVector, γ, rowCubic]) ⟨j.val - 2, by omega⟩
      have hzj : zIndex ⟨j.val - 2, by omega⟩ = j := Fin.ext (by simp [zIndex]; omega)
      rw [hzj] at this; simp [exponentVector, γ, rowCubic, show j ≠ 1 by omega] at this
  · apply exponentVector_injective; funext t
    change rowCubic i j t + (exponentVector α t - rowCubic i j t) = exponentVector α t
    have ht : rowCubic i j t ≤ exponentVector α t := hle t; omega

/-- **Gap-2 Weight Reduction Lemma**: every nonstandard `Q`-monomial `α` of degree `d ≥ 3`
reduces modulo `D'.fullI d ⊓ Q 8 d` into `coordinateSpace (stdNOrdered d)` dropping weight by ≥ 2. -/
private theorem weight_gap2_reduction (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    {d : ℕ} (hd : 3 ≤ d) :
    ∀ w : ℕ, ∀ α : OrderedExp 8 d, ¬ isSquarefreeExp α → ¬ standard (exponentVector α) →
      weight8 (exponentVector α) ≤ w →
      ∃ r : HomogPoly (K := ℂ) 8 d,
        r ∈ coordinateSpace (K := ℂ) (stdNOrdered d) ∧
        Pi.single α (1 : ℂ) - r ∈ D'.fullI d ⊓ Q (K := ℂ) 8 d ∧
        ∀ β, r β ≠ 0 → weight8 (exponentVector β) + 2 ≤ weight8 (exponentVector α) := by
  intro w; induction w using Nat.strong_induction_on with
  | ind w ih =>
    intro α hαQ hnot hw
    obtain ⟨γ, m, hγQ, hγnot, hadd⟩ := exists_nonstd_cubic_factor hd hnot
    have hγmem : (Pi.single γ (1 : ℂ) : HomogPoly (K := ℂ) 8 3) ∈ Q (K := ℂ) 8 3 := fun β hβ =>
      Pi.single_eq_of_ne (fun h => by subst h; exact hβ hγQ) 1
    rw [← hsplit3, Submodule.mem_sup] at hγmem
    obtain ⟨p3, hp3, t3, ht3, hpt⟩ := hγmem
    let f : HomogPoly (K := ℂ) 8 d := mulMonomialTo (Nat.add_sub_of_le hd) m p3
    let g : HomogPoly (K := ℂ) 8 d := mulMonomialTo (Nat.add_sub_of_le hd) m t3
    have hfI : f ∈ D'.fullI d := mulMonomialTo_mem_of_isGradedIdeal
      (I := fun k : Fin (d + 1) => D'.fullI k.val) (fun k _ i p hp => D'.fullGraded k.val i p hp)
      (Nat.add_sub_of_le hd) le_rfl m hp3
    have hfQ : f ∈ Q (K := ℂ) 8 d := mulMonomialTo_mem_of_isGradedIdeal
      (I := fun k : Fin (d + 1) => Q (K := ℂ) 8 k.val) (fun k _ i p hp => Q_mulCoordinate i p hp)
      (Nat.add_sub_of_le hd) le_rfl m (extracted_cubic_le_Q_eight D' hp3)
    have hfg : f + g = Pi.single α (1 : ℂ) := by
      rw [← map_add, hpt]; funext β
      simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
      rw [sum_eq_single γ (fun δ _ hne => by simp [Pi.single_eq_of_ne hne]) (by simp),
        Pi.single_eq_same, hadd, Pi.single_apply]; simp [eq_comm]
    have hgQ : g ∈ Q (K := ℂ) 8 d := by
      have hαp : (Pi.single α (1 : ℂ) : HomogPoly (K := ℂ) 8 d) ∈ Q (K := ℂ) 8 d := fun β hβ =>
        Pi.single_eq_of_ne (fun h => by subst h; exact hβ (mem_Q_monoms_iff.mpr hαQ)) 1
      have : g = Pi.single α (1 : ℂ) - f := by rw [← hfg, add_sub_cancel_left]
      rw [this]; exact (Q (K := ℂ) 8 d).sub_mem hαp hfQ
    have hg_wt : ∀ β, g β ≠ 0 → weight8 (exponentVector β) + 2 ≤ weight8 (exponentVector α) := fun β hβ => by
      simp only [g, mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk] at hβ
      obtain ⟨δ, _, hδ⟩ : ∃ δ ∈ (univ : Finset (OrderedExp 8 3)),
          (if addExpTo (Nat.add_sub_of_le hd) m δ = β then t3 δ else 0) ≠ 0 := by
        by_contra! h; exact hβ (sum_eq_zero h)
      split_ifs at hδ with hdb
      · have hδstd : δ ∈ stdNOrdered 3 := by by_contra hn; exact hδ (ht3 δ hn)
        have hβw : weight8 (exponentVector β) = weight8 (exponentVector δ) + weight8 (exponentVector m) := by
          rw [← hdb]; exact weight8_add (exponentVector δ) (exponentVector m)
        have hαw : weight8 (exponentVector α) = weight8 (exponentVector γ) + weight8 (exponentVector m) := by
          rw [← hadd]; exact weight8_add (exponentVector γ) (exponentVector m)
        have := weight8_std3_le_6 hδstd; have := weight8_nonstd3_ge_8 hγnot; omega
      · exact (hδ rfl).elim
    have hterm : ∀ β : OrderedExp 8 d,
        ∃ rβ : HomogPoly (K := ℂ) 8 d,
          g β ≠ 0 →
            rβ ∈ coordinateSpace (K := ℂ) (stdNOrdered d) ∧
            Pi.single β (1 : ℂ) - rβ ∈ D'.fullI d ⊓ Q (K := ℂ) 8 d ∧
            ∀ δ, rβ δ ≠ 0 → weight8 (exponentVector δ) + 2 ≤ weight8 (exponentVector α) := fun β => by
      by_cases hβ : g β = 0
      · exact ⟨0, fun h => (h hβ).elim⟩
      · have hβQ : β ∈ Q_monoms 8 d := by by_contra hn; exact hβ (hgQ β hn)
        by_cases hβstd : standard (exponentVector β)
        · refine ⟨Pi.single β (1 : ℂ), fun _ => ⟨fun δ hδ => Pi.single_eq_of_ne (fun h => by subst h; exact hδ (mem_stdNOrdered.mpr ⟨hβQ, hβstd⟩)) 1,
            by simp, fun δ hδ => ?_⟩⟩
          have hδβ : δ = β := by by_contra hne; exact hδ (Pi.single_eq_of_ne hne 1)
          exact hδβ ▸ hg_wt β hβ
        · obtain ⟨rβ, hr1, hr2, hr3⟩ := ih _ (by have := hg_wt β hβ; omega) β (mem_Q_monoms_iff.mp hβQ) hβstd le_rfl
          exact ⟨rβ, fun _ => ⟨hr1, hr2, fun δ hδ => by have := hr3 δ hδ; have := hg_wt β hβ; omega⟩⟩
    choose rβ hrβ using hterm
    let S : Finset (OrderedExp 8 d) := univ.filter fun β => g β ≠ 0
    let r : HomogPoly (K := ℂ) 8 d := ∑ β ∈ S, g β • rβ β
    refine ⟨r, Submodule.sum_mem _ fun β hβ => (coordinateSpace (stdNOrdered d)).smul_mem _ (hrβ β (mem_filter.mp hβ).2).1, ?_, ?_⟩
    · have hge : g = ∑ β ∈ S, g β • (Pi.single β (1 : ℂ) : HomogPoly (K := ℂ) 8 d) := by
        funext δ; simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
        by_cases hδ : g δ = 0
        · rw [hδ]; symm; exact sum_eq_zero fun β hβ => by simp [show δ ≠ β from fun h => (mem_filter.mp hβ).2 (h ▸ hδ)]
        · rw [sum_eq_single δ (fun β _ hne => by simp [hne.symm]) (fun h => (h (mem_filter.mpr ⟨mem_univ _, hδ⟩)).elim)]; simp
      have hdiff : Pi.single α (1 : ℂ) - r = f + ∑ β ∈ S, g β • (Pi.single β (1 : ℂ) - rβ β) := by
        funext δ
        have hfgδ := congrFun hfg δ
        have hgeδ := congrFun hge δ
        simp only [r, Pi.sub_apply, Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
          mul_sub, sum_sub_distrib] at hfgδ hgeδ ⊢
        linear_combination -hfgδ + hgeδ
      rw [hdiff]
      exact (D'.fullI d ⊓ Q (K := ℂ) 8 d).add_mem ⟨hfI, hfQ⟩
        (Submodule.sum_mem _ fun β hβ => (D'.fullI d ⊓ Q (K := ℂ) 8 d).smul_mem _ (hrβ β (mem_filter.mp hβ).2).2.1)
    · intro δ hδ; simp only [r, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hδ
      obtain ⟨β, hβS, hβ⟩ : ∃ β ∈ S, g β * rβ β δ ≠ 0 := by by_contra! h; exact hδ (sum_eq_zero h)
      exact (hrβ β (mem_filter.mp hβS).2).2.2 δ (right_ne_zero_of_mul hβ)

private theorem sup_stdNOrdered_eq_Q (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    {d : ℕ} (hd : 3 ≤ d) :
    (D'.fullI d ⊓ Q (K := ℂ) 8 d) ⊔ coordinateSpace (K := ℂ) (stdNOrdered d) = Q (K := ℂ) 8 d := by
  classical
  apply le_antisymm (sup_le inf_le_right fun _ hv α hα => hv α fun hm => hα (mem_stdNOrdered.mp hm).1)
  intro v hv
  have hveq : v = ∑ α ∈ Q_monoms 8 d, v α • (Pi.single α (1 : ℂ) : HomogPoly (K := ℂ) 8 d) := by
    funext β; simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
    by_cases hβ : β ∈ Q_monoms 8 d
    · rw [sum_eq_single β (fun α _ hne => by simp [hne.symm]) (fun h => (h hβ).elim)]; simp
    · rw [hv β hβ]; symm; exact sum_eq_zero fun α hα => by simp [show β ≠ α from fun h => hβ (h ▸ hα)]
  rw [hveq]; refine Submodule.sum_mem _ fun α hα => Submodule.smul_mem _ _ ?_
  by_cases hstd : standard (exponentVector α)
  · exact Submodule.mem_sup_right fun β hβ => Pi.single_eq_of_ne (fun h => by subst h; exact hβ (mem_stdNOrdered.mpr ⟨hα, hstd⟩)) 1
  · obtain ⟨r, hr1, hr2, _⟩ := weight_gap2_reduction D' hsplit3 hd _ α (mem_Q_monoms_iff.mp hα) hstd le_rfl
    have hadd : Pi.single α (1 : ℂ) = (Pi.single α (1 : ℂ) - r) + r := by abel
    rw [hadd]; exact Submodule.add_mem _ (Submodule.mem_sup_left hr2) (Submodule.mem_sup_right hr1)

private theorem finrank_inf_stdNOrdered (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    {d : ℕ} (hd : 3 ≤ d) :
    Module.finrank ℂ ((D'.fullI d ⊓ Q (K := ℂ) 8 d) ⊓ coordinateSpace (K := ℂ) (stdNOrdered d) :
        Submodule ℂ (HomogPoly (K := ℂ) 8 d)) + moduleDimension8 D' d = (N d).card := by
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq
    (D'.fullI d ⊓ Q (K := ℂ) 8 d) (coordinateSpace (K := ℂ) (stdNOrdered d))
  rw [sup_stdNOrdered_eq_Q D' hsplit3 hd] at hsup
  have hstd : Module.finrank ℂ (coordinateSpace (K := ℂ) (stdNOrdered d)) = (N d).card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace, stdNOrdered_card]
  rw [hstd] at hsup
  have hquot := ((D'.fullI d).comap (Q (K := ℂ) 8 d).subtype).finrank_quotient_add_finrank
  have hcom : Module.finrank ℂ ((D'.fullI d).comap (Q (K := ℂ) 8 d).subtype) =
      Module.finrank ℂ (D'.fullI d ⊓ Q (K := ℂ) 8 d : Submodule ℂ (HomogPoly (K := ℂ) 8 d)) := by
    have he : (D'.fullI d).comap (Q (K := ℂ) 8 d).subtype =
        (D'.fullI d ⊓ Q (K := ℂ) 8 d).comap (Q (K := ℂ) 8 d).subtype := by
      ext p; exact (and_iff_left p.property).symm
    rw [he]; exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
  rw [hcom] at hquot; change moduleDimension8 D' d + _ = _ at hquot; omega

private def deltaFull (t : ℕ) : ℕ := [0, 2, 3, 3, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6].getD t 6
private def shadow1 (k : ℕ) : ℕ := k * 6 - k * (k + 1) / 2

private theorem deltaFull_le_of_le_choose_two :
    ∀ t : Fin 16, ∀ m : Fin 7, t.val ≤ m.val.choose 2 → deltaFull t.val ≤ m.val := by
  decide +kernel

private theorem deltaFull_le_finrank_shadowD4 (H : Submodule ℂ (SqFree6 ℂ 4)) :
    deltaFull (Module.finrank ℂ H) ≤ Module.finrank ℂ (shadowD H) := by
  have ht : Module.finrank ℂ H ≤ 15 := (Submodule.finrank_le H).trans_eq (by rw [finrank_SqFree6]; decide)
  have hm : Module.finrank ℂ (shadowD H) ≤ 6 := (Submodule.finrank_le _).trans_eq (by rw [finrank_SqFree6]; decide)
  have h1 := card_le_choose_two_sqShadow_deg4 (leadSet6 H); rw [leadSet6_card] at h1
  have h2 : (sqShadow (leadMasks6 H)).card ≤ Module.finrank ℂ (shadowD H) := by
    rw [← leadMasks6_card (shadowD H)]
    exact card_le_card (sqShadow_leadMasks6_subset_shadowV6 H)
  exact deltaFull_le_of_le_choose_two ⟨Module.finrank ℂ H, by omega⟩ ⟨Module.finrank ℂ (shadowD H), by omega⟩
    (h1.trans (Nat.choose_le_choose 2 h2))

private theorem shadow1_pairs_cert :
    ∀ S : Finset (Fin 6),
      shadow1 S.card ≤ ((univ : Finset (Fin 6)).powersetCard 2 |>.filter fun P => ∃ i ∈ S, i ∈ P).card := by
  decide +kernel

private theorem shadow1_le_finrank_shadowD1 (H : Submodule ℂ (SqFree6 ℂ 1)) :
    shadow1 (Module.finrank ℂ H) ≤ Module.finrank ℂ (shadowD H) := by
  classical
  let S : Finset (Fin 6) := univ.filter fun i =>
    ∃ f ∈ H, f ⟨{i}, by simp⟩ ≠ 0 ∧ ∀ j : Fin 6, i < j → f ⟨{j}, by simp⟩ = 0
  have hScard : S.card = Module.finrank ℂ H := by
    let e : Fin 6 ≃ Mon6 1 :=
      { toFun := fun i => ⟨{i}, by simp⟩
        invFun := fun M => (card_eq_one.mp M.2).choose
        left_inv := fun i => by
          have hs := (card_eq_one.mp (show ({i} : Finset (Fin 6)).card = 1 by simp)).choose_spec
          have : i ∈ ({(card_eq_one.mp (show ({i} : Finset (Fin 6)).card = 1 by simp)).choose} : Finset (Fin 6)) := hs ▸ mem_singleton_self i
          exact (mem_singleton.mp this).symm
        right_inv := fun M => Subtype.ext (card_eq_one.mp M.2).choose_spec.symm }
    let _ : LinearOrder (Mon6 1) := LinearOrder.lift' e.symm e.symm.injective
    have heq : (leadSet H).card = S.card := card_bij (fun M _ => e.symm M)
      (fun M hM => by
        obtain ⟨f, hf, hne, hmax⟩ := (mem_filter.mp hM).2
        refine mem_filter.mpr ⟨mem_univ _, f, hf,
          by rwa [show (⟨{e.symm M}, by simp⟩ : Mon6 1) = M from e.apply_symm_apply M],
          fun j hj => hmax (e j) (by change e.symm M < e.symm (e j); rwa [e.symm_apply_apply])⟩)
      (fun _ _ _ _ h => e.symm.injective h)
      (fun i hi => by
        obtain ⟨f, hf, hne, hmax⟩ := (mem_filter.mp hi).2
        exact ⟨e i, mem_filter.mpr ⟨mem_univ _, f, hf, hne, fun N hN => by
          have hlt : i < e.symm N := by change e.symm (e i) < e.symm N at hN; rwa [e.symm_apply_apply] at hN
          have := hmax (e.symm N) hlt; rwa [show (⟨{e.symm N}, by simp⟩ : Mon6 1) = N from e.apply_symm_apply N] at this⟩,
          e.symm_apply_apply i⟩)
    rw [← heq, leadSet_card_eq_finrank]
  let Pset := ((univ : Finset (Fin 6)).powersetCard 2).filter fun P => ∃ i ∈ S, i ∈ P
  have hsub : Pset.image (fun P => SexticEightW47FourLayerAlgebraic.bitmask6 P) ⊆ leadMasks6 (shadowD H) := by
    intro y hy; obtain ⟨P, hP, rfl⟩ := mem_image.mp hy
    obtain ⟨hP2, i, hiS, hiP⟩ := mem_filter.mp hP
    have hPcard : P.card = 2 := (mem_powersetCard.mp hP2).2
    obtain ⟨j, hj⟩ := card_eq_one.mp (by rw [card_erase_of_mem hiP, hPcard] : (P.erase i).card = 1)
    have hji : j ≠ i := (mem_erase.mp (hj ▸ mem_singleton_self j)).1
    have hjP : j ∈ P := (mem_erase.mp (hj ▸ mem_singleton_self j)).2
    have hPeq : P = {i, j} := by
      ext x; by_cases hxi : x = i; · subst hxi; simp [hiP]
      · simp [hxi, show x ∈ P ↔ x ∈ P.erase i from (mem_erase.trans (and_iff_right hxi)).symm, hj]
    obtain ⟨f, hfH, hfi, hfmax⟩ := (mem_filter.mp hiS).2
    refine mem_image.mpr ⟨⟨P, hPcard⟩, mem_filter.mpr ⟨mem_univ _, mulVar6 j f,
      Submodule.mem_iSup_of_mem j ⟨f, hfH, rfl⟩, ?_⟩, rfl⟩
    refine ⟨by
      simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk, hjP, ↓reduceDIte]
      have her : P.erase j = {i} := by rw [hPeq]; ext x; by_cases hx : x = i <;> simp [hx, hji.symm]
      rwa [show (⟨P.erase j, _⟩ : Mon6 1) = ⟨{i}, by simp⟩ from Subtype.ext her], fun T hT => ?_⟩
    simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
    split_ifs with hjT
    · obtain ⟨a, ha⟩ := card_eq_one.mp (by rw [card_erase_of_mem hjT, T.2] : (T.1.erase j).card = 1)
      have haj : a ≠ j := (mem_erase.mp (ha ▸ mem_singleton_self a)).1
      have hTeq : T.1 = insert j {a} := by rw [← ha, insert_erase hjT]
      have hbmP : bitmask6Nat P = 2 ^ j.val + 2 ^ i.val := by rw [hPeq, bitmask6Nat, sum_pair hji.symm, add_comm]
      have hbmT : bitmask6Nat T.1 = 2 ^ j.val + 2 ^ a.val := by
        rw [hTeq, bitmask6Nat, sum_insert (by simp [haj.symm]), sum_singleton]
      have hTlt : bitmask6Nat P < bitmask6Nat T.1 := hT
      have hia : i < a := by
        by_contra! hle
        have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show a.val ≤ i.val from hle); omega
      rw [show (⟨T.1.erase j, _⟩ : Mon6 1) = ⟨{a}, by simp⟩ from Subtype.ext ha]; exact hfmax a hia
    · rfl
  have h1 := shadow1_pairs_cert S; rw [hScard] at h1
  have h2 := card_le_card hsub
  rw [card_image_of_injective _ (fun A B h => by
    have : (∑ i ∈ A, 2 ^ i.val) = ∑ i ∈ B, 2 ^ i.val := congrArg Fin.val h
    exact (show ∀ X Y : Finset (Fin 6), (∑ i ∈ X, 2 ^ i.val) = ∑ i ∈ Y, 2 ^ i.val → X = Y by decide +kernel) A B this),
    leadMasks6_card] at h2
  exact h1.trans h2

private theorem chart82_all_lt_32_killed_cert :
    ∀ t10 : Fin 16, ∀ t8 t7 : Fin 7,
      18 ≤ 32 - (t10.val + t8.val + t7.val) →
      t10.val + t8.val + t7.val > 0 →
      58 < minP0L (36 - (t10.val + t8.val + t7.val)) + deltaFull t10.val +
        max t10.val (shadow1 t8.val) + max t10.val (shadow1 t7.val) := by
  decide +kernel

private def mkStdQ4 {k : ℕ} (a b : ℕ) (_ha : 2 ≤ a) (_hb : b ≤ 1) (habk : a + b + k = 4) (S : Mon6 k) :
    OrderedExp 8 4 :=
  let v : Fin 8 → ℕ := fun j =>
    if j.val = 0 then a else if j.val = 1 then b else
      if h : j.val - 2 < 6 then if (⟨j.val - 2, h⟩ : Fin 6) ∈ S.1 then 1 else 0 else 0
  have hv_sum : ∑ j : Fin 8, v j = 4 := by
    rw [Fin.sum_univ_eight]
    have hS : (∑ i : Fin 6, if i ∈ S.1 then 1 else 0) = k := by simp [S.2]
    rw [Fin.sum_univ_six] at hS; simp only [v, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
    norm_num at hS ⊢; omega
  ⟨fun j => ⟨v j, by have := single_le_sum (f := v) (fun _ _ => Nat.zero_le _) (mem_univ j); omega⟩, hv_sum⟩

private theorem weight8_mkStdQ4 {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1) (habk : a + b + k = 4) (S : Mon6 k) :
    weight8 (exponentVector (mkStdQ4 a b ha hb habk S)) = a + 2 * b + 4 * k := by
  have hz : (∑ i : Fin 6, exponentVector (mkStdQ4 a b ha hb habk S) (zCoord i)) = k := by
    calc _ = ∑ i : Fin 6, if i ∈ S.1 then 1 else 0 := sum_congr rfl fun i _ => by
          have h0 : (zCoord i).val ≠ 0 := by simp [zCoord]
          have h1 : (zCoord i).val ≠ 1 := by simp [zCoord]
          have hlt : (zCoord i).val - 2 < 6 := by simp [zCoord]
          change (if (zCoord i).val = 0 then a else if (zCoord i).val = 1 then b else
            if h : (zCoord i).val - 2 < 6 then if (⟨(zCoord i).val - 2, h⟩ : Fin 6) ∈ S.1 then 1 else 0 else 0) = _
          simp only [h0, h1, hlt, ite_false, ↓reduceDIte]
          rw [show (⟨(zCoord i).val - 2, hlt⟩ : Fin 6) = i from Fin.ext (by simp [zCoord])]
      _ = k := by simp [S.2]
  rw [weight8, hz]; simp [mkStdQ4, exponentVector]

private theorem weight8_mkStdQ5 {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1) (habk : a + b + k = 5) (S : Mon6 k) :
    weight8 (exponentVector (mkStdQ5 a b ha hb habk S).1) = a + 2 * b + 4 * k := by
  have hz : (∑ i : Fin 6, exponentVector (mkStdQ5 a b ha hb habk S).1 (zCoord i)) = k := by
    calc _ = ∑ i : Fin 6, if i ∈ S.1 then 1 else 0 := sum_congr rfl fun i _ => by
          have h0 : (zCoord i).val ≠ 0 := by simp [zCoord]
          have h1 : (zCoord i).val ≠ 1 := by simp [zCoord]
          have hlt : (zCoord i).val - 2 < 6 := by simp [zCoord]
          change (if (zCoord i).val = 0 then a else if (zCoord i).val = 1 then b else
            if h : (zCoord i).val - 2 < 6 then if (⟨(zCoord i).val - 2, h⟩ : Fin 6) ∈ S.1 then 1 else 0 else 0) = _
          simp only [h0, h1, hlt, ite_false, ↓reduceDIte]
          rw [show (⟨(zCoord i).val - 2, hlt⟩ : Fin 6) = i from Fin.ext (by simp [zCoord])]
      _ = k := by simp [S.2]
  rw [weight8, hz]; simp [mkStdQ5, exponentVector]

private def projQ4_10 : HomogPoly (K := ℂ) 8 4 →ₗ[ℂ] SqFree6 ℂ 2 where
  toFun f S := f (mkStdQ4 2 0 (by decide) (by decide) rfl S)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def projQ4_8 : HomogPoly (K := ℂ) 8 4 →ₗ[ℂ] SqFree6 ℂ 1 where
  toFun f S := f (mkStdQ4 2 1 (by decide) (by decide) rfl S)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def projQ4_7 : HomogPoly (K := ℂ) 8 4 →ₗ[ℂ] SqFree6 ℂ 1 where
  toFun f S := f (mkStdQ4 3 0 (by decide) (by decide) rfl S)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def toStdQ5Lin : HomogPoly (K := ℂ) 8 5 →ₗ[ℂ] (StdQ5 → ℂ) where
  toFun f u := f u.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem stdNOrdered5_equiv_StdQ5 (α : OrderedExp 8 5) :
    α ∈ stdNOrdered 5 ↔ IsStandard8 (exponentVector α) ∧ ¬ isSquarefreeExp α := by
  simp only [mem_stdNOrdered, Q_monoms, mem_filter, mem_univ, true_and, and_comm]; rfl

private theorem stdNOrdered4_cases {α : OrderedExp 8 4} (hα : α ∈ stdNOrdered 4) :
    (∃ S : Mon6 2, α = mkStdQ4 2 0 (by decide) (by decide) rfl S) ∨
    (∃ S : Mon6 1, α = mkStdQ4 2 1 (by decide) (by decide) rfl S) ∨
    (∃ S : Mon6 1, α = mkStdQ4 3 0 (by decide) (by decide) rfl S) ∨
    IsBinary8 (exponentVector α) := by
  classical
  obtain ⟨hαQ, hstd⟩ := mem_stdNOrdered.mp hα
  by_cases hbin : IsBinary8 (exponentVector α); · exact Or.inr (Or.inr (Or.inr hbin))
  · unfold IsBinary8 at hbin; push Not at hbin; obtain ⟨k0, hk0, hpos⟩ := hbin
    have hu1 : exponentVector α 1 ≤ 1 := by
      by_contra! h12; have := hstd.2 h12 ⟨k0.val - 2, by omega⟩
      have hzk : zIndex ⟨k0.val - 2, by omega⟩ = k0 := Fin.ext (by simp [zIndex]; omega)
      rw [hzk] at this; omega
    have hu0 : 2 ≤ exponentVector α 0 := by
      obtain ⟨j, hj⟩ := (exponentVector_inQ α).mpr (by simpa [Q_monoms] using hαQ)
      by_cases hj0 : j = 0; · exact hj0 ▸ hj
      · by_cases hj1 : j = 1; · subst hj1; omega
        · have hj0' : j.val ≠ 0 := fun h => hj0 (Fin.ext h)
          have hj1' : j.val ≠ 1 := fun h => hj1 (Fin.ext h)
          have := hstd.1 ⟨j.val - 2, by omega⟩
          have hzj : zIndex ⟨j.val - 2, by omega⟩ = j := Fin.ext (by simp [zIndex]; omega)
          rw [hzj] at this; omega
    let S : Finset (Fin 6) := univ.filter fun i => exponentVector α (zIndex i) = 1
    have hSz : ∑ i : Fin 6, exponentVector α (zIndex i) = S.card := by
      rw [card_filter]; exact sum_congr rfl fun i _ => by have := hstd.1 i; split_ifs <;> omega
    have htot : exponentVector α 0 + exponentVector α 1 + S.card = 4 := by
      have hd := exponentVector_degree α; unfold degree at hd
      rw [Fin.sum_univ_eight] at hd; rw [Fin.sum_univ_six] at hSz
      change exponentVector α 2 + exponentVector α 3 + exponentVector α 4 +
        exponentVector α 5 + exponentVector α 6 + exponentVector α 7 = S.card at hSz; omega
    have hSpos : 1 ≤ S.card := card_pos.mpr ⟨⟨k0.val - 2, by omega⟩, mem_filter.mpr ⟨mem_univ _, by
      have hzk : zIndex ⟨k0.val - 2, by omega⟩ = k0 := Fin.ext (by simp [zIndex]; omega)
      have := hstd.1 ⟨k0.val - 2, by omega⟩; rw [hzk] at this ⊢; omega⟩⟩
    have hmk : ∀ {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1) (habk : a + b + k = 4) (hS : S.card = k),
        exponentVector α 0 = a → exponentVector α 1 = b → α = mkStdQ4 a b ha hb habk ⟨S, hS⟩ := by
      intro k a b ha hb habk hS ha0 hb1; apply exponentVector_injective; funext j
      by_cases hj0 : j = 0; · subst hj0; simpa [mkStdQ4, exponentVector] using ha0
      · by_cases hj1 : j = 1; · subst hj1; simpa [mkStdQ4, exponentVector] using hb1
        · have hzj : zIndex ⟨j.val - 2, by omega⟩ = j := Fin.ext (by simp [zIndex]; omega)
          have hle1 := hstd.1 ⟨j.val - 2, by omega⟩; rw [hzj] at hle1
          change _ = if j.val = 0 then a else if j.val = 1 then b else
            if h : j.val - 2 < 6 then if (⟨j.val - 2, h⟩ : Fin 6) ∈ S then 1 else 0 else 0
          have h0' : j.val ≠ 0 := fun h => hj0 (Fin.ext h)
          have h1' : j.val ≠ 1 := fun h => hj1 (Fin.ext h)
          have hlt : j.val - 2 < 6 := by omega
          simp only [h0', h1', hlt, ite_false, ↓reduceDIte, S, mem_filter, mem_univ, true_and, hzj]
          split_ifs <;> omega
    have hSc : S.card = 2 ∨ S.card = 1 := by omega
    rcases hSc with hS2 | hS1
    · exact Or.inl ⟨⟨S, hS2⟩, hmk 2 0 (by decide) (by decide) rfl hS2 (by omega) (by omega)⟩
    · by_cases h11 : exponentVector α 1 = 1
      · exact Or.inr (Or.inl ⟨⟨S, hS1⟩, hmk 2 1 (by decide) (by decide) rfl hS1 (by omega) h11⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨⟨S, hS1⟩, hmk 3 0 (by decide) (by decide) rfl hS1 (by omega) (by omega)⟩))

private theorem weight8_mulExponent (i : Fin 8) (α : OrderedExp 8 4) :
    weight8 (exponentVector (mulExponent i α)) = weight8 (exponentVector α) +
      (if i = 0 then 1 else if i = 1 then 2 else 4) := by
  have he : exponentVector (mulExponent i α) = fun k => exponentVector α k + if k = i then 1 else 0 :=
    funext fun _ => rfl
  rw [he, weight8_add]; congr 1; unfold weight8
  by_cases h0 : i = 0; · subst h0; simp [show ∀ j : Fin 6, zCoord j ≠ 0 from fun j => by simp [zCoord]]
  · by_cases h1 : i = 1; · subst h1; simp [show ∀ j : Fin 6, zCoord j ≠ 1 from fun j => by simp [zCoord]]
    · simp only [h0, h1, Ne.symm h0, Ne.symm h1, ite_false]
      have h0' : i.val ≠ 0 := fun h => h0 (Fin.ext h); have h1' : i.val ≠ 1 := fun h => h1 (Fin.ext h)
      have hi : ∃ j : Fin 6, zCoord j = i := ⟨⟨i.val - 2, by omega⟩, Fin.ext (by simp [zCoord]; omega)⟩
      obtain ⟨j, rfl⟩ := hi
      rw [sum_eq_single j (fun k _ hne => by simp [show zCoord k ≠ zCoord j from fun h =>
        hne (Fin.ext (by have := congrArg Fin.val h; simp [zCoord] at this; omega))]) (by simp)]
      simp

private theorem mulCoordinate_z_mkStdQ4 {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1)
    (habk : a + b + k = 4) (j : Fin 6) (f : HomogPoly (K := ℂ) 8 4) (S : Mon6 (k + 1)) :
    mulCoordinate (zCoord j) f (mkStdQ5 a b ha hb (by omega) S).1 =
      mulVar6 j (fun T : Mon6 k => f (mkStdQ4 a b ha hb habk T)) S := by
  change ∑ α : OrderedExp 8 4, (if mulExponent (zCoord j) α = (mkStdQ5 a b ha hb (by omega) S).1 then f α else 0) = _
  simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hj : j ∈ S.1
  · simp only [hj, ↓reduceDIte]
    let T : Mon6 k := ⟨S.1.erase j, by rw [card_erase_of_mem hj, S.2]; omega⟩
    have hmeq : mulExponent (zCoord j) (mkStdQ4 a b ha hb habk T) = (mkStdQ5 a b ha hb (by omega) S).1 := by
      apply exponentVector_injective; funext t
      change exponentVector (mkStdQ4 a b ha hb habk T) t + (if t = zCoord j then 1 else 0) = _
      by_cases ht0 : t = 0; · subst ht0; simp [mkStdQ4, mkStdQ5, exponentVector, show (0 : Fin 8) ≠ zCoord j by simp [zCoord]]
      · by_cases ht1 : t = 1; · subst ht1; simp [mkStdQ4, mkStdQ5, exponentVector, show (1 : Fin 8) ≠ zCoord j by simp [zCoord]]
        · have hlt : t.val - 2 < 6 := by omega
          have h0' : t.val ≠ 0 := fun h => ht0 (Fin.ext h)
          have h1' : t.val ≠ 1 := fun h => ht1 (Fin.ext h)
          simp only [mkStdQ4, mkStdQ5, exponentVector, h0', h1', hlt, ite_false, ↓reduceDIte, T, mem_erase]
          by_cases htj : t = zCoord j
          · subst htj; have hej : (⟨(zCoord j).val - 2, hlt⟩ : Fin 6) = j := Fin.ext (by simp [zCoord])
            simp [hej, hj]
          · have hnej : (⟨t.val - 2, hlt⟩ : Fin 6) ≠ j := fun h =>
              htj (Fin.ext (by have := congrArg Fin.val h; simp [zCoord] at this ⊢; omega))
            simp [htj, hnej]
    rw [sum_eq_single (mkStdQ4 a b ha hb habk T)]
    · simp [hmeq, T]
    · intro α _ hne; simp [show mulExponent (zCoord j) α ≠ (mkStdQ5 a b ha hb (by omega) S).1 from
        fun h => hne ((mulExponent_strictMono (zCoord j)).injective (h.trans hmeq.symm))]
    · simp
  · simp only [hj, ↓reduceDIte]
    refine sum_eq_zero fun α _ => ?_
    have hne : mulExponent (zCoord j) α ≠ (mkStdQ5 a b ha hb (by omega) S).1 := fun h => by
      have hval := congrArg (fun x : OrderedExp 8 5 => exponentVector x (zCoord j)) h
      have h0' : (zCoord j).val ≠ 0 := by simp [zCoord]
      have h1' : (zCoord j).val ≠ 1 := by simp [zCoord]
      have hlt : (zCoord j).val - 2 < 6 := by simp [zCoord]
      have hej : (⟨(zCoord j).val - 2, hlt⟩ : Fin 6) = j := Fin.ext (by simp [zCoord])
      simp only [exponentVector, mulExponent, mkStdQ5, h0', h1', hlt, ite_false, ite_true, ↓reduceDIte, hej, hj] at hval
      omega
    simp [hne]

private theorem not_sf_of_mem_Q {d : ℕ} {g : HomogPoly (K := ℂ) 8 d}
    (hg : g ∈ Q (K := ℂ) 8 d) {α : OrderedExp 8 d} (hα : g α ≠ 0) : ¬ isSquarefreeExp α :=
  fun hsf => hα (hg α (mt mem_Q_monoms_iff.mp (not_not.mpr hsf)))

private theorem mulExponent_zero_mem_stdNOrdered {d : ℕ} {α : OrderedExp 8 d}
    (hQ : ¬ isSquarefreeExp α) (hstd : standard (exponentVector α)) :
    mulExponent 0 α ∈ stdNOrdered (d + 1) := by
  refine mem_stdNOrdered_of (d + 1) (mem_Q_monoms_iff.mpr ?_) ?_
  · obtain ⟨i, hi⟩ := (exponentVector_inQ α).mpr hQ
    exact (exponentVector_inQ _).mp ⟨i, by change exponentVector α i + (if i = 0 then 1 else 0) ≥ 2; omega⟩
  · exact ⟨fun i => by change exponentVector α (zIndex i) + (if zIndex i = 0 then 1 else 0) ≤ 1; simp [zIndex_ne_zero, hstd.1 i],
      fun hy1 i => by
        have hy1' : 2 ≤ exponentVector α 1 := by simpa [exponentVector, mulExponent] using hy1
        change exponentVector α (zIndex i) + (if zIndex i = 0 then 1 else 0) = 0; simp [zIndex_ne_zero, hstd.2 hy1' i]⟩

private theorem mulExponent_zero_sfExp_mem_stdNOrdered {S : Mon8 4} (h0S : (0 : Fin 8) ∈ S.1) :
    mulExponent 0 (Cactus.sfExp S) ∈ stdNOrdered 5 :=
  mem_stdNOrdered_of 5 (mem_Q_monoms_of_inQ 5 ⟨0, by change (if (0 : Fin 8) ∈ S.1 then 1 else 0) + 1 ≥ 2; simp [h0S]⟩)
    ⟨fun i => by change (if zIndex i ∈ S.1 then 1 else 0) + (if zIndex i = 0 then 1 else 0) ≤ 1; simp [zIndex_ne_zero]; split_ifs <;> omega,
     fun hy1 => by exfalso; have : (if (1 : Fin 8) ∈ S.1 then 1 else 0) + (if (1 : Fin 8) = 0 then 1 else 0) ≥ 2 := hy1; split_ifs at this <;> omega⟩

private theorem zero_of_mem_coordinateSpace_stdNOrdered_mul0 {d : ℕ} {qS : HomogPoly (K := ℂ) 8 d}
    (hqS : qS ∈ coordinateSpace (K := ℂ) (stdNOrdered d)) {α : OrderedExp 8 d}
    (hαQ : ¬ isSquarefreeExp α) {β : OrderedExp 8 (d + 1)} (hβ : β ∉ stdNOrdered (d + 1))
    (hmul : mulExponent 0 α = β) : qS α = 0 :=
  hqS α fun hαstd => hβ (hmul ▸ mulExponent_zero_mem_stdNOrdered hαQ (stdNOrdered_std d hαstd))

private theorem not_std_of_not_mem_stdNOrdered_of_not_sf {d : ℕ} {α : OrderedExp 8 d}
    (hnot : α ∉ stdNOrdered d) (hQ : ¬ isSquarefreeExp α) : ¬ standard (exponentVector α) :=
  fun hs => hnot (mem_stdNOrdered_of d (mem_Q_monoms_iff.mpr hQ) hs)

/-- Perform the finite correction argument over an abstract index type. Keeping
its sum identities generic avoids unfolding the concrete degree-five enumeration. -/
private theorem reduce_supported_weight {ι : Type*} [Fintype ι] [DecidableEq ι]
    (I : Submodule ℂ (ι → ℂ)) (T : Finset ι) (P : ι → Prop) (w : ι → ℕ)
    (g : ι → ℂ) (hg : g ∈ I) (W : ℕ)
    (hTP : ∀ β ∈ T, P β)
    (hnot : ∀ β, β ∉ T → g β ≠ 0 → ¬ P β)
    (hW_nonstd : ∀ α, g α ≠ 0 → ¬ P α → w α ≤ W + 1)
    (hred : ∀ α : ι, ∃ r : ι → ℂ,
      (g α ≠ 0 ∧ ¬ P α) →
        r ∈ coordinateSpace (K := ℂ) T ∧ Pi.single α (1 : ℂ) - r ∈ I ∧
        ∀ β, r β ≠ 0 → w β + 2 ≤ w α) :
    ∃ u : ι → ℂ, u ∈ I ⊓ coordinateSpace (K := ℂ) T ∧
      ∀ β, β ∈ T → W ≤ w β → u β = g β := by
  classical
  choose r hr using hred
  let f : ι → (ι → ℂ) := fun α =>
    if g α ≠ 0 ∧ ¬ P α then g α • (Pi.single α (1 : ℂ) - r α) else 0
  let u : ι → ℂ := g - ∑ α : ι, f α
  refine ⟨u, ⟨I.sub_mem hg
    (Submodule.sum_mem _ fun α _ => by
      dsimp only [f]; split_ifs with hα
      · exact I.smul_mem _ (hr α hα).2.1
      · exact Submodule.zero_mem _), ?_⟩, ?_⟩
  · intro β hβ
    change g β - (∑ α : ι, f α) β = 0
    rw [Finset.sum_apply]
    have hsum_eq : (∑ α : ι, f α β) =
        ∑ α : ι, if g α ≠ 0 ∧ ¬ P α then (if α = β then g α else 0) else 0 :=
      sum_congr rfl fun α _ => by
        dsimp only [f]
        split_ifs with hα heq
        · subst heq; simp only [Pi.smul_apply, Pi.sub_apply, Pi.single_eq_same, smul_eq_mul]
          rw [(hr α hα).1 α hβ, sub_zero, mul_one]
        · simp only [Pi.smul_apply, Pi.sub_apply, Pi.single_eq_of_ne (Ne.symm heq), smul_eq_mul]
          rw [(hr α hα).1 β hβ, sub_zero, mul_zero]
        · rfl
    rw [hsum_eq, sum_eq_single β (fun α _ hne => by split_ifs <;> simp) (by simp)]
    by_cases hβg : g β = 0
    · simp [hβg]
    · have hβns : ¬ P β :=
        hnot β hβ hβg
      simp [hβg, hβns]
  · intro β hβ hW
    change g β - (∑ α : ι, f α) β = g β
    rw [Finset.sum_apply]
    suffices h0 : (∑ α : ι, f α β) = 0 by rw [h0, sub_zero]
    refine sum_eq_zero fun α _ => ?_
    dsimp only [f]
    split_ifs with hα
    · have hne : β ≠ α := fun h => hα.2 (h ▸ hTP β hβ)
      have hr0 : r α β = 0 := by
        by_contra hnz
        have h1 := (hr α hα).2.2 β hnz; have h2 := hW_nonstd α hα.1 hα.2; omega
      simp [Pi.single_eq_of_ne hne, hr0]
    · rfl

private theorem reduce_deg5_into_stdN5 (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    (g : HomogPoly (K := ℂ) 8 5) (hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5) (W : ℕ)
    (hW_nonstd : ∀ α, g α ≠ 0 → ¬ standard (exponentVector α) → weight8 (exponentVector α) ≤ W + 1) :
    ∃ u : HomogPoly (K := ℂ) 8 5,
      u ∈ (D'.fullI 5 ⊓ Q (K := ℂ) 8 5) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 5) ∧
      ∀ β : OrderedExp 8 5, β ∈ stdNOrdered 5 → W ≤ weight8 (exponentVector β) → u β = g β := by
  classical
  have hred (α : OrderedExp 8 5) : ∃ r : HomogPoly (K := ℂ) 8 5,
      (g α ≠ 0 ∧ ¬ standard (exponentVector α)) →
        r ∈ coordinateSpace (K := ℂ) (stdNOrdered 5) ∧
        Pi.single α (1 : ℂ) - r ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 ∧
        ∀ β, r β ≠ 0 → weight8 (exponentVector β) + 2 ≤ weight8 (exponentVector α) := by
    by_cases hα : g α ≠ 0 ∧ ¬ standard (exponentVector α)
    · obtain ⟨r, h1, h2, h3⟩ := weight_gap2_reduction D' hsplit3 (by decide) _ α (not_sf_of_mem_Q hg.2 hα.1) hα.2 le_rfl
      exact ⟨r, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨0, fun h => (hα h).elim⟩
  exact reduce_supported_weight (D'.fullI 5 ⊓ Q (K := ℂ) 8 5) (stdNOrdered 5)
    (fun α => standard (exponentVector α)) (fun α => weight8 (exponentVector α))
    g hg W (fun _ hβ => stdNOrdered_std 5 hβ)
    (fun _ hβ hβg => not_std_of_not_mem_stdNOrdered_of_not_sf hβ (not_sf_of_mem_Q hg.2 hβg))
    hW_nonstd hred

private theorem layer14_Pi0_le (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3) :
    layerPi0 ((D'.fullI 4).map (sfProj8 4)) ≤
      layer14 (((D'.fullI 5 ⊓ Q (K := ℂ) 8 5) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 5)).map toStdQ5Lin) := by
  classical
  rintro _ ⟨_, ⟨⟨⟨v, hvI, rfl⟩, hv00⟩, hv01⟩, rfl⟩
  let vQ : HomogPoly (K := ℂ) 8 4 := fun α => if ¬ isSquarefreeExp α then v α else 0
  have hvQ_mem : vQ ∈ Q (K := ℂ) 8 4 := fun α hα => by
    have hsf : isSquarefreeExp α := not_not.mp (mt mem_Q_monoms_iff.mpr hα)
    simp [vQ, hsf]
  rw [← sup_stdNOrdered_eq_Q D' hsplit3 (by decide : 3 ≤ 4), Submodule.mem_sup] at hvQ_mem
  obtain ⟨qI, hqI, qS, hqS, hqeq⟩ := hvQ_mem
  let v' : HomogPoly (K := ℂ) 8 4 := v - qI
  have hv'I : v' ∈ D'.fullI 4 := (D'.fullI 4).sub_mem hvI hqI.1
  have hv'sf : sfProj8 4 v' = sfProj8 4 v := by
    have hqker : qI ∈ LinearMap.ker (sfProj8 4) := by rw [ker_sfProj8 4]; exact hqI.2
    rw [map_sub, LinearMap.mem_ker.mp hqker, sub_zero]
  have hv'Q : ∀ α, ¬ isSquarefreeExp α → v' α = qS α := fun α hα => by
    have hvQα : vQ α = v α := by dsimp only [vQ]; split_ifs; rfl
    have hqeqα := congrFun hqeq α
    change qI α + qS α = vQ α at hqeqα
    change v α - qI α = qS α
    linear_combination -hqeqα - hvQα
  let w5 : HomogPoly (K := ℂ) 8 5 := mulCoordinate 0 v'
  have hw5I : w5 ∈ D'.fullI 5 := D'.fullGraded 4 0 v' hv'I
  have hw5_std : w5 ∈ coordinateSpace (K := ℂ) (stdNOrdered 5) := fun β hβ => by
    change ∑ α : OrderedExp 8 4, (if mulExponent 0 α = β then v' α else 0) = 0
    refine sum_eq_zero fun α _ => ?_
    split_ifs with hmul
    · by_cases hαQ : ¬ isSquarefreeExp α
      · rw [hv'Q α hαQ]
        exact zero_of_mem_coordinateSpace_stdNOrdered_mul0 hqS hαQ hβ hmul
      · have hsf : isSquarefreeExp α := not_not.mp hαQ
        let S : Finset (Fin 8) := univ.filter fun i => (α.1 i : ℕ) = 1
        have hSc : S.card = 4 := by
          have hs : (∑ i : Fin 8, (α.1 i : ℕ)) = ∑ i : Fin 8, if (α.1 i : ℕ) = 1 then 1 else 0 :=
            sum_congr rfl fun i _ => by rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [hi]
          calc S.card = _ := by simp [S]
            _ = ∑ i : Fin 8, (α.1 i : ℕ) := hs.symm
            _ = 4 := α.2
        have hαeq : Cactus.sfExp (⟨S, hSc⟩ : Mon8 4) = α := Subtype.ext (funext fun i => Fin.ext (by
          rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [Cactus.sfExp, S, hi]))
        rw [← hαeq] at hmul ⊢
        by_cases h0S : (0 : Fin 8) ∈ S
        · exact (hβ (hmul ▸ mulExponent_zero_sfExp_mem_stdNOrdered (S := ⟨S, hSc⟩) h0S)).elim
        · change sfProj8 4 v' ⟨S, hSc⟩ = 0; rw [hv'sf]
          obtain ⟨hS_eq, hS_card⟩ := decompose_mon8 (⟨S, hSc⟩ : Mon8 4)
          by_cases h1S : (1 : Fin 8) ∈ S
          · have hT : (univ.filter fun j : Fin 6 => zIdx j ∈ S).card = 3 := by simp [h0S, h1S] at hS_card; omega
            have h0 := congrFun (LinearMap.mem_ker.mp hv01) ⟨univ.filter fun j : Fin 6 => zIdx j ∈ S, hT⟩
            simpa [projLayer, show (⟨embedSet false true _, _⟩ : Mon8 4) = ⟨S, hSc⟩ from Subtype.ext (by simpa [h0S, h1S] using hS_eq.symm)] using h0
          · have hT : (univ.filter fun j : Fin 6 => zIdx j ∈ S).card = 4 := by simp [h0S, h1S] at hS_card; omega
            have h0 := congrFun (LinearMap.mem_ker.mp hv00) ⟨univ.filter fun j : Fin 6 => zIdx j ∈ S, hT⟩
            simpa [projLayer, show (⟨embedSet false false _, _⟩ : Mon8 4) = ⟨S, hSc⟩ from Subtype.ext (by simpa [h0S, h1S] using hS_eq.symm)] using h0
    · rfl
  have hw5Q : w5 ∈ Q (K := ℂ) 8 5 := fun β hβ => hw5_std β fun h => hβ (stdNOrdered_Q 5 h)
  refine ⟨toStdQ5Lin w5, ⟨⟨w5, ⟨⟨hw5I, hw5Q⟩, hw5_std⟩, rfl⟩, fun u hu => by
    have := weight8_std5_le_14 ((stdNOrdered5_equiv_StdQ5 u.1).mpr u.2); dsimp only at hu; omega⟩, ?_⟩
  ext T; change w5 (embed14 T).1 = proj4_10 (sfProj8 4 v) T
  rw [← hv'sf]; change ∑ α : OrderedExp 8 4, (if mulExponent 0 α = (embed14 T).1 then v' α else 0) = _
  let S4 : Mon8 4 := ⟨embedSet true false T.1, by rw [card_embedSet, T.2]; rfl⟩
  have hmeq : mulExponent 0 (Cactus.sfExp S4) = (embed14 T).1 := by
    apply exponentVector_injective; funext t
    change (if t ∈ embedSet true false T.1 then 1 else 0) + (if t = 0 then 1 else 0) = _
    by_cases ht0 : t = 0; · subst ht0; simp [embed14, mkStdQ5, exponentVector, embedSet]
    · by_cases ht1 : t = 1; · subst ht1; simp [embed14, mkStdQ5, exponentVector, embedSet, show ∀ j : Fin 6, zIdx j ≠ 1 from fun j => by simp [zIdx]]
      · have h0' : t.val ≠ 0 := fun h => ht0 (Fin.ext h); have h1' : t.val ≠ 1 := fun h => ht1 (Fin.ext h)
        have hlt : t.val - 2 < 6 := by omega
        let idx : Fin 6 := ⟨t.val - 2, hlt⟩
        have hzt : zIdx idx = t := Fin.ext (by simp [zIdx, idx]; omega)
        simp only [embed14, mkStdQ5, exponentVector, h0', h1', hlt, ht0, ite_false, ↓reduceDIte, add_zero]
        have hmem : t ∈ embedSet true false T.1 ↔ idx ∈ T.1 := by
          rw [← hzt]; simp [embedSet, show ∀ j : Fin 6, zIdx j ≠ 0 from fun j => by simp [zIdx],
            show ∀ a b : Fin 6, zIdx a = zIdx b ↔ a = b from fun a b =>
              ⟨fun h => Fin.ext (by have := congrArg Fin.val h; simp [zIdx] at this; omega), fun h => h ▸ rfl⟩]
        change (if t ∈ embedSet true false T.1 then 1 else 0) = if idx ∈ T.1 then 1 else 0
        simp only [hmem]
  rw [sum_eq_single (Cactus.sfExp S4)]
  · simp [hmeq, projLayer, sfProj8, S4]
  · intro α _ hne; simp [show mulExponent 0 α ≠ (embed14 T).1 from
      fun h => hne ((mulExponent_strictMono 0).injective (h.trans hmeq.symm))]
  · simp

private theorem layer_F10_le (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3) :
    let K4std := (D'.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 4)
    let U := ((D'.fullI 5 ⊓ Q (K := ℂ) 8 5) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 5)).map toStdQ5Lin
    let F10 := K4std.map projQ4_10
    shadowD F10 ≤ layer14 U ∧ F10 ≤ layer12 U ∧ F10 ≤ layer11 U := by
  classical
  refine ⟨iSup_le fun j => ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨f, hf, rfl⟩, rfl⟩
    let g := mulCoordinate (zCoord j) f
    have hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 := ⟨D'.fullGraded 4 _ f hf.1.1, Q_mulCoordinate _ f hf.1.2⟩
    have hgw : ∀ α, g α ≠ 0 → weight8 (exponentVector α) ≤ 14 := fun α hα => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent (zCoord j) β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · rw [← hba, weight8_mulExponent]; have := weight8_std4_le_10 (by by_contra hn; exact hβ (hf.2 β hn))
        simp [show zCoord j ≠ 0 by simp [zCoord], show zCoord j ≠ 1 by simp [zCoord]]; omega
      · exact (hβ rfl).elim
    obtain ⟨u, huK5, hueq⟩ := reduce_deg5_into_stdN5 D' hsplit3 g hg 14 fun α hα _ => (hgw α hα).trans (by omega)
    refine ⟨toStdQ5Lin u, ⟨⟨u, huK5, rfl⟩, fun v hv => by
      have := weight8_std5_le_14 ((stdNOrdered5_equiv_StdQ5 v.1).mpr v.2); dsimp only at hv; omega⟩, ?_⟩
    ext S; change u (embed14 S).1 = mulVar6 j (projQ4_10 f) S
    rw [hueq _ ((stdNOrdered5_equiv_StdQ5 _).mpr (embed14 S).2) (by rw [embed14, weight8_mkStdQ5])]
    exact mulCoordinate_z_mkStdQ4 2 0 (by decide) (by decide) rfl j f S
  · rintro _ ⟨f, hf, rfl⟩
    let g := mulCoordinate 1 f
    have hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 := ⟨D'.fullGraded 4 1 f hf.1.1, Q_mulCoordinate 1 f hf.1.2⟩
    have hgw : ∀ α, g α ≠ 0 → weight8 (exponentVector α) ≤ 12 := fun α hα => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent 1 β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · rw [← hba, weight8_mulExponent]; have := weight8_std4_le_10 (by by_contra hn; exact hβ (hf.2 β hn)); simp; omega
      · exact (hβ rfl).elim
    obtain ⟨u, huK5, hueq⟩ := reduce_deg5_into_stdN5 D' hsplit3 g hg 12 fun α hα _ => (hgw α hα).trans (by omega)
    refine ⟨toStdQ5Lin u, ⟨⟨u, huK5, rfl⟩, fun v hv => by
      change u v.1 = 0; rw [hueq v.1 ((stdNOrdered5_equiv_StdQ5 _).mpr v.2) (by dsimp only at hv; omega)]
      by_contra hnz; have := hgw v.1 hnz; dsimp only at hv; omega⟩, ?_⟩
    ext S; change u (embed12 S).1 = projQ4_10 f S
    rw [hueq _ ((stdNOrdered5_equiv_StdQ5 _).mpr (embed12 S).2) (by rw [embed12, weight8_mkStdQ5])]
    have hmeq : mulExponent 1 (mkStdQ4 2 0 (by decide) (by decide) rfl S) = (embed12 S).1 := by
      apply exponentVector_injective; funext t
      change exponentVector (mkStdQ4 2 0 (by decide) (by decide) rfl S) t + (if t = 1 then 1 else 0) = _
      by_cases ht0 : t = 0; · subst ht0; simp [mkStdQ4, embed12, mkStdQ5, exponentVector]
      · by_cases ht1 : t = 1; · subst ht1; simp [mkStdQ4, embed12, mkStdQ5, exponentVector]
        · simp [mkStdQ4, embed12, mkStdQ5, exponentVector, ht0, ht1,
            show t.val ≠ 1 from fun h => ht1 (Fin.ext h)]
    change ∑ α : OrderedExp 8 4, (if mulExponent 1 α = (embed12 S).1 then f α else 0) = _
    rw [sum_eq_single (mkStdQ4 2 0 (by decide) (by decide) rfl S)
      (fun α _ hne => by simp [show mulExponent 1 α ≠ (embed12 S).1 from fun h => hne ((mulExponent_strictMono 1).injective (h.trans hmeq.symm))])
      (by simp)]
    simp [hmeq, projQ4_10]
  · rintro _ ⟨f, hf, rfl⟩
    let g := mulCoordinate 0 f
    have hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 := ⟨D'.fullGraded 4 0 f hf.1.1, Q_mulCoordinate 0 f hf.1.2⟩
    have hgw : ∀ α, g α ≠ 0 → weight8 (exponentVector α) ≤ 11 := fun α hα => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent 0 β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · rw [← hba, weight8_mulExponent]; have := weight8_std4_le_10 (by by_contra hn; exact hβ (hf.2 β hn)); simp; omega
      · exact (hβ rfl).elim
    obtain ⟨u, huK5, hueq⟩ := reduce_deg5_into_stdN5 D' hsplit3 g hg 11 fun α hα _ => (hgw α hα).trans (by omega)
    refine ⟨toStdQ5Lin u, ⟨⟨u, huK5, rfl⟩, fun v hv => by
      change u v.1 = 0; rw [hueq v.1 ((stdNOrdered5_equiv_StdQ5 _).mpr v.2) (by dsimp only at hv; omega)]
      by_contra hnz; have := hgw v.1 hnz; dsimp only at hv; omega⟩, ?_⟩
    ext S; change u (embed11 S).1 = projQ4_10 f S
    rw [hueq _ ((stdNOrdered5_equiv_StdQ5 _).mpr (embed11 S).2) (by rw [embed11, weight8_mkStdQ5])]
    have hmeq : mulExponent 0 (mkStdQ4 2 0 (by decide) (by decide) rfl S) = (embed11 S).1 := by
      apply exponentVector_injective; funext t
      change exponentVector (mkStdQ4 2 0 (by decide) (by decide) rfl S) t + (if t = 0 then 1 else 0) = _
      by_cases ht0 : t = 0; · subst ht0; simp [mkStdQ4, embed11, mkStdQ5, exponentVector]
      · by_cases ht1 : t = 1; · subst ht1; simp [mkStdQ4, embed11, mkStdQ5, exponentVector]
        · simp [mkStdQ4, embed11, mkStdQ5, exponentVector, ht0,
            show t.val ≠ 1 from fun h => ht1 (Fin.ext h)]
    change ∑ α : OrderedExp 8 4, (if mulExponent 0 α = (embed11 S).1 then f α else 0) = _
    rw [sum_eq_single (mkStdQ4 2 0 (by decide) (by decide) rfl S)
      (fun α _ hne => by simp [show mulExponent 0 α ≠ (embed11 S).1 from fun h => hne ((mulExponent_strictMono 0).injective (h.trans hmeq.symm))])
      (by simp)]
    simp [hmeq, projQ4_10]

private theorem layer_F8_F7_le (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3) :
    let K4std := (D'.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 4)
    let K4_1 := K4std ⊓ LinearMap.ker projQ4_10
    let K4_2 := K4_1 ⊓ LinearMap.ker projQ4_8
    let U := ((D'.fullI 5 ⊓ Q (K := ℂ) 8 5) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 5)).map toStdQ5Lin
    shadowD (K4_1.map projQ4_8) ≤ layer12 U ∧ shadowD (K4_2.map projQ4_7) ≤ layer11 U := by
  classical
  have hbin_wt : ∀ α : OrderedExp 8 4, IsBinary8 (exponentVector α) → weight8 (exponentVector α) ≤ 8 := fun α hb => by
    have hz : ∑ i : Fin 6, exponentVector α (zCoord i) = 0 := sum_eq_zero fun i _ => hb (zCoord i) (by simp [zCoord])
    have hd := exponentVector_degree α; unfold degree at hd; rw [Fin.sum_univ_eight] at hd
    simp [hb 2 (by decide), hb 3 (by decide), hb 4 (by decide), hb 5 (by decide), hb 6 (by decide), hb 7 (by decide)] at hd
    simp [weight8, hz]; omega
  have hK4_1_wt : ∀ (f : HomogPoly (K := ℂ) 8 4),
      f ∈ ((D'.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 4)) ⊓ LinearMap.ker projQ4_10 →
      ∀ α, f α ≠ 0 → weight8 (exponentVector α) ≤ 8 := fun f hf1 α hα => by
    rcases stdNOrdered4_cases (by by_contra hn; exact hα (hf1.1.2 α hn)) with ⟨S, rfl⟩ | ⟨S, rfl⟩ | ⟨S, rfl⟩ | hbin
    · exact (hα (congrFun (LinearMap.mem_ker.mp hf1.2) S)).elim
    · rw [weight8_mkStdQ4]
    · rw [weight8_mkStdQ4]; omega
    · exact hbin_wt α hbin
  refine ⟨iSup_le fun j => ?_, iSup_le fun j => ?_⟩
  · rintro _ ⟨_, ⟨f, hf1, rfl⟩, rfl⟩
    let g := mulCoordinate (zCoord j) f
    have hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 := ⟨D'.fullGraded 4 _ f hf1.1.1.1, Q_mulCoordinate _ f hf1.1.1.2⟩
    have hgw : ∀ α, g α ≠ 0 → weight8 (exponentVector α) ≤ 12 := fun α hα => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent (zCoord j) β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · rw [← hba, weight8_mulExponent]; have := hK4_1_wt f hf1 β hβ
        simp [show zCoord j ≠ 0 by simp [zCoord], show zCoord j ≠ 1 by simp [zCoord]]; omega
      · exact (hβ rfl).elim
    obtain ⟨u, huK5, hueq⟩ := reduce_deg5_into_stdN5 D' hsplit3 g hg 12 fun α hα _ => (hgw α hα).trans (by omega)
    refine ⟨toStdQ5Lin u, ⟨⟨u, huK5, rfl⟩, fun v hv => by
      change u v.1 = 0; rw [hueq v.1 ((stdNOrdered5_equiv_StdQ5 _).mpr v.2) (by dsimp only at hv; omega)]
      by_contra hnz; have := hgw v.1 hnz; dsimp only at hv; omega⟩, ?_⟩
    ext S; change u (embed12 S).1 = mulVar6 j (projQ4_8 f) S
    rw [hueq _ ((stdNOrdered5_equiv_StdQ5 _).mpr (embed12 S).2) (by rw [embed12, weight8_mkStdQ5])]
    exact mulCoordinate_z_mkStdQ4 2 1 (by decide) (by decide) rfl j f S
  · rintro _ ⟨_, ⟨f, hf2, rfl⟩, rfl⟩
    let g := mulCoordinate (zCoord j) f
    have hg : g ∈ D'.fullI 5 ⊓ Q (K := ℂ) 8 5 := ⟨D'.fullGraded 4 _ f hf2.1.1.1.1, Q_mulCoordinate _ f hf2.1.1.1.2⟩
    have hgw_all : ∀ α, g α ≠ 0 → weight8 (exponentVector α) ≤ 12 := fun α hα => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent (zCoord j) β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · rw [← hba, weight8_mulExponent]; have := hK4_1_wt f hf2.1 β hβ
        simp [show zCoord j ≠ 0 by simp [zCoord], show zCoord j ≠ 1 by simp [zCoord]]; omega
      · exact (hβ rfl).elim
    have hgw_std : ∀ α, g α ≠ 0 → standard (exponentVector α) → weight8 (exponentVector α) ≤ 11 := fun α hα hstd => by
      obtain ⟨β, _, hβ⟩ : ∃ β ∈ (univ : Finset (OrderedExp 8 4)), (if mulExponent (zCoord j) β = α then f β else 0) ≠ 0 := by
        by_contra! h; exact hα (sum_eq_zero h)
      split_ifs at hβ with hba
      · have h0 : zCoord j ≠ 0 := by simp [zCoord]
        have h1 : zCoord j ≠ 1 := by simp [zCoord]
        rcases stdNOrdered4_cases (by by_contra hn; exact hβ (hf2.1.1.2 β hn)) with ⟨S, rfl⟩ | ⟨S, rfl⟩ | ⟨S, rfl⟩ | hbin
        · exact (hβ (congrFun (LinearMap.mem_ker.mp hf2.1.2) S)).elim
        · exact (hβ (congrFun (LinearMap.mem_ker.mp hf2.2) S)).elim
        · rw [← hba, weight8_mulExponent, weight8_mkStdQ4]; simp [h0, h1]
        · have hα1 : exponentVector α 1 ≤ 1 := by
            by_contra! h12; have := hstd.2 h12 j; rw [← hba] at this
            change exponentVector β (zIndex j) + (if zIndex j = zCoord j then 1 else 0) = 0 at this
            rw [show zIndex j = zCoord j from rfl, ite_eq_left rfl] at this; omega
          have hβ1 : exponentVector β 1 ≤ 1 := by
            rw [← hba] at hα1; change exponentVector β 1 + (if (1 : Fin 8) = zCoord j then 1 else 0) ≤ 1 at hα1
            simp [h1.symm] at hα1; exact hα1
          have hz0 : ∑ i : Fin 6, exponentVector β (zCoord i) = 0 := sum_eq_zero fun i _ => hbin (zCoord i) (by simp [zCoord])
          have hd := exponentVector_degree β; unfold degree at hd; rw [Fin.sum_univ_eight] at hd
          simp [hbin 2 (by decide), hbin 3 (by decide), hbin 4 (by decide),
            hbin 5 (by decide), hbin 6 (by decide), hbin 7 (by decide)] at hd
          rw [← hba, weight8_mulExponent]; simp [h0, h1, weight8, hz0]; omega
      · exact (hβ rfl).elim
    obtain ⟨u, huK5, hueq⟩ := reduce_deg5_into_stdN5 D' hsplit3 g hg 11 fun α hα _ => hgw_all α hα
    refine ⟨toStdQ5Lin u, ⟨⟨u, huK5, rfl⟩, fun v hv => by
      change u v.1 = 0; rw [hueq v.1 ((stdNOrdered5_equiv_StdQ5 _).mpr v.2) (by dsimp only at hv; omega)]
      by_contra hnz; have := hgw_std v.1 hnz (stdNOrdered_std 5 ((stdNOrdered5_equiv_StdQ5 _).mpr v.2)); dsimp only at hv; omega⟩, ?_⟩
    ext S; change u (embed11 S).1 = mulVar6 j (projQ4_7 f) S
    rw [hueq _ ((stdNOrdered5_equiv_StdQ5 _).mpr (embed11 S).2) (by rw [embed11, weight8_mkStdQ5])]
    exact mulCoordinate_z_mkStdQ4 3 0 (by decide) (by decide) rfl j f S

/-- **Unconditional `M₄ = 32` under `(8,2)` cubic splitting + no binary quartic**. -/
private theorem chart82_forces_M4_eq_32 (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    (hno_bin4 : ∀ f ∈ D'.fullI 4, (∀ α, f α ≠ 0 → IsBinary8 (exponentVector α)) → f = 0) :
    moduleDimension8 D' 4 = 32 := by
  classical
  let K4std := (D'.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 4)
  let K5std := (D'.fullI 5 ⊓ Q (K := ℂ) 8 5) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 5)
  have hK4_dim : Module.finrank ℂ K4std + moduleDimension8 D' 4 = 32 := by
    have h := finrank_inf_stdNOrdered D' hsplit3 (by decide : 3 ≤ 4); rwa [w49_standard_counts.2.1] at h
  have hK5_dim : Module.finrank ℂ K5std + moduleDimension8 D' 5 = 68 := by
    have h := finrank_inf_stdNOrdered D' hsplit3 (by decide : 3 ≤ 5); rwa [w49_standard_counts.2.2.1] at h
  by_contra hne32
  have hM4_lt : moduleDimension8 D' 4 < 32 := by omega
  have hM4_ge : 18 ≤ moduleDimension8 D' 4 := (extracted_rank66_unconditional_ranges D').1
  let U := K5std.map toStdQ5Lin
  have hU_dim : Module.finrank ℂ U = 58 - SexticEightW46QBound.idealDimension8 D' 5 := by
    have hinj : Function.Injective (toStdQ5Lin.domRestrict K5std) := fun x y hxy => Subtype.ext (funext fun α => by
      by_cases hα : α ∈ stdNOrdered 5
      · exact congrFun hxy ⟨α, (stdNOrdered5_equiv_StdQ5 α).mp hα⟩
      · rw [x.2.2 α hα, y.2.2 α hα])
    have hfe : Module.finrank ℂ U = Module.finrank ℂ K5std := by
      have hr : LinearMap.range (toStdQ5Lin.domRestrict K5std) = U := by ext g; simp [U, Submodule.mem_map]
      rw [← hr]; exact (LinearEquiv.ofInjective _ hinj).finrank_eq.symm
    have h5bal := (extracted_rank66_full_balance D').2.2.1; omega
  let F10 := K4std.map projQ4_10
  let K4_1 := K4std ⊓ LinearMap.ker projQ4_10
  let F8 := K4_1.map projQ4_8
  let K4_2 := K4_1 ⊓ LinearMap.ker projQ4_8
  let F7 := K4_2.map projQ4_7
  have hK4_bot : K4_2 ⊓ LinearMap.ker projQ4_7 = ⊥ := by
    rw [eq_bot_iff]; rintro f ⟨⟨⟨⟨⟨hfI, _⟩, hfstd⟩, hf10⟩, hf8⟩, hf7⟩
    apply hno_bin4 f hfI; intro α hα
    rcases stdNOrdered4_cases (by by_contra hn; exact hα (hfstd α hn)) with ⟨S, rfl⟩ | ⟨S, rfl⟩ | ⟨S, rfl⟩ | hbin
    · exact (hα (congrFun (LinearMap.mem_ker.mp hf10) S)).elim
    · exact (hα (congrFun (LinearMap.mem_ker.mp hf8) S)).elim
    · exact (hα (congrFun (LinearMap.mem_ker.mp hf7) S)).elim
    · exact hbin
  have hsplit_fn {E F : Type} [AddCommGroup E] [Module ℂ E] [FiniteDimensional ℂ E]
      [AddCommGroup F] [Module ℂ F] (W : Submodule ℂ E) (φ : E →ₗ[ℂ] F) :
      Module.finrank ℂ (W.map φ) + Module.finrank ℂ (W ⊓ LinearMap.ker φ : Submodule ℂ E) = Module.finrank ℂ W := by
    have hrn := (φ.comp W.subtype).finrank_range_add_finrank_ker
    have hr : LinearMap.range (φ.comp W.subtype) = W.map φ := by rw [LinearMap.range_comp, Submodule.range_subtype]
    have hk : LinearMap.ker (φ.comp W.subtype) = (W ⊓ LinearMap.ker φ).comap W.subtype := by ext ⟨x, _⟩; simp
    rw [hr, hk, (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq] at hrn; exact hrn
  have hsplit_t : Module.finrank ℂ F10 + Module.finrank ℂ F8 + Module.finrank ℂ F7 = 32 - moduleDimension8 D' 4 := by
    have h1 : Module.finrank ℂ F10 + Module.finrank ℂ K4_1 = Module.finrank ℂ K4std := hsplit_fn K4std projQ4_10
    have h2 : Module.finrank ℂ F8 + Module.finrank ℂ K4_2 = Module.finrank ℂ K4_1 := hsplit_fn K4_1 projQ4_8
    have h3 : Module.finrank ℂ F7 + Module.finrank ℂ (K4_2 ⊓ LinearMap.ker projQ4_7 : Submodule ℂ (HomogPoly (K := ℂ) 8 4)) =
        Module.finrank ℂ K4_2 := hsplit_fn K4_2 projQ4_7
    rw [hK4_bot, finrank_bot, add_zero] at h3; omega
  have ht10_le : Module.finrank ℂ F10 ≤ 15 := (Submodule.finrank_le _).trans_eq (by rw [finrank_SqFree6]; decide)
  have ht8_le : Module.finrank ℂ F8 ≤ 6 := (Submodule.finrank_le _).trans_eq (by rw [finrank_SqFree6]; decide)
  have ht7_le : Module.finrank ℂ F7 ≤ 6 := (Submodule.finrank_le _).trans_eq (by rw [finrank_SqFree6]; decide)
  have hPi014 := layer14_Pi0_le D' hsplit3
  obtain ⟨hF10_14, hF10_12, hF10_11⟩ := layer_F10_le D' hsplit3
  obtain ⟨hF8_12, hF7_11⟩ := layer_F8_F7_le D' hsplit3
  let Pi0 := layerPi0 ((D'.fullI 4).map (sfProj8 4))
  have h14 : Module.finrank ℂ Pi0 + deltaFull (Module.finrank ℂ F10) ≤ Module.finrank ℂ (layer14 U) := by
    let H : Submodule ℂ (SqFree6 ℂ 4) := F10.map (Z6sq (k := 2))
    have hHF : Module.finrank ℂ H = Module.finrank ℂ F10 := by
      let ψ : F10 →ₗ[ℂ] SqFree6 ℂ 4 := (Z6sq (k := 2)).domRestrict F10
      have hr : LinearMap.range ψ = H := by ext y; simp [ψ, H, Submodule.mem_map]
      rw [← hr]; exact (LinearEquiv.ofInjective ψ fun _ _ h => Subtype.ext (SexticEightW46QBound.Z6sq_deg2_injective h)).finrank_eq.symm
    have hsh : shadowD H ≤ (layer14 U).map (Z6sq (k := 3)) := by
      rw [show shadowD H = (shadowD F10).map (Z6sq (k := 3)) from shadowD_map_Z6sq F10]
      exact Submodule.map_mono hF10_14
    have hdel : deltaFull (Module.finrank ℂ F10) ≤ Module.finrank ℂ ((layer14 U).map (Z6sq (k := 3))) := by
      rw [← hHF]; exact (deltaFull_le_finrank_shadowD4 H).trans (Submodule.finrank_mono hsh)
    let φ : layer14 U →ₗ[ℂ] SqFree6 ℂ 5 := (Z6sq (k := 3)).domRestrict (layer14 U)
    have hrn := LinearMap.finrank_range_add_finrank_ker φ
    have hr : LinearMap.range φ = (layer14 U).map (Z6sq (k := 3)) := by ext y; simp [φ, Submodule.mem_map]
    let incl : Pi0 →ₗ[ℂ] LinearMap.ker φ :=
      { toFun := fun x => ⟨⟨x.1, hPi014 x.2⟩, layerPi0_le_W6 (saturated_map_sfProj8_le_E4 D') x.2⟩
        map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have hker : Module.finrank ℂ Pi0 ≤ Module.finrank ℂ (LinearMap.ker φ) :=
      LinearMap.finrank_le_finrank_of_injective (f := incl)
        fun _ _ h => Subtype.ext (congrArg (fun z => z.1.1) h)
    rw [hr] at hrn
    exact (add_le_add hker hdel).trans (by rw [← hrn, add_comm])
  have h12 : max (Module.finrank ℂ F10) (shadow1 (Module.finrank ℂ F8)) ≤ Module.finrank ℂ (layer12 U) :=
    max_le (Submodule.finrank_mono hF10_12) ((shadow1_le_finrank_shadowD1 F8).trans (Submodule.finrank_mono hF8_12))
  have h11 : max (Module.finrank ℂ F10) (shadow1 (Module.finrank ℂ F7)) ≤ Module.finrank ℂ (layer11 U) :=
    max_le (Submodule.finrank_mono hF10_11) ((shadow1_le_finrank_shadowD1 F7).trans (Submodule.finrank_mono hF7_11))
  have hlayers := finrank_layers_14_12_11_le U
  obtain ⟨hsum4, hp0, hp1, hd⟩ := four_layer_dim_sum (saturated_map_sfProj8_le_E4 D')
  have hL48 := w47_w48_four_layer_bound (saturated_map_sfProj8_le_E4 D')
    ((D'.fullI 5).map (sfProj8 5)) (saturated_map_sfProj8_mul D')
  change _ = SexticEightW47FourLayerAlgebraic.idealDimension8 D' 4 at hsum4
  rw [← idealDimension8_eq_sfProj8_finrank D' 4, (extracted_rank66_full_balance D').2.1] at hsum4
  change _ ≤ SexticEightW47FourLayerAlgebraic.idealDimension8 D' 5 at hL48
  rw [← idealDimension8_eq_sfProj8_finrank D' 5] at hL48
  have hminP := minP0L_le_p0_add_L_w48 ⟨Module.finrank ℂ Pi0, by dsimp only [Pi0]; omega⟩
    ⟨Module.finrank ℂ (layerPi1 ((D'.fullI 4).map (sfProj8 4))), by omega⟩
    ⟨Module.finrank ℂ (layerBeta ((D'.fullI 4).map (sfProj8 4))), by omega⟩
  have hkill := chart82_all_lt_32_killed_cert ⟨Module.finrank ℂ F10, by omega⟩
    ⟨Module.finrank ℂ F8, by omega⟩ ⟨Module.finrank ℂ F7, by omega⟩ (by dsimp only; omega) (by dsimp only; omega)
  dsimp only at hminP hkill
  have hb4_eq : Module.finrank ℂ Pi0 + Module.finrank ℂ (layerPi1 ((D'.fullI 4).map (sfProj8 4))) +
      Module.finrank ℂ (layerBeta ((D'.fullI 4).map (sfProj8 4))) =
      36 - (Module.finrank ℂ F10 + Module.finrank ℂ F8 + Module.finrank ℂ F7) := by dsimp only [Pi0]; omega
  rw [hb4_eq] at hminP
  have hb5_le : SexticEightW46QBound.idealDimension8 D' 5 ≤ 58 := by
    have := (extracted_rank66_full_balance D').2.2.1; omega
  have h58 : Module.finrank ℂ Pi0 + deltaFull (Module.finrank ℂ F10) +
      max (Module.finrank ℂ F10) (shadow1 (Module.finrank ℂ F8)) +
      max (Module.finrank ℂ F10) (shadow1 (Module.finrank ℂ F7)) +
      SexticEightW46QBound.idealDimension8 D' 5 ≤ 58 := by omega
  change L_w48 (Module.finrank ℂ Pi0) (Module.finrank ℂ (layerPi1 ((D'.fullI 4).map (sfProj8 4))))
    (Module.finrank ℂ (layerBeta ((D'.fullI 4).map (sfProj8 4)))) ≤ SexticEightW46QBound.idealDimension8 D' 5 at hL48
  omega

/-! ### Section 4: `M₄ = 32` → `MarkedM432Chart` → W49+W54 Quotient Exclusion -/

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_injective (d : ℕ) :
    Function.Injective (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ) := fun u v h => by
  funext α
  have h1 := coeff_homogeneousDecode u α
  have h2 := coeff_homogeneousDecode v α
  rw [← h1, ← h2, h]

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem finrank_decode_map {d : ℕ} (W : Submodule ℂ (HomogPoly (K := ℂ) 8 d)) :
    Module.finrank ℂ (W.map (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ)) = Module.finrank ℂ W := by
  let ψ : W →ₗ[ℂ] S ℂ := (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ).comp W.subtype
  have hr : LinearMap.range ψ = W.map (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ) := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  rw [← hr]
  exact (LinearEquiv.ofInjective ψ fun _ _ h => Subtype.ext (homogeneousDecode_injective d h)).finrank_eq.symm

private theorem weight_one_eq_sum (e : Fin 8 →₀ ℕ) :
    Finsupp.weight (1 : Fin 8 → ℕ) e = ∑ i : Fin 8, e i := by
  simp [Finsupp.weight_apply, Finsupp.sum_fintype]

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_isHomogeneous (d : ℕ) (v : HomogPoly (K := ℂ) 8 d) :
    (homogeneousDecode 8 d v).IsHomogeneous d := fun e he => by
  by_contra hne
  have h0 : (homogeneousDecode 8 d v).coeff e = 0 :=
    coeff_homogeneousDecode_of_degree_ne v e fun h => hne (by rw [weight_one_eq_sum]; exact h)
  exact he h0

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem exists_decode_of_isHomogeneous {d : ℕ} {p : S ℂ} (hp : p.IsHomogeneous d) :
    ∃ v : HomogPoly (K := ℂ) 8 d, homogeneousDecode 8 d v = p := by
  refine ⟨fun α => p.coeff (expDegToFinsupp α), MvPolynomial.ext _ _ fun e => ?_⟩
  by_cases hdeg : ∑ i : Fin 8, e i = d
  · let α : OrderedExp 8 d := ⟨fun i => ⟨e i, by
      have := single_le_sum (f := fun j => e j) (fun _ _ => Nat.zero_le _) (mem_univ i); omega⟩, hdeg⟩
    have heq : expDegToFinsupp α = e := Finsupp.ext fun _ => rfl
    rw [← heq, coeff_homogeneousDecode]
  · rw [coeff_homogeneousDecode_of_degree_ne _ e hdeg]
    by_contra hne; exact hdeg (by rw [← weight_one_eq_sum]; exact hp (Ne.symm hne))

private theorem coeff_eq_zero_of_mem_squareIdeal {p : S ℂ} (hp : p ∈ squareIdeal ℂ)
    (e : Fin 8 →₀ ℕ) (he : ∀ j, e j ≤ 1) : p.coeff e = 0 := by
  let J : Ideal (S ℂ) :=
    { carrier := { q | ∀ e' : Fin 8 →₀ ℕ, (∀ j, e' j ≤ 1) → q.coeff e' = 0 }
      zero_mem' := fun _ _ => map_zero (lcoeff ℂ _)
      add_mem' := fun {a b} ha hb e' he' => by
        rw [show (a + b).coeff e' = a.coeff e' + b.coeff e' from map_add (lcoeff ℂ e') a b, ha e' he', hb e' he', add_zero]
      smul_mem' := fun r q hq e' he' => by
        rw [smul_eq_mul, coeff_mul]; refine sum_eq_zero fun ab hab => ?_
        have hb : ∀ j, ab.2 j ≤ 1 := fun j => by
          have hsum := congrArg (fun f : Fin 8 →₀ ℕ => f j) (Finset.mem_antidiagonal.mp hab)
          simp only [Finsupp.add_apply] at hsum; have := he' j; omega
        rw [hq ab.2 hb, mul_zero] }
  have hle : squareIdeal ℂ ≤ J := Ideal.span_le.mpr (by
    rintro _ ⟨j, rfl⟩ e' he'
    dsimp only; rw [X_pow_eq_monomial, coeff_monomial, ite_eq_right]
    intro h; have h1 := congrArg (fun f : Fin 8 →₀ ℕ => f j) h; simp at h1; have := he' j; omega)
  exact hle hp e he

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem decode_mem_squareIdeal_iff {d : ℕ} (v : HomogPoly (K := ℂ) 8 d) :
    homogeneousDecode 8 d v ∈ squareIdeal ℂ ↔ v ∈ Q (K := ℂ) 8 d := by
  constructor
  · intro hp α hα
    have hsf : ∀ j : Fin 8, (expDegToFinsupp α) j ≤ 1 := fun j => by
      have : isSquarefreeExp α := not_not.mp (mt mem_Q_monoms_iff.mpr hα)
      simpa [expDegToFinsupp] using this j
    have hz := coeff_eq_zero_of_mem_squareIdeal hp (expDegToFinsupp α) hsf
    rwa [coeff_homogeneousDecode] at hz
  · intro hv; simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
    refine Submodule.sum_mem _ fun α _ => ?_
    by_cases hα : α ∈ Q_monoms 8 d
    · obtain ⟨i, hi⟩ := inQ_of_mem_Q_monoms d hα
      have hle : Finsupp.single i 2 ≤ expDegToFinsupp α := fun j => by
        by_cases hj : j = i
        · subst hj; simpa [expDegToFinsupp, exponentVector] using hi
        · rw [Finsupp.single_eq_of_ne hj]; exact Nat.zero_le _
      rw [show monomial (expDegToFinsupp α) (v α) =
          monomial (expDegToFinsupp α - Finsupp.single i 2) (v α) * (X i : S ℂ) ^ 2 by
        rw [X_pow_eq_monomial, monomial_mul_monomial, mul_one, tsub_add_cancel_of_le hle]]
      exact (squareIdeal ℂ).mul_mem_left _ (square_mem_Q i)
    · rw [hv α hα, map_zero]; exact (squareIdeal ℂ).zero_mem

private theorem subsetPoly_eq_monomial (F : Finset (Fin 7)) :
    subsetPoly F = monomial (∑ j ∈ F, Finsupp.single j.succ 1) (1 : ℂ) := by
  classical induction F using Finset.induction_on with
  | empty => simp [subsetPoly, monomial_zero']
  | @insert j F hj ih => rw [subsetPoly, prod_insert hj, ← subsetPoly, ih, sum_insert hj, X, monomial_mul_monomial, one_mul]

private theorem adicExponent_zero (k : ℕ) (F : Finset (Fin 7)) : adicExponent k F 0 = k := by
  classical simp only [adicExponent, Finsupp.add_apply, Finsupp.single_eq_same]
  have : (∑ j ∈ F, Finsupp.single j.succ (1 : ℕ)) 0 = 0 := by
    induction F using Finset.induction_on with
    | empty => simp
    | @insert j F hj ih => rw [sum_insert hj, Finsupp.add_apply, Finsupp.single_eq_of_ne (Fin.succ_ne_zero j).symm, zero_add, ih]
  rw [this, add_zero]

private theorem adicExponent_succ (k : ℕ) (F : Finset (Fin 7)) (r : Fin 7) :
    adicExponent k F r.succ = if r ∈ F then 1 else 0 := by
  classical simp only [adicExponent, Finsupp.add_apply, Finsupp.single_eq_of_ne (Fin.succ_ne_zero r), zero_add]
  induction F using Finset.induction_on with
  | empty => simp
  | @insert j F hj ih =>
    rw [sum_insert hj, Finsupp.add_apply, ih]; by_cases hjr : j = r
    · subst hjr; simp [hj]
    · simp [Finsupp.single_eq_of_ne (fun h => hjr (Fin.succ_injective _ h.symm)), Ne.symm hjr]

private theorem coeff_toPoly_adic {d : ℕ} (x : StdPoly (d + 1)) (k : Fin (d + 2)) (M : Mon7 (d + 1 - k.val)) :
    (toPoly (d + 1) x).coeff (adicExponent k.val M.val) = x.1 k M := by
  have htp : toPoly (d + 1) x =
      (∑ k' : Fin (d + 2), ∑ M' : Mon7 (d + 1 - k'.val),
        x.1 k' M' • monomial (adicExponent k'.val M'.val) (1 : ℂ)) +
      ∑ b : Fin d, x.2 b • monomial (Finsupp.single 0 (d + 1 - (b.val + 2)) + Finsupp.single 1 (b.val + 2)) (1 : ℂ) := by
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly, mul_sum, mul_smul_comm,
      subsetPoly_eq_monomial, y0, y1, X_pow_eq_monomial, monomial_mul_monomial, one_mul, adicExponent]; rfl
  rw [htp, show ∀ a b : S ℂ, (a + b).coeff _ = a.coeff _ + b.coeff _ from fun a b => map_add (lcoeff ℂ _) a b,
    coeff_sum, coeff_sum]
  have hbin : ∑ b : Fin d, (x.2 b • monomial (Finsupp.single 0 (d + 1 - (b.val + 2)) + Finsupp.single 1 (b.val + 2)) (1 : ℂ)).coeff
      (adicExponent k.val M.val) = 0 := sum_eq_zero fun b _ => by
    rw [coeff_smul, coeff_monomial, ite_eq_right, smul_zero]; intro h
    have h1 := congrArg (fun f : Fin 8 →₀ ℕ => f 1) h
    change _ = adicExponent k.val M.val (0 : Fin 7).succ at h1
    rw [adicExponent_succ k.val M.val 0] at h1
    simp only [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne (by decide : (1 : Fin 8) ≠ 0), zero_add] at h1
    by_cases h0 : (0 : Fin 7) ∈ M.val <;> simp only [h0, ite_true, ite_false] at h1 <;> omega
  rw [hbin, add_zero, sum_eq_single k]
  · rw [coeff_sum, sum_eq_single M]
    · simp [coeff_monomial]
    · intro M' _ hM'; rw [coeff_smul, coeff_monomial, ite_eq_right, smul_zero]; intro h
      apply hM'; apply Subtype.ext; ext r; have := congrArg (fun f : Fin 8 →₀ ℕ => f r.succ) h
      simp only [adicExponent_succ] at this
      by_cases h1 : r ∈ M'.val <;> by_cases h2 : r ∈ M.val <;>
        simp only [h1, h2, ite_true, ite_false, iff_self] at this ⊢ <;> omega
    · simp
  · intro k' _ hk'; rw [coeff_sum]; exact sum_eq_zero fun M' _ => by
      rw [coeff_smul, coeff_monomial, ite_eq_right, smul_zero]; intro h
      have := congrArg (fun f : Fin 8 →₀ ℕ => f 0) h; simp only [adicExponent_zero] at this; exact hk' (Fin.ext this)
  · simp

private theorem toPoly_mem_squareIdeal_iff_sf_eq_zero {d : ℕ} (x : StdPoly (d + 1)) :
    toPoly (d + 1) x ∈ squareIdeal ℂ ↔ sf d x = 0 := by
  constructor
  · intro hp; apply Prod.ext
    · funext M; change x.1 0 M = 0; rw [← coeff_toPoly_adic x 0 M]
      exact coeff_eq_zero_of_mem_squareIdeal hp _ fun j => by
        induction j using Fin.cases with
        | zero => simp [adicExponent_zero]
        | succ r => simp [adicExponent_succ]; split_ifs <;> omega
    · funext M; change x.1 1 M = 0; rw [← coeff_toPoly_adic x 1 M]
      exact coeff_eq_zero_of_mem_squareIdeal hp _ fun j => by
        induction j using Fin.cases with
        | zero => simp [adicExponent_zero]
        | succ r => simp [adicExponent_succ]; split_ifs <;> omega
  · intro hsf
    have hx0 : x.1 0 = 0 := congrArg Prod.fst hsf; have hx1 : x.1 1 = 0 := congrArg Prod.snd hsf
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk]
    refine (squareIdeal ℂ).add_mem (Submodule.sum_mem _ fun k _ => ?_) (Submodule.sum_mem _ fun b _ => ?_)
    · by_cases hk0 : k = 0
      · subst hk0; rw [hx0, map_zero, mul_zero]; exact (squareIdeal ℂ).zero_mem
      · by_cases hk1 : k = 1
        · subst hk1; rw [hx1, map_zero, mul_zero]; exact (squareIdeal ℂ).zero_mem
        · have hk2 : 2 ≤ k.val := by
            have h0 : k.val ≠ 0 := fun h => hk0 (Fin.ext h)
            have h1 : k.val ≠ 1 := fun h => hk1 (Fin.ext (by simp [h, Nat.mod_eq_of_lt (show 1 < d + 2 by omega)]))
            omega
          have hp : (y0 : S ℂ) ^ k.val = (X 0 : S ℂ) ^ 2 * (y0 : S ℂ) ^ (k.val - 2) := by
            rw [y0, ← pow_add, Nat.add_sub_of_le hk2]
          rw [hp]; exact (squareIdeal ℂ).mul_mem_right _ ((squareIdeal ℂ).mul_mem_right _ (square_mem_Q 0))
    · rw [smul_eq_C_mul, pow_add]
      exact (squareIdeal ℂ).mul_mem_left _ ((squareIdeal ℂ).mul_mem_left _ ((squareIdeal ℂ).mul_mem_left _ (square_mem_Q 1)))

private theorem toPoly4_mem_stdNSubspace4_of_sf_eq_zero (x : StdPoly 4) (hx : sf 3 x = 0) :
    toPoly 4 x ∈ stdNSubspace 4 := by
  have hx0 : x.1 0 = 0 := congrArg Prod.fst hx; have hx1 : x.1 1 = 0 := congrArg Prod.snd hx
  have hmon_mem (e : Fin 8 →₀ ℕ) (he : (fun i => e i) ∈ N 4) : monomial e (1 : ℂ) ∈ stdNSubspace 4 := by
    have heq : expToFinsupp (fun i => e i) = e := Finsupp.equivFunOnFinite.symm_apply_apply e
    rw [← heq]; exact Submodule.subset_span ⟨fun i => e i, he, rfl⟩
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly, mul_sum, mul_smul_comm]
  refine (stdNSubspace 4).add_mem (Submodule.sum_mem _ fun k _ => ?_) (Submodule.sum_mem _ fun b _ => ?_)
  · by_cases hk : k.val < 2
    · rcases k with ⟨v, hv⟩; interval_cases v <;> simp [hx0, hx1]
    · refine Submodule.sum_mem _ fun M _ => (stdNSubspace 4).smul_mem _ ?_
      rw [subsetPoly_eq_monomial, y0, X_pow_eq_monomial, monomial_mul_monomial, one_mul]
      change monomial (adicExponent k.val M.val) (1 : ℂ) ∈ stdNSubspace 4
      apply hmon_mem; exact mem_N_iff.mpr
        ⟨by rw [Fin.sum_univ_succ]; simp only [adicExponent_zero, adicExponent_succ]; rw [sum_boole, Nat.cast_id]; simp [M.2]; omega,
         ⟨fun i => by change adicExponent k.val M.val i.succ.succ ≤ 1; rw [adicExponent_succ]; split_ifs <;> omega,
          fun h1 => by exfalso; change 2 ≤ adicExponent k.val M.val (0 : Fin 7).succ at h1; rw [adicExponent_succ] at h1; split_ifs at h1 <;> omega⟩,
         ⟨0, by dsimp only; rw [adicExponent_zero]; omega⟩⟩
  · refine (stdNSubspace 4).smul_mem _ ?_
    rw [y0, y1, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul_monomial, one_mul]
    apply hmon_mem; exact mem_N_iff.mpr
      ⟨by rw [Fin.sum_univ_eight]; simp; omega,
       ⟨fun i => by simp [zIndex_ne_zero, zIndex_ne_one],
        fun _ i => by simp [zIndex_ne_zero, zIndex_ne_one]⟩, ⟨1, by simp⟩⟩

private def split0Sq {k : ℕ} (f : SqFree8 ℂ (k + 1)) : SqFree7 (k + 1) × SqFree7 k :=
  (fun M => f ⟨M.val.map ⟨Fin.succ, Fin.succ_injective _⟩, by rw [card_map, M.2]⟩,
   fun M => f ⟨insert 0 (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩), by
     rw [card_insert_of_notMem (by simp), card_map, M.2]⟩)

private theorem split0Sq_Z8 {k : ℕ} (f : SqFree8 ℂ (k + 1)) :
    split0Sq (Z8 f) = raise8 k (split0Sq f) := by
  have hmul_succ (j : Fin 7) (g : SqFree8 ℂ (k + 1)) :
      split0Sq (mulVar8 j.succ g) = (SexticEightW54Lefschetz.mulVar j (split0Sq g).1,
        SexticEightW54Lefschetz.mulVar j (split0Sq g).2) := by
    apply Prod.ext <;> funext M <;> simp only [split0Sq, mulVar8, SexticEightW54Lefschetz.mulVar,
      LinearMap.coe_mk, AddHom.coe_mk]
    · by_cases hj : j ∈ M.val
      · have hj' : j.succ ∈ M.val.map ⟨Fin.succ, Fin.succ_injective _⟩ := mem_map.mpr ⟨j, hj, rfl⟩
        simp only [hj, hj', ↓reduceDIte]; congr 1; apply Subtype.ext
        ext x; induction x using Fin.cases with
        | zero => simp
        | succ r => simp [(Fin.succ_injective _).eq_iff]
      · have hj' : j.succ ∉ M.val.map ⟨Fin.succ, Fin.succ_injective _⟩ := by simpa using hj
        simp only [hj, hj', ↓reduceDIte]
    · by_cases hj : j ∈ M.val
      · have hj' : j.succ ∈ insert 0 (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩) :=
          mem_insert_of_mem (mem_map.mpr ⟨j, hj, rfl⟩)
        simp only [hj, hj', ↓reduceDIte]; congr 1; apply Subtype.ext
        ext x; induction x using Fin.cases with
        | zero => simp [(Fin.succ_ne_zero j).symm]
        | succ r => simp [Fin.succ_ne_zero, (Fin.succ_injective _).eq_iff]
      · have hj' : j.succ ∉ insert 0 (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩) := by simp [Fin.succ_ne_zero, hj]
        simp only [hj, hj', ↓reduceDIte]
  have hmul_zero (g : SqFree8 ℂ (k + 1)) : split0Sq (mulVar8 0 g) = (0, (split0Sq g).1) := by
    apply Prod.ext <;> funext M <;> simp only [split0Sq, mulVar8, LinearMap.coe_mk, AddHom.coe_mk, Pi.zero_apply]
    · simp [show (0 : Fin 8) ∉ M.val.map ⟨Fin.succ, Fin.succ_injective _⟩ by simp]
    · simp only [mem_insert_self, ↓reduceDIte]; congr 1; apply Subtype.ext
      change (insert 0 (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩)).erase 0 = M.val.map ⟨Fin.succ, Fin.succ_injective _⟩
      rw [erase_insert (by simp)]
  have hZ : Z8 f = mulVar8 0 f + ∑ j : Fin 7, mulVar8 j.succ f := by
    change ∑ i : Fin 8, mulVar8 i f = _; rw [Fin.sum_univ_succ]
  have hadd (a b : SqFree8 ℂ (k + 2)) : split0Sq (a + b) = split0Sq a + split0Sq b := rfl
  have hsum (g : Fin 7 → SqFree8 ℂ (k + 2)) : split0Sq (∑ j : Fin 7, g j) = ∑ j : Fin 7, split0Sq (g j) := by
    apply Prod.ext <;> funext M <;> simp [split0Sq, Prod.fst_sum, Prod.snd_sum, Finset.sum_apply]
  rw [hZ, hadd, hsum, hmul_zero]; simp_rw [hmul_succ]
  apply Prod.ext
  · change 0 + (∑ j : Fin 7, SexticEightW54Lefschetz.mulVar j (split0Sq f).1) = L' (split0Sq f).1; rw [zero_add]; rfl
  · rfl

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_single_monomial_eq {d : ℕ} (α : OrderedExp 8 d) (a : Exponent)
    (ha : exponentVector α = a) (v : HomogPoly (K := ℂ) 8 d)
    (hv : ∀ β, v β = if β = α then (1 : ℂ) else 0) :
    (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ) v =
    monomial (expToFinsupp a) (1 : ℂ) := by
  subst ha
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sum_eq_single α (fun β _ hne => by rw [hv β]; simp [hne]) (by simp), hv α]
  simp only [ite_true]
  exact congrArg (fun e => monomial e (1 : ℂ)) (Finsupp.ext fun i => rfl)

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_zero {d : ℕ} :
    (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ) 0 = 0 :=
  map_zero _

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem finite_decode_map {d : ℕ} (W : Submodule ℂ (HomogPoly (K := ℂ) 8 d)) :
    Module.Finite ℂ (W.map (homogeneousDecode 8 d : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] S ℂ)) := by
  have : Module.Finite ℂ (HomogPoly (K := ℂ) 8 d) :=
    Module.Finite.of_basis (Pi.basisFun ℂ (OrderedExp 8 d))
  exact Module.Finite.map _ _

private def rowCubicExp (i j : Fin 8) : OrderedExp 8 3 :=
  ⟨fun k => ⟨rowCubic i j k, by dsimp [rowCubic]; split_ifs <;> omega⟩, rowCubic_degree i j⟩

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_mem_stdNSubspace3 (t : HomogPoly (K := ℂ) 8 3)
    (ht : t ∈ coordinateSpace (K := ℂ) (stdNOrdered 3)) :
    homogeneousDecode 8 3 t ∈ stdNSubspace 3 := by
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
  refine Submodule.sum_mem _ fun β _ => ?_
  by_cases h0 : t β = 0; · simp [h0]
  · have hβstd : β ∈ stdNOrdered 3 := by by_contra hn; exact h0 (ht β hn)
    have hβN : (exponentVector β : Exponent) ∈ N 3 := mem_N_iff.mpr
      ⟨exponentVector_degree β, stdNOrdered_std 3 hβstd, inQ_of_mem_Q_monoms 3 (stdNOrdered_Q 3 hβstd)⟩
    rw [show expDegToFinsupp β = expToFinsupp (exponentVector β) from Finsupp.ext fun k => rfl,
      show monomial (expToFinsupp (exponentVector β)) (t β) = t β • monomial (expToFinsupp (exponentVector β)) (1 : ℂ) by
        rw [smul_monomial, smul_eq_mul, mul_one]]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨exponentVector β, hβN, rfl⟩)

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem homogeneousDecode_rowCubic (i j : Fin 8) :
    homogeneousDecode 8 3 (Pi.single (rowCubicExp i j) (1 : ℂ)) =
    (X j : S ℂ) * X i ^ 2 := by
  let α : OrderedExp 8 3 := rowCubicExp i j
  change homogeneousDecode 8 3 (Pi.single α (1 : ℂ)) = _
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sum_eq_single α (fun β _ hne => by rw [Pi.single_eq_of_ne hne, map_zero]) (by simp), Pi.single_eq_same,
    X_pow_eq_monomial, X, monomial_mul_monomial, one_mul]
  exact congrArg (fun e => monomial e (1 : ℂ)) (Finsupp.ext fun k => by
    change rowCubic i j k = ((Finsupp.single j 1 + Finsupp.single i 2 : Fin 8 →₀ ℕ) k)
    simp only [rowCubic, Finsupp.add_apply, Finsupp.single_apply, add_comm, eq_comm])

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem rowCubic_sub_mem_fullPolyIdeal (D' : SaturatedTheoremKData 8 66) (i j : Fin 8)
    (p t : HomogPoly (K := ℂ) 8 3) (hp : p ∈ D'.fullI 3)
    (hpt : ∀ β, (p + t) β = if β = rowCubicExp i j then (1 : ℂ) else 0) :
    (X j : S ℂ) * X i ^ 2 - homogeneousDecode 8 3 t ∈ fullPolyIdeal D'.fullI D'.fullGraded := by
  have hrc : (homogeneousDecode 8 3 : HomogPoly (K := ℂ) 8 3 →ₗ[ℂ] S ℂ) (p + t) = (X j : S ℂ) * X i ^ 2 := by
    rw [show p + t = Pi.single (rowCubicExp i j) (1 : ℂ) from funext fun β => by
      rw [hpt β, Pi.single_apply]]
    exact homogeneousDecode_rowCubic i j
  rw [← hrc, map_add, add_sub_cancel_right, fullPolyIdeal_realizes]
  exact hp

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem coeff_homogeneousDecode_sfExp4 (w : HomogPoly (K := ℂ) 8 4) (S8 : Mon8 4) :
    (homogeneousDecode 8 4 w).coeff (expDegToFinsupp (Cactus.sfExp S8)) = sfProj8 4 w S8 :=
  coeff_homogeneousDecode w (Cactus.sfExp S8)

private theorem single_mem_coordinateSpace_stdNOrdered {d : ℕ} {α : OrderedExp 8 d}
    (hns : ∃ i, 2 ≤ exponentVector α i) (hstd : standard (exponentVector α)) :
    (Pi.single α (1 : ℂ) : HomogPoly (K := ℂ) 8 d) ∈ coordinateSpace (K := ℂ) (stdNOrdered d) :=
  fun β hβ => Pi.single_eq_of_ne (fun h => by subst h; exact hβ (mem_stdNOrdered_of d (mem_Q_monoms_of_inQ d hns) hstd)) 1

private theorem single_mem_Q_of_inQ {d : ℕ} {α : OrderedExp 8 d}
    (hns : ∃ i, 2 ≤ exponentVector α i) :
    (Pi.single α (1 : ℂ) : HomogPoly (K := ℂ) 8 d) ∈ Q (K := ℂ) 8 d :=
  fun β hβ => Pi.single_eq_of_ne (fun h => by subst h; exact hβ (mem_Q_monoms_of_inQ d hns)) 1

/-- **W49+W54 End-to-End Exclusion at `M₄ = 32`**. -/
private theorem chart82_M4_eq_32_excluded (D' : SaturatedTheoremKData 8 66)
    (hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3)
    (hM4 : moduleDimension8 D' 4 = 32) : False := by
  classical
  let I0 : Ideal (S ℂ) := fullPolyIdeal D'.fullI D'.fullGraded
  have hK4_bot : (D'.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊓ coordinateSpace (K := ℂ) (stdNOrdered 4) = ⊥ := by
    have h := finrank_inf_stdNOrdered D' hsplit3 (by decide : 3 ≤ 4)
    rw [w49_standard_counts.2.1, hM4] at h; exact Submodule.finrank_eq_zero.mp (by omega)
  have hno_del4 : ∀ p : S ℂ, p ∈ I0 → p ∈ stdNSubspace 4 → p = 0 := fun p hpI hpN => by
    have hdec : ∃ v : HomogPoly (K := ℂ) 8 4, homogeneousDecode 8 4 v = p ∧
        v ∈ coordinateSpace (K := ℂ) (stdNOrdered 4) := by
      refine Submodule.span_induction ?_ ⟨0, map_zero _, Submodule.zero_mem _⟩
        (by rintro _ _ _ _ ⟨v1, rfl, h1⟩ ⟨v2, rfl, h2⟩; exact ⟨v1 + v2, map_add _ _ _, (coordinateSpace _).add_mem h1 h2⟩)
        (by rintro c _ _ ⟨v, rfl, h1⟩; exact ⟨c • v, map_smul _ _ _, (coordinateSpace _).smul_mem c h1⟩) hpN
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨hsum, hstd, hns⟩ := mem_N_iff.mp (Finset.mem_coe.mp ha)
      let α : OrderedExp 8 4 := ⟨fun i => ⟨a i, by have := single_le_sum (f := a) (fun _ _ => Nat.zero_le _) (mem_univ i); omega⟩, hsum⟩
      exact ⟨Pi.single α (1 : ℂ),
        homogeneousDecode_single_monomial_eq α a rfl (Pi.single α (1 : ℂ)) (fun β => by
          by_cases h : β = α <;> simp [h]),
        single_mem_coordinateSpace_stdNOrdered hns hstd⟩
    obtain ⟨v, rfl, hvS⟩ := hdec
    have hvI : v ∈ D'.fullI 4 := (fullPolyIdeal_realizes D'.fullI D'.fullGraded 4 v).mp hpI
    have hvQ : v ∈ Q (K := ℂ) 8 4 := fun α hα => hvS α fun h => hα (stdNOrdered_Q 4 h)
    have hv0 : v = 0 := (Submodule.mem_bot ℂ).mp (hK4_bot ▸ ⟨⟨hvI, hvQ⟩, hvS⟩)
    rw [hv0]; exact homogeneousDecode_zero
  have hex_tail : ∀ i j : Fin 8, ∃ t : S ℂ, t ∈ stdNSubspace 3 ∧ (X j : S ℂ) * X i ^ 2 - t ∈ I0 := fun i j => by
    have hvQ : (Pi.single (rowCubicExp i j) (1 : ℂ) : HomogPoly (K := ℂ) 8 3) ∈ Q (K := ℂ) 8 3 :=
      single_mem_Q_of_inQ ⟨i, by simp [exponentVector, rowCubicExp, rowCubic]⟩
    rw [← hsplit3, Submodule.mem_sup] at hvQ; obtain ⟨p, hp, t, ht, hpt⟩ := hvQ
    exact ⟨homogeneousDecode 8 3 t, homogeneousDecode_mem_stdNSubspace3 t ht,
      rowCubic_sub_mem_fullPolyIdeal D' i j p t hp (fun β => by
        rw [hpt]; by_cases h : β = rowCubicExp i j <;> simp [h])⟩
  choose tail0 htail0_mem htail0_I using fun i : Fin 6 => hex_tail (zIndex i) 0
  choose tail1 htail1_mem htail1_I using fun i : Fin 6 => hex_tail (zIndex i) 1
  choose tailZ htailZ_mem htailZ_I using fun j i : Fin 6 => hex_tail (zIndex i) (zIndex j)
  choose tailH htailH_mem htailH_I using fun i : Fin 6 => hex_tail 1 (zIndex i)
  have hK3_le_I0 : Submodule.span ℂ
      (Set.range (fun i => y0 * z i ^ 2 - tail0 i) ∪ Set.range (fun i => y1 * z i ^ 2 - tail1 i) ∪
       Set.range (fun ji : Fin 6 × Fin 6 => z ji.1 * z ji.2 ^ 2 - tailZ ji.1 ji.2) ∪
       Set.range (fun i => y1 ^ 2 * z i - tailH i)) ≤ I0.restrictScalars ℂ :=
    Submodule.span_le.mpr fun _ hx => by
      rcases hx with (((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨⟨j, i⟩, rfl⟩) | ⟨i, rfl⟩)
      · exact htail0_I i
      · exact htail1_I i
      · exact htailZ_I j i
      · simpa [y1, z, mul_comm] using htailH_I i
  let M : MarkedM432Chart :=
    { tail0 := tail0, tail1 := tail1, tailZ := tailZ, tailH := tailH
      tail0_mem := htail0_mem, tail1_mem := htail1_mem, tailZ_mem := htailZ_mem, tailH_mem := htailH_mem
      no_quartic_deletion := fun p hp hpN4 =>
        hno_del4 p ((iSup_le fun j => Submodule.map_le_iff_le_comap.mpr fun q hq =>
          I0.mul_mem_left (X j) (hK3_le_I0 hq) : deg1Mul _ ≤ I0.restrictScalars ℂ) hp) hpN4 }
  have hK3 : M.cubicSpace ≤ I0.restrictScalars ℂ := hK3_le_I0
  obtain ⟨⟨lam, u, v⟩, ⟨huv, hM, _, hfam_eq⟩, _⟩ := marked_m4_32_chart_eq_familyIdeal M
  have hfam_le_I0 : ∀ d, 3 ≤ d → ∀ f : S ℂ, f.IsHomogeneous d → f ∈ familyIdeal lam u v → f ∈ I0 :=
    fun d hd f hf hmem => (Ideal.span_le.mpr fun x hx => hK3 hx) ((hfam_eq d hd f hf).mpr hmem)
  let V : Submodule ℂ (S ℂ) := (D'.fullI 4).map (homogeneousDecode 8 4)
  have hV_I : V ≤ I0.restrictScalars ℂ := by rintro _ ⟨w, hw, rfl⟩; exact (fullPolyIdeal_realizes D'.fullI D'.fullGraded 4 w).mpr hw
  have hV_hom : V ≤ homogeneousSubmodule (Fin 8) ℂ 4 := by rintro _ ⟨w, _, rfl⟩; exact homogeneousDecode_isHomogeneous 4 w
  have hV_ker : V ⊓ LinearMap.ker (normalForm4 lam u v) = V ⊓ (squareIdeal ℂ).restrictScalars ℂ := by
    apply le_antisymm
    · rintro p ⟨hpV, hp0⟩
      exact ⟨hpV, familyIdeal_le_Q lam u v huv ((normalForm4_eq_zero_iff lam u v huv (hV_hom hpV)).mp hp0)⟩
    · rintro p ⟨hpV, hpQ⟩
      refine ⟨hpV, (normalForm4_eq_zero_iff lam u v huv (hV_hom hpV)).mpr ?_⟩
      let x := normalForm4 lam u v p
      have hcongr := toPoly4_normalForm4_sub_mem lam u v huv (hV_hom hpV)
      have hrQ : toPoly 4 x ∈ squareIdeal ℂ := by simpa using (squareIdeal ℂ).add_mem (familyIdeal_le_Q lam u v huv hcongr) hpQ
      have hrN4 : toPoly 4 x ∈ stdNSubspace 4 := toPoly4_mem_stdNSubspace4_of_sf_eq_zero x ((toPoly_mem_squareIdeal_iff_sf_eq_zero x).mp hrQ)
      have hrI0 : toPoly 4 x ∈ I0 := by
        simpa using I0.add_mem (hfam_le_I0 4 (by decide) _ ((toPoly_isHomogeneous 4 x).sub (hV_hom hpV)) hcongr) (hV_I hpV)
      rw [hno_del4 _ hrI0 hrN4, zero_sub] at hcongr; exact (familyIdeal lam u v).neg_mem_iff.mp hcongr
  have hH1 : Module.finrank ℂ (V.map (normalForm4 lam u v)) = 36 := by
    have hfinV : FiniteDimensional ℂ V := finite_decode_map (D'.fullI 4)
    have hrn := ((normalForm4 lam u v).comp V.subtype).finrank_range_add_finrank_ker
    have hr : LinearMap.range ((normalForm4 lam u v).comp V.subtype) = V.map (normalForm4 lam u v) := by
      rw [LinearMap.range_comp, Submodule.range_subtype]
    have hk : LinearMap.ker ((normalForm4 lam u v).comp V.subtype) =
        (V ⊓ LinearMap.ker (normalForm4 lam u v)).comap V.subtype := by ext ⟨x, _⟩; simp
    rw [hr, hk, (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq, hV_ker] at hrn
    have hV_dim : Module.finrank ℂ V = Module.finrank ℂ (D'.fullI 4) := finrank_decode_map (D'.fullI 4)
    have hVQ_eq : V ⊓ (squareIdeal ℂ).restrictScalars ℂ = (D'.fullI 4 ⊓ Q (K := ℂ) 8 4).map (homogeneousDecode 8 4) := by
      ext p; constructor
      · rintro ⟨⟨w, hwI, rfl⟩, hwQ⟩; exact ⟨w, ⟨hwI, (decode_mem_squareIdeal_iff w).mp hwQ⟩, rfl⟩
      · rintro ⟨w, ⟨hwI, hwQ⟩, rfl⟩; exact ⟨⟨w, hwI, rfl⟩, (decode_mem_squareIdeal_iff w).mpr hwQ⟩
    have hVQ_dim : Module.finrank ℂ (V ⊓ (squareIdeal ℂ).restrictScalars ℂ : Submodule ℂ (S ℂ)) =
        Module.finrank ℂ (D'.fullI 4 ⊓ Q (K := ℂ) 8 4 : Submodule ℂ (HomogPoly (K := ℂ) 8 4)) := by
      rw [hVQ_eq]; exact finrank_decode_map _
    have hsf4 := ((sfProj8 4).comp (D'.fullI 4).subtype).finrank_range_add_finrank_ker
    have hsf_r : LinearMap.range ((sfProj8 4).comp (D'.fullI 4).subtype) = (D'.fullI 4).map (sfProj8 4) := by
      rw [LinearMap.range_comp, Submodule.range_subtype]
    have hsf_k : LinearMap.ker ((sfProj8 4).comp (D'.fullI 4).subtype) =
        (D'.fullI 4 ⊓ Q (K := ℂ) 8 4).comap (D'.fullI 4).subtype := by ext ⟨w, _⟩; simp [← ker_sfProj8 4]
    rw [hsf_r, hsf_k, (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq] at hsf4
    have hb4 : Module.finrank ℂ ((D'.fullI 4).map (sfProj8 4)) = 36 := by
      change SexticEightW47FourLayerAlgebraic.idealDimension8 D' 4 = 36
      rw [← idealDimension8_eq_sfProj8_finrank D' 4, (extracted_rank66_full_balance D').2.1, hM4]
    omega
  have hH2 : Function.Injective ((sf 3).comp (V.map (normalForm4 lam u v)).subtype) := by
    rw [injective_iff_map_eq_zero]; rintro ⟨x, ⟨p, hpV, rfl⟩⟩ hsf0
    apply Subtype.ext; change normalForm4 lam u v p = 0
    have hcongr := toPoly4_normalForm4_sub_mem lam u v huv (hV_hom hpV)
    have hpQ : p ∈ squareIdeal ℂ := by
      simpa using (squareIdeal ℂ).sub_mem ((toPoly_mem_squareIdeal_iff_sf_eq_zero _).mpr hsf0) (familyIdeal_le_Q lam u v huv hcongr)
    exact (show p ∈ V ⊓ LinearMap.ker (normalForm4 lam u v) by rw [hV_ker]; exact ⟨hpV, hpQ⟩).2
  have hH3 : ∀ f : V.map (normalForm4 lam u v), raiseSquare8 3 (sf 3 f) = 0 := by
    rintro ⟨x, ⟨p, ⟨w, hwI, rfl⟩, rfl⟩⟩
    have hdiffQ : toPoly 4 (normalForm4 lam u v (homogeneousDecode 8 4 w)) - homogeneousDecode 8 4 w ∈ squareIdeal ℂ :=
      familyIdeal_le_Q lam u v huv (toPoly4_normalForm4_sub_mem lam u v huv (homogeneousDecode_isHomogeneous 4 w))
    have hcoeff_eq : ∀ (k : Fin 5) (hk : k.val ≤ 1) (M : Mon7 (4 - k.val)),
        (normalForm4 lam u v (homogeneousDecode 8 4 w)).1 k M =
          sfProj8 4 w ⟨(if k.val = 1 then {0} else ∅) ∪ M.val.map ⟨Fin.succ, Fin.succ_injective _⟩, by
            have hdisj : Disjoint (if k.val = 1 then ({0} : Finset (Fin 8)) else ∅)
                (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩) := disjoint_left.mpr fun a ha hm => by
              obtain ⟨r, _, rfl⟩ := mem_map.mp hm; split_ifs at ha <;> simp at ha
            rw [card_union_of_disjoint hdisj, card_map, M.2]; rcases k with ⟨kv, _⟩; interval_cases kv <;> simp⟩ := by
      intro k hk M
      let S8 : Mon8 4 := ⟨(if k.val = 1 then {0} else ∅) ∪ M.val.map ⟨Fin.succ, Fin.succ_injective _⟩, by
        have hdisj : Disjoint (if k.val = 1 then ({0} : Finset (Fin 8)) else ∅)
            (M.val.map ⟨Fin.succ, Fin.succ_injective _⟩) := disjoint_left.mpr fun a ha hm => by
          obtain ⟨r, _, rfl⟩ := mem_map.mp hm; split_ifs at ha <;> simp at ha
        rw [card_union_of_disjoint hdisj, card_map, M.2]; rcases k with ⟨kv, _⟩; interval_cases kv <;> simp⟩
      have heq_e : expDegToFinsupp (Cactus.sfExp S8) = adicExponent k.val M.val := by
        ext i; induction i using Fin.cases with
        | zero => rw [adicExponent_zero]; simp only [expDegToFinsupp, Cactus.sfExp, S8, mem_union, mem_map]; rcases k with ⟨kv, _⟩; interval_cases kv <;> simp
        | succ r =>
          rw [adicExponent_succ]; simp only [expDegToFinsupp, Cactus.sfExp, S8, mem_union, mem_map]
          have h0 : r.succ ∉ (if k.val = 1 then ({0} : Finset (Fin 8)) else ∅) := by split_ifs <;> simp [Fin.succ_ne_zero]
          simp [h0]
      have hdiff0 := coeff_eq_zero_of_mem_squareIdeal hdiffQ (adicExponent k.val M.val) fun j => by
        rw [← heq_e]; change (if j ∈ S8.1 then 1 else 0) ≤ 1; split_ifs <;> omega
      have hdec_c : (homogeneousDecode 8 4 w).coeff (adicExponent k.val M.val) = sfProj8 4 w S8 := by
        rw [← heq_e]; exact coeff_homogeneousDecode_sfExp4 w S8
      rw [show (toPoly 4 _ - homogeneousDecode 8 4 w).coeff _ = (toPoly 4 _).coeff _ - (homogeneousDecode 8 4 w).coeff _ from
        map_sub (lcoeff ℂ _) _ _, coeff_toPoly_adic, hdec_c] at hdiff0
      exact sub_eq_zero.mp hdiff0
    have hsplit_eq : sf 3 (normalForm4 lam u v (homogeneousDecode 8 4 w)) = split0Sq (sfProj8 4 w) := by
      apply Prod.ext
      · funext M; change (normalForm4 lam u v (homogeneousDecode 8 4 w)).1 0 M = _
        rw [hcoeff_eq 0 (by decide) M]; exact congrArg (sfProj8 4 w) (Subtype.ext (by simp))
      · funext M; change (normalForm4 lam u v (homogeneousDecode 8 4 w)).1 1 M = _
        rw [hcoeff_eq 1 (by decide) M]; exact congrArg (sfProj8 4 w) (Subtype.ext (by simp [singleton_union]))
    rw [hsplit_eq]; change raise8 4 (raise8 3 (split0Sq (sfProj8 4 w))) = 0
    rw [← split0Sq_Z8, ← split0Sq_Z8]
    change split0Sq (Z8sq (sfProj8 4 w)) = 0
    rw [saturated_map_sfProj8_le_E4 D' ⟨w, hwI, rfl⟩]; rfl
  have hH4 : Module.finrank ℂ
      (((I0.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ).map
        (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap) ≤ 17 := by
    let π := (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap
    let Q5 : Submodule ℂ (S ℂ) := homogeneousSubmodule (Fin 8) ℂ 5 ⊓ (squareIdeal ℂ).restrictScalars ℂ
    let W0 : Submodule ℂ (S ℂ) := (I0.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓ (squareIdeal ℂ).restrictScalars ℂ
    have hQ5_eq : Q5 = (Q (K := ℂ) 8 5).map (homogeneousDecode 8 5) := by
      ext p; constructor
      · rintro ⟨hp5, hpQ⟩; obtain ⟨w, rfl⟩ := exists_decode_of_isHomogeneous hp5; exact ⟨w, (decode_mem_squareIdeal_iff w).mp hpQ, rfl⟩
      · rintro ⟨w, hwQ, rfl⟩; exact ⟨homogeneousDecode_isHomogeneous 5 w, (decode_mem_squareIdeal_iff w).mpr hwQ⟩
    have hW0_eq : W0 = (D'.fullI 5 ⊓ Q (K := ℂ) 8 5).map (homogeneousDecode 8 5) := by
      ext p; constructor
      · rintro ⟨⟨hpI, hp5⟩, hpQ⟩; obtain ⟨w, rfl⟩ := exists_decode_of_isHomogeneous hp5
        exact ⟨w, ⟨(fullPolyIdeal_realizes D'.fullI D'.fullGraded 5 w).mp hpI, (decode_mem_squareIdeal_iff w).mp hpQ⟩, rfl⟩
      · rintro ⟨w, ⟨hwI, hwQ⟩, rfl⟩
        exact ⟨⟨(fullPolyIdeal_realizes D'.fullI D'.fullGraded 5 w).mpr hwI, homogeneousDecode_isHomogeneous 5 w⟩, (decode_mem_squareIdeal_iff w).mpr hwQ⟩
    have hfinQ5 : FiniteDimensional ℂ Q5 := by rw [hQ5_eq]; exact finite_decode_map _
    have hfinW0 : FiniteDimensional ℂ W0 := by rw [hW0_eq]; exact finite_decode_map _
    have hW0_le_Q5 : W0 ≤ Q5 := fun _ ⟨⟨_, h5⟩, hQ⟩ => ⟨h5, hQ⟩
    have hker_le_W0 : LinearMap.ker (π.comp Q5.subtype) ≤ W0.comap Q5.subtype := by
      rintro ⟨p, hp5, hpQ⟩ hker
      exact ⟨⟨hfam_le_I0 5 (by decide) p hp5 (Ideal.Quotient.eq_zero_iff_mem.mp hker), hp5⟩, hpQ⟩
    have hQ5_map_le : Q5.map π ≤ (LinearMap.ker (sf 4)).map (π.comp (toPoly 5)) := by
      rintro _ ⟨p, ⟨hp5, hpQ⟩, rfl⟩
      obtain ⟨q, hq⟩ := reducePoly_mem_range_toPoly lam u v hp5
      have hcongr := reducePoly_congr lam u v huv p; rw [← hq] at hcongr
      have hqQ : toPoly 5 q ∈ squareIdeal ℂ := by simpa using (squareIdeal ℂ).add_mem (familyIdeal_le_Q lam u v huv hcongr) hpQ
      exact ⟨q, (toPoly_mem_squareIdeal_iff_sf_eq_zero q).mp hqQ, (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr hcongr⟩
    have hker_sf4_dim : Module.finrank ℂ (LinearMap.ker (sf 4)) ≤ 68 := by
      have hfin_adic : Module.finrank ℂ (Adic 5) = 120 := by
        change Module.finrank ℂ (∀ k : Fin 6, SqFree7 (5 - k.val)) = 120
        rw [Module.finrank_pi_fintype]
        simp_rw [finrank_SqFree7]
        rw [Fin.sum_univ_six]; decide
      have hfin_std5 : Module.finrank ℂ (StdPoly 5) = 124 := by
        simp only [StdPoly, Module.finrank_prod, hfin_adic, Module.finrank_pi, Fintype.card_fin]
      have hsf_surj : Function.Surjective (sf 4) := fun ⟨a, b⟩ => ⟨(Fin.cases a (Fin.cases b fun _ => 0), 0), rfl⟩
      have hrn := LinearMap.finrank_range_add_finrank_ker (sf 4)
      rw [LinearMap.range_eq_top.mpr hsf_surj, finrank_top, hfin_std5] at hrn
      have hfin_sf : Module.finrank ℂ (SexticEightW54ChartClosure.SqFree8 5) = 56 := by
        simp only [SexticEightW54ChartClosure.SqFree8, Module.finrank_prod, finrank_SqFree7]; decide
      rw [hfin_sf] at hrn; omega
    have hQ5_map_dim : Module.finrank ℂ (Q5.map π) ≤ 68 :=
      (Submodule.finrank_mono hQ5_map_le).trans ((Submodule.finrank_map_le _ _).trans hker_sf4_dim)
    have hQ5_rn := (π.comp Q5.subtype).finrank_range_add_finrank_ker
    have hW0_rn := (π.comp W0.subtype).finrank_range_add_finrank_ker
    have hker_eq : Module.finrank ℂ (LinearMap.ker (π.comp W0.subtype)) =
        Module.finrank ℂ (LinearMap.ker (π.comp Q5.subtype)) :=
      ({ toFun := fun x => ⟨⟨x.1.1, hW0_le_Q5 x.1.2⟩, x.2⟩
         invFun := fun y => ⟨⟨y.1.1, hker_le_W0 y.2⟩, y.2⟩
         map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl
         left_inv := fun _ => rfl, right_inv := fun _ => rfl } :
        LinearMap.ker (π.comp W0.subtype) ≃ₗ[ℂ] LinearMap.ker (π.comp Q5.subtype)).finrank_eq
    have hQ5_dim : Module.finrank ℂ Q5 = Module.finrank ℂ (Q (K := ℂ) 8 5) := by rw [hQ5_eq]; exact finrank_decode_map _
    have hW0_dim : Module.finrank ℂ W0 = Module.finrank ℂ (D'.fullI 5 ⊓ Q (K := ℂ) 8 5 : Submodule ℂ (HomogPoly (K := ℂ) 8 5)) := by
      rw [hW0_eq]; exact finrank_decode_map _
    have hquot5 := ((D'.fullI 5).comap (Q (K := ℂ) 8 5).subtype).finrank_quotient_add_finrank
    have hcom5 : Module.finrank ℂ ((D'.fullI 5).comap (Q (K := ℂ) 8 5).subtype) =
        Module.finrank ℂ (D'.fullI 5 ⊓ Q (K := ℂ) 8 5 : Submodule ℂ (HomogPoly (K := ℂ) 8 5)) := by
      have he : (D'.fullI 5).comap (Q (K := ℂ) 8 5).subtype =
          (D'.fullI 5 ⊓ Q (K := ℂ) 8 5).comap (Q (K := ℂ) 8 5).subtype := by ext p; exact (and_iff_left p.property).symm
      rw [he]; exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
    rw [hcom5] at hquot5; change moduleDimension8 D' 5 + _ = _ at hquot5
    have hb4_36 : 35 ≤ SexticEightW47FourLayerAlgebraic.idealDimension8 D' 4 := by
      rw [← idealDimension8_eq_sfProj8_finrank D' 4, (extracted_rank66_full_balance D').2.1, hM4]; omega
    have hb5_45 : 45 ≤ SexticEightW46QBound.idealDimension8 D' 5 := by
      rw [idealDimension8_eq_sfProj8_finrank D' 5]; exact saturated_b5_ge_45_of_b4_ge_35 D' hb4_36
    have hM5_ge : 55 ≤ moduleDimension8 D' 5 := by have := (extracted_rank66_full_balance D').2.2.1; omega
    rw [LinearMap.range_comp, Submodule.range_subtype] at hQ5_rn hW0_rn; rw [hker_eq] at hW0_rn
    change Module.finrank ℂ (W0.map π) ≤ 17
    omega
  exact w49_chart_excluded_in_quotient M I0
    (fun p hp d => fullPolyIdeal_homogeneousComponent_mem D'.fullI D'.fullGraded hp d)
    hK3 lam u v huv hM V hV_I hV_hom hH1 hH2 hH3 hH4

private theorem image_stdNOrdered_subset_Q {d : ℕ} (p : Equiv.Perm (Fin 8)) :
    (stdNOrdered d).image (permuteExponent p d) ⊆ Q_monoms 8 d := by
  classical
  intro α hα; obtain ⟨β, hβ, rfl⟩ := mem_image.mp hα
  rw [← permuteExponent_Q_monoms p]; exact mem_image.mpr ⟨β, stdNOrdered_Q d hβ, rfl⟩

private theorem mem_image_stdNOrdered_imp {d : ℕ} (p : Equiv.Perm (Fin 8)) {α : OrderedExp 8 d}
    (h : α ∈ (stdNOrdered d).image (permuteExponent p d)) :
    ∃ β : OrderedExp 8 d, (∃ i, 2 ≤ exponentVector β i) ∧ standard (exponentVector β) ∧
      permuteExponent p d β = α := by
  classical
  obtain ⟨β, hβ, rfl⟩ := mem_image.mp h
  exact ⟨β, inQ_of_mem_Q_monoms d (stdNOrdered_Q d hβ), stdNOrdered_std d hβ, rfl⟩

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem permuteExponent_symm_apply {d : ℕ} (p : Equiv.Perm (Fin 8)) (β : OrderedExp 8 d) :
    permuteExponent p.symm d (permuteExponent p d β) = β :=
  Subtype.ext (funext fun i => by simp [permuteExponent])

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem exponentVector_permuteExponent {d : ℕ} (p : Equiv.Perm (Fin 8)) (β : OrderedExp 8 d) (i : Fin 8) :
    exponentVector (permuteExponent p.symm d β) (p.symm i) = exponentVector β i := by
  simp [exponentVector, permuteExponent]

private theorem coordinateSpace_image_stdNOrdered_le_Q {d : ℕ} (p : Equiv.Perm (Fin 8)) :
    coordinateSpace (K := ℂ) ((stdNOrdered d).image (permuteExponent p d)) ≤ Q (K := ℂ) 8 d :=
  fun _ hv α hα => hv α fun h => hα (image_stdNOrdered_subset_Q p h)

private theorem image_symm_image_stdNOrdered {d : ℕ} (p : Equiv.Perm (Fin 8)) :
    ((stdNOrdered d).image (permuteExponent p d)).image (permuteExponent p.symm d) = stdNOrdered d := by
  classical
  ext α; simp only [mem_image]
  exact ⟨fun ⟨_, ⟨β, hβ, rfl⟩, h⟩ => by rwa [← h, permuteExponent_symm_apply p β],
    fun hα => ⟨permuteExponent p d α, ⟨α, hα, rfl⟩, permuteExponent_symm_apply p α⟩⟩

private theorem permute_split3_of_chart82 (D : SaturatedTheoremKData 8 66) (p : Equiv.Perm (Fin 8))
    (hpG : cubicGraph8 D = canonicalChart82Graph.image fun e => (p e.1, p e.2)) :
    (permuteData8 p.symm D).fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3 := by
  have hP3_disj : Disjoint (D.fullI 3) (coordinateSpace (K := ℂ) ((stdNOrdered 3).image (permuteExponent p 3))) := by
    rw [disjoint_iff]; apply le_antisymm ?_ bot_le; intro v hv; change v = 0; by_contra hv0
    obtain ⟨α, hα0, hmax⟩ := exists_leading_coordinate v hv0
    obtain ⟨β, ⟨i, hi⟩, hβstd, rfl⟩ := mem_image_stdNOrdered_imp p (by by_contra hn; exact hα0 (hv.2 α hn))
    obtain ⟨j, hj⟩ := exists_arc_divisor (exponentVector β) (by rw [exponentVector_degree]) i hi
    have hrc : rowCubic i j = exponentVector β :=
      eq_of_le_of_degree_eq hj ((rowCubic_degree i j).trans (exponentVector_degree β).symm)
    have hij_can : (i, j) ∈ canonicalChart82Graph := by
      simp only [canonicalChart82Graph, fullRow8, mem_union, mem_image, mem_univ, true_and, mem_insert, mem_singleton]
      by_cases hi0 : i = 0; · exact Or.inl ⟨j, Prod.ext hi0.symm rfl⟩
      · by_cases hi1 : i = 1
        · subst hi1; by_cases hj0 : j = 0; · exact Or.inr (Or.inl (Prod.ext rfl hj0))
          · by_cases hj1 : j = 1; · exact Or.inr (Or.inr (Prod.ext rfl hj1))
            · exfalso; have := hβstd.2 (by rw [← hrc]; simp [rowCubic]) ⟨j.val - 2, by omega⟩
              have hzj : zIndex ⟨j.val - 2, by omega⟩ = j := Fin.ext (by simp [zIndex]; omega)
              rw [hzj, ← hrc] at this; simp [rowCubic, hj1] at this
        · exfalso; have := hβstd.1 ⟨i.val - 2, by omega⟩
          have hzi : zIndex ⟨i.val - 2, by omega⟩ = i := Fin.ext (by simp [zIndex]; omega)
          rw [hzi, ← hrc] at this; simp [rowCubic] at this; omega
    have hpij : (p i, p j) ∈ cubicGraph8 D := by rw [hpG]; exact mem_image.mpr ⟨(i, j), hij_can, rfl⟩
    have hexp_eq : exponentVector (permuteExponent p 3 β) = rowCubic (p i) (p j) := funext fun k => by
      change exponentVector β (p.symm k) = rowCubic (p i) (p j) k; rw [← hrc]; simp [rowCubic, Equiv.symm_apply_eq]
    exact (mem_cubicGraph8 D (p i) (p j)).mp hpij
      ⟨3, permuteExponent p 3 β, (mem_leadingIndices (D.fullI 3) _).mpr ⟨v, hv.1, hα0, hmax⟩, hexp_eq⟩
  have hP3_sup : D.fullI 3 ⊔ coordinateSpace (K := ℂ) ((stdNOrdered 3).image (permuteExponent p 3)) = Q (K := ℂ) 8 3 := by
    apply Submodule.eq_of_le_of_finrank_le
      (sup_le (extracted_cubic_le_Q_eight D) (coordinateSpace_image_stdNOrdered_le_Q p))
    have hsup := Submodule.finrank_sup_add_finrank_inf_eq (D.fullI 3)
      (coordinateSpace (K := ℂ) ((stdNOrdered 3).image (permuteExponent p 3)))
    have hP3_dim : Module.finrank ℂ (coordinateSpace (K := ℂ) ((stdNOrdered 3).image (permuteExponent p 3))) = 10 := by
      rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace,
        card_image_of_injective _ (permuteExponent p 3).injective, stdNOrdered_card, w49_standard_counts.1]
    have hquot := ((D.fullI 3).comap (Q (K := ℂ) 8 3).subtype).finrank_quotient_add_finrank
    have hI3_eq : Module.finrank ℂ ((D.fullI 3).comap (Q (K := ℂ) 8 3).subtype) = Module.finrank ℂ (D.fullI 3) :=
      (Submodule.comapSubtypeEquivOfLe (extracted_cubic_le_Q_eight D)).finrank_eq
    have hM3 : Module.finrank ℂ (Q (K := ℂ) 8 3 ⧸ (D.fullI 3).comap (Q (K := ℂ) 8 3).subtype) = 10 :=
      (extracted_rank66_full_balance D).1
    rw [hP3_disj.eq_bot, finrank_bot, add_zero, hP3_dim] at hsup; rw [hI3_eq, hM3] at hquot; omega
  have hmap := congrArg (Submodule.map (permuteCoefficients p.symm 3).toLinearMap) hP3_sup
  rw [Submodule.map_sup, permuteCoefficients_Q, permuteCoefficients_coordinateSpace,
    image_symm_image_stdNOrdered p, ← permuteData8_fullI p.symm D 3] at hmap
  exact hmap

end Helpers

/-! ### Section 5: Flagship Unconditional Theorems (`brk_ℂ(σ₆,₈) ≥ 67`) -/

/-- No saturated length-66 Theorem K extraction exists for `σ₆,₈`. -/
public theorem no_saturated_rank66_sigma68 (D : SaturatedTheoremKData 8 66) : False := by
  classical
  have hfull := extracted_rank66_full_row_unconditional D
  obtain ⟨_, p, hpG⟩ := fullRow_forces_unique_chart82_graph D hfull
  have hlo : HasLine8 (cubicGraph8 D) (p 0) (p 1) := by
    have hmem : ∀ a b : Fin 8, (a, b) ∈ canonicalChart82Graph → (p a, p b) ∈ cubicGraph8 D := fun a b h => by
      rw [hpG]; exact mem_image.mpr ⟨(a, b), h, rfl⟩
    refine ⟨p.injective.ne (by decide), hmem 0 0 (by simp [canonicalChart82Graph, fullRow8]),
      hmem 0 1 (by simp [canonicalChart82Graph, fullRow8]),
      hmem 1 0 (by simp [canonicalChart82Graph]), hmem 1 1 (by simp [canonicalChart82Graph])⟩
  have h2 : (extras8 (cubicGraph8 D) (p 0)).card ≤ 3 := by
    have hsub : extras8 (cubicGraph8 D) (p 0) ⊆ {(p 1, p 0), (p 1, p 1)} := fun e he => by
      obtain ⟨hG, hne⟩ := mem_filter.mp he; rw [hpG] at hG; obtain ⟨x, hx, rfl⟩ := mem_image.mp hG
      simp only [canonicalChart82Graph, fullRow8, mem_union, mem_image, mem_univ, true_and, mem_insert, mem_singleton] at hx
      rcases hx with ⟨j, rfl⟩ | rfl | rfl
      · exact (hne rfl).elim
      · simp
      · simp
    exact (card_le_card hsub).trans (card_le_two.trans (by decide))
  let D' := permuteData8 p.symm D
  have hsplit3 : D'.fullI 3 ⊔ coordinateSpace (K := ℂ) (stdNOrdered 3) = Q (K := ℂ) 8 3 :=
    permute_split3_of_chart82 D p hpG
  have hno_bin4 : ∀ f ∈ D'.fullI 4, (∀ α, f α ≠ 0 → IsBinary8 (exponentVector α)) → f = 0 := by
    intro f hf hbin; by_contra hf0
    rw [permuteData8_fullI] at hf; obtain ⟨g, hgI, rfl⟩ := hf
    obtain ⟨β, hβ0, hmax⟩ := exists_leading_coordinate g (fun h => hf0 (by rw [h, map_zero]))
    have hbin_β : IsBinaryPair (p 0) (p 1) (exponentVector β) := fun i h0 h1 => by
      have hfβ : permuteCoefficients p.symm 4 g (permuteExponent p.symm 4 β) ≠ 0 := by
        change g ((permuteExponent p.symm 4).symm (permuteExponent p.symm 4 β)) ≠ 0; rwa [Equiv.symm_apply_apply]
      have hb := hbin (permuteExponent p.symm 4 β) hfβ (p.symm i) (by
        have hne0 : p.symm i ≠ 0 := fun h => h0 (by rw [← h, p.apply_symm_apply])
        have hne1 : p.symm i ≠ 1 := fun h => h1 (by rw [← h, p.apply_symm_apply])
        omega)
      rw [← exponentVector_permuteExponent p β i]; exact hb
    exact binary_exclusion_deg4_line_extras_le_three D (p 0) (p 1) hlo h2 (exponentVector β)
      hbin_β (exponentVector_degree β) ⟨4, β, (mem_leadingIndices (D.fullI 4) β).mpr ⟨g, hgI, hβ0, hmax⟩, rfl⟩
  exact chart82_M4_eq_32_excluded D' hsplit3 (chart82_forces_M4_eq_32 D' hsplit3 hno_bin4)

/-- `σ₆,₈` admits no complex border Waring decomposition of rank 66. -/
public theorem not_hasBorderWaringDecomp_six_eight_66 :
    ¬ HasBorderWaringDecompℂ 6 66 (esymm (Fin 8) ℂ 6) := by
  intro hb
  obtain ⟨D⟩ := exists_saturated_theoremK_data (by decide : 2 ≤ 8) hb
  exact no_saturated_rank66_sigma68 D

/-- Every complex border Waring decomposition of `σ₆,₈` has at least 67 terms. -/
public theorem esymm_six_eight_borderRank_ge_67
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6)) :
    67 ≤ r := by
  by_contra hn
  exact not_hasBorderWaringDecomp_six_eight_66 (hb.pad (by decide) (by omega))

end WaringEsymm4
