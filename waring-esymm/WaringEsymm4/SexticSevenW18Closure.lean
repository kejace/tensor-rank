module

public import WaringEsymm4.SexticSevenW18Theorem

/-!
Complement bookkeeping for the W18 closure. The concrete canonical chart
identification and weighted relations are explicit premises below.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Closure

open BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds
open SexticSevenW18ChartData SexticSevenW18Unconditional
open SexticSevenW18Complete SexticSevenW18Final SexticSevenW18Theorem
open SexticSevenW18Sealed FormulaFourProfileCapacity

set_option backward.isDefEq.respectTransparency false

/-- The separating weight on homogeneous coefficient coordinates. -/
def exponentWeight {d : ℕ} (a : OrderedExp 7 d) : ℕ :=
  ∑ i, SexticSevenFullRowPinchCore.weight64 i * (a.1 i : ℕ)

/-- Multiplication translates every weight by the same amount. -/
theorem exponentWeight_mul {d : ℕ} (i : Fin 7) (a : OrderedExp 7 d) :
    exponentWeight (mulExponent i a) =
      exponentWeight a + SexticSevenFullRowPinchCore.weight64 i := by
  classical
  simp [exponentWeight, mulExponent, Nat.mul_add, Finset.sum_add_distrib]

/-- Strict lowering of a tail survives coordinate multiplication. -/
theorem lower_tail_mul {d : ℕ} (a : OrderedExp 7 d)
    (t : HomogPoly (K := ℂ) 7 d)
    (ht : ∀ b, exponentWeight a ≤ exponentWeight b → t b = 0) (i : Fin 7) :
    ∀ b, exponentWeight (mulExponent i a) ≤ exponentWeight b →
      mulCoordinate i t b = 0 := by
  classical
  intro b hb
  change (∑ u, if mulExponent i u = b then t u else 0) = 0
  apply Finset.sum_eq_zero
  intro u _
  split_ifs with hu
  · apply ht u
    rw [← hu, exponentWeight_mul, exponentWeight_mul] at hb
    omega
  · rfl

/-- The surviving coordinates complement an intersection inside Q. -/
theorem initial_Q_complement (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    Disjoint (S.fullI d ⊓ Q (K := ℂ) 7 d)
      (coordinateSpace (Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q 7 d))) ∧
    (S.fullI d ⊓ Q (K := ℂ) 7 d) ⊔
      coordinateSpace (Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q 7 d)) = Q 7 d := by
  classical
  let W := S.fullI d ⊓ Q (K := ℂ) 7 d
  let U := Q_monoms 7 d
  have hWU : W ≤ coordinateSpace U := inf_le_right
  have hs : W ⊔ coordinateSpace (U \ leadingIndices W) = coordinateSpace U := by
    apply le_antisymm
    · apply sup_le hWU
      intro p hp a ha
      exact hp a (fun h => ha (Finset.mem_sdiff.mp h).1)
    · intro p hp
      rw [supported_eq_sum U p hp]
      apply Submodule.sum_mem
      intro a ha
      apply Submodule.smul_mem
      have hr : Pi.single a 1 + reducedTail W a ∈
          W ⊔ coordinateSpace (U \ leadingIndices W) :=
        Submodule.mem_sup_left (reducedRelation_mem W a)
      have ht : reducedTail W a ∈ W ⊔ coordinateSpace (U \ leadingIndices W) :=
        Submodule.mem_sup_right (reducedTail_in_survivors W U hWU a ha)
      simpa only [add_sub_cancel_right] using
        (W ⊔ coordinateSpace (U \ leadingIndices W)).sub_mem hr ht
  refine ⟨?_, hs⟩
  apply disjoint_iff.mpr
  apply le_antisymm ?_ bot_le
  intro p hp
  have hpc : p ∈ coordinateSpace (leadingIndices W)ᶜ := by
    intro a ha
    apply hp.2 a
    intro h
    exact (Finset.mem_sdiff.mp h).2 (by simpa using ha)
  exact (leading_complement W).disjoint.le_bot ⟨hp.1, hpc⟩

/-- Transport the actual cubic complement, without changing monomial order. -/
theorem transported_cubic_complement (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7)) :
    Disjoint ((permuteData σ S).fullI 3 ⊓ Q (K := ℂ) 7 3)
      (coordinateSpace ((Q_monoms 7 3 \ leadingIndices (S.fullI 3 ⊓ Q 7 3)).image
        (permuteExponent σ 3))) ∧
    ((permuteData σ S).fullI 3 ⊓ Q (K := ℂ) 7 3) ⊔
      coordinateSpace ((Q_monoms 7 3 \ leadingIndices (S.fullI 3 ⊓ Q 7 3)).image
        (permuteExponent σ 3)) = Q 7 3 := by
  obtain ⟨hd, hs⟩ := initial_Q_complement S 3
  exact permuteData_complement σ S 3 _ hd hs

/-- An identification of the transported standards supplies the actual chart. -/
theorem transported_chart_relations (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7))
    (lead : Fin 39 → OrderedExp 7 3) (std : Fin 10 → OrderedExp 7 3)
    (hinj : Function.Injective std)
    (himage : Finset.univ.image std =
      (Q_monoms 7 3 \ leadingIndices (S.fullI 3 ⊓ Q 7 3)).image
        (permuteExponent σ 3))
    (hlead : ∀ j, lead j ∈ Q_monoms 7 3) :
    ∃ c : Fin 390 → ℂ, ∀ j,
      Pi.single (lead j) 1 +
        ∑ s : Fin 10, c (chartIndex j s) • Pi.single (std s) 1 ∈
          (permuteData σ S).fullI 3 ⊓ Q (K := ℂ) 7 3 := by
  exact chartRelations_of_sup_eq _ _ _ (transported_cubic_complement S σ).2
    lead std hinj himage hlead

/-- Compute the intersection dimension in ambient coefficient coordinates. -/
theorem intersection_dimension_balance (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    moduleDimension S d +
      Module.finrank ℂ ↥(S.fullI d ⊓ Q (K := ℂ) 7 d) = (Q_monoms 7 d).card := by
  have hb := ((S.fullI d).comap (Q (K := ℂ) 7 d).subtype).finrank_quotient_add_finrank
  have he : (S.fullI d).comap (Q (K := ℂ) 7 d).subtype =
      (S.fullI d ⊓ Q (K := ℂ) 7 d).comap (Q 7 d).subtype := by
    ext p
    exact (and_iff_left p.property).symm
  have hr : Module.finrank ℂ ↥((S.fullI d).comap (Q (K := ℂ) 7 d).subtype) =
      Module.finrank ℂ ↥(S.fullI d ⊓ Q (K := ℂ) 7 d) := by
    rw [he]
    exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
  rw [hr] at hb
  exact hb.trans (finrank_coordinates (Q_monoms 7 d))

/-- Spanning and disjointness determine the actual quotient dimension. -/
theorem moduleDimension_eq_card_of_complement
    (S : SaturatedTheoremKData 7 45) (d : ℕ) (N : Finset (OrderedExp 7 d))
    (hd : Disjoint (S.fullI d ⊓ Q (K := ℂ) 7 d) (coordinateSpace N))
    (hs : (S.fullI d ⊓ Q (K := ℂ) 7 d) ⊔ coordinateSpace N = Q 7 d) :
    moduleDimension S d = N.card := by
  have hb := intersection_dimension_balance S d
  have hf := Submodule.finrank_sup_add_finrank_inf_eq
    (S.fullI d ⊓ Q (K := ℂ) 7 d) (coordinateSpace (K := ℂ) N)
  rw [hs, hd.eq_bot, finrank_bot, add_zero, finrank_coordinates] at hf
  have hQ : Module.finrank ℂ ↥(Q (K := ℂ) 7 d) = (Q_monoms 7 d).card :=
    finrank_coordinates (Q_monoms 7 d)
  rw [hQ] at hf
  omega

/-- Weighted relations and the quotient bound produce both complement laws
and the exact Hilbert value. -/
theorem weighted_layer_complement
    (S : SaturatedTheoremKData 7 45) (d : ℕ) (N : Finset (OrderedExp 7 d))
    (weight : OrderedExp 7 d → ℕ)
    (tail : OrderedExp 7 d → HomogPoly (K := ℂ) 7 d)
    (hN : N ⊆ Q_monoms 7 d)
    (hrel : ∀ a ∈ Q_monoms 7 d \ N,
      Pi.single a 1 + tail a ∈ S.fullI d ⊓ Q (K := ℂ) 7 d)
    (hsupport : ∀ a ∈ Q_monoms 7 d \ N, tail a ∈ Q (K := ℂ) 7 d)
    (hlower : ∀ a ∈ Q_monoms 7 d \ N, ∀ b,
      weight a ≤ weight b → tail a b = 0)
    (hquot : N.card ≤ moduleDimension S d) :
    Disjoint (S.fullI d ⊓ Q (K := ℂ) 7 d) (coordinateSpace N) ∧
      (S.fullI d ⊓ Q (K := ℂ) 7 d) ⊔ coordinateSpace N = Q 7 d ∧
      moduleDimension S d = N.card := by
  have hb := intersection_dimension_balance S d
  have hdim : Module.finrank ℂ ↥(S.fullI d ⊓ Q (K := ℂ) 7 d) + N.card ≤
      (Q_monoms 7 d).card := by omega
  have hc := weighted_complement (Q_monoms 7 d) N
    (S.fullI d ⊓ Q (K := ℂ) 7 d) weight tail inf_le_right hN
    hrel hsupport hlower hdim
  exact ⟨hc.1, hc.2, moduleDimension_eq_card_of_complement S d N hc.1 hc.2⟩

/-- Coordinate multiplication of an actual cubic row gives a quartic row. -/
theorem chart_row_mul_mem (S : SaturatedTheoremKData 7 45)
    (a : OrderedExp 7 3) (t : HomogPoly (K := ℂ) 7 3)
    (hr : Pi.single a 1 + t ∈ S.fullI 3 ⊓ Q (K := ℂ) 7 3) (i : Fin 7) :
    Pi.single (mulExponent i a) 1 + mulCoordinate i t ∈
      S.fullI 4 ⊓ Q (K := ℂ) 7 4 := by
  have hm : mulCoordinate i (Pi.single a 1 + t) ∈
      S.fullI 4 ⊓ Q (K := ℂ) 7 4 :=
    ⟨S.fullGraded 3 i _ hr.1, Q_mulCoordinate i _ hr.2⟩
  simpa only [map_add, mulCoordinate_single] using hm

/-- Two coordinate multiplications give a quintic row with its exact tail. -/
theorem chart_row_mul_mul_mem (S : SaturatedTheoremKData 7 45)
    (a : OrderedExp 7 3) (t : HomogPoly (K := ℂ) 7 3)
    (hr : Pi.single a 1 + t ∈ S.fullI 3 ⊓ Q (K := ℂ) 7 3) (i k : Fin 7) :
    Pi.single (mulExponent k (mulExponent i a)) 1 +
      mulCoordinate k (mulCoordinate i t) ∈ S.fullI 5 ⊓ Q (K := ℂ) 7 5 := by
  have hm := chart_row_mul_mem S a t hr i
  have hn : mulCoordinate k (Pi.single (mulExponent i a) 1 + mulCoordinate i t) ∈
      S.fullI 5 ⊓ Q (K := ℂ) 7 5 :=
    ⟨S.fullGraded 4 k _ hm.1, Q_mulCoordinate k _ hm.2⟩
  simpa only [map_add, mulCoordinate_single] using hn

end WaringEsymm4.SexticSevenW18Closure
