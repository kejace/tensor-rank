module

public import WaringEsymm4.GeneralizedSaturationTransfer
public import WaringEsymm4.QuinticExact78910
public import WaringEsymm4.SexticBorderBounds

/-! # Sextic Eight: Boolean-cube regularity and profile exclusion for σ_{6,8}

## Main results

* `one_twenty_eight_le_survivors` — 128-survivor bound from 7 squarefree variables at degree 7
* `one_twenty_seven_le_survivors_at_six` — 127-survivor bound at degree 6 from 7 squarefree variables
* `full_row_sextic_eight_saturation_ge_72` — full-row profile excluded at r ≤ 71 (with quadric)
-/

namespace WaringEsymm4.SexticEightGe66
open QModule MvPolynomial BorderApolarity Finset QuinticExact78910

/-! ### Boolean-cube regularity for seven squarefree variables -/

noncomputable def paddedSeven {n : ℕ} (a : Fin n) (T : Finset (Fin n)) :
    Monomial n := fun i => (if i ∈ T then 1 else 0) + if i = a then 7 - T.card else 0

private theorem paddedSeven_degree {n : ℕ} (a : Fin n) (T : Finset (Fin n))
    (hT : T.card ≤ 7) : degree (paddedSeven a T) = 7 := by
  classical
  simp [degree, paddedSeven, Finset.sum_add_distrib, hT]

private theorem paddedSeven_injective {n : ℕ} (a : Fin n) (S : Finset (Fin n))
    (ha : a ∉ S) : Set.InjOn (paddedSeven a) S.powerset := by
  classical
  intro T hT U hU he
  have hTS := Finset.mem_powerset.mp hT
  have hUS := Finset.mem_powerset.mp hU
  apply Finset.ext
  intro i
  by_cases hi : i = a
  · subst i
    have ht : a ∉ T := fun h => ha (hTS h)
    have hu : a ∉ U := fun h => ha (hUS h)
    simp [ht, hu]
  · have hv := congrFun he i
    simp only [paddedSeven, hi, ite_false, Nat.add_zero] at hv
    by_cases ht : i ∈ T <;> by_cases hu : i ∈ U <;> simp_all

public theorem one_twenty_eight_le_survivors {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 7 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 7)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    128 ≤ (survivors (fullLayer n 7) L).card := by
  classical
  have hsub : S.powerset.image (paddedSeven a) ⊆ survivors (fullLayer n 7) L := by
    intro w hw
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hw
    have hTS := Finset.mem_powerset.mp hT
    have hTc : T.card ≤ 7 := (Finset.card_le_card hTS).trans_eq hS
    refine Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (paddedSeven_degree a T hTc), ?_⟩
    intro hmem
    apply hu
    apply hL hmem
    intro i
    by_cases hi : i = a
    · subst i
      have ht : a ∉ T := fun h => ha (hTS h)
      simp only [paddedSeven, ht, ite_false, ite_true, Nat.zero_add]
      omega
    · simp only [paddedSeven, hi, ite_false, Nat.add_zero]
      split_ifs with ht
      · exact hSu i (hTS ht)
      · exact Nat.zero_le _
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (paddedSeven_injective a S ha),
    Finset.card_powerset, hS] at hc
  exact hc

/-! ### Degree-6 survivor bound from 7 squarefree variables -/

private theorem paddedSix_degree_local {n : ℕ} (a : Fin n) (T : Finset (Fin n))
    (hT : T.card ≤ 6) : degree (paddedSix a T) = 6 := by
  classical
  simp [degree, paddedSix, Finset.sum_add_distrib, hT]

private theorem paddedSix_injective_local {n : ℕ} (a : Fin n) (S : Finset (Fin n))
    (ha : a ∉ S) : Set.InjOn (paddedSix a) S.powerset := by
  classical
  intro T hT U hU he
  have hTS := Finset.mem_powerset.mp hT
  have hUS := Finset.mem_powerset.mp hU
  apply Finset.ext
  intro i
  by_cases hi : i = a
  · subst i
    have ht : a ∉ T := fun h => ha (hTS h)
    have hu : a ∉ U := fun h => ha (hUS h)
    simp [ht, hu]
  · have hv := congrFun he i
    simp only [paddedSix, hi, ite_false, Nat.add_zero] at hv
    by_cases ht : i ∈ T <;> by_cases hu : i ∈ U <;> simp_all

public theorem one_twenty_seven_le_survivors_at_six {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 6 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 7)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    127 ≤ (survivors (fullLayer n 6) L).card := by
  classical
  let S6 := S.powerset.filter (fun T => T.card ≤ 6)
  have hsub : S6.image (paddedSix a) ⊆ survivors (fullLayer n 6) L := by
    intro w hw
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hw
    have hT' := Finset.mem_filter.mp hT
    have hTS := Finset.mem_powerset.mp hT'.1
    have hTc : T.card ≤ 6 := hT'.2
    refine Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (paddedSix_degree_local a T hTc), ?_⟩
    intro hmem
    apply hu
    apply hL hmem
    intro i
    by_cases hi : i = a
    · subst i
      have ht : a ∉ T := fun h => ha (hTS h)
      simp only [paddedSix, ht, ite_false, ite_true, Nat.zero_add]
      omega
    · simp only [paddedSix, hi, ite_false, Nat.add_zero]
      split_ifs with ht
      · exact hSu i (hTS ht)
      · exact Nat.zero_le _
  have hinj : Set.InjOn (paddedSix a) ↑S6 := by
    intro x hx y hy hxy
    have hxp := (Finset.mem_filter.mp (Finset.mem_coe.mp hx)).1
    have hyp := (Finset.mem_filter.mp (Finset.mem_coe.mp hy)).1
    exact paddedSix_injective_local a S ha hxp hyp hxy
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn hinj] at hc
  have hS6 : S6.card = 127 := by
    have heq : S6 = S.powerset.erase S := by
      ext T; constructor
      · intro hT
        have hTf := Finset.mem_filter.mp hT
        refine Finset.mem_erase.mpr ⟨?_, hTf.1⟩
        intro heq; subst heq; omega
      · intro hT
        have hTe := Finset.mem_erase.mp hT
        refine Finset.mem_filter.mpr ⟨hTe.2, ?_⟩
        have hTcard := Finset.card_le_card (Finset.mem_powerset.mp hTe.2)
        rw [hS] at hTcard
        by_contra h
        push Not at h
        exact hTe.1 (Finset.eq_of_subset_of_card_le
          (Finset.mem_powerset.mp hTe.2) (by omega))
    rw [heq, Finset.card_erase_of_mem (Finset.mem_powerset.mpr le_rfl),
      Finset.card_powerset, hS]
    norm_num
  linarith

public theorem otherSupport_card_le_six {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 7 ≤ u a) (hsmall : (survivors (fullLayer n 7) L).card < 128) :
    (otherSupport a u).card ≤ 6 := by
  classical
  by_contra h
  obtain ⟨S, hSsub, hS⟩ := Finset.exists_subset_card_eq (show 7 ≤
    (otherSupport a u).card by omega)
  have ha : a ∉ S := by
    intro hi
    exact (Finset.mem_filter.mp (hSsub hi)).2.1 rfl
  have hSu : ∀ i ∈ S, 1 ≤ u i := fun i hi =>
    (Finset.mem_filter.mp (hSsub hi)).2.2
  have hc := one_twenty_eight_le_survivors L hL a u hu hua S hS ha hSu
  omega

/-! ### Full-row profile exclusion via saturation transfer

For the full-row (8) profile of `σ_{6, 8}`: one variable `a` has all 8 arcs surviving,
while the other 7 variables have all arcs killed. The 128-survivor bound forces the
monomSatAt condition `hSatH` required by `sextic_eight_saturation_transfer_ge_72`.
Combined with a regular diagonal quadric on the saturation, this excludes the
full-row profile at every rank `r ≤ 71`, since the saturation transfer gives `72 ≤ r`. -/

public theorem full_row_sextic_eight_saturation_ge_72 {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r)
    (hH_6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (c : Fin 8 → ℂ) (hreg : IsRegularQuadric (satAt I) 5 c) :
    72 ≤ r :=
  sextic_eight_saturation_transfer_ge_72 hN I hI hH_le hH_6 hApolar hSatH c hreg

public theorem full_row_sextic_eight_contradiction {r N : ℕ} (hN : 6 ≤ N) (hr : r ≤ 71)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r)
    (hH_6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (c : Fin 8 → ℂ) (hreg : IsRegularQuadric (satAt I) 5 c) :
    False := by
  have h := full_row_sextic_eight_saturation_ge_72 hN I hI hH_le hH_6 hApolar hSatH c hreg
  omega

/-! ### Pipeline from `HasBorderWaringDecompℂ` via saturation transfer

The pipeline extracts an exact-Hilbert border-apolar ideal via
`exists_borderApolar_for_saturation_transfer`, then requires two conditions
on that ideal:
1. **Artinian regularity** (`hArtReg`): the ideal admits a regular diagonal quadric on its
   saturation. This holds for all border-apolar ideals by Artinian + generic coordinates
   (Lemma A.4), but the bridge is not yet formalized.
2. **Monomial saturation** (`hMon`): the monomSatAt complement at degree 6 has at least `r`
   elements. For full-row profiles, the Boolean-cube regularity lemma verifies this. -/

public theorem esymm_six_eight_saturation_pipeline {r N : ℕ} (hN : 6 ≤ N)
    (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6))
    (hcard : r ≤ Fintype.card (OrderedExp 8 6))
    (hArtReg : ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      ∃ c : Fin 8 → ℂ, IsRegularQuadric (satAt I) 5 c)
    (hMon : ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card) :
    72 ≤ r := by
  obtain ⟨I, hI, hH_le, hH_6, hApolar⟩ :=
    exists_borderApolar_for_saturation_transfer (n := 8) (D := 6) hN hcard hb
  obtain ⟨c, hreg⟩ := hArtReg I hI hH_le hH_6 hApolar
  exact sextic_eight_saturation_transfer_ge_72 hN I hI hH_le hH_6 hApolar
    (hMon I hI hH_le hH_6 hApolar) c hreg

public theorem esymm_six_eight_saturation_pipeline_contradiction {r N : ℕ}
    (hN : 6 ≤ N) (hr : r < 72)
    (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6))
    (hcard : r ≤ Fintype.card (OrderedExp 8 6))
    (hArtReg : ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      ∃ c : Fin 8 → ℂ, IsRegularQuadric (satAt I) 5 c)
    (hMon : ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card) :
    False := by
  have h := esymm_six_eight_saturation_pipeline hN hb hcard hArtReg hMon
  omega

/-! ### Conditional lower bounds for `brk_ℂ(σ_{6,8})`

The saturation transfer pipeline gives `72 ≤ r` for any border Waring decomposition
satisfying the regularity conditions. This subsumes the ≥ 65 and ≥ 66 targets. -/

public theorem esymm_six_eight_borderRank_ge_72_of_conditions (N : ℕ) (hN : 6 ≤ N)
    (hArtReg : ∀ (r : ℕ)
      (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      ∃ c : Fin 8 → ℂ, IsRegularQuadric (satAt I) 5 c)
    (hMon : ∀ (r : ℕ)
      (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (hFintype : ∀ r < 72, r ≤ Fintype.card (OrderedExp 8 6)) :
    ∀ r < 72, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6) := by
  intro r hr hb
  exact esymm_six_eight_saturation_pipeline_contradiction hN hr hb
    (hFintype r hr)
    (fun I hI hH_le hH_6 hApolar => hArtReg r I hI hH_le hH_6 hApolar)
    (fun I hI hH_le hH_6 hApolar => hMon r I hI hH_le hH_6 hApolar)

/-! ### Combinatorial counting for the Boolean cube

Degree-7 and degree-6 interplay: when a monomial `u` avoids an upper-closed set `L`
and has 7 squarefree supporting variables plus a distinguished variable of high exponent,
the number of survivors grows super-exponentially. -/

public theorem degree_seven_survivors_from_seven_vars {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 7 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 7)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    2 ^ S.card ≤ (survivors (fullLayer n 7) L).card := by
  rw [hS]
  exact one_twenty_eight_le_survivors L hL a u hu hua S hS ha hSu

public theorem degree_six_survivors_from_seven_vars {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 6 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 7)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    2 ^ S.card - 1 ≤ (survivors (fullLayer n 6) L).card := by
  rw [hS]
  exact one_twenty_seven_le_survivors_at_six L hL a u hu hua S hS ha hSu

/-! ### Degree-7 survivor lower bound from six squarefree variables

This generalizes `sixty_four_le_survivors` from degree 6 to degree 7, using
the same `paddedSeven` construction but with 6 squarefree variables instead of 7. -/

public theorem sixty_four_le_survivors_at_seven {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 7 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 6)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    64 ≤ (survivors (fullLayer n 7) L).card := by
  classical
  have hsub : S.powerset.image (paddedSeven a) ⊆ survivors (fullLayer n 7) L := by
    intro w hw
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hw
    have hTS := Finset.mem_powerset.mp hT
    have hTc : T.card ≤ 7 := by have := Finset.card_le_card hTS; omega
    refine Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (paddedSeven_degree a T hTc), ?_⟩
    intro hmem
    apply hu
    apply hL hmem
    intro i
    by_cases hi : i = a
    · subst i
      have ht : a ∉ T := fun h => ha (hTS h)
      simp only [paddedSeven, ht, ite_false, ite_true, Nat.zero_add]
      omega
    · simp only [paddedSeven, hi, ite_false, Nat.add_zero]
      split_ifs with ht
      · exact hSu i (hTS ht)
      · exact Nat.zero_le _
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (paddedSeven_injective a S ha),
    Finset.card_powerset, hS] at hc
  exact hc

/-! ### Parametric survivor count

The survivor count from `k` squarefree variables at degree `d ≥ k` is at least `2^k`,
using the padded monomial construction. -/

noncomputable def paddedDeg {n d : ℕ} (a : Fin n) (T : Finset (Fin n)) :
    Monomial n := fun i => (if i ∈ T then 1 else 0) + if i = a then d - T.card else 0

private theorem paddedDeg_degree {n d : ℕ} (a : Fin n) (T : Finset (Fin n))
    (hT : T.card ≤ d) : degree (paddedDeg (d := d) a T) = d := by
  classical
  simp [degree, paddedDeg, Finset.sum_add_distrib, hT]

private theorem paddedDeg_injective {n d : ℕ} (a : Fin n) (S : Finset (Fin n))
    (ha : a ∉ S) : Set.InjOn (paddedDeg (d := d) a) S.powerset := by
  classical
  intro T hT U hU he
  have hTS := Finset.mem_powerset.mp hT
  have hUS := Finset.mem_powerset.mp hU
  apply Finset.ext
  intro i
  by_cases hi : i = a
  · subst i
    have ht : a ∉ T := fun h => ha (hTS h)
    have hu : a ∉ U := fun h => ha (hUS h)
    simp [ht, hu]
  · have hv := congrFun he i
    simp only [paddedDeg, hi, ite_false, Nat.add_zero] at hv
    by_cases ht : i ∈ T <;> by_cases hu : i ∈ U <;> simp_all

public theorem two_pow_le_survivors {n d : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : d ≤ u a) (S : Finset (Fin n)) (hSd : S.card ≤ d)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    2 ^ S.card ≤ (survivors (fullLayer n d) L).card := by
  classical
  have hsub : S.powerset.image (paddedDeg (d := d) a) ⊆ survivors (fullLayer n d) L := by
    intro w hw
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hw
    have hTS := Finset.mem_powerset.mp hT
    have hTc : T.card ≤ d := (Finset.card_le_card hTS).trans hSd
    refine Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (paddedDeg_degree a T hTc), ?_⟩
    intro hmem
    apply hu
    apply hL hmem
    intro i
    by_cases hi : i = a
    · subst i
      have ht : a ∉ T := fun h => ha (hTS h)
      simp only [paddedDeg, ht, ite_false, ite_true, Nat.zero_add]
      omega
    · simp only [paddedDeg, hi, ite_false, Nat.add_zero]
      split_ifs with ht
      · exact hSu i (hTS ht)
      · exact Nat.zero_le _
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (paddedDeg_injective a S ha),
    Finset.card_powerset] at hc
  exact hc


end WaringEsymm4.SexticEightGe66
