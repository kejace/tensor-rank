module

public import WaringEsymm4.SexticSevenRefinedQ45Sealed

/-!
Permutation and selection lemmas for the refined quartic pair budget.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenRefinedQ45Theorem

open Finset QModule FormulaFourProfileCapacity BorderApolarity
open SexticSevenPinchUnconditional SexticSevenRefinedQ45Growth
open SexticSevenRefinedQ45Sealed SexticSevenGrowthBounds SexticSevenGe46Theorem

theorem insertWeight_perm (x : ℕ) (xs : List ℕ) :
    (insertWeight x xs).Perm (x :: xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    simp only [insertWeight]
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap _ _ _)

theorem descendingWeights_perm (xs : List ℕ) :
    (descendingWeights xs).Perm xs := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons x xs ih =>
    exact (insertWeight_perm x _).trans (ih.cons x)

theorem insertWeight_sorted (x : ℕ) {xs : List ℕ}
    (hs : xs.Pairwise (· ≥ ·)) :
    (insertWeight x xs).Pairwise (· ≥ ·) := by
  induction xs with
  | nil => simp [insertWeight]
  | cons y ys ih =>
    obtain ⟨hy, hys⟩ := List.pairwise_cons.mp hs
    simp only [insertWeight]
    split_ifs with h
    · exact List.pairwise_cons.mpr ⟨by
        intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · exact h
        · exact le_trans (hy z hz) h, hs⟩
    · apply List.pairwise_cons.mpr
      refine ⟨?_, ih hys⟩
      intro z hz
      have hz' := (insertWeight_perm x ys).mem_iff.mp hz
      rcases List.mem_cons.mp hz' with rfl | hz'
      · omega
      · exact hy z hz'

theorem descendingWeights_sorted (xs : List ℕ) :
    (descendingWeights xs).Pairwise (· ≥ ·) := by
  induction xs with
  | nil => simp [descendingWeights]
  | cons x xs ih => exact insertWeight_sorted x ih

theorem descendingWeights_eq_of_perm {xs ys : List ℕ} (h : xs.Perm ys) :
    descendingWeights xs = descendingWeights ys := by
  exact List.Perm.eq_of_pairwise (fun _ _ _ _ hab hba => Nat.le_antisymm hba hab)
    (descendingWeights_sorted xs) (descendingWeights_sorted ys)
    ((descendingWeights_perm xs).trans (h.trans (descendingWeights_perm ys).symm))

private theorem take_sum_le_cons (x : ℕ) (xs : List ℕ)
    (hs : (x :: xs).Pairwise (· ≥ ·)) (n : ℕ) :
    (xs.take n).sum ≤ ((x :: xs).take n).sum := by
  induction n generalizing x xs with
  | zero => simp
  | succ n ih =>
    cases xs with
    | nil => simp
    | cons y ys =>
      obtain ⟨hx, hys⟩ := List.pairwise_cons.mp hs
      have hxy := hx y (by simp)
      have ht := ih y ys hys
      simp only [List.take_succ_cons, List.sum_cons]
      omega

theorem sublist_sum_le_take {xs ys : List ℕ} (h : xs.Sublist ys)
    (hs : ys.Pairwise (· ≥ ·)) : xs.sum ≤ (ys.take xs.length).sum := by
  induction h with
  | slnil => simp
  | @cons xs ys y h ih =>
    exact (ih hs.tail).trans (take_sum_le_cons y ys hs xs.length)
  | @cons_cons xs ys x h ih =>
    have ht := ih hs.tail
    simpa only [List.length_cons, List.take_succ_cons, List.sum_cons] using
      Nat.add_le_add_left ht x

/-- Selection retains multiplicities, so coincident pair weights are harmless. -/
theorem subperm_sum_le_descending_take {xs ys : List ℕ}
    (h : xs.Subperm ys) :
    xs.sum ≤ ((descendingWeights ys).take xs.length).sum := by
  obtain ⟨zs, hp, hz⟩ := h
  obtain ⟨ws, hw, hws⟩ := List.exists_perm_sublist hz (descendingWeights_perm ys).symm
  have ht := sublist_sum_le_take hws (descendingWeights_sorted ys)
  have he := hw.trans hp
  simpa only [he.sum_eq, he.length_eq] using ht

theorem pairWeights_perm {xs ys : List ℕ} (h : xs.Perm ys) :
    (pairWeights xs).Perm (pairWeights ys) := by
  induction h with
  | nil => exact List.Perm.refl _
  | cons x h ih => exact (h.map (w7 x)).append ih
  | swap x y xs =>
    simp only [pairWeights, List.map_cons, List.cons_append]
    rw [pair_weight_symm y x]
    exact (List.perm_append_comm_assoc _ _ _).cons _
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem pairBudget_eq_of_perm (h : ℕ) {xs ys : List ℕ} (hp : xs.Perm ys) :
    pairBudget h xs = pairBudget h ys := by
  unfold pairBudget
  rw [descendingWeights_eq_of_perm (pairWeights_perm hp)]

/-- An arbitrary selection of pair weights is bounded by the sorted budget. -/
theorem selected_pairWeights_le_pairBudget (a selected : List ℕ)
    (h : selected.Subperm (pairWeights a)) :
    selected.sum ≤ pairBudget selected.length a :=
  subperm_sum_le_descending_take h

theorem quartic_pairBudget_eq (L : Set (Monomial 7)) (h : ℕ) :
    pairBudget h (quarticSizes L) = pairBudget h (quarticProfile L) :=
  pairBudget_eq_of_perm h (quarticProfile_perm L).symm

private def positionPairs {α : Type*} : List α → List (α × α)
  | [] => []
  | x :: xs => xs.map (fun y => (x, y)) ++ positionPairs xs

private theorem positionPairs_map {α : Type*} (a : α → ℕ) (xs : List α) :
    ((positionPairs xs).map (fun p => w7 (a p.1) (a p.2))) =
      pairWeights (xs.map a) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [positionPairs, List.map_append, List.map_map, List.map_cons,
      pairWeights, ih, Function.comp_def]

private theorem positionPairs_seven_mem (p : Fin 7 × Fin 7) :
    p ∈ positionPairs (List.finRange 7) ↔ p.1 < p.2 := by
  rcases p with ⟨i, j⟩
  fin_cases i <;> fin_cases j <;> decide +kernel

/-- The sum over any subset of the twenty-one labelled pairs is bounded by
the budget, even when the rows have equal sizes. -/
theorem sum_pairWeights_le_pairBudget (a : Fin 7 → ℕ)
    (P : Finset (Fin 7 × Fin 7)) (hP : ∀ p ∈ P, p.1 < p.2) :
    (∑ p ∈ P, w7 (a p.1) (a p.2)) ≤
      pairBudget P.card ((List.finRange 7).map a) := by
  classical
  have hp : P.toList.Subperm (positionPairs (List.finRange 7)) := by
    apply List.subperm_of_subset P.nodup_toList
    intro p hp
    exact (positionPairs_seven_mem p).mpr (hP p (mem_toList.mp hp))
  obtain ⟨zs, hz, hs⟩ := hp
  let f := fun p : Fin 7 × Fin 7 => w7 (a p.1) (a p.2)
  have hm : (P.toList.map f).Subperm ((positionPairs (List.finRange 7)).map f) :=
    ⟨zs.map f, hz.map f, hs.map f⟩
  rw [positionPairs_map] at hm
  have hb := selected_pairWeights_le_pairBudget _ _ hm
  simpa only [List.length_map, length_toList, sum_map_toList] using hb

/-- Sorting the actual rows preserves the bound for every labelled selection. -/
theorem quartic_selected_pairs_le_pairBudget (L : Set (Monomial 7))
    (P : Finset (Fin 7 × Fin 7)) (hP : ∀ p ∈ P, p.1 < p.2) :
    (∑ p ∈ P, w7 (quarticRow L p.1).card (quarticRow L p.2).card) ≤
      pairBudget P.card (quarticProfile L) := by
  rw [← quartic_pairBudget_eq]
  exact sum_pairWeights_le_pairBudget (fun i => (quarticRow L i).card) P hP

/-- Transfer a universal survivor estimate to the extracted module. -/
theorem extracted_growth_of_survivor_bound
    (hgrowth : ∀ (L : Set (Monomial 7)), UpperClosed L →
      10 ≤ (survivors (layer 7 4) L).card →
      (survivors (layer 7 4) L).card ≤ 24 →
      (survivors (layer 7 5) L).card ≤
        SexticSevenFullRowPinchCore.q45Max7 (survivors (layer 7 4) L).card)
    (S : SaturatedTheoremKData 7 45) :
    moduleDimension S 5 ≤ SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4) := by
  have hr := extracted_quartic_table_range S
  have h := hgrowth (InitialIdealAndLocalSaturationBridge.initialQExponents S)
    (InitialIdealAndLocalSaturationBridge.initialQExponents_upperClosed S)
    (by simpa only [initialQ_layer_card] using hr.1)
    (by simpa only [initialQ_layer_card] using hr.2)
  simpa only [initialQ_layer_card] using h


end WaringEsymm4.SexticSevenRefinedQ45Theorem
