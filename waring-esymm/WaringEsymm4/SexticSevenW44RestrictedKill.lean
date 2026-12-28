module

public import WaringEsymm4.SexticSevenW44WeightsAndChains
public import WaringEsymm4.SexticSevenW44Census
public import WaringEsymm4.SexticSevenFiveCellsKill

/-!
# Restricted-cell bookkeeping

This file records consequences of the standard-layer and shadow interfaces.
The monomial statements below apply to any upward closed set. Identifying
that set with the weighted initial ideal of an extracted apolar ideal is a
separate obligation. This is a partial development: restricted-cell exclusion
and the final full-row exclusion theorem are not established here.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW44RestrictedKill

open Finset BorderApolarity QModule FormulaFourProfileCapacity
open InitialIdealAndLocalSaturationBridge SexticSevenGe46Theorem
open SexticSevenCellSwitchingCore SexticSevenW44WeightsAndChains
open SexticSevenW44Census SexticSevenFiveCellsKill

/-- A monomial supported on the two coordinates of the surviving line. -/
def Binary (m : Exponent) : Prop :=
  ∀ i : Fin 7, 2 ≤ i.val → m i = 0

/-- The two numerical module dimensions in the final pinch. -/
theorem module_dimensions_of_pinch (S : SaturatedTheoremKData 7 45)
    (h5 : idealDimension S 5 = 14) (h6 : idealDimension S 6 = 6) :
    moduleDimension S 5 = 38 ∧ moduleDimension S 6 = 44 := by
  obtain ⟨_, _, hm5, hm6⟩ := extracted_rank45_dimensions S
  omega

/-- The quartic numerical balance has the sign used by the deletion count. -/
theorem quartic_module_dimension (S : SaturatedTheoremKData 7 45)
    (h4 : idealDimension S 4 = 14) : moduleDimension S 4 = 24 := by
  have h := (extracted_rank45_dimensions S).2.1
  omega

/-- A deletion is an element of a standard layer lying in the monomial ideal. -/
noncomputable def deletions (t : Fin 5) (L : Set Exponent) (k : ℕ) :
    Finset Exponent := by
  classical
  exact (N t k).filter (fun m => m ∈ L)

/-- Survivors in the same layer. -/
noncomputable def standards (t : Fin 5) (L : Set Exponent) (k : ℕ) :
    Finset Exponent := by
  classical
  exact (N t k).filter (fun m => m ∉ L)

@[simp] theorem mem_deletions (t : Fin 5) (L : Set Exponent) (k : ℕ)
    (m : Exponent) : m ∈ deletions t L k ↔ m ∈ N t k ∧ m ∈ L := by
  classical
  exact mem_filter

@[simp] theorem mem_standards (t : Fin 5) (L : Set Exponent) (k : ℕ)
    (m : Exponent) : m ∈ standards t L k ↔ m ∈ N t k ∧ m ∉ L := by
  classical
  exact mem_filter

/-- The standard layer splits exactly into deletions and survivors. -/
theorem deletion_partition (t : Fin 5) (L : Set Exponent) (k : ℕ) :
    (deletions t L k).card + (standards t L k).card = (N t k).card := by
  classical
  exact card_filter_add_card_filter_not _

/-- In particular the number of deletions is capacity minus module dimension. -/
theorem deletion_card (t : Fin 5) (L : Set Exponent) (k M : ℕ)
    (hM : (standards t L k).card = M) :
    (deletions t L k).card = (N t k).card - M := by
  have h := deletion_partition t L k
  omega

/-- Standard shadow is monotone in the generating monomials. -/
theorem standardShadow_mono (t : Fin 5) {A B : Finset Exponent}
    (hAB : A ⊆ B) : standardShadow t A ⊆ standardShadow t B := by
  classical
  intro m hm
  obtain ⟨hm, hns, hc⟩ := mem_filter.mp hm
  obtain ⟨u, hu, hm⟩ := mem_biUnion.mp hm
  obtain ⟨i, _, rfl⟩ := mem_image.mp hm
  exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨u, hAB hu,
    mem_image.mpr ⟨i, mem_univ _, rfl⟩⟩, hns, hc⟩


/-- A local standard avoiding the binary quartic in its chart. -/
def BinaryLocalStandard (t : Fin 5) (b : Exponent) (a : Fin 7)
    (u : Exponent) : Prop :=
  LocalStandard (w44Stratum t) a u ∧ ¬ (SexticSevenW44Census.dehom a b ≤ u)

set_option maxHeartbeats 800000 in
/-- Cubic inequalities in the full-row chart. -/
private theorem local_zero_degree (t : Fin 5) (u : Exponent)
    (hu : LocalStandard (w44Stratum t) 0 u) (h1 : u 1 ≤ 3) : total u ≤ 6 := by
  have hz := hu.1
  have h20 := hu.2 2 0
  have h22 := hu.2 2 2
  have h30 := hu.2 3 0
  have h40 := hu.2 4 0
  have h50 := hu.2 5 0
  have h60 := hu.2 6 0
  have h13 := hu.2 1 3
  have h14 := hu.2 1 4
  have h15 := hu.2 1 5
  have h16 := hu.2 1 6
  have h21 := hu.2 2 1
  have h23 := hu.2 2 3
  have h24 := hu.2 2 4
  have h25 := hu.2 2 5
  have h26 := hu.2 2 6
  fin_cases t <;>
    simp [localCubic, Pi.le_def, Fin.forall_fin_succ, w44Stratum] at h20 h22 h30 h40 h50 h60 h13 h14 h15 h16 h21 h23 h24 h25 h26 <;>
    simp [total, Fin.sum_univ_succ] <;> omega

/-- The other binary chart has degree at most the binary exponent at zero. -/
private theorem local_one_degree (t : Fin 5) (u : Exponent)
    (hu : LocalStandard (w44Stratum t) 1 u) : total u ≤ u 0 + 1 := by
  have hz := hu.1
  have hs := (local_support_arcs _ _ _ hu).2
  have h21 := hu.2 2 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  have h5 := hs 5
  have h6 := hs 6
  fin_cases t <;>
    simp [localCubic, Pi.le_def, Fin.forall_fin_succ, w44Stratum] at h21 h2 h3 h4 h5 h6 <;>
    simp [total, Fin.sum_univ_succ] <;> omega

/-- All other charts either vanish or consist of the coordinate point. -/
private theorem local_other_zero (t : Fin 5) (a : Fin 7) (u : Exponent)
    (ha0 : a ≠ 0) (ha1 : a ≠ 1)
    (hu : LocalStandard (w44Stratum t) a u) : u = 0 := by
  have hz := hu.1
  have hs := local_support_arcs _ _ _ hu
  have check : ∀ t : Fin 5, ∀ a : Fin 7, a ≠ 0 → a ≠ 1 →
      (a,a) ∈ w44Stratum t → t = 3 ∧ a = 2 := by
    intro t a
    fin_cases t <;> fin_cases a <;> decide
  have hchart := check t a ha0 ha1 hs.1
  rcases hchart with ⟨rfl, rfl⟩
  funext i
  change u i = 0
  by_contra hne
  have hi := hs.2 i (Nat.pos_of_ne_zero hne)
  have hi2 : i = 2 := by simpa [w44Stratum] using hi
  subst i
  exact hne hz

/-- Cutting the binary line bounds every local standard by degree six.
The proof uses only the cubic inequalities and the binary quartic. -/
theorem binary_local_degree_le_six (t : Fin 5) (b : Exponent)
    (hb : Binary b) (hd : total b = 4) (a : Fin 7) (u : Exponent)
    (hu : BinaryLocalStandard t b a u) : total u ≤ 6 := by
  have hb2 := hb 2 (by decide)
  have hb3 := hb 3 (by decide)
  have hb4 := hb 4 (by decide)
  have hb5 := hb 5 (by decide)
  have hb6 := hb 6 (by decide)
  have hdegree : b 0 + b 1 = 4 := by
    simpa [total, Fin.sum_univ_succ, hb2, hb3, hb4, hb5, hb6] using hd
  rcases hu with ⟨hstd, hn⟩
  by_cases ha0 : a = 0
  · subst a
    have hbound : u 1 < b 1 := by
      simpa [Pi.le_def, Fin.forall_fin_succ, SexticSevenW44Census.dehom,
        hb2, hb3, hb4, hb5, hb6] using hn
    exact local_zero_degree t u hstd (by omega)
  · by_cases ha1 : a = 1
    · subst a
      have hbound : u 0 < b 0 := by
        simpa [Pi.le_def, Fin.forall_fin_succ, SexticSevenW44Census.dehom,
          hb2, hb3, hb4, hb5, hb6] using hn
      have h := local_one_degree t u hstd
      omega
    · rw [local_other_zero t a u ha0 ha1 hstd]
      simp [total]

/-- Multiplication moves a degree-k standard into the next layer whenever
its shadow remains outside the cubic ideal. -/
theorem standardShadow_subset_deletions (t : Fin 5) (L : Set Exponent)
    (hL : UpperClosed L) (k : ℕ) (D : Finset Exponent)
    (hdegree : ∀ u ∈ D, total u = k + 3) (hmem : ∀ u ∈ D, u ∈ L) :
    standardShadow t D ⊆ deletions t L (k + 1) := by
  classical
  intro m hm
  obtain ⟨hm, hns, hc⟩ := mem_filter.mp hm
  obtain ⟨u, hu, hm⟩ := mem_biUnion.mp hm
  obtain ⟨i, _, rfl⟩ := mem_image.mp hm
  apply (mem_deletions _ _ _ _).mpr
  constructor
  · apply (mem_N_iff _ _ _).mpr
    refine ⟨?_, hns, hc⟩
    rw [times_eq_add, total_add, total_singleton, hdegree u hu]
  · exact hL (hmem u hu) (fun j => Nat.le_add_right _ _)

/-- The standard part of the shadow of the quartic deletions is forced. -/
theorem deletion_shadow_subset (t : Fin 5) (L : Set Exponent)
    (hL : UpperClosed L) (k : ℕ) :
    standardShadow t (deletions t L k) ⊆ deletions t L (k + 1) := by
  apply standardShadow_subset_deletions t L hL k
  · intro u hu
    exact total_of_mem_N t k u ((mem_deletions _ _ _ _).mp hu).1
  · intro u hu
    exact ((mem_deletions _ _ _ _).mp hu).2

/-- The union of two forced shadows is still bounded by the next deletion
layer, so no disjointness premise or double counting is needed. -/
theorem shadow_union_budget (t : Fin 5) (L : Set Exponent)
    (hL : UpperClosed L) (k : ℕ) (A B : Finset Exponent)
    (hAdegree : ∀ u ∈ A, total u = k + 3)
    (hBdegree : ∀ u ∈ B, total u = k + 3)
    (hA : ∀ u ∈ A, u ∈ L) (hB : ∀ u ∈ B, u ∈ L) :
    (standardShadow t A ∪ standardShadow t B).card ≤
      (deletions t L (k + 1)).card := by
  classical
  apply card_le_card
  exact union_subset
    (standardShadow_subset_deletions t L hL k A hAdegree hA)
    (standardShadow_subset_deletions t L hL k B hBdegree hB)

/-- Removing the binary alternative from the audited classification leaves
precisely the two quartic types used by the syzygy arguments. -/
theorem quartic_top_or_prime (t : Fin 5) (D : Finset Exponent)
    (hsub : D ⊆ N t 1) (hcard : D.card = (N t 1).card - 24)
    (hbudget : (standardShadow t D ∪ standardShadow t (U 0)).card ≤
      quinticBudget t) (hbinary : ∀ m ∈ D, ¬ Binary m) :
    ∃ m ∈ D, m ∈ topQuartics ∨ m ∈ primeQuartics := by
  obtain ⟨m, hm, hclass⟩ := quartic_deletion_classified t D hsub hcard hbudget
  rcases hclass with htop | hprime | hbin
  · exact ⟨m, hm, Or.inl htop⟩
  · exact ⟨m, hm, Or.inr hprime⟩
  · exact (hbinary m hm hbin).elim

/-- Once all three quartic alternatives have been excluded, the finite
classification supplies the contradiction without a further chain search. -/
theorem quartic_deletion_excluded (t : Fin 5) (D : Finset Exponent)
    (hsub : D ⊆ N t 1) (hcard : D.card = (N t 1).card - 24)
    (hbudget : (standardShadow t D ∪ standardShadow t (U 0)).card ≤
      quinticBudget t)
    (hbinary : ∀ m ∈ D, ¬ Binary m)
    (htop : ∀ m ∈ D, m ∈ topQuartics → False)
    (hprime : ∀ m ∈ D, m ∈ primeQuartics → False) : False := by
  obtain ⟨m, hm, h | h⟩ := quartic_top_or_prime t D hsub hcard hbudget hbinary
  · exact htop m hm h
  · exact hprime m hm h

end WaringEsymm4.SexticSevenW44RestrictedKill
