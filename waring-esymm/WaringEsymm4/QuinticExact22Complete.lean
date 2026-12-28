module

public import WaringEsymm4.QuinticExact22Final
public import WaringEsymm4.QuinticGraphLemma
public import WaringEsymm4.UpperBounds22And49
import WaringEsymm4.EvenLowerBound

/-!
Certified cubic-apolar dimension and finite monomial-divisibility bridges.

The endpoint is not established in this module. The remaining obligations
are the comparison of the divisor-test count with `QuinticGraph.P6`, and
the saturation transfer and regular-quadric Hilbert inequalities.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4.QuinticEndpoint
open MvPolynomial BorderApolarity
section CubicCertificate
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp

local instance orderedExpDecEq (n m : ℕ) : DecidableEq (OrderedExp n m) :=
  inferInstanceAs (DecidableEq (ExpDeg n m))

private abbrev SFQuad := {b : OrderedExp 6 2 // isSquarefreeExp b}

private abbrev disjointCubic (a : OrderedExp 6 3) (b : OrderedExp 6 2) : Prop :=
  ∀ i : Fin 6, (a.1 i : ℕ) + (b.1 i : ℕ) ≤ 1

private instance (a : OrderedExp 6 3) (b : OrderedExp 6 2) :
    Decidable (disjointCubic a b) := Fintype.decidableForallFintype

private theorem quintic_cubic_entry (a : OrderedExp 6 3) (b : OrderedExp 6 2) :
    (∏ i : Fin 6, (((a.1 i : ℕ) + (b.1 i : ℕ)).factorial : ℂ)) *
      (esymm (Fin 6) ℂ 5).coeff (expDegToFinsupp a + expDegToFinsupp b) =
      if disjointCubic a b then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin 6, ((a.1 i : ℕ) + (b.1 i : ℕ))) = 5 := by
    rw [Finset.sum_add_distrib, a.2, b.2]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : disjointCubic a b
  · have hp : (∏ i : Fin 6, (((a.1 i : ℕ) + (b.1 i : ℕ)).factorial : ℂ)) = 1 := by
      apply Finset.prod_eq_one
      intro i _
      have hi := h i
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hi with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]

private noncomputable def cubicContraction :
    HomogPoly (K := ℂ) 6 3 →ₗ[ℂ] (SFQuad → ℂ) where
  toFun p b := ∑ a, p a * if disjointCubic a b.1 then 1 else 0
  map_add' p q := by
    ext b
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
  map_smul' c p := by ext b; simp [Finset.mul_sum]

private theorem cubicContraction_apply (p : HomogPoly (K := ℂ) 6 3) (b : SFQuad) :
    cubicContraction p b = apolarPair p (esymm (Fin 6) ℂ 5) b.1 := by
  simp only [cubicContraction, LinearMap.coe_mk, AddHom.coe_mk, apolarPair,
    quintic_cubic_entry]
  rfl

/-- The cubic apolar subspace, with all complementary quadratic tests. -/
noncomputable def cubicApolar : Submodule ℂ (HomogPoly (K := ℂ) 6 3) where
  carrier := {p | ∀ b : OrderedExp 6 2, apolarPair p (esymm (Fin 6) ℂ 5) b = 0}
  zero_mem' := by simp [apolarPair]
  add_mem' := by
    intro p q hp hq b
    simp only [apolarPair, Pi.add_apply, add_mul, Finset.sum_add_distrib] at *
    rw [hp b, hq b, add_zero]
  smul_mem' := by
    intro c p hp b
    simp only [apolarPair, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum] at *
    rw [hp b, mul_zero]

private theorem cubicApolar_eq_ker : cubicApolar = LinearMap.ker cubicContraction := by
  ext p
  change (∀ b, apolarPair p (esymm (Fin 6) ℂ 5) b = 0) ↔ cubicContraction p = 0
  constructor
  · intro h; ext b; exact (cubicContraction_apply p b).trans (h b.1)
  · intro h b
    by_cases hb : isSquarefreeExp b
    · exact (cubicContraction_apply p ⟨b, hb⟩).symm.trans (congrFun h ⟨b, hb⟩)
    · unfold apolarPair
      apply Finset.sum_eq_zero
      intro a _
      rw [quintic_cubic_entry]
      have hd : ¬ disjointCubic a b := fun h => hb (fun i => by have := h i; omega)
      simp [hd]

private def inverseWeight (a : OrderedExp 6 3) (b : SFQuad) : ℤ :=
  if isSquarefreeExp a then
    match ∑ i : Fin 6, (a.1 i : ℕ) * (b.1.1 i : ℕ) with
    | 0 => 3
    | 1 => -1
    | _ => 1
  else 0

private def sfSupport {d : ℕ} (a : OrderedExp 6 d) : Finset (Fin 6) :=
  Finset.univ.filter fun i => (a.1 i : ℕ) = 1

private theorem sf_val_eq_ite {d : ℕ} (a : OrderedExp 6 d) (ha : isSquarefreeExp a) (i : Fin 6) :
    (a.1 i : ℕ) = if i ∈ sfSupport a then 1 else 0 := by
  have hle := ha i
  simp only [sfSupport, Finset.mem_filter, Finset.mem_univ, true_and]
  split_ifs with h
  · exact h
  · omega

private theorem sfSupport_card {d : ℕ} (a : OrderedExp 6 d) (ha : isSquarefreeExp a) :
    (sfSupport a).card = d := by
  have hsum : ∑ i : Fin 6, (a.1 i : ℕ) = (sfSupport a).card := by
    trans ∑ i : Fin 6, (if i ∈ sfSupport a then (1 : ℕ) else 0)
    · exact Finset.sum_congr rfl fun i _ => sf_val_eq_ite a ha i
    · simp
  exact hsum.symm.trans a.2

private def erasedExp (B : Finset (Fin 6)) (hB : B.card = 2)
    (u : Fin 6) (hu : u ∈ Finset.univ \ B) : OrderedExp 6 3 :=
  ⟨fun i => ⟨if i ∈ (Finset.univ \ B).erase u then 1 else 0, by split_ifs <;> omega⟩, by
    have hcard : ((Finset.univ \ B).erase u).card = 3 := by
      rw [Finset.card_erase_of_mem hu, Finset.card_sdiff_of_subset (Finset.subset_univ B),
        Finset.card_univ, Fintype.card_fin, hB]
    simp only [Finset.sum_boole, Nat.cast_id, Finset.filter_mem_eq_inter, Finset.univ_inter]
    exact hcard⟩

private theorem erasedExp_disjoint (b : SFQuad) (u : Fin 6)
    (hu : u ∈ Finset.univ \ sfSupport b.1) :
    disjointCubic (erasedExp (sfSupport b.1) (sfSupport_card b.1 b.2) u hu) b.1 := by
  intro i
  rw [sf_val_eq_ite b.1 b.2 i]
  dsimp [erasedExp]
  by_cases hi : i ∈ sfSupport b.1
  · have hnot : i ∉ (Finset.univ \ sfSupport b.1).erase u := by simp [hi]
    simp [hi, hnot]
  · simp only [hi, ite_false]
    split_ifs <;> omega

private theorem erasedExp_squarefree (B : Finset (Fin 6)) (hB : B.card = 2)
    (u : Fin 6) (hu : u ∈ Finset.univ \ B) :
    isSquarefreeExp (erasedExp B hB u hu) := by
  intro i
  dsimp [erasedExp]
  split_ifs <;> omega

private theorem cubic_inverse_certificate : ∀ b c : SFQuad,
    (∑ a : OrderedExp 6 3,
      if disjointCubic a b.1 then inverseWeight a c else 0) =
        if b = c then (12 : ℤ) else 0 := by
  intro b c
  let B := sfSupport b.1
  let C := sfSupport c.1
  have hB : B.card = 2 := sfSupport_card b.1 b.2
  have hC : C.card = 2 := sfSupport_card c.1 c.2
  let U := (Finset.univ : Finset (Fin 6)) \ B
  have hU : U.card = 4 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ B), Finset.card_univ, Fintype.card_fin, hB]
  rw [← Finset.sum_filter]
  have hbij : (∑ a ∈ Finset.univ.filter (fun a : OrderedExp 6 3 => disjointCubic a b.1),
      inverseWeight a c) =
      ∑ u ∈ U.attach, inverseWeight (erasedExp B hB u.1 u.2) c := by
    symm
    refine Finset.sum_bij (fun u _ => erasedExp B hB u.1 u.2) ?_ ?_ ?_ ?_
    · intro u _
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, erasedExp_disjoint b u.1 u.2⟩
    · intro u _ v _ huv
      apply Subtype.ext
      by_contra hne
      have hv : ((erasedExp B hB u.1 u.2).1 v.1 : ℕ) = ((erasedExp B hB v.1 v.2).1 v.1 : ℕ) :=
        congrArg (fun x : OrderedExp 6 3 => (x.1 v.1 : ℕ)) huv
      have hv_in : v.1 ∈ (Finset.univ \ B).erase u.1 := Finset.mem_erase.mpr ⟨Ne.symm hne, v.2⟩
      have hv_not : v.1 ∉ (Finset.univ \ B).erase v.1 := Finset.notMem_erase v.1 (Finset.univ \ B)
      dsimp only [erasedExp] at hv
      simp only [hv_in, hv_not, ite_true, ite_false] at hv
      omega
    · intro a ha
      have hdisj : disjointCubic a b.1 := (Finset.mem_filter.mp ha).2
      have hasf : isSquarefreeExp a := fun i => by have := hdisj i; omega
      have hA : (sfSupport a).card = 3 := sfSupport_card a hasf
      have hsub : sfSupport a ⊆ U := by
        intro i hi
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, ?_⟩
        intro hiB
        have h1 := hdisj i
        rw [sf_val_eq_ite a hasf i, sf_val_eq_ite b.1 b.2 i] at h1
        have hiB' : i ∈ sfSupport b.1 := hiB
        simp only [hi, hiB', ite_true] at h1
        omega
      have hdiff_card : (U \ sfSupport a).card = 1 := by
        rw [Finset.card_sdiff_of_subset hsub, hU, hA]
      obtain ⟨u, hu_eq⟩ := Finset.card_eq_one.mp hdiff_card
      have hu_mem : u ∈ U \ sfSupport a := by rw [hu_eq]; exact Finset.mem_singleton_self u
      have huU : u ∈ U := (Finset.mem_sdiff.mp hu_mem).1
      refine ⟨⟨u, huU⟩, Finset.mem_attach _ _, Subtype.ext (funext fun i => Fin.ext ?_)⟩
      rw [sf_val_eq_ite a hasf i]
      dsimp [erasedExp]
      have hiff : i ∈ (Finset.univ \ B).erase u ↔ i ∈ sfSupport a := by
        constructor
        · intro hi
          obtain ⟨hiu, hiU⟩ := Finset.mem_erase.mp hi
          by_contra hnot
          have : i ∈ U \ sfSupport a := Finset.mem_sdiff.mpr ⟨hiU, hnot⟩
          rw [hu_eq, Finset.mem_singleton] at this
          exact hiu this
        · intro hi
          refine Finset.mem_erase.mpr ⟨?_, hsub hi⟩
          rintro rfl
          exact (Finset.mem_sdiff.mp hu_mem).2 hi
      by_cases hmem : i ∈ sfSupport a
      · simp only [hiff.mpr hmem, hmem, ite_true]
      · simp only [show i ∉ (Finset.univ \ B).erase u from fun h => hmem (hiff.mp h), hmem, ite_false]
    · intro _ _; rfl
  rw [hbij]
  let wFun : Fin 6 → ℤ := fun x =>
    match (U ∩ C).card - (if x ∈ C then 1 else 0) with
    | 0 => 3
    | 1 => -1
    | _ => 1
  have hterm : ∀ u : {x // x ∈ U},
      inverseWeight (erasedExp B hB u.1 u.2) c = wFun u.1 := by
    intro u
    have hsf := erasedExp_squarefree B hB u.1 u.2
    have hdot : (∑ i : Fin 6, ((erasedExp B hB u.1 u.2).1 i : ℕ) * (c.1.1 i : ℕ)) =
        ((U.erase u.1) ∩ C).card := by
      trans ∑ i : Fin 6, if i ∈ (U.erase u.1) ∩ C then (1 : ℕ) else 0
      · refine Finset.sum_congr rfl fun i _ => ?_
        rw [sf_val_eq_ite c.1 c.2 i]
        dsimp [erasedExp]
        change (if i ∈ U.erase u.1 then 1 else 0) * (if i ∈ C then 1 else 0) =
          if i ∈ U.erase u.1 ∩ C then 1 else 0
        by_cases h1 : i ∈ U.erase u.1 <;> by_cases h2 : i ∈ C <;>
          simp only [Finset.mem_inter, h1, h2, and_self, and_false, false_and,
            ite_true, ite_false, mul_one, mul_zero]
      · simp only [Finset.sum_boole, Nat.cast_id, Finset.filter_mem_eq_inter, Finset.univ_inter]
    have hcard_eq : ((U.erase u.1) ∩ C).card = (U ∩ C).card - (if u.1 ∈ C then 1 else 0) := by
      have heq : (U.erase u.1) ∩ C = (U ∩ C).erase u.1 := by
        ext i; simp only [Finset.mem_inter, Finset.mem_erase]; tauto
      rw [heq]
      by_cases huC : u.1 ∈ C
      · simp only [huC, ite_true, Finset.card_erase_of_mem (Finset.mem_inter.mpr ⟨u.2, huC⟩)]
      · simp only [huC, ite_false, Nat.sub_zero]
        rw [Finset.erase_eq_of_notMem (fun h => huC (Finset.mem_inter.mp h).2)]
    simp only [inverseWeight, hsf, ite_true, hdot, hcard_eq, wFun]
  simp_rw [hterm]
  rw [Finset.sum_attach U wFun]
  have hUC_le : (U ∩ C).card ≤ 2 := (Finset.card_le_card Finset.inter_subset_right).trans hC.le
  have hBC_iff : b = c ↔ B = C := by
    constructor
    · rintro rfl; rfl
    · intro hEq
      apply Subtype.ext; apply Subtype.ext; funext i; apply Fin.ext
      rw [sf_val_eq_ite b.1 b.2 i, sf_val_eq_ite c.1 c.2 i]
      change (if i ∈ B then 1 else 0) = if i ∈ C then 1 else 0
      rw [hEq]
  have hsplit := Finset.sum_filter_add_sum_filter_not U (fun x => x ∈ C) wFun
  have hf1 : U.filter (fun x => x ∈ C) = U ∩ C := by ext x; simp
  have hf2 : U.filter (fun x => x ∉ C) = U \ (U ∩ C) := by ext x; simp
  have hcard_not : (U \ (U ∩ C)).card = 4 - (U ∩ C).card := by
    rw [Finset.card_sdiff_of_subset Finset.inter_subset_left, hU]
  have hk_cases : (U ∩ C).card = 0 ∨ (U ∩ C).card = 1 ∨ (U ∩ C).card = 2 := by omega
  rcases hk_cases with hk | hk | hk
  · have hsubCB : C ⊆ B := by
      intro x hxC
      by_contra hxB
      have hxUC : x ∈ U ∩ C := Finset.mem_inter.mpr ⟨Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hxB⟩, hxC⟩
      have := Finset.card_pos.mpr ⟨x, hxUC⟩
      omega
    have hBC : B = C := (Finset.eq_of_subset_of_card_le hsubCB (by omega)).symm
    have hbc : b = c := hBC_iff.mpr hBC
    simp only [hbc, ite_true]
    rw [← hsplit, hf1, hf2]
    have hs1 : ∑ x ∈ U ∩ C, wFun x = 0 := by
      rw [Finset.card_eq_zero.mp hk]; simp
    have hs2 : ∑ x ∈ U \ (U ∩ C), wFun x = 12 := by
      have : ∀ x ∈ U \ (U ∩ C), wFun x = 3 := by
        intro x _; simp [wFun, hk]
      rw [Finset.sum_congr rfl this, Finset.sum_const, hcard_not, hk]; norm_num
    omega
  · have hbc : b ≠ c := by
      intro h
      have hBC : B = C := hBC_iff.mp h
      have : U ∩ C = ∅ := by ext x; simp [U, hBC]
      rw [this] at hk; simp at hk
    simp only [hbc, ite_false]
    rw [← hsplit, hf1, hf2]
    have hs1 : ∑ x ∈ U ∩ C, wFun x = 3 := by
      have : ∀ x ∈ U ∩ C, wFun x = 3 := by
        intro x hx; simp [wFun, hk, (Finset.mem_inter.mp hx).2]
      rw [Finset.sum_congr rfl this, Finset.sum_const, hk]; norm_num
    have hs2 : ∑ x ∈ U \ (U ∩ C), wFun x = -3 := by
      have : ∀ x ∈ U \ (U ∩ C), wFun x = -1 := by
        intro x hx
        have hxU := (Finset.mem_sdiff.mp hx).1
        have hxC : x ∉ C := fun h => (Finset.mem_sdiff.mp hx).2 (Finset.mem_inter.mpr ⟨hxU, h⟩)
        simp [wFun, hk, hxC]
      rw [Finset.sum_congr rfl this, Finset.sum_const, hcard_not, hk]; norm_num
    omega
  · have hbc : b ≠ c := by
      intro h
      have hBC : B = C := hBC_iff.mp h
      have : U ∩ C = ∅ := by ext x; simp [U, hBC]
      rw [this] at hk; simp at hk
    simp only [hbc, ite_false]
    rw [← hsplit, hf1, hf2]
    have hs1 : ∑ x ∈ U ∩ C, wFun x = -2 := by
      have : ∀ x ∈ U ∩ C, wFun x = -1 := by
        intro x hx; simp [wFun, hk, (Finset.mem_inter.mp hx).2]
      rw [Finset.sum_congr rfl this, Finset.sum_const, hk]; norm_num
    have hs2 : ∑ x ∈ U \ (U ∩ C), wFun x = 2 := by
      have : ∀ x ∈ U \ (U ∩ C), wFun x = 1 := by
        intro x hx
        have hxU := (Finset.mem_sdiff.mp hx).1
        have hxC : x ∉ C := fun h => (Finset.mem_sdiff.mp hx).2 (Finset.mem_inter.mpr ⟨hxU, h⟩)
        simp [wFun, hk, hxC]
      rw [Finset.sum_congr rfl this, Finset.sum_const, hcard_not, hk]; norm_num
    omega

private theorem sfQuad_card : Fintype.card SFQuad = 15 := by
  change Fintype.card { b : ExpDeg 6 2 // isSquarefreeExp b } = 15
  rw [card_squarefreeExp]
  norm_num [Nat.choose]

private theorem cubic_inverse_complex (b c : SFQuad) :
    cubicContraction (fun a => (inverseWeight a c : ℂ)) b =
      if b = c then 12 else 0 := by
  have h : (∑ a : OrderedExp 6 3,
      if disjointCubic a b.1 then (inverseWeight a c : ℂ) else 0) =
        if b = c then (12 : ℂ) else 0 := by
    exact_mod_cast cubic_inverse_certificate b c
  simpa only [cubicContraction, LinearMap.coe_mk, AddHom.coe_mk,
    mul_ite, mul_one, mul_zero] using h

private theorem cubicContraction_surjective : Function.Surjective cubicContraction := by
  intro v
  refine ⟨∑ c : SFQuad, (v c / 12) • (fun a => (inverseWeight a c : ℂ)), ?_⟩
  rw [map_sum]
  ext b
  simp only [Finset.sum_apply, map_smul, Pi.smul_apply, smul_eq_mul]
  simp_rw [cubic_inverse_complex]
  simp [mul_ite]

/-- The cubic apolar space of the elementary symmetric quintic has dimension 41. -/
public theorem cubic_apolar_finrank_eq_41 : Module.finrank ℂ cubicApolar = 41 := by
  have h := cubicContraction.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr cubicContraction_surjective,
    finrank_top, Module.finrank_pi, sfQuad_card] at h
  rw [← cubicApolar_eq_ker] at h
  have hv := homogeneous_cubic_finrank
  omega

/-- Squares annihilate the squarefree quintic in cubic degree. -/
public theorem square_cubics_le_cubicApolar : Q (K := ℂ) 6 3 ≤ cubicApolar := by
  intro p hp b
  change ∀ a, a ∉ Q_monoms 6 3 → p a = 0 at hp
  unfold apolarPair
  apply Finset.sum_eq_zero
  intro a _
  rw [quintic_cubic_entry]
  by_cases h : disjointCubic a b
  · have ha : isSquarefreeExp a := fun i => by have := h i; omega
    have hn : a ∉ Q_monoms 6 3 := by simp [Q_monoms, ha]
    simp [hp a hn]
  · simp [h]

end CubicCertificate

/-- The dimension certificate discharges the cubic survivor hypothesis for
actual extracted data, without any additional apolar-rank assumption. -/
public theorem exact_cubic_survivors_le_six {D : ℕ} (E : ExactExtractedData 21 D)
    (hD : 3 ≤ D) : (Q_monoms 6 3 \ E.L ⟨3, by omega⟩).card ≤ 6 := by
  classical
  apply cubic_survivors_le_six E.toExtractedData (by decide) ⟨3, by omega⟩ cubicApolar
  · intro p hp b
    exact E.apolar ⟨3, by omega⟩ (by change 3 ≤ 5; omega) p hp b
  · exact square_cubics_le_cubicApolar
  · exact homogeneous_cubic_finrank
  · exact square_cubic_finrank
  · exact cubic_apolar_finrank_eq_41

/-- A candidate below 22 supplies both sharp survivor estimates at cutoff 15. -/
public theorem exists_exact_survivor_data {r : ℕ} (hr : r < 22)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    ∃ E : ExactExtractedData 21 15,
      (Q_monoms 6 3 \ E.L ⟨3, by decide⟩).card ≤ 6 ∧
      20 ≤ (Q_monoms 6 6 \ E.L ⟨6, by decide⟩).card := by
  obtain ⟨E⟩ := exists_twenty_one_exactExtractedData (D := 15) hr hb
  exact ⟨E, exact_cubic_survivors_le_six E (by decide),
    exact_sextic_survivors_ge_twenty E ⟨6, by decide⟩ rfl⟩

private theorem extracted_upward_aux {r D : ℕ} (E : ExtractedData r D) (k : ℕ) :
    ∀ (m n : ℕ) (hn : n ≤ D) (hd : n = m + k)
      (a : OrderedExp 6 m) (b : OrderedExp 6 n),
      (∀ i, (a.1 i : ℕ) ≤ (b.1 i : ℕ)) →
      a ∈ E.L ⟨m, by omega⟩ → b ∈ E.L ⟨n, by omega⟩ := by
  induction k with
  | zero =>
    intro m n hn hd a b hle ha
    have hnm : n = m := by omega
    subst n
    have he := QModule.eq_of_le_of_degree_eq hle (show
        QModule.degree (fun i => (a.1 i : ℕ)) =
          QModule.degree (fun i => (b.1 i : ℕ)) from a.2.trans b.2.symm)
    have hab : a = b := by
      apply Subtype.ext
      funext i
      exact Fin.ext (congrFun he i)
    simpa [hab] using ha
  | succ k ih =>
    intro m n hn hd a b hle ha
    obtain ⟨i, hi⟩ : ∃ i, (a.1 i : ℕ) < (b.1 i : ℕ) := by
      by_contra h
      push Not at h
      have hs := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => h i)
      rw [b.2, a.2] at hs
      omega
    have ham : mulExponent i a ∈ E.L ⟨m + 1, by omega⟩ :=
      E.multiply ⟨m, by omega⟩ (by change m + 1 ≤ D; omega) i a ha
    apply ih (m + 1) n hn (by omega) (mulExponent i a) b ?_ ham
    intro j
    change (a.1 j : ℕ) + (if j = i then 1 else 0) ≤ (b.1 j : ℕ)
    split_ifs with hj
    · subst j; omega
    · simpa using hle j

/-- Extracted monomial membership is preserved under every divisibility
relation whose degrees lie inside the chosen finite truncation. -/
public theorem extracted_monomial_upward {r D m n : ℕ} (E : ExtractedData r D)
    (hmn : m ≤ n) (hn : n ≤ D) (a : OrderedExp 6 m) (b : OrderedExp 6 n)
    (hab : ∀ i, (a.1 i : ℕ) ≤ (b.1 i : ℕ))
    (ha : a ∈ E.L ⟨m, by omega⟩) : b ∈ E.L ⟨n, by omega⟩ := by
  exact extracted_upward_aux E (n - m) m n hn (by omega) a b hab ha

/-- Every nonsquarefree cubic divisor of a surviving sextic survives. -/
public theorem sextic_survivor_cubic_divisors {r D : ℕ} (E : ExtractedData r D)
    (hD : 6 ≤ D) (a : OrderedExp 6 3) (b : OrderedExp 6 6)
    (ha : a ∈ Q_monoms 6 3) (hb : b ∈ Q_monoms 6 6 \ E.L ⟨6, by omega⟩)
    (hab : ∀ i, (a.1 i : ℕ) ≤ (b.1 i : ℕ)) :
    a ∈ Q_monoms 6 3 \ E.L ⟨3, by omega⟩ := by
  classical
  refine Finset.mem_sdiff.mpr ⟨ha, ?_⟩
  intro h
  exact (Finset.mem_sdiff.mp hb).2
    (extracted_monomial_upward E (by omega) hD a b hab h)

/-- The finite divisor-test upper bound. Identifying this count with the
partition expression `QuinticGraph.P6` is a separate combinatorial step. -/
public theorem sextic_survivors_le_divisor_count {r D : ℕ} (E : ExtractedData r D)
    (hD : 6 ≤ D) :
    (Q_monoms 6 6 \ E.L ⟨6, by omega⟩).card ≤
      ((Q_monoms 6 6).filter (fun b => ∀ a ∈ Q_monoms 6 3,
        (∀ i, (a.1 i : ℕ) ≤ (b.1 i : ℕ)) → a ∉ E.L ⟨3, by omega⟩)).card := by
  classical
  apply Finset.card_le_card
  intro b hb
  refine Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp hb).1, ?_⟩
  intro a ha hab
  exact (Finset.mem_sdiff.mp (sextic_survivor_cubic_divisors E hD a b ha hb hab)).2

end WaringEsymm4.QuinticEndpoint
