module

public import WaringEsymm4.QModuleMacaulayGrowth
public import WaringEsymm4.GeneralUpperBounds

/-!
The degree-six divisor obstruction for the small quintic endpoints.
This file proves the monomial stabilization step and the four upper bounds.
It does not yet prove the four exact border-rank landmarks.
-/

@[expose] public section
namespace WaringEsymm4.QuinticExact78910
open QModule MvPolynomial

/-- All monomials in one degree, including the squarefree monomials. -/
noncomputable def fullLayer (n d : ℕ) : Finset (Monomial n) := by
  classical
  exact Finset.univ.image (fun u : ExpDeg n d => fun i => (u.1 i : ℕ))

@[simp] public theorem mem_fullLayer {n d : ℕ} {u : Monomial n} :
    u ∈ fullLayer n d ↔ degree u = d := by
  classical
  constructor
  · intro h
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp h
    exact v.2
  · intro h
    let v : ExpDeg n d := ⟨fun i => ⟨u i, by
      have hi : u i ≤ degree u :=
        Finset.single_le_sum (fun j _ => Nat.zero_le (u j)) (Finset.mem_univ i)
      omega⟩, h⟩
    exact Finset.mem_image.mpr ⟨v, Finset.mem_univ _, rfl⟩

/-- Padding a squarefree monomial to degree six in the distinguished variable. -/
noncomputable def paddedSix {n : ℕ} (a : Fin n) (T : Finset (Fin n)) :
    Monomial n := fun i => (if i ∈ T then 1 else 0) + if i = a then 6 - T.card else 0

private theorem paddedSix_degree {n : ℕ} (a : Fin n) (T : Finset (Fin n))
    (hT : T.card ≤ 6) : degree (paddedSix a T) = 6 := by
  classical
  simp [degree, paddedSix, Finset.sum_add_distrib, hT]

private theorem paddedSix_injective {n : ℕ} (a : Fin n) (S : Finset (Fin n))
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

/-- A surviving monomial divisible by six complementary variables and by
six copies of the distinguished variable forces 64 degree-six survivors. -/
public theorem sixty_four_le_survivors {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 6 ≤ u a) (S : Finset (Fin n)) (hS : S.card = 6)
    (ha : a ∉ S) (hSu : ∀ i ∈ S, 1 ≤ u i) :
    64 ≤ (survivors (fullLayer n 6) L).card := by
  classical
  have hsub : S.powerset.image (paddedSix a) ⊆ survivors (fullLayer n 6) L := by
    intro w hw
    obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hw
    have hTS := Finset.mem_powerset.mp hT
    have hTc : T.card ≤ 6 := (Finset.card_le_card hTS).trans_eq hS
    refine Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (paddedSix_degree a T hTc), ?_⟩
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
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (paddedSix_injective a S ha),
    Finset.card_powerset, hS] at hc
  exact hc

/-- The complementary support of a monomial. -/
noncomputable def otherSupport {n : ℕ} (a : Fin n) (u : Monomial n) :=
  Finset.univ.filter (fun i => i ≠ a ∧ 1 ≤ u i)

/-- Fewer than 64 degree-six survivors rule out six complementary variables. -/
public theorem otherSupport_card_le_five {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hua : 6 ≤ u a) (hsmall : (survivors (fullLayer n 6) L).card < 64) :
    (otherSupport a u).card ≤ 5 := by
  classical
  by_contra h
  obtain ⟨S, hSsub, hS⟩ := Finset.exists_subset_card_eq (show 6 ≤
    (otherSupport a u).card by omega)
  have ha : a ∉ S := by
    intro hi
    exact (Finset.mem_filter.mp (hSsub hi)).2.1 rfl
  have hSu : ∀ i ∈ S, 1 ≤ u i := fun i hi =>
    (Finset.mem_filter.mp (hSsub hi)).2.2
  have hc := sixty_four_le_survivors L hL a u hu hua S hS ha hSu
  omega

/-- If all other exponents are at most one, their total is their support size. -/
public theorem degree_eq_remaining_add_support {n : ℕ} (a : Fin n)
    (u : Monomial n) (ho : ∀ i, i ≠ a → u i ≤ 1) :
    degree u = u a + (otherSupport a u).card := by
  classical
  have he : u = fun i => (if i = a then u a else 0) +
      if i ∈ otherSupport a u then 1 else 0 := by
    funext i
    by_cases hi : i = a
    · subst i; simp [otherSupport]
    · have h := ho i hi
      by_cases hz : u i = 0
      · simp [otherSupport, hi, hz]
      · have hone : u i = 1 := by omega
        simp [otherSupport, hi, hone]
  conv_lhs => rw [he]
  simp [degree, Finset.sum_add_distrib]

/-- At cutoff n+6, a full-row survivor is divisible by x_a^(n+1)
whenever the degree-six Hilbert value is less than 64. -/
public theorem survivor_remaining_exponent_ge {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n) (u : Monomial n) (hu : u ∉ L)
    (hd : degree u = n + 6) (ho : ∀ i, i ≠ a → u i ≤ 1)
    (hsmall : (survivors (fullLayer n 6) L).card < 64) :
    n + 1 ≤ u a := by
  classical
  have he := degree_eq_remaining_add_support a u ho
  have hs : (otherSupport a u).card ≤ n := by
    exact (Finset.card_le_univ _).trans_eq (Fintype.card_fin n)
  have hua : 6 ≤ u a := by omega
  have hc := otherSupport_card_le_five L hL a u hu hua hsmall
  omega

/-- The cubic monomial x_i² x_j. -/
def arc {n : ℕ} (i j : Fin n) : Monomial n :=
  fun k => (if k = i then 2 else 0) + if k = j then 1 else 0

/-- A square in any degree at least three has a cubic divisor in its row. -/
public theorem exists_arc_divisor {n : ℕ} (u : Monomial n)
    (hd : 3 ≤ degree u) (i : Fin n) (hi : 2 ≤ u i) :
    ∃ j, arc i j ≤ u := by
  classical
  by_cases hii : 3 ≤ u i
  · refine ⟨i, fun k => ?_⟩
    by_cases hk : k = i
    · subst k; simpa [arc] using hii
    · simp [arc, hk]
  · obtain ⟨j, hji, hj⟩ : ∃ j, j ≠ i ∧ 1 ≤ u j := by
      by_contra hn
      have hz : ∀ j, j ≠ i → u j = 0 := by
        intro j hji
        by_contra hzero
        exact hn ⟨j, hji, by omega⟩
      have hs : degree u = u i := by
        apply Finset.sum_eq_single i
        · intro j _ hji; exact hz j hji
        · simp
      omega
    refine ⟨j, fun k => ?_⟩
    by_cases hki : k = i
    · subst k; simpa [arc, hji.symm] using hi
    · by_cases hkj : k = j
      · subst k; simpa [arc, hji] using hj
      · simp [arc, hki, hkj]

/-- Killing all other cubic rows bounds every complementary exponent by one. -/
public theorem other_exponents_le_one {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, arc i j ∈ L)
    (u : Monomial n) (hu : u ∉ L) (hd : 3 ≤ degree u) :
    ∀ i, i ≠ a → u i ≤ 1 := by
  intro i hi
  by_contra hn
  obtain ⟨j, hj⟩ := exists_arc_divisor u hd i (by omega)
  exact hu (hL (hrows i hi j) hj)

/-- The numerical length restriction holds throughout the five small cases. -/
public theorem endpoint_length_lt_sixty_four {n : ℕ} (hn : n ≤ 10) :
    Nat.choose n 2 + n < 64 := by
  have hc := Nat.choose_le_choose 2 hn
  norm_num [Nat.choose] at hc
  omega

/-- Full-row degree-five preimage at the uniform cutoff n+6. -/
public theorem exists_degree_five_preimage {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, arc i j ∈ L)
    (hsmall : (survivors (fullLayer n 6) L).card < 64)
    (u : Monomial n) (hu : u ∉ L) (hd : degree u = n + 6) :
    ∃ v : Monomial n, degree v = 5 ∧
      (∀ i, u i = v i + if i = a then n + 1 else 0) := by
  classical
  have ho := other_exponents_le_one L hL a hrows u hu (by omega)
  have ha := survivor_remaining_exponent_ge L hL a u hu hd ho hsmall
  let v : Monomial n := fun i => u i - if i = a then n + 1 else 0
  have hle (i : Fin n) : (if i = a then n + 1 else 0) ≤ u i := by
    split_ifs with hi
    · subst i; exact ha
    · exact Nat.zero_le _
  refine ⟨v, ?_, fun i => (Nat.sub_add_cancel (hle i)).symm⟩
  dsimp [v, degree]
  rw [Finset.sum_tsub_distrib _ (fun i _ => hle i)]
  change degree u - (∑ i : Fin n, if i = a then n + 1 else 0) = 5
  simp [hd]

/-- Every endpoint under consideration satisfies the degree-five preimage
property using only its degree-six Hilbert bound and full-row condition. -/
public theorem small_endpoint_degree_five_preimage {n : ℕ} (hn : n ≤ 10)
    (L : Set (Monomial n)) (hL : UpperClosed L) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, arc i j ∈ L)
    (hcard : (survivors (fullLayer n 6) L).card ≤ Nat.choose n 2 + n)
    (u : Monomial n) (hu : u ∉ L) (hd : degree u = n + 6) :
    ∃ v : Monomial n, degree v = 5 ∧
      (∀ i, u i = v i + if i = a then n + 1 else 0) :=
  exists_degree_five_preimage L hL a hrows
    (hcard.trans_lt (endpoint_length_lt_sixty_four hn)) u hu hd

/-- The odd Waring decomposition gives the common upper endpoint. -/
public theorem quintic_borderRank_upper {n : ℕ} (hn : 5 ≤ n) :
    HasBorderWaringDecompℂ 5 (Nat.choose n 2 + n + 1) (esymm (Fin n) ℂ 5) := by
  convert hasBorderWaringDecompℂ_esymm_odd_general 3 n (by decide) hn using 1
  simp [U_odd, Finset.sum_range_succ, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]

public theorem esymm_five_seven_borderRank_le_29 :
    HasBorderWaringDecompℂ 5 29 (esymm (Fin 7) ℂ 5) := by
  simpa [Nat.choose] using quintic_borderRank_upper (n := 7) (by decide)

public theorem esymm_five_eight_borderRank_le_37 :
    HasBorderWaringDecompℂ 5 37 (esymm (Fin 8) ℂ 5) := by
  simpa [Nat.choose] using quintic_borderRank_upper (n := 8) (by decide)

public theorem esymm_five_nine_borderRank_le_46 :
    HasBorderWaringDecompℂ 5 46 (esymm (Fin 9) ℂ 5) := by
  simpa [Nat.choose] using quintic_borderRank_upper (n := 9) (by decide)

public theorem esymm_five_ten_borderRank_le_56 :
    HasBorderWaringDecompℂ 5 56 (esymm (Fin 10) ℂ 5) := by
  simpa [Nat.choose] using quintic_borderRank_upper (n := 10) (by decide)



end WaringEsymm4.QuinticExact78910
