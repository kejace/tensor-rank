module

public import WaringEsymm4.SexticSevenW18Sealed

/-!
Coordinate transport for the full extracted ideal, including reconstruction
of its regular forms and saturation cutoff.
The concrete weighted reduction and exceptional-profile exclusion remain open.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Theorem

open MvPolynomial BorderApolarity QModule
open InitialIdealAndLocalSaturationBridge SexticSevenGe46Theorem
open SexticSevenGrowthBounds SexticSevenW18Sealed

set_option backward.isDefEq.respectTransparency false

theorem permuteExponent_mul {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (i : Fin n) (a : OrderedExp n d) :
    permuteExponent σ (d + 1) (mulExponent i a) =
      mulExponent (σ i) (permuteExponent σ d a) := by
  apply Subtype.ext
  funext j
  apply Fin.ext
  change (a.1 (σ.symm j) : ℕ) + (if σ.symm j = i then 1 else 0) =
    (a.1 (σ.symm j) : ℕ) + (if j = σ i then 1 else 0)
  simp only [σ.symm_apply_eq]

theorem permuteCoefficients_mul {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (i : Fin n) (p : HomogPoly (K := ℂ) n d) :
    permuteCoefficients σ (d + 1) (mulCoordinate i p) =
      mulCoordinate (σ i) (permuteCoefficients σ d p) := by
  classical
  funext b
  change (∑ a, if mulExponent i a = (permuteExponent σ (d + 1)).symm b
    then p a else 0) =
    ∑ a, if mulExponent (σ i) a = b then p ((permuteExponent σ d).symm a) else 0
  conv_rhs => rw [← (permuteExponent σ d).sum_comp]
  apply Finset.sum_congr rfl
  intro a _
  simp only [Equiv.symm_apply_apply]
  simp only [← permuteExponent_mul, ← Equiv.eq_symm_apply]

theorem permuteFullGraded {n : ℕ} (σ : Equiv.Perm (Fin n))
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hI : IsFullGradedIdeal I) :
    IsFullGradedIdeal (fun d => (I d).map (permuteCoefficients σ d).toLinearMap) := by
  rintro d i _ ⟨p, hp, rfl⟩
  refine ⟨mulCoordinate (σ.symm i) p, hI d (σ.symm i) p hp, ?_⟩
  simp only [LinearEquiv.coe_coe, permuteCoefficients_mul,
    Equiv.apply_symm_apply]

theorem permutePair {n m q : ℕ} (σ : Equiv.Perm (Fin n))
    (p : HomogPoly (K := ℂ) n m) (b : OrderedExp n q) :
    apolarPair (permuteCoefficients σ m p) (esymm (Fin n) ℂ 6)
      (permuteExponent σ q b) = apolarPair p (esymm (Fin n) ℂ 6) b := by
  classical
  unfold apolarPair
  rw [← (permuteExponent σ m).sum_comp]
  apply Finset.sum_congr rfl
  intro a _
  have hp : permuteCoefficients σ m p (permuteExponent σ m a) = p a := by
    change p ((permuteExponent σ m).symm (permuteExponent σ m a)) = p a
    rw [Equiv.symm_apply_apply]
  rw [hp]
  congr 1
  rw [coeff_esymm_eq, coeff_esymm_eq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply]
  change (∏ i, (((a.1 (σ.symm i) : ℕ) + (b.1 (σ.symm i) : ℕ)).factorial : ℂ)) *
    (if (∑ i, ((a.1 (σ.symm i) : ℕ) + (b.1 (σ.symm i) : ℕ))) = 6 ∧
      (∀ i, (a.1 (σ.symm i) : ℕ) + (b.1 (σ.symm i) : ℕ) ≤ 1) then 1 else 0) = _
  rw [Equiv.prod_comp σ.symm (fun i =>
    (((a.1 i : ℕ) + (b.1 i : ℕ)).factorial : ℂ)),
    Equiv.sum_comp σ.symm (fun i => (a.1 i : ℕ) + (b.1 i : ℕ))]
  have he : (∀ i, (a.1 (σ.symm i) : ℕ) + (b.1 (σ.symm i) : ℕ) ≤ 1) ↔
      ∀ i, (a.1 i : ℕ) + (b.1 i : ℕ) ≤ 1 := by
    constructor
    · intro h i
      simpa only [Equiv.symm_apply_apply] using h (σ i)
    · intro h i
      exact h (σ.symm i)
  simp only [he]

/-- Reconstruct the auxiliary saturation data from a full apolar family. -/
noncomputable def dataOfFamily
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) 7 d))
    (hI : IsFullGradedIdeal I)
    (hH : ∀ d, Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ I d) =
      min 45 (Fintype.card (OrderedExp 7 d)))
    (hAp : ∀ d, d ≤ 6 → ∀ p ∈ I d, ∀ b : OrderedExp 7 (6 - d),
      apolarPair p (esymm (Fin 7) ℂ 6) b = 0) :
    {S : SaturatedTheoremKData 7 45 // S.fullI = I} := Classical.choice (by
  classical
  let A := fullPolyIdeal I hI
  let B := coordinateSaturation A
  obtain ⟨N, hN, he, ht⟩ := exists_cutoff_polyIdealPiece_sat_eq
    (by decide : 2 ≤ 7) I A B (fullPolyIdeal_isHomogeneous I hI)
    (fullPolyIdeal_realizes I hI) hH rfl
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated B
    (coordinateSaturation_saturated A)
  obtain ⟨ℓ, hℓ⟩ := exists_regular_linear_of_saturated B
    (coordinateSaturation_saturated A)
  refine ⟨⟨⟨N, hN, I, hI, hH, hAp, c, ℓ, ?_, ?_, he, ht⟩, rfl⟩⟩
  · exact SexticEightAndNineBridge.isRegularQuadric_of_realizes B _
      (fun _ _ => Iff.rfl) c hc 5
  · exact isRegularLinear_polyIdealPiece B ℓ hℓ N)

/-- Relabel the full ideal and reconstruct its saturation witnesses. -/
noncomputable def permuteData (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) : SaturatedTheoremKData 7 45 :=
  (dataOfFamily
    (fun d => (S.fullI d).map (permuteCoefficients σ d).toLinearMap)
    (permuteFullGraded σ S.fullI S.fullGraded)
    (fun d => (permuteCoefficients_quotient_finrank σ (S.fullI d)).trans (S.hilbert d))
    (by
      rintro d hd _ ⟨p, hp, rfl⟩ b
      have he := permutePair σ p ((permuteExponent σ (6 - d)).symm b)
      rw [Equiv.apply_symm_apply] at he
      exact he.trans (S.apolar d hd p hp _))).val

/-- The reconstructed witnesses do not change the transported ideal. -/
theorem permuteData_fullI (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    (permuteData σ S).fullI d =
      (S.fullI d).map (permuteCoefficients σ d).toLinearMap := by
  exact congrFun (dataOfFamily _ _ _ _).property d

/-- Relabeling preserves every dimension of the quotient inside Q. -/
theorem permuteData_moduleDimension (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    moduleDimension (permuteData σ S) d = moduleDimension S d := by
  unfold moduleDimension
  rw [permuteData_fullI]
  exact permuteCoefficients_module_finrank σ (S.fullI d)

/-- The squarefree quotient dimension is preserved as well. -/
theorem permuteData_squarefreeDimension (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    squarefreeDimension (permuteData σ S) d = squarefreeDimension S d := by
  unfold squarefreeDimension
  rw [permuteData_fullI]
  exact permuteCoefficients_squarefree_finrank σ (S.fullI d)

/-- Consequently the squarefree image dimension is unchanged. -/
theorem permuteData_idealDimension (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) (d : ℕ) :
    idealDimension (permuteData σ S) d = idealDimension S d := by
  unfold idealDimension
  rw [permuteData_squarefreeDimension]

/-- Transport any genuine complement in the actual Q intersection. -/
theorem permuteData_complement (σ : Equiv.Perm (Fin 7))
    (S : SaturatedTheoremKData 7 45) (d : ℕ)
    (U : Finset (OrderedExp 7 d))
    (h : Disjoint (S.fullI d ⊓ Q (K := ℂ) 7 d) (coordinateSpace U))
    (hs : (S.fullI d ⊓ Q (K := ℂ) 7 d) ⊔ coordinateSpace U = Q 7 d) :
    Disjoint ((permuteData σ S).fullI d ⊓ Q (K := ℂ) 7 d)
      (coordinateSpace (U.image (permuteExponent σ d))) ∧
    ((permuteData σ S).fullI d ⊓ Q (K := ℂ) 7 d) ⊔
      coordinateSpace (U.image (permuteExponent σ d)) = Q 7 d := by
  rw [permuteData_fullI, ← permuteCoefficients_inf_Q,
    ← permuteCoefficients_coordinateSpace]
  constructor
  · rw [disjoint_iff, ← Submodule.map_inf _ (permuteCoefficients σ d).injective,
      h.eq_bot, Submodule.map_bot]
  · rw [← Submodule.map_sup, hs, permuteCoefficients_Q]

/-- Apply the profile sieve once the exceptional case has been excluded. -/
theorem extracted_fullRow_of_exclusion (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5)
    (hexclude : FormulaFourProfileCapacity.rowProfile (initialQExponents S) ≠
      [6, 4, 0, 0, 0, 0, 0]) :
    ∃ i : Fin 7, FormulaFourProfileCapacity.rowSet (initialQExponents S) i =
      Finset.univ := by
  exact SexticSevenProfile64Kill.exists_full_row _
    ((extracted_profile_dichotomy_of_M5 S h5).resolve_right hexclude)

end WaringEsymm4.SexticSevenW18Theorem
