module

public import WaringEsymm4.SexticNineUnconditional94
public import WaringEsymm4.LogBorderMacaulayAndSquarefree
public import Mathlib.Combinatorics.SetFamily.KruskalKatona

/-!
# The nine-variable squarefree shadow bridge

Squarefree initial degeneration identifies the ideal dimensions with a family
of subsets closed under insertion. Complementation turns insertion into the
ordinary lower shadow. Kruskal–Katona then reduces the dimension inequality to
the numerical shadow of colex initial segments.

The numerical certificate in this module is specific to nine vertices. The
existence of prefixes, the construction of ideal faces, their dimensions,
and their upward closure are proved for arbitrary numbers of variables.
No arbitrary-variable numerical colex identity is asserted here.
-/

@[expose] public section
namespace WaringEsymm4.KruskalKatonaShadowBridge

open Finset BorderApolarity LogBorder QModule
open SexticNineGe94 SexticNineUnconditional94
open Colex

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem binary_le_iff (s t : Finset (Fin 9)) :
    (∑ i ∈ s, 2 ^ i.val) ≤ (∑ i ∈ t, 2 ^ i.val) ↔ toColex s ≤ toColex t := by
  simpa only [Finset.sum_image Fin.val_injective.injOn] using
    (Finset.geomSum_le_geomSum_iff_toColex_le_toColex
      (s := s.image Fin.val) (t := t.image Fin.val) (n := 2) (by decide)).trans
      (Finset.Colex.toColex_image_le_toColex_image Fin.val_strictMono)

private def layerPrefix (s : Finset (Fin 9)) : Finset (Finset (Fin 9)) :=
  (univ.powersetCard s.card).filter fun t =>
    (∑ i ∈ t, 2 ^ i.val) ≤ (∑ i ∈ s, 2 ^ i.val)

private theorem layerPrefix_eq (s : Finset (Fin 9)) :
    layerPrefix s = Finset.Colex.initSeg s := by
  ext t
  simp [layerPrefix, Finset.Colex.mem_initSeg, Finset.mem_powersetCard,
    binary_le_iff, eq_comm]

private theorem colex_rank_certificate : ∀ s : Finset (Fin 9), ∀ hs : s.Nonempty,
    (layerPrefix (s.erase (s.min' hs))).card =
      binomialShadow (layerPrefix s).card s.card := by
  decide +kernel

private theorem colex_certificate (s : Finset (Fin 9)) (hs : s.Nonempty) :
    (shadow (Finset.Colex.initSeg s)).card =
      binomialShadow (Finset.Colex.initSeg s).card s.card := by
  rw [Finset.Colex.shadow_initSeg hs]
  simpa only [layerPrefix_eq] using colex_rank_certificate s hs

/-- Every cardinality in a Boolean layer is attained by a colex initial segment. -/
theorem exists_colex_prefix {n q u : ℕ} (hu : u ≤ Nat.choose n q) :
    ∃ C : Finset (Finset (Fin n)), Finset.Colex.IsInitSeg C q ∧ C.card = u := by
  classical
  induction u with
  | zero => exact ⟨∅, Finset.Colex.isInitSeg_empty, rfl⟩
  | succ u ih =>
    obtain ⟨C, hC, hcard⟩ := ih (by omega)
    let L := (univ : Finset (Fin n)).powersetCard q
    have hL : L.card = Nat.choose n q := by simp [L]
    have hne : (L \ C).Nonempty := by
      apply Finset.nonempty_iff_ne_empty.mpr
      intro h
      have hsub := Finset.sdiff_eq_empty_iff_subset.mp h
      have := Finset.card_le_card hsub
      omega
    let M := (L \ C).image toColex
    have hM : M.Nonempty := hne.image _
    obtain ⟨s, hs, heq⟩ := Finset.mem_image.mp (Finset.min'_mem M hM)
    have hsL := (Finset.mem_sdiff.mp hs).1
    have hsC := (Finset.mem_sdiff.mp hs).2
    have hsq : s.card = q := (Finset.mem_powersetCard.mp hsL).2
    refine ⟨insert s C, ⟨?_, ?_⟩, by simp [hsC, hcard]⟩
    · intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact hsq
      · exact hC.1 ht
    · intro t v ht hv
      rcases Finset.mem_insert.mp ht with rfl | ht
      · by_cases hvC : v ∈ C
        · exact Finset.mem_insert_of_mem hvC
        · have hvL : v ∈ L := Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hv.2⟩
          have hvM : toColex v ∈ M := Finset.mem_image.mpr
            ⟨v, Finset.mem_sdiff.mpr ⟨hvL, hvC⟩, rfl⟩
          have hmin := Finset.min'_le M (toColex v) hvM
          rw [← heq] at hmin
          exact (not_lt_of_ge hmin hv.1).elim
      · exact Finset.mem_insert_of_mem (hC.2 ht hv)

/-- The exact numerical shadow of any colex prefix in nine variables. -/
theorem card_colex_shadow_eq_binomialShadow {q : ℕ}
    (C : Finset (Finset (Fin 9))) (hC : Finset.Colex.IsInitSeg C q)
    (hq : 1 ≤ q) :
    (shadow C).card = binomialShadow C.card q := by
  obtain rfl | hne := C.eq_empty_or_nonempty
  · cases q <;> simp [binomialShadow]
  obtain ⟨s, hs, rfl⟩ := hC.exists_initSeg hne
  exact hs ▸ colex_certificate s (Finset.card_pos.mp (by omega))

/-- A prefix with any prescribed feasible size and its exact numerical shadow. -/
theorem exists_colex_prefix_card_shadow {u q : ℕ}
    (hu : u ≤ Nat.choose 9 q) (hq : 1 ≤ q) :
    ∃ C : Finset (Finset (Fin 9)), Finset.Colex.IsInitSeg C q ∧
      C.card = u ∧ (shadow C).card = binomialShadow u q := by
  obtain ⟨C, hC, hc⟩ := exists_colex_prefix hu
  refine ⟨C, hC, hc, ?_⟩
  rw [card_colex_shadow_eq_binomialShadow C hC hq, hc]

/-- Numerical Kruskal–Katona for every family on nine vertices. -/
theorem binomialShadow_le_shadow {q : ℕ} (F : Finset (Finset (Fin 9)))
    (hF : (F : Set (Finset (Fin 9))).Sized q) (hq : 1 ≤ q) :
    binomialShadow F.card q ≤ (shadow F).card := by
  classical
  have hsub : F ⊆ (univ : Finset (Fin 9)).powersetCard q := by
    intro s hs
    exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hF hs⟩
  have hcard : F.card ≤ Nat.choose 9 q := by
    simpa using Finset.card_le_card hsub
  obtain ⟨C, hC, hCF⟩ := exists_colex_prefix hcard
  have hkk := Finset.kruskal_katona hF hCF.le hC
  rw [card_colex_shadow_eq_binomialShadow C hC hq, hCF] at hkk
  exact hkk

/-- Complementation preserves the cardinality of any finite family. -/
theorem card_complementFamily {n : ℕ} (F : Finset (Finset (Fin n))) :
    (F.image (fun s => sᶜ)).card = F.card := by
  classical
  exact Finset.card_image_of_injective _ (fun s t h => compl_injective h)

/-- Upward closure converts the lower shadow inequality to ideal growth. -/
theorem binomialShadow_le_upperShadow {d : ℕ}
    (B C : Finset (Finset (Fin 9))) (hd : d < 9)
    (hB : (B : Set (Finset (Fin 9))).Sized d)
    (hup : ∀ s ∈ B, ∀ t : Finset (Fin 9), s ⊆ t → t.card = d + 1 → t ∈ C) :
    binomialShadow B.card (9 - d) ≤ C.card := by
  classical
  let F := B.image (fun s => sᶜ)
  have hF : (F : Set (Finset (Fin 9))).Sized (9 - d) := by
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
      have htc : sᶜ.card = 9 - d := by simp [Finset.card_compl, hsc]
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

/-- Ideal faces are the missing faces of the squarefree quotient. -/
noncomputable def idealFaces {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) : Finset (Finset (Fin n)) :=
  (univ : Finset (Fin n)).powersetCard d \ squarefreeFaces I d

/-- Membership in the ideal family means absence from the quotient family. -/
theorem mem_idealFaces {n D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (s : Finset (Fin n)) :
    s ∈ idealFaces I d ↔ s.card = d ∧ s ∉ squarefreeFaces I d := by
  classical
  simp [idealFaces, Finset.mem_powersetCard]

/-- The ideal family is uniform in its specified degree. -/
theorem idealFaces_sized {n D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    (idealFaces I d : Set (Finset (Fin n))).Sized d := by
  intro s hs
  exact ((mem_idealFaces I s).mp hs).1

/-- Its cardinality is the ideal dimension, by Hilbert preservation. -/
theorem idealFaces_card {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (D + 1)) :
    (idealFaces I m.val).card = Nat.choose n m.val -
      Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ (I m ⊔ Q n m.val)) := by
  classical
  have hsub : squarefreeFaces I m.val ⊆ (univ : Finset (Fin n)).powersetCard m.val := by
    intro s hs
    exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, squarefreeFaces_sized I hs⟩
  rw [idealFaces, Finset.card_sdiff_of_subset hsub, Finset.card_powersetCard,
    Finset.card_univ, Fintype.card_fin, squarefreeFaces_card_finrank]

/-- Downward closure of standard monomials gives upward closure of ideal faces. -/
theorem idealFaces_upward {n D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) {s t : Finset (Fin n)}
    (hs : s ∈ idealFaces I d) (hst : s ⊆ t) :
    t ∈ idealFaces I t.card := by
  obtain ⟨hsc, hsnot⟩ := (mem_idealFaces I s).mp hs
  apply (mem_idealFaces I t).mpr
  refine ⟨rfl, ?_⟩
  intro htmem
  have hh := squarefreeFaces_downward I hI t.card t htmem s hst
  exact hsnot (hsc ▸ hh)

/-- The dimension shadow bound for every nine-variable truncated graded ideal. -/
theorem extracted_shadow_bound {D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val))
    (hI : IsGradedIdeal I) (hd : d < 9) (_hD : d + 1 ≤ D) :
    binomialShadow (idealFaces I d).card (9 - d) ≤ (idealFaces I (d + 1)).card := by
  apply binomialShadow_le_upperShadow _ _ hd (idealFaces_sized I)
  intro s hs t hst htc
  have ht := idealFaces_upward I hI hs hst
  simpa only [htc] using ht

/-- Bullet 1: the exact shadow premise for the extracted ideal dimensions. -/
theorem extracted_idealDimension_shadow_bound {r d : ℕ}
    (S : SaturatedTheoremKData 9 r) (hd : d < 9) :
    binomialShadow (idealDimension S d) (9 - d) ≤ idealDimension S (d + 1) := by
  let I := fun m : Fin (d + 2) => S.fullI m.val
  have hI : IsGradedIdeal I := fun m _ i p hp => S.fullGraded m.val i p hp
  have hh := extracted_shadow_bound I hI hd (by omega)
  have he0 := idealFaces_card I (⟨d, by omega⟩ : Fin (d + 2))
  have he1 := idealFaces_card I (⟨d + 1, by omega⟩ : Fin (d + 2))
  change (idealFaces I d).card = idealDimension S d at he0
  change (idealFaces I (d + 1)).card = idealDimension S (d + 1) at he1
  rwa [he0, he1] at hh

/-- The premise of `extracted_M_lower_bounds`, with no additional hypothesis. -/
theorem extracted_hshadow {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    ∀ d, 3 ≤ d → d ≤ 5 →
      binomialShadow (idealDimension S d) (9 - d) ≤ idealDimension S (d + 1) := by
  intro d _ hd
  exact extracted_idealDimension_shadow_bound S (by omega)

/-- The sealed numerical consequence now requires only module growth. -/
theorem extracted_M_lower_bounds_of_growth (S : SaturatedTheoremKData 9 93)
    (hgrowth : ∀ d, 3 ≤ d → d ≤ 5 →
      moduleDimension S (d + 1) ≤ macaulayUp (moduleDimension S d) (d - 2)) :
    15 ≤ moduleDimension S 4 ∧ 35 ≤ moduleDimension S 5 ∧
      65 ≤ moduleDimension S 6 := by
  exact extracted_M_lower_bounds S (extracted_hshadow S) hgrowth


end WaringEsymm4.KruskalKatonaShadowBridge
