module

public import WaringEsymm4.MacaulayDownsetTheorem

/-!
Coordinate splitting lemmas for the ordinary co-shadow. The general
compression inequality is not established in this module.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open QModule

/-- Multiply an exponent vector by one variable. -/
def coShadowInc {n : ℕ} (i : Fin n) (u : Monomial n) : Monomial n :=
  fun j => u j + if j = i then 1 else 0

/-- Divide an exponent vector by one variable, with truncated subtraction. -/
def coShadowDec {n : ℕ} (i : Fin n) (u : Monomial n) : Monomial n :=
  fun j => u j - if j = i then 1 else 0

theorem degree_coShadowInc {n : ℕ} (i : Fin n) (u : Monomial n) :
    degree (coShadowInc i u) = degree u + 1 := by
  simp [coShadowInc, degree, Finset.sum_add_distrib]


theorem coShadowInc_dec {n : ℕ} (i : Fin n) (u : Monomial n)
    (hi : 0 < u i) : coShadowInc i (coShadowDec i u) = u := by
  funext j
  by_cases hji : j = i
  · subst j; simp [coShadowInc, coShadowDec]; omega
  · simp [coShadowInc, coShadowDec, hji]


theorem coShadowDec_inc {n : ℕ} (i : Fin n) (u : Monomial n) :
    coShadowDec i (coShadowInc i u) = u := by
  funext j
  simp [coShadowDec, coShadowInc]


theorem degree_coShadowDec {n : ℕ} (i : Fin n) (u : Monomial n)
    (hi : 0 < u i) : degree (coShadowDec i u) + 1 = degree u := by
  simpa only [coShadowInc_dec i u hi] using
    (degree_coShadowInc i (coShadowDec i u)).symm


open scoped Classical in
/-- Dividing positive co-shadow elements by a fixed variable injects into `A`. -/
theorem ordinaryCoShadow_positive_card_le {n q : ℕ} (i : Fin n)
    (A : Finset (Monomial n)) :
    ((ordinaryCoShadow q A).filter (fun w => 0 < w i)).card ≤ A.card := by
  apply Finset.card_le_card_of_injOn (coShadowDec i)
  · intro w hw
    obtain ⟨hw, hi⟩ := Finset.mem_filter.mp hw
    obtain ⟨hd, hall⟩ := mem_ordinaryCoShadow.mp hw
    apply hall (coShadowDec i w)
    · have := degree_coShadowDec i w hi
      omega
    · intro j
      exact Nat.sub_le _ _
  · intro u hu v hv huv
    have hui := (Finset.mem_filter.mp hu).2
    have hvi := (Finset.mem_filter.mp hv).2
    calc
      u = coShadowInc i (coShadowDec i u) := (coShadowInc_dec i u hui).symm
      _ = coShadowInc i (coShadowDec i v) := congrArg (coShadowInc i) huv
      _ = v := coShadowInc_dec i v hvi


open scoped Classical in
/-- The positive part of a monomial family after division by one variable. -/
noncomputable def coShadowPositiveDivisors {n : ℕ} (i : Fin n)
    (A : Finset (Monomial n)) : Finset (Monomial n) :=
  (A.filter (fun u => 0 < u i)).image (coShadowDec i)

open scoped Classical in
/-- Positive co-shadow elements descend to the co-shadow of the divided family. -/
theorem coShadowDec_mem_ordinaryCoShadow {n q : ℕ} (hq : 1 ≤ q)
    (i : Fin n) {A : Finset (Monomial n)} {w : Monomial n}
    (hw : w ∈ ordinaryCoShadow q A) (hi : 0 < w i) :
    coShadowDec i w ∈ ordinaryCoShadow (q - 1) (coShadowPositiveDivisors i A) := by
  obtain ⟨hd, hall⟩ := mem_ordinaryCoShadow.mp hw
  apply mem_ordinaryCoShadow.mpr
  constructor
  · have := degree_coShadowDec i w hi
    omega
  · intro v hv hvw
    apply Finset.mem_image.mpr
    refine ⟨coShadowInc i v, Finset.mem_filter.mpr ⟨?_, ?_⟩, coShadowDec_inc i v⟩
    · apply hall (coShadowInc i v)
      · rw [degree_coShadowInc, hv]
        omega
      · intro j
        have hj := hvw j
        by_cases hji : j = i
        · subst j
          simp [coShadowDec, coShadowInc] at hj ⊢
          omega
        · simpa [coShadowInc, coShadowDec, hji] using hj
    · simp [coShadowInc]


open scoped Classical in
/-- Both elementary bounds for the positive part of a co-shadow. -/
theorem ordinaryCoShadow_positive_card_le_min {n q : ℕ} (hq : 1 ≤ q)
    (i : Fin n) (A : Finset (Monomial n)) :
    ((ordinaryCoShadow q A).filter (fun w => 0 < w i)).card ≤
      min A.card (ordinaryCoShadow (q - 1) (coShadowPositiveDivisors i A)).card := by
  apply le_min (ordinaryCoShadow_positive_card_le i A)
  apply Finset.card_le_card_of_injOn (coShadowDec i)
  · intro w hw
    obtain ⟨hw, hi⟩ := Finset.mem_filter.mp hw
    exact coShadowDec_mem_ordinaryCoShadow hq i hw hi
  · intro u hu v hv huv
    have hui := (Finset.mem_filter.mp hu).2
    have hvi := (Finset.mem_filter.mp hv).2
    calc
      u = coShadowInc i (coShadowDec i u) := (coShadowInc_dec i u hui).symm
      _ = coShadowInc i (coShadowDec i v) := congrArg (coShadowInc i) huv
      _ = v := coShadowInc_dec i v hvi


open scoped Classical in
theorem coShadowPositiveDivisors_subset_layer {n q : ℕ}
    (i : Fin n) {A : Finset (Monomial n)} (hA : A ⊆ ordinaryLayer n q) :
    coShadowPositiveDivisors i A ⊆ ordinaryLayer n (q - 1) := by
  intro v hv
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hv
  obtain ⟨hu, hi⟩ := Finset.mem_filter.mp hu
  apply mem_ordinaryLayer.mpr
  have hd := mem_ordinaryLayer.mp (hA hu)
  have := degree_coShadowDec i u hi
  omega


open scoped Classical in
/-- Split the co-shadow into its zero and positive parts in one variable. -/
theorem ordinaryCoShadow_card_split_le {n q : ℕ} (hq : 1 ≤ q)
    (i : Fin n) (A : Finset (Monomial n)) :
    (ordinaryCoShadow q A).card ≤
      ((ordinaryCoShadow q A).filter (fun w => w i = 0)).card +
        min A.card (ordinaryCoShadow (q - 1) (coShadowPositiveDivisors i A)).card := by
  have hsplit := (ordinaryCoShadow q A).card_filter_add_card_filter_not
    (fun w => w i = 0)
  have hbound := ordinaryCoShadow_positive_card_le_min hq i A
  simp only [← Nat.pos_iff_ne_zero] at hsplit
  omega


end WaringEsymm4.LogBorder
