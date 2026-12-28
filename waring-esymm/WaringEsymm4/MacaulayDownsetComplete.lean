module

public import WaringEsymm4.MacaulaySubbinomialGrowth

/-!
Auxiliary results for the ordinary Macaulay growth problem.

The general numerical superadditivity and multiset compression arguments
are not established in this file. The unconditional strict Q-module growth
step is proved only from degree three to degree four.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open QModule

/-- Identify the leading index from its two bounding binomial coefficients. -/
theorem macaulayTop_eq_of_bounds {a q k : ℕ} (hq : 1 ≤ q) (hk : q ≤ k)
    (hlo : Nat.choose k q ≤ a) (hhi : a < Nat.choose (k + 1) q) :
    macaulayTop a q = k := by
  have ha : 0 < a := (Nat.choose_pos hk).trans_le hlo
  have ht := macaulayTop_maximal ha hq
  apply Nat.le_antisymm
  · by_contra hn
    have hm := Nat.choose_le_choose q (show k + 1 ≤ macaulayTop a q by omega)
    omega
  · exact ht.2.2 k hlo

/-- Exact recurrence throughout a binomial interval, including zero remainder. -/
theorem macaulayUp_binomial_add {q k r : ℕ} (hk : q + 1 ≤ k)
    (hr : r < Nat.choose k q) :
    macaulayUp (Nat.choose k (q + 1) + r) (q + 1) =
      Nat.choose (k + 1) (q + 2) + macaulayUp r q := by
  have hp := Nat.choose_pos hk
  have hpas := Nat.choose_succ_succ' k q
  have ht : macaulayTop (Nat.choose k (q + 1) + r) (q + 1) = k :=
    macaulayTop_eq_of_bounds (by omega) hk (by omega) (by omega)
  rw [macaulayUp, ite_eq_right (show Nat.choose k (q + 1) + r ≠ 0 by omega), ht]
  simp

/-- The greedy remainder fits below the binomial coefficient of lower degree. -/
theorem macaulayTop_remainder_lt {a q : ℕ} (ha : 0 < a) :
    a - Nat.choose (macaulayTop a (q + 1)) (q + 1) <
      Nat.choose (macaulayTop a (q + 1)) q := by
  let k := macaulayTop a (q + 1)
  have ht := macaulayTop_maximal ha (show 1 ≤ q + 1 by omega)
  have hn : a < Nat.choose (k + 1) (q + 1) := by
    by_contra h
    have hh := ht.2.2 (k + 1) (by omega)
    change k + 1 ≤ k at hh
    omega
  have hpas := Nat.choose_succ_succ' k q
  have hlo : Nat.choose k (q + 1) ≤ a := ht.2.1
  change a - Nat.choose k (q + 1) < Nat.choose k q
  omega

/-- The growth operator never decreases the size of a positive-degree layer. -/
theorem le_macaulayUp (a q : ℕ) (hq : 1 ≤ q) : a ≤ macaulayUp a q := by
  induction q generalizing a with
  | zero => omega
  | succ q ih =>
    by_cases ha : a = 0
    · subst a; simp
    have hap : 0 < a := by omega
    have ht := macaulayTop_maximal hap (show 1 ≤ q + 1 by omega)
    cases q with
    | zero =>
      rw [macaulayUp_one]
      have hp := Nat.add_one_mul_choose_eq a 1
      simp only [Nat.choose_one_right] at hp
      nlinarith
    | succ q =>
      have hi := ih (a - Nat.choose (macaulayTop a (q + 1 + 1)) (q + 1 + 1))
        (show 1 ≤ q + 1 by omega)
      have hp := Nat.choose_succ_succ' (macaulayTop a (q + 1 + 1)) (q + 1 + 1)
      have hlo := ht.2.1
      rw [macaulayUp, ite_eq_right ha]
      simp only [Nat.add_assoc, Nat.reduceAdd] at hp hi hlo ⊢
      omega

/-- Split one variable from a monomial of positive degree. Both factors divide it. -/
theorem monomial_split_one {n q : ℕ} {u : Monomial n}
    (hu : degree u = q + 1) :
    ∃ v w : Monomial n, degree v = 1 ∧ degree w = q ∧
      v ≤ u ∧ w ≤ u ∧ v + w = u := by
  classical
  have hp : ∃ i, 0 < u i := by
    by_contra hn
    have hz : ∀ i, u i = 0 := by simpa only [not_exists, not_lt, Nat.le_zero] using hn
    simp [degree, hz] at hu
  obtain ⟨i, hi⟩ := hp
  let v : Monomial n := fun j => if j = i then 1 else 0
  let w : Monomial n := Function.update u i (u i - 1)
  have hv : degree v = 1 := by simp [v, degree]
  have he : v + w = u := by
    funext j
    by_cases hj : j = i
    · subst j; simp [v, w]; omega
    · simp [v, w, hj]
  have hw : degree w = q := by
    have hs : degree (v + w) = degree v + degree w := by
      simp [degree, Finset.sum_add_distrib]
    rw [he, hu, hv] at hs
    omega
  refine ⟨v, w, hv, hw, ?_, ?_, he⟩
  · intro j
    have hh := congrFun he j
    change v j + w j = u j at hh
    exact hh ▸ Nat.le_add_right (v j) (w j)
  · intro j
    have hh := congrFun he j
    change v j + w j = u j at hh
    exact hh ▸ Nat.le_add_left (w j) (v j)

private def monomialPairSum {n : ℕ} : Sym2 (Monomial n) → Monomial n :=
  Sym2.lift ⟨fun v w => v + w, fun v w => add_comm v w⟩

open scoped Classical in
/-- Vanishing in one layer of a downset forces vanishing in the next layer. -/
theorem downset_layer_zero_propagates {n q : ℕ} (D : Set (Monomial n))
    (hD : ∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D)
    (hz : ((ordinaryLayer n q).filter (· ∈ D)).card = 0) :
    ((ordinaryLayer n (q + 1)).filter (· ∈ D)).card = 0 := by
  have he := Finset.card_eq_zero.mp hz
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro u hu
  obtain ⟨hu, huD⟩ := Finset.mem_filter.mp hu
  obtain ⟨v, w, _, hw, _, hwu, _⟩ := monomial_split_one (mem_ordinaryLayer.mp hu)
  have hwmem : w ∈ (ordinaryLayer n q).filter (· ∈ D) :=
    Finset.mem_filter.mpr ⟨mem_ordinaryLayer.mpr hw, hD huD hwu⟩
  rw [he] at hwmem
  exact Finset.notMem_empty _ hwmem

open scoped Classical in
/-- The ordinary downset Macaulay bound at degree one. -/
theorem downset_card_le_macaulayUp_one {n : ℕ} (D : Set (Monomial n))
    (hD : ∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) :
    ((ordinaryLayer n 2).filter (· ∈ D)).card ≤
      macaulayUp ((ordinaryLayer n 1).filter (· ∈ D)).card 1 := by
  let B := (ordinaryLayer n 1).filter (· ∈ D)
  have hsub : (ordinaryLayer n 2).filter (· ∈ D) ⊆
      B.sym2.image monomialPairSum := by
    intro u hu
    obtain ⟨hu, huD⟩ := Finset.mem_filter.mp hu
    obtain ⟨v, w, hv, hw, hvu, hwu, he⟩ :=
      monomial_split_one (q := 1) (mem_ordinaryLayer.mp hu)
    have hvB : v ∈ B := Finset.mem_filter.mpr
      ⟨mem_ordinaryLayer.mpr hv, hD huD hvu⟩
    have hwB : w ∈ B := Finset.mem_filter.mpr
      ⟨mem_ordinaryLayer.mpr hw, hD huD hwu⟩
    exact Finset.mem_image.mpr ⟨s(v, w), Finset.mk_mem_sym2_iff.mpr ⟨hvB, hwB⟩, he⟩
  calc
    _ ≤ (B.sym2.image monomialPairSum).card := Finset.card_le_card hsub
    _ ≤ B.sym2.card := Finset.card_image_le
    _ = Nat.choose (B.card + 1) 2 := Finset.card_sym2 B
    _ = _ := (macaulayUp_one B.card).symm

private theorem sum_macaulayUp_one_le {ι : Type*} (t : Finset ι) (f : ι → ℕ) :
    (∑ i ∈ t, macaulayUp (f i) 1) ≤ macaulayUp (∑ i ∈ t, f i) 1 := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | @insert i t hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact (Nat.add_le_add_left ih _).trans (macaulayUp_superadditive_one _ _)

open scoped Classical in
/-- Unconditional strict Q-module growth from degree three to degree four. -/
theorem q_module_strict_subbinomial_step_three {n s : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (hstart : (survivors (layer n 3) L).card < Nat.choose (1 + s) 1) :
    (survivors (layer n 4) L).card < Nat.choose (2 + s) 2 := by
  have hcur : (∑ i : Fin n, (cyclicLayer L i 1).card) < Nat.choose (1 + s) 1 := by
    simpa only [survivors_card_eq_sum_cyclicLayer] using hstart
  have hcyc (i : Fin n) : (cyclicLayer L i 2).card ≤
      macaulayUp (cyclicLayer L i 1).card 1 :=
    downset_card_le_macaulayUp_one (cyclicStandard L i)
      (fun _ _ hv huv => cyclicStandard_downward L hL i hv huv)
  have hsum := Finset.sum_le_sum (fun (i : Fin n) (_ : i ∈ Finset.univ) => hcyc i)
  have hnum := sum_macaulayUp_one_le Finset.univ
    (fun i : Fin n => (cyclicLayer L i 1).card)
  have hstrict := macaulayUp_lt_choose (by omega : 1 ≤ 1) hcur
  rw [show 4 = 2 + 2 by rfl, survivors_card_eq_sum_cyclicLayer]
  exact (hsum.trans hnum).trans_lt hstrict


end WaringEsymm4.LogBorder
