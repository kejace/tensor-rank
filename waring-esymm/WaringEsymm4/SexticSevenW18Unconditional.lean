module

public import WaringEsymm4.SexticSevenW18DirectReplay
public import WaringEsymm4.SexticSevenGrowthBounds
public import Mathlib.LinearAlgebra.Projection

/-!
# Normal forms for the W18 extraction bridge

The complement and reduced-coordinate constructions below apply to the
actual extracted cubic ideal. The transport to canonical coordinates and
the weighted degree-four and degree-five complement statements remain to
be established. No unconditional profile exclusion is asserted here.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Unconditional
open BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds
open SexticSevenW18ChartData

section Coordinates
variable {K ι : Type*} [Field K] [Fintype ι] [LinearOrder ι]

/-- Coordinates outside the leading indices give a genuine complement. -/
theorem leading_complement (W : Submodule K (ι → K)) :
    IsCompl W (coordinateSpace (leadingIndices W)ᶜ) := by
  classical
  let T := coordinateSpace (K := K) (leadingIndices W)ᶜ
  have hdis : Disjoint W T := by
    apply disjoint_iff.mpr
    apply le_antisymm ?_ bot_le
    intro p hp
    change p = 0
    by_contra hn
    obtain ⟨a, ha, hmax⟩ := exists_leading_coordinate p hn
    have hlead : a ∈ leadingIndices W :=
      (mem_leadingIndices W a).mpr ⟨p, hp.1, ha, hmax⟩
    exact ha (hp.2 a (by simpa using hlead))
  have hT : Module.finrank K T = ((leadingIndices W)ᶜ).card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have hd := Submodule.finrank_sup_add_finrank_inf_eq W T
  rw [hdis.eq_bot, finrank_bot, add_zero, hT] at hd
  have hW := leadingMonomials_card_eq_finrank W
  have hc := Finset.card_le_univ (leadingIndices W)
  have hcomp := Finset.card_compl (leadingIndices W)
  have htop : W ⊔ T = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    simp only [Module.finrank_pi]
    omega
  exact ⟨hdis, codisjoint_iff.mpr htop⟩

/-- Projection onto survivor coordinates, along the actual subspace. -/
noncomputable def survivorProjection (W : Submodule K (ι → K)) :
    (ι → K) →ₗ[K] (ι → K) :=
  (coordinateSpace (leadingIndices W)ᶜ).projection W (leading_complement W).symm

/-- The projection fixes a survivor-supported vector. -/
theorem survivorProjection_fixed (W : Submodule K (ι → K))
    (p : ι → K) (hp : p ∈ coordinateSpace (leadingIndices W)ᶜ) :
    survivorProjection W p = p :=
  Submodule.projection_apply_of_mem_left (leading_complement W).symm hp

/-- The projection kills precisely the vectors in the subspace. -/
theorem survivorProjection_zero_iff (W : Submodule K (ι → K)) (p : ι → K) :
    survivorProjection W p = 0 ↔ p ∈ W :=
  Submodule.projection_apply_eq_zero_iff (leading_complement W).symm

/-- Every vector differs from its survivor projection by an ideal vector. -/
theorem sub_survivorProjection_mem (W : Submodule K (ι → K)) (p : ι → K) :
    p - survivorProjection W p ∈ W :=
  Submodule.sub_projection_mem (leading_complement W).symm p

/-- The tail in a monic reduced relation, with the plus-sign convention. -/
noncomputable def reducedTail (W : Submodule K (ι → K)) (a : ι) : ι → K :=
  -survivorProjection W (Pi.single a 1)

/-- The reduced relation belongs to the actual subspace. -/
theorem reducedRelation_mem (W : Submodule K (ι → K)) (a : ι) :
    Pi.single a 1 + reducedTail W a ∈ W := by
  simpa only [reducedTail, sub_eq_add_neg] using
    sub_survivorProjection_mem W (Pi.single a 1)

/-- Reduced tails have no coefficients at any leading coordinate. -/
theorem reducedTail_supported (W : Submodule K (ι → K)) (a b : ι)
    (hb : b ∈ leadingIndices W) : reducedTail W a b = 0 := by
  have hp := Submodule.projection_apply_mem (leading_complement W).symm
    (Pi.single a 1)
  have hz := hp b (by simpa using hb)
  change -(survivorProjection W (Pi.single a 1) b) = 0
  exact neg_eq_zero.mpr hz

/-- The tail is uniquely determined by its support and ideal membership. -/
theorem reducedTail_unique (W : Submodule K (ι → K)) (a : ι)
    (t : ι → K) (ht : t ∈ coordinateSpace (leadingIndices W)ᶜ)
    (hrel : Pi.single a 1 + t ∈ W) : t = reducedTail W a := by
  have hz := (survivorProjection_zero_iff W _).mpr hrel
  rw [map_add, survivorProjection_fixed W t ht] at hz
  exact eq_neg_of_add_eq_zero_right hz

/-- Intersecting with a coordinate space removes all extraneous tail entries. -/
theorem reducedTail_in_survivors (W : Submodule K (ι → K))
    (U : Finset ι) (hWU : W ≤ coordinateSpace U) (a : ι) (ha : a ∈ U) :
    reducedTail W a ∈ coordinateSpace (U \ leadingIndices W) := by
  classical
  have he : Pi.single a 1 ∈ coordinateSpace (K := K) U := by
    intro b hb
    have hba : b ≠ a := fun h => hb (h.symm ▸ ha)
    simp [hba]
  have ht : reducedTail W a ∈ coordinateSpace (K := K) U := by
    have h := (coordinateSpace (K := K) U).sub_mem
      (hWU (reducedRelation_mem W a)) he
    simpa only [add_sub_cancel_left] using h
  intro b hb
  by_cases hbU : b ∈ U
  · exact reducedTail_supported W a b (by simpa [hbU] using hb)
  · exact ht b hbU

omit [Fintype ι] in
/-- A supported coefficient vector is the sum of its coordinate vectors. -/
theorem supported_eq_sum (U : Finset ι) (p : ι → K)
    (hp : p ∈ coordinateSpace U) :
    p = ∑ a ∈ U, p a • Pi.single a 1 := by
  classical
  funext b
  by_cases hb : b ∈ U
  · simp [Finset.sum_apply, Pi.single_apply, hb]
  · simp [Finset.sum_apply, Pi.single_apply, hb, hp b hb]

/-- Exact monic expansion on the surviving coordinates. -/
theorem reducedRelation_expansion (W : Submodule K (ι → K))
    (U : Finset ι) (hWU : W ≤ coordinateSpace U) (a : ι) (ha : a ∈ U) :
    Pi.single a 1 + ∑ b ∈ U \ leadingIndices W,
      reducedTail W a b • Pi.single b 1 ∈ W := by
  rw [← supported_eq_sum _ _ (reducedTail_in_survivors W U hWU a ha)]
  exact reducedRelation_mem W a

/-- The 390 coefficients are extracted from projection, in blocks of ten. -/
noncomputable def chartCoefficients (W : Submodule K (ι → K))
    (lead : Fin 39 → ι) (std : Fin 10 → ι) (k : Fin 390) : K :=
  reducedTail W (lead ⟨k.val / 10, by omega⟩)
    (std ⟨k.val % 10, Nat.mod_lt _ (by decide)⟩)

/-- This construction uses exactly the coefficient ordering in the replay. -/
theorem chartCoefficients_entry (W : Submodule K (ι → K))
    (lead : Fin 39 → ι) (std : Fin 10 → ι) (j : Fin 39) (s : Fin 10) :
    chartCoefficients W lead std (chartIndex j s) = reducedTail W (lead j) (std s) := by
  have hj : (chartIndex j s).val / 10 = j.val := by
    simp only [chartIndex_val]
    omega
  have hs : (chartIndex j s).val % 10 = s.val := by
    simp only [chartIndex_val]
    omega
  have hj' : (⟨(chartIndex j s).val / 10, by omega⟩ : Fin 39) = j := Fin.ext hj
  have hs' : (⟨(chartIndex j s).val % 10, Nat.mod_lt _ (by decide)⟩ : Fin 10) = s :=
    Fin.ext hs
  simp only [chartCoefficients, hj', hs']

/-- Reindexing the survivor sum produces the actual ten-entry chart row. -/
theorem chartRelation_mem (W : Submodule K (ι → K))
    (U : Finset ι) (hWU : W ≤ coordinateSpace U)
    (lead : Fin 39 → ι) (std : Fin 10 → ι)
    (hstd : Function.Injective std)
    (himage : Finset.univ.image std = U \ leadingIndices W)
    (j : Fin 39) (hj : lead j ∈ U) :
    Pi.single (lead j) 1 + ∑ s : Fin 10,
      chartCoefficients W lead std (chartIndex j s) • Pi.single (std s) 1 ∈ W := by
  simp_rw [chartCoefficients_entry]
  have h := reducedRelation_expansion W U hWU (lead j) hj
  rw [← himage, Finset.sum_image (fun a _ b _ h => hstd h)] at h
  exact h

/-- Any monic chart relation with a survivor-supported tail has the
coefficients obtained from the projection construction. -/
theorem chartRelation_coefficients_unique (W : Submodule K (ι → K))
    (lead : Fin 39 → ι) (std : Fin 10 → ι)
    (hstd : Function.Injective std)
    (hsurv : ∀ s, std s ∉ leadingIndices W)
    (d : Fin 390 → K) (j : Fin 39)
    (hrow : Pi.single (lead j) 1 + ∑ s : Fin 10,
      d (chartIndex j s) • Pi.single (std s) 1 ∈ W) (s : Fin 10) :
    d (chartIndex j s) = chartCoefficients W lead std (chartIndex j s) := by
  classical
  have ht : (∑ r : Fin 10, d (chartIndex j r) • Pi.single (std r) (1 : K)) ∈
      coordinateSpace (K := K) (leadingIndices W)ᶜ := by
    apply Submodule.sum_mem
    intro r _
    apply Submodule.smul_mem
    intro b hb
    have hbr : b ≠ std r := by
      intro he
      exact hb (he.symm ▸ (Finset.mem_compl.mpr (hsurv r)))
    simp [hbr]
  have he := congrFun (reducedTail_unique W (lead j) _ ht hrow) (std s)
  rw [chartCoefficients_entry]
  simpa [Finset.sum_apply, Pi.single_apply, hstd.eq_iff] using he

end Coordinates

/-- The canonical reduced tails exist for the extracted cubic ideal,
before any coordinate permutation. -/
noncomputable def extractedCubicTail (S : SaturatedTheoremKData 7 45)
    (a : OrderedExp 7 3) : HomogPoly (K := ℂ) 7 3 :=
  reducedTail (S.fullI 3) a

/-- These reduced relations lie in the intersection with Q. -/
theorem extractedCubicRelation_mem (S : SaturatedTheoremKData 7 45)
    (a : OrderedExp 7 3) :
    Pi.single a 1 + extractedCubicTail S a ∈ qIntersection S.fullI 3 := by
  rw [extracted_qIntersection_three]
  exact reducedRelation_mem (S.fullI 3) a

/-- The actual cubic tails are supported on the ten nonsquarefree survivors. -/
theorem extractedCubicTail_supported (S : SaturatedTheoremKData 7 45)
    (a : OrderedExp 7 3) (ha : a ∈ Q_monoms 7 3) :
    extractedCubicTail S a ∈ coordinateSpace
      (Q_monoms 7 3 \ leadingIndices (S.fullI 3)) :=
  reducedTail_in_survivors _ _ (extracted_cubic_le_Q S) a ha

/-- Exactly ten coordinates are needed for the extracted cubic tails. -/
theorem extractedCubicSurvivors_card (S : SaturatedTheoremKData 7 45) :
    (Q_monoms 7 3 \ leadingIndices (S.fullI 3)).card = 10 := by
  have h := extracted_initial_survivors S 3
  have he : S.fullI 3 ⊓ Q (K := ℂ) 7 3 = S.fullI 3 :=
    inf_eq_left.mpr (extracted_cubic_le_Q S)
  rw [he] at h
  exact h.trans (extracted_rank45_dimensions S).1

/-- After identifying the surviving coordinates, projection supplies all
390 coefficients and their genuine ideal membership simultaneously. -/
theorem extracted_chartRelations (S : SaturatedTheoremKData 7 45)
    (lead : Fin 39 → OrderedExp 7 3) (std : Fin 10 → OrderedExp 7 3)
    (hstd : Function.Injective std)
    (himage : Finset.univ.image std = Q_monoms 7 3 \ leadingIndices (S.fullI 3))
    (hlead : ∀ j, lead j ∈ Q_monoms 7 3) :
    ∃ c : Fin 390 → ℂ, ∀ j : Fin 39,
      Pi.single (lead j) 1 + ∑ s : Fin 10,
        c (chartIndex j s) • Pi.single (std s) 1 ∈ S.fullI 3 := by
  exact ⟨chartCoefficients (S.fullI 3) lead std,
    fun j => chartRelation_mem _ _ (extracted_cubic_le_Q S)
      lead std hstd himage j (hlead j)⟩

section LinearNormalForms
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- A coordinate of projection onto a complement is a scalar normal form. -/
noncomputable def normalCoordinate (I N : Submodule K V) (h : IsCompl I N)
    (ell : N →ₗ[K] K) : V →ₗ[K] K :=
  ell.comp (N.projectionOnto I h.symm)

/-- A normal coordinate vanishes on the entire ideal piece. -/
theorem normalCoordinate_kills (I N : Submodule K V) (h : IsCompl I N)
    (ell : N →ₗ[K] K) (p : V) (hp : p ∈ I) :
    normalCoordinate I N h ell p = 0 := by
  change ell (N.projectionOnto I h.symm p) = 0
  rw [Submodule.projectionOnto_apply_of_mem_right h.symm hp, map_zero]

/-- On the standard complement, projection preserves the chosen coordinate. -/
theorem normalCoordinate_on_complement (I N : Submodule K V) (h : IsCompl I N)
    (ell : N →ₗ[K] K) (p : N) :
    normalCoordinate I N h ell p = ell p := by
  change ell (N.projectionOnto I h.symm p) = ell p
  rw [Submodule.projectionOnto_apply_left]

/-- Applying a linear normal form to the ten-term generator expansion
gives precisely the raw recurrence consumed by the scalar replay. -/
theorem reductionFunctional_of_linear
    (I : Submodule K V) (v : Exponent → V) (ell : V →ₗ[K] K)
    (c : Fin 390 → K) (target : Exponent)
    (hkill : ∀ p ∈ I, ell p = 0)
    (hstd : ∀ m, IsStandard m → ell (v m) = if m = target then 1 else 0)
    (hrelations : ∀ j u,
      v (shift u (leadingCubic j)) +
        ∑ s : Fin 10, c (chartIndex j s) • v (shift u (standardCubic s)) ∈ I) :
    ReductionFunctional c target (fun m => ell (v m)) := by
  refine ⟨hstd, ?_⟩
  intro j u
  have he := hkill _ (hrelations j u)
  simpa [map_add, map_sum, map_smul, Fin.sum_univ_succ, tailEval, add_assoc] using he

/-- Projection supplies the linear map in the recurrence criterion;
only the standard values and generator membership need to be checked. -/
theorem reductionFunctional_of_complement
    (I N : Submodule K V) (h : IsCompl I N)
    (v : Exponent → V) (ell : N →ₗ[K] K)
    (c : Fin 390 → K) (target : Exponent)
    (hstd : ∀ m, IsStandard m →
      normalCoordinate I N h ell (v m) = if m = target then 1 else 0)
    (hrelations : ∀ j u,
      v (shift u (leadingCubic j)) +
        ∑ s : Fin 10, c (chartIndex j s) • v (shift u (standardCubic s)) ∈ I) :
    ReductionFunctional c target (fun m => normalCoordinate I N h ell (v m)) :=
  reductionFunctional_of_linear I v (normalCoordinate I N h ell) c target
    (normalCoordinate_kills I N h ell) hstd hrelations

end LinearNormalForms

end WaringEsymm4.SexticSevenW18Unconditional
