module
public import WaringEsymm4.QuinticExact22Sealed
@[expose] public section
namespace WaringEsymm4.QuinticEndpoint
open MvPolynomial BorderApolarity
/-- Fixed-cutoff colon pieces. -/
noncomputable def colonSub (E : InitialExactData 21 12) (a : Fin 6) (m : Fin 6) : Submodule ℂ (HomogPoly (K := ℂ) 6 m.val) := by
  have h : m.val + (12 - m.val) = 12 := by omega
  exact (E.I ⟨12, by decide⟩).comap (h ▸ mulCoordinatePower (m := m.val) a (12 - m.val))
private theorem colonSub_square_one (E : InitialExactData 21 12) (a : Fin 6) (p : HomogPoly (K := ℂ) 6 1) : mulCoordinatePower a 2 p ∈ colonSub E a 3 ↔ p ∈ colonSub E a 1 := by
  change mulCoordinatePower a 9 (mulCoordinatePower a 2 p) ∈ E.I ⟨12, by decide⟩ ↔ mulCoordinatePower a 11 p ∈ E.I ⟨12, by decide⟩
  simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
private theorem colonSub_square_three (E : InitialExactData 21 12) (a : Fin 6) (p : HomogPoly (K := ℂ) 6 3) : mulCoordinatePower a 2 p ∈ colonSub E a 5 ↔ p ∈ colonSub E a 3 := by
  change mulCoordinatePower a 7 (mulCoordinatePower a 2 p) ∈ E.I ⟨12, by decide⟩ ↔ mulCoordinatePower a 9 p ∈ E.I ⟨12, by decide⟩
  simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
private theorem mulCoordinate_commute {m : ℕ} (i j : Fin 6) (p : HomogPoly (K := ℂ) 6 m) : mulCoordinate i (mulCoordinate j p) = mulCoordinate j (mulCoordinate i p) := by
  classical
  have he (u : OrderedExp 6 m) : mulExponent i (mulExponent j u) = mulExponent j (mulExponent i u) := by
    apply Subtype.ext; funext t; apply Fin.ext; simp only [mulExponent]; omega
  funext v; simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp 6 m → ℂ) : (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]; rw [Finset.sum_comm]; conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro u _; simp only [← ite_and]; rw [Finset.sum_eq_single (mulExponent j u), Finset.sum_eq_single (mulExponent i u)]
  · simp [he]
  · intro b _ hb; simp [Ne.symm hb]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp
private theorem apolarPair_mulCoordinate {m q : ℕ} (i : Fin 6) (p : HomogPoly (K := ℂ) 6 m) (F : MvPolynomial (Fin 6) ℂ) (β : OrderedExp 6 q) : apolarPair (mulCoordinate i p) F β = apolarPair p F (mulExponent i β) := by
  classical
  simp only [apolarPair, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_mul, ite_mul, zero_mul]; rw [Finset.sum_comm]; simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]; apply Finset.sum_congr rfl; intro α _
  have he : expDegToFinsupp (mulExponent i α) + expDegToFinsupp β = expDegToFinsupp α + expDegToFinsupp (mulExponent i β) := by
    ext j; change ((α.1 j : ℕ) + if j = i then 1 else 0) + (β.1 j : ℕ) = (α.1 j : ℕ) + ((β.1 j : ℕ) + if j = i then 1 else 0); omega
  rw [he]; congr 2; apply Finset.prod_congr rfl; intro j _; congr 2; simp only [mulExponent]; omega
private def colonZeroExp : OrderedExp 6 0 := ⟨fun _ => 0, by simp⟩
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private theorem degree_two_coordinates : ∀ β : OrderedExp 6 2, ∃ i j : Fin 6, mulExponent i (mulExponent j colonZeroExp) = β := by
  intro β
  have hex1 : ∃ i : Fin 6, (β.1 i : ℕ) ≠ 0 := by
    by_contra h; push Not at h
    have : ∑ k : Fin 6, (β.1 k : ℕ) = 0 := Finset.sum_eq_zero fun k _ => h k
    have := β.2; omega
  obtain ⟨i, hi⟩ := hex1
  have hsplit : (β.1 i : ℕ) + ∑ k ∈ Finset.univ.erase i, (β.1 k : ℕ) = 2 := by
    simpa using (Finset.add_sum_erase Finset.univ (fun k : Fin 6 => (β.1 k : ℕ))
      (Finset.mem_univ i)).trans β.2
  by_cases hi2 : (β.1 i : ℕ) = 2
  · refine ⟨i, i, Subtype.ext (funext fun k => Fin.ext ?_)⟩
    have hzero : ∑ t ∈ Finset.univ.erase i, (β.1 t : ℕ) = 0 := by omega
    by_cases hki : k = i
    · subst hki; simp [mulExponent, colonZeroExp, hi2]
    · have hk0 : (β.1 k : ℕ) = 0 :=
        (Finset.sum_eq_zero_iff.mp hzero) k (Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩)
      simp [mulExponent, colonZeroExp, hki, hk0]
  · have hi1 : (β.1 i : ℕ) = 1 := by omega
    have hrem : ∑ t ∈ Finset.univ.erase i, (β.1 t : ℕ) = 1 := by omega
    have hex2 : ∃ j ∈ Finset.univ.erase i, (β.1 j : ℕ) ≠ 0 := by
      by_contra h; push Not at h
      have : ∑ t ∈ Finset.univ.erase i, (β.1 t : ℕ) = 0 := Finset.sum_eq_zero h
      omega
    obtain ⟨j, hjmem, hjne⟩ := hex2
    have hji : j ≠ i := (Finset.mem_erase.mp hjmem).1
    have hsplit2 : (β.1 j : ℕ) + ∑ t ∈ (Finset.univ.erase i).erase j, (β.1 t : ℕ) = 1 := by
      simpa using (Finset.add_sum_erase (Finset.univ.erase i) (fun t : Fin 6 => (β.1 t : ℕ))
        hjmem).trans hrem
    have hj1 : (β.1 j : ℕ) = 1 := by omega
    have hzero2 : ∑ t ∈ (Finset.univ.erase i).erase j, (β.1 t : ℕ) = 0 := by omega
    refine ⟨i, j, Subtype.ext (funext fun k => Fin.ext ?_)⟩
    by_cases hki : k = i
    · subst hki; simp [mulExponent, colonZeroExp, hji.symm, hi1]
    · by_cases hkj : k = j
      · subst hkj; simp [mulExponent, colonZeroExp, hji, hj1]
      · have hk0 : (β.1 k : ℕ) = 0 :=
          (Finset.sum_eq_zero_iff.mp hzero2) k
            (Finset.mem_erase.mpr ⟨hkj, Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩⟩)
        simp [mulExponent, colonZeroExp, hki, hkj, hk0]
private theorem colonSub_three_apolar (E : InitialExactData 21 12) (a : Fin 6) (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩) : colonSub E a 3 ≤ cubicApolar := by
  intro p hp β; obtain ⟨j, i, rfl⟩ := degree_two_coordinates β
  have h5 : mulCoordinatePower a 2 p ∈ E.I ⟨5, by decide⟩ := by
    rw [← colonFive_eq E a hrows]; exact (colonSub_square_three E a p).mpr hp
  have h6 := E.graded ⟨5, by decide⟩ (by decide) j _ h5
  have h7 := E.graded ⟨6, by decide⟩ (by decide) i _ h6
  have h12 := mulCoordinatePower_mem E.toExtractedData (by decide : 7 ≤ 12) a _ h7 5 (by decide)
  have hc : mulCoordinate i (mulCoordinate j p) ∈ colonFive E a := by
    change mulCoordinatePower a 7 (mulCoordinate i (mulCoordinate j p)) ∈ E.I ⟨12, by decide⟩
    simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero, mulCoordinate_commute a] using h12
  have hz := colonFive_apolar E a hrows _ hc colonZeroExp; simpa only [apolarPair_mulCoordinate] using hz
private theorem regular_quadric_dimension {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (f : V →ₗ[ℂ] W) (hf : Function.Injective f) (T P : Submodule ℂ W) (hP : T ⊔ LinearMap.range f ≤ P) : Module.finrank ℂ (V ⧸ T.comap f) + Module.finrank ℂ (W ⧸ P) ≤ Module.finrank ℂ (W ⧸ T) := by
  have hm := LinearMap.finrank_range_of_inj (f := f.comp (T.comap f).subtype) (hf.comp (T.comap f).injective_subtype); rw [LinearMap.range_comp, Submodule.range_subtype, Submodule.map_comap_eq] at hm; have hr := LinearMap.finrank_range_of_inj hf; have hs := Submodule.finrank_sup_add_finrank_inf_eq T (LinearMap.range f); have hp := Submodule.finrank_mono hP
  have ht := T.finrank_quotient_add_finrank; have hq := P.finrank_quotient_add_finrank; have hu := (T.comap f).finrank_quotient_add_finrank; rw [inf_comm] at hm; omega
private theorem quintic_entry {m q : ℕ} (hmq : m + q = 5) (α : OrderedExp 6 m) (β : OrderedExp 6 q) : (∏ i : Fin 6, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) * (esymm (Fin 6) ℂ 5).coeff (expDegToFinsupp α + expDegToFinsupp β) = if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin 6, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 5 := by
    rw [Finset.sum_add_distrib, α.2, β.2, hmq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]; by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin 6, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 := by
      apply Finset.prod_eq_one; intro i _; rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
private theorem power_square_mem_Q {m : ℕ} (a : Fin 6) (p : HomogPoly (K := ℂ) 6 m) : mulCoordinatePower a 2 p ∈ Q (K := ℂ) 6 (m + 2) := by
  classical
  intro v hv; simp only [mulCoordinatePower, LinearMap.coe_mk, AddHom.coe_mk]; apply Finset.sum_eq_zero; intro u _; split_ifs with he
  · subst v
    have hs : isSquarefreeExp (addCoordinatePower a 2 u) := by
      simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not] using hv
    have ha := hs a; change (u.1 a : ℕ) + (if a = a then 2 else 0) ≤ 1 at ha; simp at ha
  · rfl
private theorem square_apolar {m q : ℕ} (hmq : m + q = 5) (p : HomogPoly (K := ℂ) 6 m) (hp : p ∈ Q (K := ℂ) 6 m) (β : OrderedExp 6 q) : apolarPair p (esymm (Fin 6) ℂ 5) β = 0 := by
  classical
  unfold apolarPair; apply Finset.sum_eq_zero; intro α _; rw [quintic_entry hmq]; split_ifs with h
  · have hs : isSquarefreeExp α := fun i => by have := h i; omega
    have hn : α ∉ Q_monoms 6 m := by simp [Q_monoms, hs]
    simp [hp α hn]
  · simp
private theorem colonSub_one_word (E : InitialExactData 21 12) (a : Fin 6) (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩) (p : HomogPoly (K := ℂ) 6 1) (hp : p ∈ colonSub E a 1) (i j k l : Fin 6) : apolarPair p (esymm (Fin 6) ℂ 5) (mulExponent l (mulExponent k (mulExponent j (mulExponent i colonZeroExp)))) = 0 := by
  change mulCoordinatePower a 11 p ∈ E.I ⟨12, by decide⟩ at hp
  have h5 : mulCoordinatePower a 4 p ∈ E.I ⟨5, by decide⟩ := by
    rw [← colonFive_eq E a hrows]; change mulCoordinatePower a 7 (mulCoordinatePower a 4 p) ∈ E.I ⟨12, by decide⟩
    simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero] using hp
  have h6 := E.graded ⟨5, by decide⟩ (by decide) l _ h5
  have h7 := E.graded ⟨6, by decide⟩ (by decide) k _ h6
  have h8 := E.graded ⟨7, by decide⟩ (by decide) j _ h7
  have h9 := E.graded ⟨8, by decide⟩ (by decide) i _ h8
  have h12 := mulCoordinatePower_mem E.toExtractedData (by decide : 9 ≤ 12) a _ h9 3 (by decide)
  have hc : mulCoordinate i (mulCoordinate j (mulCoordinate k (mulCoordinate l p))) ∈ colonFive E a := by
    change mulCoordinatePower a 7 (mulCoordinate i (mulCoordinate j (mulCoordinate k (mulCoordinate l p)))) ∈ E.I ⟨12, by decide⟩
    simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero, mulCoordinate_commute a] using h12
  have hz := colonFive_apolar E a hrows _ hc colonZeroExp; simpa only [apolarPair_mulCoordinate] using hz
private def linearTestWord : Fin 6 → Fin 4 → Fin 6 := ![![2,3,4,5], ![0,3,4,5], ![1,3,4,5], ![1,2,4,5], ![1,2,3,5], ![1,2,3,4]]
private def linearTestExp (t : Fin 6) : OrderedExp 6 4 := mulExponent (linearTestWord t 0) (mulExponent (linearTestWord t 1) (mulExponent (linearTestWord t 2) (mulExponent (linearTestWord t 3) colonZeroExp)))
private def linearInverse : Fin 6 → Fin 6 → ℤ := ![![1,-1,1,0,0,0], ![1,1,-1,0,0,0], ![-1,1,1,0,0,0], ![-1,1,-1,2,0,0], ![-1,1,-1,0,2,0], ![-1,1,-1,0,0,2]]
private def inverseLinearWeight (α : OrderedExp 6 1) (t : Fin 6) : ℤ := ∑ i, ((α.1 i : ℕ) : ℤ) * linearInverse i t
private abbrev disjointExp {m q : ℕ} (α : OrderedExp 6 m) (β : OrderedExp 6 q) : Prop := ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
private instance {m q : ℕ} (α : OrderedExp 6 m) (β : OrderedExp 6 q) : Decidable (disjointExp α β) := Fintype.decidableForallFintype
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem linear_inverse_certificate : ∀ α γ : OrderedExp 6 1, (∑ t : Fin 6, if disjointExp γ (linearTestExp t) then inverseLinearWeight α t else 0) = if γ = α then 2 else 0 := by decide +kernel
private theorem linear_tests_injective (p : HomogPoly (K := ℂ) 6 1) (h : ∀ t, apolarPair p (esymm (Fin 6) ℂ 5) (linearTestExp t) = 0) : p = 0 := by
  classical
  have hc (α γ : OrderedExp 6 1) : (∑ t : Fin 6, if disjointExp γ (linearTestExp t) then (inverseLinearWeight α t : ℂ) else 0) = if γ = α then 2 else 0 := by
    exact_mod_cast linear_inverse_certificate α γ
  funext α
  have he : (∑ t : Fin 6, (inverseLinearWeight α t : ℂ) * apolarPair p (esymm (Fin 6) ℂ 5) (linearTestExp t)) = 2 * p α := by
    simp only [apolarPair, quintic_entry (by decide : 1 + 4 = 5)]; simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    calc
      _ = ∑ γ, p γ * (∑ t : Fin 6, if disjointExp γ (linearTestExp t) then (inverseLinearWeight α t : ℂ) else 0) := by
        apply Finset.sum_congr rfl; intro γ _; rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro t _; split_ifs <;> ring
      _ = 2 * p α := by simp_rw [hc]; simp [mul_ite, mul_comm]
  have hz : (2 : ℂ) * p α = 0 := he.symm.trans (by simp [h]); exact (mul_eq_zero.mp hz).resolve_left (by norm_num)
private noncomputable def quinticFunctional : HomogPoly (K := ℂ) 6 5 →ₗ[ℂ] ℂ where
  toFun p := apolarPair p (esymm (Fin 6) ℂ 5) colonZeroExp; map_add' p q := by simp [apolarPair, add_mul, Finset.sum_add_distrib]
  map_smul' c p := by simp [apolarPair, Finset.mul_sum, mul_assoc]
private theorem quinticFunctional_surjective : Function.Surjective quinticFunctional := by
  classical
  let u : OrderedExp 6 5 := ⟨fun i => if i = 5 then 0 else 1, by decide⟩
  have hd : disjointExp u colonZeroExp := by decide
  have hp : quinticFunctional (Pi.single u 1) = 1 := by
    simp only [quinticFunctional, LinearMap.coe_mk, AddHom.coe_mk, apolarPair, quintic_entry (by decide : 5 + 0 = 5)]; simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]; split_ifs with h
    · rfl
    · exact (h hd).elim
  intro c; refine ⟨c • Pi.single u 1, ?_⟩; simp [map_smul, hp]
/-- Removing the five complementary cubic rows contradicts the odd Hilbert bounds for the remaining coordinate square. -/
public theorem false_of_other_rows_removed (E : InitialExactData 21 12) (a : Fin 6) (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩) : False := by
  classical
  let J := colonSub E a; let h (m : Fin 6) := Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ J m); have hJ5 : J 5 = E.I ⟨5, by decide⟩ := colonFive_eq E a hrows
  have he : h 5 = 21 := by dsimp [h]; rw [hJ5]; exact exact_hilbert_twenty_one E.toExactExtractedData ⟨5, by decide⟩ (by decide)
  have hu : h 5 ≤ 21 := he.le
  have hJ1 : J 1 = ⊥ := by apply le_antisymm ?_ bot_le; intro p hp; change p = 0; apply linear_tests_injective; intro t; exact colonSub_one_word E a hrows p hp (linearTestWord t 3) (linearTestWord t 2) (linearTestWord t 1) (linearTestWord t 0)
  have h1 : 6 ≤ h 1 := by
    have hd := (J 1).finrank_quotient_add_finrank; change h 1 + Module.finrank ℂ (J 1) = Module.finrank ℂ (HomogPoly (K := ℂ) 6 1) at hd; have hc : Fintype.card (OrderedExp 6 1) = 6 := by decide +kernel
    have hv : Module.finrank ℂ (HomogPoly (K := ℂ) 6 1) = 6 := by simpa [HomogPoly] using hc
    rw [hJ1, finrank_bot, add_zero, hv] at hd; exact hd.ge
  have hs3 : J 3 ⊔ LinearMap.range (mulCoordinatePower (m := 1) a 2) ≤ cubicApolar := by apply sup_le (colonSub_three_apolar E a hrows); rintro _ ⟨p, rfl⟩; exact square_cubics_le_cubicApolar (power_square_mem_Q a p)
  have hd3 := regular_quadric_dimension (mulCoordinatePower (m := 1) a 2) (mulCoordinatePower_injective a 2) (J 3) cubicApolar hs3
  have hc3 : (J 3).comap (mulCoordinatePower (m := 1) a 2) = J 1 := by ext p; exact colonSub_square_one E a p
  rw [hc3] at hd3; have ha3 := cubicApolar.finrank_quotient_add_finrank; rw [cubic_apolar_finrank_eq_41, homogeneous_cubic_finrank] at ha3; change h 1 + Module.finrank ℂ (HomogPoly (K := ℂ) 6 3 ⧸ cubicApolar) ≤ h 3 at hd3; have h3 : h 1 + 15 ≤ h 3 := by omega
  have hs5 : J 5 ⊔ LinearMap.range (mulCoordinatePower (m := 3) a 2) ≤ LinearMap.ker quinticFunctional := by
    apply sup_le
    · intro p hp; exact colonFive_apolar E a hrows p hp colonZeroExp
    · rintro _ ⟨p, rfl⟩; exact square_apolar (by decide : 5 + 0 = 5) _ (power_square_mem_Q a p) colonZeroExp
  have hd5 := regular_quadric_dimension (mulCoordinatePower (m := 3) a 2) (mulCoordinatePower_injective a 2) (J 5) (LinearMap.ker quinticFunctional) hs5
  have hc5 : (J 5).comap (mulCoordinatePower (m := 3) a 2) = J 3 := by ext p; exact colonSub_square_three E a p
  rw [hc5] at hd5
  have ha5 : Module.finrank ℂ (HomogPoly (K := ℂ) 6 5 ⧸ LinearMap.ker quinticFunctional) = 1 := by rw [LinearEquiv.finrank_eq quinticFunctional.quotKerEquivRange, LinearMap.range_eq_top.mpr quinticFunctional_surjective, finrank_top]; simp
  rw [ha5] at hd5; have h5 : h 3 + 1 ≤ h 5 := hd5; exact contradiction_of_odd_hilbert_inequalities (fun m => if m = 1 then h 1 else if m = 3 then h 3 else h 5) (by simpa using hu) (by simpa using h1) (by simpa using h3) (by simpa using h5)
end WaringEsymm4.QuinticEndpoint
