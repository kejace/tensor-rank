module

public import WaringEsymm4.KruskalKatonaShadowBridge
public import WaringEsymm4.MacaulayDownsetTheorem

/-!
# Initial Q-module survivors and the degree-four Macaulay interface

The initial-intersection bridge and the reduction to one numerical growth
inequality are unconditional. The ordinary degree-two downset inequality
is still an explicit hypothesis of the growth results below.

In particular, this module does not claim the unconditional degree-four
Macaulay bound or the unconditional rank-93 lower bounds. The imported
`MacaulayDownsetTheorem` proves ordinary growth only at degree one; its
higher-degree interface retains the downset bound as a hypothesis.
-/

@[expose] public section
namespace WaringEsymm4.QModuleMacaulayBridge

open QModule LogBorder BorderApolarity SexticNineUnconditional94
open SexticNineGe94 KruskalKatonaShadowBridge
open scoped Classical

set_option maxRecDepth 4096

private theorem finite_upward {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (a b : Fin (D + 1)) (u : OrderedExp n a.val) (v : OrderedExp n b.val)
    (hu : u ∈ L a) (huv : ∀ i, (u.1 i : ℕ) ≤ (v.1 i : ℕ)) : v ∈ L b := by
  have aux : ∀ t (a b : Fin (D + 1)), b.val ≤ a.val + t →
      ∀ (u : OrderedExp n a.val) (v : OrderedExp n b.val),
      u ∈ L a → (∀ i, (u.1 i : ℕ) ≤ (v.1 i : ℕ)) → v ∈ L b := by
    intro t
    induction t with
    | zero =>
      intro a b hab u v hu huv
      have hle : a.val ≤ b.val := by simpa only [degree, u.2, v.2] using degree_mono huv
      have he : a = b := Fin.ext (by omega)
      subst b
      have he := eq_of_le_of_degree_eq huv (u.2.trans v.2.symm)
      have huv : u = v := by
        apply Subtype.ext
        funext i
        exact Fin.ext (congrFun he i)
      simpa [huv] using hu
    | succ t ih =>
      intro a b hab u v hu huv
      by_cases heq : a = b
      · subst b
        have he := eq_of_le_of_degree_eq huv (u.2.trans v.2.symm)
        have he' : u = v := by
          apply Subtype.ext
          funext i
          exact Fin.ext (congrFun he i)
        simpa [he'] using hu
      · obtain ⟨i, hi⟩ : ∃ i, (u.1 i : ℕ) < (v.1 i : ℕ) := by
          by_contra! h
          have he := le_antisymm (degree_mono huv) (degree_mono h)
          exact heq (Fin.ext (by simpa only [degree, u.2, v.2] using he))
        have hlt : a.val < b.val := by
          have hle : a.val ≤ b.val := by simpa only [degree, u.2, v.2] using degree_mono huv
          exact lt_of_le_of_ne hle (fun he => heq (Fin.ext he))
        apply ih ⟨a.val + 1, by omega⟩ b (by change b.val ≤ a.val + 1 + t; omega) (mulExponent i u) v
          (hmul a (by omega) i u hu)
        intro j
        change (u.1 j : ℕ) + (if j = i then 1 else 0) ≤ (v.1 j : ℕ)
        split_ifs with hj
        · subst j; omega
        · simpa using huv j
  exact aux b.val a b (by omega) u v hu huv


private def generated {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)) : Set (Monomial n) :=
  {v | ∃ (m : Fin (D + 1)) (u : OrderedExp n m.val), u ∈ L m ∧
    ∀ i, (u.1 i : ℕ) ≤ v i}

private theorem generated_upper {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)) : UpperClosed (generated L) := by
  rintro u v ⟨m, w, hw, hwu⟩ huv
  exact ⟨m, w, hw, fun i => (hwu i).trans (huv i)⟩

private theorem generated_mem {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (m : Fin (D + 1)) (u : OrderedExp n m.val) :
    (fun i => (u.1 i : ℕ)) ∈ generated L ↔ u ∈ L m := by
  constructor
  · rintro ⟨a, v, hv, hvu⟩
    exact finite_upward L hmul a m v u hv hvu
  · intro hu
    exact ⟨m, u, hu, fun _ => le_rfl⟩

private theorem generated_card {n D : ℕ}
    (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val))
    (hmul : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (α : OrderedExp n m.val), α ∈ L m →
        mulExponent i α ∈ L ⟨m.val + 1, by omega⟩)
    (m : Fin (D + 1)) :
    (survivors (layer n m.val) (generated L)).card = (Q_monoms n m.val \ L m).card := by
  classical
  symm
  apply Finset.card_bij (fun u _ => fun i => (u.1 i : ℕ))
  · intro u hu
    obtain ⟨huQ, huL⟩ := Finset.mem_sdiff.mp hu
    apply Finset.mem_filter.mpr
    refine ⟨mem_layer.mpr ⟨u.2, ?_⟩, ?_⟩
    · simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, InQ, isSquarefreeExp, not_forall, not_le, Nat.succ_le_iff] using huQ
    · exact fun h => huL ((generated_mem L hmul m u).mp h)
  · intro u _ v _ he
    apply Subtype.ext
    funext i
    exact Fin.ext (congrFun he i)
  · intro v hv
    obtain ⟨hv, hvg⟩ := Finset.mem_filter.mp hv
    obtain ⟨hd, hQ⟩ := mem_layer.mp hv
    let u : OrderedExp n m.val := ⟨fun i => ⟨v i, by
      have hi : v i ≤ degree v := Finset.single_le_sum (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
      omega⟩, hd⟩
    refine ⟨u, Finset.mem_sdiff.mpr ⟨?_, ?_⟩, rfl⟩
    · simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, InQ, isSquarefreeExp, not_forall, not_le, Nat.succ_le_iff] using hQ
    · intro hu
      exact hvg ((generated_mem L hmul m u).mpr hu)

/-- A common upper-closed exponent set realizes all initial Q intersections
through any chosen cutoff. No compatibility hypothesis is required. -/
public theorem exists_initial_survivors {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (D : ℕ) :
    ∃ L : Set (Monomial 9), UpperClosed L ∧
      ∀ d, d ≤ D → (survivors (layer 9 d) L).card = moduleDimension S d := by
  classical
  let I := fun m : Fin (D + 1) => S.fullI m.val
  have hI : IsGradedIdeal I := fun m _ i p hp => S.fullGraded m.val i p hp
  let F := fun m : Fin (D + 1) => leadingIndices (I m ⊓ Q (K := ℂ) 9 m.val)
  have hmul := (initial_monomial_ideal _ (gradedIdeal_inter_Q I hI)).2
  refine ⟨generated F, generated_upper F, ?_⟩
  intro d hd
  exact (generated_card F hmul ⟨d, by omega⟩).trans (extracted_initial_survivors S d)

/-- Transfer an ordinary downset bound in one positive degree to the actual
Q quotient. This separates initial degeneration from compression. -/
public theorem qModule_macaulay_growth_of_downset_bound {r q : ℕ}
    (S : SaturatedTheoremKData 9 r) (hq : 1 ≤ q)
    (hdown : ∀ D : Set (Monomial 9),
      (∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) →
      ((ordinaryLayer 9 (q + 1)).filter (· ∈ D)).card ≤
        macaulayUp ((ordinaryLayer 9 q).filter (· ∈ D)).card q) :
    moduleDimension S (q + 3) ≤ macaulayUp (moduleDimension S (q + 2)) q := by
  obtain ⟨L, hL, hcard⟩ := exists_initial_survivors S (q + 3)
  have h := q_module_macaulayUp_step_of_downset_bound hq hdown L hL
  rwa [hcard (q + 3) le_rfl, hcard (q + 2) (by omega)] at h

/-- The cubic-to-quartic Q-module bound needs no compression assumption. -/
public theorem qModule_macaulay_growth_deg_three {r : ℕ}
    (S : SaturatedTheoremKData 9 r) :
    moduleDimension S 4 ≤ macaulayUp (moduleDimension S 3) 1 := by
  exact qModule_macaulay_growth_of_downset_bound S (by omega)
    (fun D hD => downset_card_le_macaulayUp_one D hD)

/-- The unconditional cubic dimension and degree-one growth give an
explicit upper bound on the quartic dimension at rank 93. -/
public theorem sigma69_rank93_M_four_le (S : SaturatedTheoremKData 9 93) :
    moduleDimension S 4 ≤ 45 := by
  have h := qModule_macaulay_growth_deg_three S
  rw [(extracted_cubic_dimension S le_rfl).1] at h
  norm_num [macaulayUp_one, Nat.choose] at h
  exact h

/-- The requested quartic-to-quintic bound follows from precisely the
ordinary quadratic-to-cubic downset bound in nine variables. -/
public theorem qModule_macaulay_growth_deg_four_of_downset_bound {r : ℕ}
    (S : SaturatedTheoremKData 9 r)
    (hdown : ∀ D : Set (Monomial 9),
      (∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) →
      ((ordinaryLayer 9 3).filter (· ∈ D)).card ≤
        macaulayUp ((ordinaryLayer 9 2).filter (· ∈ D)).card 2) :
    moduleDimension S 5 ≤ macaulayUp (moduleDimension S 4) 2 := by
  exact qModule_macaulay_growth_of_downset_bound S (by omega) hdown

/-- Equivalent formulation of the still-needed quadratic compression input.
The co-shadow consists of monomials all of whose quadratic divisors survive. -/
public theorem quadratic_compression_iff_downset_bound :
    (∀ A : Finset (Monomial 9), A ⊆ ordinaryLayer 9 2 →
      (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2) ↔
    (∀ D : Set (Monomial 9),
      (∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) →
      ((ordinaryLayer 9 3).filter (· ∈ D)).card ≤
        macaulayUp ((ordinaryLayer 9 2).filter (· ∈ D)).card 2) := by
  exact ordinaryCoShadow_bound_iff_downset_bound 9 2

/-- Co-shadow compression in degree two suffices for actual Q growth. -/
public theorem qModule_macaulay_growth_deg_four_of_compression {r : ℕ}
    (S : SaturatedTheoremKData 9 r)
    (hcompression : ∀ A : Finset (Monomial 9), A ⊆ ordinaryLayer 9 2 →
      (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2) :
    moduleDimension S 5 ≤ macaulayUp (moduleDimension S 4) 2 := by
  exact qModule_macaulay_growth_deg_four_of_downset_bound S
    (quadratic_compression_iff_downset_bound.mp hcompression)

/-- The numerical endgame uses only degree four of the growth premise.
The degree-three and degree-five growth inequalities are unnecessary. -/
public theorem sigma69_rank93_M_lower_bounds_of_deg_four_growth
    (S : SaturatedTheoremKData 9 93)
    (hgrowth : moduleDimension S 5 ≤ macaulayUp (moduleDimension S 4) 2) :
    15 ≤ moduleDimension S 4 ∧ 35 ≤ moduleDimension S 5 ∧
      65 ≤ moduleDimension S 6 := by
  have h4 := extracted_balance S le_rfl (d := 4) (by omega)
  have h5 := extracted_balance S le_rfl (d := 5) (by omega)
  have h6 := extracted_balance S le_rfl (d := 6) (by omega)
  have hb4 := idealDimension_le_choose S 4
  have hb5 := idealDimension_le_choose S 5
  have hs4 := extracted_idealDimension_shadow_bound S (d := 4) (by omega)
  have hs5 := extracted_idealDimension_shadow_bound S (d := 5) (by omega)
  norm_num [Nat.choose] at h4 h5 h6 hb4 hb5 hs4 hs5
  have hm4 : 15 ≤ moduleDimension S 4 := by
    by_contra h
    have ht : macaulayUp (moduleDimension S 4) 2 + 33 <
        binomialShadow (moduleDimension S 4 + 33) 5 :=
      small_layer_obstruction ⟨moduleDimension S 4, by omega⟩
    have he : idealDimension S 4 = moduleDimension S 4 + 33 := by omega
    rw [← he] at ht
    omega
  have ht4 : 68 ≤ binomialShadow (idealDimension S 4) 5 :=
    shadow_five_threshold ⟨idealDimension S 4, by omega⟩
      (show 48 ≤ idealDimension S 4 by omega)
  have ht5 : 56 ≤ binomialShadow (idealDimension S 5) 4 :=
    shadow_four_threshold ⟨idealDimension S 5, by omega⟩
      (show 68 ≤ idealDimension S 5 by omega)
  exact ⟨hm4, by omega, by omega⟩

/-- Only ordinary quadratic compression remains in this version of the
rank-93 endgame; all shadow and initial-degeneration inputs are discharged. -/
public theorem sigma69_rank93_M_lower_bounds_of_quadratic_compression
    (S : SaturatedTheoremKData 9 93)
    (hcompression : ∀ A : Finset (Monomial 9), A ⊆ ordinaryLayer 9 2 →
      (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2) :
    15 ≤ moduleDimension S 4 ∧ 35 ≤ moduleDimension S 5 ∧
      65 ≤ moduleDimension S 6 := by
  exact sigma69_rank93_M_lower_bounds_of_deg_four_growth S
    (qModule_macaulay_growth_deg_four_of_compression S hcompression)


end WaringEsymm4.QModuleMacaulayBridge
