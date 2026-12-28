module

public import WaringEsymm4.SexticEightGe66
public import WaringEsymm4.MacaulaySuperadditivity

/-!
# W39: numerical and local certificates for the sextic in nine variables

This file separates kernel checked finite certificates from the geometric
bridges needed to apply them to a border-apolar ideal. In particular the
conditional border-rank theorem below does not assert those bridges.
The source is Astra W39, REPORT §§1–4, cross-audited by Neon, Audit 52.

Proved here: the numerical reduction from the stated shadow and growth
inequalities; formula-(4) evaluation on all partitions; local degree bounds
for both profiles and all choices of labels; distinct homogeneous lifts;
and the conditional saturation-transfer conclusion.

Remaining bridges: prove the universal bound on actual monomial counts
from formula (4); construct the local bases from the homogeneous saturated
ideal and identify their lifts with its Hilbert function; establish the
regular diagonal quadric for the extracted border-apolar ideal. Thus this
file is a partial formalization, not an unconditional rank-94 certificate.
-/

@[expose] public section
namespace WaringEsymm4.SexticNineGe94
open QModule LogBorder QuinticExact78910 SexticEightGe66
open MvPolynomial BorderApolarity Finset

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Lower shadow of the greedy binomial expansion. The leading index is
exactly the one used by the sealed Macaulay operator. -/
def binomialShadow (u : ℕ) : ℕ → ℕ
  | 0 => 0
  | q + 1 => if u = 0 then 0 else
      Nat.choose (macaulayTop u (q + 1)) q +
        binomialShadow (u - Nat.choose (macaulayTop u (q + 1)) (q + 1)) q

/-- The fifteen strict comparisons in W39 equation (2). -/
public theorem small_layer_obstruction :
    ∀ m : Fin 15, macaulayUp m.val 2 + 33 < binomialShadow (m.val + 33) 5 := by
  decide

/-- The first shadow threshold; the ambient squarefree layer has size 126. -/
public theorem shadow_five_threshold :
    ∀ u : Fin 127, 48 ≤ u.val → 68 ≤ binomialShadow u.val 5 := by
  decide

/-- The second shadow threshold in the same ambient layer. -/
public theorem shadow_four_threshold :
    ∀ u : Fin 127, 68 ≤ u.val → 56 ≤ binomialShadow u.val 4 := by
  decide

/-- W39 §1. Balance is stated additively, so subtraction in `ℕ` cannot
silently discard a negative value. Only the degree-four growth inequality
and the degree-four and degree-five shadows are needed. -/
public theorem sigma69_rank93_M_lower_bounds (M b : ℕ → ℕ)
    (hbalance : ∀ d, 3 ≤ d → d ≤ 6 → 93 + b d = Nat.choose 9 d + M d)
    (hbound : ∀ d, b d ≤ Nat.choose 9 d)
    (hshadow : ∀ d, 3 ≤ d → d ≤ 5 → binomialShadow (b d) (9 - d) ≤ b (d + 1))
    (hgrowth : ∀ d, 3 ≤ d → d ≤ 5 → M (d + 1) ≤ macaulayUp (M d) (d - 2)) :
    15 ≤ M 4 ∧ 35 ≤ M 5 ∧ 65 ≤ M 6 := by
  have h4 := hbalance 4 (by omega) (by omega)
  have h5 := hbalance 5 (by omega) (by omega)
  have h6 := hbalance 6 (by omega) (by omega)
  have hb4 := hbound 4
  have hb5 := hbound 5
  have hs4 := hshadow 4 (by omega) (by omega)
  have hs5 := hshadow 5 (by omega) (by omega)
  have hg4 := hgrowth 4 (by omega) (by omega)
  norm_num [Nat.choose] at h4 h5 h6 hb4 hb5 hs4 hs5 hg4
  have hm4 : 15 ≤ M 4 := by
    by_contra h
    have ht : macaulayUp (M 4) 2 + 33 < binomialShadow (M 4 + 33) 5 :=
      small_layer_obstruction ⟨M 4, by omega⟩
    have he : b 4 = M 4 + 33 := by omega
    rw [← he] at ht
    omega
  have ht4 : 68 ≤ binomialShadow (b 4) 5 :=
    shadow_five_threshold ⟨b 4, by omega⟩ (show 48 ≤ b 4 by omega)
  have ht5 : 56 ≤ binomialShadow (b 5) 4 :=
    shadow_four_threshold ⟨b 5, by omega⟩ (show 68 ≤ b 5 by omega)
  exact ⟨hm4, by omega, by omega⟩

/-! ## Formula (4) as an executable capacity

Sublists select occupied rows, retaining multiplicities. Thus equal row
sizes are still counted as distinct choices of rows. Loop choices range
over all zero-one vectors, independently for each selected row set.
-/

/-- All loop vectors of the specified length. -/
def loopChoices : ℕ → List (List ℕ)
  | 0 => [[]]
  | s + 1 => (loopChoices s).flatMap fun l => [0 :: l, 1 :: l]

/-- Stars-and-bars allocations, including the no-loop endpoint. -/
def allocations (extra e : ℕ) : ℕ :=
  if e = 0 then if extra = 0 then 1 else 0
  else Nat.choose (extra + e - 1) (e - 1)

/-- Formula (4) for one repeated row set and one loop vector.
The validity test precedes natural subtraction. -/
def loopCapacity (d : ℕ) (rows loops : List ℕ) : ℕ :=
  let s := rows.length
  if (rows.zip loops).all (fun p => decide (s - 1 + p.2 ≤ p.1)) then
    let c := ((rows.zip loops).map (fun p => p.1 - (s - 1) - p.2)).foldl min (9 - s)
    ((List.range (min c (d - 2 * s) + 1)).map fun v =>
      Nat.choose c v * allocations (d - 2 * s - v) loops.sum).sum
  else 0

/-- Maximum over the loop vectors. -/
def repeatedCapacity (d : ℕ) (rows : List ℕ) : ℕ :=
  ((loopChoices rows.length).map (loopCapacity d rows)).foldl max 0

/-- Universal row-size capacity `G_d(a)` of W39 equation (4). -/
def profileCapacity (d : ℕ) (a : List ℕ) : ℕ :=
  ((a.sublists.filter fun rows => !rows.isEmpty && decide (2 * rows.length ≤ d)).map
    (repeatedCapacity d)).sum

/-- All positive nonincreasing partitions with the given sum, upper bound,
and number of available slots. -/
def partitions : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, _, _ => [[]]
  | _ + 1, _, 0 => []
  | t + 1, top, fuel + 1 =>
      ((List.range (min (t + 1) top)).map (· + 1)).flatMap fun a =>
        (partitions (t + 1 - a) a fuel).map (a :: ·)

/-- The thirty partitions, generated rather than assumed as a table. -/
public theorem partitions_nine_count : (partitions 9 9 9).length = 30 := by
  decide

/-- The complete profile sieve, evaluated from formula (4).
Membership refers to the generated list of all partitions, not to a
hand-selected list of candidate capacities. -/
public theorem sigma69_rank93_profile_sieve :
    ∀ a ∈ partitions 9 9 9,
      (35 ≤ profileCapacity 5 a ∧ 65 ≤ profileCapacity 6 a) ↔
        (a = [9] ∨ a = [8, 1]) := by
  decide

/-- Capacities of the two surviving profiles. -/
public theorem surviving_profile_capacities :
    (profileCapacity 5 [9], profileCapacity 6 [9]) = (93, 163) ∧
    (profileCapacity 5 [8, 1], profileCapacity 6 [8, 1]) = (66, 101) := by
  decide

/-- The two closest excluded profiles fail in degree six. -/
public theorem near_miss_capacities :
    (profileCapacity 5 [7, 2], profileCapacity 6 [7, 2]) = (46, 62) ∧
    (profileCapacity 5 [7, 1, 1], profileCapacity 6 [7, 1, 1]) = (46, 61) := by
  decide

/-- Every positive nonincreasing list with the specified sum and slot bound
occurs in the recursive enumeration. -/
public theorem partitions_complete {fuel t top : ℕ} (a : List ℕ)
    (hsum : a.sum = t) (hlen : a.length ≤ fuel)
    (hpos : ∀ x ∈ a, 0 < x) (htop : ∀ x ∈ a, x ≤ top)
    (hsort : a.Pairwise (· ≥ ·)) : a ∈ partitions t top fuel := by
  induction fuel generalizing t top a with
  | zero =>
    have ha : a = [] := List.length_eq_zero_iff.mp (by omega)
    subst a
    simp only [List.sum_nil] at hsum
    subst t
    simp [partitions]
  | succ fuel ih =>
    cases a with
    | nil =>
      simp only [List.sum_nil] at hsum
      subst t
      simp [partitions]
    | cons x xs =>
      have hx : 0 < x := hpos x (by simp)
      have hxt : x ≤ top := htop x (by simp)
      have hxs : xs.sum + x = t := by simpa [Nat.add_comm] using hsum
      have ht : 0 < t := by omega
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t ≠ 0)
      simp only [partitions]
      apply List.mem_flatMap.mpr
      refine ⟨x, ?_, ?_⟩
      · apply List.mem_map.mpr
        exact ⟨x - 1, List.mem_range.mpr (by omega), by omega⟩
      · apply List.mem_map.mpr
        refine ⟨xs, ?_, rfl⟩
        apply ih xs (by omega) (by simpa using hlen)
        · exact fun y hy => hpos y (by simp [hy])
        · exact fun y hy => (List.pairwise_cons.mp hsort).1 y hy
        · exact (List.pairwise_cons.mp hsort).2

/-- A formulation of the sieve quantified over all partitions of nine. -/
public theorem sigma69_rank93_profile_sieve_all (a : List ℕ)
    (hsum : a.sum = 9) (hlen : a.length ≤ 9)
    (hpos : ∀ x ∈ a, 0 < x) (htop : ∀ x ∈ a, x ≤ 9)
    (hsort : a.Pairwise (· ≥ ·))
    (h5 : 35 ≤ profileCapacity 5 a) (h6 : 65 ≤ profileCapacity 6 a) :
    a = [9] ∨ a = [8, 1] :=
  (sigma69_rank93_profile_sieve a
    (partitions_complete a hsum hlen hpos htop hsort)).mp ⟨h5, h6⟩

/-- The sieve for every positive nonincreasing partition of nine, with
no separate length or largest-part hypothesis. -/
public theorem every_partition_sieve (a : List ℕ) (hsum : a.sum = 9)
    (hpos : ∀ x ∈ a, 0 < x) (hsort : a.Pairwise (· ≥ ·)) :
    (35 ≤ profileCapacity 5 a ∧ 65 ≤ profileCapacity 6 a) ↔
      (a = [9] ∨ a = [8, 1]) := by
  have hlen : a.length ≤ 9 := by
    rw [← hsum]
    exact List.length_le_sum_of_one_le a (fun x hx => hpos x hx)
  have htop : ∀ x ∈ a, x ≤ 9 := by
    intro x hx
    rw [← hsum]
    exact List.single_le_sum (fun y _ => Nat.zero_le y) x hx
  exact sigma69_rank93_profile_sieve a (partitions_complete a hsum hlen hpos htop hsort)

/-- Once the actual module dimensions are bounded by the capacity,
the numerical lower bounds exclude every other profile. The capacity
comparison is an explicit premise, not assumed by the profile definition. -/
public theorem profile_exclusion_of_capacity (a : List ℕ) (hsum : a.sum = 9)
    (hpos : ∀ x ∈ a, 0 < x) (hsort : a.Pairwise (· ≥ ·))
    (M : ℕ → ℕ) (hlower : 15 ≤ M 4 ∧ 35 ≤ M 5 ∧ 65 ≤ M 6)
    (hcapacity : ∀ d, d = 5 ∨ d = 6 → M d ≤ profileCapacity d a) :
    a = [9] ∨ a = [8, 1] :=
  (every_partition_sieve a hsum hpos hsort).mp
    ⟨hlower.2.1.trans (hcapacity 5 (Or.inl rfl)),
      hlower.2.2.trans (hcapacity 6 (Or.inr rfl))⟩

/-! ## Local downsets and the isolated square

These statements concern actual finite downsets of exponent vectors. They
supply the local degree bound without assuming that every standard is
squarefree. Passing from local downsets to `monomSatAt` is a separate bridge.
-/

/-- Positive support of a local exponent vector. -/
def localSupport (u : Monomial 9) : Finset (Fin 9) :=
  Finset.univ.filter fun i => 0 < u i

/-- Squarefree exponent vector on a finite set. -/
def indicator (T : Finset (Fin 9)) : Monomial 9 :=
  fun i => if i ∈ T then 1 else 0

/-- The isolated nonsquarefree standard in W39 §3. -/
def isolatedSquare (b : Fin 9) : Monomial 9 :=
  fun i => if i = b then 2 else 0

/-- A surviving monomial costs all of its squarefree divisors. -/
public theorem local_boolean_divisors (O : Finset (Monomial 9))
    (hdown : ∀ u ∈ O, ∀ v, v ≤ u → v ∈ O)
    (u : Monomial 9) (hu : u ∈ O) :
    2 ^ (localSupport u).card ≤ O.card := by
  classical
  have hsub : (localSupport u).powerset.image indicator ⊆ O := by
    intro v hv
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hv
    apply hdown u hu
    intro i
    by_cases hi : i ∈ T
    · have hs := (Finset.mem_filter.mp ((Finset.mem_powerset.mp hT) hi)).2
      simp only [indicator, hi, ite_true]
      omega
    · simp [indicator, hi]
  have hinj : Function.Injective indicator := by
    intro T U h
    apply Finset.ext
    intro i
    have hi := congrFun h i
    by_cases ht : i ∈ T <;> by_cases hu : i ∈ U <;> simp_all [indicator]
  have hc := Finset.card_le_card hsub
  simpa only [Finset.card_image_of_injective _ hinj, Finset.card_powerset] using hc

/-- Length 93 forces every local support to have at most six variables. -/
public theorem local_support_le_six (O : Finset (Monomial 9))
    (hdown : ∀ u ∈ O, ∀ v, v ≤ u → v ∈ O) (hcard : O.card ≤ 93)
    (u : Monomial 9) (hu : u ∈ O) : (localSupport u).card ≤ 6 := by
  have hc := local_boolean_divisors O hdown u hu
  by_contra hn
  have hp : (2 : ℕ) ^ 7 ≤ 2 ^ (localSupport u).card :=
    pow_le_pow_right₀ (by decide) (by omega)
  norm_num at hp
  omega

/-- Squarefree local degree equals support size. -/
public theorem squarefree_local_degree (u : Monomial 9) (hsq : ∀ i, u i ≤ 1) :
    degree u = (localSupport u).card := by
  classical
  calc
    degree u = ∑ i : Fin 9, if 0 < u i then 1 else 0 := by
      apply Finset.sum_congr rfl
      intro i _
      have hi := hsq i
      split_ifs <;> omega
    _ = (localSupport u).card := by simp [localSupport]

/-- The Boolean profile, with the additional isolated square allowed,
has no local standard of degree seven in any quotient of length at most 93. -/
public theorem local_standards_degree_le_six (O : Finset (Monomial 9))
    (hdown : ∀ u ∈ O, ∀ v, v ≤ u → v ∈ O) (hcard : O.card ≤ 93)
    (b : Fin 9)
    (hshape : ∀ u ∈ O, (∀ i, u i ≤ 1) ∨ u = isolatedSquare b) :
    ∀ u ∈ O, degree u ≤ 6 := by
  intro u hu
  rcases hshape u hu with hsq | rfl
  · rw [squarefree_local_degree u hsq]
    exact local_support_le_six O hdown hcard u hu
  · simp [degree, isolatedSquare]

/-- Dehomogenization of a forbidden cubic at the coordinate point `a`. -/
def localCubic (a i j : Fin 9) : Monomial 9 :=
  fun k => if k = a then 0 else (if k = i then 2 else 0) + if k = j then 1 else 0

/-- A local standard avoids every forbidden dehomogenized cubic. -/
def LocalStandard (R : Fin 9 → Finset (Fin 9)) (a : Fin 9) (u : Monomial 9) : Prop :=
  u a = 0 ∧ ∀ i j, j ∉ R i → ¬ localCubic a i j ≤ u

/-- Empty rows force squarefreeness at the occupied coordinate point. -/
public theorem full_row_local_squarefree (R : Fin 9 → Finset (Fin 9)) (a : Fin 9)
    (hempty : ∀ i, i ≠ a → R i = ∅) (u : Monomial 9)
    (hu : LocalStandard R a u) : ∀ i, u i ≤ 1 := by
  intro i
  by_cases hi : i = a
  · subst i
    exact hu.1.le.trans (by omega)
  · by_contra hn
    apply hu.2 i a (by simp [hempty i hi])
    intro k
    by_cases hka : k = a
    · simp [localCubic, hka]
    · by_cases hki : k = i
      · subst k
        simp [localCubic, hi]
        omega
      · simp [localCubic, hka, hki]

/-- Unconditional local degree bound for the full-row profile. -/
public theorem full_row_local_degree_le_six (R : Fin 9 → Finset (Fin 9)) (a : Fin 9)
    (hempty : ∀ i, i ≠ a → R i = ∅) (O : Finset (Monomial 9))
    (hdown : ∀ u ∈ O, ∀ v, v ≤ u → v ∈ O) (hcard : O.card ≤ 93)
    (hstd : ∀ u ∈ O, LocalStandard R a u) : ∀ u ∈ O, degree u ≤ 6 := by
  apply local_standards_degree_le_six O hdown hcard a
  intro u hu
  exact Or.inl (full_row_local_squarefree R a hempty u (hstd u hu))

private theorem local_square_divides (a i : Fin 9) (u : Monomial 9)
    (hi : 2 ≤ u i) : localCubic a i a ≤ u := by
  intro k
  by_cases hka : k = a
  · simp [localCubic, hka]
  · by_cases hki : k = i
    · subst k
      simpa [localCubic, hka] using hi
    · simp [localCubic, hka, hki]

/-- All labelings of the second surviving profile, at the large row's
coordinate point. The small row's target is arbitrary. No assumption is
made on which coordinate is missing from the large row. -/
public theorem eight_one_local_shape (R : Fin 9 → Finset (Fin 9))
    (a b j : Fin 9) (hab : a ≠ b) (hrow : R b = {j})
    (hempty : ∀ i, i ≠ a → i ≠ b → R i = ∅)
    (u : Monomial 9) (hu : LocalStandard R a u) :
    (∀ i, u i ≤ 1) ∨ u = isolatedSquare b := by
  have hother : ∀ i, i ≠ b → u i ≤ 1 := by
    intro i hib
    by_cases hia : i = a
    · subst i
      exact hu.1.le.trans (by omega)
    · by_contra hn
      exact hu.2 i a (by simp [hempty i hia hib])
        (local_square_divides a i u (by omega))
  by_cases hb : u b ≤ 1
  · exact Or.inl (fun i => by by_cases hi : i = b; simpa [hi] using hb; exact hother i hi)
  · right
    have hja : j = a := by
      by_contra hn
      exact hu.2 b a (by simp [hrow, Ne.symm hn])
        (local_square_divides a b u (by omega))
    have hbb : u b ≤ 2 := by
      by_contra hn
      apply hu.2 b b (by simp [hrow, hja, hab.symm])
      intro k
      by_cases hka : k = a
      · simp [localCubic, hka]
      · by_cases hkb : k = b
        · subst k
          simp [localCubic, hka]
          omega
        · simp [localCubic, hka, hkb]
    have hzero : ∀ k, k ≠ b → u k = 0 := by
      intro k hkb
      by_cases hka : k = a
      · subst k
        exact hu.1
      · by_contra hn
        apply hu.2 b k (by simp [hrow, hja, hka])
        intro t
        by_cases hta : t = a
        · simp [localCubic, hta]
        · by_cases htb : t = b
          · subst t
            simp [localCubic, hta, Ne.symm hkb]
            omega
          · by_cases htk : t = k
            · subst t
              simp [localCubic, hta, hkb]
              omega
            · simp [localCubic, hta, htb, htk]
    funext k
    by_cases hkb : k = b
    · subst k
      simp only [isolatedSquare, ite_true]
      omega
    · simp [isolatedSquare, hkb, hzero k hkb]

/-- Degree-six local stabilization for every labeling of profile `(8,1)`
at the coordinate point of its large row, including the isolated square. -/
public theorem eight_one_local_degree_le_six (R : Fin 9 → Finset (Fin 9))
    (a b j : Fin 9) (hab : a ≠ b) (hrow : R b = {j})
    (hempty : ∀ i, i ≠ a → i ≠ b → R i = ∅)
    (O : Finset (Monomial 9))
    (hdown : ∀ u ∈ O, ∀ v, v ≤ u → v ∈ O) (hcard : O.card ≤ 93)
    (hstd : ∀ u ∈ O, LocalStandard R a u) : ∀ u ∈ O, degree u ≤ 6 := by
  apply local_standards_degree_le_six O hdown hcard b
  exact fun u hu => eight_one_local_shape R a b j hab hrow hempty u (hstd u hu)

/-- A singleton row supports only its own coordinate point, and that
point has the field as local algebra. -/
public theorem singleton_row_local_field (R : Fin 9 → Finset (Fin 9))
    (b j : Fin 9) (hrow : R b = {j}) (u : Monomial 9)
    (hu : LocalStandard R b u) : j = b ∧ u = 0 := by
  have hj : j = b := by
    by_contra hn
    apply hu.2 b b (by simp [hrow, Ne.symm hn])
    intro k
    by_cases hk : k = b <;> simp [localCubic, hk]
  refine ⟨hj, ?_⟩
  funext i
  change u i = 0
  by_cases hi : i = b
  · subst i
    exact hu.1
  · by_contra hn
    apply hu.2 b i (by simp [hrow, hj, hi])
    intro k
    by_cases hkb : k = b
    · simp [localCubic, hkb]
    · by_cases hki : k = i
      · subst k
        simp [localCubic, hkb]
        omega
      · simp [localCubic, hkb, hki]

/-- An empty row cannot support any local standard, even the constant. -/
public theorem empty_row_no_local_standard (R : Fin 9 → Finset (Fin 9))
    (a : Fin 9) (ha : R a = ∅) (u : Monomial 9) : ¬ LocalStandard R a u := by
  intro hu
  apply hu.2 a a (by simp [ha])
  intro k
  by_cases hk : k = a <;> simp [localCubic, hk]

/-- The local stabilization assertion for both possible support points
of every `(8,1)` labeling. The homogeneous Hilbert-function conclusion
still requires identification of these local bases with the saturation. -/
public theorem sigma69_rank93_local_stabilizes_deg6
    (R : Fin 9 → Finset (Fin 9)) (a b j : Fin 9) (hab : a ≠ b)
    (hrow : R b = {j}) (hempty : ∀ i, i ≠ a → i ≠ b → R i = ∅)
    (O : Fin 9 → Finset (Monomial 9))
    (hdown : ∀ c u, u ∈ O c → ∀ v, v ≤ u → v ∈ O c)
    (hcard : ∀ c, (O c).card ≤ 93)
    (hstd : ∀ c u, u ∈ O c → LocalStandard R c u) :
    ∀ c u, u ∈ O c → degree u ≤ 6 := by
  intro c u hu
  by_cases hca : c = a
  · subst c
    exact eight_one_local_degree_le_six R a b j hab hrow hempty
      (O a) (hdown a) (hcard a) (hstd a) u hu
  · by_cases hcb : c = b
    · subst c
      have hz := (singleton_row_local_field R b j hrow u (hstd b u hu)).2
      simp [hz, degree]
    · exact (empty_row_no_local_standard R c (hempty c hca hcb) u (hstd c u hu)).elim

/-- Homogenization of a local monomial to degree six. -/
def homogenizeSix (a : Fin 9) (u : Monomial 9) : Monomial 9 :=
  fun i => u i + if i = a then 6 - degree u else 0

/-- Homogenization has the required degree. -/
public theorem homogenizeSix_degree (a : Fin 9) (u : Monomial 9)
    (hd : degree u ≤ 6) : degree (homogenizeSix a u) = 6 := by
  classical
  simp only [degree, homogenizeSix, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  change degree u + (6 - degree u) = 6
  omega

/-- The local basis remains linearly distinct after homogenization. -/
public theorem homogenizeSix_injective (a : Fin 9) (O : Finset (Monomial 9))
    (hzero : ∀ u ∈ O, u a = 0) : Set.InjOn (homogenizeSix a) O := by
  intro u hu v hv he
  funext i
  by_cases hi : i = a
  · subst i
    rw [hzero u hu, hzero v hv]
  · have hh := congrFun he i
    simpa [homogenizeSix, hi] using hh

/-- The additional point contributes an independent degree-six monomial.
The bound two includes the isolated square exception. -/
public theorem two_component_interpolation (a b : Fin 9) (hab : a ≠ b)
    (O : Finset (Monomial 9)) (hzero : ∀ u ∈ O, u a = 0)
    (hb : ∀ u ∈ O, u b ≤ 2) :
    (insert (fun i => if i = b then 6 else 0) (O.image (homogenizeSix a))).card =
      O.card + 1 := by
  classical
  have hnot : (fun i => if i = b then 6 else 0) ∉ O.image (homogenizeSix a) := by
    intro hm
    obtain ⟨u, hu, he⟩ := Finset.mem_image.mp hm
    have hh := congrFun he b
    have hbu := hb u hu
    simp [homogenizeSix, hab.symm] at hh
    omega
  rw [Finset.card_insert_of_notMem hnot,
    Finset.card_image_of_injOn (homogenizeSix_injective a O hzero)]

/-! ## Transfer to border apolarity

The remaining hypotheses are stated at the exact sealed interfaces. They
are not consequences of the finite profile computations in this file yet.
In particular, neither `hMon` nor `hArtReg` is a custom axiom.
-/

/-- Specialization of the sealed even-degree saturation transfer to nine
variables: a stabilized apolar saturation forces `102 ≤ r`. -/
public theorem sextic_nine_saturation_transfer_ge_102 {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val))
    (hI : IsGradedIdeal I)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 9 m.val ⧸ I m) ≤ r)
    (h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece I 6 hN) = r)
    (hA : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 9 0,
      apolarPair p (esymm (Fin 9) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (c : Fin 9 → ℂ) (hreg : IsRegularQuadric (satAt I) 5 c) : 102 ≤ r := by
  have h := generalized_saturation_transfer_even (k := 3) (n := 9)
    (by decide) (by decide) hN I hI hH h6 hA hSatH c hreg
  have he : (∑ j ∈ Finset.range 3, catalecticantRankEsymm 9 6 (2 * j + 1)) = 102 := by
    decide
  simpa only [he] using h

/-- The ambient degree-six space has more than enough monomials for
all ranks below 94. This uses the sealed truncated Boolean cube count. -/
public theorem rank93_le_ambient : 93 ≤ Fintype.card (OrderedExp 9 6) := by
  classical
  have hc := one_twenty_seven_le_survivors_at_six (∅ : Set (Monomial 9))
    (by intro u v h; exact h.elim) (0 : Fin 9) (fun _ => 6) (by simp)
    (by decide) (Finset.Icc (1 : Fin 9) 7) (by decide) (by decide)
    (by intro i hi; decide)
  simp only [survivors, Set.mem_empty_iff_false, not_false_eq_true, Finset.filter_true] at hc
  have hi : (fullLayer 9 6).card ≤ Fintype.card (OrderedExp 9 6) := by
    change (Finset.univ.image (fun u : ExpDeg 9 6 => fun i => (u.1 i : ℕ))).card ≤ _
    exact Finset.card_image_le.trans (by rw [Finset.card_univ]; exact le_rfl)
  omega

/-- The border-rank conclusion with both unproved geometric bridges
explicit. This theorem does not claim an unconditional lower bound. -/
public theorem esymm_six_nine_borderRank_ge_94_of_conditions (N : ℕ) (hN : 6 ≤ N)
    (hArtReg : ∀ (r : ℕ), r < 94 →
      ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 9 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 9 0,
        apolarPair p (esymm (Fin 9) ℂ 6) β = 0) →
      ∃ c : Fin 9 → ℂ, IsRegularQuadric (satAt I) 5 c)
    (hMon : ∀ (r : ℕ), r < 94 →
      ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 9 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 9 0,
        apolarPair p (esymm (Fin 9) ℂ 6) β = 0) →
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    : ∀ r < 94, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 9) ℂ 6) := by
  intro r hr hb
  obtain ⟨I, hI, hH, h6, hA⟩ :=
    exists_borderApolar_for_saturation_transfer hN
      ((show r ≤ 93 by omega).trans rank93_le_ambient) hb
  obtain ⟨c, hc⟩ := hArtReg r hr I hI hH h6 hA
  have hh := sextic_nine_saturation_transfer_ge_102 hN I hI hH h6 hA
    (hMon r hr I hI hH h6 hA) c hc
  omega




end WaringEsymm4.SexticNineGe94
