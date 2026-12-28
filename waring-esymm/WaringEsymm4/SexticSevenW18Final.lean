module

public import WaringEsymm4.SexticSevenW18Complete

/-!
Concrete dimension and lifting consequences for the W18 bridge.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Final

open MvPolynomial BorderApolarity QModule SexticEightAndNineBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds
open SexticSevenW18ChartData SexticSevenW18Unconditional SexticSevenW18Complete
open SexticSevenW18DirectReplay InitialIdealAndLocalSaturationBridge

/-- The quintic lower bound already forces the full apolar image dimension. -/
theorem quintic_dimensions (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5) :
    moduleDimension S 5 = 38 ∧ idealDimension S 5 = 14 ∧
      moduleDimension S 6 = 44 ∧ idealDimension S 6 = 6 := by
  have hb := (extracted_apolar_bounds S).2.1
  have he := (extracted_rank45_dimensions S).2.2.1
  have hi : idealDimension S 5 = 14 := by omega
  have h6 := extracted_b6_eq_six_of_b5_eq_fourteen S hi
  have hm6 := (extracted_rank45_dimensions S).2.2.2
  exact ⟨by omega, hi, by omega, h6⟩

/-- The actual ideal plus Q lies in the apolar ideal in every relevant degree. -/
theorem extracted_sup_Q_le_apolar (S : SaturatedTheoremKData 7 45)
    (d : ℕ) (hd : d ≤ 6) :
    S.fullI d ⊔ Q (K := ℂ) 7 d ≤ apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := by
  apply sup_le
  · intro p hp
    exact (mem_apolarIdeal_iff _ p).mpr (S.apolar d hd p hp)
  · exact Q_le_apolarIdeal_esymm hd

/-- At the maximal squarefree image dimension the entire apolar piece lifts. -/
theorem extracted_sup_Q_eq_apolar (S : SaturatedTheoremKData 7 45)
    (d : ℕ) (hd : d ≤ 6)
    (hfull : idealDimension S d + catalecticantRankEsymm 7 6 d = Nat.choose 7 d) :
    S.fullI d ⊔ Q (K := ℂ) 7 d = apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := by
  apply Submodule.eq_of_le_of_finrank_eq (extracted_sup_Q_le_apolar S d hd)
  have hI := (S.fullI d ⊔ Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  have hA := (apolarIdeal 6 (esymm (Fin 7) ℂ 6) d).finrank_quotient_add_finrank
  rw [apolarIdeal_esymm_codim hd (by decide : 6 ≤ 7)] at hA
  have hb := Nat.sub_add_cancel (squarefreeDimension_le_choose S d)
  change idealDimension S d + squarefreeDimension S d = Nat.choose 7 d at hb
  change squarefreeDimension S d + _ = _ at hI
  omega

/-- Equality with the apolar piece supplies a correction with the required sign. -/
theorem apolar_lift (S : SaturatedTheoremKData 7 45)
    (d : ℕ) (he : S.fullI d ⊔ Q (K := ℂ) 7 d =
      apolarIdeal 6 (esymm (Fin 7) ℂ 6) d)
    (f : HomogPoly (K := ℂ) 7 d)
    (hf : f ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) d) :
    ∃ q ∈ Q (K := ℂ) 7 d, f + q ∈ S.fullI d := by
  obtain ⟨g, hg, q, hq, hsum⟩ := Submodule.mem_sup.mp (he.symm ▸ hf)
  refine ⟨-q, (Q (K := ℂ) 7 d).neg_mem hq, ?_⟩
  rw [← hsum]
  simpa only [add_neg_cancel_right] using hg

/-- The quartic dimension conclusion needed by the concrete lift. -/
theorem quartic_sup_Q_eq_apolar (S : SaturatedTheoremKData 7 45)
    (h4 : moduleDimension S 4 = 24) :
    S.fullI 4 ⊔ Q (K := ℂ) 7 4 = apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4 := by
  apply extracted_sup_Q_eq_apolar S 4 (by decide)
  have hb := (extracted_rank45_dimensions S).2.1
  norm_num [catalecticantRankEsymm, Nat.choose]
  omega

/-- Every apolar quartic has an actual extracted lift once M4 is 24. -/
theorem quartic_lift (S : SaturatedTheoremKData 7 45)
    (h4 : moduleDimension S 4 = 24) (f : HomogPoly (K := ℂ) 7 4)
    (hf : f ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4) :
    ∃ q ∈ Q (K := ℂ) 7 4, f + q ∈ S.fullI 4 :=
  apolar_lift S 4 (quartic_sup_Q_eq_apolar S h4) f hf

/-- Multiplying a lift lands in the actual intersection whenever its
squarefree summand acquires a repeated coordinate. -/
theorem multiplied_lift_mem (S : SaturatedTheoremKData 7 45)
    (i : Fin 7) (f q : HomogPoly (K := ℂ) 7 4)
    (hq : q ∈ Q (K := ℂ) 7 4) (hlift : f + q ∈ S.fullI 4)
    (hf : mulCoordinate i f ∈ Q (K := ℂ) 7 5) :
    mulCoordinate i (f + q) ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5 := by
  refine ⟨S.fullGraded 4 i (f + q) hlift, ?_⟩
  rw [map_add]
  exact (Q (K := ℂ) 7 5).add_mem hf (Q_mulCoordinate i q hq)

/-- The coefficient of a monomial under elementary symmetric contraction. -/
theorem pair_single_esymm {m q : ℕ} (hmq : m + q = 6)
    (a : OrderedExp 7 m) (b : OrderedExp 7 q) :
    apolarPair (Pi.single a 1) (esymm (Fin 7) ℂ 6) b =
      if ∀ i, (a.1 i : ℕ) + (b.1 i : ℕ) ≤ 1 then 1 else 0 := by
  classical
  simp only [apolarPair, Pi.single_apply, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin 7, ((a.1 i : ℕ) + (b.1 i : ℕ))) = 6 := by
    rw [Finset.sum_add_distrib, a.2, b.2, hmq]
  simp only [Finsupp.add_apply]
  change (∏ i : Fin 7, (((a.1 i : ℕ) + (b.1 i : ℕ)).factorial : ℂ)) *
    (if (∑ i : Fin 7, ((a.1 i : ℕ) + (b.1 i : ℕ))) = 6 ∧
      (∀ i, (a.1 i : ℕ) + (b.1 i : ℕ) ≤ 1) then 1 else 0) = _
  rw [hs]
  simp only [true_and]
  by_cases h : ∀ i, (a.1 i : ℕ) + (b.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin 7, (((a.1 i : ℕ) + (b.1 i : ℕ)).factorial : ℂ)) = 1 := by
      apply Finset.prod_eq_one
      intro i _
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]

/-- Evaluation against one complementary exponent is linear. -/
noncomputable def pairEvaluation {m q : ℕ} (b : OrderedExp 7 q) :
    HomogPoly (K := ℂ) 7 m →ₗ[ℂ] ℂ where
  toFun p := apolarPair p (esymm (Fin 7) ℂ 6) b
  map_add' p r := by simp [apolarPair, add_mul, Finset.sum_add_distrib]
  map_smul' c p := by simp [apolarPair, Finset.mul_sum, mul_assoc]

/-- The eight supports in the first quartic lifting test. -/
def quarticSupportA : Fin 8 → Fin 7 → Fin 5 := ![
  ![1, 0, 1, 0, 0, 1, 1], ![1, 0, 1, 0, 1, 1, 0],
  ![1, 0, 1, 1, 0, 0, 1], ![1, 0, 1, 1, 1, 0, 0],
  ![1, 1, 0, 0, 0, 1, 1], ![1, 1, 0, 0, 1, 1, 0],
  ![1, 1, 0, 1, 0, 0, 1], ![1, 1, 0, 1, 1, 0, 0]]

/-- The eight supports in the second quartic lifting test. -/
def quarticSupportB : Fin 8 → Fin 7 → Fin 5 := ![
  ![1, 0, 1, 0, 1, 0, 1], ![1, 0, 1, 0, 1, 1, 0],
  ![1, 0, 1, 1, 0, 0, 1], ![1, 0, 1, 1, 0, 1, 0],
  ![1, 1, 0, 0, 1, 0, 1], ![1, 1, 0, 0, 1, 1, 0],
  ![1, 1, 0, 1, 0, 0, 1], ![1, 1, 0, 1, 0, 1, 0]]

theorem quarticSupportA_degree (k : Fin 8) :
    ∑ i, (quarticSupportA k i : ℕ) = 4 := by
  fin_cases k <;> decide +kernel

theorem quarticSupportB_degree (k : Fin 8) :
    ∑ i, (quarticSupportB k i : ℕ) = 4 := by
  fin_cases k <;> decide +kernel

def quarticExponentA (k : Fin 8) : OrderedExp 7 4 :=
  ⟨quarticSupportA k, quarticSupportA_degree k⟩

def quarticExponentB (k : Fin 8) : OrderedExp 7 4 :=
  ⟨quarticSupportB k, quarticSupportB_degree k⟩

def liftSigns : Fin 8 → ℂ := ![1, -1, -1, 1, -1, 1, 1, -1]

/-- The coefficient vector of y0(y2-y1)(y5-y3)(y6-y4). -/
noncomputable def quarticA : HomogPoly (K := ℂ) 7 4 :=
  ∑ k : Fin 8, liftSigns k • Pi.single (quarticExponentA k) 1

/-- The coefficient vector of y0(y2-y1)(y4-y3)(y6-y5). -/
noncomputable def quarticB : HomogPoly (K := ℂ) 7 4 :=
  ∑ k : Fin 8, liftSigns k • Pi.single (quarticExponentB k) 1

/-- The first lifting test belongs to the sextic apolar quartic piece. -/
theorem quarticA_apolar : quarticA ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4 := by
  classical
  rw [mem_apolarIdeal_iff]
  intro b
  have hs := b.2
  norm_num [Fin.sum_univ_succ] at hs
  have hp : ((b.1 1 : ℕ) = 0 ∧ (b.1 2 : ℕ) = 0) ∨
      ((b.1 3 : ℕ) = 0 ∧ (b.1 5 : ℕ) = 0) ∨
      ((b.1 4 : ℕ) = 0 ∧ (b.1 6 : ℕ) = 0) := by omega
  change pairEvaluation b quarticA = 0
  rw [quarticA, map_sum]
  simp only [map_smul]
  change (∑ k : Fin 8, liftSigns k *
    apolarPair (Pi.single (quarticExponentA k) 1) (esymm (Fin 7) ℂ 6) b) = 0
  simp_rw [pair_single_esymm (m := 4) (q := 2) (by decide)]
  rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
    simp [Fin.sum_univ_succ, quarticExponentA, quarticSupportA, liftSigns,
      Fin.forall_fin_succ, h1, h2] <;> split_ifs <;> norm_num

/-- The second lifting test belongs to the same apolar quartic piece. -/
theorem quarticB_apolar : quarticB ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4 := by
  classical
  rw [mem_apolarIdeal_iff]
  intro b
  have hs := b.2
  norm_num [Fin.sum_univ_succ] at hs
  have hp : ((b.1 1 : ℕ) = 0 ∧ (b.1 2 : ℕ) = 0) ∨
      ((b.1 3 : ℕ) = 0 ∧ (b.1 4 : ℕ) = 0) ∨
      ((b.1 5 : ℕ) = 0 ∧ (b.1 6 : ℕ) = 0) := by omega
  change pairEvaluation b quarticB = 0
  rw [quarticB, map_sum]
  simp only [map_smul]
  change (∑ k : Fin 8, liftSigns k *
    apolarPair (Pi.single (quarticExponentB k) 1) (esymm (Fin 7) ℂ 6) b) = 0
  simp_rw [pair_single_esymm (m := 4) (q := 2) (by decide)]
  rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
    simp [Fin.sum_univ_succ, quarticExponentB, quarticSupportB, liftSigns,
      Fin.forall_fin_succ, h1, h2] <;> split_ifs <;> norm_num

/-- Coordinate multiplication carries a coefficient unit to its monomial multiple. -/
theorem mulCoordinate_single {d : ℕ} (i : Fin 7) (a : OrderedExp 7 d) :
    mulCoordinate (K := ℂ) i (Pi.single a 1) = Pi.single (mulExponent i a) 1 := by
  classical
  funext b
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
  rw [Finset.sum_eq_single a]
  · simp [eq_comm]
  · intro w _ hw
    simp [hw]
  · simp

/-- A repeated zeroth coordinate suffices for membership in Q. -/
theorem single_mem_Q_of_repeat {d : ℕ} (a : OrderedExp 7 d)
    (ha : 2 ≤ (a.1 0 : ℕ)) : Pi.single a (1 : ℂ) ∈ Q (K := ℂ) 7 d := by
  classical
  apply single_mem_coordinates
  simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
  intro h
  have h0 := h 0
  omega

/-- The first test acquires a square after multiplication by y0. -/
theorem mul_quarticA_mem_Q : mulCoordinate 0 quarticA ∈ Q (K := ℂ) 7 5 := by
  classical
  rw [quarticA, map_sum]
  apply Submodule.sum_mem
  intro k _
  rw [map_smul, mulCoordinate_single]
  apply Submodule.smul_mem
  apply single_mem_Q_of_repeat
  fin_cases k <;> decide +kernel

/-- The second test acquires the same repeated coordinate. -/
theorem mul_quarticB_mem_Q : mulCoordinate 0 quarticB ∈ Q (K := ℂ) 7 5 := by
  classical
  rw [quarticB, map_sum]
  apply Submodule.sum_mem
  intro k _
  rw [map_smul, mulCoordinate_single]
  apply Submodule.smul_mem
  apply single_mem_Q_of_repeat
  fin_cases k <;> decide +kernel

/-- Both concrete apolar tests have genuine extracted lifts and their
multiples belong to the actual quintic intersection with Q. -/
theorem concrete_quartic_lifts (S : SaturatedTheoremKData 7 45)
    (h4 : moduleDimension S 4 = 24) :
    ∃ qa qb : HomogPoly (K := ℂ) 7 4,
      qa ∈ Q (K := ℂ) 7 4 ∧ qb ∈ Q (K := ℂ) 7 4 ∧
      quarticA + qa ∈ S.fullI 4 ∧ quarticB + qb ∈ S.fullI 4 ∧
      mulCoordinate 0 (quarticA + qa) ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5 ∧
      mulCoordinate 0 (quarticB + qb) ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5 := by
  obtain ⟨qa, hqa, hla⟩ := quartic_lift S h4 quarticA quarticA_apolar
  obtain ⟨qb, hqb, hlb⟩ := quartic_lift S h4 quarticB quarticB_apolar
  exact ⟨qa, qb, hqa, hqb, hla, hlb,
    multiplied_lift_mem S 0 quarticA qa hqa hla mul_quarticA_mem_Q,
    multiplied_lift_mem S 0 quarticB qb hqb hlb mul_quarticB_mem_Q⟩

/-- Encode an exponent with a known total degree without enumerating a layer. -/
def encodeExponent (d : ℕ) (m : Exponent) (hm : ∑ i, m i = d) : OrderedExp 7 d :=
  ⟨fun i => ⟨m i, by
    have hi := Finset.single_le_sum (fun j _ => Nat.zero_le (m j)) (Finset.mem_univ i)
    omega⟩, hm⟩

theorem exponentVector_encode (d : ℕ) (m : Exponent) (hm : ∑ i, m i = d) :
    exponentVector (encodeExponent d m hm) = m := rfl

theorem standardQuartic_degree (i : Fin 24) : ∑ j, standardQuartic i j = 4 := by
  fin_cases i <;> decide +kernel

/-- The 24 correction columns as actual degree-four coefficient vectors. -/
noncomputable def quarticColumn (i : Fin 24) : HomogPoly (K := ℂ) 7 4 :=
  Pi.single (encodeExponent 4 (standardQuartic i) (standardQuartic_degree i)) 1

/-- Construct the weighted sum abstractly, so its linearity proofs never enumerate
an instantiated homogeneous coefficient layer during kernel reduction. -/
noncomputable def weightedFunctional {ι : Type*} [Fintype ι] (w : ι → ℂ) :
    (ι → ℂ) →ₗ[ℂ] ℂ where
  toFun p := ∑ a, p a * w a
  map_add' p q := by simp [add_mul, Finset.sum_add_distrib]
  map_smul' c p := by simp [Finset.mul_sum, mul_assoc]

/-- A scalar function on exponents acts linearly on the quintic coefficient layer. -/
noncomputable def quinticFunctional (f : Exponent → ℂ) :
    HomogPoly (K := ℂ) 7 5 →ₗ[ℂ] ℂ :=
  weightedFunctional (fun a => f (exponentVector a))

theorem quinticFunctional_single (f : Exponent → ℂ) (a : OrderedExp 7 5) :
    quinticFunctional f (Pi.single a 1) = f (exponentVector a) := by
  classical
  simp [quinticFunctional, weightedFunctional, Pi.single_apply]

theorem exponentVector_mul (i : Fin 7) (a : OrderedExp 7 4) :
    exponentVector (mulExponent i a) = shift (variableExponent i) (exponentVector a) := by
  funext j
  rw [shift_apply]
  change (a.1 j : ℕ) + (if j = i then 1 else 0) =
    (if j = i then 1 else 0) + (a.1 j : ℕ)
  exact Nat.add_comm _ _

/-- Evaluation of each actual correction column is exactly the raw replay column. -/
theorem quinticFunctional_column (f : Exponent → ℂ) (i : Fin 24) :
    quinticFunctional f (mulCoordinate 0 (quarticColumn i)) = correctionColumn f i := by
  rw [quarticColumn, mulCoordinate_single, quinticFunctional_single,
    exponentVector_mul, exponentVector_encode]
  rfl

/-- Evaluation of the first concrete polynomial gives the first raw obstruction. -/
theorem quinticFunctional_quarticA (f : Exponent → ℂ) :
    quinticFunctional f (mulCoordinate 0 quarticA) = obstructionA f := by
  have he (k : Fin 8) :
      quinticFunctional f (mulCoordinate 0 (Pi.single (quarticExponentA k) 1)) =
        f (shift (variableExponent 0) (exponentVector (quarticExponentA k))) := by
    rw [mulCoordinate_single, quinticFunctional_single, exponentVector_mul]
  rw [quarticA, map_sum, map_sum]
  simp only [map_smul, he]
  simp [Fin.sum_univ_succ, liftSigns, quarticExponentA, quarticSupportA,
    exponentVector, shift, variableExponent, obstructionA, sub_eq_add_neg, add_assoc]

/-- Evaluation of the second concrete polynomial gives the second raw obstruction. -/
theorem quinticFunctional_quarticB (f : Exponent → ℂ) :
    quinticFunctional f (mulCoordinate 0 quarticB) = obstructionB f := by
  have he (k : Fin 8) :
      quinticFunctional f (mulCoordinate 0 (Pi.single (quarticExponentB k) 1)) =
        f (shift (variableExponent 0) (exponentVector (quarticExponentB k))) := by
    rw [mulCoordinate_single, quinticFunctional_single, exponentVector_mul]
  rw [quarticB, map_sum, map_sum]
  simp only [map_smul, he]
  simp [Fin.sum_univ_succ, liftSigns, quarticExponentB, quarticSupportB,
    exponentVector, shift, variableExponent, obstructionB, sub_eq_add_neg, add_assoc]

/-- The replay's column vanishings kill all Q corrections as soon as the
24 actual columns span modulo the actual quartic ideal intersection. -/
theorem quinticFunctional_corrections (S : SaturatedTheoremKData 7 45)
    (f : Exponent → ℂ)
    (hspan : Q (K := ℂ) 7 4 ≤ (S.fullI 4 ⊓ Q (K := ℂ) 7 4) ⊔
      Submodule.span ℂ (Set.range quarticColumn))
    (hkill : ∀ p ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5, quinticFunctional f p = 0)
    (hcol : ∀ i, correctionColumn f i = 0) :
    ∀ q ∈ Q (K := ℂ) 7 4, quinticFunctional f (mulCoordinate 0 q) = 0 := by
  apply SexticSevenProfile64Kill.corrections_vanish_of_span
    (Q (K := ℂ) 7 4) (S.fullI 4 ⊓ Q (K := ℂ) 7 4)
    (Set.range quarticColumn) (mulCoordinate 0) (quinticFunctional f) hspan
  · intro p hp
    exact hkill _ ⟨S.fullGraded 4 0 p hp.1, Q_mulCoordinate 0 p hp.2⟩
  · rintro _ ⟨i, rfl⟩
    rw [quinticFunctional_column]
    exact hcol i

/-- Concrete apolar lifting discharges both obstruction equations consumed
by the raw replay. The remaining inputs are the three scalar normal forms,
their quintic kernel laws, and the quartic spanning complement. -/
theorem concrete_lifting_replay (S : SaturatedTheoremKData 7 45)
    (h4 : moduleDimension S 4 = 24)
    (hspan : Q (K := ℂ) 7 4 ≤ (S.fullI 4 ⊓ Q (K := ℂ) 7 4) ⊔
      Submodule.span ℂ (Set.range quarticColumn))
    (c : Fin 390 → ℂ) (f4 fa fb : Exponent → ℂ)
    (hr4 : ReductionFunctional c quarticTarget f4)
    (hra : ReductionFunctional c targetA fa)
    (hrb : ReductionFunctional c targetB fb)
    (hka : ∀ p ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5, quinticFunctional fa p = 0)
    (hkb : ∀ p ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5, quinticFunctional fb p = 0) : False := by
  obtain ⟨qa, qb, hqa, hqb, _, _, hla, hlb⟩ := concrete_quartic_lifts S h4
  have hca := quinticFunctional_corrections S fa hspan hka (quintic_A_values c fa hra).2
  have hcb := quinticFunctional_corrections S fb hspan hkb (quintic_B_values c fb hrb).2
  have ha := hka _ hla
  have hb := hkb _ hlb
  rw [map_add, map_add, hca qa hqa, add_zero, quinticFunctional_quarticA] at ha
  rw [map_add, map_add, hcb qb hqb, add_zero, quinticFunctional_quarticB] at hb
  exact canonical_chart_inconsistent c f4 fa fb hr4 hra hrb ha hb

end WaringEsymm4.SexticSevenW18Final
