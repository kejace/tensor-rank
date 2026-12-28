module

public import WaringEsymm4.FormulaFourProfileCapacity

/-!
# The seven-variable full-row pinch core

The numerical hypotheses in the pinch are explicit interfaces. The profile
and graph results below are finite combinatorial statements, independent of
any lifting or initial-ideal bridge. Graph monomials are multisets of labels;
the count of a label is its exponent.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenFullRowPinchCore
open Finset QModule QuinticExact78910 FormulaFourProfileCapacity SexticNineGe94

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Bounded quantifiers must traverse the listed set, rather than an ambient
-- Fintype (notably the full power set or symmetric power).
attribute [local instance 2000] Finset.decidableDforallFinset
  Finset.decidableDExistsFinset Finset.decidableExistsAndFinset

/-- Harmonic quadric capacities indexed by derivative-space dimension. -/
def e5Capacity (t : ℕ) : ℕ :=
  ([0, 0, 1, 3, 5, 9, 14] : List ℕ)[t]?.getD 14

/-- Inverse capacity, with its domain restricted to the apolar dimension 14. -/
def e5Shadow (b : ℕ) : ℕ :=
  ([0, 2, 3, 3, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6] : List ℕ)[b]?.getD 7

/-- The W15 universal quartic growth table on the interval used here. -/
def q45Max7 (m : ℕ) : ℕ :=
  ([14, 16, 17, 19, 21, 23, 26, 27, 29, 31, 33, 37, 42, 43, 45] :
    List ℕ)[m - 10]?.getD 0

/-- The capacity and minimum-shadow tables are exact inverses. -/
theorem e5_capacity_shadow :
    ∀ b : Fin 15, ∀ t : Fin 7,
      e5Shadow b.val ≤ t.val ↔ b.val ≤ e5Capacity t.val := by
  decide +kernel

/-- All numerical input is visible: KK below eleven, full shadow above,
and the universal quartic-to-quintic estimate. -/
theorem sigma67_rank45_three_triple_pinch
    (b4 b5 b6 M4 M5 M6 : ℕ)
    (h4 : M4 = 10 + b4) (h5 : M5 = 24 + b5) (_h6 : M6 = 38 + b6)
    (hb4 : b4 ≤ 14) (hb5 : b5 ≤ 14) (hb6 : b6 ≤ 6)
    (hkk : b4 ≤ 10 → binomialShadow b4 3 ≤ b5)
    (hfull : 11 ≤ b4 → b5 = 14) (hshadow : e5Shadow b5 ≤ b6)
    (hgrowth : M5 ≤ q45Max7 M4) :
    (b4, b5, b6) = (12, 14, 6) ∨
    (b4, b5, b6) = (13, 14, 6) ∨
    (b4, b5, b6) = (14, 14, 6) := by
  have cert : ∀ x y z : Fin 15,
      z.val ≤ 6 →
      (x.val ≤ 10 → binomialShadow x.val 3 ≤ y.val) →
      (11 ≤ x.val → y.val = 14) → e5Shadow y.val ≤ z.val →
      24 + y.val ≤ q45Max7 (10 + x.val) →
      (x.val, y.val, z.val) = (12, 14, 6) ∨
      (x.val, y.val, z.val) = (13, 14, 6) ∨
      (x.val, y.val, z.val) = (14, 14, 6) := by decide +kernel
  exact cert ⟨b4, by omega⟩ ⟨b5, by omega⟩ ⟨b6, by omega⟩
    hb6 hkk hfull hshadow (by simpa [h4, h5] using hgrowth)

/-- All positive partitions, including the full-row cases. -/
theorem sigma67_partition_count : (partitions 10 7 7).length = 34 := by
  decide +kernel

/-- The thirty excluded positive profiles have capacity at most 36. -/
theorem sigma67_non_fullRow_profiles_killed_except_64 :
    ∀ a ∈ partitions 10 7 7,
      (∀ x ∈ a, x ≤ 6) → a ≠ [6, 4] →
      generalProfileCapacity 7 5 a ≤ 36 := by
  decide +kernel

/-- A version quantified over all sorted positive partitions. -/
theorem sigma67_positive_profile_exclusion (a : List ℕ)
    (hsum : a.sum = 10) (hlen : a.length ≤ 7)
    (hpos : ∀ x ∈ a, 0 < x) (htop : ∀ x ∈ a, x ≤ 6)
    (hsort : a.Pairwise (· ≥ ·)) (hne : a ≠ [6, 4]) :
    generalProfileCapacity 7 5 a < 38 := by
  have hm := partitions_complete a hsum hlen hpos
    (fun x hx => (htop x hx).trans (by decide +kernel : 6 ≤ 7)) hsort
  have hc := sigma67_non_fullRow_profiles_killed_except_64 a hm htop hne
  omega

/-- Fixed-length enumeration retains the zero rows in the sealed API. -/
def paddedPartitions : ℕ → ℕ → ℕ → List (List ℕ)
  | t, _, 0 => if t = 0 then [[]] else []
  | t, top, fuel + 1 =>
      (List.range (min t top + 1)).flatMap fun x =>
        (paddedPartitions (t - x) x fuel).map (x :: ·)

private theorem paddedPartitions_complete {fuel t top : ℕ} (a : List ℕ)
    (hsum : a.sum = t) (hlen : a.length = fuel)
    (htop : ∀ x ∈ a, x ≤ top) (hsort : a.Pairwise (· ≥ ·)) :
    a ∈ paddedPartitions t top fuel := by
  induction fuel generalizing t top a with
  | zero =>
    have ha : a = [] := List.length_eq_zero_iff.mp hlen
    subst a
    simp only [List.sum_nil] at hsum
    subst t
    simp [paddedPartitions]
  | succ fuel ih =>
    cases a with
    | nil => simp at hlen
    | cons x xs =>
      have hxt : x ≤ top := htop x (by simp)
      have hxs : xs.sum + x = t := by simpa [Nat.add_comm] using hsum
      apply List.mem_flatMap.mpr
      refine ⟨x, List.mem_range.mpr (by omega), ?_⟩
      apply List.mem_map.mpr
      refine ⟨xs, ?_, rfl⟩
      exact ih xs (by omega) (by simpa using hlen)
        (fun y hy => (List.pairwise_cons.mp hsort).1 y hy)
        (List.pairwise_cons.mp hsort).2

/-- The same census with five padding zeros on the exceptional profile. -/
theorem sigma67_padded_profile_sieve :
    ∀ a ∈ paddedPartitions 10 7 7,
      38 ≤ generalProfileCapacity 7 5 a →
      7 ∈ a ∨ a = [6, 4, 0, 0, 0, 0, 0] := by
  decide +kernel

/-- Apply the sealed survivor bound directly to an arbitrary upper ideal. -/
theorem sigma67_fullRow_or_profile64 (L : Set (Monomial 7)) (hL : UpperClosed L)
    (hsum : (rowProfile L).sum = 10)
    (h5 : 38 ≤ ((survivors (fullLayer 7 5) L).filter
      (fun m => ∃ i, 2 ≤ m i)).card) :
    7 ∈ rowProfile L ∨ rowProfile L = [6, 4, 0, 0, 0, 0, 0] := by
  have hm : rowProfile L ∈ paddedPartitions 10 7 7 := by
    apply paddedPartitions_complete _ hsum (rowProfile_length L) _ (rowProfile_sorted L)
    intro x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    exact Finset.card_le_univ _
  exact sigma67_padded_profile_sieve _ hm
    (h5.trans (card_nonSquarefree_survivors_le_generalProfileCapacity L hL))

/-- The allowed targets of the two occupied cubic rows. -/
def graphRows (R0 R1 : Finset (Fin 7)) (i : Fin 7) : Finset (Fin 7) :=
  if i = 0 then R0 else if i = 1 then R1 else ∅

/-- Exponent-vector interpretation of a multiset monomial. -/
def exponent {d : ℕ} (m : Sym (Fin 7) d) (i : Fin 7) : ℕ :=
  (m : Multiset (Fin 7)).count i

/-- Avoid every forbidden nonsquarefree cubic divisor. -/
def GraphStandard {d : ℕ} (R0 R1 : Finset (Fin 7)) (m : Sym (Fin 7) d) : Prop :=
  (∃ i, 2 ≤ exponent m i) ∧
    ∀ i, 2 ≤ exponent m i → ∀ j,
      (if j = i then 3 else 1) ≤ exponent m j → j ∈ graphRows R0 R1 i

instance {d : ℕ} (R0 R1 : Finset (Fin 7)) (m : Sym (Fin 7) d) :
    Decidable (GraphStandard R0 R1 m) := inferInstanceAs
      (Decidable ((_ : Prop) ∧ _))

/-- The predicate is exactly avoidance of the forbidden cubic divisors
in the exponent-vector representation used by the sealed profile bound. -/
theorem graphStandard_iff_cubic_divisors {d : ℕ}
    (R0 R1 : Finset (Fin 7)) (m : Sym (Fin 7) d) :
    GraphStandard R0 R1 m ↔
      (∃ i, 2 ≤ exponent m i) ∧
      ∀ i j, rowCubic i j ≤ exponent m → j ∈ graphRows R0 R1 i := by
  constructor
  · rintro ⟨hn, hs⟩
    refine ⟨hn, ?_⟩
    intro i j hij
    have hi : 2 ≤ exponent m i := by
      have h := hij i
      simp only [rowCubic, ite_true] at h
      split_ifs at h <;> omega
    apply hs i hi j
    have h := hij j
    by_cases hji : j = i
    · subst j
      simpa [rowCubic] using h
    · simpa [rowCubic, hji] using h
  · rintro ⟨hn, hs⟩
    refine ⟨hn, ?_⟩
    intro i hi j hj
    apply hs i j
    intro k
    by_cases hji : j = i
    · subst j
      by_cases hki : k = i
      · subst k
        simpa [rowCubic] using hj
      · simp [rowCubic, hki]
    · by_cases hki : k = i
      · subst k
        simpa [rowCubic, Ne.symm hji] using hi
      · by_cases hkj : k = j
        · subst k
          simpa [rowCubic, hji] using hj
        · simp [rowCubic, hki, hkj]

/-- Sorted words enumerate each monomial exactly once. -/
def sortedWords : (d top : ℕ) → List (Sym (Fin 7) d)
  | 0, _ => [∅]
  | d + 1, top => (List.finRange 7).flatMap fun i =>
      if i.val < top then (sortedWords d (i.val + 1)).map (Sym.cons i) else []

private theorem sortedWords_complete (d top : ℕ) (m : Sym (Fin 7) d)
    (ht : ∀ i ∈ m, i.val < top) : m ∈ sortedWords d top := by
  induction d generalizing top with
  | zero =>
    have hm : m = ∅ := Sym.eq_nil_of_card_zero m
    simp [sortedWords, hm]
  | succ d ih =>
    let S := (m : Multiset (Fin 7)).toFinset
    have hn : S.Nonempty := by
      obtain ⟨i, hi⟩ := m.exists_mem
      exact ⟨i, Multiset.mem_toFinset.mpr hi⟩
    let a := S.max' hn
    have ha : a ∈ m := Multiset.mem_toFinset.mp (S.max'_mem hn)
    obtain ⟨t, he⟩ := Sym.exists_cons_of_mem ha
    have hta := ht a ha
    apply List.mem_flatMap.mpr
    refine ⟨a, by simp, ?_⟩
    simp only [hta, ite_true]
    apply List.mem_map.mpr
    refine ⟨t, ih (a.val + 1) t ?_, he.symm⟩
    intro i hi
    have him : i ∈ m := by rw [he]; exact Sym.mem_cons_of_mem hi
    have hle : i ≤ a := S.le_max' i (Multiset.mem_toFinset.mpr him)
    exact Nat.lt_succ_of_le hle

private theorem sortedWords_bound (d top : ℕ) (m : Sym (Fin 7) d)
    (hm : m ∈ sortedWords d top) : ∀ i ∈ m, i.val < top := by
  induction d generalizing top with
  | zero =>
    intro i hi
    have hc : 0 < (m : Multiset (Fin 7)).card :=
      Multiset.card_pos_iff_exists_mem.mpr ⟨i, hi⟩
    have hz : (m : Multiset (Fin 7)).card = 0 := m.2
    omega
  | succ d ih =>
    obtain ⟨a, _, hm⟩ := List.mem_flatMap.mp hm
    split_ifs at hm with ha
    · obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hm
      intro i hi
      rcases Sym.mem_cons.mp hi with hi | hi
      · subst i
        exact ha
      · have hb := ih (a.val + 1) t ht i hi
        omega
    · simp at hm

private theorem sortedWords_head_unique {d : ℕ} (a b : Fin 7)
    (u v : Sym (Fin 7) d)
    (hu : u ∈ sortedWords d (a.val + 1))
    (hv : v ∈ sortedWords d (b.val + 1))
    (he : Sym.cons a u = Sym.cons b v) : a = b := by
  have hab : a.val ≤ b.val := by
    have hm : a ∈ Sym.cons b v := he ▸ Sym.mem_cons_self a u
    rcases Sym.mem_cons.mp hm with h | h
    · exact le_of_eq (congrArg Fin.val h)
    · have hb := sortedWords_bound d (b.val + 1) v hv a h
      omega
  have hba : b.val ≤ a.val := by
    have hm : b ∈ Sym.cons a u := he.symm ▸ Sym.mem_cons_self b v
    rcases Sym.mem_cons.mp hm with h | h
    · exact le_of_eq (congrArg Fin.val h)
    · have ha := sortedWords_bound d (a.val + 1) u hu b h
      omega
  exact Fin.ext (by omega)

theorem sortedWords_nodup (d top : ℕ) : (sortedWords d top).Nodup := by
  induction d generalizing top with
  | zero => simp [sortedWords]
  | succ d ih =>
    apply List.nodup_flatMap.mpr
    constructor
    · intro a _
      split_ifs
      · exact (ih (a.val + 1)).map (fun u v h => (Sym.cons_inj_right a u v).mp h)
      · exact List.nodup_nil
    · apply (List.nodup_finRange 7).imp
      intro a b hab m hma hmb
      dsimp only at hma hmb
      split_ifs at hma hmb with ha hb
      · obtain ⟨u, hu, heu⟩ := List.mem_map.mp hma
        obtain ⟨v, hv, hev⟩ := List.mem_map.mp hmb
        exact hab (sortedWords_head_unique a b u v hu hv (heu.trans hev.symm))
      all_goals simp_all

/-- Duplicate-free enumeration of the full monomial layer. -/
def graphLayer (d : ℕ) : Finset (Sym (Fin 7) d) :=
  ⟨↑(sortedWords d 7), sortedWords_nodup d 7⟩

/-- The enumeration is the full symmetric-power monomial layer. -/
theorem graphLayer_complete :
    ∀ d : Fin 6, graphLayer d.val = Finset.univ.sym d.val := by
  intro d
  apply Finset.ext
  intro m
  constructor
  · intro _
    exact Finset.mem_sym_iff.mpr (fun i _ => Finset.mem_univ i)
  · intro _
    exact sortedWords_complete _ 7 m (fun i _ => i.isLt)


/-- Actual standard monomials, with no quotient by coordinate relabeling. -/
def graphStandards (d : ℕ) (R0 R1 : Finset (Fin 7)) : Finset (Sym (Fin 7) d) :=
  (graphLayer d).filter (GraphStandard R0 R1)

/-- All 245 labelled graphs: six targets in row zero and four in row one. -/
def graphs64 : Finset (Finset (Fin 7) × Finset (Fin 7)) :=
  (Finset.univ.powersetCard 6).product (Finset.univ.powersetCard 4)

/-- The labelled graph enumeration has the asserted size. -/
theorem graphs64_card : graphs64.card = 245 := by decide +kernel

/-- Attainment has a simple incidence characterization. -/
def Attaining (R0 R1 : Finset (Fin 7)) : Prop :=
  ({0, 1} : Finset (Fin 7)) ⊆ R1 ∧ R1 ⊆ R0

instance (R0 R1 : Finset (Fin 7)) : Decidable (Attaining R0 R1) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ _))

/-- Exhaustive standard counts on all labelled graphs, including the
quartic count on every attaining graph. -/
theorem graph64_census :
    ∀ g ∈ graphs64,
      (graphStandards 5 g.1 g.2).card ≤ 38 ∧
      ((graphStandards 5 g.1 g.2).card = 38 ↔ Attaining g.1 g.2) ∧
      (Attaining g.1 g.2 → (graphStandards 4 g.1 g.2).card = 24) := by
  have cert : ∀ i : Fin 7, ∀ R1 ∈ (Finset.univ : Finset (Fin 7)).powersetCard 4,
      (graphStandards 5 (Finset.univ.erase i) R1).card ≤ 38 ∧
      ((graphStandards 5 (Finset.univ.erase i) R1).card = 38 ↔
        Attaining (Finset.univ.erase i) R1) ∧
      (Attaining (Finset.univ.erase i) R1 →
        (graphStandards 4 (Finset.univ.erase i) R1).card = 24) := by
    intro i
    fin_cases i <;> decide +kernel
  have rows : ∀ R0 ∈ (Finset.univ : Finset (Fin 7)).powersetCard 6,
      ∃ i : Fin 7, R0 = Finset.univ.erase i := by decide +kernel
  intro g hg
  obtain ⟨h0, h1⟩ := Finset.mem_product.mp hg
  obtain ⟨i, hi⟩ := rows g.1 h0
  simpa only [hi] using cert i g.2 h1

/-- Exactly thirty labelled graphs attain the bound. -/
theorem graph64_attaining_card :
    (graphs64.filter fun g => Attaining g.1 g.2).card = 30 := by decide +kernel

/-- The canonical six-target row. -/
def canonicalR0 : Finset (Fin 7) := {0, 1, 2, 3, 4, 5}

/-- The canonical four-target row. -/
def canonicalR1 : Finset (Fin 7) := {0, 1, 2, 3}

/-- A relabeling fixes the two occupied row labels. -/
def Relabels64 (p : Fin 7 → Fin 7) (R0 R1 : Finset (Fin 7)) : Prop :=
  p 0 = 0 ∧ p 1 = 1 ∧
    canonicalR0.image p = R0 ∧ canonicalR1.image p = R1

instance (p : Fin 7 → Fin 7) (R0 R1 : Finset (Fin 7)) :
    Decidable (Relabels64 p R0 R1) := by
  unfold Relabels64
  infer_instance

/-- Deterministic coordinate order for an attaining graph. -/
def normalLabels (R0 R1 : Finset (Fin 7)) : List (Fin 7) :=
  [0, 1] ++ (List.finRange 7).filter (fun i => decide (i ∈ R1 ∧ i ≠ 0 ∧ i ≠ 1)) ++
    (List.finRange 7).filter (fun i => decide (i ∈ R0 ∧ i ∉ R1)) ++
    (List.finRange 7).filter (fun i => decide (i ∉ R0))

/-- Its first six and first four labels realize the two rows; the list
is a permutation of all seven coordinates. -/
theorem graph64_normal_labels :
    ∀ g ∈ graphs64, Attaining g.1 g.2 →
      (normalLabels g.1 g.2).Perm (List.finRange 7) ∧
      Relabels64 (fun i => (normalLabels g.1 g.2)[i.val]?.getD 0) g.1 g.2 := by
  decide +kernel

/-- A genuine permutation realizes the explicit coordinate order. -/
theorem graph64_single_orbit (R0 R1 : Finset (Fin 7))
    (hg : (R0, R1) ∈ graphs64) (ha : Attaining R0 R1) :
    ∃ p : Equiv.Perm (Fin 7), Relabels64 p R0 R1 := by
  obtain ⟨hp, hr⟩ := graph64_normal_labels (R0, R1) hg ha
  have hl : (normalLabels R0 R1).length = 7 := by simpa using hp.length_eq
  let f : Fin 7 → Fin 7 := fun i => (normalLabels R0 R1)[i.val]?.getD 0
  have hf : Function.Surjective f := by
    intro x
    have hx : x ∈ normalLabels R0 R1 := hp.mem_iff.mpr (by simp)
    obtain ⟨i, hi, hix⟩ := List.mem_iff_getElem.mp hx
    refine ⟨⟨i, by omega⟩, ?_⟩
    simpa only [f, List.getElem?_eq_getElem hi, Option.getD_some] using hix
  exact ⟨Equiv.ofBijective f hf.bijective_of_finite, hr⟩

/-- Exact canonical Hilbert counts in the three degrees used here. -/
theorem canonical64_counts :
    ((graphStandards 3 canonicalR0 canonicalR1).card,
     (graphStandards 4 canonicalR0 canonicalR1).card,
     (graphStandards 5 canonicalR0 canonicalR1).card) = (10, 24, 38) := by
  decide +kernel

/-- Monomial divisibility is comparison of every exponent. -/
def Divides {d e : ℕ} (u : Sym (Fin 7) d) (v : Sym (Fin 7) e) : Prop :=
  ∀ i, exponent u i ≤ exponent v i

instance {d e : ℕ} (u : Sym (Fin 7) d) (v : Sym (Fin 7) e) :
    Decidable (Divides u v) := by
  unfold Divides
  infer_instance

/-- Every canonical quartic has a standard quintic multiple. -/
theorem canonical64_quartics_extend :
    ∀ u ∈ graphStandards 4 canonicalR0 canonicalR1,
      ∃ v ∈ graphStandards 5 canonicalR0 canonicalR1, Divides u v := by
  decide +kernel

/-- Deleting a standard quartic removes its standard quintic multiples. -/
def afterQuarticDeletion (D : Finset (Sym (Fin 7) 4)) : Finset (Sym (Fin 7) 5) :=
  (graphStandards 5 canonicalR0 canonicalR1).filter fun v =>
    ∀ u ∈ D, ¬ Divides u v

/-- Any nonempty deletion strictly lowers the quintic count. -/
theorem canonical64_deletion_strict (D : Finset (Sym (Fin 7) 4))
    (hD : D ⊆ graphStandards 4 canonicalR0 canonicalR1) (hne : D.Nonempty) :
    (afterQuarticDeletion D).card < 38 := by
  obtain ⟨u, hu⟩ := hne
  obtain ⟨v, hv, huv⟩ := canonical64_quartics_extend u (hD hu)
  have hn : v ∉ afterQuarticDeletion D := by
    intro h
    exact (Finset.mem_filter.mp h).2 u hu huv
  have hs : afterQuarticDeletion D ⊂ graphStandards 5 canonicalR0 canonicalR1 :=
    Finset.ssubset_iff_subset_ne.mpr ⟨Finset.filter_subset _ _, by
      intro he
      exact hn (he.symm ▸ hv)⟩
  have hc := Finset.card_lt_card hs
  have hn5 : (graphStandards 5 canonicalR0 canonicalR1).card = 38 := by
    exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.2) canonical64_counts
  omega

/-- The degree-four rigidity statement applies to arbitrary further
standard sets satisfying divisibility closure. -/
theorem canonical64_rigidity
    (U4 : Finset (Sym (Fin 7) 4)) (U5 : Finset (Sym (Fin 7) 5))
    (h4 : U4 ⊆ graphStandards 4 canonicalR0 canonicalR1)
    (h5 : U5 ⊆ graphStandards 5 canonicalR0 canonicalR1)
    (hc : 38 ≤ U5.card)
    (hdiv : ∀ u ∈ graphStandards 4 canonicalR0 canonicalR1,
      ∀ v ∈ U5, Divides u v → u ∈ U4) :
    U4 = graphStandards 4 canonicalR0 canonicalR1 ∧ U4.card = 24 := by
  have hn5 : (graphStandards 5 canonicalR0 canonicalR1).card = 38 :=
    congrArg (fun t : ℕ × ℕ × ℕ => t.2.2) canonical64_counts
  have he5 : U5 = graphStandards 5 canonicalR0 canonicalR1 :=
    Finset.eq_of_subset_of_card_le h5 (by omega)
  have he4 : U4 = graphStandards 4 canonicalR0 canonicalR1 := by
    apply Finset.Subset.antisymm h4
    intro u hu
    obtain ⟨v, hv, huv⟩ := canonical64_quartics_extend u hu
    exact hdiv u hu v (he5.symm ▸ hv) huv
  refine ⟨he4, ?_⟩
  rw [he4]
  exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) canonical64_counts

/-- Equivalent rigidity for the actual exponent vectors of an upper ideal. -/
theorem canonical64_upperClosed_rigidity (L : Set (Monomial 7))
    (hL : UpperClosed L)
    (h5 : ∀ v ∈ graphStandards 5 canonicalR0 canonicalR1, exponent v ∉ L) :
    ∀ u ∈ graphStandards 4 canonicalR0 canonicalR1, exponent u ∉ L := by
  intro u hu hlu
  obtain ⟨v, hv, huv⟩ := canonical64_quartics_extend u hu
  exact h5 v hv (hL hlu huv)

/-- Rigidity and the Hilbert balance force equality of the squarefree
image with its fourteen-dimensional ambient apolar space. -/
theorem canonical64_image_eq {V : Type*} [AddCommGroup V] [Module ℂ V]
    (B E : Submodule ℂ V) [FiniteDimensional ℂ E]
    (hBE : B ≤ E) (hE : Module.finrank ℂ E = 14)
    (M4 : ℕ) (hM4 : M4 = 24) (hbalance : M4 = 10 + Module.finrank ℂ B) :
    B = E := by
  apply Submodule.eq_of_le_of_finrank_eq hBE
  omega

/-- The exhaustive labelled census, its unique permutation orbit,
and canonical quartic extension, packaged together. -/
theorem sigma67_profile64_unique_orbit_and_rigidity :
    (∀ R0 R1 : Finset (Fin 7), R0.card = 6 → R1.card = 4 →
      (graphStandards 5 R0 R1).card ≤ 38 ∧
      ((graphStandards 5 R0 R1).card = 38 ↔ Attaining R0 R1) ∧
      ((graphStandards 5 R0 R1).card = 38 →
        (graphStandards 4 R0 R1).card = 24 ∧
        ∃ p : Equiv.Perm (Fin 7), Relabels64 p R0 R1)) ∧
    (graphs64.filter fun g => Attaining g.1 g.2).card = 30 ∧
    (∀ u ∈ graphStandards 4 canonicalR0 canonicalR1,
      ∃ v ∈ graphStandards 5 canonicalR0 canonicalR1, Divides u v) := by
  refine ⟨?_, graph64_attaining_card, canonical64_quartics_extend⟩
  intro R0 R1 h0 h1
  have hg : (R0, R1) ∈ graphs64 := by simp [graphs64, h0, h1]
  obtain ⟨hb, he, hq⟩ := graph64_census (R0, R1) hg
  exact ⟨hb, he, fun h => ⟨hq (he.mp h), graph64_single_orbit R0 R1 hg (he.mp h)⟩⟩

/-- The separating weight used by W18. -/
def weight64 (i : Fin 7) : ℕ := ![0, 1, 3, 3, 5, 5, 8] i

/-- Weight is additive in the exponent vector. -/
def monomialWeight {d : ℕ} (m : Sym (Fin 7) d) : ℕ :=
  ∑ i, weight64 i * exponent m i

/-- All ten standards have weight at most five; all other 39
nonsquarefree cubics have weight at least six. -/
theorem w18_weight_separates_64 :
    (graphStandards 3 canonicalR0 canonicalR1).card = 10 ∧
    ((graphLayer 3).filter fun m : Sym (Fin 7) 3 =>
      (∃ i, 2 ≤ exponent m i) ∧ ¬ GraphStandard canonicalR0 canonicalR1 m).card = 39 ∧
    (∀ m ∈ graphStandards 3 canonicalR0 canonicalR1, monomialWeight m ≤ 5) ∧
    (∀ m ∈ graphLayer 3, (∃ i, 2 ≤ exponent m i) →
      ¬ GraphStandard canonicalR0 canonicalR1 m → 6 ≤ monomialWeight m) := by
  decide +kernel

/-- The final unit identity works over every commutative ring. -/
theorem w18_unit_certificate {R : Type*} [CommRing R] (a b : R)
    (hab : a * b = 0) (ha : 1 + a = 0) (hb : 1 + b = 0) : (1 : R) = 0 := by
  calc
    1 = a * b + (1 + a) - a * (1 + b) := by ring
    _ = 0 := by rw [hab, ha, hb]; ring


end WaringEsymm4.SexticSevenFullRowPinchCore
