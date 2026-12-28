module

public import WaringEsymm4.SexticSevenW18Unconditional

/-!
# Complement tools for the W18 extraction

Weighted reduction gives spanning without enumerating a large monomial
layer. A quotient dimension equality then promotes spanning to a direct
complement. The tools here distinguish a transported complement from the
leading coordinates for the fixed lexicographic order.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Complete
open BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds
open SexticSevenW18ChartData SexticSevenW18Unconditional

section WeightedReduction
variable {K ι : Type*} [Field K] [Fintype ι] [LinearOrder ι]

omit [Fintype ι] in
/-- A coordinate vector belongs to its coordinate subspace. -/
theorem single_mem_coordinates (U : Finset ι) (a : ι) (ha : a ∈ U) :
    Pi.single a (1 : K) ∈ coordinateSpace U := by
  classical
  intro b hb
  have hba : b ≠ a := fun h => hb (h.symm ▸ ha)
  simp [hba]

omit [Fintype ι] in
/-- Weight induction replaces elimination over the entire monomial layer. -/
theorem weighted_single_mem_sup
    (U N : Finset ι) (W : Submodule K (ι → K)) (weight : ι → ℕ)
    (tail : ι → ι → K)
    (hrel : ∀ a ∈ U \ N, Pi.single a 1 + tail a ∈ W)
    (hsupport : ∀ a ∈ U \ N, tail a ∈ coordinateSpace U)
    (hlower : ∀ a ∈ U \ N, ∀ b, weight a ≤ weight b → tail a b = 0)
    (a : ι) (ha : a ∈ U) :
    Pi.single a 1 ∈ W ⊔ coordinateSpace N := by
  classical
  have step : ∀ w, ∀ a ∈ U, weight a = w →
      Pi.single a 1 ∈ W ⊔ coordinateSpace N := by
    intro w
    induction w using Nat.strong_induction_on with
    | ind w ih =>
      intro a ha haw
      by_cases han : a ∈ N
      · exact Submodule.mem_sup_right (single_mem_coordinates N a han)
      · have had : a ∈ U \ N := Finset.mem_sdiff.mpr ⟨ha, han⟩
        have ht : tail a ∈ W ⊔ coordinateSpace N := by
          rw [supported_eq_sum U (tail a) (hsupport a had)]
          apply Submodule.sum_mem
          intro b hb
          by_cases hlt : weight b < w
          · exact Submodule.smul_mem _ _ (ih _ hlt b hb rfl)
          · have hz := hlower a had b (by omega)
            simp only [hz, zero_smul]
            exact Submodule.zero_mem _
        have hr : Pi.single a 1 + tail a ∈ W ⊔ coordinateSpace N :=
          Submodule.mem_sup_left (hrel a had)
        simpa only [add_sub_cancel_right] using
          (W ⊔ coordinateSpace N).sub_mem hr ht
  exact step (weight a) a ha rfl

omit [Fintype ι] in
/-- The reduction relations and the standard coordinates span the layer. -/
theorem weighted_sup_eq
    (U N : Finset ι) (W : Submodule K (ι → K)) (weight : ι → ℕ)
    (tail : ι → ι → K) (hWU : W ≤ coordinateSpace U) (hNU : N ⊆ U)
    (hrel : ∀ a ∈ U \ N, Pi.single a 1 + tail a ∈ W)
    (hsupport : ∀ a ∈ U \ N, tail a ∈ coordinateSpace U)
    (hlower : ∀ a ∈ U \ N, ∀ b, weight a ≤ weight b → tail a b = 0) :
    W ⊔ coordinateSpace N = coordinateSpace U := by
  apply le_antisymm
  · apply sup_le hWU
    intro p hp a ha
    exact hp a (fun hn => ha (hNU hn))
  · intro p hp
    rw [supported_eq_sum U p hp]
    apply Submodule.sum_mem
    intro a ha
    exact Submodule.smul_mem _ _
      (weighted_single_mem_sup U N W weight tail hrel hsupport hlower a ha)

/-- Dimension of a coordinate subspace, independent of a chosen basis. -/
theorem finrank_coordinates (U : Finset ι) :
    Module.finrank K (coordinateSpace (K := K) U) = U.card := by
  rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]

/-- Spanning and a codimension lower bound force disjointness. -/
theorem disjoint_of_sup_eq_and_dimension
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hsup : W ⊔ coordinateSpace N = coordinateSpace U)
    (hdim : Module.finrank K W + N.card ≤ U.card) :
    Disjoint W (coordinateSpace N) := by
  have hd := Submodule.finrank_sup_add_finrank_inf_eq W (coordinateSpace N)
  rw [hsup, finrank_coordinates, finrank_coordinates] at hd
  have hz : Module.finrank K ↥(W ⊓ coordinateSpace (K := K) N) = 0 := by omega
  apply disjoint_iff.mpr
  exact (Submodule.eq_of_le_of_finrank_eq
    (bot_le : (⊥ : Submodule K (ι → K)) ≤ W ⊓ coordinateSpace N)
    (by simpa using hz.symm)).symm

/-- Weight reduction plus the dimension bound supplies both complement laws. -/
theorem weighted_complement
    (U N : Finset ι) (W : Submodule K (ι → K)) (weight : ι → ℕ)
    (tail : ι → ι → K) (hWU : W ≤ coordinateSpace U) (hNU : N ⊆ U)
    (hrel : ∀ a ∈ U \ N, Pi.single a 1 + tail a ∈ W)
    (hsupport : ∀ a ∈ U \ N, tail a ∈ coordinateSpace U)
    (hlower : ∀ a ∈ U \ N, ∀ b, weight a ≤ weight b → tail a b = 0)
    (hdim : Module.finrank K W + N.card ≤ U.card) :
    Disjoint W (coordinateSpace N) ∧
      W ⊔ coordinateSpace N = coordinateSpace U := by
  have hs := weighted_sup_eq U N W weight tail hWU hNU hrel hsupport hlower
  exact ⟨disjoint_of_sup_eq_and_dimension U N W hs hdim, hs⟩

/-- A lower bound on the quotient dimension supplies the numerical
hypothesis in the complement criterion. -/
theorem dimension_bound_of_quotient_lower
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hWU : W ≤ coordinateSpace U)
    (hquot : N.card ≤ Module.finrank K
      (coordinateSpace (K := K) U ⧸ W.comap (coordinateSpace (K := K) U).subtype)) :
    Module.finrank K W + N.card ≤ U.card := by
  have he := (Submodule.comapSubtypeEquivOfLe hWU).finrank_eq
  have hb := (W.comap (coordinateSpace (K := K) U).subtype).finrank_quotient_add_finrank
  rw [he, finrank_coordinates] at hb
  omega

/-- The complement laws in the ambient coefficients give a direct
complement inside the homogeneous layer itself. -/
theorem relative_complement
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hsup : W ⊔ coordinateSpace N = coordinateSpace U)
    (hdim : Module.finrank K W + N.card ≤ U.card) :
    IsCompl (W.comap (coordinateSpace (K := K) U).subtype)
      ((coordinateSpace (K := K) N).comap (coordinateSpace (K := K) U).subtype) := by
  have hd := disjoint_of_sup_eq_and_dimension U N W hsup hdim
  constructor
  · apply disjoint_iff.mpr
    apply le_antisymm ?_ bot_le
    intro p hp
    apply Subtype.ext
    exact hd.le_bot ⟨hp.1, hp.2⟩
  · apply codisjoint_iff.mpr
    apply top_unique
    intro p _
    have hp : (p : ι → K) ∈ W ⊔ coordinateSpace N := hsup.symm ▸ p.property
    obtain ⟨w, hw, n, hn, he⟩ := Submodule.mem_sup.mp hp
    have hwU : w ∈ coordinateSpace U := hsup ▸ Submodule.mem_sup_left hw
    have hnU : n ∈ coordinateSpace U := hsup ▸ Submodule.mem_sup_right hn
    exact Submodule.mem_sup.mpr
      ⟨⟨w, hwU⟩, hw, ⟨n, hnU⟩, hn, Subtype.ext he⟩

end WeightedReduction

section ComplementChart
variable {K ι : Type*} [Field K] [LinearOrder ι]

/-- A transported spanning complement supplies monic rows without any
claim about the leading indices for the fixed coordinate order. -/
theorem exists_supported_relation
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hsup : W ⊔ coordinateSpace N = coordinateSpace U)
    (a : ι) (ha : a ∈ U) :
    ∃ t ∈ coordinateSpace (K := K) N, Pi.single a 1 + t ∈ W := by
  have hp : Pi.single a (1 : K) ∈ W ⊔ coordinateSpace N :=
    hsup.symm ▸ single_mem_coordinates U a ha
  obtain ⟨w, hw, n, hn, he⟩ := Submodule.mem_sup.mp hp
  refine ⟨-n, (coordinateSpace (K := K) N).neg_mem hn, ?_⟩
  rw [← he]
  simpa only [add_neg_cancel_right] using hw

/-- Reindex a supported relation by the ten chosen standard monomials. -/
theorem supported_relation_expansion
    (N : Finset ι) (W : Submodule K (ι → K)) (a : ι) (t : ι → K)
    (ht : t ∈ coordinateSpace N) (hr : Pi.single a 1 + t ∈ W)
    (std : Fin 10 → ι) (hinj : Function.Injective std)
    (himage : Finset.univ.image std = N) :
    Pi.single a 1 + ∑ s : Fin 10, t (std s) • Pi.single (std s) 1 ∈ W := by
  have he := supported_eq_sum N t ht
  rw [← himage, Finset.sum_image (fun a _ b _ h => hinj h)] at he
  rwa [← he]

/-- All thirty-nine chart rows exist from the transported complement. -/
theorem chartRows_of_sup_eq
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hsup : W ⊔ coordinateSpace N = coordinateSpace U)
    (lead : Fin 39 → ι) (std : Fin 10 → ι)
    (hinj : Function.Injective std) (himage : Finset.univ.image std = N)
    (hlead : ∀ j, lead j ∈ U) :
    ∃ c : Fin 39 → Fin 10 → K, ∀ j,
      Pi.single (lead j) 1 + ∑ s : Fin 10, c j s • Pi.single (std s) 1 ∈ W := by
  classical
  have ht := fun j => exists_supported_relation U N W hsup (lead j) (hlead j)
  choose t hsupport hrel using ht
  exact ⟨fun j s => t j (std s), fun j =>
    supported_relation_expansion N W (lead j) (t j) (hsupport j) (hrel j)
      std hinj himage⟩

/-- Flatten the rows in exactly the ordering consumed by the scalar replay. -/
def flattenRows (c : Fin 39 → Fin 10 → K) (k : Fin 390) : K :=
  c ⟨k.val / 10, by omega⟩ ⟨k.val % 10, Nat.mod_lt _ (by decide)⟩

omit [Field K] in
/-- Flattening retains every indexed coefficient. -/
theorem flattenRows_entry (c : Fin 39 → Fin 10 → K) (j : Fin 39) (s : Fin 10) :
    flattenRows c (chartIndex j s) = c j s := by
  have hj : (chartIndex j s).val / 10 = j.val := by
    simp only [chartIndex_val]
    omega
  have hs : (chartIndex j s).val % 10 = s.val := by
    simp only [chartIndex_val]
    omega
  have hj' : (⟨(chartIndex j s).val / 10, by omega⟩ : Fin 39) = j := Fin.ext hj
  have hs' : (⟨(chartIndex j s).val % 10, Nat.mod_lt _ (by decide)⟩ : Fin 10) = s :=
    Fin.ext hs
  simp only [flattenRows, hj', hs']

/-- The exact 390-entry chart follows from a spanning complement,
including when that complement was obtained by a variable permutation. -/
theorem chartRelations_of_sup_eq
    (U N : Finset ι) (W : Submodule K (ι → K))
    (hsup : W ⊔ coordinateSpace N = coordinateSpace U)
    (lead : Fin 39 → ι) (std : Fin 10 → ι)
    (hinj : Function.Injective std) (himage : Finset.univ.image std = N)
    (hlead : ∀ j, lead j ∈ U) :
    ∃ c : Fin 390 → K, ∀ j,
      Pi.single (lead j) 1 +
        ∑ s : Fin 10, c (chartIndex j s) • Pi.single (std s) 1 ∈ W := by
  obtain ⟨c, hc⟩ := chartRows_of_sup_eq U N W hsup lead std hinj himage hlead
  refine ⟨flattenRows c, ?_⟩
  intro j
  simpa only [flattenRows_entry] using hc j

end ComplementChart

end WaringEsymm4.SexticSevenW18Complete
