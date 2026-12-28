module

public import WaringEsymm4.SexticSevenPinchUnconditional

/-!
Finite graph ingredients for the refined seven-variable quartic growth bound.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenRefinedQ45Growth

open Finset QModule SexticSevenPinchUnconditional SexticSevenGrowthBounds
open FormulaFourProfileCapacity

/-- The triangle envelope for a graph with at most fifteen edges. -/
def tau (e : ℕ) : ℕ :=
  ([0, 0, 0, 1, 1, 2, 4, 4, 5, 7, 10, 10, 11, 13, 16, 20] : List ℕ)[e]?.getD 0

/-- Triangles are three-sets all of whose two-subsets are edges. -/
def triangles (E : Finset (Finset (Fin 6))) : Finset (Finset (Fin 6)) :=
  (univ.powersetCard 3).filter fun t => t.powersetCard 2 ⊆ E

theorem triangles_sized (E : Finset (Finset (Fin 6))) :
    (triangles E : Set (Finset (Fin 6))).Sized 3 := by
  intro t ht
  exact (mem_powersetCard.mp (mem_filter.mp ht).1).2

theorem shadow_triangles_subset (E : Finset (Finset (Fin 6))) :
    shadow (triangles E) ⊆ E := by
  intro s hs
  obtain ⟨t, ht, hst, hc⟩ := mem_shadow_iff_exists_mem_card_add_one.mp hs
  have ht3 := triangles_sized E ht
  apply (mem_filter.mp ht).2
  exact mem_powersetCard.mpr ⟨hst, by omega⟩

private theorem triangle_shadow_numeric (e : Fin 16) :
    ∀ t : Fin 21, SexticNineGe94.binomialShadow t.val 3 ≤ e.val →
      t.val ≤ tau e.val := by
  fin_cases e <;> decide +kernel

/-- Kruskal–Katona gives the exact triangle envelope on six vertices. -/
theorem triangles_le_tau (E : Finset (Finset (Fin 6)))
    (hE : (E : Set (Finset (Fin 6))).Sized 2) :
    (triangles E).card ≤ tau E.card := by
  classical
  have hsub : E ⊆ (univ : Finset (Fin 6)).powersetCard 2 := by
    intro s hs
    exact mem_powersetCard.mpr ⟨subset_univ _, hE hs⟩
  have he : E.card ≤ 15 := by
    have := card_le_card hsub
    norm_num at this ⊢
    exact this
  have ht : (triangles E).card ≤ 20 := by
    have := card_le_card (filter_subset
      (fun t : Finset (Fin 6) => t.powersetCard 2 ⊆ E) (univ.powersetCard 3))
    norm_num at this
    exact this
  let f : Fin 6 ↪ Fin 7 := ⟨fun i => ⟨i.val, by omega⟩,
    fun i j h => Fin.ext (congrArg (fun k : Fin 7 => k.val) h)⟩
  have hsize : ((triangles E).image (Finset.map f) :
      Set (Finset (Fin 7))).Sized 3 := by
    intro s hs
    obtain ⟨t, ht, rfl⟩ := mem_image.mp hs
    simpa using triangles_sized E ht
  have hkk := binomialShadow_le_shadow _ hsize (by omega)
  rw [shadow_image_map, card_image_of_injective _ (map_injective f),
    card_image_of_injective _ (map_injective f)] at hkk
  exact triangle_shadow_numeric ⟨E.card, by omega⟩
    ⟨(triangles E).card, by omega⟩
    (hkk.trans (card_le_card (shadow_triangles_subset E)))

/-- The single-repeat row envelope in W15, equation (6). -/
def f7 (a : ℕ) : ℕ :=
  ([0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 17, 19, 22,
    26, 27, 28, 30, 33, 37, 42] : List ℕ)[a]?.getD 0

/-- The same maximization with the pure-power indicator subtracted. -/
def f7Minus (a : ℕ) : ℕ :=
  ([0, 0, 1, 2, 3, 4, 5, 7, 8, 9, 11, 14, 15, 16, 18, 21,
    25, 26, 27, 29, 32, 36, 41] : List ℕ)[a]?.getD 0

private theorem row_envelopes_numeric (p : Fin 2) (l : Fin 7) :
    ∀ e : Fin 16,
      p.val * (1 + l.val) + min e.val (l.val.choose 2) + tau e.val ≤
        f7 (p.val + l.val + e.val) ∧
      p.val * l.val + min e.val (l.val.choose 2) + tau e.val ≤
        f7Minus (p.val + l.val + e.val) := by
  fin_cases p <;> fin_cases l <;> decide +kernel

theorem row_envelopes (p l e : ℕ) (hp : p ≤ 1) (hl : l ≤ 6) (he : e ≤ 15) :
    p * (1 + l) + min e (l.choose 2) + tau e ≤ f7 (p + l + e) ∧
      p * l + min e (l.choose 2) + tau e ≤ f7Minus (p + l + e) := by
  exact row_envelopes_numeric ⟨p, by omega⟩ ⟨l, by omega⟩ ⟨e, by omega⟩

/-- Both tabulated row bounds are attained in their finite maximizations. -/
theorem row_envelopes_attained (a : Fin 23) :
    ∃ p : Fin 2, ∃ l : Fin 7, ∃ e : Fin 16,
      p.val + l.val + e.val = a.val ∧
      p.val * (1 + l.val) + min e.val (l.val.choose 2) + tau e.val = f7 a.val ∧
      p.val * l.val + min e.val (l.val.choose 2) + tau e.val = f7Minus a.val := by
  fin_cases a <;> decide +kernel

/-- A closed expression for the pair-weight maximization in equation (7). -/
def w7 (a b : ℕ) : ℕ :=
  if a = 0 then min 1 b else if b = 0 then 1 else min 7 (min a b + 1)

theorem pair_weight_upper (a b ε δ : ℕ)
    (hε : ε ≤ 1) (hδ : δ ≤ 1) (ha : ε ≤ a) (hb : δ ≤ b) :
    ε + δ + min 5 (min (a - ε) (b - δ)) ≤ w7 a b := by
  unfold w7
  split_ifs <;> omega

theorem pair_weight_attained (a b : ℕ) :
    ∃ ε δ : ℕ, ε ≤ 1 ∧ δ ≤ 1 ∧ ε ≤ a ∧ δ ≤ b ∧
      ε + δ + min 5 (min (a - ε) (b - δ)) = w7 a b := by
  by_cases ha : a = 0
  · refine ⟨0, min 1 b, by omega, by omega, by omega, by omega, ?_⟩
    simp [w7, ha]
  by_cases hb : b = 0
  · refine ⟨1, 0, by omega, by omega, by omega, by omega, ?_⟩
    simp [w7, ha, hb]
  refine ⟨1, 1, by omega, by omega, by omega, by omega, ?_⟩
  simp only [w7, ha, hb, ite_false]
  omega

theorem pair_weight_symm (a b : ℕ) : w7 a b = w7 b a := by
  obtain ⟨ε, δ, hε, hδ, ha, hb, he⟩ := pair_weight_attained a b
  obtain ⟨ε', δ', hε', hδ', hb', ha', he'⟩ := pair_weight_attained b a
  have h := pair_weight_upper b a δ ε hδ hε hb ha
  have h' := pair_weight_upper a b δ' ε' hδ' hε' ha' hb'
  rw [Nat.add_comm δ ε, min_comm (b - δ), he] at h
  rw [Nat.add_comm δ' ε', min_comm (a - δ'), he'] at h'
  omega

/-- Edges contained in the chosen set of cubic targets. -/
def internalEdges (A : Finset (Fin 6)) (E : Finset (Finset (Fin 6))) :
    Finset (Finset (Fin 6)) := E ∩ A.powersetCard 2

theorem internalEdges_card_le (A : Finset (Fin 6)) (E : Finset (Finset (Fin 6))) :
    (internalEdges A E).card ≤ min E.card (A.card.choose 2) := by
  apply le_min
  · exact card_le_card inter_subset_left
  · simpa [internalEdges] using
      (card_le_card (inter_subset_right : E ∩ A.powersetCard 2 ⊆ A.powersetCard 2))

/-- The two graph estimates underlying the single-repeat row bound. -/
theorem graph_row_envelopes (p : ℕ) (hp : p ≤ 1)
    (A : Finset (Fin 6)) (E : Finset (Finset (Fin 6)))
    (hE : (E : Set (Finset (Fin 6))).Sized 2) :
    p * (1 + A.card) + (internalEdges A E).card + (triangles E).card ≤
        f7 (p + A.card + E.card) ∧
      p * (1 + A.card) + (internalEdges A E).card + (triangles E).card ≤
        f7Minus (p + A.card + E.card) + p := by
  have hl : A.card ≤ 6 := by simpa using card_le_univ A
  have he : E.card ≤ 15 := by
    have hs : E ⊆ (univ : Finset (Fin 6)).powersetCard 2 := by
      intro s hs
      exact mem_powersetCard.mpr ⟨subset_univ _, hE hs⟩
    have hc := card_le_card hs
    norm_num at hc
    exact hc
  obtain ⟨h, hminus⟩ := row_envelopes p A.card E.card hp hl he
  have hi := internalEdges_card_le A E
  have ht := triangles_le_tau E hE
  constructor <;> nlinarith

/-- Quintics with their unique repeated variable fixed. -/
noncomputable def quinticRow (L : Set (Monomial 7)) (i : Fin 7) :
    Finset (Monomial 7) := by
  classical
  exact (survivors (layer 7 5) L).filter (fun m => repeatedSet m = {i})

/-- Quintics with two repeated variables. -/
noncomputable def quinticPairs (L : Set (Monomial 7)) : Finset (Monomial 7) := by
  classical
  exact (survivors (layer 7 5) L).filter (fun m => (repeatedSet m).card = 2)

theorem quintic_mass_partition (L : Set (Monomial 7)) :
    (quinticPairs L).card + (∑ i, (quinticRow L i).card) =
      (survivors (layer 7 5) L).card := by
  apply repeated_mass_partition
  intro m hm
  classical
  have hdeg := mem_layer.mp (mem_filter.mp hm).1
  exact repeated_support_one_or_two m hdeg.2 hdeg.1.le

/-- The product of the squares on a finite set of variable labels. -/
def squareOn {n : ℕ} (R : Finset (Fin n)) : Monomial n :=
  fun i => if i ∈ R then 2 else 0

theorem degree_squareOn {n : ℕ} (R : Finset (Fin n)) :
    degree (squareOn R) = 2 * R.card := by
  classical
  simp [degree, squareOn, Nat.mul_comm]

theorem repeatedSet_squareOn {n : ℕ} (R : Finset (Fin n)) :
    repeatedSet (squareOn R) = R := by
  classical
  apply Finset.ext
  intro i
  constructor
  · intro hi
    have h := (mem_filter.mp hi).2
    by_contra hn
    simp only [squareOn, hn, ite_false] at h
    omega
  · intro hi
    exact mem_filter.mpr ⟨mem_univ i, by simp [squareOn, hi]⟩

theorem squareOn_repeatedSet_le {n : ℕ} (m : Monomial n) :
    squareOn (repeatedSet m) ≤ m := by
  classical
  intro i
  by_cases hi : i ∈ repeatedSet m
  · simpa only [squareOn, hi, ite_true] using (mem_filter.mp hi).2
  · simp [squareOn, hi]

/-- Every double-repeat quintic lies over a surviving double square. -/
theorem quintic_pair_has_quartic_pair (L : Set (Monomial 7)) (hL : UpperClosed L)
    {m : Monomial 7} (hm : m ∈ quinticPairs L) :
    squareOn (repeatedSet m) ∈ quarticPairs L := by
  classical
  obtain ⟨hm, hc⟩ := mem_filter.mp hm
  obtain ⟨_, hmL⟩ := mem_filter.mp hm
  have hne : (repeatedSet m).Nonempty := card_pos.mp (by omega)
  obtain ⟨i, hi⟩ := hne
  apply mem_filter.mpr
  constructor
  · apply mem_filter.mpr
    constructor
    · apply mem_layer.mpr
      refine ⟨by rw [degree_squareOn, hc], i, ?_⟩
      simp [squareOn, hi]
    · intro h
      exact hmL (hL h (squareOn_repeatedSet_le m))
  · rwa [repeatedSet_squareOn]

/-- Divisor closure applies to every surviving quintic, irrespective of type. -/
theorem quartic_divisor_survives (L : Set (Monomial 7)) (hL : UpperClosed L)
    {u v : Monomial 7} (hu : u ∈ layer 7 4)
    (hv : v ∈ survivors (layer 7 5) L) (huv : u ≤ v) :
    u ∈ survivors (layer 7 4) L := by
  classical
  exact mem_filter.mpr ⟨hu, fun h => (mem_filter.mp hv).2 (hL h huv)⟩

/-- Weights of the unordered pairs of row positions. -/
def pairWeights : List ℕ → List ℕ
  | [] => []
  | a :: as => as.map (w7 a) ++ pairWeights as

def insertWeight (x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: insertWeight x ys

def descendingWeights : List ℕ → List ℕ
  | [] => []
  | x :: xs => insertWeight x (descendingWeights xs)

/-- The sum of the largest `h` pair weights. -/
def pairBudget (h : ℕ) (a : List ℕ) : ℕ :=
  ((descendingWeights (pairWeights a)).take h).sum

/-- The intersection of the two bounds in W15, equation (8). -/
def profileUpper (h : ℕ) (a : List ℕ) : ℕ :=
  min ((a.map f7).sum + pairBudget h a) ((a.map f7Minus).sum + a.sum)

/-- A depth-seven traversal, retaining no flat list of partitions. -/
def checkProfiles (test : List ℕ → Bool) : ℕ → ℕ → ℕ → List ℕ → Bool
  | 0, t, _, acc => if t = 0 then test acc else true
  | fuel + 1, t, top, acc =>
      (List.range (min t top + 1)).all fun x =>
        checkProfiles test fuel (t - x) x (acc ++ [x])

theorem checkProfiles_sound (test : List ℕ → Bool) (fuel t top : ℕ)
    (acc a : List ℕ) (hcheck : checkProfiles test fuel t top acc = true)
    (hlen : a.length = fuel) (hsum : a.sum = t)
    (htop : ∀ x ∈ a, x ≤ top) (hsort : a.Pairwise (· ≥ ·)) :
    test (acc ++ a) = true := by
  induction fuel generalizing t top acc a with
  | zero =>
    have ha : a = [] := List.length_eq_zero_iff.mp hlen
    subst a
    have ht : t = 0 := by simpa using hsum.symm
    simpa [checkProfiles, ht] using hcheck
  | succ fuel ih =>
    cases a with
    | nil => simp at hlen
    | cons x xs =>
      have hx : x ≤ top := htop x (by simp)
      have hxt : x ≤ t := by simp only [List.sum_cons] at hsum; omega
      have hc := List.all_eq_true.mp hcheck x (List.mem_range.mpr (by omega))
      have hs := List.pairwise_cons.mp hsort
      have hr := ih (t - x) x (acc ++ [x]) xs hc
        (by simpa using hlen) (by simp at hsum; omega) hs.1 hs.2
      simpa using hr

/-- Test the incidence budget first, avoiding sorting whenever it suffices. -/
def profileTest (m h : ℕ) (a : List ℕ) : Bool :=
  decide ((a.map f7Minus).sum + a.sum ≤ SexticSevenFullRowPinchCore.q45Max7 m) ||
    decide ((a.map f7).sum + pairBudget h a ≤ SexticSevenFullRowPinchCore.q45Max7 m)

set_option maxHeartbeats 0 in
private theorem profile_certificate (m : Fin 25) (h : Fin 22) :
    h.val ≤ m.val →
      checkProfiles (profileTest m.val h.val) 7 (m.val - h.val) 22 [] = true := by
  fin_cases m <;> fin_cases h <;> decide +kernel

/-- Equation (8) implies the refined table throughout its required range.
The same certificate handles smaller masses using the table's first entry. -/
theorem profile_upper_le_table (m h : ℕ) (a : List ℕ)
    (hm : m ≤ 24) (hh : h ≤ 21) (hmass : h + a.sum = m)
    (hlen : a.length = 7) (htop : ∀ x ∈ a, x ≤ 22)
    (hsort : a.Pairwise (· ≥ ·)) :
    profileUpper h a ≤ SexticSevenFullRowPinchCore.q45Max7 m := by
  have hhm : h ≤ m := by omega
  have hc := profile_certificate ⟨m, by omega⟩ ⟨h, by omega⟩ hhm
  have ht := checkProfiles_sound (profileTest m h)
    7 (m - h) 22 [] a hc hlen (by omega) htop hsort
  have hor : (a.map f7Minus).sum + a.sum ≤ SexticSevenFullRowPinchCore.q45Max7 m ∨
      (a.map f7).sum + pairBudget h a ≤ SexticSevenFullRowPinchCore.q45Max7 m := by
    simpa [profileTest] using ht
  rcases hor with h | h
  · exact (min_le_right _ _).trans h
  · exact (min_le_left _ _).trans h

end WaringEsymm4.SexticSevenRefinedQ45Growth
