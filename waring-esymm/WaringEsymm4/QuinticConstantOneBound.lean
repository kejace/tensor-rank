module

public import WaringEsymm4.QModuleMacaulayGrowth

/-! Exact cubic graph capacities and the numerical quintic endgame. -/

@[expose] public section
namespace WaringEsymm4.QuinticConstantOne
open QModule

/-- Arcs with a fixed squared coordinate. -/
def row {n : ℕ} (E : Finset (Fin n × Fin n)) (i : Fin n) :=
  E.filter (fun p => p.1 = i)

/-- Surviving pure cubes. -/
def loops {n : ℕ} (E : Finset (Fin n × Fin n)) :=
  Finset.univ.filter (fun i : Fin n => (i, i) ∈ E)

/-- Mutually connected unordered pairs, oriented by the index order. -/
def reciprocal {n : ℕ} (E : Finset (Fin n × Fin n)) :=
  (Finset.univ ×ˢ Finset.univ).filter (fun p : Fin n × Fin n =>
    p.1 < p.2 ∧ p ∈ E ∧ (p.2, p.1) ∈ E)

/-- Exact capacity of the cubic graph in degree four. -/
def P4 {n : ℕ} (E : Finset (Fin n × Fin n)) : ℕ :=
  (∑ i : Fin n, Nat.choose (row E i).card 2) + (loops E).card + (reciprocal E).card

@[simp] public theorem P4_empty (n : ℕ) : P4 (∅ : Finset (Fin n × Fin n)) = 0 := by
  simp [P4, row, loops, reciprocal]

private def rowPairs {n : ℕ} (E : Finset (Fin n × Fin n)) :=
  Finset.univ.biUnion (fun i => (row E i).powersetCard 2)

private theorem rowPairs_card {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (rowPairs E).card = ∑ i : Fin n, Nat.choose (row E i).card 2 := by
  classical
  rw [rowPairs, Finset.card_biUnion]
  · simp
  · intro i _ j _ hij
    apply Finset.disjoint_left.mpr
    intro s hsi hsj
    obtain ⟨hsi, hc⟩ := Finset.mem_powersetCard.mp hsi
    obtain ⟨hsj, _⟩ := Finset.mem_powersetCard.mp hsj
    obtain ⟨p, hp⟩ := Finset.card_pos.mp (show 0 < s.card by omega)
    exact hij ((Finset.mem_filter.mp (hsi hp)).2.symm.trans
      (Finset.mem_filter.mp (hsj hp)).2)

private def reciprocalPairs {n : ℕ} (E : Finset (Fin n × Fin n)) :=
  (reciprocal E).image (fun p => ({p, (p.2, p.1)} : Finset (Fin n × Fin n)))

private def loopArcs {n : ℕ} (E : Finset (Fin n × Fin n)) :=
  E.filter (fun p => p.1 = p.2)

private theorem reciprocalPairs_card {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (reciprocalPairs E).card = (reciprocal E).card := by
  apply Finset.card_image_of_injOn
  intro p hp q hq heq
  change ({p, (p.2, p.1)} : Finset _) = {q, (q.2, q.1)} at heq
  have hpq : p ∈ ({q, (q.2, q.1)} : Finset (Fin n × Fin n)) := by
    rw [← heq]
    simp
  simp only [Finset.mem_insert, Finset.mem_singleton] at hpq
  rcases hpq with rfl | hpq
  · rfl
  · have hp' := (Finset.mem_filter.mp hp).2.1
    have hq' := (Finset.mem_filter.mp hq).2.1
    rw [hpq] at hp'
    exact False.elim (lt_asymm hp' hq')

private theorem loopArcs_card {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (loopArcs E).card = (loops E).card := by
  apply Finset.card_bij (fun p _ => p.1)
  · intro p hp
    obtain ⟨hp, hd⟩ := Finset.mem_filter.mp hp
    have heq : p = (p.1, p.1) := Prod.ext rfl hd.symm
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, heq ▸ hp⟩
  · intro p hp q hq heq
    have hp' := (Finset.mem_filter.mp hp).2
    have hq' := (Finset.mem_filter.mp hq).2
    exact Prod.ext heq (hp'.symm.trans (heq.trans hq'))
  · intro i hi
    exact ⟨(i, i), Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hi).2, rfl⟩, rfl⟩

private theorem pair_packing {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (∑ i : Fin n, Nat.choose (row E i).card 2) + (reciprocal E).card +
      Nat.choose (loops E).card 2 ≤ Nat.choose E.card 2 := by
  classical
  let A := rowPairs E
  let B := reciprocalPairs E
  let C := (loopArcs E).powersetCard 2
  have hab : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro s hs ht
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hs
    have hi := (Finset.mem_powersetCard.mp hi).1
    have h1 := (Finset.mem_filter.mp (hi (by simp : p ∈ {p, (p.2, p.1)}))).2
    have h2 := (Finset.mem_filter.mp (hi (by simp : (p.2, p.1) ∈ {p, (p.2, p.1)}))).2
    exact (ne_of_lt (Finset.mem_filter.mp hp).2.1) (h1.trans h2.symm)
  have hac : Disjoint A C := by
    apply Finset.disjoint_left.mpr
    intro s hs ht
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hs
    obtain ⟨hi, hc⟩ := Finset.mem_powersetCard.mp hi
    have ht := (Finset.mem_powersetCard.mp ht).1
    obtain ⟨p, q, hpq, heq⟩ := Finset.card_eq_two.mp hc
    subst s
    have hp : p ∈ ({p, q} : Finset _) := by simp
    have hq : q ∈ ({p, q} : Finset _) := by simp
    have hp' := (Finset.mem_filter.mp (hi hp)).2
    have hq' := (Finset.mem_filter.mp (hi hq)).2
    have hp'' := (Finset.mem_filter.mp (ht hp)).2
    have hq'' := (Finset.mem_filter.mp (ht hq)).2
    exact hpq (Prod.ext (hp'.trans hq'.symm)
      (hp''.symm.trans ((hp'.trans hq'.symm).trans hq'')))
  have hbc : Disjoint B C := by
    apply Finset.disjoint_left.mpr
    intro s hs ht
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hs
    have ht := (Finset.mem_powersetCard.mp ht).1
    have hp' := (Finset.mem_filter.mp (ht (by simp : p ∈ {p, (p.2, p.1)}))).2
    exact (ne_of_lt (Finset.mem_filter.mp hp).2.1) hp'
  have hsub : (A ∪ B) ∪ C ⊆ E.powersetCard 2 := by
    intro s hs
    rcases Finset.mem_union.mp hs with hs | hs
    · rcases Finset.mem_union.mp hs with hs | hs
      · obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hs
        obtain ⟨hi, hc⟩ := Finset.mem_powersetCard.mp hi
        exact Finset.mem_powersetCard.mpr
          ⟨hi.trans (Finset.filter_subset _ _), hc⟩
      · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hs
        have hp := (Finset.mem_filter.mp hp).2
        have hne : p ≠ (p.2, p.1) := by
          intro h
          exact (ne_of_lt hp.1) (congrArg Prod.fst h)
        apply Finset.mem_powersetCard.mpr
        exact ⟨by
          intro q hq
          simp only [Finset.mem_insert, Finset.mem_singleton] at hq
          rcases hq with rfl | rfl
          · exact hp.2.1
          · exact hp.2.2, by simp [hne]⟩
    · obtain ⟨hs, hc⟩ := Finset.mem_powersetCard.mp hs
      exact Finset.mem_powersetCard.mpr
        ⟨hs.trans (Finset.filter_subset _ _), hc⟩
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨hac, hbc⟩),
    Finset.card_union_of_disjoint hab] at hcard
  simpa [A, B, C, rowPairs_card, reciprocalPairs_card, Finset.card_powersetCard,
    loopArcs_card] using hcard

/-- The exponent vector of one variable. -/
def unit {n : ℕ} (i : Fin n) : Monomial n := fun k => if k = i then 1 else 0

/-- The cubic represented by an arc. -/
def cubic {n : ℕ} (i j : Fin n) : Monomial n := fun k => 2 * unit i k + unit j k

private theorem degree_unit {n : ℕ} (i : Fin n) : degree (unit i) = 1 := by
  simp [degree, unit]

private theorem peel {n : ℕ} (u : Monomial n) (i : Fin n) (d : ℕ) (hi : d ≤ u i) :
    degree (fun k => u k - if k = i then d else 0) + d = degree u := by
  classical
  have hle (k : Fin n) (_ : k ∈ Finset.univ) :
      (if k = i then d else 0) ≤ u k := by
    split_ifs with h
    · subst k; exact hi
    · exact Nat.zero_le _
  have hs : (∑ k : Fin n, if k = i then d else 0) = d := by simp
  have hd : d ≤ degree u := hi.trans
    (Finset.single_le_sum (fun k _ => Nat.zero_le (u k)) (Finset.mem_univ i))
  unfold degree
  rw [Finset.sum_tsub_distrib _ hle, hs]
  exact Nat.sub_add_cancel hd

private theorem degree_two {n : ℕ} (u : Monomial n) (hu : degree u = 2) :
    ∃ j k, u = fun t => unit j t + unit k t := by
  classical
  have hpos : 0 < ∑ i, u i := by change 0 < degree u; omega
  obtain ⟨j, _, hj⟩ := Finset.sum_pos_iff.mp hpos
  let v : Monomial n := fun t => u t - unit j t
  have hv : degree v = 1 := by
    have h := peel u j 1 hj
    change degree v + 1 = degree u at h
    omega
  have hpos' : 0 < ∑ i, v i := by change 0 < degree v; omega
  obtain ⟨k, _, hk⟩ := Finset.sum_pos_iff.mp hpos'
  have hle : (fun t => unit j t + unit k t) ≤ u := by
    intro t
    dsimp [v, unit] at hk ⊢
    by_cases htj : t = j <;> by_cases htk : t = k <;> simp_all [v, unit] <;> omega
  have hd : degree (fun t => unit j t + unit k t) = 2 := by
    simp [degree, Finset.sum_add_distrib, unit]
  exact ⟨j, k, (eq_of_le_of_degree_eq hle (hd.trans hu.symm)).symm⟩

private def quarticRow {n : ℕ} (i : Fin n) (s : Finset (Fin n × Fin n)) :
    Monomial n := fun t => 2 * unit i t + ∑ p ∈ s, unit p.2 t

private def quarticLoop {n : ℕ} (i : Fin n) : Monomial n := fun t => 4 * unit i t

private def quarticPair {n : ℕ} (p : Fin n × Fin n) : Monomial n :=
  fun t => 2 * unit p.1 t + 2 * unit p.2 t

private def capacity {n : ℕ} (E : Finset (Fin n × Fin n)) : Finset (Monomial n) := by
  classical
  exact ((Finset.univ.biUnion fun i =>
    ((row E i).powersetCard 2).image (quarticRow i)) ∪
      (loops E).image quarticLoop) ∪ (reciprocal E).image quarticPair

private theorem capacity_card {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (capacity E).card ≤ P4 E := by
  classical
  unfold capacity P4
  apply (Finset.card_union_le _ _).trans
  apply Nat.add_le_add
  · apply (Finset.card_union_le _ _).trans
    apply Nat.add_le_add
    · apply (Finset.card_biUnion_le).trans
      apply Finset.sum_le_sum
      intro i _
      exact (Finset.card_image_le).trans_eq (Finset.card_powersetCard _ _)
    · exact Finset.card_image_le
  · exact Finset.card_image_le

/-- Every surviving quartic is counted by its cubic graph capacity. -/
public theorem q4_survivors_le_P4 {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (E : Finset (Fin n × Fin n))
    (hE : ∀ i j, (i, j) ∈ E ↔ cubic i j ∉ L) :
    (survivors (layer n 4) L).card ≤ P4 E := by
  classical
  apply (Finset.card_le_card (show survivors (layer n 4) L ⊆ capacity E from ?_)).trans
    (capacity_card E)
  intro w hw
  obtain ⟨hw, hwL⟩ := Finset.mem_filter.mp hw
  obtain ⟨hd, i, hi⟩ := mem_layer.mp hw
  let v : Monomial n := fun t => w t - if t = i then 2 else 0
  have hv : degree v = 2 := by
    have hp := peel w i 2 hi
    change degree v + 2 = degree w at hp
    omega
  obtain ⟨j, k, hjk⟩ := degree_two v hv
  have hwshape : w = fun t => 2 * unit i t + unit j t + unit k t := by
    funext t
    have ht := congrFun hjk t
    dsimp [v] at ht
    by_cases hti : t = i
    · subst t
      simp only [unit, ite_true] at ht ⊢
      omega
    · simpa [unit, hti] using ht
  have survive (a b : Fin n) (hab : cubic a b ≤ w) : (a, b) ∈ E :=
    (hE a b).mpr (fun h => hwL (hL h hab))
  have hij : (i, j) ∈ E := survive i j (by
    intro t; rw [hwshape]; dsimp [cubic]; omega)
  have hik : (i, k) ∈ E := survive i k (by
    intro t; rw [hwshape]; dsimp [cubic]; omega)
  by_cases hjk' : j = k
  · subst k
    by_cases hij' : i = j
    · subst j
      apply Finset.mem_union_left
      apply Finset.mem_union_right
      apply Finset.mem_image.mpr
      refine ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hij⟩, ?_⟩
      funext t
      rw [hwshape]
      dsimp [quarticLoop]
      omega
    · have hji : (j, i) ∈ E := survive j i (by
        intro t; rw [hwshape]; dsimp [cubic]; omega)
      apply Finset.mem_union_right
      apply Finset.mem_image.mpr
      rcases lt_or_gt_of_ne hij' with hlt | hgt
      · refine ⟨(i, j), Finset.mem_filter.mpr ⟨by simp, hlt, hij, hji⟩, ?_⟩
        funext t; rw [hwshape]; dsimp [quarticPair]; omega
      · refine ⟨(j, i), Finset.mem_filter.mpr ⟨by simp, hgt, hji, hij⟩, ?_⟩
        funext t; rw [hwshape]; dsimp [quarticPair]; omega
  · apply Finset.mem_union_left
    apply Finset.mem_union_left
    apply Finset.mem_biUnion.mpr
    refine ⟨i, Finset.mem_univ _, Finset.mem_image.mpr ⟨{(i, j), (i, k)}, ?_, ?_⟩⟩
    · apply Finset.mem_powersetCard.mpr
      refine ⟨?_, by simp [hjk']⟩
      intro p hp
      simp only [Finset.mem_insert, Finset.mem_singleton] at hp
      rcases hp with rfl | rfl
      · exact Finset.mem_filter.mpr ⟨hij, rfl⟩
      · exact Finset.mem_filter.mpr ⟨hik, rfl⟩
    · funext t
      rw [hwshape]
      simp [quarticRow, hjk', add_assoc]

/-- The surviving cubic graph of an exponent ideal. -/
noncomputable def cubicGraph {n : ℕ} (L : Set (Monomial n)) :
    Finset (Fin n × Fin n) := by
  classical
  exact (Finset.univ ×ˢ Finset.univ).filter (fun p : Fin n × Fin n => cubic p.1 p.2 ∉ L)

private theorem cubic_injective {n : ℕ} :
    Function.Injective (fun p : Fin n × Fin n => cubic p.1 p.2) := by
  intro ⟨i, j⟩ ⟨k, l⟩ heq
  have hik : i = k := by
    have h := congrFun heq i
    by_contra hne
    simp [cubic, unit, hne] at h
    split_ifs at h <;> omega
  subst k
  have hjl : j = l := by
    have h := congrFun heq j
    by_contra hne
    simp [cubic, unit, hne] at h
  exact Prod.ext rfl hjl

private theorem degree_one {n : ℕ} (u : Monomial n) (hu : degree u = 1) :
    ∃ j, u = unit j := by
  classical
  have hpos : 0 < ∑ i, u i := by change 0 < degree u; omega
  obtain ⟨j, _, hj⟩ := Finset.sum_pos_iff.mp hpos
  refine ⟨j, (eq_of_le_of_degree_eq ?_ ((degree_unit j).trans hu.symm)).symm⟩
  intro t
  by_cases ht : t = j
  · subst t; simp only [unit, ite_true]; omega
  · simp [unit, ht]

private theorem cubicGraph_card {n : ℕ} (L : Set (Monomial n)) :
    (cubicGraph L).card = (survivors (layer n 3) L).card := by
  classical
  apply Finset.card_bij (fun p _ => cubic p.1 p.2)
  · intro p hp
    apply Finset.mem_filter.mpr
    refine ⟨mem_layer.mpr ⟨?_, ?_⟩, (Finset.mem_filter.mp hp).2⟩
    · simp [degree, cubic, Finset.sum_add_distrib, unit]
    · exact ⟨p.1, by simp [cubic, unit]⟩
  · intro p _ q _ hpq
    exact cubic_injective hpq
  · intro w hw
    obtain ⟨hw, hwL⟩ := Finset.mem_filter.mp hw
    obtain ⟨hd, i, hi⟩ := mem_layer.mp hw
    let v : Monomial n := fun t => w t - if t = i then 2 else 0
    have hv : degree v = 1 := by
      have hp := peel w i 2 hi
      change degree v + 2 = degree w at hp
      omega
    obtain ⟨j, hj⟩ := degree_one v hv
    have heq : cubic i j = w := by
      funext t
      have ht := congrFun hj t
      dsimp [v] at ht
      by_cases hti : t = i
      · subst t
        simp only [unit, ite_true] at ht
        simp only [cubic, unit, ite_true]
        omega
      · simpa [cubic, unit, hti] using ht.symm
    exact ⟨(i, j), Finset.mem_filter.mpr ⟨by simp, heq ▸ hwL⟩, heq⟩

/-- The ballot obstruction for quintics. -/
def H2 (w : ℕ) : ℕ := if w ≤ 4 then 0 else (w + 1) * w * (w - 4) / 6

private theorem choose_two_identity (m : ℕ) :
    2 * Nat.choose m 2 = m * (m - 1) := by
  cases m with
  | zero => simp
  | succ m =>
    simpa [Nat.choose_one_right, Nat.mul_comm] using (Nat.add_one_mul_choose_eq m 1).symm

/-- The exact universal graph bound; the nonempty hypothesis is conventional. -/
public theorem P4_le_one_add_choose {n : ℕ} (E : Finset (Fin n × Fin n))
    (_hE : 1 ≤ E.card) : P4 E ≤ 1 + Nat.choose E.card 2 := by
  have hp := pair_packing E
  have hl : (loops E).card ≤ 1 + Nat.choose (loops E).card 2 := by
    generalize (loops E).card = l
    have hc := choose_two_identity l
    have hs : l - 1 + 1 = l ∨ l = 0 := by omega
    rcases hs with hs | rfl
    · have hsq := Nat.zero_le ((l - 1) * (l - 1))
      nlinarith
    · simp
  unfold P4
  omega

private theorem threshold_core {n w : ℕ} (hw : 6 ≤ w) (hn : n ≤ 2 * w) :
    n + 1 < H2 w := by
  rw [H2, ite_eq_right (by omega)]
  have hs : w - 4 + 4 = w := by omega
  have hz : w - 6 + 6 = w := by omega
  have hp : 6 * (n + 2) ≤ (w + 1) * w * (w - 4) := by
    generalize hzdef : w - 6 = z at *
    have he : w = z + 6 := by omega
    have he' : w - 4 = z + 2 := by omega
    rw [he', he]
    nlinarith [Nat.zero_le (z ^ 3), Nat.zero_le (z ^ 2)]
  omega

/-- The requested infinite-range threshold, with natural-number division. -/
public theorem quintic_threshold {n : ℕ} (hn : 11 ≤ n) :
    n + 1 < H2 (n / 2 + 1) :=
  threshold_core (by omega) (by omega)

/-- The first forbidden weight is floor((n-1)/2)+1, in both parities. -/
public theorem quintic_threshold_sharp {n : ℕ} (hn : 11 ≤ n) :
    n + 1 < H2 ((n - 1) / 2 + 1) :=
  threshold_core (by omega) (by omega)

/-- Every admissible weight is strictly below half the number of variables. -/
public theorem quintic_W_lt_half_n {n W : ℕ} (hn : 11 ≤ n)
    (hW : H2 W ≤ n + 1) : W ≤ (n - 1) / 2 := by
  by_contra h
  have hw : (n - 1) / 2 + 1 ≤ W := by omega
  have h6 : 6 ≤ W := by omega
  have hnW : n ≤ 2 * W := by omega
  exact (not_lt_of_ge hW) (threshold_core h6 hnW)

/-- The numerical contradiction excluding the constant-zero endpoint. -/
public theorem quintic_constant_one_contradiction {n W m : ℕ} (hn : 11 ≤ n)
    (hW : W ≤ (n - 1) / 2) (hm : m ≤ n - 1) :
    1 + Nat.choose m 2 + W * (n - 1 - m) < Nat.choose n 2 - 1 := by
  have hc := choose_two_identity n
  have hm' := choose_two_identity m
  have hsub : n - 1 + 1 = n := by omega
  have hd : n - 1 - m + m = n - 1 := by omega
  have hw : 2 * W ≤ n - 1 := by omega
  have hmul := Nat.mul_le_mul_right (n - 1 - m) hw
  have hmc : 2 * Nat.choose m 2 ≤ m * m := by
    nlinarith [Nat.mul_le_mul_left m (Nat.sub_le m 1)]
  have hpos := Nat.zero_le (m * (n - 1 - m))
  have hstrict : 2 * (1 + Nat.choose m 2 + W * (n - 1 - m)) + 2 <
      2 * Nat.choose n 2 := by
    nlinarith
  omega

/-- The exact cubic-to-quartic growth bound for any exponent ideal. -/
public theorem q4_survivors_le_one_add_choose {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) :
    (survivors (layer n 4) L).card ≤
      1 + Nat.choose (survivors (layer n 3) L).card 2 := by
  classical
  have hcap := q4_survivors_le_P4 L hL (cubicGraph L) (by
    intro i j; simp [cubicGraph])
  by_cases hzero : (cubicGraph L).card = 0
  · have he := Finset.card_eq_zero.mp hzero
    rw [he, P4_empty] at hcap
    omega
  · have h := P4_le_one_add_choose (cubicGraph L) (by omega)
    rw [cubicGraph_card] at h
    exact hcap.trans h

/-- No cubic survivors implies no quartic survivors. -/
public theorem q4_survivors_eq_zero {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (hm : (survivors (layer n 3) L).card = 0) :
    (survivors (layer n 4) L).card = 0 := by
  classical
  have he : cubicGraph L = ∅ := Finset.card_eq_zero.mp ((cubicGraph_card L).trans hm)
  have h := q4_survivors_le_P4 L hL (cubicGraph L) (by
    intro i j; simp [cubicGraph])
  rw [he, P4_empty] at h
  omega

private theorem choose_merge {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Nat.choose a 2 + Nat.choose b 2 ≤ Nat.choose (a + b - 1) 2 := by
  have h1 := choose_two_identity a
  have h2 := choose_two_identity b
  have h3 := choose_two_identity (a + b - 1)
  have ha' : a - 1 + 1 = a := by omega
  have hb' : b - 1 + 1 = b := by omega
  have hab1 : a + b - 1 + 1 = a + b := by omega
  have hab : a + b - 1 - 1 + 2 = a + b := by omega
  nlinarith [Nat.zero_le ((a - 1) * (b - 1))]

private theorem concentration {α : Type*} [DecidableEq α] (s : Finset α) (a : α → ℕ)
    (ha : ∀ i ∈ s, 1 ≤ a i) :
    (∑ i ∈ s, Nat.choose (a i) 2) ≤ Nat.choose ((∑ i ∈ s, a i) + 1 - s.card) 2 := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    have hs : s.card ≤ ∑ j ∈ s, a j := by
      simpa using Finset.sum_le_sum (fun j hj => ha j (Finset.mem_insert_of_mem hj))
    have hb : 1 ≤ (∑ j ∈ s, a j) + 1 - s.card := by omega
    have h := choose_merge (ha i (by simp)) hb
    have hih := ih (fun j hj => ha j (Finset.mem_insert_of_mem hj))
    simp only [Finset.sum_insert hi, Finset.card_insert_of_notMem hi]
    have heq : a i + ((∑ j ∈ s, a j) + 1 - s.card) - 1 =
        a i + (∑ j ∈ s, a j) + 1 - (s.card + 1) := by omega
    rw [← heq]
    omega

/-- The nonempty rows of the cubic graph. -/
def occupiedRows {n : ℕ} (E : Finset (Fin n × Fin n)) := E.image Prod.fst

private theorem row_positive {n : ℕ} (E : Finset (Fin n × Fin n))
    {i : Fin n} (hi : i ∈ occupiedRows E) : 1 ≤ (row E i).card := by
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hi
  exact Finset.card_pos.mpr ⟨p, Finset.mem_filter.mpr ⟨hp, rfl⟩⟩

private theorem row_mass {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (∑ i ∈ occupiedRows E, (row E i).card) = E.card := by
  exact (Finset.card_eq_sum_card_fiberwise
    (fun p hp => Finset.mem_image_of_mem Prod.fst hp)).symm

private theorem row_concentration {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (∑ i : Fin n, Nat.choose (row E i).card 2) ≤
      Nat.choose (E.card + 1 - (occupiedRows E).card) 2 := by
  have h := concentration (occupiedRows E) (fun i => (row E i).card)
    (fun i hi => row_positive E hi)
  rw [row_mass] at h
  have heq : (∑ i ∈ occupiedRows E, Nat.choose (row E i).card 2) =
      ∑ i : Fin n, Nat.choose (row E i).card 2 := by
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i _ hi
    have he : row E i = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro p hp
      obtain ⟨hp, hp'⟩ := Finset.mem_filter.mp hp
      exact hi (hp' ▸ Finset.mem_image_of_mem Prod.fst hp)
    simp [he]
  rwa [heq] at h

private theorem loops_add_reciprocal_le {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (loops E).card + (reciprocal E).card ≤ E.card := by
  have hd : Disjoint (loopArcs E) (reciprocal E) := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact (ne_of_lt (Finset.mem_filter.mp hq).2.1) (Finset.mem_filter.mp hp).2
  have hs : loopArcs E ∪ reciprocal E ⊆ E := by
    intro p hp
    rcases Finset.mem_union.mp hp with hp | hp
    · exact (Finset.mem_filter.mp hp).1
    · exact (Finset.mem_filter.mp hp).2.2.1
  have h := Finset.card_le_card hs
  rwa [Finset.card_union_of_disjoint hd, loopArcs_card] at h

private theorem loops_le_rows {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (loops E).card ≤ (occupiedRows E).card := by
  apply Finset.card_le_card
  intro i hi
  exact Finset.mem_image.mpr ⟨(i, i), (Finset.mem_filter.mp hi).2, rfl⟩

private theorem reciprocal_le_choose_rows {n : ℕ} (E : Finset (Fin n × Fin n)) :
    (reciprocal E).card ≤ Nat.choose (occupiedRows E).card 2 := by
  let f : Fin n × Fin n → Finset (Fin n) := fun p => {p.1, p.2}
  have hinj : Set.InjOn f (reciprocal E) := by
    intro p hp q hq heq
    have hltp := (Finset.mem_filter.mp hp).2.1
    have hltq := (Finset.mem_filter.mp hq).2.1
    have h1 : p.1 ∈ ({q.1, q.2} : Finset (Fin n)) := by
      change p.1 ∈ f q
      rw [← heq]
      simp [f]
    have h2 : p.2 ∈ ({q.1, q.2} : Finset (Fin n)) := by
      change p.2 ∈ f q
      rw [← heq]
      simp [f]
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
    apply Prod.ext <;> omega
  have hsub : (reciprocal E).image f ⊆ (occupiedRows E).powersetCard 2 := by
    intro s hs
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hs
    have hp := (Finset.mem_filter.mp hp).2
    apply Finset.mem_powersetCard.mpr
    refine ⟨?_, by simp [f, ne_of_lt hp.1]⟩
    intro i hi
    simp only [f, Finset.mem_insert, Finset.mem_singleton] at hi
    rcases hi with rfl | rfl
    · exact Finset.mem_image.mpr ⟨p, hp.2.1, rfl⟩
    · exact Finset.mem_image.mpr ⟨(p.2, p.1), hp.2.2, rfl⟩
  have hc := Finset.card_le_card hsub
  rwa [Finset.card_image_of_injOn hinj, Finset.card_powersetCard] at hc

/-- At least two nonempty rows force a strict sub-binomial capacity. -/
public theorem P4_lt_choose_of_two_rows {n : ℕ} (hn : 6 ≤ n)
    (E : Finset (Fin n × Fin n)) (hm : E.card = n)
    (ht : 2 ≤ (occupiedRows E).card) : P4 E < Nat.choose n 2 := by
  have hc := row_concentration E
  rw [hm] at hc
  have hcn := choose_two_identity n
  have hn1 : n - 1 + 1 = n := by omega
  by_cases ht2 : (occupiedRows E).card = 2
  · have hl := loops_le_rows E
    have he := reciprocal_le_choose_rows E
    rw [ht2] at hl he hc
    norm_num at he
    have heq : n + 1 - 2 = n - 1 := by omega
    rw [heq] at hc
    have hc' := choose_two_identity (n - 1)
    have hn2 : n - 1 - 1 + 2 = n := by omega
    unfold P4
    nlinarith
  · have ht3 : 3 ≤ (occupiedRows E).card := by omega
    have hb := Nat.choose_le_choose 2 (show n + 1 - (occupiedRows E).card ≤ n - 2 by omega)
    have hs := hc.trans hb
    have hl := loops_add_reciprocal_le E
    rw [hm] at hl
    have hc' := choose_two_identity (n - 2)
    have hn2 : n - 2 + 2 = n := by omega
    have hn3 : n - 2 - 1 + 3 = n := by omega
    unfold P4
    nlinarith


end WaringEsymm4.QuinticConstantOne
